import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'features/rewards/rewards_host.dart';
import 'l10n/app_localizations.dart';
import 'l10n/languages.dart';
import 'router.dart';
import 'state/program_providers.dart';
import 'state/providers.dart';
import 'ui/analysis_banner.dart';
import 'ui/in_app_banner.dart';
import 'ui/music_host.dart';
import 'ui/theme.dart';

class ToeflMasterApp extends ConsumerWidget {
  const ToeflMasterApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final code = ref.watch(settingsProvider.select((s) => s.languageCode));
    // Starts each new program week with a fresh plan.
    ref.watch(programWeekKeeperProvider);
    final visible = visibleLanguages();
    final chosen = languageByCode(code);
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      // A language hidden since it was chosen (reviewer build) falls back
      // to the phone's language.
      locale: chosen != null && visible.contains(chosen) ? chosen.locale : null,
      supportedLocales: [for (final l in visible) l.locale],
      localeListResolutionCallback: (locales, _) =>
          resolveAppLocale(locales, visible),
      // Declared here rather than taken from AppLocalizations: the material
      // delegates must come from material_ui, and older gen-l10n versions
      // (Flutter < 3.50.3) generate flutter_localizations ones instead.
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) {
        final language = languageForLocale(Localizations.localeOf(context));
        Widget app = InAppBannerHost(
          child: AnalysisBannerHost(
            child: RewardsHost(
              child: MusicHost(child: child ?? const SizedBox.shrink()),
            ),
          ),
        );
        if (!language.brandFonts) {
          final dark = Theme.of(context).brightness == Brightness.dark;
          app = Theme(
            data: dark
                ? AppTheme.dark(brandFonts: false)
                : AppTheme.light(brandFonts: false),
            child: app,
          );
        }
        return app;
      },
    );
  }
}
