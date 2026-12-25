import 'dart:convert';
import 'dart:ui' show PlatformDispatcher;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/content_repository.dart';
import '../data/database.dart';
import '../data/settings_repository.dart';
import '../domain/adaptive_engine.dart';
import '../domain/models.dart';
import '../domain/progress_stats.dart';
import '../domain/revision_plan.dart';
import '../domain/score_mapper.dart';
import '../l10n/languages.dart';
import '../services/coach_service.dart';
import '../services/sound_service.dart';
import '../services/speech_service.dart';

/// Overridden in main() with the loaded instance.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('Override sharedPreferencesProvider'),
);

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// The bank bundled with the app, parsed once.
final assetBankProvider = FutureProvider<ContentBank>(
  (ref) => ContentBank.load(),
);

/// Version of the content downloaded from the server (null before the
/// first download).
final contentVersionProvider = StreamProvider<String?>(
  (ref) => ref.watch(databaseProvider).watchMeta(MetaKeys.contentVersion),
);

/// Code of the language hints, explanations and coach feedback are shown
/// in (`en` with the "explanations in English" setting).
final explanationLanguageProvider = Provider<String>((ref) {
  ref.watch(
    settingsProvider.select((s) => (s.languageCode, s.explanationsInEnglish)),
  );
  return explanationLanguage(ref).code;
});

/// The bundled bank with the downloaded items laid over it, hints and
/// explanations in the explanation language. Rebuilt when a sync brings a
/// new content version or the language changes.
final contentBankProvider = FutureProvider<ContentBank>((ref) async {
  ref.watch(contentVersionProvider.select((v) => v.value));
  final language = ref.watch(explanationLanguageProvider);
  final bundled = await ref.watch(assetBankProvider.future);
  final rows = await ref.read(databaseProvider).remoteItems();
  final translations = language == 'en'
      ? <String, Map<String, String>>{}
      : await ContentBank.loadTranslations(language);
  if (rows.isEmpty) return bundled.localized(translations);
  final live = [
    for (final r in rows.where((r) => !r.retired))
      (r.kind, jsonDecode(r.payloadJson) as Map<String, dynamic>),
  ];
  // Downloaded items may carry their own translations:
  // payload.translations.<language>.<id>.{explanation, hint}.
  if (language != 'en') {
    for (final (_, payload) in live) {
      final t = (payload['translations'] as Map<String, dynamic>?)?[language];
      translations.addAll(
        ContentBank.parseTranslations(t as Map<String, dynamic>?),
      );
    }
  }
  return bundled
      .overlay(ContentBank.fromRemote(live), {
        for (final r in rows)
          if (r.retired) r.id,
      })
      .localized(translations);
});

class SettingsNotifier extends Notifier<AppSettings> {
  late SettingsRepository _repo;

  @override
  AppSettings build() {
    _repo = SettingsRepository(ref.watch(sharedPreferencesProvider));
    return _repo.load();
  }

  Future<void> update(AppSettings Function(AppSettings) change) async {
    state = change(state);
    await _repo.save(state);
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);

final speechServiceProvider = Provider<SpeechService>((ref) {
  final s = SpeechService(focus: ref.watch(soundServiceProvider));
  ref.onDispose(s.dispose);
  return s;
});

/// Makes the sound service: [SoundService.silent] in widget tests.
final soundFactoryProvider = Provider<SoundService Function()>(
  (ref) => SoundService.new,
);

/// Interface sounds and study music, following the settings.
final soundServiceProvider = Provider<SoundService>((ref) {
  final s = ref.watch(soundFactoryProvider)();
  void apply(AppSettings x) => s.configure(
    effects: x.soundEffects,
    music: x.music,
    musicVolume: x.musicVolume,
  );
  apply(ref.read(settingsProvider));
  ref.listen(settingsProvider, (_, x) => apply(x));
  ref.onDispose(s.dispose);
  return s;
});

final coachModelManagerProvider = Provider((ref) => CoachModelManager());

/// The interface language: the one chosen in the settings, else the
/// phone's, among the languages offered.
AppLanguage interfaceLanguage(Ref ref) {
  final visible = visibleLanguages();
  final chosen = languageByCode(ref.read(settingsProvider).languageCode);
  if (chosen != null && visible.contains(chosen)) return chosen;
  return languageForLocale(
    resolveAppLocale(PlatformDispatcher.instance.locales, visible),
  );
}

/// The language coach feedback and explanations are written in.
AppLanguage explanationLanguage(Ref ref) =>
    ref.read(settingsProvider).explanationsInEnglish
    ? appLanguages.first
    : interfaceLanguage(ref);

final coachServiceProvider = Provider<CoachService>(
  (ref) => CoachService(
    modelManager: ref.watch(coachModelManagerProvider),
    settings: () => ref.read(settingsProvider),
    feedbackLanguage: () => explanationLanguage(ref).englishName,
  ),
);

/// Model download state, shown in Settings and on the coach screen.
class CoachModelNotifier extends Notifier<CoachModelState> {
  @override
  CoachModelState build() {
    final model = ref.watch(settingsProvider.select((s) => s.coachModel));
    Future.microtask(() => refresh(model));
    return const ModelNotInstalled();
  }

  Future<void> refresh([CoachModel? model]) async {
    final m = model ?? ref.read(settingsProvider).coachModel;
    state = await ref.read(coachModelManagerProvider).status(m);
  }

  Future<void> download() async {
    if (state is ModelDownloading) return;
    final s = ref.read(settingsProvider);
    state = const ModelDownloading(0);
    state = await ref
        .read(coachModelManagerProvider)
        .download(
          s.coachModel,
          wifiOnly: s.wifiOnlyDownload,
          onProgress: (p) => state = ModelDownloading(p),
        );
  }

  Future<void> remove() async {
    await ref
        .read(coachModelManagerProvider)
        .remove(ref.read(settingsProvider).coachModel);
    state = const ModelNotInstalled();
  }
}

final coachModelProvider =
    NotifierProvider<CoachModelNotifier, CoachModelState>(
      CoachModelNotifier.new,
    );

// ---- Progress ---------------------------------------------------------------

final sessionsProvider = StreamProvider<List<SessionRecord>>(
  (ref) => ref.watch(databaseProvider).watchSessions(),
);

final levelsProvider = StreamProvider<Map<Skill, int>>(
  (ref) => ref.watch(databaseProvider).watchLevels(),
);

final planProvider = StreamProvider<List<RevisionDay>>(
  (ref) => ref.watch(databaseProvider).watchPlan(),
);

final bandsProvider = Provider<Map<Skill, double>>((ref) {
  final sessions = ref.watch(sessionsProvider).value ?? const [];
  return ProgressStats.currentBands(sessions);
});

/// Saves a finished task, adapts the level and returns the stored id.
class SessionRecorder {
  SessionRecorder(this._db);
  final AppDatabase _db;
  static const engine = AdaptiveEngine();

  /// Called after every change worth syncing (set by startServices).
  void Function()? onChanged;

  /// Stores [r]. With [adapt], moves the skill level up or down from the
  /// accuracy (+1 at 80 % or more, -1 under 50 %).
  Future<int> record(
    SessionRecord r, {
    bool isDiagnostic = false,
    bool adapt = true,
  }) async {
    final id = await _db.addSession(r, isDiagnostic: isDiagnostic);
    if (!isDiagnostic && adapt) await adaptLevel(r.skill, r.accuracy);
    onChanged?.call();
    return id;
  }

  Future<void> adaptLevel(Skill skill, double accuracy) async {
    final current = await _db.levelOf(skill);
    await _db.setLevel(
      skill,
      engine.nextLevel(current: current, accuracy: accuracy),
    );
  }

  /// Sets starting levels from the diagnostic bands.
  Future<void> setStartingLevels(Map<Skill, double> bands) async {
    for (final e in bands.entries) {
      await _db.setLevel(e.key, AdaptiveEngine.levelFromBand(e.value));
    }
    onChanged?.call();
  }

  /// Keeps the placement test result in the diagnostic history.
  Future<void> recordDiagnostic(
    Map<Skill, double> bands,
    List<Blocker> blockers,
  ) async {
    if (bands.isEmpty) return;
    final overall = ScoreMapper.overallBand(bands);
    await _db.addDiagnostic(
      bands: bands,
      overallBand: overall,
      score120: ScoreMapper.totalEquivalent(overall),
      blockers: blockers,
    );
    onChanged?.call();
  }

  Future<void> regeneratePlan(
    Map<Skill, double> bands,
    List<Blocker> blockers,
  ) async {
    await _db.replacePlan(
      const RevisionPlanner().build(bands: bands, blockers: blockers),
    );
    onChanged?.call();
  }
}

final sessionRecorderProvider = Provider(
  (ref) => SessionRecorder(ref.watch(databaseProvider)),
);

final sessionByIdProvider = FutureProvider.family<SessionRecord?, int>(
  (ref, id) => ref.watch(databaseProvider).sessionById(id),
);

/// Blockers seen most often over the last 20 sessions.
final recurringBlockersProvider = Provider<List<Blocker>>((ref) {
  final sessions = ref.watch(sessionsProvider).value ?? const [];
  return AdaptiveEngine.dominantBlockers(
    sessions.take(20).expand((s) => s.blockers),
    limit: 3,
  );
});

/// Ids of content already practised, so the next pick is a new item.
final seenIdsProvider = Provider<Set<String>>(
  (ref) => {
    for (final s
        in ref.watch(sessionsProvider).value ?? const <SessionRecord>[])
      ...s.contentIds,
  },
);
