import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/sync/sync_service.dart' show InAppMessage;
import '../router.dart';
import '../services/analysis/analysis_models.dart';
import '../services/analysis/analysis_service.dart';
import '../services/sound_service.dart';
import '../state/account_providers.dart';
import '../state/providers.dart';
import 'labels.dart';

/// Says "your feedback is ready" when an analysis finishes, with a button
/// to open it, unless the learner is already looking at it.
///
/// While a task, the diagnostic or a section is under way, the banner
/// waits until the learner leaves it: nothing interrupts a timed test.
class AnalysisBannerHost extends ConsumerStatefulWidget {
  const AnalysisBannerHost({super.key, required this.child});
  final Widget child;

  /// Routes where a banner would interrupt a test or a study session.
  static bool isFocusRoute(String path) =>
      path.startsWith('/task/') ||
      path == '/diagnostic' ||
      path.startsWith('/section/') ||
      path == '/session';

  @override
  ConsumerState<AnalysisBannerHost> createState() => _AnalysisBannerHostState();
}

class _AnalysisBannerHostState extends ConsumerState<AnalysisBannerHost> {
  StreamSubscription<AnalysisJob>? _done;
  GoRouter? _router;
  final _later = <String>[];

  @override
  void initState() {
    super.initState();
    _done = ref
        .read(analysisServiceProvider.notifier)
        .completions
        .listen(_finished);
    final router = ref.read(routerProvider);
    router.routerDelegate.addListener(_moved);
    _router = router;
  }

  @override
  void dispose() {
    _done?.cancel();
    _router?.routerDelegate.removeListener(_moved);
    super.dispose();
  }

  /// The top page, pushed ones included (the configuration's URI only
  /// names the page under them).
  String get _path {
    try {
      return _router!.routerDelegate.currentConfiguration.last.matchedLocation;
    } on Object {
      return '';
    }
  }

  void _finished(AnalysisJob job) {
    // Let a waiting screen that is open take the learner to the result
    // first; then decide.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (AnalysisBannerHost.isFocusRoute(_path)) {
        _later.add(job.id);
      } else {
        _announce(job.id);
      }
    });
  }

  void _moved() {
    if (_later.isEmpty || AnalysisBannerHost.isFocusRoute(_path)) return;
    // The newest is announced; the others are in the history already.
    final id = _later.last;
    _later.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _announce(id);
    });
  }

  void _announce(String id) {
    final service = ref.read(analysisServiceProvider.notifier);
    final job = ref.read(analysisJobProvider(id));
    if (job == null || job.opened || job.sessionId == null) return;
    if (service.isWatched(id)) return;
    final l = context.l10n;
    ref
        .read(inAppMessageProvider.notifier)
        .show(
          InAppMessage(
            title: l.analysisReadyTitle,
            body: l.analysisReadyBody(job.type.officialName),
            route: '/feedback/${job.sessionId}',
          ),
        );
    service.markOpened(id);
    unawaited(ref.read(soundServiceProvider).play(Sfx.notify));
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
