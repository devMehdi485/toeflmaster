import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/analysis/analysis_models.dart';
import '../../services/analysis/analysis_service.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';

/// The four steps of an analysis, as the learner reads them.
enum AnalysisStep { prepare, send, analyse, finish }

extension AnalysisStepOf on AnalysisJob {
  /// The step running now (the last one once done).
  AnalysisStep get step => switch (stage) {
    AnalysisStage.preparing => AnalysisStep.prepare,
    AnalysisStage.sending ||
    AnalysisStage.waitingNetwork ||
    AnalysisStage.queued => AnalysisStep.send,
    AnalysisStage.analysing => AnalysisStep.analyse,
    AnalysisStage.planning ||
    AnalysisStage.done ||
    AnalysisStage.failed ||
    AnalysisStage.cancelled => AnalysisStep.finish,
  };

  /// Answers analysed on the phone or by the rubric are never sent.
  bool get sendsNothing => engine != AnalysisEngine.server;
}

String analysisStepLabel(
  BuildContext context,
  AnalysisJob job,
  AnalysisStep step,
) {
  final l = context.l10n;
  return switch (step) {
    AnalysisStep.prepare => l.analysisStepPrepare,
    AnalysisStep.send => l.analysisStepSend,
    AnalysisStep.analyse =>
      job.engine == AnalysisEngine.device
          ? l.analysisStepAnalyseDevice
          : l.analysisStepAnalyse,
    AnalysisStep.finish =>
      job.purpose == AnalysisPurpose.practice
          ? l.analysisStepPlan
          : l.analysisStepSave,
  };
}

/// What is happening now, in one sentence.
String analysisStatusText(BuildContext context, AnalysisJob job) {
  final l = context.l10n;
  return switch (job.stage) {
    AnalysisStage.waitingNetwork => l.analysisWaitingNetwork,
    AnalysisStage.queued => l.analysisQueued(job.queuePosition ?? 0),
    AnalysisStage.failed => l.analysisFailedBody,
    AnalysisStage.cancelled => l.analysisCancelled,
    AnalysisStage.done => l.analysisReadyTitle,
    _ => analysisStepLabel(context, job, job.step),
  };
}

/// The step list with done, current and coming steps.
class AnalysisSteps extends StatelessWidget {
  const AnalysisSteps({super.key, required this.job});
  final AnalysisJob job;

  @override
  Widget build(BuildContext context) {
    final steps = [
      for (final s in AnalysisStep.values)
        if (!(s == AnalysisStep.send && job.sendsNothing)) s,
    ];
    final current = job.step;
    return Column(
      children: [
        for (final s in steps)
          _StepRow(
            label: analysisStepLabel(context, job, s),
            state: job.stage == AnalysisStage.done || s.index < current.index
                ? _StepState.done
                : s == current && job.active
                ? _StepState.current
                : _StepState.coming,
          ),
      ],
    );
  }
}

enum _StepState { done, current, coming }

class _StepRow extends StatelessWidget {
  const _StepRow({required this.label, required this.state});
  final String label;
  final _StepState state;

  @override
  Widget build(BuildContext context) {
    final color = switch (state) {
      _StepState.done => context.brand.success,
      _StepState.current => context.brand.royal,
      _StepState.coming => context.colors.outline,
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Space.xs),
      child: Row(
        children: [
          AnimatedSwitcher(
            duration: Motion.of(context, Motion.surfaceEnter),
            child: Icon(
              switch (state) {
                _StepState.done => Icons.check_circle,
                _StepState.current => Icons.radio_button_checked,
                _StepState.coming => Icons.radio_button_unchecked,
              },
              key: ValueKey(state),
              size: 22,
              color: color,
            ),
          ),
          const SizedBox(width: Space.md),
          Expanded(
            child: Text(
              label,
              style: context.text.bodyLarge?.copyWith(
                color: state == _StepState.coming
                    ? context.colors.onSurfaceVariant
                    : context.colors.onSurface,
                fontWeight: state == _StepState.current
                    ? FontWeight.w600
                    : FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The big percentage and the bar.
class AnalysisGauge extends StatelessWidget {
  const AnalysisGauge({super.key, required this.job});
  final AnalysisJob job;

  @override
  Widget build(BuildContext context) {
    final failed = job.stage == AnalysisStage.failed;
    final color = failed ? context.colors.error : context.brand.royal;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: job.progress.toDouble()),
            duration: Motion.of(context, Motion.gauge),
            curve: Motion.gaugeCurve,
            // Like the band scores: the display font, with digits of
            // equal width so the figure does not jitter as it climbs.
            builder: (context, shown, _) => Text(
              context.l10n.percentValue(shown.round()),
              style: context.text.displayMedium?.copyWith(
                color: color,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ),
        const SizedBox(height: Space.sm),
        ThinProgress(
          value: job.progress / 100,
          color: color,
          semanticsLabel: context.l10n.analysisTitle,
        ),
      ],
    );
  }
}

/// Watches [ids] while on screen: their results show here, so no banner.
class _Watching extends ConsumerStatefulWidget {
  const _Watching({required this.ids, required this.child});
  final List<String> ids;
  final Widget child;

  @override
  ConsumerState<_Watching> createState() => _WatchingState();
}

class _WatchingState extends ConsumerState<_Watching> {
  late final AnalysisService _service = ref.read(
    analysisServiceProvider.notifier,
  );
  final _watched = <String>{};

  void _sync() {
    for (final id in widget.ids) {
      if (_watched.add(id)) _service.watch(id);
    }
  }

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(_Watching old) {
    super.didUpdateWidget(old);
    _sync();
  }

  @override
  void dispose() {
    _watched.forEach(_service.unwatch);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Combined progress of answers a score is waiting for (diagnostic,
/// section).
class PendingAnalyses extends StatelessWidget {
  const PendingAnalyses({super.key, required this.jobs, required this.body});
  final List<AnalysisJob> jobs;
  final String body;

  @override
  Widget build(BuildContext context) {
    final progress = jobs.isEmpty
        ? 0.0
        : jobs.fold<int>(0, (n, j) => n + j.progress) / (jobs.length * 100);
    return _Watching(
      ids: [for (final j in jobs) j.id],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.analysingCount(jobs.length),
            style: context.text.titleMedium,
          ),
          const SizedBox(height: Space.sm),
          ThinProgress(value: progress, color: context.brand.royal),
          const SizedBox(height: Space.sm),
          Text(
            body,
            style: context.text.bodySmall?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// A Writing or Speaking task in a results list: its progress, then its
/// score once analysed.
class AnalysisResultRow extends ConsumerWidget {
  const AnalysisResultRow({super.key, required this.analysisId, this.subtitle});
  final String analysisId;
  final String? subtitle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final job = ref.watch(analysisJobProvider(analysisId));
    if (job == null) return const SizedBox.shrink();
    final session = job.sessionId == null
        ? null
        : ref.watch(sessionByIdProvider(job.sessionId!)).value;
    final detail = [
      ?subtitle,
      if (session != null) l.levelN(session.level),
    ].join(' • ');
    return _Watching(
      ids: [analysisId],
      child: AppCard(
        padding: const EdgeInsets.symmetric(
          horizontal: Space.lg,
          vertical: Space.md,
        ),
        onTap: () => context.push(
          session != null
              ? '/feedback/${job.sessionId}'
              : '/analysis/$analysisId',
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(job.type.officialName, style: context.text.titleMedium),
                  if (session == null) ...[
                    Text(
                      analysisStatusText(context, job),
                      style: context.text.bodySmall,
                    ),
                    if (job.active) ...[
                      const SizedBox(height: Space.xs),
                      ThinProgress(
                        value: job.progress / 100,
                        color: context.brand.royal,
                      ),
                    ],
                  ] else if (detail.isNotEmpty)
                    Text(detail, style: context.text.bodySmall),
                ],
              ),
            ),
            if (session != null) ...[
              Text(
                l.pointsOutOf(
                  session.points.toStringAsFixed(
                    session.points % 1 == 0 ? 0 : 1,
                  ),
                  session.maxPoints.toInt().toString(),
                ),
                style: monoStyle(
                  context,
                  color: context.colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: Space.sm),
              Pill.royal(context, bandText(context, session.band)),
            ],
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}

/// Shows "analysing" in the bottom bar's place while answers are analysed,
/// on every tab: a tap opens the oldest one.
class AnalysisStrip extends ConsumerWidget {
  const AnalysisStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = ref.watch(activeAnalysesProvider);
    return AnimatedSize(
      duration: Motion.of(context, Motion.surfaceEnter),
      curve: Motion.enterCurve,
      alignment: Alignment.bottomCenter,
      child: active.isEmpty
          ? const SizedBox(width: double.infinity)
          : _strip(context, active),
    );
  }

  Widget _strip(BuildContext context, List<AnalysisJob> active) {
    final l = context.l10n;
    final percent =
        (active.fold<int>(0, (n, j) => n + j.progress) / active.length).round();
    final waiting = active.every(
      (j) => j.stage == AnalysisStage.waitingNetwork,
    );
    final label = waiting
        ? l.analysisStripWaiting
        : '${l.analysingCount(active.length)} • ${l.percentValue(percent)}';
    return Material(
      color: context.colors.surfaceContainerHigh,
      child: InkWell(
        onTap: () => context.push('/analysis/${active.first.id}'),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.lg),
            child: Row(
              children: [
                Icon(
                  waiting ? Icons.cloud_off_outlined : Icons.auto_awesome,
                  size: 20,
                  color: context.brand.royal,
                ),
                const SizedBox(width: Space.md),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, style: context.text.labelLarge),
                      if (!waiting) ...[
                        const SizedBox(height: Space.xs),
                        SizedBox(
                          height: 4,
                          child: ExcludeSemantics(
                            child: ThinProgress(
                              value: percent / 100,
                              color: context.brand.royal,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
