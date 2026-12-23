import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/analysis/analysis_models.dart';
import '../../services/analysis/analysis_service.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import 'analysis_widgets.dart';

/// Follows one answer's analysis with a real 0–100 % bar. The learner can
/// leave at any time: the work goes on and a banner says when it is done.
/// At 100 % the feedback opens by itself.
class AnalysisScreen extends ConsumerStatefulWidget {
  const AnalysisScreen({super.key, required this.analysisId});
  final String analysisId;

  @override
  ConsumerState<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends ConsumerState<AnalysisScreen> {
  late final AnalysisService _service = ref.read(
    analysisServiceProvider.notifier,
  );
  bool _left = false;

  /// Whether the job exists, once read from the database if needed.
  late final Future<bool> _exists = _service.ensureLoaded(widget.analysisId);

  @override
  void initState() {
    super.initState();
    _service.watch(widget.analysisId);
    // Already finished (a blank answer, the rubric, or opened from a
    // notification later): straight to the feedback.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final job = ref.read(analysisJobProvider(widget.analysisId));
      if (job != null) _openIfDone(job);
    });
  }

  @override
  void dispose() {
    _service.unwatch(widget.analysisId);
    super.dispose();
  }

  void _openIfDone(AnalysisJob job) {
    if (_left || !mounted) return;
    if (job.stage != AnalysisStage.done || job.sessionId == null) return;
    _left = true;
    _service.markOpened(job.id);
    context.pushReplacement('/feedback/${job.sessionId}');
  }

  void _leave() {
    _left = true;
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/');
    }
  }

  Future<void> _cancel() async {
    final l = context.l10n;
    final sure = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.analysisCancelTitle),
        content: Text(l.analysisCancelBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(l.analysisKeep),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(l.analysisCancel),
          ),
        ],
      ),
    );
    if (sure == true) await _service.cancel(widget.analysisId);
  }

  Future<void> _retry() async {
    final id = await _service.retry(widget.analysisId);
    if (id != null && mounted) context.pushReplacement('/analysis/$id');
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    ref.listen(analysisJobProvider(widget.analysisId), (_, job) {
      if (job != null) _openIfDone(job);
    });
    final job = ref.watch(analysisJobProvider(widget.analysisId));
    if (job == null) {
      return Scaffold(
        appBar: AppBar(),
        body: FutureBuilder(
          future: _exists,
          builder: (context, found) => found.data == false
              ? WaitingNote(message: l.analysisNotFound)
              : const WaitingNote(),
        ),
      );
    }
    final failed = job.stage == AnalysisStage.failed;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.analysisTitle),
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
          icon: const Icon(Icons.close),
          onPressed: _leave,
        ),
      ),
      bottomNavigationBar: BottomActions(
        children: [
          if (failed) ...[
            OutlinedButton(
              onPressed: () => _service.useEstimate(job.id),
              child: Text(l.analysisUseEstimate),
            ),
            FilledButton(onPressed: _retry, child: Text(l.actionRetry)),
          ] else if (job.stage == AnalysisStage.done && job.sessionId != null)
            FilledButton(
              onPressed: () => _openIfDone(job),
              child: Text(l.analysisOpenFeedback),
            )
          else if (job.active) ...[
            // Waiting for the network may take long: the estimate is the
            // way out.
            if (job.stage == AnalysisStage.waitingNetwork)
              OutlinedButton(
                onPressed: () => _service.useEstimate(job.id),
                child: Text(l.analysisUseEstimate),
              ),
            FilledButton.tonal(
              onPressed: _leave,
              child: Text(l.analysisBackground),
            ),
          ] else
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  job.type.officialName,
                  style: context.text.labelLarge?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: Space.sm),
                AnalysisGauge(job: job),
                const SizedBox(height: Space.md),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    analysisStatusText(context, job),
                    style: context.text.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: Space.md),
          AppCard(child: AnalysisSteps(job: job)),
          if (job.limitReached) ...[
            const SizedBox(height: Space.md),
            InfoNote(text: l.analysisLimitReached),
          ],
          if (job.active) ...[
            const SizedBox(height: Space.md),
            InfoNote(text: l.analysisBackgroundHint),
          ],
          if (job.active) ...[
            const SizedBox(height: Space.sm),
            TextButton(onPressed: _cancel, child: Text(l.analysisCancel)),
          ],
        ],
      ),
    );
  }
}
