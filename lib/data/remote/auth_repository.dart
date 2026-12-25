import 'package:dio/dio.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'api_client.dart';
import 'api_config.dart';
import 'token_store.dart';

class SignInCancelled implements Exception {}

/// The server could not be reached (no network, or the API is down).
class SignInOffline implements Exception {}

class SignInFailed implements Exception {
  SignInFailed(this.reason);
  final String reason;
  @override
  String toString() => 'SignInFailed: $reason';
}

/// Google Sign-In on the phone, then the server exchanges the Google ID
/// token for our own tokens.
class AuthRepository {
  AuthRepository(this._api, this._tokens);

  final ApiClient _api;
  final TokenStore _tokens;
  bool _googleReady = false;

  Future<Account?> restore() => _tokens.account();

  Future<Account> signInWithGoogle({required String locale}) async {
    final google = GoogleSignIn.instance;
    if (!_googleReady) {
      await google.initialize(
        serverClientId: ApiConfig.googleServerClientId.isEmpty
            ? null
            : ApiConfig.googleServerClientId,
      );
      _googleReady = true;
    }
    final GoogleSignInAccount user;
    try {
      user = await google.authenticate();
    } on GoogleSignInException catch (e) {
      if (isCancellation(e)) throw SignInCancelled();
      throw SignInFailed(e.description ?? e.code.name);
    }
    final idToken = user.authentication.idToken;
    if (idToken == null) throw SignInFailed('no ID token');
    return _exchange('/auth/google', {'idToken': idToken, 'locale': locale});
  }

  /// Whether the learner left the Google sheet, so nothing is shown.
  ///
  /// Android's Credential Manager also reports "[16] Account reauth failed"
  /// as a cancellation, after an account was picked. That is a Google Cloud
  /// set-up error (no Android OAuth client for this package and signing
  /// key), so it is shown like any other failure.
  static bool isCancellation(GoogleSignInException e) {
    if (e.code != GoogleSignInExceptionCode.canceled &&
        e.code != GoogleSignInExceptionCode.interrupted) {
      return false;
    }
    return !(e.description?.contains('[16]') ?? false);
  }

  /// Development only: needs DEV_LOGIN on both the app and the server.
  Future<Account> signInDev(String email) =>
      _exchange('/auth/dev', {'email': email});

  Future<Account> _exchange(String path, Map<String, dynamic> body) async {
    try {
      final pair = await _api.postJson(path, body, ApiClient.public);
      return await _tokens.saveTokenPair(pair!);
    } on DioException catch (e) {
      if (isOffline(e)) throw SignInOffline();
      throw SignInFailed(
        e.response?.data is Map
            ? '${(e.response!.data as Map)['detail']}'
            : e.message ?? e.type.name,
      );
    }
  }

  Future<void> updateProfile(Map<String, dynamic> changes) async {
    final user = await _api.dio.patch<Map<String, dynamic>>(
      '/me',
      data: changes,
    );
    await _tokens.saveAccount(Account.fromJson(user.data!));
  }

  /// Revokes the refresh token on the server (best effort) and forgets
  /// everything locally.
  Future<void> signOut() async {
    final refresh = await _tokens.refreshToken();
    if (refresh != null) {
      try {
        await _api.postJson('/auth/logout', {
          'refreshToken': refresh,
        }, ApiClient.public);
      } on DioException {
        // Offline: the token expires on its own.
      }
    }
    await _forget();
  }

  /// Deletes the account and all its data on the server.
  Future<void> deleteAccount() async {
    await _api.dio.delete<void>('/me');
    await _forget();
  }

  Future<void> _forget() async {
    await _tokens.clear();
    if (_googleReady) {
      try {
        await GoogleSignIn.instance.signOut();
      } on Exception {
        // Nothing to undo if Google was never used.
      }
    }
  }
}
