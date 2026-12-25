import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models.dart';
import 'providers.dart';

/// One step of a diagnostic in progress: the bank items it was drawn with.
class DraftStep {
  const DraftStep({required this.type, required this.level, required this.ids});

  final TaskType type;
  final int level;
  final List<String> ids;

  Map<String, dynamic> toJson() => {
    'type': type.name,
    'level': level,
    'ids': ids,
  };

  factory DraftStep.fromJson(Map<String, dynamic> j) => DraftStep(
    type: TaskType.values.byName(j['type'] as String),
    level: j['level'] as int,
    ids: [for (final id in j['ids'] as List) id as String],
  );
}

/// A diagnostic started but not finished, kept on this phone so the
/// learner picks it up where they left it, with the same questions.
class DiagnosticDraft {
  const DiagnosticDraft({
    required this.groupId,
    required this.steps,
    required this.index,
    required this.records,
    required this.startedAt,
  });

  /// The analysis group the Writing and Speaking answers join.
  final String groupId;
  final List<DraftStep> steps;

  /// The step to do next.
  final int index;

  /// Results of the steps done, stored when the diagnostic ends.
  final List<SessionRecord> records;
  final DateTime startedAt;

  DiagnosticDraft advance(SessionRecord? record) => DiagnosticDraft(
    groupId: groupId,
    steps: steps,
    index: index + 1,
    records: [...records, ?record],
    startedAt: startedAt,
  );

  Map<String, dynamic> toJson() => {
    'groupId': groupId,
    'steps': [for (final s in steps) s.toJson()],
    'index': index,
    'records': [for (final r in records) recordToJson(r)],
    'startedAt': startedAt.toIso8601String(),
  };

  factory DiagnosticDraft.fromJson(Map<String, dynamic> j) => DiagnosticDraft(
    groupId: j['groupId'] as String,
    steps: [
      for (final s in j['steps'] as List)
        DraftStep.fromJson(s as Map<String, dynamic>),
    ],
    index: j['index'] as int,
    records: [
      for (final r in j['records'] as List)
        recordFromJson(r as Map<String, dynamic>),
    ],
    startedAt: DateTime.parse(j['startedAt'] as String),
  );

  static Map<String, dynamic> recordToJson(SessionRecord r) => {
    'type': r.type.name,
    'title': r.title,
    'level': r.level,
    'band': r.band,
    'createdAt': r.createdAt.toIso8601String(),
    'points': r.points,
    'maxPoints': r.maxPoints,
    'blockers': [for (final b in r.blockers) b.name],
    'contentIds': r.contentIds,
    if (r.feedback != null) 'feedback': r.feedback!.toJson(),
  };

  static SessionRecord recordFromJson(Map<String, dynamic> j) => SessionRecord(
    type: TaskType.values.byName(j['type'] as String),
    title: j['title'] as String,
    level: j['level'] as int,
    band: (j['band'] as num).toDouble(),
    createdAt: DateTime.parse(j['createdAt'] as String),
    points: (j['points'] as num).toDouble(),
    maxPoints: (j['maxPoints'] as num).toDouble(),
    blockers: [
      for (final b in j['blockers'] as List) ?Blocker.values.asNameMap()[b],
    ],
    contentIds: [for (final id in j['contentIds'] as List) id as String],
    feedback: j['feedback'] == null
        ? null
        : CoachFeedback.fromJson(j['feedback'] as Map<String, dynamic>),
  );
}

/// The diagnostic in progress on this phone, or null.
class DiagnosticDraftNotifier extends Notifier<DiagnosticDraft?> {
  static const _key = 'diagnosticDraft';

  @override
  DiagnosticDraft? build() {
    final raw = ref.watch(sharedPreferencesProvider).getString(_key);
    if (raw == null) return null;
    try {
      return DiagnosticDraft.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      // A draft from an older version that no longer reads: start again.
      return null;
    }
  }

  Future<void> save(DiagnosticDraft draft) async {
    state = draft;
    await ref
        .read(sharedPreferencesProvider)
        .setString(_key, jsonEncode(draft.toJson()));
  }

  Future<void> clear() async {
    state = null;
    await ref.read(sharedPreferencesProvider).remove(_key);
  }
}

final diagnosticDraftProvider =
    NotifierProvider<DiagnosticDraftNotifier, DiagnosticDraft?>(
      DiagnosticDraftNotifier.new,
    );
