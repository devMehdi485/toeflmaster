import 'dart:async';

import 'package:dio/dio.dart';

import '../database.dart';
import '../remote/api_client.dart';

/// A message to show in the in-app banner: a server notification already
/// written in the user's language, or [newContent] items for guests, which
/// the banner words itself.
class InAppMessage {
  const InAppMessage({
    this.title = '',
    this.body = '',
    this.newContent = 0,
    this.route,
  });
  final String title;
  final String body;
  final int newContent;

  /// Where "Open" leads, such as /notifications.
  final String? route;
}

enum SyncPhase { idle, syncing, offline, failed }

class SyncStatus {
  const SyncStatus({this.phase = SyncPhase.idle, this.lastSyncAt});
  final SyncPhase phase;
  final DateTime? lastSyncAt;
}

/// Brings the phone and the server in line:
///
/// 1. content (public): new or changed bank items and lessons since the
///    phone's content version;
/// 2. progress (signed in): uploads pending work, downloads what other
///    devices sent;
/// 3. notifications (signed in): the in-app inbox.
///
/// Everything works offline; a failed sync is retried at the next trigger
/// (start, resume, network back, new work, push).
class SyncService {
  SyncService({
    required this.db,
    required this.api,
    required this.isSignedIn,
    required this.onStatus,
    required this.onMessage,
  });

  final AppDatabase db;
  final ApiClient api;
  final bool Function() isSignedIn;
  final void Function(SyncStatus) onStatus;
  final void Function(InAppMessage) onMessage;

  /// Set by startServices(). Until then (widget tests), [syncSoon] does
  /// nothing.
  bool enabled = false;

  Future<void>? _running;
  bool _again = false;
  Timer? _debounce;

  /// Runs a sync, or queues one more if a sync is already running.
  Future<void> syncNow() {
    if (_running != null) {
      _again = true;
      return _running!;
    }
    return _running = _loop().whenComplete(() => _running = null);
  }

  /// Syncs a few seconds after the last call (new work recorded).
  void syncSoon() {
    if (!enabled) return;
    _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 3), syncNow);
  }

  void dispose() => _debounce?.cancel();

  Future<void> _loop() async {
    do {
      _again = false;
      await _once();
    } while (_again);
  }

  Future<void> _once() async {
    onStatus(const SyncStatus(phase: SyncPhase.syncing));
    try {
      final newContent = await syncContent();
      if (isSignedIn()) {
        await syncProgress();
        await syncNotifications();
      } else if (newContent != null) {
        onMessage(newContent);
      }
      final at = await db.getMeta(MetaKeys.lastSyncAt);
      onStatus(
        SyncStatus(
          lastSyncAt: at == null ? null : DateTime.parse(at).toLocal(),
        ),
      );
    } on Object catch (e) {
      onStatus(
        SyncStatus(phase: isOffline(e) ? SyncPhase.offline : SyncPhase.failed),
      );
    }
  }

  /// Downloads content newer than the phone's version. Returns a banner
  /// message when new content arrived after the first download.
  Future<InAppMessage?> syncContent() async {
    final local =
        int.tryParse(await db.getMeta(MetaKeys.contentVersion) ?? '') ?? 0;
    final remote =
        (await api.getJson(
              '/content/version',
              options: ApiClient.public,
            ))['version']
            as int;
    if (remote <= local) return null;
    final changes = await api.getJson(
      '/content/changes',
      query: {'since': local},
      options: ApiClient.public,
    );
    await db.applyContentChanges(changes);
    final added =
        (changes['items'] as List).length + (changes['courses'] as List).length;
    // The first download only mirrors the bank bundled with the app.
    if (local == 0 || added == 0) return null;
    return InAppMessage(newContent: added, route: '/practice');
  }

  Future<void> syncProgress() async {
    final sent = await db.pendingChanges();
    final cursor = await db.getMeta(MetaKeys.syncCursor); // null: everything
    final response = await api.postJson('/sync', {...sent, 'cursor': cursor});
    await db.applySyncResponse(sent: sent, response: response!);
  }

  Future<void> syncNotifications() async {
    final out = await api.getJson('/notifications');
    final items = (out['items'] as List).cast<Map<String, dynamic>>();
    await db.replaceNotifications(items);
    // Banner for the newest unread notification not announced yet.
    final last =
        int.tryParse(await db.getMeta(MetaKeys.lastBannerNotification) ?? '') ??
        0;
    final fresh = items.where(
      (n) => n['read'] != true && (n['id'] as int) > last,
    );
    if (fresh.isEmpty) return;
    final newest = fresh.first;
    await db.setMeta(MetaKeys.lastBannerNotification, '${newest['id']}');
    if (last == 0 && items.length > 1) return; // first sync on this phone
    // The analysis service shows its own banner when a result is ready.
    if (newest['kind'] == 'analysis_ready') return;
    onMessage(
      InAppMessage(
        title: newest['title'] as String,
        body: newest['body'] as String,
        route: '/notifications',
      ),
    );
  }

  /// Marks notifications read on the server (best effort).
  Future<void> markRead(List<int> ids) async {
    if (ids.isEmpty || !isSignedIn()) return;
    try {
      await api.postJson('/notifications/read', {'ids': ids});
    } on DioException {
      // Read state is cosmetic: a failure is not retried.
    }
  }
}
