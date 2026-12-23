import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../router.dart';
import '../state/providers.dart';
import 'analysis_banner.dart';

/// Tells the sound service when the learner is studying (a task, a section,
/// the diagnostic or the daily session), where the optional music plays,
/// and when the app goes to the background, where it stops.
class MusicHost extends ConsumerStatefulWidget {
  const MusicHost({super.key, required this.child});
  final Widget child;

  @override
  ConsumerState<MusicHost> createState() => _MusicHostState();
}

class _MusicHostState extends ConsumerState<MusicHost> {
  GoRouter? _router;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    final router = ref.read(routerProvider);
    router.routerDelegate.addListener(_moved);
    _router = router;
    _lifecycle = AppLifecycleListener(
      onStateChange: (state) => ref.read(soundServiceProvider).foreground =
          state == AppLifecycleState.resumed,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _moved());
  }

  @override
  void dispose() {
    _router?.routerDelegate.removeListener(_moved);
    _lifecycle.dispose();
    super.dispose();
  }

  void _moved() {
    if (!mounted) return;
    String path;
    try {
      path = _router!.routerDelegate.currentConfiguration.last.matchedLocation;
    } on Object {
      path = '';
    }
    ref.read(soundServiceProvider).studying = AnalysisBannerHost.isFocusRoute(
      path,
    );
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
