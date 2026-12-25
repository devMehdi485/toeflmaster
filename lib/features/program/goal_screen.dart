import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/score_mapper.dart';
import '../../state/account_providers.dart';
import '../../state/program_providers.dart';
import '../../state/providers.dart';
import '../../ui/hero_panel.dart';
import '../../ui/labels.dart';
import '../../ui/motion.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import '../session/session_sheet.dart';

/// After the level test (and later from Settings or the program): the exam
/// date, the target band and the time per day, one question per page. The
/// program is built from them.
class GoalScreen extends ConsumerStatefulWidget {
  const GoalScreen({super.key});

  @override
  ConsumerState<GoalScreen> createState() => _GoalScreenState();
}

class _GoalScreenState extends ConsumerState<GoalScreen> {
  final _pages = PageController();
  int _step = 0;
  DateTime? _exam;
  bool _noDate = false;
  late double _target;
  late int _minutes;
  bool _building = false;

  static const _steps = 3;

  /// Changing the goal of an existing program (not the first time).
  late final bool _editing =
      ref.read(onboardingStageProvider) == OnboardingStage.done;

  @override
  void initState() {
    super.initState();
    final s = ref.read(settingsProvider);
    final today = _today();
    _exam = s.examDate != null && !s.examDate!.isBefore(today)
        ? s.examDate
        : null;
    _noDate = s.onboardingDone && _exam == null;
    _target = s.targetBand;
    _minutes = s.sessionMinutes;
  }

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  DateTime _today() {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day);
  }

  bool get _canContinue => _step != 0 || _exam != null || _noDate;

  void _go(int step) {
    setState(() => _step = step);
    _pages.animateToPage(
      step,
      duration: Motion.of(context, const Duration(milliseconds: 380)),
      curve: Motion.enterCurve,
    );
  }

  Future<void> _pickDate() async {
    final today = _today();
    final picked = await showDatePicker(
      context: context,
      initialDate: _exam ?? today.add(const Duration(days: 56)),
      firstDate: today,
      lastDate: today.add(const Duration(days: 730)),
      helpText: context.l10n.examDate,
    );
    if (picked != null) {
      await Haptics.select();
      setState(() {
        _exam = picked;
        _noDate = false;
      });
    }
  }

  Future<void> _create() async {
    // Long enough to read what is happening, skipped with reduced motion.
    final pause = Motion.of(context, const Duration(milliseconds: 1500));
    setState(() => _building = true);
    await Haptics.confirm();
    final notifier = ref.read(settingsProvider.notifier);
    await notifier.update(
      (s) => s.copyWith(
        examDate: () => _noDate ? null : _exam,
        targetBand: _target,
        sessionMinutes: _minutes,
        programStart: _today,
        onboardingDone: true,
      ),
    );
    // The goal follows the learner to another phone (best effort).
    unawaited(
      ref
          .read(authRepositoryProvider)
          .updateProfile(goalProfile(ref.read(settingsProvider)))
          .catchError((Object _) {}),
    );
    await ref.read(weekPlanBuilderProvider)();
    if (pause > Duration.zero) await Future<void>.delayed(pause);
    if (!mounted) return;
    if (_editing) {
      context.pop();
    } else {
      context.go('/');
      unawaited(context.push('/program'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (_building) return const _Building();
    final last = _step == _steps - 1;
    return PopScope(
      canPop: _step == 0 && _editing,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _step > 0) _go(_step - 1);
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: _step > 0
              ? IconButton(
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => _go(_step - 1),
                )
              : _editing
              ? const CloseButton()
              : null,
          title: _StepBar(step: _step, total: _steps),
        ),
        body: PageView(
          controller: _pages,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            _DateStep(
              exam: _exam,
              noDate: _noDate,
              onPick: _pickDate,
              onQuick: (weeks) {
                Haptics.select();
                setState(() {
                  _exam = _today().add(Duration(days: 7 * weeks));
                  _noDate = false;
                });
              },
              onNoDate: (v) {
                Haptics.select();
                setState(() {
                  _noDate = v;
                  if (v) _exam = null;
                });
              },
            ),
            _TargetStep(
              target: _target,
              onChanged: (v) {
                if (v != _target) Haptics.select();
                setState(() => _target = v);
              },
            ),
            _TimeStep(
              minutes: _minutes,
              onChanged: (v) {
                Haptics.select();
                setState(() => _minutes = v);
              },
            ),
          ],
        ),
        bottomNavigationBar: BottomActions(
          children: [
            FilledButton.icon(
              onPressed: !_canContinue
                  ? null
                  : last
                  ? _create
                  : () => _go(_step + 1),
              icon: Icon(
                last ? Icons.auto_awesome : Icons.arrow_forward_rounded,
                size: 20,
              ),
              label: Text(
                last
                    ? (_editing ? l.programUpdate : l.programCreate)
                    : l.actionNext,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Three segments that fill as the learner moves through the questions.
class _StepBar extends StatelessWidget {
  const _StepBar({required this.step, required this.total});
  final int step;
  final int total;

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.partOf(step + 1, total),
    child: Row(
      children: [
        for (var i = 0; i < total; i++) ...[
          if (i > 0) const SizedBox(width: 6),
          Expanded(
            child: AnimatedContainer(
              duration: Motion.of(context, Motion.surfaceEnter),
              height: 6,
              decoration: BoxDecoration(
                color: i <= step
                    ? context.brand.royal
                    : context.colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ],
      ],
    ),
  );
}

/// A page with a large question, a short line under it and its controls.
class _Question extends StatelessWidget {
  const _Question({
    required this.title,
    required this.body,
    required this.children,
  });

  final String title;
  final String body;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(
      Space.page,
      Space.lg,
      Space.page,
      Space.xl,
    ),
    children: [
      Reveal(child: Text(title, style: context.text.headlineMedium)),
      const SizedBox(height: Space.sm),
      Reveal(
        index: 1,
        child: Text(
          body,
          style: context.text.bodyLarge?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
      ),
      const SizedBox(height: Space.xl),
      for (final (i, c) in children.indexed) Reveal(index: 2 + i, child: c),
    ],
  );
}

class _DateStep extends StatelessWidget {
  const _DateStep({
    required this.exam,
    required this.noDate,
    required this.onPick,
    required this.onQuick,
    required this.onNoDate,
  });

  final DateTime? exam;
  final bool noDate;
  final VoidCallback onPick;
  final ValueChanged<int> onQuick;
  final ValueChanged<bool> onNoDate;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final today = DateTime.now();
    final days = exam == null
        ? null
        : DateTime(
            exam!.year,
            exam!.month,
            exam!.day,
          ).difference(DateTime(today.year, today.month, today.day)).inDays;
    return _Question(
      title: l.goalDateTitle,
      body: l.goalDateBody,
      children: [
        Pressable(
          child: AppCard(
            highlighted: exam != null,
            onTap: onPick,
            child: Row(
              children: [
                Icon(
                  Icons.event_outlined,
                  size: 28,
                  color: context.brand.royal,
                ),
                const SizedBox(width: Space.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        exam == null
                            ? l.goalDatePick
                            : DateFormat.yMMMMEEEEd(locale).format(exam!),
                        style: context.text.titleMedium,
                      ),
                      if (days != null)
                        Text(
                          l.examIn(days),
                          style: figures(
                            context.text.bodyMedium,
                            color: context.colors.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
        const SizedBox(height: Space.md),
        Wrap(
          spacing: Space.sm,
          runSpacing: Space.sm,
          children: [
            for (final (weeks, label) in [
              (4, l.goalInMonths(1)),
              (8, l.goalInMonths(2)),
              (13, l.goalInMonths(3)),
            ])
              ActionChip(
                avatar: const Icon(Icons.bolt_outlined, size: 18),
                label: Text(label),
                onPressed: () => onQuick(weeks),
              ),
          ],
        ),
        const SizedBox(height: Space.lg),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l.goalNoDate),
          subtitle: Text(l.goalNoDateHint),
          value: noDate,
          onChanged: onNoDate,
        ),
      ],
    );
  }
}

class _TargetStep extends ConsumerWidget {
  const _TargetStep({required this.target, required this.onChanged});
  final double target;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final bands = ref.watch(bandsProvider);
    final current = bands.isEmpty ? null : ScoreMapper.overallBand(bands);
    return _Question(
      title: l.goalTargetTitle,
      body: l.goalTargetBody,
      children: [
        HeroPanel(
          child: Column(
            children: [
              AnimatedSwitcher(
                duration: Motion.of(context, Motion.stateChange),
                transitionBuilder: (child, a) =>
                    ScaleTransition(scale: a, child: child),
                child: Text(
                  bandText(context, target),
                  key: ValueKey(target),
                  style: context.text.displayLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                l.goalTargetEquivalent(
                  ScoreMapper.formatTotal(target),
                  ScoreMapper.cefr(target).name.toUpperCase(),
                ),
                style: figures(context.text.titleSmall, color: Colors.white),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: Space.lg),
        Slider(
          value: target,
          min: 3,
          max: 6,
          divisions: 6,
          label: bandText(context, target),
          onChanged: onChanged,
        ),
        if (current != null)
          Text(
            l.goalTargetToday(bandText(context, current)),
            style: figures(
              context.text.bodyMedium,
              color: context.colors.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
      ],
    );
  }
}

class _TimeStep extends StatelessWidget {
  const _TimeStep({required this.minutes, required this.onChanged});
  final int minutes;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return _Question(
      title: l.goalTimeTitle,
      body: l.goalTimeBody,
      children: [
        for (final m in const [10, 30, 60])
          Padding(
            padding: const EdgeInsets.only(bottom: Space.md),
            child: Pressable(
              child: AppCard(
                highlighted: m == minutes,
                onTap: () => onChanged(m),
                child: Row(
                  children: [
                    SizedBox(
                      width: 64,
                      child: Text(
                        durationLabel(l, m),
                        style: figures(
                          context.text.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                          color: context.brand.royal,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            sessionFormat(l, m),
                            style: context.text.titleMedium,
                          ),
                          Text(
                            sessionFormatHint(l, m),
                            style: context.text.bodySmall?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AnimatedSwitcher(
                      duration: Motion.of(context, Motion.stateChange),
                      child: m == minutes
                          ? Icon(
                              Icons.check_circle,
                              key: const ValueKey(true),
                              color: context.brand.royal,
                            )
                          : const SizedBox(width: 24, key: ValueKey(false)),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Shown while the program is put together: what is being done, step by
/// step, then a tick.
class _Building extends StatelessWidget {
  const _Building();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(Space.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: Motion.of(
                    context,
                    const Duration(milliseconds: 1300),
                  ),
                  curve: Curves.easeInOutCubic,
                  builder: (context, v, _) => RingProgress(
                    value: v,
                    size: 96,
                    center: v < 1
                        ? Icon(
                            Icons.route_outlined,
                            size: 36,
                            color: context.brand.royal,
                          )
                        : Icon(
                            Icons.check_rounded,
                            size: 40,
                            color: context.brand.success,
                          ),
                  ),
                ),
                const SizedBox(height: Space.xl),
                for (final (i, text) in [
                  l.programBuildingResults,
                  l.programBuildingWeeks,
                  l.programBuildingReady,
                ].indexed)
                  Reveal(
                    index: 2 + 5 * i,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: Space.sm),
                      child: Text(
                        text,
                        style: i == 2
                            ? context.text.titleLarge
                            : context.text.bodyLarge?.copyWith(
                                color: context.colors.onSurfaceVariant,
                              ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
