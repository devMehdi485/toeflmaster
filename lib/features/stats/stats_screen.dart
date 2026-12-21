import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../domain/progress_stats.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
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

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final sessions =
        ref.watch(sessionsProvider).value ?? const <SessionRecord>[];
    final bands = ref.watch(bandsProvider);
    final levels = ref.watch(levelsProvider).value ?? const <Skill, int>{};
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
      appBar: AppBar(title: Text(l.statsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: [
          AppCard(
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
          const SizedBox(height: Space.xl),
          SectionTitle(l.skillMastery),
          const SizedBox(height: Space.sm),
          AppCard(
            child: Column(
              children: [
                for (final skill in Skill.values) ...[
                  Row(
                    children: [
                      Icon(skill.icon, size: 20, color: context.brand.royal),
                      const SizedBox(width: Space.sm),
                      Expanded(
                        child: Text(
                          skill.label(l),
                          style: context.text.labelLarge,
                        ),
                      ),
                      Text(
                        bands[skill] == null
                            ? l.notAssessed
                            : bandText(context, bands[skill]!),
                        style: monoStyle(context),
                      ),
                      const SizedBox(width: Space.md),
                      Pill(
                        label: l.levelOutOf5(levels[skill] ?? 1),
                        outlined: true,
                        mono: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: Space.sm),
                  ThinProgress(
                    value: (levels[skill] ?? 1) / 5,
                    color: context.brand.royal,
                  ),
                  if (skill != Skill.values.last)
                    const SizedBox(height: Space.lg),
                ],
              ],
            ),
          ),
          const SizedBox(height: Space.xl),
          SectionTitle(l.recentSessions),
          const SizedBox(height: Space.sm),
          if (sessions.isEmpty)
            Text(l.noSessions, style: context.text.bodyMedium)
          else
            for (final s in sessions.take(20)) ...[
              _SessionTile(session: s),
              const SizedBox(height: Space.sm),
            ],
        ],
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
          Icon(session.skill.icon, color: context.brand.royal),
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
