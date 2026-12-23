import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/sound_service.dart';
import '../../state/app_gate.dart';
import '../../state/providers.dart';
import '../../ui/brand.dart';
import '../../ui/labels.dart';

/// Continues the system splash (plain indigo): a point of light traces the
/// logo, the gold dot lands with a burst of light and the logo sound, the
/// name rises in, then the router moves on once the saved session is read.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  var _landed = false;

  /// Loads the logo sound first (at most 250 ms), so it starts with the
  /// animation.
  late final Future<void> _ready = ref
      .read(soundServiceProvider)
      .preload(const [Sfx.logo])
      .timeout(const Duration(milliseconds: 250), onTimeout: () {});

  void _onDone() {
    if (mounted) ref.read(appGateProvider.notifier).splashFinished();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: LogoGeometry.indigo,
        body: Semantics(
          label: context.l10n.appTitle,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedLogo(
                  size: 160,
                  start: _ready,
                  onStart: () => ref.read(soundServiceProvider).play(Sfx.logo),
                  onLanded: () => setState(() => _landed = true),
                  onDone: _onDone,
                ),
                AnimatedSlide(
                  offset: _landed ? Offset.zero : const Offset(0, 0.4),
                  duration: const Duration(milliseconds: 450),
                  curve: Curves.easeOutCubic,
                  child: AnimatedOpacity(
                    opacity: _landed ? 1 : 0,
                    duration: const Duration(milliseconds: 450),
                    child: const Text(
                      'TOEFL MASTER',
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                        fontFamily: 'Jost',
                        fontWeight: FontWeight.w700,
                        fontSize: 24,
                        letterSpacing: 2,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
