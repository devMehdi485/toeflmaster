import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/adaptive_engine.dart';
import '../../domain/models.dart';
import '../../domain/score_mapper.dart';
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

  Future<void> _quit() async {
    if (await confirmQuit(context) && mounted) context.pop();
  }

  Future<void> _stepDone(TaskOutcome? outcome) async {
    if (outcome != null) _records.add(outcome.record);
    if (_index < _steps!.length - 1) {
      setState(() => _index++);
      return;
    }
    setState(() => _saving = true);
    final recorder = ref.read(sessionRecorderProvider);
    for (final r in _records) {
      await recorder.record(r, isDiagnostic: true);
    }
    final bands = <Skill, double>{};
    for (final skill in Skill.values) {
      final b = _records
          .where((r) => r.skill == skill)
          .map((r) => r.band)
          .toList();
      if (b.isNotEmpty) {
        bands[skill] = ScoreMapper.roundBand(
          b.reduce((x, y) => x + y) / b.length,
        );
      }
    }
    final blockers = AdaptiveEngine.dominantBlockers(
      _records.expand((r) => r.blockers).toList(),
      limit: 3,
    );
    await recorder.setStartingLevels(bands);
    await recorder.recordDiagnostic(bands, blockers);
    if (!mounted) return;
    context.pushReplacement(
      '/diagnostic/results',
      extra: DiagnosticResult(bands: bands, blockers: blockers),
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
          child: CenteredLoader(message: _saving ? l.diagnosticSaving : null),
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
      ),
      key: ValueKey(_index),
    );
  }
}
