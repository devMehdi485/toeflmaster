/// Server settings, passed at build time:
///
///     flutter run \
///       --dart-define=API_BASE_URL=http://192.168.1.20:8000 \
///       --dart-define=GOOGLE_SERVER_CLIENT_ID=xxx.apps.googleusercontent.com
///
/// The default URL reaches a server running on the computer from the
/// Android emulator.
abstract final class ApiConfig {
  static const baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:8000',
  );

  /// The *Web* OAuth client id: Google issues the ID token for it, and the
  /// server accepts tokens addressed to it (GOOGLE_CLIENT_IDS).
  static const googleServerClientId = String.fromEnvironment(
    'GOOGLE_SERVER_CLIENT_ID',
  );

  /// Shows a "developer sign-in" button that skips Google (debug builds
  /// only, and only if the server has DEV_LOGIN=true).
  static const devLogin = bool.fromEnvironment('DEV_LOGIN');
}
