import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../services/analysis/analysis_service.dart';
import '../../state/providers.dart';
import '../../ui/hero_panel.dart';
import '../../ui/labels.dart';
import '../../ui/motion.dart';
import '../../ui/tab_kit.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import '../analysis/analysis_widgets.dart';
import 'model_status.dart';

/// AI Coach tab: the tasks the coach corrects first, then the offline
/// pack, the recurring blockers and the latest feedback.
class CoachScreen extends ConsumerWidget {
  const CoachScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final blockers = ref.watch(recurringBlockersProvider);
    final coached =
        (ref.watch(sessionsProvider).value ?? const <SessionRecord>[])
            .where((s) => s.feedback != null)
            .take(5)
            .toList();
    final analysing = ref.watch(activeAnalysesProvider);
    return Scaffold(
      appBar: tabAppBar(context, l.coachTitle),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          Space.page,
          Space.sm,
          Space.page,
          Space.xl,
        ),
        children: [
          const Reveal(child: _CoachHero()),
          const SizedBox(height: Space.lg),
          const Reveal(index: 1, child: AppCard(child: ModelStatusView())),
          const SizedBox(height: Space.xl),
          Reveal(
            index: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionTitle(l.recurringBlockers),
                const SizedBox(height: Space.sm),
                if (blockers.isEmpty)
                  Text(l.noBlockers, style: context.text.bodyMedium)
                else
                  for (final b in blockers) ...[
                    _BlockerCard(blocker: b),
                    const SizedBox(height: Space.sm),
                  ],
              ],
            ),
          ),
          const SizedBox(height: Space.xl),
          Reveal(
            index: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionTitle(l.recentFeedback),
                const SizedBox(height: Space.sm),
                // Answers still being analysed come first, with their
                // progress.
                for (final j in analysing) ...[
                  AnalysisResultRow(analysisId: j.id),
                  const SizedBox(height: Space.sm),
                ],
                if (coached.isEmpty && analysing.isEmpty)
                  Text(l.noFeedback, style: context.text.bodyMedium)
                else
                  for (final s in coached) ...[
                    _FeedbackRow(session: s),
                    const SizedBox(height: Space.sm),
                  ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// What the coach does, and the three tasks it corrects, ready to start.
class _CoachHero extends StatelessWidget {
  const _CoachHero();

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
              const Icon(Icons.auto_awesome, size: 20),
              const SizedBox(width: Space.sm),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    l.coachedTasks,
                    style: context.text.titleLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.xs),
          Text(
            l.coachIntro,
            style: context.text.bodyMedium?.copyWith(color: soft),
          ),
          const SizedBox(height: Space.lg),
          for (final type in TaskType.values.where((t) => t.isCoached)) ...[
            _CoachedTask(type: type),
            const SizedBox(height: Space.sm),
          ],
        ],
      ),
    );
  }
}

/// A coached task on the hero: a light row that opens the task.
class _CoachedTask extends StatelessWidget {
  const _CoachedTask({required this.type});
  final TaskType type;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final radius = BorderRadius.circular(Radii.md);
    return Pressable(
      child: Material(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: () {
            Haptics.select();
            context.push('/task/${type.name}?mode=guided');
          },
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Space.md,
                vertical: Space.sm,
              ),
              child: Row(
                children: [
                  Icon(type.skill.icon, size: 22),
                  const SizedBox(width: Space.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          type.officialName,
                          style: context.text.titleSmall?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          type.description(l),
                          style: context.text.bodySmall?.copyWith(
                            color: Colors.white.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: Space.sm),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BlockerCard extends StatelessWidget {
  const _BlockerCard({required this.blocker});
  final Blocker blocker;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AppCard(
      padding: const EdgeInsets.all(Space.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconTile(
            icon: Icons.flag_outlined,
            size: 40,
            color: context.brand.amber,
            background: context.brand.amber.withValues(alpha: 0.14),
          ),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(blocker.label(l), style: context.text.titleSmall),
                const SizedBox(height: 2),
                Text(
                  blocker.tip(l),
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A past coached answer: the task, when, and its score as a small ring.
class _FeedbackRow extends StatelessWidget {
  const _FeedbackRow({required this.session});
  final SessionRecord session;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final band = session.band;
    return Pressable(
      child: AppCard(
        padding: const EdgeInsets.symmetric(
          horizontal: Space.lg,
          vertical: Space.md,
        ),
        onTap: () => context.push('/feedback/${session.id}'),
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
                    DateFormat.MMMd(locale).format(session.createdAt),
                    style: figures(
                      context.text.bodySmall,
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: Space.sm),
            RingProgress(
              value: ((band - 1) / 5).clamp(0, 1),
              size: 44,
              stroke: 4,
              center: Text(
                bandText(context, band),
                style: figures(
                  context.text.labelMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(width: Space.xs),
            Icon(Icons.chevron_right, color: context.colors.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
