import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

import '../data/remote/api_client.dart';

/// Push notifications through Firebase Cloud Messaging.
///
/// Uses FCM registration tokens, which the server targets with the HTTP v1
/// API. firebase_messaging 17 deprecates them in favour of installation-id
/// registration (register/onRegistered), which needs a manifest flag and a
/// different server target; the token API still works and is kept until
/// both sides move together.
///
/// Until `android/app/google-services.json` exists, Firebase cannot start:
/// push stays off and the app relies on syncs (start, resume, network
/// back) to show new content in the in-app banner.
class PushService {
  PushService({
    required this.api,
    required this.isSignedIn,
    required this.locale,
    required this.appVersion,
    required this.onForegroundMessage,
    required this.onOpened,
  });

  final ApiClient api;
  final bool Function() isSignedIn;
  final String Function() locale;
  final String appVersion;

  /// A push arrived while the app is open: sync, which shows the banner.
  final void Function() onForegroundMessage;

  /// The user tapped a notification: open this route.
  final void Function(String route) onOpened;

  bool _available = false;
  bool get available => _available;

  Future<void> init() async {
    try {
      await Firebase.initializeApp();
    } on Object catch (e) {
      debugPrint('Push off: Firebase is not configured ($e)');
      return;
    }
    _available = true;
    final messaging = FirebaseMessaging.instance;
    await messaging.requestPermission();
    FirebaseMessaging.onMessage.listen((_) => onForegroundMessage());
    FirebaseMessaging.onMessageOpenedApp.listen(_open);
    final initial = await messaging.getInitialMessage();
    if (initial != null) _open(initial);
    // ignore: deprecated_member_use
    messaging.onTokenRefresh.listen(_register);
    await registerToken();
  }

  void _open(RemoteMessage message) => onOpened(routeFor(message.data));

  /// An analysis opens its result (through the waiting screen, which goes
  /// on to the feedback); other notifications open the inbox, which links
  /// onwards.
  static String routeFor(Map<String, dynamic> data) {
    final job = data['jobId'];
    if (data['kind'] == 'analysis_ready' && job is String && job.isNotEmpty) {
      return '/analysis/$job';
    }
    return '/notifications';
  }

  /// Sends this phone's token and language to the server.
  Future<void> registerToken() async {
    if (!_available || !isSignedIn()) return;
    // ignore: deprecated_member_use
    final token = await FirebaseMessaging.instance.getToken();
    if (token != null) await _register(token);
  }

  Future<void> _register(String token) async {
    if (!isSignedIn()) return;
    try {
      await api.postJson('/devices', {
        'fcmToken': token,
        'platform': 'android',
        'locale': locale(),
        'appVersion': appVersion,
      });
    } on DioException catch (e) {
      debugPrint('Push token not registered: ${e.type.name}');
    }
  }

  /// Stops pushes to this phone for the current account (sign-out).
  Future<void> unregisterToken() async {
    if (!_available) return;
    // ignore: deprecated_member_use
    final token = await FirebaseMessaging.instance.getToken();
    if (token == null) return;
    try {
      await api.postJson('/devices/unregister', {'fcmToken': token});
    } on DioException {
      // The server forgets the token when FCM reports it stale.
    }
  }
}
