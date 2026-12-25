import 'dart:ui' show Locale;

/// An interface language. The tests themselves always stay in English.
class AppLanguage {
  const AppLanguage(
    this.code,
    this.nativeName,
    this.englishName, {
    this.rtl = false,
    this.brandFonts = false,
  });

  /// The ARB suffix and the value saved in the settings: `fr`, `pt`
  /// (Brazilian), `zh` (Simplified), `zh_Hant` (Traditional).
  final String code;

  /// The language's name in that language, as the picker shows it.
  final String nativeName;

  /// Its English name, for the analysis engine's instructions.
  final String englishName;

  final bool rtl;

  /// Jost and Instrument Sans cover this language's alphabet completely.
  /// Otherwise the phone's own font is used for the whole interface, so no
  /// word mixes two fonts.
  final bool brandFonts;

  Locale get locale {
    final parts = code.split('_');
    return parts.length == 1
        ? Locale(code)
        : Locale.fromSubtags(languageCode: parts[0], scriptCode: parts[1]);
  }

  /// BCP 47 tag sent to the server (push notifications in this language).
  String get tag => code.replaceAll('_', '-');
}

/// Every language the app is translated into, roughly by size of their
/// English-test market. Order of the language picker.
const appLanguages = [
  AppLanguage('en', 'English', 'English', brandFonts: true),
  AppLanguage('fr', 'Français', 'French', brandFonts: true),
  AppLanguage('es', 'Español', 'Spanish', brandFonts: true),
  AppLanguage(
    'pt',
    'Português (Brasil)',
    'Brazilian Portuguese',
    brandFonts: true,
  ),
  AppLanguage('zh', '简体中文', 'Simplified Chinese'),
  AppLanguage('zh_Hant', '繁體中文', 'Traditional Chinese'),
  AppLanguage('hi', 'हिन्दी', 'Hindi'),
  AppLanguage('bn', 'বাংলা', 'Bengali'),
  AppLanguage('ur', 'اردو', 'Urdu', rtl: true),
  AppLanguage('ne', 'नेपाली', 'Nepali'),
  AppLanguage('ar', 'العربية', 'Arabic', rtl: true),
  AppLanguage('fa', 'فارسی', 'Persian', rtl: true),
  AppLanguage('tr', 'Türkçe', 'Turkish', brandFonts: true),
  AppLanguage('ja', '日本語', 'Japanese'),
  AppLanguage('ko', '한국어', 'Korean'),
  AppLanguage('vi', 'Tiếng Việt', 'Vietnamese'),
  AppLanguage('id', 'Bahasa Indonesia', 'Indonesian', brandFonts: true),
  AppLanguage('th', 'ไทย', 'Thai'),
  AppLanguage('ru', 'Русский', 'Russian'),
  AppLanguage('uk', 'Українська', 'Ukrainian'),
  AppLanguage('de', 'Deutsch', 'German', brandFonts: true),
  AppLanguage('it', 'Italiano', 'Italian', brandFonts: true),
];

/// Languages a native speaker has reviewed (docs/i18n/REVIEW.md). The
/// others passed every automatic check and are offered too.
const reviewedLanguages = {'en', 'fr'};

/// Languages taken out of the picker, for instance while a faulty
/// translation is fixed. A learner who had chosen one gets the phone's
/// language instead.
const hiddenLanguages = <String>{};

/// The languages the picker offers: all of them but [hidden].
List<AppLanguage> visibleLanguages({Set<String> hidden = hiddenLanguages}) => [
  for (final l in appLanguages)
    if (!hidden.contains(l.code)) l,
];

AppLanguage? languageByCode(String? code) {
  for (final l in appLanguages) {
    if (l.code == code) return l;
  }
  return null;
}

/// The language matching [locale] (`zh-TW` and `zh-HK` read Traditional
/// Chinese, any Portuguese reads Brazilian), or English.
AppLanguage languageForLocale(Locale locale) {
  if (locale.languageCode == 'zh') {
    final traditional =
        locale.scriptCode == 'Hant' ||
        const {'TW', 'HK', 'MO'}.contains(locale.countryCode);
    return languageByCode(traditional ? 'zh_Hant' : 'zh')!;
  }
  return languageByCode(locale.languageCode) ?? appLanguages.first;
}

/// Picks the interface language for the phone's preferred [locales] among
/// the [visible] ones; English when none matches.
Locale resolveAppLocale(List<Locale>? locales, List<AppLanguage> visible) {
  for (final locale in locales ?? const <Locale>[]) {
    final match = languageForLocale(locale);
    if (visible.any((l) => l.code == match.code) &&
        (match.code != 'en' || locale.languageCode == 'en')) {
      return match.locale;
    }
  }
  return const Locale('en');
}
