import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/adaptive_engine.dart';
import '../../domain/models.dart';
import '../../domain/score_mapper.dart';
import '../../services/analysis/analysis_models.dart';
import '../../services/analysis/analysis_service.dart';
import '../../services/sound_service.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import '../analysis/analysis_widgets.dart';
import '../tasks/task_kit.dart';
import '../tasks/task_screens.dart';
import 'section_plan.dart';

enum _Phase { loading, running, between, saving, summary }

/// A timed section: Module 1, then an easier or harder Module 2 for
/// Reading and Listening.
class SectionFlowScreen extends ConsumerStatefulWidget {
  const SectionFlowScreen({super.key, required this.skill, this.planDay});
  final Skill skill;
  final int? planDay;

  @override
  ConsumerState<SectionFlowScreen> createState() => _SectionFlowScreenState();
}

class _StepResult {
  const _StepResult(this.id, this.record, this.module) : analysisId = null;
  const _StepResult.analysing(this.analysisId, this.module)
    : id = null,
      record = null;
  final int? id;
  final SessionRecord? record;
  final int module;

  /// A Writing or Speaking answer scored in the background.
  final String? analysisId;
}

class _SectionFlowScreenState extends ConsumerState<SectionFlowScreen> {
  late final SectionPlan _plan = SectionPlan.forSkill(widget.skill);
  _Phase _phase = _Phase.loading;
  int _module = 1;
  int _startLevel = 1;
  int _moduleLevel = 1;
  List<TaskContent> _steps = const [];
  int _index = 0;
  final List<_StepResult> _results = [];
  final Set<String> _used = {};

  /// The level moves once the section's analyses have a score.
  late final String _group;

  AnalysisService get _analyses => ref.read(analysisServiceProvider.notifier);

  @override
  void initState() {
    super.initState();
    _group = _analyses.openGroup(
      AnalysisGroupKind.section,
      skill: widget.skill,
      planDay: widget.planDay,
    );
  }

  Iterable<SessionRecord> _records({int? module}) => [
    for (final r in _results)
      if (r.record != null && (module == null || r.module == module)) r.record!,
  ];

  List<TaskContent> _pick(List<TaskType> types, int level) {
    final bank = ref.read(contentBankProvider).value!;
    final seen = {...ref.read(seenIdsProvider), ..._used};
    final out = <TaskContent>[];
    for (final t in types) {
      final c = pickContent(
        bank,
        t,
        level,
        seen: {...seen, for (final p in out) ...p.ids},
      );
      out.add(c);
    }
    _used.addAll(out.expand((c) => c.ids));
    return out;
  }

  Future<void> _quit() async {
    if (!await confirmQuit(context) || !mounted) return;
    await _analyses.abandonGroup(_group);
    if (mounted) context.pop();
  }

  Future<void> _stepDone(TaskOutcome? outcome) async {
    final record = outcome?.record;
    if (record != null) {
      final id = await ref
          .read(sessionRecorderProvider)
          .record(record, adapt: false);
      _results.add(_StepResult(id, record, _module));
    } else if (outcome?.analysisId != null) {
      _results.add(_StepResult.analysing(outcome!.analysisId, _module));
    }
    if (!mounted) return;
    if (_index < _steps.length - 1) {
      setState(() => _index++);
      return;
    }
    if (_module == 1 && _plan.adaptive) {
      final accuracy = _accuracy(_records(module: 1));
      final next = const AdaptiveEngine().nextLevel(
        current: _startLevel,
        accuracy: accuracy,
      );
      setState(() {
        _module = 2;
        _moduleLevel = next;
        _steps = _pick(_plan.module2, next);
        _index = 0;
        _phase = _Phase.between;
      });
      return;
    }
    setState(() => _phase = _Phase.saving);
    // Adapts the level now, or when the last analysis has its score.
    await _analyses.closeGroup(_group, _records().toList());
    if (widget.planDay != null) {
      await ref.read(databaseProvider).markDayDone(widget.planDay!);
    }
    if (!mounted) return;
    unawaited(ref.read(soundServiceProvider).play(Sfx.moduleDone));
    setState(() => _phase = _Phase.summary);
  }

  static double _accuracy(Iterable<SessionRecord> records) {
    final max = records.fold<double>(0, (n, r) => n + r.maxPoints);
    return max == 0 ? 0 : records.fold<double>(0, (n, r) => n + r.points) / max;
  }

  String _badge(BuildContext context) {
    final l = context.l10n;
    final module = _plan.adaptive ? '${l.moduleLabel(_module)} • ' : '';
    return '$module${l.levelN(_moduleLevel)} • ${l.itemOf(_index + 1, _steps.length)}';
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (_phase == _Phase.loading) {
      final bank = ref.watch(contentBankProvider);
      final levels = ref.watch(levelsProvider);
      if (bank.hasValue && levels.hasValue) {
        _startLevel = levels.value![widget.skill] ?? 1;
        _moduleLevel = _startLevel;
        _steps = _pick(_plan.module1, _startLevel);
        _phase = _Phase.running;
      } else {
        return const Scaffold(body: SafeArea(child: WaitingNote()));
      }
    }
    return switch (_phase) {
      _Phase.running => taskView(
        _steps[_index],
        TaskViewArgs(
          mode: PracticeMode.timed,
          badge: _badge(context),
          onDone: _stepDone,
          onQuit: _quit,
          onSkip: () => _stepDone(null),
          purpose: AnalysisPurpose.section,
          groupId: _group,
        ),
        key: ValueKey('$_module-$_index'),
      ),
      _Phase.between => _between(context),
      _Phase.summary => _summary(context),
      _ => Scaffold(
        body: SafeArea(child: WaitingNote(message: l.sectionComplete)),
      ),
    };
  }

  Widget _between(BuildContext context) {
    final l = context.l10n;
    final harder = _moduleLevel > _startLevel;
    final easier = _moduleLevel < _startLevel;
    final pct = (_accuracy(_records(module: 1)) * 100).round();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(l.moduleComplete(1)),
        actions: [
          IconButton(
            tooltip: l.quitLeave,
            onPressed: _quit,
            icon: const Icon(Icons.close),
          ),
        ],
      ),
      bottomNavigationBar: BottomActions(
        children: [
          FilledButton(
            onPressed: () => setState(() => _phase = _Phase.running),
            child: Text(l.actionContinue),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: [
          AppCard(
            highlighted: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$pct%',
                  style: monoStyle(
                    context,
                    size: 28,
                    color: context.brand.royal,
                  ),
                ),
                const SizedBox(height: Space.sm),
                Pill.royal(
                  context,
                  '${l.moduleLabel(2)} • ${harder
                      ? l.adaptiveHarder
                      : easier
                      ? l.adaptiveEasier
                      : l.adaptiveSame}',
                  icon: harder
                      ? Icons.trending_up
                      : easier
                      ? Icons.trending_down
                      : Icons.trending_flat,
                ),
                const SizedBox(height: Space.md),
                Text(l.module2Intro, style: context.text.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _summary(BuildContext context) {
    final l = context.l10n;
    final group = ref.watch(
      analysisServiceProvider.select((s) => s.groups[_group]),
    );
    final pending = ref.watch(
      analysisServiceProvider.select(
        (s) => [
          for (final j in s.inGroup(_group))
            if (j.active) j,
        ],
      ),
    );
    // Every score so far: the objective tasks and the analyses done.
    final bands = [
      for (final r in group?.records ?? const <GroupRecord>[]) r.band,
    ];
    final band = bands.isEmpty
        ? 1.0
        : ScoreMapper.roundBand(bands.reduce((a, b) => a + b) / bands.length);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(l.sectionComplete),
      ),
      bottomNavigationBar: BottomActions(
        children: [
          FilledButton(
            onPressed: () => context.go('/'),
            child: Text(l.backToDashboard),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.sectionBand(widget.skill.label(l)),
                  style: context.text.labelLarge?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: Space.xs),
                if (pending.isNotEmpty)
                  PendingAnalyses(jobs: pending, body: l.sectionPendingBody)
                else
                  BandFigure(band: band),
                const SizedBox(height: Space.sm),
                Wrap(
                  spacing: Space.sm,
                  runSpacing: Space.sm,
                  children: [
                    Pill.amber(context, l.pedagogicalEstimate),
                    Pill.royal(
                      context,
                      l.cefrLevel(ScoreMapper.cefr(band).name.toUpperCase()),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: Space.lg),
          for (final r in _results) ...[
            if (r.analysisId != null)
              AnalysisResultRow(
                analysisId: r.analysisId!,
                subtitle: _plan.adaptive ? l.moduleLabel(r.module) : null,
              )
            else
              _row(context, r),
            const SizedBox(height: Space.sm),
          ],
        ],
      ),
    );
  }

  Widget _row(BuildContext context, _StepResult r) {
    final l = context.l10n;
    final record = r.record!;
    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.lg,
        vertical: Space.md,
      ),
      onTap: record.feedback != null
          ? () => context.push('/feedback/${r.id}')
          : null,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(record.type.officialName, style: context.text.titleMedium),
                Text(
                  '${_plan.adaptive ? '${l.moduleLabel(r.module)} • ' : ''}${l.levelN(record.level)}',
                  style: context.text.bodySmall,
                ),
              ],
            ),
          ),
          Text(
            l.pointsOutOf(
              _fmt(record.points),
              record.maxPoints.toInt().toString(),
            ),
            style: monoStyle(context, color: context.colors.onSurfaceVariant),
          ),
          const SizedBox(width: Space.sm),
          Pill.royal(context, bandText(context, record.band)),
          if (record.feedback != null) const Icon(Icons.chevron_right),
        ],
      ),
    );
  }

  static String _fmt(double v) =>
      v % 1 == 0 ? v.toInt().toString() : v.toStringAsFixed(1);
}
