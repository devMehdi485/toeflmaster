import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/gamification.dart';
import '../../domain/models.dart';
import '../../state/progress_providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import '../analysis/analysis_widgets.dart';
import 'session_sheet.dart';

/// One exercise of a finished session: scored at once, or analysed in the
/// background.
class SessionResult {
  const SessionResult({
    required this.type,
    this.id,
    this.record,
    this.analysisId,
  });
  final TaskType type;
  final int? id;
  final SessionRecord? record;
  final String? analysisId;
}

class SessionSummaryArgs {
  const SessionSummaryArgs({required this.minutes, required this.results});
  final int minutes;
  final List<SessionResult> results;
}

/// The end of the daily session: XP earned, the daily goal, the streak and
/// the level, then each exercise.
class SessionSummaryScreen extends ConsumerWidget {
  const SessionSummaryScreen({super.key, this.args});
  final SessionSummaryArgs? args;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final a = args;
    final progress = ref.watch(progressProvider);
    final results = a?.results ?? const <SessionResult>[];
    final earned = results
        .where((r) => r.record != null)
        .fold(0, (n, r) => n + Gamification.xpFor(r.record!));
    final pending = results.any((r) => r.analysisId != null);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(l.sessionDoneTitle),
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
            highlighted: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (a != null)
                  Text(
                    '${sessionFormat(l, a.minutes)} • ${durationLabel(l, a.minutes)}',
                    style: context.text.labelLarge?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                const SizedBox(height: Space.xs),
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: earned.toDouble()),
                  duration: Motion.of(context, Motion.gauge),
                  curve: Motion.gaugeCurve,
                  builder: (context, v, _) => Text(
                    l.xpEarned(v.round()),
                    style: figures(
                      context.text.displaySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      color: context.brand.royal,
                    ),
                  ),
                ),
                if (pending) ...[
                  const SizedBox(height: Space.sm),
                  Text(
                    l.sessionXpPending,
                    style: context.text.bodySmall?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ],
                if (progress != null) ...[
                  const SizedBox(height: Space.lg),
                  DailyGoalRow(progress: progress),
                  const SizedBox(height: Space.lg),
                  LevelBar(progress: progress),
                ],
              ],
            ),
          ),
          const SizedBox(height: Space.lg),
          for (final r in results) ...[
            if (r.analysisId != null)
              AnalysisResultRow(analysisId: r.analysisId!)
            else if (r.record != null)
              _ResultRow(result: r),
            const SizedBox(height: Space.sm),
          ],
        ],
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  const _ResultRow({required this.result});
  final SessionResult result;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final record = result.record!;
    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.lg,
        vertical: Space.md,
      ),
      onTap: result.id == null
          ? null
          : () => record.feedback != null
                ? context.push('/feedback/${result.id}')
                : context.push('/result/${result.id}'),
      child: Row(
        children: [
          Icon(record.skill.icon, color: context.brand.royal),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(record.type.officialName, style: context.text.titleMedium),
                Text(
                  '${l.levelN(record.level)} • ${l.percentValue((record.accuracy * 100).round())}',
                  style: context.text.bodySmall,
                ),
              ],
            ),
          ),
          Text(
            l.xpEarned(Gamification.xpFor(record)),
            style: figures(
              context.text.labelLarge,
              color: context.brand.success,
            ),
          ),
          if (result.id != null) ...[
            const SizedBox(width: Space.xs),
            Icon(Icons.chevron_right, color: context.colors.onSurfaceVariant),
          ],
        ],
      ),
    );
  }
}

/// The day's XP against the goal, as a ring and a sentence, with the
/// streak unless [showStreak] is off.
class DailyGoalRow extends StatelessWidget {
  const DailyGoalRow({
    super.key,
    required this.progress,
    this.showStreak = true,
  });
  final ProgressSnapshot progress;
  final bool showStreak;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final p = progress;
    return Row(
      children: [
        RingProgress(
          value: p.goalProgress,
          size: 52,
          color: p.goalReached ? context.brand.success : context.brand.royal,
          center: p.goalReached
              ? Icon(Icons.check_rounded, color: context.brand.success)
              : Text(
                  l.percentValue((p.goalProgress * 100).round()),
                  style: monoStyle(context, size: 11),
                ),
        ),
        const SizedBox(width: Space.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                p.goalReached ? l.goalReached : l.goalTitle,
                style: context.text.titleSmall,
              ),
              Text(
                l.goalProgress(p.todayXp, p.dailyGoal),
                style: figures(
                  context.text.bodyMedium,
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        if (showStreak)
          Semantics(
            label: l.streakSemantics(p.streak),
            child: ExcludeSemantics(
              child: Pill(
                label: l.streakDays(p.streak),
                icon: Icons.local_fire_department,
                foreground: context.colors.tertiary,
              ),
            ),
          ),
      ],
    );
  }
}

/// The overall level and the XP still needed for the next one.
class LevelBar extends StatelessWidget {
  const LevelBar({super.key, required this.progress});
  final ProgressSnapshot progress;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final p = progress;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(l.xpLevel(p.level), style: context.text.labelLarge),
            ),
            Text(
              l.xpToNext(p.nextLevelXp - p.xp, p.level + 1),
              style: context.text.bodySmall?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: Space.xs),
        ThinProgress(
          value: p.levelProgress,
          color: context.brand.royal,
          semanticsLabel: l.xpLevel(p.level),
        ),
      ],
    );
  }
}
