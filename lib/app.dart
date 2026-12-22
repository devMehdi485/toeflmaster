import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'l10n/app_localizations.dart';
import 'router.dart';
import 'state/providers.dart';
import 'ui/in_app_banner.dart';
import 'ui/theme.dart';

class ToeflMasterApp extends ConsumerWidget {
  const ToeflMasterApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final code = ref.watch(settingsProvider.select((s) => s.languageCode));
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      locale: code == null ? null : Locale(code),
      supportedLocales: AppLocalizations.supportedLocales,
      // Declared here rather than taken from AppLocalizations: the material
      // delegates must come from material_ui, and older gen-l10n versions
      // (Flutter < 3.50.3) generate flutter_localizations ones instead.
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) =>
          InAppBannerHost(child: child ?? const SizedBox.shrink()),
    );
  }
}
