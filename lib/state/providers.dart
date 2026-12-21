import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/content_repository.dart';
import '../data/database.dart';
import '../data/settings_repository.dart';
import '../domain/adaptive_engine.dart';
import '../domain/models.dart';
import '../domain/progress_stats.dart';
import '../domain/revision_plan.dart';
import '../services/coach_service.dart';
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

final contentBankProvider = FutureProvider<ContentBank>(
  (ref) => ContentBank.load(),
);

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
  final s = SpeechService();
  ref.onDispose(s.dispose);
  return s;
});

final coachModelManagerProvider = Provider((ref) => CoachModelManager());

final coachServiceProvider = Provider<CoachService>(
  (ref) => CoachService(
    modelManager: ref.watch(coachModelManagerProvider),
    settings: () => ref.read(settingsProvider),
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

  /// Stores [r]. With [adapt], moves the skill level up or down from the
  /// accuracy (+1 at 80 % or more, -1 under 50 %).
  Future<int> record(
    SessionRecord r, {
    bool isDiagnostic = false,
    bool adapt = true,
  }) async {
    final id = await _db.addSession(r, isDiagnostic: isDiagnostic);
    if (isDiagnostic || !adapt) return id;
    await adaptLevel(r.skill, r.accuracy);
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
  }

  Future<void> regeneratePlan(
    Map<Skill, double> bands,
    List<Blocker> blockers,
  ) => _db.replacePlan(
    const RevisionPlanner().build(bands: bands, blockers: blockers),
  );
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
