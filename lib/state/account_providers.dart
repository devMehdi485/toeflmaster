import 'dart:async';
import 'dart:ui' show PlatformDispatcher;

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_info.dart';
import '../data/database.dart';
import '../data/remote/api_client.dart';
import '../data/remote/auth_repository.dart';
import '../data/remote/token_store.dart';
import '../data/sync/sync_service.dart';
import '../router.dart';
import '../services/push_service.dart';
import 'providers.dart';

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

String currentLocale(Ref ref) =>
    ref.read(settingsProvider).languageCode ??
    PlatformDispatcher.instance.locale.languageCode;

// ---- Account ----------------------------------------------------------------

class AuthState {
  const AuthState({this.account, this.busy = false});
  final Account? account;
  final bool busy;
  bool get signedIn => account != null;
}

/// Sign-out found work that never reached the server.
class PendingChangesException implements Exception {
  PendingChangesException(this.count);
  final int count;
}

/// The account is optional: without one the app works as in V1, on this
/// phone only. Signing in backs the progress up and syncs it.
class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthState();

  AuthRepository get _repo => ref.read(authRepositoryProvider);
  AppDatabase get _db => ref.read(databaseProvider);

  /// Reads the saved session (called once at start-up).
  Future<void> restore() async {
    state = AuthState(account: await _repo.restore());
  }

  Future<void> signInWithGoogle() =>
      _signIn(() => _repo.signInWithGoogle(locale: currentLocale(ref)));

  Future<void> signInDev(String email) => _signIn(() => _repo.signInDev(email));

  Future<void> _signIn(Future<Account> Function() attempt) async {
    state = AuthState(account: state.account, busy: true);
    try {
      final account = await attempt();
      state = AuthState(account: account);
      await _afterSignIn(account);
    } finally {
      if (state.busy) state = AuthState(account: state.account);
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
            'targetBand': settings.targetBand,
            'locale': currentLocale(ref),
          })
          .catchError((Object _) {}),
    );
    await ref.read(pushServiceProvider).registerToken();
    // Work done as a guest is uploaded to the new account here.
    unawaited(ref.read(syncServiceProvider).syncNow());
  }

  /// Syncs one last time, then forgets the account and its data on this
  /// phone. Throws [PendingChangesException] if some work could not be
  /// uploaded, unless [force] is set.
  Future<void> signOut({bool force = false}) async {
    await ref.read(syncServiceProvider).syncNow();
    final pending = await _db.pendingCount();
    if (pending > 0 && !force) throw PendingChangesException(pending);
    await ref.read(pushServiceProvider).unregisterToken();
    await _repo.signOut();
    await _db.clearAccountData();
    state = const AuthState();
  }

  Future<void> deleteAccount() async {
    await ref.read(pushServiceProvider).unregisterToken();
    await _repo.deleteAccount();
    await _db.clearAccountData();
    state = const AuthState();
  }

  /// The refresh token was refused: back to guest mode, data kept.
  void sessionExpired() => state = const AuthState();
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
    onOpened: (route) => ref.read(routerProvider).push(route),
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

  AppLifecycleListener(onResume: sync.syncNow);
  Connectivity().onConnectivityChanged.listen((links) {
    if (!links.contains(ConnectivityResult.none)) sync.syncNow();
  });
  // The server writes pushes in the phone's language.
  c.listen(
    settingsProvider.select((s) => s.languageCode),
    (_, _) => c.read(pushServiceProvider).registerToken(),
  );
}
