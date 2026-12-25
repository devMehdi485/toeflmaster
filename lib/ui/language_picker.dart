import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/languages.dart';
import '../state/providers.dart';
import 'labels.dart';
import 'theme.dart';

/// Globe chip with the current language; opens [showLanguagePicker].
class LanguageButton extends ConsumerWidget {
  const LanguageButton({super.key, this.onDark = false, this.compact = false});

  /// White on the indigo band of the login screen.
  final bool onDark;

  /// Globe only, for crowded app bars.
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final current = languageForLocale(Localizations.localeOf(context));
    final color = onDark ? Colors.white : context.colors.onSurface;
    if (compact) {
      return IconButton(
        tooltip: '${l.language}: ${current.nativeName}',
        icon: Icon(Icons.language, color: color),
        onPressed: () => showLanguagePicker(context, ref),
      );
    }
    return Semantics(
      button: true,
      label: '${l.language}: ${current.nativeName}',
      child: ExcludeSemantics(
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: () => showLanguagePicker(context, ref),
          child: Container(
            constraints: const BoxConstraints(minHeight: 48),
            padding: const EdgeInsets.symmetric(horizontal: Space.md),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: onDark
                    ? Colors.white.withValues(alpha: 0.5)
                    : context.colors.outlineVariant,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.language, size: 18, color: color),
                const SizedBox(width: Space.xs),
                Text(
                  current.nativeName,
                  style: context.text.labelLarge?.copyWith(color: color),
                ),
                Icon(Icons.arrow_drop_down, size: 20, color: color),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Bottom sheet listing the phone's language and every offered language,
/// each written in its own language.
Future<void> showLanguagePicker(BuildContext context, WidgetRef ref) {
  final l = context.l10n;
  final saved = ref.read(settingsProvider).languageCode;
  final languages = visibleLanguages();
  // The sheet opens above the tab bar; it closes itself once a language
  // is chosen.
  late BuildContext sheetContext;
  void choose(String? code) {
    ref
        .read(settingsProvider.notifier)
        .update((s) => s.copyWith(languageCode: () => code));
    Navigator.pop(sheetContext);
  }

  Widget tile({
    required String title,
    String? subtitle,
    required bool selected,
    required VoidCallback onTap,
    TextDirection? direction,
  }) => ListTile(
    minTileHeight: 56,
    title: Text(title, textDirection: direction),
    subtitle: subtitle == null ? null : Text(subtitle),
    trailing: selected
        ? Icon(Icons.check, color: context.colors.primary)
        : null,
    selected: selected,
    onTap: onTap,
  );

  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheet) {
      sheetContext = sheet;
      return SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(sheet).height * 0.8,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  Space.xl,
                  0,
                  Space.xl,
                  Space.sm,
                ),
                child: Text(l.language, style: sheet.text.titleLarge),
              ),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    tile(
                      title: l.languageSystem,
                      selected: saved == null,
                      onTap: () => choose(null),
                    ),
                    const Divider(height: 1),
                    for (final lang in languages)
                      tile(
                        title: lang.nativeName,
                        selected: saved == lang.code,
                        direction: lang.rtl
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                        onTap: () => choose(lang.code),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
