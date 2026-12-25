import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toefl_master/l10n/app_localizations.dart';
import 'package:toefl_master/l10n/languages.dart';

void main() {
  final all = visibleLanguages();

  test('every listed language has its translation file, and vice versa', () {
    final generated = {
      for (final l in AppLocalizations.supportedLocales)
        [l.languageCode, ?l.scriptCode].join('_'),
    };
    expect(generated, containsAll(appLanguages.map((l) => l.code)));
    expect(appLanguages.map((l) => l.code).toSet(), containsAll(generated));
  });

  test('every language is offered, reviewed or not', () {
    final shown = visibleLanguages().map((l) => l.code).toSet();
    expect(shown, appLanguages.map((l) => l.code).toSet());
    expect(shown, containsAll(reviewedLanguages));
  });

  test('the phone language picks the matching interface language', () {
    Locale pick(List<Locale> phone) => resolveAppLocale(phone, all);
    expect(pick([const Locale('fr', 'CA')]), const Locale('fr'));
    expect(pick([const Locale('pt', 'PT')]), const Locale('pt'));
    expect(
      pick([const Locale('zh', 'TW')]),
      const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
    );
    expect(pick([const Locale('zh', 'CN')]), const Locale('zh'));
    // An unsupported first choice falls through to the next one.
    expect(pick([const Locale('sw'), const Locale('ar')]), const Locale('ar'));
    expect(pick([const Locale('sw')]), const Locale('en'));
  });

  test('a hidden language is never picked from the phone settings', () {
    final shown = visibleLanguages(hidden: {'ja'});
    expect(resolveAppLocale([const Locale('ja')], shown), const Locale('en'));
  });

  test('right-to-left languages are marked', () {
    expect(appLanguages.where((l) => l.rtl).map((l) => l.code).toSet(), {
      'ar',
      'fa',
      'ur',
    });
  });

  test('tags sent to the server are BCP 47', () {
    expect(languageByCode('zh_Hant')!.tag, 'zh-Hant');
    expect(languageByCode('fr')!.tag, 'fr');
  });
}
