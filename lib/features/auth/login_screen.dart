import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/remote/api_config.dart';
import '../../data/remote/auth_repository.dart';
import '../../state/account_providers.dart';
import '../../ui/brand.dart';
import '../../ui/google_logo.dart';
import '../../ui/labels.dart';
import '../../ui/language_picker.dart';
import '../../ui/theme.dart';

/// Sign-in is required: a Google account keeps the progress and the 7-day
/// plan safe and on every phone.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  String? _error;

  Future<void> _run(Future<void> Function() signIn) async {
    final l = context.l10n;
    setState(() => _error = null);
    try {
      await signIn();
    } on SignInCancelled {
      return;
    } on SignInOffline {
      if (mounted) setState(() => _error = l.loginOffline);
    } on SignInFailed catch (e) {
      if (mounted) setState(() => _error = l.signInFailed(e.reason));
    } on Object catch (e) {
      if (mounted) setState(() => _error = l.signInFailed('$e'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final auth = ref.watch(authProvider);
    final notifier = ref.read(authProvider.notifier);
    final message = _error ?? (auth.expired ? l.sessionExpired : null);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: context.colors.surface,
        body: LayoutBuilder(
          builder: (context, box) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: box.maxHeight),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Band(height: box.maxHeight * 0.34),
                  Transform.translate(
                    offset: const Offset(0, -40),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: Space.page,
                      ),
                      child: _Card(
                        busy: auth.busy,
                        message: message,
                        onGoogle: () => _run(notifier.signInWithGoogle),
                        onDev: kDebugMode && ApiConfig.devLogin
                            ? () => _run(
                                () =>
                                    notifier.signInDev('dev@toeflmaster.local'),
                              )
                            : null,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      Space.xl,
                      0,
                      Space.xl,
                      Space.xl,
                    ),
                    child: Text(
                      l.trademark,
                      textAlign: TextAlign.center,
                      style: context.text.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Indigo band with the logo, the tagline and the language button.
class _Band extends StatelessWidget {
  const _Band({required this.height});
  final double height;

  @override
  Widget build(BuildContext context) => Container(
    height: height < 260 ? 260 : height,
    color: LogoGeometry.indigo,
    child: SafeArea(
      bottom: false,
      child: Column(
        children: [
          const Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Padding(
              padding: EdgeInsets.all(Space.sm),
              child: LanguageButton(onDark: true),
            ),
          ),
          const Spacer(),
          const BrandLockup(height: 56, onDark: true),
          const SizedBox(height: Space.md),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Space.xl),
            child: Text(
              context.l10n.loginTagline,
              textAlign: TextAlign.center,
              style: context.text.bodyLarge?.copyWith(
                color: Colors.white.withValues(alpha: 0.85),
              ),
            ),
          ),
          const Spacer(flex: 2),
        ],
      ),
    ),
  );
}

class _Card extends StatelessWidget {
  const _Card({
    required this.busy,
    required this.message,
    required this.onGoogle,
    required this.onDev,
  });

  final bool busy;
  final String? message;
  final VoidCallback onGoogle;
  final VoidCallback? onDev;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    Widget benefit(IconData icon, String text) => Padding(
      padding: const EdgeInsets.only(bottom: Space.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 22, color: context.brand.royal),
          const SizedBox(width: Space.md),
          Expanded(child: Text(text, style: context.text.bodyMedium)),
        ],
      ),
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1F0B1020),
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          Space.xl,
          Space.xl + Space.sm,
          Space.xl,
          Space.xl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.loginTitle,
              style: context.text.headlineLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Space.sm),
            Text(
              l.loginBody,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Space.xl),
            benefit(Icons.cloud_done_outlined, l.loginBenefitSync),
            benefit(Icons.event_note_outlined, l.loginBenefitPlan),
            benefit(Icons.notifications_active_outlined, l.loginBenefitAlerts),
            if (message != null) ...[
              const SizedBox(height: Space.sm),
              Semantics(
                liveRegion: true,
                child: Container(
                  padding: const EdgeInsets.all(Space.md),
                  decoration: BoxDecoration(
                    color: context.colors.errorContainer,
                    borderRadius: BorderRadius.circular(Radii.md),
                  ),
                  child: Text(
                    message!,
                    style: context.text.bodyMedium?.copyWith(
                      color: context.colors.onErrorContainer,
                    ),
                  ),
                ),
              ),
            ],
            const SizedBox(height: Space.lg),
            _GoogleButton(busy: busy, onPressed: onGoogle),
            if (onDev != null) ...[
              const SizedBox(height: Space.sm),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                ),
                onPressed: busy ? null : onDev,
                child: Text(l.signInDev),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// White button with the Google "G", per Google's sign-in branding.
class _GoogleButton extends StatelessWidget {
  const _GoogleButton({required this.busy, required this.onPressed});
  final bool busy;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final dark = context.theme.brightness == Brightness.dark;
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        backgroundColor: dark ? const Color(0xFF131314) : Colors.white,
        foregroundColor: dark
            ? const Color(0xFFE3E3E3)
            : const Color(0xFF1F1F1F),
        side: BorderSide(
          color: dark ? const Color(0xFF8E918F) : const Color(0xFF747775),
        ),
        shape: const StadiumBorder(),
      ),
      onPressed: busy ? null : onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (busy)
            const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          else
            const GoogleLogo(),
          const SizedBox(width: Space.md),
          Flexible(
            child: Text(
              context.l10n.signInGoogle,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
