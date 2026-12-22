import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../domain/progress_stats.dart';
import '../../domain/revision_plan.dart';
import '../../domain/score_mapper.dart';
import '../../state/account_providers.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/language_toggle.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final name = ref.watch(settingsProvider.select((s) => s.userName));
    final sessions =
        ref.watch(sessionsProvider).value ?? const <SessionRecord>[];
    final streak = ProgressStats.streak(
      sessions.map((s) => s.createdAt),
      DateTime.now(),
    );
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
          const LanguageToggle(),
          const SizedBox(width: Space.page),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: const [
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
            FilledButton.icon(
              onPressed: () => context.push(PlanRoutes.routeFor(today)),
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(l.continueToday),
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
    final levels = ref.watch(levelsProvider).value ?? const <Skill, int>{};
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
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: Space.md,
          crossAxisSpacing: Space.md,
          childAspectRatio: 1.5,
          children: [
            for (final skill in Skill.values)
              AppCard(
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
                    const Spacer(),
                    Row(
                      children: [
                        RingProgress(
                          value: bands[skill] == null
                              ? 0
                              : (bands[skill]! - 1) / 5,
                          center: Text(
                            bands[skill] == null
                                ? '–'
                                : bandText(context, bands[skill]!),
                            style: monoStyle(context, size: 13),
                          ),
                        ),
                        const SizedBox(width: Space.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                bands[skill] == null
                                    ? l.notAssessed
                                    : l.cefrLevel(
                                        ScoreMapper.cefr(bands[skill]!).name
                                            .toUpperCase(),
                                      ),
                                style: context.text.labelMedium,
                              ),
                              Text(
                                l.levelOutOf5(levels[skill] ?? 1),
                                style: context.text.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}
