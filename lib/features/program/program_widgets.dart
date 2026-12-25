import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../domain/revision_plan.dart';
import '../../domain/study_program.dart';
import '../../l10n/app_localizations.dart';
import '../../ui/labels.dart';
import '../../ui/motion.dart';
import '../../ui/theme.dart';

String phaseName(AppLocalizations l, ProgramPhase p) => switch (p) {
  ProgramPhase.foundations => l.phaseFoundations,
  ProgramPhase.strengthening => l.phaseStrengthening,
  ProgramPhase.simulation => l.phaseSimulation,
  ProgramPhase.finalStretch => l.phaseFinalStretch,
};

String phaseHint(AppLocalizations l, ProgramPhase p) => switch (p) {
  ProgramPhase.foundations => l.phaseFoundationsHint,
  ProgramPhase.strengthening => l.phaseStrengtheningHint,
  ProgramPhase.simulation => l.phaseSimulationHint,
  ProgramPhase.finalStretch => l.phaseFinalStretchHint,
};

/// One colour per phase, from calm to intense.
Color phaseColor(BuildContext context, ProgramPhase p) => switch (p) {
  ProgramPhase.foundations => context.brand.royal.withValues(alpha: 0.45),
  ProgramPhase.strengthening => context.brand.royal,
  ProgramPhase.simulation => const Color(0xFF4338CA),
  ProgramPhase.finalStretch => const Color(0xFFF5B301),
};

/// "12 – 18 Jan".
String dayRange(BuildContext context, DateTime a, DateTime b) {
  final f = DateFormat.MMMd(Localizations.localeOf(context).toLanguageTag());
  return '${f.format(a)} – ${f.format(b)}';
}

/// The program's phases as one bar, each segment as long as the phase,
/// with a marker on today.
class PhaseTimeline extends StatelessWidget {
  const PhaseTimeline({super.key, required this.program});
  final StudyProgram program;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final phases = program.phases;
    int days(ProgramPhase p) {
      final r = program.rangeOf(p)!;
      return r.$2.difference(r.$1).inDays + 1;
    }

    return Semantics(
      label: phaseName(l, program.phase),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LayoutBuilder(
            builder: (context, box) => SizedBox(
              height: 22,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: AlignmentDirectional.centerStart,
                children: [
                  Row(
                    children: [
                      for (final (i, p) in phases.indexed) ...[
                        if (i > 0) const SizedBox(width: 3),
                        Expanded(
                          flex: days(p),
                          child: Container(
                            height: 10,
                            decoration: BoxDecoration(
                              color: phaseColor(context, p),
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: program.elapsed),
                    duration: Motion.of(context, Motion.gauge),
                    curve: Motion.gaugeCurve,
                    builder: (context, v, child) => PositionedDirectional(
                      start: (box.maxWidth - 22) * v,
                      child: child!,
                    ),
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: context.colors.surface,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: context.colors.onSurface,
                          width: 3,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: Space.md),
          Wrap(
            spacing: Space.lg,
            runSpacing: Space.xs,
            children: [
              for (final p in phases)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: phaseColor(context, p),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: Space.xs),
                    Text(
                      phaseName(l, p),
                      style: p == program.phase
                          ? context.text.labelLarge
                          : context.text.labelMedium?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The seven days of this week's plan: done, today, to come.
class WeekDays extends StatelessWidget {
  const WeekDays({super.key, required this.plan, this.onToday});
  final List<RevisionDay> plan;
  final VoidCallback? onToday;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final today = RevisionPlanner.today(plan)?.day;
    return Column(
      children: [
        for (final (i, d) in plan.indexed)
          Reveal(
            index: i,
            child: _DayRow(
              day: d,
              isToday: d.day == today,
              onTap: d.day == today ? onToday : null,
              label: '${d.skill.label(l)} • ${focusLabel(l, d.focus)}',
            ),
          ),
      ],
    );
  }
}

class _DayRow extends StatelessWidget {
  const _DayRow({
    required this.day,
    required this.isToday,
    required this.label,
    this.onTap,
  });

  final RevisionDay day;
  final bool isToday;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final done = day.done;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(Radii.md),
      child: Container(
        constraints: const BoxConstraints(minHeight: 56),
        margin: const EdgeInsets.only(bottom: Space.xs),
        padding: const EdgeInsets.symmetric(
          horizontal: Space.md,
          vertical: Space.sm,
        ),
        decoration: BoxDecoration(
          color: isToday ? context.brand.royalTint : null,
          borderRadius: BorderRadius.circular(Radii.md),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: done
                    ? context.brand.success
                    : isToday
                    ? context.brand.royal
                    : context.colors.surfaceContainerHigh,
              ),
              child: done
                  ? const Icon(Icons.check, size: 18, color: Colors.white)
                  : Text(
                      '${day.day}',
                      style: figures(
                        context.text.labelLarge,
                        color: isToday
                            ? Colors.white
                            : context.colors.onSurfaceVariant,
                      ),
                    ),
            ),
            const SizedBox(width: Space.md),
            Icon(
              day.skill.icon,
              size: 20,
              color: done
                  ? context.colors.onSurfaceVariant
                  : context.brand.royal,
            ),
            const SizedBox(width: Space.sm),
            Expanded(
              child: Text(
                label,
                style: context.text.bodyMedium?.copyWith(
                  color: done ? context.colors.onSurfaceVariant : null,
                  decoration: done ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
            if (isToday)
              Text(
                l.today,
                style: context.text.labelLarge?.copyWith(
                  color: context.brand.royal,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// A week to come: its number, dates, phase and focus skill.
class UpcomingWeek extends StatelessWidget {
  const UpcomingWeek({super.key, required this.week, required this.total});
  final ProgramWeek week;
  final int total;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.md),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 44,
            decoration: BoxDecoration(
              color: phaseColor(context, week.phase),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.programWeekOf(week.number, total),
                  style: figures(context.text.titleSmall),
                ),
                Text(
                  '${dayRange(context, week.start, week.end)} • '
                  '${phaseName(l, week.phase)}',
                  style: figures(
                    context.text.bodySmall,
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Icon(week.focus.icon, size: 20, color: context.brand.royal),
          const SizedBox(width: Space.xs),
          Text(week.focus.label(l), style: context.text.labelLarge),
        ],
      ),
    );
  }
}
