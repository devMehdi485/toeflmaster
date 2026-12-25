import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// The signed-in account, as the server describes it.
class Account {
  const Account({
    required this.id,
    required this.email,
    required this.displayName,
    this.avatarUrl,
    this.targetBand,
  });

  final String id;
  final String email;
  final String displayName;
  final String? avatarUrl;
  final double? targetBand;

  factory Account.fromJson(Map<String, dynamic> j) => Account(
    id: j['id'] as String,
    email: j['email'] as String,
    displayName: j['displayName'] as String? ?? '',
    avatarUrl: j['avatarUrl'] as String?,
    targetBand: (j['targetBand'] as num?)?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'email': email,
    'displayName': displayName,
    'avatarUrl': avatarUrl,
    'targetBand': targetBand,
  };
}

/// Keeps the tokens in the Android Keystore-backed secure storage.
class TokenStore {
  TokenStore([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;
  static const _access = 'accessToken';
  static const _refresh = 'refreshToken';
  static const _account = 'account';

  String? _accessCache;

  Future<String?> accessToken() async =>
      _accessCache ??= await _storage.read(key: _access);

  Future<String?> refreshToken() => _storage.read(key: _refresh);

  Future<Account?> account() async {
    final raw = await _storage.read(key: _account);
    if (raw == null) return null;
    try {
      return Account.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on FormatException {
      return null;
    }
  }

  /// Saves a pair returned by /auth/google, /auth/dev or /auth/refresh.
  Future<Account> saveTokenPair(Map<String, dynamic> pair) async {
    final account = Account.fromJson(pair['user'] as Map<String, dynamic>);
    _accessCache = pair['accessToken'] as String;
    await _storage.write(key: _access, value: _accessCache);
    await _storage.write(key: _refresh, value: pair['refreshToken'] as String);
    await _storage.write(key: _account, value: jsonEncode(account.toJson()));
    return account;
  }

  Future<void> saveAccount(Account account) =>
      _storage.write(key: _account, value: jsonEncode(account.toJson()));

  Future<void> clear() async {
    _accessCache = null;
    await _storage.delete(key: _access);
    await _storage.delete(key: _refresh);
    await _storage.delete(key: _account);
  }
}
