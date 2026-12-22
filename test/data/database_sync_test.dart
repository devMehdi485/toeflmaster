import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/data/database.dart';
import 'package:toefl_master/domain/models.dart';

SessionRecord record({String title = 'Bees', DateTime? at}) => SessionRecord(
  type: TaskType.readAcademicPassage,
  title: title,
  level: 2,
  band: 4.0,
  createdAt: at ?? DateTime.utc(2026, 12, 20, 10),
  points: 4,
  maxPoints: 5,
  blockers: const [Blocker.inference],
  contentIds: const ['ra-l2-bees'],
);

Map<String, dynamic> serverAnswer({
  List<Map<String, dynamic>> sessions = const [],
  List<Map<String, dynamic>> levels = const [],
  List<Map<String, dynamic>> plan = const [],
}) => {
  'cursor': '2026-12-22T10:00:00Z',
  'sessions': sessions,
  'diagnostics': <Map<String, dynamic>>[],
  'levels': levels,
  'plan': plan,
};

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('a V1 database is upgraded and its history queued for upload', () async {
    final v1 = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          raw.execute(
            '''
            CREATE TABLE session_entries (
              id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
              skill TEXT NOT NULL, task_type TEXT NOT NULL, title TEXT NOT NULL,
              content_ids TEXT NOT NULL DEFAULT '', level INTEGER NOT NULL,
              band REAL NOT NULL, points REAL NOT NULL, max_points REAL NOT NULL,
              blockers TEXT NOT NULL DEFAULT '', feedback_json TEXT NULL,
              is_diagnostic INTEGER NOT NULL DEFAULT 0, created_at INTEGER NOT NULL)''',
          );
          raw.execute(
            'CREATE TABLE skill_levels (skill TEXT NOT NULL PRIMARY KEY, level INTEGER NOT NULL)',
          );
          raw.execute('''
            CREATE TABLE plan_days (day INTEGER NOT NULL PRIMARY KEY,
              skill TEXT NOT NULL, focus TEXT NOT NULL, blocker TEXT NULL,
              done INTEGER NOT NULL DEFAULT 0)''');
          raw.execute(
            '''
            INSERT INTO session_entries (skill, task_type, title, level, band,
              points, max_points, created_at)
            VALUES ('reading', 'readAcademicPassage', 'Bees', 2, 4.0, 4, 5, 1766224800),
                   ('writing', 'writeEmail', 'Email', 3, 3.5, 3, 5, 1766311200)''',
          );
          raw.execute("INSERT INTO skill_levels VALUES ('reading', 3)");
          raw.execute('PRAGMA user_version = 1');
        },
      ),
    );
    addTearDown(v1.close);

    final pending = await v1.pendingChanges();
    final sessions = pending['sessions'] as List;
    expect(sessions, hasLength(2));
    final ids = sessions.map((s) => s['id'] as String).toSet();
    expect(ids, hasLength(2), reason: 'each old session gets its own id');
    expect(ids.every((id) => id.length == 36), isTrue);
    expect(pending['levels'], [
      containsPair('skill', 'reading'),
    ], reason: 'old levels are marked for upload');
    // The new tables exist.
    expect(await v1.remoteItems(), isEmpty);
    expect(await v1.getMeta(MetaKeys.contentVersion), isNull);
  });

  test('uploaded work is marked synced and server work is merged in', () async {
    await db.addSession(record());
    final sent = await db.pendingChanges();
    expect(sent['sessions'], hasLength(1));

    await db.applySyncResponse(
      sent: sent,
      response: serverAnswer(
        sessions: [
          ...sent['sessions'] as List<Map<String, dynamic>>,
          {
            'id': '5d1c7c43-1111-4bf0-9a3e-0d2f5d1e1a01',
            'taskType': 'writeEmail',
            'title': 'From the tablet',
            'contentIds': <String>[],
            'level': 3,
            'band': 3.5,
            'points': 3,
            'maxPoints': 5,
            'blockers': ['grammar'],
            'feedback': null,
            'isDiagnostic': false,
            'createdAt': '2026-12-21T08:00:00Z',
          },
        ],
      ),
    );

    expect((await db.pendingChanges())['sessions'], isEmpty);
    final all = await db.watchSessions().first;
    expect(all.map((s) => s.title), containsAll(['Bees', 'From the tablet']));
    expect(all, hasLength(2), reason: 'the echo of our own session is ignored');
    expect(await db.getMeta(MetaKeys.syncCursor), '2026-12-22T10:00:00Z');
  });

  test('levels keep the newest value, local or remote', () async {
    await db.setLevel(Skill.speaking, 4);
    final sent = await db.pendingChanges();

    // The server answers with an older value: the local change stays dirty.
    await db.applySyncResponse(
      sent: sent,
      response: serverAnswer(
        levels: [
          {
            'skill': 'speaking',
            'level': 2,
            'updatedAt': '2020-01-01T00:00:00Z',
          },
        ],
      ),
    );
    expect(await db.levelOf(Skill.speaking), 4);
    expect((await db.pendingChanges())['levels'], hasLength(1));

    // A newer remote value wins and clears the flag.
    await db.applySyncResponse(
      sent: await db.pendingChanges(),
      response: serverAnswer(
        levels: [
          {
            'skill': 'speaking',
            'level': 5,
            'updatedAt': '2999-01-01T00:00:00Z',
          },
        ],
      ),
    );
    expect(await db.levelOf(Skill.speaking), 5);
    expect((await db.pendingChanges())['levels'], isEmpty);
  });

  test('content changes are stored, retired and versioned', () async {
    await db.applyContentChanges({
      'version': 3,
      'items': [
        {
          'id': 'rd-l2-cafeteria-survey',
          'kind': 'set',
          'level': 2,
          'isPremium': false,
          'payload': {'id': 'rd-l2-cafeteria-survey'},
        },
      ],
      'retiredItems': ['rd-l1-library-notice'],
      'courses': [
        {
          'id': 'reading-skim-then-scan',
          'skill': 'reading',
          'level': 2,
          'locale': 'fr',
          'title': 'Lire vite',
          'summary': '',
          'body': 'Survolez.\n\nPuis cherchez.',
          'position': 1,
          'isPremium': false,
        },
      ],
      'retiredCourses': <String>[],
    });
    final items = await db.remoteItems();
    expect(
      {for (final i in items) i.id: i.retired},
      {'rd-l2-cafeteria-survey': false, 'rd-l1-library-notice': true},
    );
    expect(await db.getMeta(MetaKeys.contentVersion), '3');
    final courses = await db.watchCourses().first;
    expect(courses.single.skill, Skill.reading);
  });

  test(
    'sign-out clears the account data but keeps downloaded content',
    () async {
      await db.addSession(record());
      await db.setMeta(MetaKeys.syncCursor, 'x');
      await db.setMeta(MetaKeys.contentVersion, '2');
      await db.clearAccountData();
      expect(await db.watchSessions().first, isEmpty);
      expect(await db.getMeta(MetaKeys.syncCursor), isNull);
      expect(await db.getMeta(MetaKeys.contentVersion), '2');
    },
  );
}
