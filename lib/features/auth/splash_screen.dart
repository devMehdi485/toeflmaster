import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../state/account_providers.dart';
import '../../state/app_gate.dart';
import '../../ui/brand.dart';
import '../../ui/labels.dart';

/// Continues the system splash (plain indigo): traces the logo, shows the
/// name, then lets the router move on once the saved session is read.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  var _traced = false;

  Future<void> _onTraced() async {
    setState(() => _traced = true);
    // Leave the finished logo on screen for a moment.
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (mounted) ref.read(appGateProvider.notifier).splashFinished();
  }

  @override
  Widget build(BuildContext context) {
    final restored = ref.watch(authProvider.select((a) => a.restored));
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
                AnimatedLogo(size: 160, onDone: _onTraced),
                AnimatedOpacity(
                  opacity: _traced ? 1 : 0,
                  duration: const Duration(milliseconds: 300),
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
                const SizedBox(height: 32),
                // Only if reading the saved session takes unusually long.
                SizedBox(
                  height: 3,
                  width: 96,
                  child: _traced && !restored
                      ? const LinearProgressIndicator(
                          color: LogoGeometry.gold,
                          backgroundColor: Color(0x33FFFFFF),
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
