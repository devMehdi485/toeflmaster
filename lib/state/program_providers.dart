import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/database.dart';
import '../domain/models.dart';
import '../domain/revision_plan.dart';
import '../domain/study_program.dart';
import 'diagnostic_draft.dart';
import 'progress_providers.dart';
import 'providers.dart';

/// The first steps, in order: the diagnostic, then the goal, then the app.
enum OnboardingStage { diagnostic, goal, done }

/// Where the learner is in the first steps; null while the history loads.
///
/// The diagnostic counts once its last step is answered on this phone, or
/// once one is in the (synced) history. Until then nothing else opens.
final onboardingStageProvider = Provider<OnboardingStage?>((ref) {
  final (onboarded, answered) = ref.watch(
    settingsProvider.select((s) => (s.onboardingDone, s.diagnosticCompleted)),
  );
  final inHistory = ref.watch(diagnosticDoneProvider);
  if (!inHistory.hasValue) return null;
  if (!answered && !inHistory.value!) return OnboardingStage.diagnostic;
  return onboarded ? OnboardingStage.done : OnboardingStage.goal;
});

/// Diagnostics in the history, newest first.
final diagnosticHistoryProvider = StreamProvider<List<DiagnosticEntry>>(
  (ref) => ref.watch(databaseProvider).watchDiagnostics(),
);

/// The learner's program, recomputed whenever the results, the goal or the
/// day change; null until the goal is set.
final programProvider = Provider<StudyProgram?>((ref) {
  final s = ref.watch(settingsProvider);
  if (!s.onboardingDone) return null;
  final now = ref.watch(clockProvider)();
  final latest = ref.watch(diagnosticHistoryProvider).value?.firstOrNull;
  return StudyProgram.build(
    start: s.programStart ?? latest?.createdAt ?? now,
    examDate: s.examDate,
    targetBand: s.targetBand,
    bands: ref.watch(bandsProvider),
    dailyMinutes: s.sessionMinutes,
    today: now,
  );
});

/// The phase this week's plan is built for.
/// The skill the program works on most this week, or null without one.
final programFocusProvider = Provider<Skill?>(
  (ref) => ref.watch(programProvider.select((p) => p?.currentWeek.focus)),
);

final programPhaseProvider = Provider<ProgramPhase>(
  (ref) =>
      ref.watch(programProvider.select((p) => p?.phase)) ??
      ProgramPhase.foundations,
);

/// Builds this week's plan for the program's current phase and stores it.
final weekPlanBuilderProvider = Provider<Future<void> Function()>(
  (ref) =>
      () => _rebuildWeekPlan(ref),
);

Future<void> _rebuildWeekPlan(Ref ref) async {
  final latest = ref.read(diagnosticHistoryProvider).value?.firstOrNull;
  final blockers = [
    ...ref.read(recurringBlockersProvider),
    for (final name in (latest?.blockers ?? '').split(','))
      ?Blocker.values.asNameMap()[name],
  ];
  await ref
      .read(databaseProvider)
      .replacePlan(
        const RevisionPlanner().build(
          bands: ref.read(bandsProvider),
          blockers: blockers.toSet().toList(),
          phase: ref.read(programPhaseProvider),
          focus: ref.read(programFocusProvider),
        ),
      );
  ref.read(sessionRecorderProvider).onChanged?.call();
}

/// Starts a new week's plan when the program enters a new week or phase
/// (watched by the app while it runs).
final programWeekKeeperProvider = Provider<void>((ref) {
  const key = 'planWeek';
  ref.listen<String?>(
    programProvider.select(
      (p) => p == null
          ? null
          : '${p.start.toIso8601String()}#${p.currentWeek.number}'
                '#${p.phase.name}',
    ),
    (_, week) {
      if (week == null) return;
      final prefs = ref.read(sharedPreferencesProvider);
      if (prefs.getString(key) == week) return;
      unawaited(prefs.setString(key, week));
      unawaited(ref.read(weekPlanBuilderProvider)());
    },
    fireImmediately: true,
  );
});

/// Forgets the first steps on this phone (sign-out, another account, a
/// reset): the next learner starts with the diagnostic.
final firstStepsResetProvider = Provider<Future<void> Function()>(
  (ref) => () async {
    await ref.read(diagnosticDraftProvider.notifier).clear();
    await ref.read(sharedPreferencesProvider).remove('planWeek');
    await ref
        .read(settingsProvider.notifier)
        .update(
          (s) => s.copyWith(
            onboardingDone: false,
            diagnosticCompleted: false,
            programStart: () => null,
          ),
        );
  },
);
