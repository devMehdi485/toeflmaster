import 'dart:async';
import 'dart:convert';
import 'dart:io' show gzip;
import 'dart:typed_data';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../data/database.dart';
import '../../data/remote/api_client.dart';
import '../../domain/adaptive_engine.dart';
import '../../domain/models.dart';
import '../../domain/progress_stats.dart';
import '../../domain/revision_plan.dart';
import '../../domain/score_mapper.dart';
import '../../state/account_providers.dart' show apiClientProvider;
import '../../state/program_providers.dart';
import '../../state/providers.dart';
import '../coach_service.dart';
import 'analysis_models.dart';
import 'analysis_remote.dart';

/// A diagnostic or section whose final score waits for analyses.
enum AnalysisGroupKind { diagnostic, section }

/// One scored task of a group.
class GroupRecord {
  const GroupRecord({
    required this.skill,
    required this.band,
    required this.points,
    required this.maxPoints,
    this.blockers = const [],
  });

  factory GroupRecord.of(SessionRecord r) => GroupRecord(
    skill: r.skill,
    band: r.band,
    points: r.points,
    maxPoints: r.maxPoints,
    blockers: r.blockers,
  );

  factory GroupRecord.fromJson(Map<String, dynamic> j) => GroupRecord(
    skill: Skill.values.byName(j['skill'] as String),
    band: (j['band'] as num).toDouble(),
    points: (j['points'] as num).toDouble(),
    maxPoints: (j['maxPoints'] as num).toDouble(),
    blockers: [
      for (final b in (j['blockers'] as List? ?? const []))
        ?Blocker.values.asNameMap()['$b'],
    ],
  );

  final Skill skill;
  final double band;
  final double points;
  final double maxPoints;
  final List<Blocker> blockers;

  Map<String, dynamic> toJson() => {
    'skill': skill.name,
    'band': band,
    'points': points,
    'maxPoints': maxPoints,
    'blockers': [for (final b in blockers) b.name],
  };
}

class AnalysisGroupState {
  const AnalysisGroupState({
    required this.id,
    required this.kind,
    required this.records,
    this.skill,
    this.planDay,
    this.closed = false,
    this.finalized = false,
  });

  factory AnalysisGroupState.fromRow(AnalysisGroup row) {
    final j = jsonDecode(row.payloadJson) as Map<String, dynamic>;
    return AnalysisGroupState(
      id: row.id,
      kind: AnalysisGroupKind.values.byName(row.kind),
      records: [
        for (final r in (j['records'] as List? ?? const []))
          GroupRecord.fromJson(r as Map<String, dynamic>),
      ],
      skill: j['skill'] == null ? null : Skill.values.byName(j['skill']),
      planDay: j['planDay'] as int?,
      closed: j['closed'] as bool? ?? false,
      finalized: row.finalized,
    );
  }

  final String id;
  final AnalysisGroupKind kind;

  /// Every task scored so far: the objective ones and the analyses done.
  final List<GroupRecord> records;
  final Skill? skill;
  final int? planDay;

  /// The flow ended: the group is final once its analyses finish.
  final bool closed;
  final bool finalized;

  /// Mean band per skill over [records].
  Map<Skill, double> get bands {
    final out = <Skill, double>{};
    for (final skill in Skill.values) {
      final b = [
        for (final r in records)
          if (r.skill == skill) r.band,
      ];
      if (b.isNotEmpty) {
        out[skill] = ScoreMapper.roundBand(
          b.reduce((x, y) => x + y) / b.length,
        );
      }
    }
    return out;
  }

  List<Blocker> get blockers => AdaptiveEngine.dominantBlockers(
    records.expand((r) => r.blockers).toList(),
    limit: 3,
  );

  double get accuracy {
    final max = records.fold<double>(0, (n, r) => n + r.maxPoints);
    return max == 0 ? 0 : records.fold<double>(0, (n, r) => n + r.points) / max;
  }

  AnalysisGroupState copyWith({
    List<GroupRecord>? records,
    bool? closed,
    bool? finalized,
  }) => AnalysisGroupState(
    id: id,
    kind: kind,
    records: records ?? this.records,
    skill: skill,
    planDay: planDay,
    closed: closed ?? this.closed,
    finalized: finalized ?? this.finalized,
  );

  String payload() => jsonEncode({
    'records': [for (final r in records) r.toJson()],
    'skill': skill?.name,
    'planDay': planDay,
    'closed': closed,
  });
}

class AnalysisState {
  const AnalysisState({this.jobs = const [], this.groups = const {}});

  /// Oldest first.
  final List<AnalysisJob> jobs;
  final Map<String, AnalysisGroupState> groups;

  AnalysisJob? job(String id) {
    for (final j in jobs) {
      if (j.id == id) return j;
    }
    return null;
  }

  List<AnalysisJob> get active => [
    for (final j in jobs)
      if (j.active) j,
  ];

  List<AnalysisJob> inGroup(String groupId) => [
    for (final j in jobs)
      if (j.groupId == groupId) j,
  ];
}

/// The server half of the service, switched on by startServices() so that
/// widget tests never reach the network.
final analysisServerEnabledProvider = NotifierProvider<_Flag, bool>(_Flag.new);

class _Flag extends Notifier<bool> {
  @override
  bool build() => false;
  void set(bool v) => state = v;
}

final analysisRemoteProvider = Provider<AnalysisRemote>(
  (ref) => ApiAnalysisRemote(ref.watch(apiClientProvider)),
);

/// False when the phone reports no network at all (overridable in tests).
/// A network without internet shows up later, as a failed upload.
final connectivityCheckProvider = Provider<Future<bool> Function()>(
  (ref) => () async {
    try {
      final links = await Connectivity().checkConnectivity();
      return !(links.length == 1 && links.single == ConnectivityResult.none);
    } on Object {
      return true;
    }
  },
);

/// Takes each Writing and Speaking answer from submission to stored
/// feedback, in the background, so the learner can keep using the app.
///
/// Engines, in order: the server's analysis engine; the offline pack when
/// there is no connection, the server cannot take it or failed; the rubric
/// last, if the learner allows it. Without a connection or an offline
/// pack the answer waits, saved, until the network is back.
class AnalysisService extends Notifier<AnalysisState> {
  static const _ids = Uuid();
  static const pollEvery = Duration(seconds: 1);
  static const networkRetryEvery = Duration(seconds: 30);

  Timer? _poll;
  bool _polling = false;
  DateTime _lastNetworkTry = DateTime.now();
  bool _foreground = true;
  final _running = <String>{};
  final _watching = <String>{};

  /// Groups opened during a build, saved just after it.
  final _opening = <String, Future<void>>{};
  final _settling = <String>{};
  final _completed = StreamController<AnalysisJob>.broadcast();

  /// Jobs that just finished with a result, for the "ready" banner.
  Stream<AnalysisJob> get completions => _completed.stream;

  AppDatabase get _db => ref.read(databaseProvider);
  CoachService get _coach => ref.read(coachServiceProvider);
  bool get _serverOn => ref.read(analysisServerEnabledProvider);

  @override
  AnalysisState build() {
    ref.onDispose(() {
      _poll?.cancel();
      _completed.close();
    });
    return const AnalysisState();
  }

  // ---- What screens call ----------------------------------------------

  /// Queues [request] and returns at once; the work continues in the
  /// background. A blank answer is recorded straight away with the
  /// rubric's 0.
  Future<AnalysisJob> submit(
    AnalysisRequest request, {
    AnalysisPurpose purpose = AnalysisPurpose.practice,
    String? groupId,
  }) async {
    final id = _ids.v4();
    final now = DateTime.now();
    final job = AnalysisJob(
      id: id,
      type: request.type,
      purpose: purpose,
      groupId: groupId,
      stage: AnalysisStage.preparing,
      progress: 0,
      engine: AnalysisEngine.server,
      createdAt: now,
    );
    _put(job);
    await _db.saveAnalysis(
      AnalysisEntriesCompanion.insert(
        id: id,
        taskType: request.type.name,
        purpose: purpose.name,
        groupId: Value(groupId),
        recordJson: jsonEncode({
          'title': request.title,
          'level': request.level,
          'contentIds': request.contentIds,
        }),
        requestJson: jsonEncode(request.server),
        devicePrompt: request.devicePrompt,
        defaultReformulation: request.defaultReformulation,
        fallbackJson: jsonEncode(request.fallback.toJson()),
        stage: AnalysisStage.preparing.name,
        engine: AnalysisEngine.server.name,
        createdAt: now,
        updatedAt: now,
      ),
    );
    if (request.blank) {
      await _complete(id, request.fallback, AnalysisEngine.rules);
    } else {
      unawaited(_run(id));
    }
    return state.job(id)!;
  }

  /// The waiting screen of [id] is on screen: no banner when it finishes.
  void watch(String id) => _watching.add(id);
  void unwatch(String id) => _watching.remove(id);
  bool isWatched(String id) => _watching.contains(id);

  Future<void> markOpened(String id) async {
    final job = state.job(id);
    if (job == null || job.opened) return;
    _put(job.copyWith(opened: true));
    await _db.updateAnalysis(
      id,
      const AnalysisEntriesCompanion(opened: Value(true)),
    );
  }

  Future<void> cancel(String id) async {
    final job = state.job(id);
    if (job == null || !job.active) return;
    await _set(id, stage: AnalysisStage.cancelled);
    final row = await _db.analysisById(id);
    if (row?.sent == true && _serverOn) {
      try {
        await ref.read(analysisRemoteProvider).cancel(id);
      } on Object {
        // The server drops it anyway once the phone stops asking.
      }
    }
    await _settleGroup(job.groupId);
  }

  /// Gives the rubric's feedback now instead of waiting (no connection) or
  /// after a failure.
  Future<void> useEstimate(String id) async {
    final job = state.job(id);
    final row = await _db.analysisById(id);
    if (job == null || row == null || job.stage == AnalysisStage.done) return;
    if (job.stage == AnalysisStage.cancelled) return;
    if (row.sent && job.active && _serverOn) {
      try {
        await ref.read(analysisRemoteProvider).cancel(id);
      } on Object {
        // Best effort.
      }
    }
    await _complete(id, _fallbackOf(row), AnalysisEngine.rules);
  }

  /// Sends a failed answer again, as a new job. Returns its id.
  Future<String?> retry(String id) async {
    final row = await _db.analysisById(id);
    final job = state.job(id);
    if (row == null || job == null || job.stage != AnalysisStage.failed) {
      return null;
    }
    final newId = _ids.v4();
    final now = DateTime.now();
    await _db.saveAnalysis(
      row
          .copyWith(
            id: newId,
            stage: AnalysisStage.preparing.name,
            engine: AnalysisEngine.server.name,
            progress: 0,
            sent: false,
            limitReached: false,
            error: const Value(null),
            createdAt: now,
            updatedAt: now,
          )
          .toCompanion(true),
    );
    // The old attempt makes way for the new one.
    _remove(id);
    await _db.updateAnalysis(
      id,
      AnalysisEntriesCompanion(
        stage: Value(AnalysisStage.cancelled.name),
        opened: const Value(true),
      ),
    );
    _put(_fromRow((await _db.analysisById(newId))!));
    unawaited(_run(newId));
    return newId;
  }

  // ---- Groups ---------------------------------------------------------

  /// Starts a diagnostic or section that may wait for analyses.
  String openGroup(AnalysisGroupKind kind, {Skill? skill, int? planDay}) {
    final group = AnalysisGroupState(
      id: _ids.v4(),
      kind: kind,
      records: const [],
      skill: skill,
      planDay: planDay,
    );
    // Flows open their group in initState: the state changes once the
    // frame is built, and every use of the group waits for it.
    final saved = Future(() => _saveGroup(group));
    _opening[group.id] = saved;
    unawaited(saved.whenComplete(() => _opening.remove(group.id)));
    return group.id;
  }

  Future<AnalysisGroupState?> _group(String? id) async {
    if (id == null) return null;
    await _opening[id];
    return state.groups[id];
  }

  /// The flow ended with these objective [records]: the group is final as
  /// soon as its analyses are done (maybe now).
  Future<void> closeGroup(String groupId, List<SessionRecord> records) async {
    final group = await _group(groupId);
    if (group == null) return;
    await _saveGroup(
      group.copyWith(
        records: [...group.records, ...records.map(GroupRecord.of)],
        closed: true,
      ),
    );
    await _settleGroup(groupId);
  }

  /// The learner left the flow: its analyses stop and nothing is scored.
  Future<void> abandonGroup(String groupId) async {
    for (final j in state.inGroup(groupId)) {
      if (j.active) await cancel(j.id);
    }
    final group = await _group(groupId);
    if (group != null) await _saveGroup(group.copyWith(finalized: true));
  }

  Future<void> _saveGroup(AnalysisGroupState g) async {
    if (!ref.mounted) return;
    state = AnalysisState(jobs: state.jobs, groups: {...state.groups, g.id: g});
    await _db.saveAnalysisGroup(
      AnalysisGroupsCompanion.insert(
        id: g.id,
        kind: g.kind.name,
        payloadJson: g.payload(),
        finalized: Value(g.finalized),
        createdAt: DateTime.now(),
      ),
    );
  }

  /// Scores a closed group once none of its analyses is running.
  Future<void> _settleGroup(String? groupId) async {
    if (groupId == null) return;
    final group = await _group(groupId);
    if (group == null || !group.closed || group.finalized) return;
    if (state.inGroup(groupId).any((j) => j.active)) return;
    // The flow's end and its last analysis can both get here at once.
    if (!_settling.add(groupId)) return;
    try {
      final recorder = ref.read(sessionRecorderProvider);
      switch (group.kind) {
        case AnalysisGroupKind.diagnostic:
          await recorder.setStartingLevels(group.bands);
          await recorder.recordDiagnostic(group.bands, group.blockers);
          // The week's plan follows the complete result.
          if (ref.read(settingsProvider).onboardingDone) {
            await ref.read(weekPlanBuilderProvider)();
          }
        case AnalysisGroupKind.section:
          if (group.skill != null && group.records.isNotEmpty) {
            await recorder.adaptLevel(group.skill!, group.accuracy);
          }
      }
      await _saveGroup(group.copyWith(finalized: true));
    } finally {
      _settling.remove(groupId);
    }
  }

  // ---- Start-up, network and lifecycle --------------------------------

  /// Forgets every analysis (sign-out, reset): the rows are already gone.
  void forget() {
    _poll?.cancel();
    _poll = null;
    _running.clear();
    _opening.clear();
    state = const AnalysisState();
  }

  /// Reloads unfinished work after a restart and carries it on.
  Future<void> resume() async {
    final rows = await _db.recentAnalyses();
    final groups = await _db.openAnalysisGroups();
    final loaded = {for (final r in rows) r.id};
    state = AnalysisState(
      jobs: [
        for (final r in rows) _fromRow(r),
        // Opened from a notification before this ran (see [ensureLoaded]).
        for (final j in state.jobs)
          if (!loaded.contains(j.id)) j,
      ],
      groups: {
        ...state.groups,
        for (final g in groups) g.id: AnalysisGroupState.fromRow(g),
      },
    );
    for (final r in rows) {
      final stage = AnalysisStage.values.byName(r.stage);
      if (stage.finished) continue;
      if (stage == AnalysisStage.planning && r.resultJson != null) {
        await _complete(
          r.id,
          CoachFeedback.fromJson(jsonDecode(r.resultJson!)),
          AnalysisEngine.values.byName(r.engine),
        );
      } else {
        unawaited(_run(r.id));
      }
    }
    for (final g in groups) {
      await _settleGroup(g.id);
    }
  }

  /// Puts the job in memory if it is only in the database: a notification
  /// can open it before [resume] has run, or days later. False if there is
  /// no such job (deleted at sign-out).
  Future<bool> ensureLoaded(String id) async {
    if (state.job(id) != null) return true;
    final row = await _db.analysisById(id);
    if (row == null || !ref.mounted) return false;
    if (state.job(id) == null) _put(_fromRow(row));
    return true;
  }

  /// The network came back: send the answers that were waiting.
  void networkBack() {
    for (final j in state.active) {
      if (j.stage == AnalysisStage.waitingNetwork) unawaited(_run(j.id));
    }
    _schedulePoll(now: true);
  }

  /// The app went to the background or came back. In the background the
  /// phone stops asking; the server's push says when a result is ready.
  void setForeground(bool foreground) {
    _foreground = foreground;
    if (foreground) {
      _schedulePoll(now: true);
    } else {
      _poll?.cancel();
      _poll = null;
    }
  }

  // ---- The pipeline ---------------------------------------------------

  Future<void> _run(String id) async {
    if (!_running.add(id)) return;
    try {
      await _pipeline(id);
    } on Object {
      if (ref.mounted) rethrow;
    } finally {
      _running.remove(id);
    }
  }

  Future<void> _pipeline(String id) async {
    final row = await _db.analysisById(id);
    if (row == null) return;
    final stage = AnalysisStage.values.byName(row.stage);
    if (stage.finished) return;
    if (row.sent) {
      _schedulePoll(now: true);
      return;
    }
    if (row.engine == AnalysisEngine.device.name &&
        stage == AnalysisStage.analysing) {
      await _onDevice(id);
      return;
    }

    // Preparing: the answer is saved (submit); compress it. Answers are
    // text, so gzip makes them a fraction of their size.
    await _set(id, stage: AnalysisStage.preparing, progress: 10);
    final body = {
      ...jsonDecode(row.requestJson) as Map<String, dynamic>,
      'id': id,
    };
    final bytes = Uint8List.fromList(
      gzip.encode(utf8.encode(jsonEncode(body))),
    );
    await _set(id, progress: AnalysisProgress.prepared);

    if (!_serverOn) {
      await _fallback(id);
      return;
    }
    if (!await ref.read(connectivityCheckProvider)()) {
      await _offline(id);
      return;
    }

    await _set(id, stage: AnalysisStage.sending);
    final RemoteAnalysis remote;
    try {
      remote = await ref
          .read(analysisRemoteProvider)
          .submit(
            bytes,
            onSent: (sent, total) {
              if (total <= 0) return;
              final share = sent / total;
              _setLive(
                id,
                AnalysisProgress.prepared +
                    ((AnalysisProgress.sent - AnalysisProgress.prepared) *
                            share)
                        .round(),
              );
            },
          );
    } on DailyLimitException {
      await _set(id, limitReached: true);
      await _fallback(id);
      return;
    } on AnalysisRejectedException {
      await _fallback(id, error: 'rejected');
      return;
    } on Object catch (e) {
      if (isOffline(e)) {
        await _offline(id);
      } else {
        await _fallback(id, error: 'unavailable');
      }
      return;
    }
    if (state.job(id)?.stage == AnalysisStage.cancelled) return;
    await _db.updateAnalysis(
      id,
      const AnalysisEntriesCompanion(sent: Value(true)),
    );
    await _apply(remote);
    _schedulePoll();
  }

  /// No connection: the offline pack if it is there, else wait.
  Future<void> _offline(String id) async {
    if (await _coach.deviceReady()) {
      await _onDevice(id);
    } else {
      await _set(id, stage: AnalysisStage.waitingNetwork);
      _lastNetworkTry = DateTime.now();
      _schedulePoll();
    }
  }

  /// The server cannot analyse this answer: the offline pack, else the
  /// rubric if allowed, else a failure the learner can retry.
  Future<void> _fallback(String id, {String? error}) async {
    if (await _coach.deviceReady()) {
      await _onDevice(id);
      return;
    }
    final row = await _db.analysisById(id);
    if (row == null) return;
    if (ref.read(settingsProvider).ruleFallback) {
      await _complete(id, _fallbackOf(row), AnalysisEngine.rules);
    } else {
      await _set(
        id,
        stage: AnalysisStage.failed,
        error: error ?? 'unavailable',
      );
      await _settleGroup(state.job(id)?.groupId);
    }
  }

  Future<void> _onDevice(String id) async {
    final row = await _db.analysisById(id);
    if (row == null) return;
    await _set(
      id,
      stage: AnalysisStage.analysing,
      engine: AnalysisEngine.device,
      progress: AnalysisProgress.prepared,
    );
    try {
      final feedback = await _coach.evaluatePrompt(
        row.devicePrompt,
        TaskType.values.byName(row.taskType),
        row.defaultReformulation,
        onProgress: (share) => _setLive(id, AnalysisProgress.fromDevice(share)),
      );
      if (state.job(id)?.stage == AnalysisStage.cancelled) return;
      await _complete(id, feedback, AnalysisEngine.device);
    } on Object {
      if (state.job(id)?.stage == AnalysisStage.cancelled) return;
      if (ref.read(settingsProvider).ruleFallback) {
        await _complete(id, _fallbackOf(row), AnalysisEngine.rules);
      } else {
        await _set(id, stage: AnalysisStage.failed, error: 'device_failed');
        await _settleGroup(state.job(id)?.groupId);
      }
    }
  }

  // ---- Following the server -------------------------------------------

  void _schedulePoll({bool now = false}) {
    if (!_serverOn || !_foreground) return;
    if (now) unawaited(_pollOnce());
    _poll ??= Timer.periodic(pollEvery, (_) => _pollOnce());
  }

  Future<void> _pollOnce() async {
    if (_polling || !ref.mounted) return;
    // A connection that came back without an event (or Wi-Fi that had no
    // internet): try the waiting answers again now and then.
    final now = DateTime.now();
    if (now.difference(_lastNetworkTry) > networkRetryEvery) {
      _lastNetworkTry = now;
      for (final j in state.active) {
        if (j.stage == AnalysisStage.waitingNetwork) unawaited(_run(j.id));
      }
    }
    final ids = [
      for (final j in state.active)
        if (j.engine == AnalysisEngine.server &&
            (j.stage == AnalysisStage.queued ||
                j.stage == AnalysisStage.analysing))
          j.id,
    ];
    if (ids.isEmpty) {
      if (!state.active.any((j) => j.stage == AnalysisStage.waitingNetwork)) {
        _poll?.cancel();
        _poll = null;
      }
      return;
    }
    _polling = true;
    try {
      final found = await ref.read(analysisRemoteProvider).fetch(ids);
      for (final r in found) {
        await _apply(r);
      }
    } on Object {
      // Offline or server down for a moment: ask again at the next tick.
    } finally {
      _polling = false;
    }
  }

  Future<void> _apply(RemoteAnalysis r) async {
    final job = state.job(r.id);
    if (job == null || !job.active) return;
    switch (r.status) {
      case 'queued':
        await _set(
          r.id,
          stage: AnalysisStage.queued,
          progress: AnalysisProgress.sent,
          queuePosition: r.queuePosition,
        );
      case 'running':
        await _set(
          r.id,
          stage: AnalysisStage.analysing,
          progress: AnalysisProgress.fromServer(r.progress),
          clearQueuePosition: true,
        );
      case 'succeeded' when r.result != null:
        final feedback = CoachFeedback.fromJson({
          ...r.result!,
          'source': FeedbackSource.analysisEngine.name,
        });
        await _complete(r.id, feedback, AnalysisEngine.server);
      case 'cancelled':
        await _set(r.id, stage: AnalysisStage.cancelled);
        await _settleGroup(job.groupId);
      default: // failed, or succeeded without a result
        await _fallback(r.id, error: r.error);
    }
  }

  // ---- Finishing ------------------------------------------------------

  /// Stores the feedback in the history, then updates the 7-day plan.
  Future<void> _complete(
    String id,
    CoachFeedback feedback,
    AnalysisEngine engine,
  ) async {
    final row = await _db.analysisById(id);
    final job = state.job(id);
    if (row == null || job == null || row.sessionId != null) return;
    if (job.stage == AnalysisStage.cancelled) return;
    await _set(
      id,
      stage: AnalysisStage.planning,
      engine: engine,
      progress: AnalysisProgress.analysed,
      clearQueuePosition: true,
    );
    await _db.updateAnalysis(
      id,
      AnalysisEntriesCompanion(
        resultJson: Value(jsonEncode(feedback.toJson())),
      ),
    );

    final record = _record(row, feedback);
    final recorder = ref.read(sessionRecorderProvider);
    final sessionId = switch (job.purpose) {
      AnalysisPurpose.practice => await recorder.record(record),
      AnalysisPurpose.diagnostic => await recorder.record(
        record,
        isDiagnostic: true,
      ),
      AnalysisPurpose.section => await recorder.record(record, adapt: false),
    };
    await _set(id, progress: 92, sessionId: sessionId);

    if (job.purpose == AnalysisPurpose.practice) {
      // The plan follows the new result: its blockers first, then the
      // ones that keep coming back.
      final sessions = await _db.watchSessions(limit: 200).first;
      final blockers = [
        ...record.blockers,
        ...AdaptiveEngine.dominantBlockers(
          sessions.take(20).expand((s) => s.blockers).toList(),
          limit: 3,
        ).where((b) => !record.blockers.contains(b)),
      ];
      await _db.refreshPlan(
        const RevisionPlanner().build(
          bands: ProgressStats.currentBands(sessions),
          blockers: blockers,
          phase: ref.read(programPhaseProvider),
          focus: ref.read(programFocusProvider),
        ),
      );
      recorder.onChanged?.call();
    }
    if (job.groupId != null) {
      final group = await _group(job.groupId);
      if (group != null) {
        await _saveGroup(
          group.copyWith(records: [...group.records, GroupRecord.of(record)]),
        );
      }
    }
    await _set(
      id,
      stage: AnalysisStage.done,
      progress: AnalysisProgress.finished,
      clearError: true,
    );
    await _settleGroup(job.groupId);
    final done = state.job(id);
    if (done != null && !_completed.isClosed) _completed.add(done);
  }

  static SessionRecord _record(AnalysisEntry row, CoachFeedback feedback) {
    final r = jsonDecode(row.recordJson) as Map<String, dynamic>;
    return SessionRecord(
      type: TaskType.values.byName(row.taskType),
      title: r['title'] as String,
      level: r['level'] as int,
      band: ScoreMapper.bandFromTaskScore(feedback.taskScore),
      createdAt: DateTime.now(),
      points: feedback.taskScore,
      maxPoints: 5,
      blockers: <Blocker>{for (final p in feedback.improvements) ?p.blocker}
          .take(2)
          .toList(),
      feedback: feedback,
      contentIds: (r['contentIds'] as List).cast<String>(),
    );
  }

  static CoachFeedback _fallbackOf(AnalysisEntry row) =>
      CoachFeedback.fromJson(jsonDecode(row.fallbackJson));

  // ---- State ----------------------------------------------------------

  static AnalysisJob _fromRow(AnalysisEntry r) => AnalysisJob(
    id: r.id,
    type: TaskType.values.byName(r.taskType),
    purpose: AnalysisPurpose.values.byName(r.purpose),
    groupId: r.groupId,
    stage: AnalysisStage.values.byName(r.stage),
    progress: r.progress,
    engine: AnalysisEngine.values.byName(r.engine),
    error: r.error,
    sessionId: r.sessionId,
    opened: r.opened,
    limitReached: r.limitReached,
    createdAt: r.createdAt,
  );

  // Work in flight can outlive the service (sign-out, app shutdown, tests):
  // it then stops quietly instead of touching a disposed provider.

  void _put(AnalysisJob job) {
    if (!ref.mounted) return;
    final jobs = [...state.jobs];
    final i = jobs.indexWhere((j) => j.id == job.id);
    if (i < 0) {
      jobs.add(job);
    } else {
      jobs[i] = job;
    }
    state = AnalysisState(jobs: jobs, groups: state.groups);
  }

  void _remove(String id) {
    if (!ref.mounted) return;
    state = AnalysisState(
      jobs: [
        for (final j in state.jobs)
          if (j.id != id) j,
      ],
      groups: state.groups,
    );
  }

  /// Moves the bar without writing to the database (upload and model
  /// progress change many times a second).
  void _setLive(String id, int progress) {
    if (!ref.mounted) return;
    final job = state.job(id);
    if (job == null || !job.active || progress <= job.progress) return;
    _put(job.copyWith(progress: progress));
  }

  Future<void> _set(
    String id, {
    AnalysisStage? stage,
    AnalysisEngine? engine,
    int? progress,
    int? queuePosition,
    bool clearQueuePosition = false,
    String? error,
    bool clearError = false,
    int? sessionId,
    bool? limitReached,
  }) async {
    if (!ref.mounted) return;
    final job = state.job(id);
    if (job == null) return;
    // Once cancelled, only the cancellation sticks.
    if (job.stage == AnalysisStage.cancelled) return;
    final next = job.copyWith(
      stage: stage,
      engine: engine,
      // The bar never moves back.
      progress: progress == null || progress < job.progress ? null : progress,
      queuePosition: queuePosition,
      clearQueuePosition: clearQueuePosition,
      error: error,
      clearError: clearError,
      sessionId: sessionId,
      limitReached: limitReached,
    );
    _put(next);
    await _db.updateAnalysis(
      id,
      AnalysisEntriesCompanion(
        stage: Value(next.stage.name),
        engine: Value(next.engine.name),
        progress: Value(next.progress),
        error: Value(next.error),
        sessionId: Value(next.sessionId),
        limitReached: Value(next.limitReached),
      ),
    );
  }
}

final analysisServiceProvider =
    NotifierProvider<AnalysisService, AnalysisState>(AnalysisService.new);

final analysisJobProvider = Provider.family<AnalysisJob?, String>(
  (ref, id) => ref.watch(analysisServiceProvider.select((s) => s.job(id))),
);

/// Unfinished analyses, oldest first.
final activeAnalysesProvider = Provider<List<AnalysisJob>>(
  (ref) => ref.watch(analysisServiceProvider).active,
);
