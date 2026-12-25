import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../domain/revision_plan.dart';
import '../../state/program_providers.dart';
import '../../state/providers.dart';
import '../../ui/feedback_text.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';

/// The three-part correction: strengths, priorities, reformulation.
class FeedbackScreen extends ConsumerWidget {
  const FeedbackScreen({super.key, required this.sessionId});
  final int sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final session = ref.watch(sessionByIdProvider(sessionId)).value;
    final feedback = session?.feedback;
    if (session == null || feedback == null) {
      return const Scaffold(body: SafeArea(child: WaitingNote()));
    }
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.canPop() ? context.pop() : context.go('/'),
        ),
        title: Text(l.feedbackTitle),
      ),
      bottomNavigationBar: BottomActions(
        children: [
          FilledButton.icon(
            onPressed: () => _addToPlan(context, ref, session),
            icon: const Icon(Icons.event_available_outlined, size: 20),
            label: Text(l.addToPlan),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: [
          Wrap(
            spacing: Space.xs,
            runSpacing: Space.xs,
            children: [
              Pill.amber(context, l.notOfficial),
              switch (feedback.source) {
                FeedbackSource.analysisEngine => Pill(
                  label: l.engineBadge,
                  icon: Icons.auto_awesome,
                  foreground: context.brand.royal,
                  outlined: true,
                ),
                FeedbackSource.onDeviceModel => Pill(
                  label: l.onDeviceBadge,
                  icon: Icons.offline_pin_outlined,
                  foreground: context.brand.success,
                  outlined: true,
                ),
                FeedbackSource.rules => Pill(
                  label: l.rulesBadge,
                  icon: Icons.rule,
                  outlined: true,
                ),
              },
            ],
          ),
          const SizedBox(height: Space.md),
          _scoreCard(context, session, feedback),
          const SizedBox(height: Space.md),
          HeaderCard(
            icon: Icons.check_circle,
            title: l.whatWentWell,
            accent: context.brand.success,
            headerBackground: context.brand.success,
            headerForeground: Colors.white,
            child: _points(
              context,
              feedback.strengths,
              Icons.check_circle,
              context.brand.success,
            ),
          ),
          const SizedBox(height: Space.md),
          HeaderCard(
            icon: Icons.tune,
            title: l.priorityImprovements,
            accent: context.brand.amber,
            headerBackground: context.brand.amberTint,
            headerForeground: context.brand.amber,
            child: _points(
              context,
              feedback.improvements,
              Icons.arrow_circle_right_outlined,
              context.brand.amber,
              showBlocker: true,
            ),
          ),
          const SizedBox(height: Space.md),
          HeaderCard(
            icon: Icons.auto_awesome,
            title: l.modelReformulation,
            accent: context.brand.royal,
            headerBackground: context.brand.royalTint,
            headerForeground: context.brand.onRoyalTint,
            action: TextButton.icon(
              onPressed: () async {
                await Clipboard.setData(
                  ClipboardData(text: feedback.reformulation),
                );
                if (context.mounted) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(l.copied)));
                }
              },
              icon: const Icon(Icons.copy, size: 16),
              label: Text(l.copy),
            ),
            child: SelectableText(
              feedback.reformulation,
              textDirection: TextDirection.ltr,
              style: context.text.bodyMedium,
            ),
          ),
          const SizedBox(height: Space.md),
          Text(l.feedbackLanguageNote, style: context.text.bodySmall),
        ],
      ),
    );
  }

  Widget _scoreCard(
    BuildContext context,
    SessionRecord session,
    CoachFeedback f,
  ) {
    final l = context.l10n;
    final score = f.taskScore % 1 == 0
        ? f.taskScore.toInt().toString()
        : f.taskScore.toStringAsFixed(1);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l.estimatedBand,
                  style: context.text.labelLarge?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ),
              Text(
                l.taskScore(score),
                style: monoStyle(
                  context,
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.xs),
          BandFigure(band: session.band),
          Text(session.type.officialName, style: context.text.bodySmall),
          if (f.rubric.isNotEmpty) ...[
            const Divider(height: Space.xl),
            Wrap(
              spacing: Space.sm,
              runSpacing: Space.sm,
              children: [
                for (final r in f.rubric)
                  r.score < 3
                      ? Pill.amber(
                          context,
                          '${criterionIn(feedbackL10n(context), r.criterion)} (${r.score.toStringAsFixed(1)})',
                        )
                      : Pill.royal(
                          context,
                          '${criterionIn(feedbackL10n(context), r.criterion)} (${r.score.toStringAsFixed(1)})',
                        ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _points(
    BuildContext context,
    List<FeedbackPoint> points,
    IconData icon,
    Color color, {
    bool showBlocker = false,
  }) {
    final l = context.l10n;
    return Column(
      children: [
        for (var i = 0; i < points.length; i++) ...[
          if (i > 0) const SizedBox(height: Space.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Icon(icon, size: 20, color: color),
              ),
              const SizedBox(width: Space.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      points[i].titleIn(feedbackL10n(context)),
                      style: context.text.labelLarge,
                    ),
                    const SizedBox(height: Space.xs),
                    Text(
                      points[i].detailIn(feedbackL10n(context)),
                      style: context.text.bodyMedium?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                    if (showBlocker && points[i].blocker != null) ...[
                      const SizedBox(height: Space.xs),
                      Text(
                        l.blockerLabel(points[i].blocker!.label(l)),
                        style: context.text.labelSmall?.copyWith(
                          color: context.brand.amber,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Future<void> _addToPlan(
    BuildContext context,
    WidgetRef ref,
    SessionRecord session,
  ) async {
    final l = context.l10n;
    final bands = ref.read(bandsProvider);
    final blockers = [
      ...session.blockers,
      ...ref
          .read(recurringBlockersProvider)
          .where((b) => !session.blockers.contains(b)),
    ];
    await ref
        .read(databaseProvider)
        .replacePlan(
          const RevisionPlanner().build(
            bands: bands,
            blockers: blockers,
            phase: ref.read(programPhaseProvider),
          ),
        );
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l.addedToPlan)));
    }
  }
}
