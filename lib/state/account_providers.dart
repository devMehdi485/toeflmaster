import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_info.dart';
import '../data/database.dart';
import '../data/remote/api_client.dart';
import '../data/remote/auth_repository.dart';
import '../data/remote/token_store.dart';
import '../data/settings_repository.dart';
import '../data/sync/sync_service.dart';
import '../router.dart';
import '../services/analysis/analysis_service.dart';
import '../services/push_service.dart';
import 'program_providers.dart';
import 'progress_providers.dart';
import 'providers.dart';
import 'reminder_providers.dart';

// ---- Plumbing ---------------------------------------------------------------

final tokenStoreProvider = Provider<TokenStore>((ref) => TokenStore());

final apiClientProvider = Provider<ApiClient>((ref) {
  final api = ApiClient(tokens: ref.watch(tokenStoreProvider));
  api.onSessionExpired = () => ref.read(authProvider.notifier).sessionExpired();
  return api;
});

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(
    ref.watch(apiClientProvider),
    ref.watch(tokenStoreProvider),
  ),
);

/// The interface language as a BCP 47 tag (`fr`, `zh-Hant`): the server
/// writes pushes and notifications in it.
String currentLocale(Ref ref) => interfaceLanguage(ref).tag;

// ---- Account ----------------------------------------------------------------

class AuthState {
  const AuthState({
    this.account,
    this.busy = false,
    this.restored = false,
    this.expired = false,
  });
  final Account? account;
  final bool busy;

  /// The saved session has been read; until then the splash stays up.
  final bool restored;

  /// The server refused the session; the login screen says so.
  final bool expired;

  bool get signedIn => account != null;
}

/// Sign-out found work that never reached the server.
class PendingChangesException implements Exception {
  PendingChangesException(this.count);
  final int count;
}

/// A Google account is required to use the app. Progress lives on the
/// phone first and is synced to the account.
class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthState();

  AuthRepository get _repo => ref.read(authRepositoryProvider);
  AppDatabase get _db => ref.read(databaseProvider);

  /// Reads the saved session (called once at start-up).
  Future<void> restore() async {
    Account? account;
    try {
      account = await _repo.restore();
    } on Object {
      account = null; // unreadable keystore: sign in again
    }
    state = AuthState(account: account, restored: true);
  }

  Future<void> signInWithGoogle() =>
      _signIn(() => _repo.signInWithGoogle(locale: currentLocale(ref)));

  Future<void> signInDev(String email) => _signIn(() => _repo.signInDev(email));

  Future<void> _signIn(Future<Account> Function() attempt) async {
    state = AuthState(account: state.account, busy: true, restored: true);
    try {
      final account = await attempt();
      await _claimPhone(account);
      state = AuthState(account: account, restored: true);
      await _afterSignIn(account);
    } finally {
      if (state.busy) {
        state = AuthState(account: state.account, restored: true);
      }
    }
  }

  /// Progress on this phone belongs to one account. When another account
  /// signs in, the previous one's data is cleared first so it never mixes;
  /// then, unless this phone already went through the first steps, the
  /// server copy is fetched before entering, so a returning learner skips
  /// the diagnostic and keeps their goal.
  Future<void> _claimPhone(Account account) async {
    final owner = await _db.getMeta(MetaKeys.accountOwner);
    if (owner == account.id) return;
    final settings = ref.read(settingsProvider.notifier);
    if (owner != null) {
      await _db.clearAccountData();
      ref.read(analysisServiceProvider.notifier).forget();
      await ref.read(firstStepsResetProvider)();
    }
    // Work done before the first sign-in (V1) is uploaded to this account.
    await _db.setMeta(MetaKeys.accountOwner, account.id);
    final s = ref.read(settingsProvider);
    final ready =
        s.onboardingDone &&
        (s.diagnosticCompleted || await _db.hasDiagnostic());
    if (!ready) {
      state = AuthState(account: account, busy: true, restored: true);
      await ref.read(syncServiceProvider).syncNow();
      if (await _db.hasDiagnostic()) {
        await settings.update(
          (x) => x.copyWith(
            onboardingDone: true,
            targetBand: account.targetBand,
            examDate: account.examDate == null ? null : () => account.examDate,
          ),
        );
      }
    }
  }

  Future<void> _afterSignIn(Account account) async {
    final settings = ref.read(settingsProvider);
    if (settings.userName.isEmpty && account.displayName.isNotEmpty) {
      await ref
          .read(settingsProvider.notifier)
          .update((s) => s.copyWith(userName: account.displayName));
    }
    unawaited(
      _repo
          .updateProfile({
            'locale': currentLocale(ref),
            // The goal is the learner's once they confirmed it.
            if (settings.onboardingDone) ...goalProfile(settings),
          })
          .catchError((Object _) {}),
    );
    await ref.read(pushServiceProvider).registerToken();
    unawaited(ref.read(syncServiceProvider).syncNow());
  }

  /// Syncs one last time, then forgets the account and its data on this
  /// phone. Throws [PendingChangesException] if some work could not be
  /// uploaded, unless [force] is set.
  Future<void> signOut({bool force = false}) async {
    await ref.read(syncServiceProvider).syncNow();
    // An answer still being analysed is work that would be lost too.
    final pending =
        await _db.pendingCount() + ref.read(activeAnalysesProvider).length;
    if (pending > 0 && !force) throw PendingChangesException(pending);
    await ref.read(pushServiceProvider).unregisterToken();
    await _repo.signOut();
    await _db.clearAccountData();
    ref.read(analysisServiceProvider.notifier).forget();
    ref.read(rewardsProvider.notifier).reset();
    await ref.read(firstStepsResetProvider)();
    state = const AuthState(restored: true);
  }

  Future<void> deleteAccount() async {
    await ref.read(pushServiceProvider).unregisterToken();
    await _repo.deleteAccount();
    await _db.clearAccountData();
    ref.read(analysisServiceProvider.notifier).forget();
    ref.read(rewardsProvider.notifier).reset();
    await ref.read(firstStepsResetProvider)();
    state = const AuthState(restored: true);
  }

  /// The refresh token was refused: back to the login screen. The progress
  /// stays on the phone and is uploaded if the same account signs in again.
  void sessionExpired() =>
      state = const AuthState(restored: true, expired: true);
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);

// ---- Sync and in-app messages -------------------------------------------------

class SyncStatusNotifier extends Notifier<SyncStatus> {
  @override
  SyncStatus build() => const SyncStatus();
  void set(SyncStatus s) {
    // Keep the last success time while a new sync runs or fails.
    state = SyncStatus(
      phase: s.phase,
      lastSyncAt: s.lastSyncAt ?? state.lastSyncAt,
    );
  }
}

final syncStatusProvider = NotifierProvider<SyncStatusNotifier, SyncStatus>(
  SyncStatusNotifier.new,
);

class InAppMessageNotifier extends Notifier<InAppMessage?> {
  @override
  InAppMessage? build() => null;
  void show(InAppMessage m) => state = m;
  void dismiss() => state = null;
}

final inAppMessageProvider =
    NotifierProvider<InAppMessageNotifier, InAppMessage?>(
      InAppMessageNotifier.new,
    );

final syncServiceProvider = Provider<SyncService>((ref) {
  final service = SyncService(
    db: ref.watch(databaseProvider),
    api: ref.watch(apiClientProvider),
    isSignedIn: () => ref.read(authProvider).signedIn,
    onStatus: (s) => ref.read(syncStatusProvider.notifier).set(s),
    onMessage: (m) => ref.read(inAppMessageProvider.notifier).show(m),
  );
  ref.onDispose(service.dispose);
  return service;
});

final pushServiceProvider = Provider<PushService>(
  (ref) => PushService(
    api: ref.watch(apiClientProvider),
    isSignedIn: () => ref.read(authProvider).signedIn,
    locale: () => currentLocale(ref),
    appVersion: appVersion,
    onForegroundMessage: () => ref.read(syncServiceProvider).syncNow(),
    onOpened: (route) => openRoute(ref, route),
  ),
);

// ---- Inbox and lessons --------------------------------------------------------

final notificationsProvider = StreamProvider<List<InboxNotification>>(
  (ref) => ref.watch(databaseProvider).watchNotifications(),
);

final unreadCountProvider = StreamProvider<int>(
  (ref) => ref.watch(databaseProvider).watchUnreadCount(),
);

final coursesProvider = StreamProvider<List<Course>>(
  (ref) => ref.watch(databaseProvider).watchCourses(),
);

final courseByIdProvider = FutureProvider.family<Course?, String>(
  (ref, id) => ref.watch(databaseProvider).courseById(id),
);

/// Deletes the progress on this phone and, when signed in, on the server.
/// Returns false if the server could not be reached (nothing is deleted).
Future<bool> resetProgress(WidgetRef ref) async {
  if (ref.read(authProvider).signedIn) {
    try {
      await ref.read(apiClientProvider).postJson('/sync/reset');
    } on Object {
      return false;
    }
  }
  final db = ref.read(databaseProvider);
  await db.resetAll();
  await db.deleteMeta(MetaKeys.syncCursor);
  ref.read(analysisServiceProvider.notifier).forget();
  // A fresh start begins with a new diagnostic.
  await ref.read(firstStepsResetProvider)();
  return true;
}

// ---- Start-up -----------------------------------------------------------------

/// Starts sign-in restore, push and the sync triggers. Called from main()
/// only, so widget tests never reach the network.
Future<void> startServices(ProviderContainer c) async {
  await c.read(authProvider.notifier).restore();
  final sync = c.read(syncServiceProvider)..enabled = true;
  c.read(sessionRecorderProvider).onChanged = sync.syncSoon;
  unawaited(c.read(pushServiceProvider).init());
  unawaited(sync.syncNow());
  unawaited(c.read(reminderControllerProvider).start());

  // Analyses: the server half is on outside tests; unfinished answers
  // carry on from where the app stopped.
  c.read(analysisServerEnabledProvider.notifier).set(true);
  final analyses = c.read(analysisServiceProvider.notifier);
  unawaited(analyses.resume());

  AppLifecycleListener(
    onResume: () {
      sync.syncNow();
      analyses.setForeground(true);
      // A new day may have started while the app was in the background.
      c.read(reminderControllerProvider).schedule();
    },
    onHide: () => analyses.setForeground(false),
  );
  Connectivity().onConnectivityChanged.listen((links) {
    if (!links.contains(ConnectivityResult.none)) {
      sync.syncNow();
      analyses.networkBack();
    }
  });
  // The server writes pushes in the phone's language.
  c.listen(
    settingsProvider.select((s) => s.languageCode),
    (_, _) => c.read(pushServiceProvider).registerToken(),
  );
}

/// The goal as the profile on the server keeps it, so it follows the
/// learner to another phone.
Map<String, Object?> goalProfile(AppSettings s) => {
  'targetBand': s.targetBand,
  'examDate': s.examDate == null ? null : dateOnly(s.examDate!),
};
