/// End-to-end check of the sync against a running API. Skipped unless
/// API_TEST_URL is set; the server needs DEV_LOGIN=true and ADMIN_API_KEY:
///
///     API_TEST_URL=http://127.0.0.1:8000 API_ADMIN_KEY=... \
///       flutter test test/integration/api_sync_test.dart
library;

import 'dart:io';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/data/database.dart';
import 'package:toefl_master/data/remote/api_client.dart';
import 'package:toefl_master/data/remote/auth_repository.dart';
import 'package:toefl_master/data/remote/token_store.dart';
import 'package:toefl_master/data/sync/sync_service.dart';
import 'package:toefl_master/domain/models.dart';

final url = Platform.environment['API_TEST_URL'];
final adminKey = Platform.environment['API_ADMIN_KEY'] ?? '';

/// Tokens in memory instead of the Keystore.
class MemoryTokens extends TokenStore {
  final _values = <String, Object>{};
  @override
  Future<String?> accessToken() async => _values['access'] as String?;
  @override
  Future<String?> refreshToken() async => _values['refresh'] as String?;
  @override
  Future<Account?> account() async => _values['account'] as Account?;
  @override
  Future<Account> saveTokenPair(Map<String, dynamic> pair) async {
    final account = Account.fromJson(pair['user'] as Map<String, dynamic>);
    _values
      ..['access'] = pair['accessToken'] as String
      ..['refresh'] = pair['refreshToken'] as String
      ..['account'] = account;
    return account;
  }

  @override
  Future<void> saveAccount(Account account) async =>
      _values['account'] = account;
  @override
  Future<void> clear() async => _values.clear();
}

class Phone {
  Phone(this.email) : db = AppDatabase(NativeDatabase.memory()) {
    api = ApiClient(tokens: tokens, baseUrl: url);
    auth = AuthRepository(api, tokens);
    sync = SyncService(
      db: db,
      api: api,
      isSignedIn: () => true,
      onStatus: statuses.add,
      onMessage: messages.add,
    );
  }

  final AppDatabase db;
  final tokens = MemoryTokens();
  late final ApiClient api;
  late final AuthRepository auth;
  late final SyncService sync;
  final String email;
  final statuses = <SyncStatus>[];
  final messages = <InAppMessage>[];

  Future<void> signIn() => auth.signInDev(email);
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final email = 'it-${DateTime.now().microsecondsSinceEpoch}@example.com';

  test(
    'two phones on one account share progress, content and notifications',
    () async {
      final a = Phone(email);
      await a.signIn();
      await a.db.addSession(
        SessionRecord(
          type: TaskType.readDailyLife,
          title: 'Library Notice',
          level: 1,
          band: 4.5,
          createdAt: DateTime.now(),
          points: 2,
          maxPoints: 2,
        ),
      );
      await a.db.setLevel(Skill.reading, 2);
      await a.sync.syncNow();
      expect(a.statuses.last.phase, SyncPhase.idle);
      expect(await a.db.pendingCount(), 0);
      expect(await a.db.remoteItems(), isNotEmpty, reason: 'seeded bank');

      final b = Phone(email);
      await b.signIn();
      await b.sync.syncNow();
      final restored = await b.db.watchSessions().first;
      expect(restored.map((s) => s.title), contains('Library Notice'));
      expect(await b.db.levelOf(Skill.reading), 2);

      // Publish a release: the next sync brings it, with a banner.
      final admin = Dio(
        BaseOptions(baseUrl: url!, headers: {'X-Admin-Key': adminKey}),
      );
      final id = 'it-item-${DateTime.now().microsecondsSinceEpoch}';
      await admin.post<void>(
        '/admin/releases',
        data: {
          'title': 'Integration test',
          'publish': true,
          'items': [
            {
              'kind': 'buildSentence',
              'payload': {
                'id': id,
                'level': 2,
                'prompt': 'Where is the library?',
                'prefix': '',
                'suffix': '?',
                'answer': ['Could', 'you', 'tell', 'me'],
                'distractors': ['does'],
                'explanation': 'Indirect question.',
              },
            },
          ],
        },
      );
      await b.sync.syncNow();
      expect((await b.db.remoteItems()).map((i) => i.id), contains(id));
      final inbox = await b.db.watchNotifications().first;
      expect(inbox.first.kind, 'content_release');
      expect(b.messages, isNotEmpty);

      await a.db.close();
      await b.db.close();
    },
    skip: url == null ? 'set API_TEST_URL to run' : false,
  );
}
