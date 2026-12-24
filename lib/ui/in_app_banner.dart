import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../router.dart';
import '../state/account_providers.dart';
import 'labels.dart';
import 'theme.dart';

/// Shows [inAppMessageProvider] messages at the top of every screen, for
/// six seconds or until dismissed. Wraps the router's output in app.dart.
class InAppBannerHost extends ConsumerStatefulWidget {
  const InAppBannerHost({super.key, required this.child});
  final Widget child;

  @override
  ConsumerState<InAppBannerHost> createState() => _InAppBannerHostState();
}

class _InAppBannerHostState extends ConsumerState<InAppBannerHost> {
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(inAppMessageProvider, (_, m) {
      _timer?.cancel();
      if (m != null) {
        _timer = Timer(
          const Duration(seconds: 6),
          ref.read(inAppMessageProvider.notifier).dismiss,
        );
      }
    });
    final message = ref.watch(inAppMessageProvider);
    final l = context.l10n;
    final title = message == null
        ? ''
        : message.newContent > 0
        ? l.newContentTitle
        : message.title;
    final body = message == null
        ? ''
        : message.newContent > 0
        ? l.newContentBody(message.newContent)
        : message.body;

    return Stack(
      children: [
        widget.child,
        Positioned(
          left: Space.md,
          right: Space.md,
          top: 0,
          child: SafeArea(
            child: AnimatedSwitcher(
              duration: Motion.surfaceEnter,
              transitionBuilder: (child, a) => SlideTransition(
                position: Tween(
                  begin: const Offset(0, -1),
                  end: Offset.zero,
                ).animate(CurvedAnimation(parent: a, curve: Motion.enterCurve)),
                child: FadeTransition(opacity: a, child: child),
              ),
              child: message == null
                  ? const SizedBox.shrink()
                  : Semantics(
                      liveRegion: true,
                      child: Material(
                        key: ValueKey(message),
                        elevation: 6,
                        color: context.colors.inverseSurface,
                        borderRadius: BorderRadius.circular(Radii.lg),
                        child: Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            Space.lg,
                            Space.sm,
                            Space.xs,
                            Space.sm,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.notifications_active_outlined,
                                color: context.colors.onInverseSurface,
                              ),
                              const SizedBox(width: Space.md),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      title,
                                      style: context.text.titleSmall?.copyWith(
                                        color: context.colors.onInverseSurface,
                                      ),
                                    ),
                                    if (body.isNotEmpty)
                                      Text(
                                        body,
                                        style: context.text.bodySmall?.copyWith(
                                          color:
                                              context.colors.onInverseSurface,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              if (message.route != null)
                                TextButton(
                                  style: TextButton.styleFrom(
                                    foregroundColor:
                                        context.colors.inversePrimary,
                                    minimumSize: const Size(48, 48),
                                  ),
                                  onPressed: () {
                                    ref
                                        .read(inAppMessageProvider.notifier)
                                        .dismiss();
                                    ref
                                        .read(routerProvider)
                                        .push(message.route!);
                                  },
                                  child: Text(l.bannerOpen),
                                ),
                              // No tooltip: the banner sits above the
                              // navigator, where there is no overlay for one.
                              IconButton(
                                color: context.colors.onInverseSurface,
                                icon: Icon(
                                  Icons.close,
                                  semanticLabel: MaterialLocalizations.of(
                                    context,
                                  ).closeButtonTooltip,
                                ),
                                onPressed: ref
                                    .read(inAppMessageProvider.notifier)
                                    .dismiss,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
