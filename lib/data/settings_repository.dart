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
    this.diagnosticCompleted = false,
    this.programStart,
    this.wifiOnlyDownload = true,
    this.reminderMinutes = 19 * 60,
    this.ruleFallback = true,
    this.coachModel = CoachModel.standard,
    this.targetBand = 5.0,
    this.explanationsInEnglish = false,
    this.soundEffects = true,
    this.music = false,
    this.musicVolume = 0.35,
    this.sessionMinutes = 30,
    this.examDate,
    this.reminderOn = true,
  });

  /// null follows the phone's language.
  final String? languageCode;
  final String userName;

  /// The learner went through the diagnostic and confirmed their goal
  /// (exam date, target, daily time): the app opens on the home screen.
  final bool onboardingDone;

  /// The last diagnostic step was answered on this phone. Its Writing and
  /// Speaking answers may still be analysed, so it may not be in the
  /// history yet.
  final bool diagnosticCompleted;

  /// The day the program was made: when the goal was last confirmed.
  final DateTime? programStart;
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

  /// Short sounds for right answers, finished modules and rewards.
  final bool soundEffects;

  /// Calm background music on study screens, at [musicVolume] (0 to 1).
  final bool music;
  final double musicVolume;

  /// The time offered first for the daily session: 10, 30 or 60 minutes.
  final int sessionMinutes;

  /// The day of the learner's TOEFL, if they told us (a local date).
  final DateTime? examDate;

  /// Whether the daily study reminder is scheduled, at [reminderMinutes].
  final bool reminderOn;

  AppSettings copyWith({
    String? Function()? languageCode,
    String? userName,
    bool? onboardingDone,
    bool? diagnosticCompleted,
    DateTime? Function()? programStart,
    bool? wifiOnlyDownload,
    int? reminderMinutes,
    bool? ruleFallback,
    CoachModel? coachModel,
    double? targetBand,
    bool? explanationsInEnglish,
    bool? soundEffects,
    bool? music,
    double? musicVolume,
    int? sessionMinutes,
    DateTime? Function()? examDate,
    bool? reminderOn,
  }) => AppSettings(
    languageCode: languageCode == null ? this.languageCode : languageCode(),
    userName: userName ?? this.userName,
    onboardingDone: onboardingDone ?? this.onboardingDone,
    diagnosticCompleted: diagnosticCompleted ?? this.diagnosticCompleted,
    programStart: programStart == null ? this.programStart : programStart(),
    wifiOnlyDownload: wifiOnlyDownload ?? this.wifiOnlyDownload,
    reminderMinutes: reminderMinutes ?? this.reminderMinutes,
    ruleFallback: ruleFallback ?? this.ruleFallback,
    coachModel: coachModel ?? this.coachModel,
    targetBand: targetBand ?? this.targetBand,
    explanationsInEnglish: explanationsInEnglish ?? this.explanationsInEnglish,
    soundEffects: soundEffects ?? this.soundEffects,
    music: music ?? this.music,
    musicVolume: musicVolume ?? this.musicVolume,
    sessionMinutes: sessionMinutes ?? this.sessionMinutes,
    examDate: examDate == null ? this.examDate : examDate(),
    reminderOn: reminderOn ?? this.reminderOn,
  );
}

class SettingsRepository {
  SettingsRepository(this._prefs);
  final SharedPreferences _prefs;

  static const _lang = 'languageCode';
  static const _name = 'userName';
  static const _onboarding = 'onboardingDone';
  static const _diagnosed = 'diagnosticCompleted';
  static const _programStart = 'programStart';
  static const _wifi = 'wifiOnlyDownload';
  static const _reminder = 'reminderMinutes';
  static const _fallback = 'ruleFallback';
  static const _model = 'coachModel';
  static const _target = 'targetBand';
  static const _explanationsEn = 'explanationsInEnglish';
  static const _effects = 'soundEffects';
  static const _music = 'music';
  static const _musicVolume = 'musicVolume';
  static const _session = 'sessionMinutes';
  static const _exam = 'examDate';
  static const _reminderOn = 'reminderOn';

  static const sessionChoices = [10, 30, 60];

  AppSettings load() => AppSettings(
    languageCode: _prefs.getString(_lang),
    userName: _prefs.getString(_name) ?? '',
    onboardingDone: _prefs.getBool(_onboarding) ?? false,
    diagnosticCompleted: _prefs.getBool(_diagnosed) ?? false,
    programStart: DateTime.tryParse(_prefs.getString(_programStart) ?? ''),
    wifiOnlyDownload: _prefs.getBool(_wifi) ?? true,
    reminderMinutes: _prefs.getInt(_reminder) ?? 19 * 60,
    ruleFallback: _prefs.getBool(_fallback) ?? true,
    coachModel:
        CoachModel.values.asNameMap()[_prefs.getString(_model)] ??
        _legacyPacks[_prefs.getString(_model)] ??
        CoachModel.standard,
    targetBand: _prefs.getDouble(_target) ?? 5.0,
    explanationsInEnglish: _prefs.getBool(_explanationsEn) ?? false,
    soundEffects: _prefs.getBool(_effects) ?? true,
    music: _prefs.getBool(_music) ?? false,
    musicVolume: _prefs.getDouble(_musicVolume) ?? 0.35,
    sessionMinutes: sessionChoices.contains(_prefs.getInt(_session))
        ? _prefs.getInt(_session)!
        : 30,
    examDate: DateTime.tryParse(_prefs.getString(_exam) ?? ''),
    reminderOn: _prefs.getBool(_reminderOn) ?? true,
  );

  Future<void> save(AppSettings s) async {
    if (s.languageCode == null) {
      await _prefs.remove(_lang);
    } else {
      await _prefs.setString(_lang, s.languageCode!);
    }
    await _prefs.setString(_name, s.userName);
    await _prefs.setBool(_onboarding, s.onboardingDone);
    await _prefs.setBool(_diagnosed, s.diagnosticCompleted);
    await _date(_programStart, s.programStart);
    await _prefs.setBool(_wifi, s.wifiOnlyDownload);
    await _prefs.setInt(_reminder, s.reminderMinutes);
    await _prefs.setBool(_fallback, s.ruleFallback);
    await _prefs.setString(_model, s.coachModel.name);
    await _prefs.setDouble(_target, s.targetBand);
    await _prefs.setBool(_explanationsEn, s.explanationsInEnglish);
    await _prefs.setBool(_effects, s.soundEffects);
    await _prefs.setBool(_music, s.music);
    await _prefs.setDouble(_musicVolume, s.musicVolume);
    await _prefs.setInt(_session, s.sessionMinutes);
    await _date(_exam, s.examDate);
    await _prefs.setBool(_reminderOn, s.reminderOn);
  }

  /// Stores a local date (no time), or removes the key.
  Future<void> _date(String key, DateTime? d) => d == null
      ? _prefs.remove(key)
      : _prefs.setString(
          key,
          DateTime(d.year, d.month, d.day).toIso8601String(),
        );
}
