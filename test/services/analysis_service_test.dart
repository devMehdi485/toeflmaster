// The background analysis pipeline (lib/services/analysis): what the
// learner sees move from 0 to 100 %, and which engine scores the answer
// when the server is busy, unreachable or refuses it.
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toefl_master/data/database.dart';
import 'package:toefl_master/domain/models.dart';
import 'package:toefl_master/services/analysis/analysis_models.dart';
import 'package:toefl_master/services/analysis/analysis_remote.dart';
import 'package:toefl_master/services/analysis/analysis_service.dart';
import 'package:toefl_master/state/providers.dart';

import '../helpers/fake_analysis.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late FakeRemote remote;
  late FakeCoach coach;
  late bool online;

  Future<ProviderContainer> start({
    bool server = true,
    bool ruleFallback = true,
  }) async {
    SharedPreferences.setMockInitialValues({'ruleFallback': ruleFallback});
    final prefs = await SharedPreferences.getInstance();
    final c = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        databaseProvider.overrideWithValue(db),
        analysisRemoteProvider.overrideWithValue(remote),
        coachServiceProvider.overrideWithValue(coach),
        connectivityCheckProvider.overrideWithValue(() async => online),
      ],
    );
    addTearDown(c.dispose);
    c.read(analysisServerEnabledProvider.notifier).set(server);
    expect(c.read(settingsProvider).ruleFallback, ruleFallback);
    return c;
  }

  AnalysisService service(ProviderContainer c) =>
      c.read(analysisServiceProvider.notifier);

  AnalysisJob job(ProviderContainer c, String id) =>
      c.read(analysisServiceProvider).job(id)!;

  /// Waits (real time: SQLite runs for real) until [done] holds.
  Future<AnalysisJob> until(
    ProviderContainer c,
    String id,
    bool Function(AnalysisJob j) done,
  ) async {
    for (var i = 0; i < 300; i++) {
      final j = c.read(analysisServiceProvider).job(id);
      if (j != null && done(j)) return j;
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    fail('stuck at ${c.read(analysisServiceProvider).job(id)?.stage}');
  }

  /// Asks the server now instead of waiting for the next tick.
  Future<void> poll(ProviderContainer c) async {
    service(c).setForeground(true);
    await Future<void>.delayed(const Duration(milliseconds: 30));
  }

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    remote = FakeRemote();
    coach = FakeCoach();
    online = true;
  });
  tearDown(() => db.close());

  test('the bar follows each real step up to the server result', () async {
    final c = await start();
    final seen = <int>[];
    final stages = <AnalysisStage>{};
    final s = service(c);
    // Every state the service goes through (the only job is this one).
    c.listen(analysisServiceProvider, (_, state) {
      if (state.jobs.isEmpty) return;
      seen.add(state.jobs.single.progress);
      stages.add(state.jobs.single.stage);
    });
    final id = (await s.submit(sampleAnswer())).id;

    var j = await until(c, id, (j) => j.stage == AnalysisStage.queued);
    expect(j.progress, AnalysisProgress.sent);
    expect(j.queuePosition, 2);
    // Only the text goes up, compressed, with the phone's id.
    final body = remote.bodies.single;
    expect(body['id'], id);
    expect(body['taskType'], 'academicDiscussion');
    expect(body['text'], contains('my cousin works at home'));
    expect(body.keys, isNot(contains('audio')));

    remote.run(id, 50);
    await poll(c);
    j = await until(c, id, (j) => j.stage == AnalysisStage.analysing);
    expect(j.progress, AnalysisProgress.fromServer(50));
    expect(j.progress, inExclusiveRange(40, 85));

    final ready = s.completions.first;
    remote.succeed(id);
    await poll(c);
    j = await until(c, id, (j) => j.stage == AnalysisStage.done);
    expect((await ready).id, id);

    expect(j.progress, 100);
    expect(j.engine, AnalysisEngine.server);
    // Never moves back, passes through the upload and the plan step.
    for (var i = 1; i < seen.length; i++) {
      expect(seen[i], greaterThanOrEqualTo(seen[i - 1]), reason: '$seen');
    }
    expect(seen.any((p) => p > 20 && p < 40), isTrue, reason: '$seen');
    expect(stages, contains(AnalysisStage.planning));

    final session = await db.sessionById(j.sessionId!);
    expect(session!.feedback!.source, FeedbackSource.analysisEngine);
    expect(session.band, greaterThan(0));
    expect(session.blockers, contains(Blocker.argumentation));
    final plan = await db.watchPlan().first;
    expect(plan, hasLength(7), reason: 'the 7-day plan is rebuilt');
  });

  test('offline without the pack, the answer waits for the network', () async {
    online = false;
    final c = await start();
    final id = (await service(c).submit(sampleAnswer())).id;
    var j = await until(c, id, (j) => j.stage == AnalysisStage.waitingNetwork);
    expect(j.active, isTrue);
    expect(remote.bodies, isEmpty);

    online = true;
    service(c).networkBack();
    j = await until(c, id, (j) => j.stage == AnalysisStage.queued);
    expect(remote.bodies, hasLength(1));
  });

  test('offline with the pack, the phone scores the answer', () async {
    online = false;
    coach.ready = true;
    final c = await start();
    final id = (await service(c).submit(sampleAnswer())).id;
    final j = await until(c, id, (j) => j.stage == AnalysisStage.done);
    expect(j.engine, AnalysisEngine.device);
    final session = await db.sessionById(j.sessionId!);
    expect(session!.feedback!.source, FeedbackSource.onDeviceModel);
  });

  test('the daily limit falls back to the rubric and says so', () async {
    remote.submitError = const DailyLimitException(3);
    final c = await start();
    final id = (await service(c).submit(sampleAnswer())).id;
    final j = await until(c, id, (j) => j.stage == AnalysisStage.done);
    expect(j.limitReached, isTrue);
    expect(j.engine, AnalysisEngine.rules);
  });

  test('a failure can be retried, or scored by the estimate', () async {
    remote.submitError = Exception('server down');
    final c = await start(ruleFallback: false);
    final s = service(c);
    final id = (await s.submit(sampleAnswer())).id;
    await until(c, id, (j) => j.stage == AnalysisStage.failed);

    remote.submitError = null;
    final again = (await s.retry(id))!;
    // The failed attempt makes way for the new one.
    expect(c.read(analysisServiceProvider).job(id), isNull);
    expect((await db.analysisById(id))!.stage, AnalysisStage.cancelled.name);
    await until(c, again, (j) => j.stage == AnalysisStage.queued);

    // The learner stops waiting: the rubric scores it at once.
    await s.useEstimate(again);
    final j = job(c, again);
    expect(j.stage, AnalysisStage.done);
    expect(j.engine, AnalysisEngine.rules);
    expect(remote.cancelled, [again]);
  });

  test('a cancelled answer is not saved', () async {
    final c = await start();
    final s = service(c);
    final id = (await s.submit(sampleAnswer())).id;
    await until(c, id, (j) => j.stage == AnalysisStage.queued);
    await s.cancel(id);
    expect(job(c, id).stage, AnalysisStage.cancelled);
    expect(remote.cancelled, [id]);

    // A late result from the server changes nothing.
    remote.succeed(id);
    await poll(c);
    expect(job(c, id).stage, AnalysisStage.cancelled);
    expect(await db.watchSessions().first, isEmpty);
  });

  test('a blank answer is scored 0 at once, without the server', () async {
    final c = await start();
    final j = await service(c).submit(sampleAnswer(' '));
    expect(j.stage, AnalysisStage.done);
    expect(remote.bodies, isEmpty);
  });

  test('the diagnostic sets the levels once its analyses finish', () async {
    final c = await start();
    final s = service(c);
    final group = s.openGroup(AnalysisGroupKind.diagnostic);
    final id = (await s.submit(
      sampleAnswer(),
      purpose: AnalysisPurpose.diagnostic,
      groupId: group,
    )).id;
    await until(c, id, (j) => j.stage == AnalysisStage.queued);

    final reading = SessionRecord(
      type: TaskType.readAcademicPassage,
      title: 'Bees',
      level: 2,
      band: 4.5,
      createdAt: DateTime.utc(2026, 12, 23),
      points: 4,
      maxPoints: 5,
      blockers: const [],
      contentIds: const ['ra-l2-bees'],
    );
    await s.closeGroup(group, [reading]);
    expect(c.read(analysisServiceProvider).groups[group]!.finalized, isFalse);
    expect(await db.watchDiagnostics().first, isEmpty);

    remote.succeed(id, score: 5);
    await poll(c);
    await until(c, id, (j) => j.stage == AnalysisStage.done);
    final g = c.read(analysisServiceProvider).groups[group]!;
    expect(g.finalized, isTrue);
    expect(g.bands.keys, containsAll([Skill.reading, Skill.writing]));
    expect(await db.watchDiagnostics().first, hasLength(1));
    final levels = await db.watchLevels().first;
    expect(levels.keys, containsAll([Skill.reading, Skill.writing]));
  });

  test('after a restart, sent answers are followed to the end', () async {
    final first = await start();
    final id = (await service(first).submit(sampleAnswer())).id;
    await until(first, id, (j) => j.stage == AnalysisStage.queued);
    first.dispose();

    final c = await start();
    remote.succeed(id);
    await service(c).resume();
    await poll(c);
    final j = await until(c, id, (j) => j.stage == AnalysisStage.done);
    expect(j.engine, AnalysisEngine.server);
    expect(remote.bodies, hasLength(1), reason: 'not sent twice');
  });

  test(
    'a notification can open an analysis before the restart reload',
    () async {
      final first = await start();
      final id = (await service(first).submit(sampleAnswer())).id;
      // The server already has the result when the answer arrives.
      remote.succeed(id);
      await until(first, id, (j) => j.stage == AnalysisStage.done);
      first.dispose();

      final c = await start();
      final s = service(c);
      expect(c.read(analysisServiceProvider).job(id), isNull);
      expect(await s.ensureLoaded(id), isTrue);
      expect(job(c, id).sessionId, isNotNull, reason: 'opens the feedback');
      await s.resume();
      expect(c.read(analysisServiceProvider).job(id), isNotNull);
      expect(await s.ensureLoaded('no-such-id'), isFalse);
    },
  );
}
