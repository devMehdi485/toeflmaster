import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/revision_plan.dart';
import '../../domain/study_program.dart';
import '../../state/program_providers.dart';
import '../../state/providers.dart';
import '../../ui/hero_panel.dart';
import '../../ui/labels.dart';
import '../../ui/motion.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import '../session/session_sheet.dart';
import 'program_widgets.dart';

/// The learner's program up to the exam: the countdown, the phases, this
/// week day by day and the weeks to come.
class ProgramScreen extends ConsumerWidget {
  const ProgramScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final program = ref.watch(programProvider);
    final plan = ref.watch(planProvider).value ?? const [];
    return Scaffold(
      appBar: AppBar(
        title: Text(l.programTitle),
        actions: [
          IconButton(
            tooltip: l.programEdit,
            icon: const Icon(Icons.tune_rounded),
            onPressed: () => context.push('/goal'),
          ),
        ],
      ),
      body: program == null
          ? const SizedBox.shrink()
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                Space.page,
                Space.sm,
                Space.page,
                Space.xl,
              ),
              children: [
                Reveal(child: ProgramHero(program: program)),
                const SizedBox(height: Space.xl),
                Reveal(
                  index: 1,
                  child: SectionTitle(phaseName(l, program.phase)),
                ),
                const SizedBox(height: Space.xs),
                Reveal(
                  index: 2,
                  child: Text(
                    phaseHint(l, program.phase),
                    style: context.text.bodyMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: Space.lg),
                Reveal(index: 3, child: PhaseTimeline(program: program)),
                const SizedBox(height: Space.xl),
                Reveal(
                  index: 4,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(child: SectionTitle(l.programThisWeek)),
                      Text(
                        l.programWeekOf(
                          program.currentWeek.number,
                          program.weeks.length,
                        ),
                        style: figures(
                          context.text.labelLarge,
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: Space.xs),
                Reveal(
                  index: 5,
                  child: Text(
                    l.programFocus(program.currentWeek.focus.label(l)),
                    style: context.text.bodyMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: Space.md),
                WeekDays(
                  plan: plan,
                  onToday: RevisionPlanner.today(plan) == null
                      ? null
                      : () => showSessionSheet(context, ref),
                ),
                if (program.weeks.length > program.currentWeek.number) ...[
                  const SizedBox(height: Space.xl),
                  SectionTitle(l.programUpcoming),
                  const SizedBox(height: Space.md),
                  for (final w
                      in program.weeks.skip(program.currentWeek.number).take(4))
                    UpcomingWeek(week: w, total: program.weeks.length),
                ],
                const SizedBox(height: Space.lg),
                _PaceNote(program: program),
              ],
            ),
    );
  }
}

/// The countdown to the exam (or an invitation to set a date) and the gap
/// between today's estimate and the target.
class ProgramHero extends StatelessWidget {
  const ProgramHero({super.key, required this.program, this.onTap});
  final StudyProgram program;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final days = program.daysToExam;
    final soft = Colors.white.withValues(alpha: 0.85);
    return HeroPanel(
      onTap: onTap ?? (days == null ? () => context.push('/goal') : null),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (days != null) ...[
            Text(
              l.programCountdown,
              style: context.text.labelLarge?.copyWith(color: soft),
            ),
            if (days == 0)
              Text(
                l.examIn(0),
                style: context.text.displaySmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              )
            else
              CountUp(
                value: days.toDouble(),
                format: (v) => '${v.round()}',
                style: figures(
                  context.text.displayLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  color: Colors.white,
                ),
              ),
            Text(
              l.programExamOn(
                DateFormat.yMMMMd(locale).format(program.examDate!),
              ),
              style: context.text.bodyMedium?.copyWith(color: soft),
            ),
          ] else ...[
            Text(
              l.programOpenTitle,
              style: context.text.headlineSmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: Space.xs),
            Text(
              l.programOpenBody,
              style: context.text.bodyMedium?.copyWith(color: soft),
            ),
          ],
          const SizedBox(height: Space.lg),
          Row(
            children: [
              Expanded(
                child: _BandFact(
                  label: l.programTodayBand,
                  value: program.currentBand == null
                      ? '–'
                      : bandText(context, program.currentBand!),
                ),
              ),
              const Icon(Icons.arrow_forward_rounded, size: 20),
              Expanded(
                child: _BandFact(
                  label: l.programGoalBand,
                  value: bandText(context, program.targetBand),
                  end: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BandFact extends StatelessWidget {
  const _BandFact({required this.label, required this.value, this.end = false});
  final String label;
  final String value;
  final bool end;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: end ? CrossAxisAlignment.end : CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: context.text.labelMedium?.copyWith(
          color: Colors.white.withValues(alpha: 0.8),
        ),
      ),
      Text(
        value,
        style: figures(
          context.text.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          color: Colors.white,
        ),
      ),
    ],
  );
}

/// The daily rhythm, and a word when the goal is ambitious or reached.
class _PaceNote extends StatelessWidget {
  const _PaceNote({required this.program});
  final StudyProgram program;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final gap = program.gap;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InfoNote(text: l.programPace(durationLabel(l, program.dailyMinutes))),
        if (program.ambitious) ...[
          const SizedBox(height: Space.sm),
          InfoNote(text: l.programAmbitious),
        ] else if (gap != null && gap <= 0) ...[
          const SizedBox(height: Space.sm),
          InfoNote(text: l.programReached),
        ],
      ],
    );
  }
}
