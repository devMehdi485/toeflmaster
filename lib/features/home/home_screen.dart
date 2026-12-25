import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/gamification.dart';
import '../../domain/models.dart';
import '../../domain/progress_stats.dart';
import '../../domain/revision_plan.dart';
import '../../domain/score_mapper.dart';
import '../../state/account_providers.dart';
import '../../state/progress_providers.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/rewards_widgets.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import '../session/session_sheet.dart';
import '../session/session_summary_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final name = ref.watch(settingsProvider.select((s) => s.userName));
    final streak = ref.watch(progressProvider)?.streak ?? 0;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 72,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.homeKicker,
              style: context.text.labelSmall?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
            Text(
              name.isEmpty ? l.helloNoName : l.hello(name),
              style: context.text.headlineMedium,
            ),
          ],
        ),
        actions: [
          Center(
            child: Semantics(
              label: l.streakSemantics(streak),
              child: ExcludeSemantics(
                child: Pill(
                  label: l.streakDays(streak),
                  icon: Icons.local_fire_department,
                  foreground: context.colors.tertiary,
                ),
              ),
            ),
          ),
          const _InboxButton(),
          const SizedBox(width: Space.sm),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: const [
          _TodayCard(),
          SizedBox(height: Space.lg),
          _ScoreCard(),
          SizedBox(height: Space.lg),
          _PlanCard(),
          SizedBox(height: Space.lg),
          _SkillBreakdown(),
        ],
      ),
    );
  }
}

/// The daily session: the day's goal, the level, the exam countdown and
/// the button that asks how much time the learner has.
class _TodayCard extends ConsumerWidget {
  const _TodayCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final progress = ref.watch(progressProvider);
    final countdown = ref.watch(examCountdownProvider);
    final intensive = ref.watch(intensiveModeProvider);
    final minutes = ref.watch(settingsProvider.select((s) => s.sessionMinutes));
    return AppCard(
      highlighted: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(l.sessionTitle, style: context.text.titleLarge),
                ),
              ),
              if (countdown != null)
                Pill(
                  label: l.examIn(countdown),
                  icon: Icons.event,
                  foreground: intensive
                      ? context.brand.amber
                      : context.colors.onSurfaceVariant,
                  outlined: !intensive,
                ),
            ],
          ),
          if (intensive) ...[
            const SizedBox(height: Space.xs),
            Text(
              l.intensiveNote,
              style: context.text.bodySmall?.copyWith(
                color: context.brand.amber,
              ),
            ),
          ],
          if (progress != null) ...[
            const SizedBox(height: Space.md),
            DailyGoalRow(progress: progress, showStreak: false),
            const SizedBox(height: Space.md),
            LevelBar(progress: progress),
          ],
          const SizedBox(height: Space.lg),
          FilledButton.icon(
            onPressed: () => showSessionSheet(context, ref),
            icon: const Icon(Icons.play_arrow_rounded),
            label: Text(
              progress?.studiedToday ?? false
                  ? l.sessionAgain
                  : l.sessionStart(durationLabel(l, minutes)),
            ),
          ),
        ],
      ),
    );
  }
}

/// Bell with the number of unread notifications.
class _InboxButton extends ConsumerWidget {
  const _InboxButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = ref.watch(unreadCountProvider).value ?? 0;
    return IconButton(
      tooltip: context.l10n.notificationsSemantics(unread),
      onPressed: () => context.push('/notifications'),
      icon: Badge(
        isLabelVisible: unread > 0,
        label: Text('$unread'),
        child: const Icon(Icons.notifications_outlined),
      ),
    );
  }
}

class _ScoreCard extends ConsumerWidget {
  const _ScoreCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final bands = ref.watch(bandsProvider);
    final overall = bands.isEmpty ? null : ScoreMapper.overallBand(bands);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l.dualScore,
                  style: context.text.labelLarge?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ),
              Pill.royal(context, l.pedagogicalEstimate),
            ],
          ),
          const SizedBox(height: Space.md),
          if (overall == null) ...[
            Text(l.noScoreYet, style: context.text.bodyMedium),
            const SizedBox(height: Space.md),
            FilledButton(
              onPressed: () => context.push('/diagnostic'),
              child: Text(l.startFreeTest),
            ),
          ] else ...[
            BandFigure(band: overall),
            const SizedBox(height: Space.xs),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l.approxTotal(ScoreMapper.formatTotal(overall)),
                    style: context.text.bodyMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                Pill(
                  label: l.cefrLevel(
                    ScoreMapper.cefr(overall).name.toUpperCase(),
                  ),
                  outlined: true,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _PlanCard extends ConsumerWidget {
  const _PlanCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final plan = ref.watch(planProvider).value ?? const <RevisionDay>[];
    final bands = ref.watch(bandsProvider);
    final today = RevisionPlanner.today(plan);
    final progress = RevisionPlanner.progress(plan);

    Future<void> regenerate() => ref
        .read(databaseProvider)
        .replacePlan(
          const RevisionPlanner().build(
            bands: bands,
            blockers: ref.read(recurringBlockersProvider),
          ),
        );

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(l.planTitle, style: context.text.titleLarge),
                    ),
                    const SizedBox(height: Space.xs),
                    if (today != null)
                      Text(
                        '${l.planDayFocus(today.day, today.skill.label(l))} • ${focusLabel(l, today.focus)}',
                        style: context.text.bodyMedium?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      )
                    else
                      Text(
                        plan.isEmpty ? l.noPlan : l.planDone,
                        style: context.text.bodyMedium?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              if (plan.isNotEmpty)
                Text(
                  '${(progress * 100).round()}%',
                  style: monoStyle(context, color: context.brand.success),
                ),
            ],
          ),
          if (plan.isNotEmpty) ...[
            const SizedBox(height: Space.md),
            ThinProgress(value: progress, semanticsLabel: l.planProgress),
            const SizedBox(height: Space.md),
            _DayStrip(plan: plan),
          ],
          const SizedBox(height: Space.md),
          if (today != null) ...[
            if (today.blocker != null)
              Padding(
                padding: const EdgeInsets.only(bottom: Space.md),
                child: Text(
                  l.blockerLabel(today.blocker!.label(l)),
                  style: context.text.labelMedium?.copyWith(
                    color: context.brand.amber,
                  ),
                ),
              ),
            OutlinedButton.icon(
              onPressed: () => context.push(PlanRoutes.routeFor(today)),
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(l.planTaskOnly),
            ),
          ] else if (bands.isNotEmpty)
            OutlinedButton.icon(
              onPressed: regenerate,
              icon: const Icon(Icons.auto_awesome, size: 18),
              label: Text(l.newPlan),
            ),
        ],
      ),
    );
  }
}

class _DayStrip extends StatelessWidget {
  const _DayStrip({required this.plan});
  final List<RevisionDay> plan;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final today = RevisionPlanner.today(plan)?.day;
    return Row(
      children: [
        for (final d in plan)
          Expanded(
            child: Tooltip(
              message:
                  '${l.planDayFocus(d.day, d.skill.label(l))} • ${focusLabel(l, d.focus)}',
              child: Container(
                height: 36,
                margin: const EdgeInsets.symmetric(horizontal: 2),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: d.done
                      ? context.brand.successTint
                      : d.day == today
                      ? context.brand.royalTint
                      : context.colors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(Radii.sm),
                  border: d.day == today
                      ? Border.all(color: context.brand.royal)
                      : null,
                ),
                child: d.done
                    ? Icon(Icons.check, size: 16, color: context.brand.success)
                    : Text('${d.day}', style: monoStyle(context, size: 12)),
              ),
            ),
          ),
      ],
    );
  }
}

class _SkillBreakdown extends ConsumerWidget {
  const _SkillBreakdown();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final bands = ref.watch(bandsProvider);
    final progress = ref.watch(progressProvider);
    Widget tile(Skill skill) => AppCard(
      padding: const EdgeInsets.all(Space.md),
      onTap: () => context.go('/practice'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(skill.icon, size: 20, color: context.brand.royal),
              const SizedBox(width: Space.xs),
              Expanded(
                child: Text(
                  skill.label(l),
                  style: context.text.labelLarge,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.md),
          Row(
            children: [
              RingProgress(
                value: bands[skill] == null ? 0 : (bands[skill]! - 1) / 5,
                center: Text(
                  bands[skill] == null ? '–' : bandText(context, bands[skill]!),
                  style: monoStyle(context, size: 13),
                ),
              ),
              const SizedBox(width: Space.sm),
              Expanded(
                child: Text(
                  bands[skill] == null
                      ? l.notAssessed
                      : l.cefrLevel(
                          ScoreMapper.cefr(bands[skill]!).name.toUpperCase(),
                        ),
                  style: context.text.labelMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.sm),
          // The mastery tier gets the tile's full width: some names are long.
          TierPips(
            tier: progress?.tier(skill) ?? MasteryTier.foundations,
            progress: progress?.tierProgress(skill),
          ),
        ],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          l.skillBreakdown,
          trailing: TextButton(
            onPressed: () => context.go('/stats'),
            child: Text(l.viewStats),
          ),
        ),
        const SizedBox(height: Space.sm),
        for (var i = 0; i < Skill.values.length; i += 2) ...[
          if (i > 0) const SizedBox(height: Space.md),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: tile(Skill.values[i])),
                const SizedBox(width: Space.md),
                Expanded(child: tile(Skill.values[i + 1])),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
