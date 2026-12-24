import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../services/analysis/analysis_models.dart';
import '../../services/analysis/analysis_service.dart';
import '../../services/sound_service.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/widgets.dart';
import '../tasks/task_kit.dart';
import '../tasks/task_screens.dart';
import 'diagnostic_plan.dart';

/// Runs the diagnostic steps, then stores them and sets starting levels.
class DiagnosticFlowScreen extends ConsumerStatefulWidget {
  const DiagnosticFlowScreen({super.key});

  @override
  ConsumerState<DiagnosticFlowScreen> createState() =>
      _DiagnosticFlowScreenState();
}

class _DiagnosticFlowScreenState extends ConsumerState<DiagnosticFlowScreen> {
  List<TaskContent>? _steps;
  int _index = 0;
  final List<SessionRecord> _records = [];
  bool _saving = false;

  /// Writing and Speaking answers join this group while they are analysed;
  /// the starting levels are set once they all have a score.
  late final String _group;

  AnalysisService get _analyses => ref.read(analysisServiceProvider.notifier);

  @override
  void initState() {
    super.initState();
    _group = _analyses.openGroup(AnalysisGroupKind.diagnostic);
  }

  Future<void> _quit() async {
    if (!await confirmQuit(context) || !mounted) return;
    await _analyses.abandonGroup(_group);
    if (mounted) context.pop();
  }

  Future<void> _stepDone(TaskOutcome? outcome) async {
    final record = outcome?.record;
    if (record != null) _records.add(record);
    if (_index < _steps!.length - 1) {
      setState(() => _index++);
      return;
    }
    setState(() => _saving = true);
    final recorder = ref.read(sessionRecorderProvider);
    for (final r in _records) {
      await recorder.record(r, isDiagnostic: true);
    }
    // Sets the starting levels now, or when the last analysis finishes.
    await _analyses.closeGroup(_group, _records);
    if (!mounted) return;
    unawaited(ref.read(soundServiceProvider).play(Sfx.moduleDone));
    context.pushReplacement(
      '/diagnostic/results',
      extra: DiagnosticResult(groupId: _group),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final bank = ref.watch(contentBankProvider);
    if (_steps == null && bank.hasValue) {
      _steps = DiagnosticPlan.contents(bank.value!);
    }
    final steps = _steps;
    if (bank.hasError) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: Text(l.loadError)),
      );
    }
    if (steps == null || _saving) {
      return Scaffold(
        body: SafeArea(
          child: WaitingNote(message: _saving ? l.diagnosticSaving : null),
        ),
      );
    }
    final step = steps[_index];
    return taskView(
      step,
      TaskViewArgs(
        mode: PracticeMode.timed,
        badge: '${l.diagnosticTitle} • ${l.partOf(_index + 1, steps.length)}',
        onDone: _stepDone,
        onQuit: _quit,
        onSkip: () => _stepDone(null),
        purpose: AnalysisPurpose.diagnostic,
        groupId: _group,
      ),
      key: ValueKey(_index),
    );
  }
}
