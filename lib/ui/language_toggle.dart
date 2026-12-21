import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../state/providers.dart';
import 'theme.dart';

/// EN / FR pill switcher from the dashboard header.
class LanguageToggle extends ConsumerWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = Localizations.localeOf(context).languageCode;
    Widget option(String code, String label) {
      final selected = current == code;
      return Semantics(
        button: true,
        selected: selected,
        label: code == 'en' ? 'English' : 'Français',
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: () => ref
              .read(settingsProvider.notifier)
              .update((s) => s.copyWith(languageCode: () => code)),
          child: AnimatedContainer(
            duration: Motion.stateChange,
            curve: Curves.easeOut,
            constraints: const BoxConstraints(minWidth: 40, minHeight: 32),
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: Space.sm),
            decoration: BoxDecoration(
              color: selected ? context.brand.royal : Colors.transparent,
              borderRadius: BorderRadius.circular(999),
            ),
            child: ExcludeSemantics(
              child: Text(
                label,
                style: context.text.labelSmall?.copyWith(
                  color: selected
                      ? (context.theme.brightness == Brightness.light
                            ? Brand.onRoyal
                            : context.colors.onPrimary)
                      : context.colors.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Center(
      child: Container(
        padding: const EdgeInsets.all(Space.xs),
        decoration: BoxDecoration(
          color: context.colors.surfaceContainer,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: context.colors.outlineVariant),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [option('en', 'EN'), option('fr', 'FR')],
        ),
      ),
    );
  }
}
