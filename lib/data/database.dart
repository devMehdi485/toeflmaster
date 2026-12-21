import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../domain/models.dart';

part 'database.g.dart';

class SessionEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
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
}

class SkillLevels extends Table {
  TextColumn get skill => text()();
  IntColumn get level => integer()();

  @override
  Set<Column<Object>> get primaryKey => {skill};
}

class PlanDays extends Table {
  IntColumn get day => integer()();
  TextColumn get skill => text()();
  TextColumn get focus => text()();
  TextColumn get blocker => text().nullable()();
  BoolColumn get done => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {day};
}

@DriftDatabase(tables: [SessionEntries, SkillLevels, PlanDays])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'toefl_master'));

  @override
  int get schemaVersion => 1;

  // ---- Sessions -----------------------------------------------------------

  Future<int> addSession(SessionRecord r, {bool isDiagnostic = false}) =>
      into(sessionEntries).insert(
        SessionEntriesCompanion.insert(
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
    type: TaskType.values.byName(e.taskType),
    title: e.title,
    contentIds: e.contentIds.isEmpty ? const [] : e.contentIds.split(','),
    level: e.level,
    band: e.band,
    points: e.points,
    maxPoints: e.maxPoints,
    createdAt: e.createdAt,
    blockers: e.blockers.isEmpty
        ? const []
        : e.blockers
              .split(',')
              .map((n) => Blocker.values.asNameMap()[n])
              .whereType<Blocker>()
              .toList(),
    feedback: e.feedbackJson == null
        ? null
        : CoachFeedback.fromJson(
            jsonDecode(e.feedbackJson!) as Map<String, dynamic>,
          ),
  );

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

  Future<void> setLevel(Skill skill, int level) => into(skillLevels)
      .insertOnConflictUpdate(
        SkillLevelsCompanion.insert(skill: skill.name, level: level),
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
          ),
      ]),
    );
  });

  Future<void> markDayDone(int day) =>
      (update(planDays)..where((t) => t.day.equals(day))).write(
        const PlanDaysCompanion(done: Value(true)),
      );

  /// Deletes every session, level and plan day.
  Future<void> resetAll() => transaction(() async {
    await delete(sessionEntries).go();
    await delete(skillLevels).go();
    await delete(planDays).go();
  });
}
