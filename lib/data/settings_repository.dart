import 'package:shared_preferences/shared_preferences.dart';

/// The two Gemma builds the app offers. E4B gives the best feedback;
/// E2B suits phones with less than 8 GB of RAM.
enum CoachModel { gemma4E4b, gemma4E2b }

class AppSettings {
  const AppSettings({
    this.languageCode,
    this.userName = '',
    this.onboardingDone = false,
    this.wifiOnlyDownload = true,
    this.reminderMinutes = 19 * 60,
    this.ruleFallback = true,
    this.coachModel = CoachModel.gemma4E4b,
    this.targetBand = 5.0,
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

  AppSettings copyWith({
    String? Function()? languageCode,
    String? userName,
    bool? onboardingDone,
    bool? wifiOnlyDownload,
    int? reminderMinutes,
    bool? ruleFallback,
    CoachModel? coachModel,
    double? targetBand,
  }) => AppSettings(
    languageCode: languageCode == null ? this.languageCode : languageCode(),
    userName: userName ?? this.userName,
    onboardingDone: onboardingDone ?? this.onboardingDone,
    wifiOnlyDownload: wifiOnlyDownload ?? this.wifiOnlyDownload,
    reminderMinutes: reminderMinutes ?? this.reminderMinutes,
    ruleFallback: ruleFallback ?? this.ruleFallback,
    coachModel: coachModel ?? this.coachModel,
    targetBand: targetBand ?? this.targetBand,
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

  AppSettings load() => AppSettings(
    languageCode: _prefs.getString(_lang),
    userName: _prefs.getString(_name) ?? '',
    onboardingDone: _prefs.getBool(_onboarding) ?? false,
    wifiOnlyDownload: _prefs.getBool(_wifi) ?? true,
    reminderMinutes: _prefs.getInt(_reminder) ?? 19 * 60,
    ruleFallback: _prefs.getBool(_fallback) ?? true,
    coachModel:
        CoachModel.values.asNameMap()[_prefs.getString(_model)] ??
        CoachModel.gemma4E4b,
    targetBand: _prefs.getDouble(_target) ?? 5.0,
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
  }
}
