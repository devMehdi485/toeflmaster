import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import '../../domain/gamification.dart';
import '../../domain/models.dart';
import '../../domain/progress_stats.dart';
import '../../l10n/app_localizations.dart';
import '../../state/progress_providers.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/brand.dart';
import '../../ui/hero_panel.dart';
import '../../ui/motion.dart';
import '../../ui/rewards_widgets.dart';
import '../../ui/tab_kit.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import 'band_chart.dart';

class StatsScreen extends ConsumerStatefulWidget {
  const StatsScreen({super.key});

  @override
  ConsumerState<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends ConsumerState<StatsScreen> {
  bool _table = false;

  /// Recent sessions shown: a few, then more on demand.
  int _shown = 5;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final sessions =
        ref.watch(sessionsProvider).value ?? const <SessionRecord>[];
    final bands = ref.watch(bandsProvider);
    final progress = ref.watch(progressProvider);
    final target = ref.watch(settingsProvider.select((s) => s.targetBand));
    final now = DateTime.now();
    final points = ProgressStats.overallByDay(sessions, now);
    final from = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(const Duration(days: 29));
    final dateFmt = DateFormat.MMMd(
      Localizations.localeOf(context).toLanguageTag(),
    );

    return Scaffold(
      appBar: tabAppBar(context, l.statsTitle),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          Space.page,
          Space.sm,
          Space.page,
          Space.xl,
        ),
        children: [
          if (progress != null) ...[
            Reveal(child: _StatsHero(progress: progress)),
            const SizedBox(height: Space.lg),
          ],
          Reveal(
            index: 1,
            child: AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Semantics(
                              header: true,
                              child: Text(
                                l.scoreEvolution,
                                style: context.text.titleLarge,
                              ),
                            ),
                            Text(l.last30Days, style: context.text.bodySmall),
                          ],
                        ),
                      ),
                      if (points.isNotEmpty)
                        IconButton(
                          tooltip: _table ? l.showChart : l.showTable,
                          isSelected: _table,
                          onPressed: () => setState(() => _table = !_table),
                          icon: const Icon(Icons.table_rows_outlined),
                          selectedIcon: const Icon(Icons.show_chart),
                        ),
                    ],
                  ),
                  const SizedBox(height: Space.md),
                  if (points.length < 2)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: Space.xl),
                      child: Text(
                        l.notEnoughData,
                        textAlign: TextAlign.center,
                        style: context.text.bodyMedium,
                      ),
                    )
                  else if (_table)
                    Table(
                      columnWidths: const {1: IntrinsicColumnWidth()},
                      children: [
                        for (final p in points.reversed)
                          TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: Space.xs,
                                ),
                                child: Text(
                                  dateFmt.format(p.day),
                                  style: context.text.bodyMedium,
                                ),
                              ),
                              Text(
                                bandText(context, p.band),
                                style: monoStyle(context),
                              ),
                            ],
                          ),
                      ],
                    )
                  else
                    Semantics(
                      label: l.chartSemantics(
                        bandText(context, points.last.band),
                      ),
                      child: BandChart(
                        points: points,
                        from: from,
                        to: now,
                        target: target,
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: Space.xl),
          Reveal(
            index: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionTitle(l.skillMastery),
                const SizedBox(height: Space.sm),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final skill in Skill.values) ...[
                        _SkillTier(
                          skill: skill,
                          progress: progress,
                          band: bands[skill],
                        ),
                        if (skill != Skill.values.last)
                          const SizedBox(height: Space.lg),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: Space.xl),
          Reveal(
            index: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionTitle(
                  l.badgesTitle,
                  trailing: progress == null
                      ? null
                      : Text(
                          l.badgesCount(
                            progress.badges.length,
                            BadgeId.values.length,
                          ),
                          style: figures(
                            context.text.labelLarge,
                            color: context.colors.onSurfaceVariant,
                          ),
                        ),
                ),
                const SizedBox(height: Space.sm),
                _BadgeGrid(earned: progress?.badges ?? const {}),
              ],
            ),
          ),
          const SizedBox(height: Space.xl),
          Reveal(
            index: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionTitle(l.recentSessions),
                const SizedBox(height: Space.sm),
                if (sessions.isEmpty)
                  Text(l.noSessions, style: context.text.bodyMedium)
                else ...[
                  for (final s in sessions.take(_shown)) ...[
                    _SessionTile(session: s),
                    const SizedBox(height: Space.sm),
                  ],
                  if (sessions.length > _shown && _shown < 20)
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                      ),
                      onPressed: () => setState(() => _shown = 20),
                      icon: const Icon(Icons.expand_more),
                      label: Text(l.showMore),
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The learner's level, with the streak, the badges and the XP earned.
class _StatsHero extends StatelessWidget {
  const _StatsHero({required this.progress});
  final ProgressSnapshot progress;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final soft = Colors.white.withValues(alpha: 0.8);
    return HeroPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Semantics(
                label: l.xpLevel(progress.level),
                child: ExcludeSemantics(
                  child: RingProgress(
                    value: progress.levelProgress,
                    size: 72,
                    color: LogoGeometry.gold,
                    track: Colors.white.withValues(alpha: 0.22),
                    center: CountUp(
                      value: progress.level.toDouble(),
                      format: (v) => '${v.round()}',
                      style: figures(
                        context.text.headlineSmall,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: Space.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.xpLevel(progress.level),
                      style: context.text.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      l.xpToNext(
                        progress.nextLevelXp - progress.xp,
                        progress.level + 1,
                      ),
                      style: figures(context.text.bodyMedium, color: soft),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.lg),
          Wrap(
            spacing: Space.sm,
            runSpacing: Space.sm,
            children: [
              Semantics(
                label: l.streakSemantics(progress.streak),
                child: ExcludeSemantics(
                  child: HeroChip(
                    icon: Icons.local_fire_department,
                    label: l.streakDays(progress.streak),
                  ),
                ),
              ),
              Semantics(
                label:
                    '${l.badgesTitle}: ${l.badgesCount(progress.badges.length, BadgeId.values.length)}',
                child: ExcludeSemantics(
                  child: HeroChip(
                    icon: Icons.military_tech_outlined,
                    label: l.badgesCount(
                      progress.badges.length,
                      BadgeId.values.length,
                    ),
                  ),
                ),
              ),
              HeroChip(icon: Icons.bolt, label: l.xpValue(progress.xp)),
            ],
          ),
        ],
      ),
    );
  }
}

/// A skill's mastery tier, its XP and the way to the next tier.
class _SkillTier extends StatelessWidget {
  const _SkillTier({required this.skill, required this.progress, this.band});
  final Skill skill;
  final ProgressSnapshot? progress;
  final double? band;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final xp = progress?.skillXp[skill] ?? 0;
    final tier = Gamification.tierFor(xp);
    final next = tier == MasteryTier.mastery
        ? null
        : MasteryTier.values[tier.index + 1];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            IconTile(icon: skill.icon, size: 36),
            const SizedBox(width: Space.md),
            Expanded(
              child: Text(skill.label(l), style: context.text.titleSmall),
            ),
            Text(
              band == null ? l.notAssessed : bandText(context, band!),
              style: monoStyle(context),
            ),
          ],
        ),
        const SizedBox(height: Space.sm),
        Row(
          children: [
            Expanded(
              child: TierPips(
                tier: tier,
                progress: Gamification.tierProgress(xp),
              ),
            ),
            const SizedBox(width: Space.sm),
            Flexible(
              child: Text(
                next == null
                    ? l.xpValue(xp)
                    : l.xpToTier(
                        Gamification.tierXp[next]! - xp,
                        next.label(l),
                      ),
                textAlign: TextAlign.end,
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Every badge: the earned ones in colour, the others locked. A tap
/// tells how to earn it.
class _BadgeGrid extends StatefulWidget {
  const _BadgeGrid({required this.earned});
  final Set<BadgeId> earned;

  @override
  State<_BadgeGrid> createState() => _BadgeGridState();
}

class _BadgeGridState extends State<_BadgeGrid> {
  /// Two rows at first; the rest on demand.
  bool _all = false;

  Set<BadgeId> get earned => widget.earned;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final ordered = [
      ...BadgeId.values.where(earned.contains),
      ...BadgeId.values.where((b) => !earned.contains(b)),
    ];
    final shown = _all ? ordered : ordered.take(6).toList();
    return AppCard(
      padding: const EdgeInsets.all(Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AnimatedSize(
            duration: Motion.of(context, Motion.surfaceEnter),
            alignment: Alignment.topCenter,
            child: _grid(context, l, shown),
          ),
          if (!_all && ordered.length > shown.length)
            TextButton.icon(
              style: TextButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              onPressed: () => setState(() => _all = true),
              icon: const Icon(Icons.expand_more),
              label: Text(l.showMore),
            ),
        ],
      ),
    );
  }

  Widget _grid(BuildContext context, AppLocalizations l, List<BadgeId> shown) {
    return LayoutBuilder(
      builder: (context, box) => Wrap(
        runSpacing: Space.sm,
        children: [
          for (final b in shown)
            SizedBox(
              width: (box.maxWidth / 3).floorToDouble(),
              child: Semantics(
                button: true,
                label:
                    '${b.title(l)}, ${earned.contains(b) ? l.badgeEarned : l.badgeLocked}',
                child: ExcludeSemantics(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(Radii.md),
                    onTap: () => _explain(context, b),
                    child: Padding(
                      padding: const EdgeInsets.all(Space.xs),
                      child: Column(
                        children: [
                          BadgeMedal(
                            badge: b,
                            earned: earned.contains(b),
                            size: 56,
                          ),
                          const SizedBox(height: Space.xs),
                          Text(
                            b.title(l),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: context.text.labelSmall?.copyWith(
                              color: earned.contains(b)
                                  ? context.colors.onSurface
                                  : context.colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _explain(BuildContext context, BadgeId b) {
    final l = context.l10n;
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      showDragHandle: true,
      builder: (c) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            Space.page,
            0,
            Space.page,
            Space.page,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BadgeMedal(badge: b, earned: earned.contains(b), size: 88),
              const SizedBox(height: Space.md),
              Text(
                b.title(l),
                style: context.text.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Space.xs),
              Text(
                b.description(l),
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: Space.sm),
              Pill(
                label: earned.contains(b) ? l.badgeEarned : l.badgeLocked,
                icon: earned.contains(b)
                    ? Icons.check_rounded
                    : Icons.lock_outline,
                outlined: !earned.contains(b),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SessionTile extends StatelessWidget {
  const _SessionTile({required this.session});
  final SessionRecord session;

  String _when(BuildContext context) {
    final l = context.l10n;
    final now = DateTime.now();
    final d = session.createdAt;
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(d.year, d.month, d.day);
    final time = DateFormat.Hm(Localizations.localeOf(context).toLanguageTag())
        .format(d);
    if (day == today) return '${l.today}, $time';
    if (day == today.subtract(const Duration(days: 1))) {
      return '${l.yesterday}, $time';
    }
    return DateFormat.MMMd(Localizations.localeOf(context).toLanguageTag())
        .format(d);
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.lg,
        vertical: Space.md,
      ),
      onTap: () => session.feedback != null
          ? context.push('/feedback/${session.id}')
          : context.push('/result/${session.id}'),
      child: Row(
        children: [
          IconTile(icon: session.skill.icon, size: 40),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  session.type.officialName,
                  style: context.text.titleMedium,
                ),
                Text(
                  '${_when(context)} • ${context.l10n.levelN(session.level)}',
                  style: context.text.bodySmall,
                ),
              ],
            ),
          ),
          Pill.royal(context, bandText(context, session.band)),
          const SizedBox(width: Space.xs),
          Icon(Icons.chevron_right, color: context.colors.onSurfaceVariant),
        ],
      ),
    );
  }
}
