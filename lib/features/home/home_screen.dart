import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/gamification.dart';
import '../../domain/models.dart';
import '../../domain/revision_plan.dart';
import '../../domain/score_mapper.dart';
import '../../state/account_providers.dart';
import '../../state/progress_providers.dart';
import '../../state/program_providers.dart';
import '../../state/providers.dart';
import '../../ui/hero_panel.dart';
import '../../ui/labels.dart';
import '../../ui/motion.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import '../program/program_widgets.dart';
import '../session/session_sheet.dart';

/// Home: one thing to do now (today's session), where the program stands,
/// and the level in each skill. Details live one tap away.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final name = ref.watch(settingsProvider.select((s) => s.userName));
    final streak = ref.watch(progressProvider)?.streak ?? 0;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 64,
        title: Text(
          name.isEmpty ? l.helloNoName : l.hello(name),
          style: context.text.headlineSmall,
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
        padding: const EdgeInsets.fromLTRB(
          Space.page,
          Space.sm,
          Space.page,
          Space.xl,
        ),
        children: const [
          Reveal(child: _TodayHero()),
          SizedBox(height: Space.lg),
          Reveal(index: 1, child: _ProgramCard()),
          SizedBox(height: Space.lg),
          Reveal(index: 2, child: _LevelCard()),
        ],
      ),
    );
  }
}

/// Today's session: what the program has for today, the daily goal, the
/// level, and the button that asks how much time the learner has.
class _TodayHero extends ConsumerWidget {
  const _TodayHero();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final progress = ref.watch(progressProvider);
    final plan = ref.watch(planProvider).value ?? const <RevisionDay>[];
    final today = RevisionPlanner.today(plan);
    final countdown = ref.watch(examCountdownProvider);
    final intensive = ref.watch(intensiveModeProvider);
    final minutes = ref.watch(settingsProvider.select((s) => s.sessionMinutes));
    final soft = Colors.white.withValues(alpha: 0.8);
    return Pressable(
      scale: 0.985,
      child: HeroPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      l.sessionTitle,
                      style: context.text.labelLarge?.copyWith(color: soft),
                    ),
                  ),
                ),
                if (countdown != null)
                  HeroChip(
                    icon: intensive ? Icons.bolt_rounded : Icons.event,
                    label: l.examIn(countdown),
                  ),
              ],
            ),
            const SizedBox(height: Space.md),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (today != null) ...[
                        Row(
                          children: [
                            Icon(today.skill.icon, size: 20),
                            const SizedBox(width: Space.xs),
                            Flexible(
                              child: Text(
                                today.skill.label(l),
                                style: context.text.titleSmall?.copyWith(
                                  color: Colors.white,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: Space.xs),
                        Text(
                          focusLabel(l, today.focus),
                          style: context.text.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ] else
                        Text(
                          l.homeWeekDone,
                          style: context.text.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                    ],
                  ),
                ),
                if (progress != null) ...[
                  const SizedBox(width: Space.md),
                  _GoalRing(progress: progress),
                ],
              ],
            ),
            if (intensive) ...[
              const SizedBox(height: Space.sm),
              Text(
                l.intensiveNote,
                style: context.text.bodySmall?.copyWith(color: soft),
              ),
            ],
            const SizedBox(height: Space.lg),
            FilledButton.icon(
              style: HeroPanel.button(context),
              onPressed: () => showSessionSheet(context, ref),
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(
                progress?.studiedToday ?? false
                    ? l.sessionAgain
                    : l.sessionStart(durationLabel(l, minutes)),
              ),
            ),
            if (progress != null) ...[
              const SizedBox(height: Space.lg),
              _HeroLevel(progress: progress),
            ],
          ],
        ),
      ),
    );
  }
}

/// A small outlined label on the hero panel.
/// The day's goal as a white ring that fills with the XP earned today.
class _GoalRing extends StatelessWidget {
  const _GoalRing({required this.progress});
  final ProgressSnapshot progress;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Semantics(
      label: l.goalProgress(progress.todayXp, progress.dailyGoal),
      child: ExcludeSemantics(
        child: Column(
          children: [
            RingProgress(
              value: progress.goalProgress,
              size: 68,
              stroke: 7,
              color: progress.goalReached
                  ? const Color(0xFFF5B301)
                  : Colors.white,
              track: Colors.white.withValues(alpha: 0.22),
              center: progress.goalReached
                  ? const Icon(Icons.check_rounded, size: 28)
                  : Text(
                      l.percentValue((progress.goalProgress * 100).round()),
                      style: figures(
                        context.text.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                        color: Colors.white,
                      ),
                    ),
            ),
            const SizedBox(height: Space.xs),
            Text(
              l.goalTitle,
              style: context.text.labelSmall?.copyWith(
                color: Colors.white.withValues(alpha: 0.85),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The overall level and the XP to the next one, on the hero panel.
class _HeroLevel extends StatelessWidget {
  const _HeroLevel({required this.progress});
  final ProgressSnapshot progress;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final soft = Colors.white.withValues(alpha: 0.8);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              l.xpLevel(progress.level),
              style: context.text.labelLarge?.copyWith(color: Colors.white),
            ),
            const SizedBox(width: Space.md),
            Expanded(
              child: Text(
                l.xpToNext(
                  progress.nextLevelXp - progress.xp,
                  progress.level + 1,
                ),
                style: figures(context.text.labelMedium, color: soft),
                textAlign: TextAlign.end,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: Space.xs),
        ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: progress.levelProgress),
            duration: Motion.of(context, Motion.gauge),
            curve: Motion.gaugeCurve,
            builder: (context, v, _) => LinearProgressIndicator(
              value: v,
              minHeight: 6,
              color: Colors.white,
              backgroundColor: Colors.white.withValues(alpha: 0.22),
              semanticsLabel: l.xpLevel(progress.level),
            ),
          ),
        ),
      ],
    );
  }
}

/// Where the program stands this week; opens the program.
class _ProgramCard extends ConsumerWidget {
  const _ProgramCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final program = ref.watch(programProvider);
    final plan = ref.watch(planProvider).value ?? const <RevisionDay>[];
    if (program == null) return const SizedBox.shrink();
    final today = RevisionPlanner.today(plan)?.day;
    return Pressable(
      child: AppCard(
        onTap: () => context.push('/program'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: context.brand.royalTint,
                    borderRadius: BorderRadius.circular(Radii.md),
                  ),
                  child: Icon(Icons.route_outlined, color: context.brand.royal),
                ),
                const SizedBox(width: Space.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.programTitle, style: context.text.titleMedium),
                      Text(
                        '${l.programWeekOf(program.currentWeek.number, program.weeks.length)}'
                        ' • ${phaseName(l, program.phase)}',
                        style: figures(
                          context.text.bodySmall,
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
            if (plan.isNotEmpty) ...[
              const SizedBox(height: Space.md),
              Row(
                children: [
                  for (final d in plan)
                    Expanded(
                      child: Tooltip(
                        message:
                            '${d.skill.label(l)} • ${focusLabel(l, d.focus)}',
                        child: AnimatedContainer(
                          duration: Motion.of(context, Motion.surfaceEnter),
                          height: 30,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: d.done
                                ? context.brand.success
                                : d.day == today
                                ? context.brand.royal
                                : context.colors.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(Radii.sm),
                          ),
                          child: d.done
                              ? const Icon(
                                  Icons.check,
                                  size: 16,
                                  color: Colors.white,
                                )
                              : Icon(
                                  d.skill.icon,
                                  size: 16,
                                  color: d.day == today
                                      ? Colors.white
                                      : context.colors.onSurfaceVariant,
                                ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// The overall estimate and one ring per skill; opens the statistics.
class _LevelCard extends ConsumerWidget {
  const _LevelCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final bands = ref.watch(bandsProvider);
    final overall = bands.isEmpty ? null : ScoreMapper.overallBand(bands);
    return Pressable(
      child: AppCard(
        onTap: () => context.go('/stats'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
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
            const SizedBox(height: Space.sm),
            if (overall == null)
              Text(l.noScoreYet, style: context.text.bodyMedium)
            else ...[
              BandFigure(band: overall, large: false),
              Text(
                '${l.approxTotal(ScoreMapper.formatTotal(overall))} • '
                '${l.cefrLevel(ScoreMapper.cefr(overall).name.toUpperCase())}',
                style: figures(
                  context.text.bodyMedium,
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: Space.lg),
            Row(
              children: [
                for (final skill in Skill.values)
                  Expanded(
                    child: _SkillRing(skill: skill, band: bands[skill]),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SkillRing extends StatelessWidget {
  const _SkillRing({required this.skill, required this.band});
  final Skill skill;
  final double? band;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Semantics(
      label:
          '${skill.label(l)}: ${band == null ? l.notAssessed : bandText(context, band!)}',
      child: ExcludeSemantics(
        child: Column(
          children: [
            RingProgress(
              value: band == null ? 0 : (band! - 1) / 5,
              size: 54,
              center: Text(
                band == null ? '–' : bandText(context, band!),
                style: figures(
                  context.text.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: Space.xs),
            Icon(skill.icon, size: 18, color: context.brand.royal),
            Text(
              skill.label(l),
              style: context.text.labelSmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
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
