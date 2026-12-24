import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:uuid/uuid.dart';

import '../domain/models.dart';

part 'database.g.dart';

const _ids = Uuid();

/// Practice history. [uuid] is the id shared with the server; [syncedAt]
/// stays null until the row has been uploaded.
@TableIndex(name: 'session_uuid', columns: {#uuid}, unique: true)
class SessionEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get uuid => text().withDefault(const Constant(''))();
  TextColumn get skill => text()();
  TextColumn get taskType => text()();
  TextColumn get title => text()();

  /// Comma-separated ids of the bank items practised.
  TextColumn get contentIds => text().withDefault(const Constant(''))();
  IntColumn get level => integer()();
  RealColumn get band => real()();
  RealColumn get points => real()();
  RealColumn get maxPoints => real()();

  /// Comma-separated [Blocker] names.
  TextColumn get blockers => text().withDefault(const Constant(''))();
  TextColumn get feedbackJson => text().nullable()();
  BoolColumn get isDiagnostic => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get syncedAt => dateTime().nullable()();
}

/// Levels and plan days sync with last-write-wins: [dirty] marks a local
/// change not yet confirmed by the server, [updatedAt] orders the writes.
class SkillLevels extends Table {
  TextColumn get skill => text()();
  IntColumn get level => integer()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  BoolColumn get dirty => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {skill};
}

class PlanDays extends Table {
  IntColumn get day => integer()();
  TextColumn get skill => text()();
  TextColumn get focus => text()();
  TextColumn get blocker => text().nullable()();
  BoolColumn get done => boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  BoolColumn get dirty => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {day};
}

/// Placement test results, kept as a history.
class DiagnosticEntries extends Table {
  TextColumn get uuid => text()();

  /// {"reading": 4.5, ...}
  TextColumn get bandsJson => text()();
  RealColumn get overallBand => real()();
  IntColumn get score120 => integer()();
  TextColumn get blockers => text().withDefault(const Constant(''))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get syncedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {uuid};
}

/// Bank items downloaded from the server. They override the bundled items
/// with the same id; [retired] hides an item, bundled or not.
class RemoteContentItems extends Table {
  TextColumn get id => text()();
  TextColumn get kind => text()();
  IntColumn get level => integer()();
  BoolColumn get isPremium => boolean().withDefault(const Constant(false))();
  TextColumn get payloadJson => text().withDefault(const Constant('{}'))();
  BoolColumn get retired => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Lessons downloaded from the server, readable offline.
@DataClassName('CourseRow')
class Courses extends Table {
  TextColumn get id => text()();
  TextColumn get skill => text().nullable()();
  IntColumn get level => integer().nullable()();
  TextColumn get locale => text().withDefault(const Constant('en'))();
  TextColumn get title => text()();
  TextColumn get summary => text().withDefault(const Constant(''))();
  TextColumn get body => text()();
  IntColumn get position => integer().withDefault(const Constant(0))();
  BoolColumn get isPremium => boolean().withDefault(const Constant(false))();
  BoolColumn get retired => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// In-app notifications, mirrored from the server.
class AppNotifications extends Table {
  IntColumn get id => integer()();
  TextColumn get kind => text()();
  TextColumn get title => text()();
  TextColumn get body => text()();
  TextColumn get dataJson => text().withDefault(const Constant('{}'))();
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get read => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Writing and Speaking answers on their way to feedback. A row holds
/// everything needed to finish the job after the app restarts: the
/// request for the server, the prompt for the offline pack and the
/// rubric's feedback as the last resort. Rows stay on this phone only.
class AnalysisEntries extends Table {
  /// Also the server's job id.
  TextColumn get id => text()();
  TextColumn get taskType => text()();

  /// AnalysisPurpose name.
  TextColumn get purpose => text()();
  TextColumn get groupId => text().nullable()();

  /// {title, level, contentIds}: the history row to write.
  TextColumn get recordJson => text()();
  TextColumn get requestJson => text()();
  TextColumn get devicePrompt => text()();
  TextColumn get defaultReformulation => text()();
  TextColumn get fallbackJson => text()();

  /// AnalysisStage and AnalysisEngine names.
  TextColumn get stage => text()();
  TextColumn get engine => text()();
  IntColumn get progress => integer().withDefault(const Constant(0))();

  /// The server accepted the answer: follow it there.
  BoolColumn get sent => boolean().withDefault(const Constant(false))();
  BoolColumn get limitReached => boolean().withDefault(const Constant(false))();
  TextColumn get error => text().nullable()();

  /// The feedback, kept until it is in the history.
  TextColumn get resultJson => text().nullable()();
  IntColumn get sessionId => integer().nullable()();
  BoolColumn get opened => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// A diagnostic or a section whose final score waits for analyses: the
/// scores known when it ended, completed as its analyses finish.
class AnalysisGroups extends Table {
  TextColumn get id => text()();

  /// diagnostic or section.
  TextColumn get kind => text()();
  TextColumn get payloadJson => text()();
  BoolColumn get finalized => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Small key/value store for sync state (cursors, content version).
class SyncMeta extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

abstract final class MetaKeys {
  static const contentVersion = 'contentVersion';
  static const syncCursor = 'syncCursor';
  static const lastSyncAt = 'lastSyncAt';
  static const lastBannerNotification = 'lastBannerNotification';

  /// Id of the account the progress on this phone belongs to. Another
  /// account signing in gets a clean slate.
  static const accountOwner = 'accountOwner';
}

/// A course as the app shows it.
class Course {
  const Course({
    required this.id,
    required this.title,
    required this.summary,
    required this.body,
    this.skill,
    this.level,
    this.isPremium = false,
  });
  final String id;
  final Skill? skill;
  final int? level;
  final String title;
  final String summary;
  final String body;
  final bool isPremium;
}

class InboxNotification {
  const InboxNotification({
    required this.id,
    required this.kind,
    required this.title,
    required this.body,
    required this.data,
    required this.createdAt,
    required this.read,
  });
  final int id;
  final String kind;
  final String title;
  final String body;
  final Map<String, dynamic> data;
  final DateTime createdAt;
  final bool read;
}

@DriftDatabase(
  tables: [
    SessionEntries,
    SkillLevels,
    PlanDays,
    DiagnosticEntries,
    RemoteContentItems,
    Courses,
    AppNotifications,
    SyncMeta,
    AnalysisEntries,
    AnalysisGroups,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'toefl_master'));

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        // V1 -> V2: sync columns, then the new tables. Existing work gets a
        // stable id and is uploaded at the first sync.
        await m.addColumn(sessionEntries, sessionEntries.uuid);
        await m.addColumn(sessionEntries, sessionEntries.syncedAt);
        await m.addColumn(skillLevels, skillLevels.updatedAt);
        await m.addColumn(skillLevels, skillLevels.dirty);
        await m.addColumn(planDays, planDays.updatedAt);
        await m.addColumn(planDays, planDays.dirty);
        final ids =
            await (selectOnly(sessionEntries)..addColumns([sessionEntries.id]))
                .map((r) => r.read(sessionEntries.id)!)
                .get();
        for (final id in ids) {
          await (update(sessionEntries)..where((t) => t.id.equals(id))).write(
            SessionEntriesCompanion(uuid: Value(_ids.v4())),
          );
        }
        await m.createIndex(sessionUuid);
        final now = DateTime.now();
        await update(skillLevels).write(
          SkillLevelsCompanion(updatedAt: Value(now), dirty: const Value(true)),
        );
        await update(planDays).write(
          PlanDaysCompanion(updatedAt: Value(now), dirty: const Value(true)),
        );
        await m.createTable(diagnosticEntries);
        await m.createTable(remoteContentItems);
        await m.createTable(courses);
        await m.createTable(appNotifications);
        await m.createTable(syncMeta);
      }
      if (from < 3) {
        // Phase 3: analyses run in the background.
        await m.createTable(analysisEntries);
        await m.createTable(analysisGroups);
      }
    },
  );

  // ---- Sessions -----------------------------------------------------------

  Future<int> addSession(SessionRecord r, {bool isDiagnostic = false}) =>
      into(sessionEntries).insert(
        SessionEntriesCompanion.insert(
          uuid: Value(r.uuid ?? _ids.v4()),
          skill: r.skill.name,
          taskType: r.type.name,
          title: r.title,
          contentIds: Value(r.contentIds.join(',')),
          level: r.level,
          band: r.band,
          points: r.points,
          maxPoints: r.maxPoints,
          blockers: Value(r.blockers.map((b) => b.name).join(',')),
          feedbackJson: Value(
            r.feedback == null ? null : jsonEncode(r.feedback!.toJson()),
          ),
          isDiagnostic: Value(isDiagnostic),
          createdAt: r.createdAt,
        ),
      );

  Stream<List<SessionRecord>> watchSessions({int? limit}) {
    final q = select(sessionEntries)
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    if (limit != null) q.limit(limit);
    return q.watch().map((rows) => rows.map(_toRecord).toList());
  }

  Future<List<SessionRecord>> sessionsSince(DateTime since) async {
    final rows =
        await (select(sessionEntries)
              ..where((t) => t.createdAt.isBiggerOrEqualValue(since))
              ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
            .get();
    return rows.map(_toRecord).toList();
  }

  Future<SessionRecord?> sessionById(int id) async {
    final row = await (select(
      sessionEntries,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : _toRecord(row);
  }

  Future<bool> hasDiagnostic() async {
    final row =
        await (select(sessionEntries)
              ..where((t) => t.isDiagnostic.equals(true))
              ..limit(1))
            .getSingleOrNull();
    return row != null;
  }

  static SessionRecord _toRecord(SessionEntry e) => SessionRecord(
    id: e.id,
    uuid: e.uuid,
    type: TaskType.values.byName(e.taskType),
    title: e.title,
    contentIds: e.contentIds.isEmpty ? const [] : e.contentIds.split(','),
    level: e.level,
    band: e.band,
    points: e.points,
    maxPoints: e.maxPoints,
    createdAt: e.createdAt,
    blockers: _blockers(e.blockers),
    feedback: e.feedbackJson == null
        ? null
        : CoachFeedback.fromJson(
            jsonDecode(e.feedbackJson!) as Map<String, dynamic>,
          ),
  );

  static List<Blocker> _blockers(String csv) => csv.isEmpty
      ? const []
      : csv
            .split(',')
            .map((n) => Blocker.values.asNameMap()[n])
            .whereType<Blocker>()
            .toList();

  // ---- Adaptive levels ----------------------------------------------------

  Stream<Map<Skill, int>> watchLevels() => select(skillLevels).watch().map(
    (rows) => {
      for (final s in Skill.values) s: 1,
      for (final r in rows) ?Skill.values.asNameMap()[r.skill]: r.level,
    },
  );

  Future<int> levelOf(Skill skill) async {
    final row = await (select(
      skillLevels,
    )..where((t) => t.skill.equals(skill.name))).getSingleOrNull();
    return row?.level ?? 1;
  }

  Future<void> setLevel(Skill skill, int level) =>
      into(skillLevels).insertOnConflictUpdate(
        SkillLevelsCompanion.insert(
          skill: skill.name,
          level: level,
          updatedAt: Value(DateTime.now()),
          dirty: const Value(true),
        ),
      );

  // ---- 7-day plan ---------------------------------------------------------

  Stream<List<RevisionDay>> watchPlan() =>
      (select(planDays)..orderBy([(t) => OrderingTerm.asc(t.day)])).watch().map(
        (rows) => rows
            .map(
              (r) => RevisionDay(
                day: r.day,
                skill: Skill.values.byName(r.skill),
                focus: r.focus,
                blocker: r.blocker == null
                    ? null
                    : Blocker.values.asNameMap()[r.blocker!],
                done: r.done,
              ),
            )
            .toList(),
      );

  Future<void> replacePlan(List<RevisionDay> days) => transaction(() async {
    final now = DateTime.now();
    await delete(planDays).go();
    await batch(
      (b) => b.insertAll(planDays, [
        for (final d in days)
          PlanDaysCompanion.insert(
            day: Value(d.day),
            skill: d.skill.name,
            focus: d.focus,
            blocker: Value(d.blocker?.name),
            done: Value(d.done),
            updatedAt: Value(now),
            dirty: const Value(true),
          ),
      ]),
    );
  });

  Future<void> markDayDone(int day) =>
      (update(planDays)..where((t) => t.day.equals(day))).write(
        PlanDaysCompanion(
          done: const Value(true),
          updatedAt: Value(DateTime.now()),
          dirty: const Value(true),
        ),
      );

  // ---- Diagnostics --------------------------------------------------------

  Future<void> addDiagnostic({
    required Map<Skill, double> bands,
    required double overallBand,
    required int score120,
    required List<Blocker> blockers,
    DateTime? at,
  }) => into(diagnosticEntries).insert(
    DiagnosticEntriesCompanion.insert(
      uuid: _ids.v4(),
      bandsJson: jsonEncode({
        for (final e in bands.entries) e.key.name: e.value,
      }),
      overallBand: overallBand,
      score120: score120,
      blockers: Value(blockers.map((b) => b.name).join(',')),
      createdAt: at ?? DateTime.now(),
    ),
  );

  Stream<List<DiagnosticEntry>> watchDiagnostics() => (select(
    diagnosticEntries,
  )..orderBy([(t) => OrderingTerm.desc(t.createdAt)])).watch();

  // ---- Sync: what to upload ------------------------------------------------

  Future<Map<String, dynamic>> pendingChanges() async {
    final sessions =
        await (select(sessionEntries)
              ..where((t) => t.syncedAt.isNull())
              ..limit(500))
            .get();
    final diagnostics = await (select(
      diagnosticEntries,
    )..where((t) => t.syncedAt.isNull())).get();
    final levels = await (select(
      skillLevels,
    )..where((t) => t.dirty.equals(true))).get();
    final plan = await (select(
      planDays,
    )..where((t) => t.dirty.equals(true))).get();
    String iso(DateTime d) => d.toUtc().toIso8601String();
    return {
      'sessions': [
        for (final s in sessions)
          {
            'id': s.uuid,
            'taskType': s.taskType,
            'title': s.title,
            'contentIds': s.contentIds.isEmpty ? [] : s.contentIds.split(','),
            'level': s.level,
            'band': s.band,
            'points': s.points,
            'maxPoints': s.maxPoints,
            'blockers': s.blockers.isEmpty ? [] : s.blockers.split(','),
            'feedback': s.feedbackJson == null
                ? null
                : jsonDecode(s.feedbackJson!),
            'isDiagnostic': s.isDiagnostic,
            'createdAt': iso(s.createdAt),
          },
      ],
      'diagnostics': [
        for (final d in diagnostics)
          {
            'id': d.uuid,
            'bands': jsonDecode(d.bandsJson),
            'overallBand': d.overallBand,
            'score120': d.score120,
            'blockers': d.blockers.isEmpty ? [] : d.blockers.split(','),
            'createdAt': iso(d.createdAt),
          },
      ],
      'levels': [
        for (final l in levels)
          {
            'skill': l.skill,
            'level': l.level,
            'updatedAt': iso(l.updatedAt ?? DateTime.now()),
          },
      ],
      'plan': [
        for (final p in plan)
          {
            'day': p.day,
            'skill': p.skill,
            'focus': p.focus,
            'blocker': p.blocker,
            'done': p.done,
            'updatedAt': iso(p.updatedAt ?? DateTime.now()),
          },
      ],
    };
  }

  /// True once the learner has any progress (a session, a diagnostic or a
  /// level), on this phone or restored from the server.
  Future<bool> hasProgress() async {
    final session = await (select(sessionEntries)..limit(1)).getSingleOrNull();
    if (session != null) return true;
    final diagnostic = await (select(
      diagnosticEntries,
    )..limit(1)).getSingleOrNull();
    if (diagnostic != null) return true;
    final level = await (select(skillLevels)..limit(1)).getSingleOrNull();
    return level != null;
  }

  Future<int> pendingCount() async {
    final c = sessionEntries.id.count();
    final s =
        await (selectOnly(sessionEntries)
              ..addColumns([c])
              ..where(sessionEntries.syncedAt.isNull()))
            .map((r) => r.read(c)!)
            .getSingle();
    final d = diagnosticEntries.uuid.count();
    final n =
        await (selectOnly(diagnosticEntries)
              ..addColumns([d])
              ..where(diagnosticEntries.syncedAt.isNull()))
            .map((r) => r.read(d)!)
            .getSingle();
    return s + n;
  }

  // ---- Sync: applying the server's answer ---------------------------------

  /// Marks what was sent as uploaded, then merges the server's data:
  /// new sessions and diagnostics are added, levels and plan days take the
  /// server value unless the phone changed them after the upload.
  Future<void> applySyncResponse({
    required Map<String, dynamic> sent,
    required Map<String, dynamic> response,
  }) => transaction(() async {
    final now = DateTime.now();
    final sentSessions = [
      for (final s in sent['sessions'] as List) s['id'] as String,
    ];
    final sentDiagnostics = [
      for (final d in sent['diagnostics'] as List) d['id'] as String,
    ];
    if (sentSessions.isNotEmpty) {
      await (update(sessionEntries)..where((t) => t.uuid.isIn(sentSessions)))
          .write(SessionEntriesCompanion(syncedAt: Value(now)));
    }
    if (sentDiagnostics.isNotEmpty) {
      await (update(diagnosticEntries)
            ..where((t) => t.uuid.isIn(sentDiagnostics)))
          .write(DiagnosticEntriesCompanion(syncedAt: Value(now)));
    }

    for (final s
        in (response['sessions'] as List).cast<Map<String, dynamic>>()) {
      final type = TaskType.values.asNameMap()[s['taskType']];
      if (type == null) continue;
      await into(sessionEntries).insert(
        SessionEntriesCompanion.insert(
          uuid: Value(s['id'] as String),
          skill: type.skill.name,
          taskType: type.name,
          title: s['title'] as String,
          contentIds: Value((s['contentIds'] as List).join(',')),
          level: s['level'] as int,
          band: (s['band'] as num).toDouble(),
          points: (s['points'] as num).toDouble(),
          maxPoints: (s['maxPoints'] as num).toDouble(),
          blockers: Value((s['blockers'] as List).join(',')),
          feedbackJson: Value(
            s['feedback'] == null ? null : jsonEncode(s['feedback']),
          ),
          isDiagnostic: Value(s['isDiagnostic'] as bool? ?? false),
          createdAt: DateTime.parse(s['createdAt'] as String).toLocal(),
          syncedAt: Value(now),
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }
    for (final d
        in (response['diagnostics'] as List).cast<Map<String, dynamic>>()) {
      await into(diagnosticEntries).insert(
        DiagnosticEntriesCompanion.insert(
          uuid: d['id'] as String,
          bandsJson: jsonEncode(d['bands']),
          overallBand: (d['overallBand'] as num).toDouble(),
          score120: d['score120'] as int,
          blockers: Value((d['blockers'] as List).join(',')),
          createdAt: DateTime.parse(d['createdAt'] as String).toLocal(),
          syncedAt: Value(now),
        ),
        mode: InsertMode.insertOrIgnore,
      );
    }

    for (final l in (response['levels'] as List).cast<Map<String, dynamic>>()) {
      final serverAt = DateTime.parse(l['updatedAt'] as String);
      final local = await (select(
        skillLevels,
      )..where((t) => t.skill.equals(l['skill'] as String))).getSingleOrNull();
      if (local != null &&
          local.dirty &&
          (local.updatedAt?.isAfter(serverAt) ?? false)) {
        continue;
      }
      await into(skillLevels).insertOnConflictUpdate(
        SkillLevelsCompanion.insert(
          skill: l['skill'] as String,
          level: l['level'] as int,
          updatedAt: Value(serverAt.toLocal()),
          dirty: const Value(false),
        ),
      );
    }
    for (final p in (response['plan'] as List).cast<Map<String, dynamic>>()) {
      final serverAt = DateTime.parse(p['updatedAt'] as String);
      final local = await (select(
        planDays,
      )..where((t) => t.day.equals(p['day'] as int))).getSingleOrNull();
      if (local != null &&
          local.dirty &&
          (local.updatedAt?.isAfter(serverAt) ?? false)) {
        continue;
      }
      await into(planDays).insertOnConflictUpdate(
        PlanDaysCompanion.insert(
          day: Value(p['day'] as int),
          skill: p['skill'] as String,
          focus: p['focus'] as String,
          blocker: Value(p['blocker'] as String?),
          done: Value(p['done'] as bool? ?? false),
          updatedAt: Value(serverAt.toLocal()),
          dirty: const Value(false),
        ),
      );
    }
    await setMeta(MetaKeys.syncCursor, response['cursor'] as String);
    await setMeta(MetaKeys.lastSyncAt, now.toUtc().toIso8601String());
  });

  // ---- Remote content -----------------------------------------------------

  Future<void> applyContentChanges(
    Map<String, dynamic> changes,
  ) => transaction(() async {
    for (final i in (changes['items'] as List).cast<Map<String, dynamic>>()) {
      await into(remoteContentItems).insertOnConflictUpdate(
        RemoteContentItemsCompanion.insert(
          id: i['id'] as String,
          kind: i['kind'] as String,
          level: i['level'] as int,
          isPremium: Value(i['isPremium'] as bool? ?? false),
          payloadJson: Value(jsonEncode(i['payload'])),
          retired: const Value(false),
        ),
      );
    }
    for (final id in (changes['retiredItems'] as List).cast<String>()) {
      await into(remoteContentItems).insertOnConflictUpdate(
        RemoteContentItemsCompanion.insert(
          id: id,
          kind: '',
          level: 0,
          retired: const Value(true),
        ),
      );
    }
    for (final c in (changes['courses'] as List).cast<Map<String, dynamic>>()) {
      await into(courses).insertOnConflictUpdate(
        CoursesCompanion.insert(
          id: c['id'] as String,
          skill: Value(c['skill'] as String?),
          level: Value(c['level'] as int?),
          locale: Value(c['locale'] as String? ?? 'en'),
          title: c['title'] as String,
          summary: Value(c['summary'] as String? ?? ''),
          body: c['body'] as String,
          position: Value(c['position'] as int? ?? 0),
          isPremium: Value(c['isPremium'] as bool? ?? false),
          retired: const Value(false),
        ),
      );
    }
    final retiredCourses = (changes['retiredCourses'] as List).cast<String>();
    if (retiredCourses.isNotEmpty) {
      await (update(courses)..where((t) => t.id.isIn(retiredCourses))).write(
        const CoursesCompanion(retired: Value(true)),
      );
    }
    await setMeta(MetaKeys.contentVersion, '${changes['version']}');
  });

  Future<List<RemoteContentItem>> remoteItems() =>
      select(remoteContentItems).get();

  Stream<List<Course>> watchCourses() =>
      (select(courses)
            ..where((t) => t.retired.equals(false))
            ..orderBy([
              (t) => OrderingTerm.asc(t.position),
              (t) => OrderingTerm.asc(t.title),
            ]))
          .watch()
          .map((rows) => rows.map(_toCourse).toList());

  Future<Course?> courseById(String id) async {
    final row = await (select(
      courses,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null || row.retired ? null : _toCourse(row);
  }

  static Course _toCourse(CourseRow r) => Course(
    id: r.id,
    skill: r.skill == null ? null : Skill.values.asNameMap()[r.skill!],
    level: r.level,
    title: r.title,
    summary: r.summary,
    body: r.body,
    isPremium: r.isPremium,
  );

  // ---- Notifications ------------------------------------------------------

  Future<void> replaceNotifications(List<Map<String, dynamic>> items) =>
      transaction(() async {
        for (final n in items) {
          await into(appNotifications).insertOnConflictUpdate(
            AppNotificationsCompanion.insert(
              id: Value(n['id'] as int),
              kind: n['kind'] as String,
              title: n['title'] as String,
              body: n['body'] as String,
              dataJson: Value(jsonEncode(n['data'] ?? const {})),
              createdAt: DateTime.parse(n['createdAt'] as String).toLocal(),
              read: Value(n['read'] as bool? ?? false),
            ),
          );
        }
      });

  Stream<List<InboxNotification>> watchNotifications() =>
      (select(appNotifications)..orderBy([
            (t) => OrderingTerm.desc(t.createdAt),
            (t) => OrderingTerm.desc(t.id),
          ]))
          .watch()
          .map(
            (rows) => [
              for (final r in rows)
                InboxNotification(
                  id: r.id,
                  kind: r.kind,
                  title: r.title,
                  body: r.body,
                  data: jsonDecode(r.dataJson) as Map<String, dynamic>,
                  createdAt: r.createdAt,
                  read: r.read,
                ),
            ],
          );

  Stream<int> watchUnreadCount() {
    final c = appNotifications.id.count();
    return (selectOnly(appNotifications)
          ..addColumns([c])
          ..where(appNotifications.read.equals(false)))
        .map((r) => r.read(c)!)
        .watchSingle();
  }

  Future<List<int>> markAllNotificationsRead() async {
    final unread = await (select(
      appNotifications,
    )..where((t) => t.read.equals(false))).map((r) => r.id).get();
    if (unread.isNotEmpty) {
      await (update(appNotifications)..where((t) => t.id.isIn(unread))).write(
        const AppNotificationsCompanion(read: Value(true)),
      );
    }
    return unread;
  }

  // ---- Meta ---------------------------------------------------------------

  Future<String?> getMeta(String key) async => (await (select(
    syncMeta,
  )..where((t) => t.key.equals(key))).getSingleOrNull())?.value;

  Stream<String?> watchMeta(String key) => (select(
    syncMeta,
  )..where((t) => t.key.equals(key))).watchSingleOrNull().map((r) => r?.value);

  Future<void> deleteMeta(String key) =>
      (delete(syncMeta)..where((t) => t.key.equals(key))).go();

  Future<void> setMeta(String key, String value) => into(syncMeta)
      .insertOnConflictUpdate(SyncMetaCompanion.insert(key: key, value: value));

  // ---- Reset --------------------------------------------------------------

  /// Deletes every session, level, plan day and diagnostic on this phone.
  Future<void> resetAll() => transaction(() async {
    await delete(sessionEntries).go();
    await delete(skillLevels).go();
    await delete(planDays).go();
    await delete(diagnosticEntries).go();
    await delete(analysisEntries).go();
    await delete(analysisGroups).go();
  });

  // ---- Analyses -----------------------------------------------------------

  Future<void> saveAnalysis(AnalysisEntriesCompanion row) =>
      into(analysisEntries).insertOnConflictUpdate(row);

  Future<void> updateAnalysis(String id, AnalysisEntriesCompanion changes) =>
      (update(analysisEntries)..where((t) => t.id.equals(id))).write(
        changes.copyWith(updatedAt: Value(DateTime.now())),
      );

  Future<AnalysisEntry?> analysisById(String id) => (select(
    analysisEntries,
  )..where((t) => t.id.equals(id))).getSingleOrNull();

  /// Unfinished analyses, and finished ones from the last [keep], oldest
  /// first.
  Future<List<AnalysisEntry>> recentAnalyses({
    Duration keep = const Duration(days: 2),
  }) {
    final since = DateTime.now().subtract(keep);
    return (select(analysisEntries)
          ..where(
            (t) =>
                t.stage.isNotIn(const ['done', 'failed', 'cancelled']) |
                t.createdAt.isBiggerOrEqualValue(since),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .get();
  }

  Future<void> saveAnalysisGroup(AnalysisGroupsCompanion row) =>
      into(analysisGroups).insertOnConflictUpdate(row);

  Future<AnalysisGroup?> analysisGroupById(String id) =>
      (select(analysisGroups)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<AnalysisGroup>> openAnalysisGroups() =>
      (select(analysisGroups)..where((t) => t.finalized.equals(false))).get();

  /// Updates the 7-day plan from a new analysis without undoing the days
  /// already done: those keep their activity, the others take the new one.
  Future<void> refreshPlan(List<RevisionDay> days) => transaction(() async {
    final done = {
      for (final r in await (select(
        planDays,
      )..where((t) => t.done.equals(true))).get())
        r.day,
    };
    final now = DateTime.now();
    for (final d in days) {
      if (done.contains(d.day)) continue;
      await into(planDays).insertOnConflictUpdate(
        PlanDaysCompanion.insert(
          day: Value(d.day),
          skill: d.skill.name,
          focus: d.focus,
          blocker: Value(d.blocker?.name),
          done: const Value(false),
          updatedAt: Value(now),
          dirty: const Value(true),
        ),
      );
    }
  });

  /// [resetAll], plus the account's notifications and sync cursor: used at
  /// sign-out, so the next account on this phone starts clean. Downloaded
  /// content stays.
  Future<void> clearAccountData() => transaction(() async {
    await resetAll();
    await delete(appNotifications).go();
    await (delete(syncMeta)..where(
          (t) => t.key.isIn([
            MetaKeys.syncCursor,
            MetaKeys.lastSyncAt,
            MetaKeys.lastBannerNotification,
            MetaKeys.accountOwner,
          ]),
        ))
        .go();
  });
}
