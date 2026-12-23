import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../domain/revision_plan.dart';
import '../../domain/score_mapper.dart';
import '../../services/analysis/analysis_models.dart';
import '../../services/analysis/analysis_service.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import '../analysis/analysis_widgets.dart';
import '../tasks/task_screens.dart';
import 'diagnostic_plan.dart';

class DiagnosticResultsScreen extends ConsumerStatefulWidget {
  const DiagnosticResultsScreen({super.key, this.result});
  final DiagnosticResult? result;

  @override
  ConsumerState<DiagnosticResultsScreen> createState() =>
      _DiagnosticResultsScreenState();
}

class _DiagnosticResultsScreenState
    extends ConsumerState<DiagnosticResultsScreen> {
  bool _planReady = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final groupId = widget.result?.groupId;
    final group = groupId == null
        ? null
        : ref.watch(analysisServiceProvider.select((s) => s.groups[groupId]));
    // Writing and Speaking answers still being analysed.
    final pending = groupId == null
        ? const <AnalysisJob>[]
        : ref.watch(
            analysisServiceProvider.select(
              (s) => [
                for (final j in s.inGroup(groupId))
                  if (j.active) j,
              ],
            ),
          );
    final pendingSkills = {for (final j in pending) j.type.skill};
    final Map<Skill, double> scored = group?.bands ?? ref.watch(bandsProvider);
    final bands = {
      for (final MapEntry(:key, :value) in scored.entries)
        if (!pendingSkills.contains(key)) key: value,
    };
    final List<Blocker> blockers =
        group?.blockers ?? ref.watch(recurringBlockersProvider);
    final overall = ScoreMapper.overallBand(bands);
    final waiting = pending.isNotEmpty;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 72,
        title: Row(
          children: [
            Icon(Icons.check_circle, color: context.brand.success, size: 28),
            const SizedBox(width: Space.sm),
            Expanded(
              child: Text(
                l.diagnosticComplete,
                style: context.text.headlineMedium,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomActions(
        children: [
          OutlinedButton(
            onPressed: () => context.go('/'),
            child: Text(l.backToDashboard),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l.baselineTitle,
                        style: context.text.labelLarge?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    Pill.amber(context, l.pedagogicalEstimate),
                  ],
                ),
                const SizedBox(height: Space.sm),
                if (waiting)
                  PendingAnalyses(jobs: pending, body: l.diagnosticPendingBody)
                else ...[
                  BandFigure(band: overall),
                  Text(
                    l.approxTotal(ScoreMapper.formatTotal(overall)),
                    style: context.text.bodyMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: Space.sm),
                  Pill.royal(
                    context,
                    l.cefrLevel(ScoreMapper.cefr(overall).name.toUpperCase()),
                  ),
                ],
                const Divider(height: Space.xl),
                for (final skill in Skill.values)
                  Padding(
                    padding: const EdgeInsets.only(bottom: Space.sm),
                    child: Row(
                      children: [
                        Icon(skill.icon, size: 20, color: context.brand.royal),
                        const SizedBox(width: Space.sm),
                        Expanded(
                          child: Text(
                            skill.label(l),
                            style: context.text.bodyLarge,
                          ),
                        ),
                        if (pendingSkills.contains(skill))
                          Text(
                            l.analysingShort,
                            style: context.text.bodySmall?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                          )
                        else
                          Text(
                            bands[skill] == null
                                ? '–'
                                : bandText(context, bands[skill]!),
                            style: monoStyle(context, size: 15),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: Space.md),
          if (blockers.isNotEmpty)
            BlockerCard(blocker: blockers.first, title: l.priorityBlocker),
          const SizedBox(height: Space.md),
          Text(l.startingLevels, style: context.text.bodySmall),
          const SizedBox(height: Space.lg),
          FilledButton.icon(
            // The plan needs every skill's score.
            onPressed: _planReady || waiting
                ? null
                : () async {
                    await ref
                        .read(databaseProvider)
                        .replacePlan(
                          const RevisionPlanner().build(
                            bands: bands,
                            blockers: blockers,
                          ),
                        );
                    if (!context.mounted) return;
                    setState(() => _planReady = true);
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(l.planGenerated)));
                  },
            icon: Icon(_planReady ? Icons.check : Icons.auto_awesome, size: 20),
            label: Text(_planReady ? l.planGenerated : l.generatePlan),
          ),
        ],
      ),
    );
  }
}
