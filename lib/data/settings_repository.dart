import 'package:shared_preferences/shared_preferences.dart';

/// The two offline analysis packs. Standard gives the best feedback;
/// Compact suits phones with less than 8 GB of RAM. Which engine each pack
/// installs is an implementation detail of coach_service.dart and is never
/// shown in the interface.
enum CoachModel { standard, compact }

/// Values stored by V1, before the packs were renamed.
const _legacyPacks = {
  'gemma4E4b': CoachModel.standard,
  'gemma4E2b': CoachModel.compact,
};

class AppSettings {
  const AppSettings({
    this.languageCode,
    this.userName = '',
    this.onboardingDone = false,
    this.wifiOnlyDownload = true,
    this.reminderMinutes = 19 * 60,
    this.ruleFallback = true,
    this.coachModel = CoachModel.standard,
    this.targetBand = 5.0,
    this.explanationsInEnglish = false,
  });

  /// null follows the phone's language.
  final String? languageCode;
  final String userName;
  final bool onboardingDone;
  final bool wifiOnlyDownload;

  /// Minutes after midnight for the daily study reminder.
  final int reminderMinutes;

  /// Use the deterministic rubric when the AI model is unavailable or busy.
  final bool ruleFallback;
  final CoachModel coachModel;
  final double targetBand;

  /// Hints, explanations and coach feedback in English instead of the
  /// interface language (immersion). The tests are always in English.
  final bool explanationsInEnglish;

  AppSettings copyWith({
    String? Function()? languageCode,
    String? userName,
    bool? onboardingDone,
    bool? wifiOnlyDownload,
    int? reminderMinutes,
    bool? ruleFallback,
    CoachModel? coachModel,
    double? targetBand,
    bool? explanationsInEnglish,
  }) => AppSettings(
    languageCode: languageCode == null ? this.languageCode : languageCode(),
    userName: userName ?? this.userName,
    onboardingDone: onboardingDone ?? this.onboardingDone,
    wifiOnlyDownload: wifiOnlyDownload ?? this.wifiOnlyDownload,
    reminderMinutes: reminderMinutes ?? this.reminderMinutes,
    ruleFallback: ruleFallback ?? this.ruleFallback,
    coachModel: coachModel ?? this.coachModel,
    targetBand: targetBand ?? this.targetBand,
    explanationsInEnglish: explanationsInEnglish ?? this.explanationsInEnglish,
  );
}

class SettingsRepository {
  SettingsRepository(this._prefs);
  final SharedPreferences _prefs;

  static const _lang = 'languageCode';
  static const _name = 'userName';
  static const _onboarding = 'onboardingDone';
  static const _wifi = 'wifiOnlyDownload';
  static const _reminder = 'reminderMinutes';
  static const _fallback = 'ruleFallback';
  static const _model = 'coachModel';
  static const _target = 'targetBand';
  static const _explanationsEn = 'explanationsInEnglish';

  AppSettings load() => AppSettings(
    languageCode: _prefs.getString(_lang),
    userName: _prefs.getString(_name) ?? '',
    onboardingDone: _prefs.getBool(_onboarding) ?? false,
    wifiOnlyDownload: _prefs.getBool(_wifi) ?? true,
    reminderMinutes: _prefs.getInt(_reminder) ?? 19 * 60,
    ruleFallback: _prefs.getBool(_fallback) ?? true,
    coachModel:
        CoachModel.values.asNameMap()[_prefs.getString(_model)] ??
        _legacyPacks[_prefs.getString(_model)] ??
        CoachModel.standard,
    targetBand: _prefs.getDouble(_target) ?? 5.0,
    explanationsInEnglish: _prefs.getBool(_explanationsEn) ?? false,
  );

  Future<void> save(AppSettings s) async {
    if (s.languageCode == null) {
      await _prefs.remove(_lang);
    } else {
      await _prefs.setString(_lang, s.languageCode!);
    }
    await _prefs.setString(_name, s.userName);
    await _prefs.setBool(_onboarding, s.onboardingDone);
    await _prefs.setBool(_wifi, s.wifiOnlyDownload);
    await _prefs.setInt(_reminder, s.reminderMinutes);
    await _prefs.setBool(_fallback, s.ruleFallback);
    await _prefs.setString(_model, s.coachModel.name);
    await _prefs.setDouble(_target, s.targetBand);
    await _prefs.setBool(_explanationsEn, s.explanationsInEnglish);
  }
}
