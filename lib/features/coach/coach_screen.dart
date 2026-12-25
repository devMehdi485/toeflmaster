import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../services/analysis/analysis_service.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import '../analysis/analysis_widgets.dart';
import 'model_status.dart';

/// AI Coach tab: model status, coached tasks, blockers and past feedback.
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
      appBar: AppBar(title: Text(l.coachTitle)),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: [
          Text(
            l.coachIntro,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: Space.md),
          const AppCard(child: ModelStatusView()),
          const SizedBox(height: Space.xl),
          SectionTitle(l.coachedTasks),
          const SizedBox(height: Space.sm),
          AppCard(
            padding: const EdgeInsets.symmetric(vertical: Space.sm),
            child: Column(
              children: [
                for (final type in TaskType.values.where((t) => t.isCoached))
                  ListTile(
                    leading: Icon(type.skill.icon, color: context.brand.royal),
                    title: Text(
                      type.officialName,
                      style: context.text.titleMedium,
                    ),
                    subtitle: Text(type.description(l)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push('/task/${type.name}?mode=guided'),
                  ),
              ],
            ),
          ),
          const SizedBox(height: Space.xl),
          SectionTitle(l.recurringBlockers),
          const SizedBox(height: Space.sm),
          if (blockers.isEmpty)
            Text(l.noBlockers, style: context.text.bodyMedium)
          else
            for (final b in blockers) ...[
              AppCard(
                padding: const EdgeInsets.all(Space.md),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.flag_outlined, color: context.brand.amber),
                    const SizedBox(width: Space.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(b.label(l), style: context.text.labelLarge),
                          const SizedBox(height: Space.xs),
                          Text(b.tip(l), style: context.text.bodySmall),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: Space.sm),
            ],
          const SizedBox(height: Space.xl),
          SectionTitle(l.recentFeedback),
          const SizedBox(height: Space.sm),
          // Answers still being analysed come first, with their progress.
          for (final j in analysing) ...[
            AnalysisResultRow(analysisId: j.id),
            const SizedBox(height: Space.sm),
          ],
          if (coached.isEmpty && analysing.isEmpty)
            Text(l.noFeedback, style: context.text.bodyMedium)
          else
            for (final s in coached) ...[
              AppCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: Space.lg,
                  vertical: Space.md,
                ),
                onTap: () => context.push('/feedback/${s.id}'),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.type.officialName,
                            style: context.text.titleMedium,
                          ),
                          Text(s.title, style: context.text.bodySmall),
                        ],
                      ),
                    ),
                    Pill.royal(context, bandText(context, s.band)),
                    const Icon(Icons.chevron_right),
                  ],
                ),
              ),
              const SizedBox(height: Space.sm),
            ],
        ],
      ),
    );
  }
}
