import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/adaptive_engine.dart';
import '../../domain/models.dart';
import '../../domain/score_mapper.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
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
  const _StepResult(this.id, this.record, this.module);
  final int id;
  final SessionRecord record;
  final int module;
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
    if (await confirmQuit(context) && mounted) context.pop();
  }

  Future<void> _stepDone(TaskOutcome? outcome) async {
    if (outcome != null) {
      final id = await ref
          .read(sessionRecorderProvider)
          .record(outcome.record, adapt: false);
      _results.add(_StepResult(id, outcome.record, _module));
    }
    if (!mounted) return;
    if (_index < _steps.length - 1) {
      setState(() => _index++);
      return;
    }
    if (_module == 1 && _plan.adaptive) {
      final m1 = _results.where((r) => r.module == 1).map((r) => r.record);
      final accuracy = _accuracy(m1);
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
    final recorder = ref.read(sessionRecorderProvider);
    if (_results.isNotEmpty) {
      await recorder.adaptLevel(
        widget.skill,
        _accuracy(_results.map((r) => r.record)),
      );
    }
    if (widget.planDay != null) {
      await ref.read(databaseProvider).markDayDone(widget.planDay!);
    }
    if (mounted) setState(() => _phase = _Phase.summary);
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
        return const Scaffold(body: SafeArea(child: CenteredLoader()));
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
        ),
        key: ValueKey('$_module-$_index'),
      ),
      _Phase.between => _between(context),
      _Phase.summary => _summary(context),
      _ => Scaffold(
        body: SafeArea(child: CenteredLoader(message: l.sectionComplete)),
      ),
    };
  }

  Widget _between(BuildContext context) {
    final l = context.l10n;
    final harder = _moduleLevel > _startLevel;
    final easier = _moduleLevel < _startLevel;
    final m1 = _results
        .where((r) => r.module == 1)
        .map((r) => r.record)
        .toList();
    final pct = (_accuracy(m1) * 100).round();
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
    final bands = _results.map((r) => r.record.band).toList();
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
            AppCard(
              padding: const EdgeInsets.symmetric(
                horizontal: Space.lg,
                vertical: Space.md,
              ),
              onTap: r.record.feedback != null
                  ? () => context.push('/feedback/${r.id}')
                  : null,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          r.record.type.officialName,
                          style: context.text.titleMedium,
                        ),
                        Text(
                          '${_plan.adaptive ? '${l.moduleLabel(r.module)} • ' : ''}${l.levelN(r.record.level)}',
                          style: context.text.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Text(
                    l.pointsOutOf(
                      _fmt(r.record.points),
                      r.record.maxPoints.toInt().toString(),
                    ),
                    style: monoStyle(
                      context,
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: Space.sm),
                  Pill.royal(context, bandText(context, r.record.band)),
                  if (r.record.feedback != null)
                    const Icon(Icons.chevron_right),
                ],
              ),
            ),
            const SizedBox(height: Space.sm),
          ],
        ],
      ),
    );
  }

  static String _fmt(double v) =>
      v % 1 == 0 ? v.toInt().toString() : v.toStringAsFixed(1);
}
