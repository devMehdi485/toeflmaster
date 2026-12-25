import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/content_repository.dart';
import '../../domain/models.dart';
import '../../services/analysis/analysis_models.dart';
import '../../services/analysis/analysis_service.dart';
import '../../services/sound_service.dart';
import '../../state/diagnostic_draft.dart';
import '../../state/program_providers.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/widgets.dart';
import '../tasks/task_kit.dart';
import '../tasks/task_screens.dart';
import 'diagnostic_plan.dart';

/// Runs the diagnostic steps, then stores them and sets starting levels.
///
/// Progress is saved after every step ([DiagnosticDraft]): a learner who
/// leaves, or whose phone closes the app, picks up at the same step with
/// the same questions. On first launch the diagnostic must be finished
/// before anything else opens, so leaving only pauses it.
class DiagnosticFlowScreen extends ConsumerStatefulWidget {
  const DiagnosticFlowScreen({super.key});

  @override
  ConsumerState<DiagnosticFlowScreen> createState() =>
      _DiagnosticFlowScreenState();
}

class _DiagnosticFlowScreenState extends ConsumerState<DiagnosticFlowScreen> {
  List<TaskContent>? _steps;
  DiagnosticDraft? _draft;
  bool _saving = false;

  AnalysisService get _analyses => ref.read(analysisServiceProvider.notifier);

  /// First launch: the diagnostic can be paused, never skipped.
  bool get _required =>
      ref.read(onboardingStageProvider) != OnboardingStage.done;

  /// The saved diagnostic if there is one, else a new draw.
  void _start(ContentBank bank) {
    final saved = ref.read(diagnosticDraftProvider);
    if (saved != null) {
      final steps = [
        for (final s in saved.steps)
          contentFromIds(bank, s.type, s.ids, level: s.level),
      ];
      // The bank changed under a saved step: draw that step again.
      final fresh = DiagnosticPlan.draw(bank, seen: ref.read(seenIdsProvider));
      _steps = [
        for (var i = 0; i < steps.length; i++)
          steps[i] ?? fresh[i.clamp(0, fresh.length - 1)],
      ];
      _draft = saved;
      return;
    }
    final steps = DiagnosticPlan.draw(bank, seen: ref.read(seenIdsProvider));
    final draft = DiagnosticDraft(
      groupId: _analyses.openGroup(AnalysisGroupKind.diagnostic),
      steps: [
        for (final c in steps)
          DraftStep(type: c.type, level: c.level, ids: c.ids),
      ],
      index: 0,
      records: const [],
      startedAt: DateTime.now(),
    );
    _steps = steps;
    _draft = draft;
    // Called while building: store it once the frame is done.
    unawaited(
      Future(() => ref.read(diagnosticDraftProvider.notifier).save(draft)),
    );
  }

  Future<void> _quit() async {
    final l = context.l10n;
    if (_required) {
      final pause = await confirmQuit(
        context,
        title: l.diagnosticPauseTitle,
        body: l.diagnosticPauseBody,
        stay: l.diagnosticPauseStay,
        leave: l.diagnosticPauseLeave,
      );
      if (pause && mounted) context.go('/welcome');
      return;
    }
    if (!await confirmQuit(context) || !mounted) return;
    await _analyses.abandonGroup(_draft!.groupId);
    await ref.read(diagnosticDraftProvider.notifier).clear();
    if (mounted) context.pop();
  }

  Future<void> _stepDone(TaskOutcome? outcome) async {
    final draft = _draft!.advance(outcome?.record);
    if (draft.index < _steps!.length) {
      await ref.read(diagnosticDraftProvider.notifier).save(draft);
      if (mounted) setState(() => _draft = draft);
      return;
    }
    setState(() => _saving = true);
    final recorder = ref.read(sessionRecorderProvider);
    for (final r in draft.records) {
      await recorder.record(r, isDiagnostic: true);
    }
    // Sets the starting levels now, or when the last analysis finishes.
    await _analyses.closeGroup(draft.groupId, draft.records);
    await ref.read(diagnosticDraftProvider.notifier).clear();
    await ref
        .read(settingsProvider.notifier)
        .update((s) => s.copyWith(diagnosticCompleted: true));
    if (!mounted) return;
    unawaited(ref.read(soundServiceProvider).play(Sfx.moduleDone));
    context.pushReplacement(
      '/diagnostic/results',
      extra: DiagnosticResult(groupId: draft.groupId),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final bank = ref.watch(contentBankProvider);
    if (_steps == null && bank.hasValue) _start(bank.value!);
    final steps = _steps;
    final draft = _draft;
    if (bank.hasError) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: Text(l.loadError)),
      );
    }
    if (steps == null || draft == null || _saving) {
      return Scaffold(
        body: SafeArea(
          child: WaitingNote(message: _saving ? l.diagnosticSaving : null),
        ),
      );
    }
    final index = draft.index.clamp(0, steps.length - 1);
    return taskView(
      steps[index],
      TaskViewArgs(
        mode: PracticeMode.timed,
        badge: '${l.levelTestTitle} • ${l.partOf(index + 1, steps.length)}',
        onDone: _stepDone,
        onQuit: _quit,
        onSkip: () => _stepDone(null),
        purpose: AnalysisPurpose.diagnostic,
        groupId: draft.groupId,
      ),
      key: ValueKey(index),
    );
  }
}
