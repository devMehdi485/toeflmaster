// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $SessionEntriesTable extends SessionEntries
    with TableInfo<$SessionEntriesTable, SessionEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _skillMeta = const VerificationMeta('skill');
  @override
  late final GeneratedColumn<String> skill = GeneratedColumn<String>(
    'skill',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _taskTypeMeta = const VerificationMeta(
    'taskType',
  );
  @override
  late final GeneratedColumn<String> taskType = GeneratedColumn<String>(
    'task_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentIdsMeta = const VerificationMeta(
    'contentIds',
  );
  @override
  late final GeneratedColumn<String> contentIds = GeneratedColumn<String>(
    'content_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bandMeta = const VerificationMeta('band');
  @override
  late final GeneratedColumn<double> band = GeneratedColumn<double>(
    'band',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pointsMeta = const VerificationMeta('points');
  @override
  late final GeneratedColumn<double> points = GeneratedColumn<double>(
    'points',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxPointsMeta = const VerificationMeta(
    'maxPoints',
  );
  @override
  late final GeneratedColumn<double> maxPoints = GeneratedColumn<double>(
    'max_points',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _blockersMeta = const VerificationMeta(
    'blockers',
  );
  @override
  late final GeneratedColumn<String> blockers = GeneratedColumn<String>(
    'blockers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _feedbackJsonMeta = const VerificationMeta(
    'feedbackJson',
  );
  @override
  late final GeneratedColumn<String> feedbackJson = GeneratedColumn<String>(
    'feedback_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDiagnosticMeta = const VerificationMeta(
    'isDiagnostic',
  );
  @override
  late final GeneratedColumn<bool> isDiagnostic = GeneratedColumn<bool>(
    'is_diagnostic',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_diagnostic" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uuid,
    skill,
    taskType,
    title,
    contentIds,
    level,
    band,
    points,
    maxPoints,
    blockers,
    feedbackJson,
    isDiagnostic,
    createdAt,
    syncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'session_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SessionEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    }
    if (data.containsKey('skill')) {
      context.handle(
        _skillMeta,
        skill.isAcceptableOrUnknown(data['skill']!, _skillMeta),
      );
    } else if (isInserting) {
      context.missing(_skillMeta);
    }
    if (data.containsKey('task_type')) {
      context.handle(
        _taskTypeMeta,
        taskType.isAcceptableOrUnknown(data['task_type']!, _taskTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_taskTypeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('content_ids')) {
      context.handle(
        _contentIdsMeta,
        contentIds.isAcceptableOrUnknown(data['content_ids']!, _contentIdsMeta),
      );
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('band')) {
      context.handle(
        _bandMeta,
        band.isAcceptableOrUnknown(data['band']!, _bandMeta),
      );
    } else if (isInserting) {
      context.missing(_bandMeta);
    }
    if (data.containsKey('points')) {
      context.handle(
        _pointsMeta,
        points.isAcceptableOrUnknown(data['points']!, _pointsMeta),
      );
    } else if (isInserting) {
      context.missing(_pointsMeta);
    }
    if (data.containsKey('max_points')) {
      context.handle(
        _maxPointsMeta,
        maxPoints.isAcceptableOrUnknown(data['max_points']!, _maxPointsMeta),
      );
    } else if (isInserting) {
      context.missing(_maxPointsMeta);
    }
    if (data.containsKey('blockers')) {
      context.handle(
        _blockersMeta,
        blockers.isAcceptableOrUnknown(data['blockers']!, _blockersMeta),
      );
    }
    if (data.containsKey('feedback_json')) {
      context.handle(
        _feedbackJsonMeta,
        feedbackJson.isAcceptableOrUnknown(
          data['feedback_json']!,
          _feedbackJsonMeta,
        ),
      );
    }
    if (data.containsKey('is_diagnostic')) {
      context.handle(
        _isDiagnosticMeta,
        isDiagnostic.isAcceptableOrUnknown(
          data['is_diagnostic']!,
          _isDiagnosticMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SessionEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SessionEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      skill: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skill'],
      )!,
      taskType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_type'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      contentIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_ids'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
      band: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}band'],
      )!,
      points: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}points'],
      )!,
      maxPoints: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}max_points'],
      )!,
      blockers: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blockers'],
      )!,
      feedbackJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feedback_json'],
      ),
      isDiagnostic: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_diagnostic'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
    );
  }

  @override
  $SessionEntriesTable createAlias(String alias) {
    return $SessionEntriesTable(attachedDatabase, alias);
  }
}

class SessionEntry extends DataClass implements Insertable<SessionEntry> {
  final int id;
  final String uuid;
  final String skill;
  final String taskType;
  final String title;

  /// Comma-separated ids of the bank items practised.
  final String contentIds;
  final int level;
  final double band;
  final double points;
  final double maxPoints;

  /// Comma-separated [Blocker] names.
  final String blockers;
  final String? feedbackJson;
  final bool isDiagnostic;
  final DateTime createdAt;
  final DateTime? syncedAt;
  const SessionEntry({
    required this.id,
    required this.uuid,
    required this.skill,
    required this.taskType,
    required this.title,
    required this.contentIds,
    required this.level,
    required this.band,
    required this.points,
    required this.maxPoints,
    required this.blockers,
    this.feedbackJson,
    required this.isDiagnostic,
    required this.createdAt,
    this.syncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['uuid'] = Variable<String>(uuid);
    map['skill'] = Variable<String>(skill);
    map['task_type'] = Variable<String>(taskType);
    map['title'] = Variable<String>(title);
    map['content_ids'] = Variable<String>(contentIds);
    map['level'] = Variable<int>(level);
    map['band'] = Variable<double>(band);
    map['points'] = Variable<double>(points);
    map['max_points'] = Variable<double>(maxPoints);
    map['blockers'] = Variable<String>(blockers);
    if (!nullToAbsent || feedbackJson != null) {
      map['feedback_json'] = Variable<String>(feedbackJson);
    }
    map['is_diagnostic'] = Variable<bool>(isDiagnostic);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    return map;
  }

  SessionEntriesCompanion toCompanion(bool nullToAbsent) {
    return SessionEntriesCompanion(
      id: Value(id),
      uuid: Value(uuid),
      skill: Value(skill),
      taskType: Value(taskType),
      title: Value(title),
      contentIds: Value(contentIds),
      level: Value(level),
      band: Value(band),
      points: Value(points),
      maxPoints: Value(maxPoints),
      blockers: Value(blockers),
      feedbackJson: feedbackJson == null && nullToAbsent
          ? const Value.absent()
          : Value(feedbackJson),
      isDiagnostic: Value(isDiagnostic),
      createdAt: Value(createdAt),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
    );
  }

  factory SessionEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionEntry(
      id: serializer.fromJson<int>(json['id']),
      uuid: serializer.fromJson<String>(json['uuid']),
      skill: serializer.fromJson<String>(json['skill']),
      taskType: serializer.fromJson<String>(json['taskType']),
      title: serializer.fromJson<String>(json['title']),
      contentIds: serializer.fromJson<String>(json['contentIds']),
      level: serializer.fromJson<int>(json['level']),
      band: serializer.fromJson<double>(json['band']),
      points: serializer.fromJson<double>(json['points']),
      maxPoints: serializer.fromJson<double>(json['maxPoints']),
      blockers: serializer.fromJson<String>(json['blockers']),
      feedbackJson: serializer.fromJson<String?>(json['feedbackJson']),
      isDiagnostic: serializer.fromJson<bool>(json['isDiagnostic']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'uuid': serializer.toJson<String>(uuid),
      'skill': serializer.toJson<String>(skill),
      'taskType': serializer.toJson<String>(taskType),
      'title': serializer.toJson<String>(title),
      'contentIds': serializer.toJson<String>(contentIds),
      'level': serializer.toJson<int>(level),
      'band': serializer.toJson<double>(band),
      'points': serializer.toJson<double>(points),
      'maxPoints': serializer.toJson<double>(maxPoints),
      'blockers': serializer.toJson<String>(blockers),
      'feedbackJson': serializer.toJson<String?>(feedbackJson),
      'isDiagnostic': serializer.toJson<bool>(isDiagnostic),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
    };
  }

  SessionEntry copyWith({
    int? id,
    String? uuid,
    String? skill,
    String? taskType,
    String? title,
    String? contentIds,
    int? level,
    double? band,
    double? points,
    double? maxPoints,
    String? blockers,
    Value<String?> feedbackJson = const Value.absent(),
    bool? isDiagnostic,
    DateTime? createdAt,
    Value<DateTime?> syncedAt = const Value.absent(),
  }) => SessionEntry(
    id: id ?? this.id,
    uuid: uuid ?? this.uuid,
    skill: skill ?? this.skill,
    taskType: taskType ?? this.taskType,
    title: title ?? this.title,
    contentIds: contentIds ?? this.contentIds,
    level: level ?? this.level,
    band: band ?? this.band,
    points: points ?? this.points,
    maxPoints: maxPoints ?? this.maxPoints,
    blockers: blockers ?? this.blockers,
    feedbackJson: feedbackJson.present ? feedbackJson.value : this.feedbackJson,
    isDiagnostic: isDiagnostic ?? this.isDiagnostic,
    createdAt: createdAt ?? this.createdAt,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
  );
  SessionEntry copyWithCompanion(SessionEntriesCompanion data) {
    return SessionEntry(
      id: data.id.present ? data.id.value : this.id,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      skill: data.skill.present ? data.skill.value : this.skill,
      taskType: data.taskType.present ? data.taskType.value : this.taskType,
      title: data.title.present ? data.title.value : this.title,
      contentIds: data.contentIds.present
          ? data.contentIds.value
          : this.contentIds,
      level: data.level.present ? data.level.value : this.level,
      band: data.band.present ? data.band.value : this.band,
      points: data.points.present ? data.points.value : this.points,
      maxPoints: data.maxPoints.present ? data.maxPoints.value : this.maxPoints,
      blockers: data.blockers.present ? data.blockers.value : this.blockers,
      feedbackJson: data.feedbackJson.present
          ? data.feedbackJson.value
          : this.feedbackJson,
      isDiagnostic: data.isDiagnostic.present
          ? data.isDiagnostic.value
          : this.isDiagnostic,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionEntry(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('skill: $skill, ')
          ..write('taskType: $taskType, ')
          ..write('title: $title, ')
          ..write('contentIds: $contentIds, ')
          ..write('level: $level, ')
          ..write('band: $band, ')
          ..write('points: $points, ')
          ..write('maxPoints: $maxPoints, ')
          ..write('blockers: $blockers, ')
          ..write('feedbackJson: $feedbackJson, ')
          ..write('isDiagnostic: $isDiagnostic, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uuid,
    skill,
    taskType,
    title,
    contentIds,
    level,
    band,
    points,
    maxPoints,
    blockers,
    feedbackJson,
    isDiagnostic,
    createdAt,
    syncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionEntry &&
          other.id == this.id &&
          other.uuid == this.uuid &&
          other.skill == this.skill &&
          other.taskType == this.taskType &&
          other.title == this.title &&
          other.contentIds == this.contentIds &&
          other.level == this.level &&
          other.band == this.band &&
          other.points == this.points &&
          other.maxPoints == this.maxPoints &&
          other.blockers == this.blockers &&
          other.feedbackJson == this.feedbackJson &&
          other.isDiagnostic == this.isDiagnostic &&
          other.createdAt == this.createdAt &&
          other.syncedAt == this.syncedAt);
}

class SessionEntriesCompanion extends UpdateCompanion<SessionEntry> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<String> skill;
  final Value<String> taskType;
  final Value<String> title;
  final Value<String> contentIds;
  final Value<int> level;
  final Value<double> band;
  final Value<double> points;
  final Value<double> maxPoints;
  final Value<String> blockers;
  final Value<String?> feedbackJson;
  final Value<bool> isDiagnostic;
  final Value<DateTime> createdAt;
  final Value<DateTime?> syncedAt;
  const SessionEntriesCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.skill = const Value.absent(),
    this.taskType = const Value.absent(),
    this.title = const Value.absent(),
    this.contentIds = const Value.absent(),
    this.level = const Value.absent(),
    this.band = const Value.absent(),
    this.points = const Value.absent(),
    this.maxPoints = const Value.absent(),
    this.blockers = const Value.absent(),
    this.feedbackJson = const Value.absent(),
    this.isDiagnostic = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
  });
  SessionEntriesCompanion.insert({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    required String skill,
    required String taskType,
    required String title,
    this.contentIds = const Value.absent(),
    required int level,
    required double band,
    required double points,
    required double maxPoints,
    this.blockers = const Value.absent(),
    this.feedbackJson = const Value.absent(),
    this.isDiagnostic = const Value.absent(),
    required DateTime createdAt,
    this.syncedAt = const Value.absent(),
  }) : skill = Value(skill),
       taskType = Value(taskType),
       title = Value(title),
       level = Value(level),
       band = Value(band),
       points = Value(points),
       maxPoints = Value(maxPoints),
       createdAt = Value(createdAt);
  static Insertable<SessionEntry> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<String>? skill,
    Expression<String>? taskType,
    Expression<String>? title,
    Expression<String>? contentIds,
    Expression<int>? level,
    Expression<double>? band,
    Expression<double>? points,
    Expression<double>? maxPoints,
    Expression<String>? blockers,
    Expression<String>? feedbackJson,
    Expression<bool>? isDiagnostic,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? syncedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (skill != null) 'skill': skill,
      if (taskType != null) 'task_type': taskType,
      if (title != null) 'title': title,
      if (contentIds != null) 'content_ids': contentIds,
      if (level != null) 'level': level,
      if (band != null) 'band': band,
      if (points != null) 'points': points,
      if (maxPoints != null) 'max_points': maxPoints,
      if (blockers != null) 'blockers': blockers,
      if (feedbackJson != null) 'feedback_json': feedbackJson,
      if (isDiagnostic != null) 'is_diagnostic': isDiagnostic,
      if (createdAt != null) 'created_at': createdAt,
      if (syncedAt != null) 'synced_at': syncedAt,
    });
  }

  SessionEntriesCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<String>? skill,
    Value<String>? taskType,
    Value<String>? title,
    Value<String>? contentIds,
    Value<int>? level,
    Value<double>? band,
    Value<double>? points,
    Value<double>? maxPoints,
    Value<String>? blockers,
    Value<String?>? feedbackJson,
    Value<bool>? isDiagnostic,
    Value<DateTime>? createdAt,
    Value<DateTime?>? syncedAt,
  }) {
    return SessionEntriesCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      skill: skill ?? this.skill,
      taskType: taskType ?? this.taskType,
      title: title ?? this.title,
      contentIds: contentIds ?? this.contentIds,
      level: level ?? this.level,
      band: band ?? this.band,
      points: points ?? this.points,
      maxPoints: maxPoints ?? this.maxPoints,
      blockers: blockers ?? this.blockers,
      feedbackJson: feedbackJson ?? this.feedbackJson,
      isDiagnostic: isDiagnostic ?? this.isDiagnostic,
      createdAt: createdAt ?? this.createdAt,
      syncedAt: syncedAt ?? this.syncedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (skill.present) {
      map['skill'] = Variable<String>(skill.value);
    }
    if (taskType.present) {
      map['task_type'] = Variable<String>(taskType.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (contentIds.present) {
      map['content_ids'] = Variable<String>(contentIds.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (band.present) {
      map['band'] = Variable<double>(band.value);
    }
    if (points.present) {
      map['points'] = Variable<double>(points.value);
    }
    if (maxPoints.present) {
      map['max_points'] = Variable<double>(maxPoints.value);
    }
    if (blockers.present) {
      map['blockers'] = Variable<String>(blockers.value);
    }
    if (feedbackJson.present) {
      map['feedback_json'] = Variable<String>(feedbackJson.value);
    }
    if (isDiagnostic.present) {
      map['is_diagnostic'] = Variable<bool>(isDiagnostic.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionEntriesCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('skill: $skill, ')
          ..write('taskType: $taskType, ')
          ..write('title: $title, ')
          ..write('contentIds: $contentIds, ')
          ..write('level: $level, ')
          ..write('band: $band, ')
          ..write('points: $points, ')
          ..write('maxPoints: $maxPoints, ')
          ..write('blockers: $blockers, ')
          ..write('feedbackJson: $feedbackJson, ')
          ..write('isDiagnostic: $isDiagnostic, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }
}

class $SkillLevelsTable extends SkillLevels
    with TableInfo<$SkillLevelsTable, SkillLevel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SkillLevelsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _skillMeta = const VerificationMeta('skill');
  @override
  late final GeneratedColumn<String> skill = GeneratedColumn<String>(
    'skill',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [skill, level, updatedAt, dirty];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'skill_levels';
  @override
  VerificationContext validateIntegrity(
    Insertable<SkillLevel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('skill')) {
      context.handle(
        _skillMeta,
        skill.isAcceptableOrUnknown(data['skill']!, _skillMeta),
      );
    } else if (isInserting) {
      context.missing(_skillMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {skill};
  @override
  SkillLevel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SkillLevel(
      skill: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skill'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
    );
  }

  @override
  $SkillLevelsTable createAlias(String alias) {
    return $SkillLevelsTable(attachedDatabase, alias);
  }
}

class SkillLevel extends DataClass implements Insertable<SkillLevel> {
  final String skill;
  final int level;
  final DateTime? updatedAt;
  final bool dirty;
  const SkillLevel({
    required this.skill,
    required this.level,
    this.updatedAt,
    required this.dirty,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['skill'] = Variable<String>(skill);
    map['level'] = Variable<int>(level);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['dirty'] = Variable<bool>(dirty);
    return map;
  }

  SkillLevelsCompanion toCompanion(bool nullToAbsent) {
    return SkillLevelsCompanion(
      skill: Value(skill),
      level: Value(level),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      dirty: Value(dirty),
    );
  }

  factory SkillLevel.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SkillLevel(
      skill: serializer.fromJson<String>(json['skill']),
      level: serializer.fromJson<int>(json['level']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      dirty: serializer.fromJson<bool>(json['dirty']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'skill': serializer.toJson<String>(skill),
      'level': serializer.toJson<int>(level),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'dirty': serializer.toJson<bool>(dirty),
    };
  }

  SkillLevel copyWith({
    String? skill,
    int? level,
    Value<DateTime?> updatedAt = const Value.absent(),
    bool? dirty,
  }) => SkillLevel(
    skill: skill ?? this.skill,
    level: level ?? this.level,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    dirty: dirty ?? this.dirty,
  );
  SkillLevel copyWithCompanion(SkillLevelsCompanion data) {
    return SkillLevel(
      skill: data.skill.present ? data.skill.value : this.skill,
      level: data.level.present ? data.level.value : this.level,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SkillLevel(')
          ..write('skill: $skill, ')
          ..write('level: $level, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('dirty: $dirty')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(skill, level, updatedAt, dirty);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SkillLevel &&
          other.skill == this.skill &&
          other.level == this.level &&
          other.updatedAt == this.updatedAt &&
          other.dirty == this.dirty);
}

class SkillLevelsCompanion extends UpdateCompanion<SkillLevel> {
  final Value<String> skill;
  final Value<int> level;
  final Value<DateTime?> updatedAt;
  final Value<bool> dirty;
  final Value<int> rowid;
  const SkillLevelsCompanion({
    this.skill = const Value.absent(),
    this.level = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.dirty = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SkillLevelsCompanion.insert({
    required String skill,
    required int level,
    this.updatedAt = const Value.absent(),
    this.dirty = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : skill = Value(skill),
       level = Value(level);
  static Insertable<SkillLevel> custom({
    Expression<String>? skill,
    Expression<int>? level,
    Expression<DateTime>? updatedAt,
    Expression<bool>? dirty,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (skill != null) 'skill': skill,
      if (level != null) 'level': level,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (dirty != null) 'dirty': dirty,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SkillLevelsCompanion copyWith({
    Value<String>? skill,
    Value<int>? level,
    Value<DateTime?>? updatedAt,
    Value<bool>? dirty,
    Value<int>? rowid,
  }) {
    return SkillLevelsCompanion(
      skill: skill ?? this.skill,
      level: level ?? this.level,
      updatedAt: updatedAt ?? this.updatedAt,
      dirty: dirty ?? this.dirty,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (skill.present) {
      map['skill'] = Variable<String>(skill.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SkillLevelsCompanion(')
          ..write('skill: $skill, ')
          ..write('level: $level, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('dirty: $dirty, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlanDaysTable extends PlanDays with TableInfo<$PlanDaysTable, PlanDay> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlanDaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<int> day = GeneratedColumn<int>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _skillMeta = const VerificationMeta('skill');
  @override
  late final GeneratedColumn<String> skill = GeneratedColumn<String>(
    'skill',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _focusMeta = const VerificationMeta('focus');
  @override
  late final GeneratedColumn<String> focus = GeneratedColumn<String>(
    'focus',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _blockerMeta = const VerificationMeta(
    'blocker',
  );
  @override
  late final GeneratedColumn<String> blocker = GeneratedColumn<String>(
    'blocker',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _doneMeta = const VerificationMeta('done');
  @override
  late final GeneratedColumn<bool> done = GeneratedColumn<bool>(
    'done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
    'dirty',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dirty" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    day,
    skill,
    focus,
    blocker,
    done,
    updatedAt,
    dirty,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plan_days';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlanDay> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    }
    if (data.containsKey('skill')) {
      context.handle(
        _skillMeta,
        skill.isAcceptableOrUnknown(data['skill']!, _skillMeta),
      );
    } else if (isInserting) {
      context.missing(_skillMeta);
    }
    if (data.containsKey('focus')) {
      context.handle(
        _focusMeta,
        focus.isAcceptableOrUnknown(data['focus']!, _focusMeta),
      );
    } else if (isInserting) {
      context.missing(_focusMeta);
    }
    if (data.containsKey('blocker')) {
      context.handle(
        _blockerMeta,
        blocker.isAcceptableOrUnknown(data['blocker']!, _blockerMeta),
      );
    }
    if (data.containsKey('done')) {
      context.handle(
        _doneMeta,
        done.isAcceptableOrUnknown(data['done']!, _doneMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('dirty')) {
      context.handle(
        _dirtyMeta,
        dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {day};
  @override
  PlanDay map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlanDay(
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day'],
      )!,
      skill: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skill'],
      )!,
      focus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}focus'],
      )!,
      blocker: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blocker'],
      ),
      done: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}done'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      dirty: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dirty'],
      )!,
    );
  }

  @override
  $PlanDaysTable createAlias(String alias) {
    return $PlanDaysTable(attachedDatabase, alias);
  }
}

class PlanDay extends DataClass implements Insertable<PlanDay> {
  final int day;
  final String skill;
  final String focus;
  final String? blocker;
  final bool done;
  final DateTime? updatedAt;
  final bool dirty;
  const PlanDay({
    required this.day,
    required this.skill,
    required this.focus,
    this.blocker,
    required this.done,
    this.updatedAt,
    required this.dirty,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day'] = Variable<int>(day);
    map['skill'] = Variable<String>(skill);
    map['focus'] = Variable<String>(focus);
    if (!nullToAbsent || blocker != null) {
      map['blocker'] = Variable<String>(blocker);
    }
    map['done'] = Variable<bool>(done);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['dirty'] = Variable<bool>(dirty);
    return map;
  }

  PlanDaysCompanion toCompanion(bool nullToAbsent) {
    return PlanDaysCompanion(
      day: Value(day),
      skill: Value(skill),
      focus: Value(focus),
      blocker: blocker == null && nullToAbsent
          ? const Value.absent()
          : Value(blocker),
      done: Value(done),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      dirty: Value(dirty),
    );
  }

  factory PlanDay.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlanDay(
      day: serializer.fromJson<int>(json['day']),
      skill: serializer.fromJson<String>(json['skill']),
      focus: serializer.fromJson<String>(json['focus']),
      blocker: serializer.fromJson<String?>(json['blocker']),
      done: serializer.fromJson<bool>(json['done']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      dirty: serializer.fromJson<bool>(json['dirty']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'day': serializer.toJson<int>(day),
      'skill': serializer.toJson<String>(skill),
      'focus': serializer.toJson<String>(focus),
      'blocker': serializer.toJson<String?>(blocker),
      'done': serializer.toJson<bool>(done),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'dirty': serializer.toJson<bool>(dirty),
    };
  }

  PlanDay copyWith({
    int? day,
    String? skill,
    String? focus,
    Value<String?> blocker = const Value.absent(),
    bool? done,
    Value<DateTime?> updatedAt = const Value.absent(),
    bool? dirty,
  }) => PlanDay(
    day: day ?? this.day,
    skill: skill ?? this.skill,
    focus: focus ?? this.focus,
    blocker: blocker.present ? blocker.value : this.blocker,
    done: done ?? this.done,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    dirty: dirty ?? this.dirty,
  );
  PlanDay copyWithCompanion(PlanDaysCompanion data) {
    return PlanDay(
      day: data.day.present ? data.day.value : this.day,
      skill: data.skill.present ? data.skill.value : this.skill,
      focus: data.focus.present ? data.focus.value : this.focus,
      blocker: data.blocker.present ? data.blocker.value : this.blocker,
      done: data.done.present ? data.done.value : this.done,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlanDay(')
          ..write('day: $day, ')
          ..write('skill: $skill, ')
          ..write('focus: $focus, ')
          ..write('blocker: $blocker, ')
          ..write('done: $done, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('dirty: $dirty')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(day, skill, focus, blocker, done, updatedAt, dirty);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanDay &&
          other.day == this.day &&
          other.skill == this.skill &&
          other.focus == this.focus &&
          other.blocker == this.blocker &&
          other.done == this.done &&
          other.updatedAt == this.updatedAt &&
          other.dirty == this.dirty);
}

class PlanDaysCompanion extends UpdateCompanion<PlanDay> {
  final Value<int> day;
  final Value<String> skill;
  final Value<String> focus;
  final Value<String?> blocker;
  final Value<bool> done;
  final Value<DateTime?> updatedAt;
  final Value<bool> dirty;
  const PlanDaysCompanion({
    this.day = const Value.absent(),
    this.skill = const Value.absent(),
    this.focus = const Value.absent(),
    this.blocker = const Value.absent(),
    this.done = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.dirty = const Value.absent(),
  });
  PlanDaysCompanion.insert({
    this.day = const Value.absent(),
    required String skill,
    required String focus,
    this.blocker = const Value.absent(),
    this.done = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.dirty = const Value.absent(),
  }) : skill = Value(skill),
       focus = Value(focus);
  static Insertable<PlanDay> custom({
    Expression<int>? day,
    Expression<String>? skill,
    Expression<String>? focus,
    Expression<String>? blocker,
    Expression<bool>? done,
    Expression<DateTime>? updatedAt,
    Expression<bool>? dirty,
  }) {
    return RawValuesInsertable({
      if (day != null) 'day': day,
      if (skill != null) 'skill': skill,
      if (focus != null) 'focus': focus,
      if (blocker != null) 'blocker': blocker,
      if (done != null) 'done': done,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (dirty != null) 'dirty': dirty,
    });
  }

  PlanDaysCompanion copyWith({
    Value<int>? day,
    Value<String>? skill,
    Value<String>? focus,
    Value<String?>? blocker,
    Value<bool>? done,
    Value<DateTime?>? updatedAt,
    Value<bool>? dirty,
  }) {
    return PlanDaysCompanion(
      day: day ?? this.day,
      skill: skill ?? this.skill,
      focus: focus ?? this.focus,
      blocker: blocker ?? this.blocker,
      done: done ?? this.done,
      updatedAt: updatedAt ?? this.updatedAt,
      dirty: dirty ?? this.dirty,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (day.present) {
      map['day'] = Variable<int>(day.value);
    }
    if (skill.present) {
      map['skill'] = Variable<String>(skill.value);
    }
    if (focus.present) {
      map['focus'] = Variable<String>(focus.value);
    }
    if (blocker.present) {
      map['blocker'] = Variable<String>(blocker.value);
    }
    if (done.present) {
      map['done'] = Variable<bool>(done.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlanDaysCompanion(')
          ..write('day: $day, ')
          ..write('skill: $skill, ')
          ..write('focus: $focus, ')
          ..write('blocker: $blocker, ')
          ..write('done: $done, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('dirty: $dirty')
          ..write(')'))
        .toString();
  }
}

class $DiagnosticEntriesTable extends DiagnosticEntries
    with TableInfo<$DiagnosticEntriesTable, DiagnosticEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiagnosticEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bandsJsonMeta = const VerificationMeta(
    'bandsJson',
  );
  @override
  late final GeneratedColumn<String> bandsJson = GeneratedColumn<String>(
    'bands_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _overallBandMeta = const VerificationMeta(
    'overallBand',
  );
  @override
  late final GeneratedColumn<double> overallBand = GeneratedColumn<double>(
    'overall_band',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _score120Meta = const VerificationMeta(
    'score120',
  );
  @override
  late final GeneratedColumn<int> score120 = GeneratedColumn<int>(
    'score120',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _blockersMeta = const VerificationMeta(
    'blockers',
  );
  @override
  late final GeneratedColumn<String> blockers = GeneratedColumn<String>(
    'blockers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    bandsJson,
    overallBand,
    score120,
    blockers,
    createdAt,
    syncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diagnostic_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<DiagnosticEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('bands_json')) {
      context.handle(
        _bandsJsonMeta,
        bandsJson.isAcceptableOrUnknown(data['bands_json']!, _bandsJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_bandsJsonMeta);
    }
    if (data.containsKey('overall_band')) {
      context.handle(
        _overallBandMeta,
        overallBand.isAcceptableOrUnknown(
          data['overall_band']!,
          _overallBandMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_overallBandMeta);
    }
    if (data.containsKey('score120')) {
      context.handle(
        _score120Meta,
        score120.isAcceptableOrUnknown(data['score120']!, _score120Meta),
      );
    } else if (isInserting) {
      context.missing(_score120Meta);
    }
    if (data.containsKey('blockers')) {
      context.handle(
        _blockersMeta,
        blockers.isAcceptableOrUnknown(data['blockers']!, _blockersMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  DiagnosticEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiagnosticEntry(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      bandsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bands_json'],
      )!,
      overallBand: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}overall_band'],
      )!,
      score120: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score120'],
      )!,
      blockers: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blockers'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
    );
  }

  @override
  $DiagnosticEntriesTable createAlias(String alias) {
    return $DiagnosticEntriesTable(attachedDatabase, alias);
  }
}

class DiagnosticEntry extends DataClass implements Insertable<DiagnosticEntry> {
  final String uuid;

  /// {"reading": 4.5, ...}
  final String bandsJson;
  final double overallBand;
  final int score120;
  final String blockers;
  final DateTime createdAt;
  final DateTime? syncedAt;
  const DiagnosticEntry({
    required this.uuid,
    required this.bandsJson,
    required this.overallBand,
    required this.score120,
    required this.blockers,
    required this.createdAt,
    this.syncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['bands_json'] = Variable<String>(bandsJson);
    map['overall_band'] = Variable<double>(overallBand);
    map['score120'] = Variable<int>(score120);
    map['blockers'] = Variable<String>(blockers);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    return map;
  }

  DiagnosticEntriesCompanion toCompanion(bool nullToAbsent) {
    return DiagnosticEntriesCompanion(
      uuid: Value(uuid),
      bandsJson: Value(bandsJson),
      overallBand: Value(overallBand),
      score120: Value(score120),
      blockers: Value(blockers),
      createdAt: Value(createdAt),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
    );
  }

  factory DiagnosticEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiagnosticEntry(
      uuid: serializer.fromJson<String>(json['uuid']),
      bandsJson: serializer.fromJson<String>(json['bandsJson']),
      overallBand: serializer.fromJson<double>(json['overallBand']),
      score120: serializer.fromJson<int>(json['score120']),
      blockers: serializer.fromJson<String>(json['blockers']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'bandsJson': serializer.toJson<String>(bandsJson),
      'overallBand': serializer.toJson<double>(overallBand),
      'score120': serializer.toJson<int>(score120),
      'blockers': serializer.toJson<String>(blockers),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
    };
  }

  DiagnosticEntry copyWith({
    String? uuid,
    String? bandsJson,
    double? overallBand,
    int? score120,
    String? blockers,
    DateTime? createdAt,
    Value<DateTime?> syncedAt = const Value.absent(),
  }) => DiagnosticEntry(
    uuid: uuid ?? this.uuid,
    bandsJson: bandsJson ?? this.bandsJson,
    overallBand: overallBand ?? this.overallBand,
    score120: score120 ?? this.score120,
    blockers: blockers ?? this.blockers,
    createdAt: createdAt ?? this.createdAt,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
  );
  DiagnosticEntry copyWithCompanion(DiagnosticEntriesCompanion data) {
    return DiagnosticEntry(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      bandsJson: data.bandsJson.present ? data.bandsJson.value : this.bandsJson,
      overallBand: data.overallBand.present
          ? data.overallBand.value
          : this.overallBand,
      score120: data.score120.present ? data.score120.value : this.score120,
      blockers: data.blockers.present ? data.blockers.value : this.blockers,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticEntry(')
          ..write('uuid: $uuid, ')
          ..write('bandsJson: $bandsJson, ')
          ..write('overallBand: $overallBand, ')
          ..write('score120: $score120, ')
          ..write('blockers: $blockers, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uuid,
    bandsJson,
    overallBand,
    score120,
    blockers,
    createdAt,
    syncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiagnosticEntry &&
          other.uuid == this.uuid &&
          other.bandsJson == this.bandsJson &&
          other.overallBand == this.overallBand &&
          other.score120 == this.score120 &&
          other.blockers == this.blockers &&
          other.createdAt == this.createdAt &&
          other.syncedAt == this.syncedAt);
}

class DiagnosticEntriesCompanion extends UpdateCompanion<DiagnosticEntry> {
  final Value<String> uuid;
  final Value<String> bandsJson;
  final Value<double> overallBand;
  final Value<int> score120;
  final Value<String> blockers;
  final Value<DateTime> createdAt;
  final Value<DateTime?> syncedAt;
  final Value<int> rowid;
  const DiagnosticEntriesCompanion({
    this.uuid = const Value.absent(),
    this.bandsJson = const Value.absent(),
    this.overallBand = const Value.absent(),
    this.score120 = const Value.absent(),
    this.blockers = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DiagnosticEntriesCompanion.insert({
    required String uuid,
    required String bandsJson,
    required double overallBand,
    required int score120,
    this.blockers = const Value.absent(),
    required DateTime createdAt,
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       bandsJson = Value(bandsJson),
       overallBand = Value(overallBand),
       score120 = Value(score120),
       createdAt = Value(createdAt);
  static Insertable<DiagnosticEntry> custom({
    Expression<String>? uuid,
    Expression<String>? bandsJson,
    Expression<double>? overallBand,
    Expression<int>? score120,
    Expression<String>? blockers,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? syncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (bandsJson != null) 'bands_json': bandsJson,
      if (overallBand != null) 'overall_band': overallBand,
      if (score120 != null) 'score120': score120,
      if (blockers != null) 'blockers': blockers,
      if (createdAt != null) 'created_at': createdAt,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DiagnosticEntriesCompanion copyWith({
    Value<String>? uuid,
    Value<String>? bandsJson,
    Value<double>? overallBand,
    Value<int>? score120,
    Value<String>? blockers,
    Value<DateTime>? createdAt,
    Value<DateTime?>? syncedAt,
    Value<int>? rowid,
  }) {
    return DiagnosticEntriesCompanion(
      uuid: uuid ?? this.uuid,
      bandsJson: bandsJson ?? this.bandsJson,
      overallBand: overallBand ?? this.overallBand,
      score120: score120 ?? this.score120,
      blockers: blockers ?? this.blockers,
      createdAt: createdAt ?? this.createdAt,
      syncedAt: syncedAt ?? this.syncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (bandsJson.present) {
      map['bands_json'] = Variable<String>(bandsJson.value);
    }
    if (overallBand.present) {
      map['overall_band'] = Variable<double>(overallBand.value);
    }
    if (score120.present) {
      map['score120'] = Variable<int>(score120.value);
    }
    if (blockers.present) {
      map['blockers'] = Variable<String>(blockers.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiagnosticEntriesCompanion(')
          ..write('uuid: $uuid, ')
          ..write('bandsJson: $bandsJson, ')
          ..write('overallBand: $overallBand, ')
          ..write('score120: $score120, ')
          ..write('blockers: $blockers, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RemoteContentItemsTable extends RemoteContentItems
    with TableInfo<$RemoteContentItemsTable, RemoteContentItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RemoteContentItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isPremiumMeta = const VerificationMeta(
    'isPremium',
  );
  @override
  late final GeneratedColumn<bool> isPremium = GeneratedColumn<bool>(
    'is_premium',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_premium" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    level,
    isPremium,
    payloadJson,
    retired,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'remote_content_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<RemoteContentItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('is_premium')) {
      context.handle(
        _isPremiumMeta,
        isPremium.isAcceptableOrUnknown(data['is_premium']!, _isPremiumMeta),
      );
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RemoteContentItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RemoteContentItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
      isPremium: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_premium'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
    );
  }

  @override
  $RemoteContentItemsTable createAlias(String alias) {
    return $RemoteContentItemsTable(attachedDatabase, alias);
  }
}

class RemoteContentItem extends DataClass
    implements Insertable<RemoteContentItem> {
  final String id;
  final String kind;
  final int level;
  final bool isPremium;
  final String payloadJson;
  final bool retired;
  const RemoteContentItem({
    required this.id,
    required this.kind,
    required this.level,
    required this.isPremium,
    required this.payloadJson,
    required this.retired,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['kind'] = Variable<String>(kind);
    map['level'] = Variable<int>(level);
    map['is_premium'] = Variable<bool>(isPremium);
    map['payload_json'] = Variable<String>(payloadJson);
    map['retired'] = Variable<bool>(retired);
    return map;
  }

  RemoteContentItemsCompanion toCompanion(bool nullToAbsent) {
    return RemoteContentItemsCompanion(
      id: Value(id),
      kind: Value(kind),
      level: Value(level),
      isPremium: Value(isPremium),
      payloadJson: Value(payloadJson),
      retired: Value(retired),
    );
  }

  factory RemoteContentItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RemoteContentItem(
      id: serializer.fromJson<String>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      level: serializer.fromJson<int>(json['level']),
      isPremium: serializer.fromJson<bool>(json['isPremium']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      retired: serializer.fromJson<bool>(json['retired']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<String>(kind),
      'level': serializer.toJson<int>(level),
      'isPremium': serializer.toJson<bool>(isPremium),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'retired': serializer.toJson<bool>(retired),
    };
  }

  RemoteContentItem copyWith({
    String? id,
    String? kind,
    int? level,
    bool? isPremium,
    String? payloadJson,
    bool? retired,
  }) => RemoteContentItem(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    level: level ?? this.level,
    isPremium: isPremium ?? this.isPremium,
    payloadJson: payloadJson ?? this.payloadJson,
    retired: retired ?? this.retired,
  );
  RemoteContentItem copyWithCompanion(RemoteContentItemsCompanion data) {
    return RemoteContentItem(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      level: data.level.present ? data.level.value : this.level,
      isPremium: data.isPremium.present ? data.isPremium.value : this.isPremium,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      retired: data.retired.present ? data.retired.value : this.retired,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RemoteContentItem(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('level: $level, ')
          ..write('isPremium: $isPremium, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('retired: $retired')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, kind, level, isPremium, payloadJson, retired);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RemoteContentItem &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.level == this.level &&
          other.isPremium == this.isPremium &&
          other.payloadJson == this.payloadJson &&
          other.retired == this.retired);
}

class RemoteContentItemsCompanion extends UpdateCompanion<RemoteContentItem> {
  final Value<String> id;
  final Value<String> kind;
  final Value<int> level;
  final Value<bool> isPremium;
  final Value<String> payloadJson;
  final Value<bool> retired;
  final Value<int> rowid;
  const RemoteContentItemsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.level = const Value.absent(),
    this.isPremium = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.retired = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RemoteContentItemsCompanion.insert({
    required String id,
    required String kind,
    required int level,
    this.isPremium = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.retired = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       level = Value(level);
  static Insertable<RemoteContentItem> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<int>? level,
    Expression<bool>? isPremium,
    Expression<String>? payloadJson,
    Expression<bool>? retired,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (level != null) 'level': level,
      if (isPremium != null) 'is_premium': isPremium,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (retired != null) 'retired': retired,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RemoteContentItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? kind,
    Value<int>? level,
    Value<bool>? isPremium,
    Value<String>? payloadJson,
    Value<bool>? retired,
    Value<int>? rowid,
  }) {
    return RemoteContentItemsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      level: level ?? this.level,
      isPremium: isPremium ?? this.isPremium,
      payloadJson: payloadJson ?? this.payloadJson,
      retired: retired ?? this.retired,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (isPremium.present) {
      map['is_premium'] = Variable<bool>(isPremium.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RemoteContentItemsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('level: $level, ')
          ..write('isPremium: $isPremium, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('retired: $retired, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CoursesTable extends Courses with TableInfo<$CoursesTable, CourseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CoursesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _skillMeta = const VerificationMeta('skill');
  @override
  late final GeneratedColumn<String> skill = GeneratedColumn<String>(
    'skill',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localeMeta = const VerificationMeta('locale');
  @override
  late final GeneratedColumn<String> locale = GeneratedColumn<String>(
    'locale',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('en'),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isPremiumMeta = const VerificationMeta(
    'isPremium',
  );
  @override
  late final GeneratedColumn<bool> isPremium = GeneratedColumn<bool>(
    'is_premium',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_premium" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retiredMeta = const VerificationMeta(
    'retired',
  );
  @override
  late final GeneratedColumn<bool> retired = GeneratedColumn<bool>(
    'retired',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retired" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    skill,
    level,
    locale,
    title,
    summary,
    body,
    position,
    isPremium,
    retired,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'courses';
  @override
  VerificationContext validateIntegrity(
    Insertable<CourseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('skill')) {
      context.handle(
        _skillMeta,
        skill.isAcceptableOrUnknown(data['skill']!, _skillMeta),
      );
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    }
    if (data.containsKey('locale')) {
      context.handle(
        _localeMeta,
        locale.isAcceptableOrUnknown(data['locale']!, _localeMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    if (data.containsKey('is_premium')) {
      context.handle(
        _isPremiumMeta,
        isPremium.isAcceptableOrUnknown(data['is_premium']!, _isPremiumMeta),
      );
    }
    if (data.containsKey('retired')) {
      context.handle(
        _retiredMeta,
        retired.isAcceptableOrUnknown(data['retired']!, _retiredMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CourseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CourseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      skill: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skill'],
      ),
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      ),
      locale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}locale'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      isPremium: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_premium'],
      )!,
      retired: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retired'],
      )!,
    );
  }

  @override
  $CoursesTable createAlias(String alias) {
    return $CoursesTable(attachedDatabase, alias);
  }
}

class CourseRow extends DataClass implements Insertable<CourseRow> {
  final String id;
  final String? skill;
  final int? level;
  final String locale;
  final String title;
  final String summary;
  final String body;
  final int position;
  final bool isPremium;
  final bool retired;
  const CourseRow({
    required this.id,
    this.skill,
    this.level,
    required this.locale,
    required this.title,
    required this.summary,
    required this.body,
    required this.position,
    required this.isPremium,
    required this.retired,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || skill != null) {
      map['skill'] = Variable<String>(skill);
    }
    if (!nullToAbsent || level != null) {
      map['level'] = Variable<int>(level);
    }
    map['locale'] = Variable<String>(locale);
    map['title'] = Variable<String>(title);
    map['summary'] = Variable<String>(summary);
    map['body'] = Variable<String>(body);
    map['position'] = Variable<int>(position);
    map['is_premium'] = Variable<bool>(isPremium);
    map['retired'] = Variable<bool>(retired);
    return map;
  }

  CoursesCompanion toCompanion(bool nullToAbsent) {
    return CoursesCompanion(
      id: Value(id),
      skill: skill == null && nullToAbsent
          ? const Value.absent()
          : Value(skill),
      level: level == null && nullToAbsent
          ? const Value.absent()
          : Value(level),
      locale: Value(locale),
      title: Value(title),
      summary: Value(summary),
      body: Value(body),
      position: Value(position),
      isPremium: Value(isPremium),
      retired: Value(retired),
    );
  }

  factory CourseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CourseRow(
      id: serializer.fromJson<String>(json['id']),
      skill: serializer.fromJson<String?>(json['skill']),
      level: serializer.fromJson<int?>(json['level']),
      locale: serializer.fromJson<String>(json['locale']),
      title: serializer.fromJson<String>(json['title']),
      summary: serializer.fromJson<String>(json['summary']),
      body: serializer.fromJson<String>(json['body']),
      position: serializer.fromJson<int>(json['position']),
      isPremium: serializer.fromJson<bool>(json['isPremium']),
      retired: serializer.fromJson<bool>(json['retired']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'skill': serializer.toJson<String?>(skill),
      'level': serializer.toJson<int?>(level),
      'locale': serializer.toJson<String>(locale),
      'title': serializer.toJson<String>(title),
      'summary': serializer.toJson<String>(summary),
      'body': serializer.toJson<String>(body),
      'position': serializer.toJson<int>(position),
      'isPremium': serializer.toJson<bool>(isPremium),
      'retired': serializer.toJson<bool>(retired),
    };
  }

  CourseRow copyWith({
    String? id,
    Value<String?> skill = const Value.absent(),
    Value<int?> level = const Value.absent(),
    String? locale,
    String? title,
    String? summary,
    String? body,
    int? position,
    bool? isPremium,
    bool? retired,
  }) => CourseRow(
    id: id ?? this.id,
    skill: skill.present ? skill.value : this.skill,
    level: level.present ? level.value : this.level,
    locale: locale ?? this.locale,
    title: title ?? this.title,
    summary: summary ?? this.summary,
    body: body ?? this.body,
    position: position ?? this.position,
    isPremium: isPremium ?? this.isPremium,
    retired: retired ?? this.retired,
  );
  CourseRow copyWithCompanion(CoursesCompanion data) {
    return CourseRow(
      id: data.id.present ? data.id.value : this.id,
      skill: data.skill.present ? data.skill.value : this.skill,
      level: data.level.present ? data.level.value : this.level,
      locale: data.locale.present ? data.locale.value : this.locale,
      title: data.title.present ? data.title.value : this.title,
      summary: data.summary.present ? data.summary.value : this.summary,
      body: data.body.present ? data.body.value : this.body,
      position: data.position.present ? data.position.value : this.position,
      isPremium: data.isPremium.present ? data.isPremium.value : this.isPremium,
      retired: data.retired.present ? data.retired.value : this.retired,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CourseRow(')
          ..write('id: $id, ')
          ..write('skill: $skill, ')
          ..write('level: $level, ')
          ..write('locale: $locale, ')
          ..write('title: $title, ')
          ..write('summary: $summary, ')
          ..write('body: $body, ')
          ..write('position: $position, ')
          ..write('isPremium: $isPremium, ')
          ..write('retired: $retired')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    skill,
    level,
    locale,
    title,
    summary,
    body,
    position,
    isPremium,
    retired,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CourseRow &&
          other.id == this.id &&
          other.skill == this.skill &&
          other.level == this.level &&
          other.locale == this.locale &&
          other.title == this.title &&
          other.summary == this.summary &&
          other.body == this.body &&
          other.position == this.position &&
          other.isPremium == this.isPremium &&
          other.retired == this.retired);
}

class CoursesCompanion extends UpdateCompanion<CourseRow> {
  final Value<String> id;
  final Value<String?> skill;
  final Value<int?> level;
  final Value<String> locale;
  final Value<String> title;
  final Value<String> summary;
  final Value<String> body;
  final Value<int> position;
  final Value<bool> isPremium;
  final Value<bool> retired;
  final Value<int> rowid;
  const CoursesCompanion({
    this.id = const Value.absent(),
    this.skill = const Value.absent(),
    this.level = const Value.absent(),
    this.locale = const Value.absent(),
    this.title = const Value.absent(),
    this.summary = const Value.absent(),
    this.body = const Value.absent(),
    this.position = const Value.absent(),
    this.isPremium = const Value.absent(),
    this.retired = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CoursesCompanion.insert({
    required String id,
    this.skill = const Value.absent(),
    this.level = const Value.absent(),
    this.locale = const Value.absent(),
    required String title,
    this.summary = const Value.absent(),
    required String body,
    this.position = const Value.absent(),
    this.isPremium = const Value.absent(),
    this.retired = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       body = Value(body);
  static Insertable<CourseRow> custom({
    Expression<String>? id,
    Expression<String>? skill,
    Expression<int>? level,
    Expression<String>? locale,
    Expression<String>? title,
    Expression<String>? summary,
    Expression<String>? body,
    Expression<int>? position,
    Expression<bool>? isPremium,
    Expression<bool>? retired,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (skill != null) 'skill': skill,
      if (level != null) 'level': level,
      if (locale != null) 'locale': locale,
      if (title != null) 'title': title,
      if (summary != null) 'summary': summary,
      if (body != null) 'body': body,
      if (position != null) 'position': position,
      if (isPremium != null) 'is_premium': isPremium,
      if (retired != null) 'retired': retired,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CoursesCompanion copyWith({
    Value<String>? id,
    Value<String?>? skill,
    Value<int?>? level,
    Value<String>? locale,
    Value<String>? title,
    Value<String>? summary,
    Value<String>? body,
    Value<int>? position,
    Value<bool>? isPremium,
    Value<bool>? retired,
    Value<int>? rowid,
  }) {
    return CoursesCompanion(
      id: id ?? this.id,
      skill: skill ?? this.skill,
      level: level ?? this.level,
      locale: locale ?? this.locale,
      title: title ?? this.title,
      summary: summary ?? this.summary,
      body: body ?? this.body,
      position: position ?? this.position,
      isPremium: isPremium ?? this.isPremium,
      retired: retired ?? this.retired,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (skill.present) {
      map['skill'] = Variable<String>(skill.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (locale.present) {
      map['locale'] = Variable<String>(locale.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (isPremium.present) {
      map['is_premium'] = Variable<bool>(isPremium.value);
    }
    if (retired.present) {
      map['retired'] = Variable<bool>(retired.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CoursesCompanion(')
          ..write('id: $id, ')
          ..write('skill: $skill, ')
          ..write('level: $level, ')
          ..write('locale: $locale, ')
          ..write('title: $title, ')
          ..write('summary: $summary, ')
          ..write('body: $body, ')
          ..write('position: $position, ')
          ..write('isPremium: $isPremium, ')
          ..write('retired: $retired, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppNotificationsTable extends AppNotifications
    with TableInfo<$AppNotificationsTable, AppNotification> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppNotificationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataJsonMeta = const VerificationMeta(
    'dataJson',
  );
  @override
  late final GeneratedColumn<String> dataJson = GeneratedColumn<String>(
    'data_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _readMeta = const VerificationMeta('read');
  @override
  late final GeneratedColumn<bool> read = GeneratedColumn<bool>(
    'read',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("read" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    title,
    body,
    dataJson,
    createdAt,
    read,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_notifications';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppNotification> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('data_json')) {
      context.handle(
        _dataJsonMeta,
        dataJson.isAcceptableOrUnknown(data['data_json']!, _dataJsonMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('read')) {
      context.handle(
        _readMeta,
        read.isAcceptableOrUnknown(data['read']!, _readMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppNotification map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppNotification(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      dataJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_json'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      read: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}read'],
      )!,
    );
  }

  @override
  $AppNotificationsTable createAlias(String alias) {
    return $AppNotificationsTable(attachedDatabase, alias);
  }
}

class AppNotification extends DataClass implements Insertable<AppNotification> {
  final int id;
  final String kind;
  final String title;
  final String body;
  final String dataJson;
  final DateTime createdAt;
  final bool read;
  const AppNotification({
    required this.id,
    required this.kind,
    required this.title,
    required this.body,
    required this.dataJson,
    required this.createdAt,
    required this.read,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['kind'] = Variable<String>(kind);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    map['data_json'] = Variable<String>(dataJson);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['read'] = Variable<bool>(read);
    return map;
  }

  AppNotificationsCompanion toCompanion(bool nullToAbsent) {
    return AppNotificationsCompanion(
      id: Value(id),
      kind: Value(kind),
      title: Value(title),
      body: Value(body),
      dataJson: Value(dataJson),
      createdAt: Value(createdAt),
      read: Value(read),
    );
  }

  factory AppNotification.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppNotification(
      id: serializer.fromJson<int>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      dataJson: serializer.fromJson<String>(json['dataJson']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      read: serializer.fromJson<bool>(json['read']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'kind': serializer.toJson<String>(kind),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'dataJson': serializer.toJson<String>(dataJson),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'read': serializer.toJson<bool>(read),
    };
  }

  AppNotification copyWith({
    int? id,
    String? kind,
    String? title,
    String? body,
    String? dataJson,
    DateTime? createdAt,
    bool? read,
  }) => AppNotification(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    title: title ?? this.title,
    body: body ?? this.body,
    dataJson: dataJson ?? this.dataJson,
    createdAt: createdAt ?? this.createdAt,
    read: read ?? this.read,
  );
  AppNotification copyWithCompanion(AppNotificationsCompanion data) {
    return AppNotification(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      dataJson: data.dataJson.present ? data.dataJson.value : this.dataJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      read: data.read.present ? data.read.value : this.read,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppNotification(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('dataJson: $dataJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('read: $read')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, kind, title, body, dataJson, createdAt, read);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppNotification &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.title == this.title &&
          other.body == this.body &&
          other.dataJson == this.dataJson &&
          other.createdAt == this.createdAt &&
          other.read == this.read);
}

class AppNotificationsCompanion extends UpdateCompanion<AppNotification> {
  final Value<int> id;
  final Value<String> kind;
  final Value<String> title;
  final Value<String> body;
  final Value<String> dataJson;
  final Value<DateTime> createdAt;
  final Value<bool> read;
  const AppNotificationsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.dataJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.read = const Value.absent(),
  });
  AppNotificationsCompanion.insert({
    this.id = const Value.absent(),
    required String kind,
    required String title,
    required String body,
    this.dataJson = const Value.absent(),
    required DateTime createdAt,
    this.read = const Value.absent(),
  }) : kind = Value(kind),
       title = Value(title),
       body = Value(body),
       createdAt = Value(createdAt);
  static Insertable<AppNotification> custom({
    Expression<int>? id,
    Expression<String>? kind,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? dataJson,
    Expression<DateTime>? createdAt,
    Expression<bool>? read,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (dataJson != null) 'data_json': dataJson,
      if (createdAt != null) 'created_at': createdAt,
      if (read != null) 'read': read,
    });
  }

  AppNotificationsCompanion copyWith({
    Value<int>? id,
    Value<String>? kind,
    Value<String>? title,
    Value<String>? body,
    Value<String>? dataJson,
    Value<DateTime>? createdAt,
    Value<bool>? read,
  }) {
    return AppNotificationsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      body: body ?? this.body,
      dataJson: dataJson ?? this.dataJson,
      createdAt: createdAt ?? this.createdAt,
      read: read ?? this.read,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (dataJson.present) {
      map['data_json'] = Variable<String>(dataJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (read.present) {
      map['read'] = Variable<bool>(read.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppNotificationsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('dataJson: $dataJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('read: $read')
          ..write(')'))
        .toString();
  }
}

class $SyncMetaTable extends SyncMeta
    with TableInfo<$SyncMetaTable, SyncMetaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncMetaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncMetaData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  SyncMetaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncMetaData(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SyncMetaTable createAlias(String alias) {
    return $SyncMetaTable(attachedDatabase, alias);
  }
}

class SyncMetaData extends DataClass implements Insertable<SyncMetaData> {
  final String key;
  final String value;
  const SyncMetaData({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SyncMetaCompanion toCompanion(bool nullToAbsent) {
    return SyncMetaCompanion(key: Value(key), value: Value(value));
  }

  factory SyncMetaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncMetaData(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  SyncMetaData copyWith({String? key, String? value}) =>
      SyncMetaData(key: key ?? this.key, value: value ?? this.value);
  SyncMetaData copyWithCompanion(SyncMetaCompanion data) {
    return SyncMetaData(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncMetaData(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncMetaData &&
          other.key == this.key &&
          other.value == this.value);
}

class SyncMetaCompanion extends UpdateCompanion<SyncMetaData> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SyncMetaCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncMetaCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<SyncMetaData> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncMetaCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SyncMetaCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncMetaCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AnalysisEntriesTable extends AnalysisEntries
    with TableInfo<$AnalysisEntriesTable, AnalysisEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnalysisEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _taskTypeMeta = const VerificationMeta(
    'taskType',
  );
  @override
  late final GeneratedColumn<String> taskType = GeneratedColumn<String>(
    'task_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purposeMeta = const VerificationMeta(
    'purpose',
  );
  @override
  late final GeneratedColumn<String> purpose = GeneratedColumn<String>(
    'purpose',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordJsonMeta = const VerificationMeta(
    'recordJson',
  );
  @override
  late final GeneratedColumn<String> recordJson = GeneratedColumn<String>(
    'record_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requestJsonMeta = const VerificationMeta(
    'requestJson',
  );
  @override
  late final GeneratedColumn<String> requestJson = GeneratedColumn<String>(
    'request_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _devicePromptMeta = const VerificationMeta(
    'devicePrompt',
  );
  @override
  late final GeneratedColumn<String> devicePrompt = GeneratedColumn<String>(
    'device_prompt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _defaultReformulationMeta =
      const VerificationMeta('defaultReformulation');
  @override
  late final GeneratedColumn<String> defaultReformulation =
      GeneratedColumn<String>(
        'default_reformulation',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _fallbackJsonMeta = const VerificationMeta(
    'fallbackJson',
  );
  @override
  late final GeneratedColumn<String> fallbackJson = GeneratedColumn<String>(
    'fallback_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stageMeta = const VerificationMeta('stage');
  @override
  late final GeneratedColumn<String> stage = GeneratedColumn<String>(
    'stage',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _engineMeta = const VerificationMeta('engine');
  @override
  late final GeneratedColumn<String> engine = GeneratedColumn<String>(
    'engine',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _progressMeta = const VerificationMeta(
    'progress',
  );
  @override
  late final GeneratedColumn<int> progress = GeneratedColumn<int>(
    'progress',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sentMeta = const VerificationMeta('sent');
  @override
  late final GeneratedColumn<bool> sent = GeneratedColumn<bool>(
    'sent',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sent" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _limitReachedMeta = const VerificationMeta(
    'limitReached',
  );
  @override
  late final GeneratedColumn<bool> limitReached = GeneratedColumn<bool>(
    'limit_reached',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("limit_reached" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _errorMeta = const VerificationMeta('error');
  @override
  late final GeneratedColumn<String> error = GeneratedColumn<String>(
    'error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _resultJsonMeta = const VerificationMeta(
    'resultJson',
  );
  @override
  late final GeneratedColumn<String> resultJson = GeneratedColumn<String>(
    'result_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
    'session_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openedMeta = const VerificationMeta('opened');
  @override
  late final GeneratedColumn<bool> opened = GeneratedColumn<bool>(
    'opened',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("opened" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    taskType,
    purpose,
    groupId,
    recordJson,
    requestJson,
    devicePrompt,
    defaultReformulation,
    fallbackJson,
    stage,
    engine,
    progress,
    sent,
    limitReached,
    error,
    resultJson,
    sessionId,
    opened,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'analysis_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<AnalysisEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('task_type')) {
      context.handle(
        _taskTypeMeta,
        taskType.isAcceptableOrUnknown(data['task_type']!, _taskTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_taskTypeMeta);
    }
    if (data.containsKey('purpose')) {
      context.handle(
        _purposeMeta,
        purpose.isAcceptableOrUnknown(data['purpose']!, _purposeMeta),
      );
    } else if (isInserting) {
      context.missing(_purposeMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    }
    if (data.containsKey('record_json')) {
      context.handle(
        _recordJsonMeta,
        recordJson.isAcceptableOrUnknown(data['record_json']!, _recordJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_recordJsonMeta);
    }
    if (data.containsKey('request_json')) {
      context.handle(
        _requestJsonMeta,
        requestJson.isAcceptableOrUnknown(
          data['request_json']!,
          _requestJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requestJsonMeta);
    }
    if (data.containsKey('device_prompt')) {
      context.handle(
        _devicePromptMeta,
        devicePrompt.isAcceptableOrUnknown(
          data['device_prompt']!,
          _devicePromptMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_devicePromptMeta);
    }
    if (data.containsKey('default_reformulation')) {
      context.handle(
        _defaultReformulationMeta,
        defaultReformulation.isAcceptableOrUnknown(
          data['default_reformulation']!,
          _defaultReformulationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_defaultReformulationMeta);
    }
    if (data.containsKey('fallback_json')) {
      context.handle(
        _fallbackJsonMeta,
        fallbackJson.isAcceptableOrUnknown(
          data['fallback_json']!,
          _fallbackJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fallbackJsonMeta);
    }
    if (data.containsKey('stage')) {
      context.handle(
        _stageMeta,
        stage.isAcceptableOrUnknown(data['stage']!, _stageMeta),
      );
    } else if (isInserting) {
      context.missing(_stageMeta);
    }
    if (data.containsKey('engine')) {
      context.handle(
        _engineMeta,
        engine.isAcceptableOrUnknown(data['engine']!, _engineMeta),
      );
    } else if (isInserting) {
      context.missing(_engineMeta);
    }
    if (data.containsKey('progress')) {
      context.handle(
        _progressMeta,
        progress.isAcceptableOrUnknown(data['progress']!, _progressMeta),
      );
    }
    if (data.containsKey('sent')) {
      context.handle(
        _sentMeta,
        sent.isAcceptableOrUnknown(data['sent']!, _sentMeta),
      );
    }
    if (data.containsKey('limit_reached')) {
      context.handle(
        _limitReachedMeta,
        limitReached.isAcceptableOrUnknown(
          data['limit_reached']!,
          _limitReachedMeta,
        ),
      );
    }
    if (data.containsKey('error')) {
      context.handle(
        _errorMeta,
        error.isAcceptableOrUnknown(data['error']!, _errorMeta),
      );
    }
    if (data.containsKey('result_json')) {
      context.handle(
        _resultJsonMeta,
        resultJson.isAcceptableOrUnknown(data['result_json']!, _resultJsonMeta),
      );
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    }
    if (data.containsKey('opened')) {
      context.handle(
        _openedMeta,
        opened.isAcceptableOrUnknown(data['opened']!, _openedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AnalysisEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AnalysisEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      taskType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_type'],
      )!,
      purpose: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purpose'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      ),
      recordJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}record_json'],
      )!,
      requestJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}request_json'],
      )!,
      devicePrompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_prompt'],
      )!,
      defaultReformulation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_reformulation'],
      )!,
      fallbackJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fallback_json'],
      )!,
      stage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stage'],
      )!,
      engine: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}engine'],
      )!,
      progress: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}progress'],
      )!,
      sent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sent'],
      )!,
      limitReached: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}limit_reached'],
      )!,
      error: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error'],
      ),
      resultJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}result_json'],
      ),
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_id'],
      ),
      opened: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}opened'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AnalysisEntriesTable createAlias(String alias) {
    return $AnalysisEntriesTable(attachedDatabase, alias);
  }
}

class AnalysisEntry extends DataClass implements Insertable<AnalysisEntry> {
  /// Also the server's job id.
  final String id;
  final String taskType;

  /// AnalysisPurpose name.
  final String purpose;
  final String? groupId;

  /// {title, level, contentIds}: the history row to write.
  final String recordJson;
  final String requestJson;
  final String devicePrompt;
  final String defaultReformulation;
  final String fallbackJson;

  /// AnalysisStage and AnalysisEngine names.
  final String stage;
  final String engine;
  final int progress;

  /// The server accepted the answer: follow it there.
  final bool sent;
  final bool limitReached;
  final String? error;

  /// The feedback, kept until it is in the history.
  final String? resultJson;
  final int? sessionId;
  final bool opened;
  final DateTime createdAt;
  final DateTime updatedAt;
  const AnalysisEntry({
    required this.id,
    required this.taskType,
    required this.purpose,
    this.groupId,
    required this.recordJson,
    required this.requestJson,
    required this.devicePrompt,
    required this.defaultReformulation,
    required this.fallbackJson,
    required this.stage,
    required this.engine,
    required this.progress,
    required this.sent,
    required this.limitReached,
    this.error,
    this.resultJson,
    this.sessionId,
    required this.opened,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['task_type'] = Variable<String>(taskType);
    map['purpose'] = Variable<String>(purpose);
    if (!nullToAbsent || groupId != null) {
      map['group_id'] = Variable<String>(groupId);
    }
    map['record_json'] = Variable<String>(recordJson);
    map['request_json'] = Variable<String>(requestJson);
    map['device_prompt'] = Variable<String>(devicePrompt);
    map['default_reformulation'] = Variable<String>(defaultReformulation);
    map['fallback_json'] = Variable<String>(fallbackJson);
    map['stage'] = Variable<String>(stage);
    map['engine'] = Variable<String>(engine);
    map['progress'] = Variable<int>(progress);
    map['sent'] = Variable<bool>(sent);
    map['limit_reached'] = Variable<bool>(limitReached);
    if (!nullToAbsent || error != null) {
      map['error'] = Variable<String>(error);
    }
    if (!nullToAbsent || resultJson != null) {
      map['result_json'] = Variable<String>(resultJson);
    }
    if (!nullToAbsent || sessionId != null) {
      map['session_id'] = Variable<int>(sessionId);
    }
    map['opened'] = Variable<bool>(opened);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AnalysisEntriesCompanion toCompanion(bool nullToAbsent) {
    return AnalysisEntriesCompanion(
      id: Value(id),
      taskType: Value(taskType),
      purpose: Value(purpose),
      groupId: groupId == null && nullToAbsent
          ? const Value.absent()
          : Value(groupId),
      recordJson: Value(recordJson),
      requestJson: Value(requestJson),
      devicePrompt: Value(devicePrompt),
      defaultReformulation: Value(defaultReformulation),
      fallbackJson: Value(fallbackJson),
      stage: Value(stage),
      engine: Value(engine),
      progress: Value(progress),
      sent: Value(sent),
      limitReached: Value(limitReached),
      error: error == null && nullToAbsent
          ? const Value.absent()
          : Value(error),
      resultJson: resultJson == null && nullToAbsent
          ? const Value.absent()
          : Value(resultJson),
      sessionId: sessionId == null && nullToAbsent
          ? const Value.absent()
          : Value(sessionId),
      opened: Value(opened),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory AnalysisEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AnalysisEntry(
      id: serializer.fromJson<String>(json['id']),
      taskType: serializer.fromJson<String>(json['taskType']),
      purpose: serializer.fromJson<String>(json['purpose']),
      groupId: serializer.fromJson<String?>(json['groupId']),
      recordJson: serializer.fromJson<String>(json['recordJson']),
      requestJson: serializer.fromJson<String>(json['requestJson']),
      devicePrompt: serializer.fromJson<String>(json['devicePrompt']),
      defaultReformulation: serializer.fromJson<String>(
        json['defaultReformulation'],
      ),
      fallbackJson: serializer.fromJson<String>(json['fallbackJson']),
      stage: serializer.fromJson<String>(json['stage']),
      engine: serializer.fromJson<String>(json['engine']),
      progress: serializer.fromJson<int>(json['progress']),
      sent: serializer.fromJson<bool>(json['sent']),
      limitReached: serializer.fromJson<bool>(json['limitReached']),
      error: serializer.fromJson<String?>(json['error']),
      resultJson: serializer.fromJson<String?>(json['resultJson']),
      sessionId: serializer.fromJson<int?>(json['sessionId']),
      opened: serializer.fromJson<bool>(json['opened']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'taskType': serializer.toJson<String>(taskType),
      'purpose': serializer.toJson<String>(purpose),
      'groupId': serializer.toJson<String?>(groupId),
      'recordJson': serializer.toJson<String>(recordJson),
      'requestJson': serializer.toJson<String>(requestJson),
      'devicePrompt': serializer.toJson<String>(devicePrompt),
      'defaultReformulation': serializer.toJson<String>(defaultReformulation),
      'fallbackJson': serializer.toJson<String>(fallbackJson),
      'stage': serializer.toJson<String>(stage),
      'engine': serializer.toJson<String>(engine),
      'progress': serializer.toJson<int>(progress),
      'sent': serializer.toJson<bool>(sent),
      'limitReached': serializer.toJson<bool>(limitReached),
      'error': serializer.toJson<String?>(error),
      'resultJson': serializer.toJson<String?>(resultJson),
      'sessionId': serializer.toJson<int?>(sessionId),
      'opened': serializer.toJson<bool>(opened),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AnalysisEntry copyWith({
    String? id,
    String? taskType,
    String? purpose,
    Value<String?> groupId = const Value.absent(),
    String? recordJson,
    String? requestJson,
    String? devicePrompt,
    String? defaultReformulation,
    String? fallbackJson,
    String? stage,
    String? engine,
    int? progress,
    bool? sent,
    bool? limitReached,
    Value<String?> error = const Value.absent(),
    Value<String?> resultJson = const Value.absent(),
    Value<int?> sessionId = const Value.absent(),
    bool? opened,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => AnalysisEntry(
    id: id ?? this.id,
    taskType: taskType ?? this.taskType,
    purpose: purpose ?? this.purpose,
    groupId: groupId.present ? groupId.value : this.groupId,
    recordJson: recordJson ?? this.recordJson,
    requestJson: requestJson ?? this.requestJson,
    devicePrompt: devicePrompt ?? this.devicePrompt,
    defaultReformulation: defaultReformulation ?? this.defaultReformulation,
    fallbackJson: fallbackJson ?? this.fallbackJson,
    stage: stage ?? this.stage,
    engine: engine ?? this.engine,
    progress: progress ?? this.progress,
    sent: sent ?? this.sent,
    limitReached: limitReached ?? this.limitReached,
    error: error.present ? error.value : this.error,
    resultJson: resultJson.present ? resultJson.value : this.resultJson,
    sessionId: sessionId.present ? sessionId.value : this.sessionId,
    opened: opened ?? this.opened,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AnalysisEntry copyWithCompanion(AnalysisEntriesCompanion data) {
    return AnalysisEntry(
      id: data.id.present ? data.id.value : this.id,
      taskType: data.taskType.present ? data.taskType.value : this.taskType,
      purpose: data.purpose.present ? data.purpose.value : this.purpose,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      recordJson: data.recordJson.present
          ? data.recordJson.value
          : this.recordJson,
      requestJson: data.requestJson.present
          ? data.requestJson.value
          : this.requestJson,
      devicePrompt: data.devicePrompt.present
          ? data.devicePrompt.value
          : this.devicePrompt,
      defaultReformulation: data.defaultReformulation.present
          ? data.defaultReformulation.value
          : this.defaultReformulation,
      fallbackJson: data.fallbackJson.present
          ? data.fallbackJson.value
          : this.fallbackJson,
      stage: data.stage.present ? data.stage.value : this.stage,
      engine: data.engine.present ? data.engine.value : this.engine,
      progress: data.progress.present ? data.progress.value : this.progress,
      sent: data.sent.present ? data.sent.value : this.sent,
      limitReached: data.limitReached.present
          ? data.limitReached.value
          : this.limitReached,
      error: data.error.present ? data.error.value : this.error,
      resultJson: data.resultJson.present
          ? data.resultJson.value
          : this.resultJson,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      opened: data.opened.present ? data.opened.value : this.opened,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AnalysisEntry(')
          ..write('id: $id, ')
          ..write('taskType: $taskType, ')
          ..write('purpose: $purpose, ')
          ..write('groupId: $groupId, ')
          ..write('recordJson: $recordJson, ')
          ..write('requestJson: $requestJson, ')
          ..write('devicePrompt: $devicePrompt, ')
          ..write('defaultReformulation: $defaultReformulation, ')
          ..write('fallbackJson: $fallbackJson, ')
          ..write('stage: $stage, ')
          ..write('engine: $engine, ')
          ..write('progress: $progress, ')
          ..write('sent: $sent, ')
          ..write('limitReached: $limitReached, ')
          ..write('error: $error, ')
          ..write('resultJson: $resultJson, ')
          ..write('sessionId: $sessionId, ')
          ..write('opened: $opened, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    taskType,
    purpose,
    groupId,
    recordJson,
    requestJson,
    devicePrompt,
    defaultReformulation,
    fallbackJson,
    stage,
    engine,
    progress,
    sent,
    limitReached,
    error,
    resultJson,
    sessionId,
    opened,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnalysisEntry &&
          other.id == this.id &&
          other.taskType == this.taskType &&
          other.purpose == this.purpose &&
          other.groupId == this.groupId &&
          other.recordJson == this.recordJson &&
          other.requestJson == this.requestJson &&
          other.devicePrompt == this.devicePrompt &&
          other.defaultReformulation == this.defaultReformulation &&
          other.fallbackJson == this.fallbackJson &&
          other.stage == this.stage &&
          other.engine == this.engine &&
          other.progress == this.progress &&
          other.sent == this.sent &&
          other.limitReached == this.limitReached &&
          other.error == this.error &&
          other.resultJson == this.resultJson &&
          other.sessionId == this.sessionId &&
          other.opened == this.opened &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AnalysisEntriesCompanion extends UpdateCompanion<AnalysisEntry> {
  final Value<String> id;
  final Value<String> taskType;
  final Value<String> purpose;
  final Value<String?> groupId;
  final Value<String> recordJson;
  final Value<String> requestJson;
  final Value<String> devicePrompt;
  final Value<String> defaultReformulation;
  final Value<String> fallbackJson;
  final Value<String> stage;
  final Value<String> engine;
  final Value<int> progress;
  final Value<bool> sent;
  final Value<bool> limitReached;
  final Value<String?> error;
  final Value<String?> resultJson;
  final Value<int?> sessionId;
  final Value<bool> opened;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AnalysisEntriesCompanion({
    this.id = const Value.absent(),
    this.taskType = const Value.absent(),
    this.purpose = const Value.absent(),
    this.groupId = const Value.absent(),
    this.recordJson = const Value.absent(),
    this.requestJson = const Value.absent(),
    this.devicePrompt = const Value.absent(),
    this.defaultReformulation = const Value.absent(),
    this.fallbackJson = const Value.absent(),
    this.stage = const Value.absent(),
    this.engine = const Value.absent(),
    this.progress = const Value.absent(),
    this.sent = const Value.absent(),
    this.limitReached = const Value.absent(),
    this.error = const Value.absent(),
    this.resultJson = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.opened = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AnalysisEntriesCompanion.insert({
    required String id,
    required String taskType,
    required String purpose,
    this.groupId = const Value.absent(),
    required String recordJson,
    required String requestJson,
    required String devicePrompt,
    required String defaultReformulation,
    required String fallbackJson,
    required String stage,
    required String engine,
    this.progress = const Value.absent(),
    this.sent = const Value.absent(),
    this.limitReached = const Value.absent(),
    this.error = const Value.absent(),
    this.resultJson = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.opened = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       taskType = Value(taskType),
       purpose = Value(purpose),
       recordJson = Value(recordJson),
       requestJson = Value(requestJson),
       devicePrompt = Value(devicePrompt),
       defaultReformulation = Value(defaultReformulation),
       fallbackJson = Value(fallbackJson),
       stage = Value(stage),
       engine = Value(engine),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<AnalysisEntry> custom({
    Expression<String>? id,
    Expression<String>? taskType,
    Expression<String>? purpose,
    Expression<String>? groupId,
    Expression<String>? recordJson,
    Expression<String>? requestJson,
    Expression<String>? devicePrompt,
    Expression<String>? defaultReformulation,
    Expression<String>? fallbackJson,
    Expression<String>? stage,
    Expression<String>? engine,
    Expression<int>? progress,
    Expression<bool>? sent,
    Expression<bool>? limitReached,
    Expression<String>? error,
    Expression<String>? resultJson,
    Expression<int>? sessionId,
    Expression<bool>? opened,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (taskType != null) 'task_type': taskType,
      if (purpose != null) 'purpose': purpose,
      if (groupId != null) 'group_id': groupId,
      if (recordJson != null) 'record_json': recordJson,
      if (requestJson != null) 'request_json': requestJson,
      if (devicePrompt != null) 'device_prompt': devicePrompt,
      if (defaultReformulation != null)
        'default_reformulation': defaultReformulation,
      if (fallbackJson != null) 'fallback_json': fallbackJson,
      if (stage != null) 'stage': stage,
      if (engine != null) 'engine': engine,
      if (progress != null) 'progress': progress,
      if (sent != null) 'sent': sent,
      if (limitReached != null) 'limit_reached': limitReached,
      if (error != null) 'error': error,
      if (resultJson != null) 'result_json': resultJson,
      if (sessionId != null) 'session_id': sessionId,
      if (opened != null) 'opened': opened,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AnalysisEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? taskType,
    Value<String>? purpose,
    Value<String?>? groupId,
    Value<String>? recordJson,
    Value<String>? requestJson,
    Value<String>? devicePrompt,
    Value<String>? defaultReformulation,
    Value<String>? fallbackJson,
    Value<String>? stage,
    Value<String>? engine,
    Value<int>? progress,
    Value<bool>? sent,
    Value<bool>? limitReached,
    Value<String?>? error,
    Value<String?>? resultJson,
    Value<int?>? sessionId,
    Value<bool>? opened,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AnalysisEntriesCompanion(
      id: id ?? this.id,
      taskType: taskType ?? this.taskType,
      purpose: purpose ?? this.purpose,
      groupId: groupId ?? this.groupId,
      recordJson: recordJson ?? this.recordJson,
      requestJson: requestJson ?? this.requestJson,
      devicePrompt: devicePrompt ?? this.devicePrompt,
      defaultReformulation: defaultReformulation ?? this.defaultReformulation,
      fallbackJson: fallbackJson ?? this.fallbackJson,
      stage: stage ?? this.stage,
      engine: engine ?? this.engine,
      progress: progress ?? this.progress,
      sent: sent ?? this.sent,
      limitReached: limitReached ?? this.limitReached,
      error: error ?? this.error,
      resultJson: resultJson ?? this.resultJson,
      sessionId: sessionId ?? this.sessionId,
      opened: opened ?? this.opened,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (taskType.present) {
      map['task_type'] = Variable<String>(taskType.value);
    }
    if (purpose.present) {
      map['purpose'] = Variable<String>(purpose.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (recordJson.present) {
      map['record_json'] = Variable<String>(recordJson.value);
    }
    if (requestJson.present) {
      map['request_json'] = Variable<String>(requestJson.value);
    }
    if (devicePrompt.present) {
      map['device_prompt'] = Variable<String>(devicePrompt.value);
    }
    if (defaultReformulation.present) {
      map['default_reformulation'] = Variable<String>(
        defaultReformulation.value,
      );
    }
    if (fallbackJson.present) {
      map['fallback_json'] = Variable<String>(fallbackJson.value);
    }
    if (stage.present) {
      map['stage'] = Variable<String>(stage.value);
    }
    if (engine.present) {
      map['engine'] = Variable<String>(engine.value);
    }
    if (progress.present) {
      map['progress'] = Variable<int>(progress.value);
    }
    if (sent.present) {
      map['sent'] = Variable<bool>(sent.value);
    }
    if (limitReached.present) {
      map['limit_reached'] = Variable<bool>(limitReached.value);
    }
    if (error.present) {
      map['error'] = Variable<String>(error.value);
    }
    if (resultJson.present) {
      map['result_json'] = Variable<String>(resultJson.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<int>(sessionId.value);
    }
    if (opened.present) {
      map['opened'] = Variable<bool>(opened.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnalysisEntriesCompanion(')
          ..write('id: $id, ')
          ..write('taskType: $taskType, ')
          ..write('purpose: $purpose, ')
          ..write('groupId: $groupId, ')
          ..write('recordJson: $recordJson, ')
          ..write('requestJson: $requestJson, ')
          ..write('devicePrompt: $devicePrompt, ')
          ..write('defaultReformulation: $defaultReformulation, ')
          ..write('fallbackJson: $fallbackJson, ')
          ..write('stage: $stage, ')
          ..write('engine: $engine, ')
          ..write('progress: $progress, ')
          ..write('sent: $sent, ')
          ..write('limitReached: $limitReached, ')
          ..write('error: $error, ')
          ..write('resultJson: $resultJson, ')
          ..write('sessionId: $sessionId, ')
          ..write('opened: $opened, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AnalysisGroupsTable extends AnalysisGroups
    with TableInfo<$AnalysisGroupsTable, AnalysisGroup> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnalysisGroupsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finalizedMeta = const VerificationMeta(
    'finalized',
  );
  @override
  late final GeneratedColumn<bool> finalized = GeneratedColumn<bool>(
    'finalized',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("finalized" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kind,
    payloadJson,
    finalized,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'analysis_groups';
  @override
  VerificationContext validateIntegrity(
    Insertable<AnalysisGroup> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('finalized')) {
      context.handle(
        _finalizedMeta,
        finalized.isAcceptableOrUnknown(data['finalized']!, _finalizedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AnalysisGroup map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AnalysisGroup(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      finalized: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}finalized'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AnalysisGroupsTable createAlias(String alias) {
    return $AnalysisGroupsTable(attachedDatabase, alias);
  }
}

class AnalysisGroup extends DataClass implements Insertable<AnalysisGroup> {
  final String id;

  /// diagnostic or section.
  final String kind;
  final String payloadJson;
  final bool finalized;
  final DateTime createdAt;
  const AnalysisGroup({
    required this.id,
    required this.kind,
    required this.payloadJson,
    required this.finalized,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['kind'] = Variable<String>(kind);
    map['payload_json'] = Variable<String>(payloadJson);
    map['finalized'] = Variable<bool>(finalized);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AnalysisGroupsCompanion toCompanion(bool nullToAbsent) {
    return AnalysisGroupsCompanion(
      id: Value(id),
      kind: Value(kind),
      payloadJson: Value(payloadJson),
      finalized: Value(finalized),
      createdAt: Value(createdAt),
    );
  }

  factory AnalysisGroup.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AnalysisGroup(
      id: serializer.fromJson<String>(json['id']),
      kind: serializer.fromJson<String>(json['kind']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      finalized: serializer.fromJson<bool>(json['finalized']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kind': serializer.toJson<String>(kind),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'finalized': serializer.toJson<bool>(finalized),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AnalysisGroup copyWith({
    String? id,
    String? kind,
    String? payloadJson,
    bool? finalized,
    DateTime? createdAt,
  }) => AnalysisGroup(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    payloadJson: payloadJson ?? this.payloadJson,
    finalized: finalized ?? this.finalized,
    createdAt: createdAt ?? this.createdAt,
  );
  AnalysisGroup copyWithCompanion(AnalysisGroupsCompanion data) {
    return AnalysisGroup(
      id: data.id.present ? data.id.value : this.id,
      kind: data.kind.present ? data.kind.value : this.kind,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      finalized: data.finalized.present ? data.finalized.value : this.finalized,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AnalysisGroup(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('finalized: $finalized, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, kind, payloadJson, finalized, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnalysisGroup &&
          other.id == this.id &&
          other.kind == this.kind &&
          other.payloadJson == this.payloadJson &&
          other.finalized == this.finalized &&
          other.createdAt == this.createdAt);
}

class AnalysisGroupsCompanion extends UpdateCompanion<AnalysisGroup> {
  final Value<String> id;
  final Value<String> kind;
  final Value<String> payloadJson;
  final Value<bool> finalized;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AnalysisGroupsCompanion({
    this.id = const Value.absent(),
    this.kind = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.finalized = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AnalysisGroupsCompanion.insert({
    required String id,
    required String kind,
    required String payloadJson,
    this.finalized = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kind = Value(kind),
       payloadJson = Value(payloadJson),
       createdAt = Value(createdAt);
  static Insertable<AnalysisGroup> custom({
    Expression<String>? id,
    Expression<String>? kind,
    Expression<String>? payloadJson,
    Expression<bool>? finalized,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kind != null) 'kind': kind,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (finalized != null) 'finalized': finalized,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AnalysisGroupsCompanion copyWith({
    Value<String>? id,
    Value<String>? kind,
    Value<String>? payloadJson,
    Value<bool>? finalized,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return AnalysisGroupsCompanion(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      payloadJson: payloadJson ?? this.payloadJson,
      finalized: finalized ?? this.finalized,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (finalized.present) {
      map['finalized'] = Variable<bool>(finalized.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnalysisGroupsCompanion(')
          ..write('id: $id, ')
          ..write('kind: $kind, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('finalized: $finalized, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SessionEntriesTable sessionEntries = $SessionEntriesTable(this);
  late final $SkillLevelsTable skillLevels = $SkillLevelsTable(this);
  late final $PlanDaysTable planDays = $PlanDaysTable(this);
  late final $DiagnosticEntriesTable diagnosticEntries =
      $DiagnosticEntriesTable(this);
  late final $RemoteContentItemsTable remoteContentItems =
      $RemoteContentItemsTable(this);
  late final $CoursesTable courses = $CoursesTable(this);
  late final $AppNotificationsTable appNotifications = $AppNotificationsTable(
    this,
  );
  late final $SyncMetaTable syncMeta = $SyncMetaTable(this);
  late final $AnalysisEntriesTable analysisEntries = $AnalysisEntriesTable(
    this,
  );
  late final $AnalysisGroupsTable analysisGroups = $AnalysisGroupsTable(this);
  late final Index sessionUuid = Index(
    'session_uuid',
    'CREATE UNIQUE INDEX session_uuid ON session_entries (uuid)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sessionEntries,
    skillLevels,
    planDays,
    diagnosticEntries,
    remoteContentItems,
    courses,
    appNotifications,
    syncMeta,
    analysisEntries,
    analysisGroups,
    sessionUuid,
  ];
}

typedef $$SessionEntriesTableCreateCompanionBuilder =
    SessionEntriesCompanion Function({
      Value<int> id,
      Value<String> uuid,
      required String skill,
      required String taskType,
      required String title,
      Value<String> contentIds,
      required int level,
      required double band,
      required double points,
      required double maxPoints,
      Value<String> blockers,
      Value<String?> feedbackJson,
      Value<bool> isDiagnostic,
      required DateTime createdAt,
      Value<DateTime?> syncedAt,
    });
typedef $$SessionEntriesTableUpdateCompanionBuilder =
    SessionEntriesCompanion Function({
      Value<int> id,
      Value<String> uuid,
      Value<String> skill,
      Value<String> taskType,
      Value<String> title,
      Value<String> contentIds,
      Value<int> level,
      Value<double> band,
      Value<double> points,
      Value<double> maxPoints,
      Value<String> blockers,
      Value<String?> feedbackJson,
      Value<bool> isDiagnostic,
      Value<DateTime> createdAt,
      Value<DateTime?> syncedAt,
    });

class $$SessionEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SessionEntriesTable> {
  $$SessionEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skill => $composableBuilder(
    column: $table.skill,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taskType => $composableBuilder(
    column: $table.taskType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentIds => $composableBuilder(
    column: $table.contentIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get band => $composableBuilder(
    column: $table.band,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get points => $composableBuilder(
    column: $table.points,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maxPoints => $composableBuilder(
    column: $table.maxPoints,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get blockers => $composableBuilder(
    column: $table.blockers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get feedbackJson => $composableBuilder(
    column: $table.feedbackJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDiagnostic => $composableBuilder(
    column: $table.isDiagnostic,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SessionEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionEntriesTable> {
  $$SessionEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skill => $composableBuilder(
    column: $table.skill,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taskType => $composableBuilder(
    column: $table.taskType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentIds => $composableBuilder(
    column: $table.contentIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get band => $composableBuilder(
    column: $table.band,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get points => $composableBuilder(
    column: $table.points,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maxPoints => $composableBuilder(
    column: $table.maxPoints,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get blockers => $composableBuilder(
    column: $table.blockers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get feedbackJson => $composableBuilder(
    column: $table.feedbackJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDiagnostic => $composableBuilder(
    column: $table.isDiagnostic,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SessionEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionEntriesTable> {
  $$SessionEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get skill =>
      $composableBuilder(column: $table.skill, builder: (column) => column);

  GeneratedColumn<String> get taskType =>
      $composableBuilder(column: $table.taskType, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get contentIds => $composableBuilder(
    column: $table.contentIds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<double> get band =>
      $composableBuilder(column: $table.band, builder: (column) => column);

  GeneratedColumn<double> get points =>
      $composableBuilder(column: $table.points, builder: (column) => column);

  GeneratedColumn<double> get maxPoints =>
      $composableBuilder(column: $table.maxPoints, builder: (column) => column);

  GeneratedColumn<String> get blockers =>
      $composableBuilder(column: $table.blockers, builder: (column) => column);

  GeneratedColumn<String> get feedbackJson => $composableBuilder(
    column: $table.feedbackJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDiagnostic => $composableBuilder(
    column: $table.isDiagnostic,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);
}

class $$SessionEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionEntriesTable,
          SessionEntry,
          $$SessionEntriesTableFilterComposer,
          $$SessionEntriesTableOrderingComposer,
          $$SessionEntriesTableAnnotationComposer,
          $$SessionEntriesTableCreateCompanionBuilder,
          $$SessionEntriesTableUpdateCompanionBuilder,
          (
            SessionEntry,
            BaseReferences<_$AppDatabase, $SessionEntriesTable, SessionEntry>,
          ),
          SessionEntry,
          PrefetchHooks Function()
        > {
  $$SessionEntriesTableTableManager(
    _$AppDatabase db,
    $SessionEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<String> skill = const Value.absent(),
                Value<String> taskType = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> contentIds = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<double> band = const Value.absent(),
                Value<double> points = const Value.absent(),
                Value<double> maxPoints = const Value.absent(),
                Value<String> blockers = const Value.absent(),
                Value<String?> feedbackJson = const Value.absent(),
                Value<bool> isDiagnostic = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
              }) => SessionEntriesCompanion(
                id: id,
                uuid: uuid,
                skill: skill,
                taskType: taskType,
                title: title,
                contentIds: contentIds,
                level: level,
                band: band,
                points: points,
                maxPoints: maxPoints,
                blockers: blockers,
                feedbackJson: feedbackJson,
                isDiagnostic: isDiagnostic,
                createdAt: createdAt,
                syncedAt: syncedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                required String skill,
                required String taskType,
                required String title,
                Value<String> contentIds = const Value.absent(),
                required int level,
                required double band,
                required double points,
                required double maxPoints,
                Value<String> blockers = const Value.absent(),
                Value<String?> feedbackJson = const Value.absent(),
                Value<bool> isDiagnostic = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> syncedAt = const Value.absent(),
              }) => SessionEntriesCompanion.insert(
                id: id,
                uuid: uuid,
                skill: skill,
                taskType: taskType,
                title: title,
                contentIds: contentIds,
                level: level,
                band: band,
                points: points,
                maxPoints: maxPoints,
                blockers: blockers,
                feedbackJson: feedbackJson,
                isDiagnostic: isDiagnostic,
                createdAt: createdAt,
                syncedAt: syncedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SessionEntriesTable, SessionEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SessionEntriesTable,
                    SessionEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SessionEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionEntriesTable,
      SessionEntry,
      $$SessionEntriesTableFilterComposer,
      $$SessionEntriesTableOrderingComposer,
      $$SessionEntriesTableAnnotationComposer,
      $$SessionEntriesTableCreateCompanionBuilder,
      $$SessionEntriesTableUpdateCompanionBuilder,
      (
        SessionEntry,
        BaseReferences<_$AppDatabase, $SessionEntriesTable, SessionEntry>,
      ),
      SessionEntry,
      PrefetchHooks Function()
    >;
typedef $$SkillLevelsTableCreateCompanionBuilder =
    SkillLevelsCompanion Function({
      required String skill,
      required int level,
      Value<DateTime?> updatedAt,
      Value<bool> dirty,
      Value<int> rowid,
    });
typedef $$SkillLevelsTableUpdateCompanionBuilder =
    SkillLevelsCompanion Function({
      Value<String> skill,
      Value<int> level,
      Value<DateTime?> updatedAt,
      Value<bool> dirty,
      Value<int> rowid,
    });

class $$SkillLevelsTableFilterComposer
    extends Composer<_$AppDatabase, $SkillLevelsTable> {
  $$SkillLevelsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get skill => $composableBuilder(
    column: $table.skill,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SkillLevelsTableOrderingComposer
    extends Composer<_$AppDatabase, $SkillLevelsTable> {
  $$SkillLevelsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get skill => $composableBuilder(
    column: $table.skill,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SkillLevelsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SkillLevelsTable> {
  $$SkillLevelsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get skill =>
      $composableBuilder(column: $table.skill, builder: (column) => column);

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);
}

class $$SkillLevelsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SkillLevelsTable,
          SkillLevel,
          $$SkillLevelsTableFilterComposer,
          $$SkillLevelsTableOrderingComposer,
          $$SkillLevelsTableAnnotationComposer,
          $$SkillLevelsTableCreateCompanionBuilder,
          $$SkillLevelsTableUpdateCompanionBuilder,
          (
            SkillLevel,
            BaseReferences<_$AppDatabase, $SkillLevelsTable, SkillLevel>,
          ),
          SkillLevel,
          PrefetchHooks Function()
        > {
  $$SkillLevelsTableTableManager(_$AppDatabase db, $SkillLevelsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SkillLevelsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SkillLevelsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SkillLevelsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> skill = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SkillLevelsCompanion(
                skill: skill,
                level: level,
                updatedAt: updatedAt,
                dirty: dirty,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String skill,
                required int level,
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SkillLevelsCompanion.insert(
                skill: skill,
                level: level,
                updatedAt: updatedAt,
                dirty: dirty,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SkillLevelsTable, SkillLevel>(table),
                  BaseReferences<_$AppDatabase, $SkillLevelsTable, SkillLevel>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SkillLevelsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SkillLevelsTable,
      SkillLevel,
      $$SkillLevelsTableFilterComposer,
      $$SkillLevelsTableOrderingComposer,
      $$SkillLevelsTableAnnotationComposer,
      $$SkillLevelsTableCreateCompanionBuilder,
      $$SkillLevelsTableUpdateCompanionBuilder,
      (
        SkillLevel,
        BaseReferences<_$AppDatabase, $SkillLevelsTable, SkillLevel>,
      ),
      SkillLevel,
      PrefetchHooks Function()
    >;
typedef $$PlanDaysTableCreateCompanionBuilder = PlanDaysCompanion Function({
  Value<int> day,
  required String skill,
  required String focus,
  Value<String?> blocker,
  Value<bool> done,
  Value<DateTime?> updatedAt,
  Value<bool> dirty,
});
typedef $$PlanDaysTableUpdateCompanionBuilder = PlanDaysCompanion Function({
  Value<int> day,
  Value<String> skill,
  Value<String> focus,
  Value<String?> blocker,
  Value<bool> done,
  Value<DateTime?> updatedAt,
  Value<bool> dirty,
});

class $$PlanDaysTableFilterComposer
    extends Composer<_$AppDatabase, $PlanDaysTable> {
  $$PlanDaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skill => $composableBuilder(
    column: $table.skill,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get focus => $composableBuilder(
    column: $table.focus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get blocker => $composableBuilder(
    column: $table.blocker,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get done => $composableBuilder(
    column: $table.done,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlanDaysTableOrderingComposer
    extends Composer<_$AppDatabase, $PlanDaysTable> {
  $$PlanDaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skill => $composableBuilder(
    column: $table.skill,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get focus => $composableBuilder(
    column: $table.focus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get blocker => $composableBuilder(
    column: $table.blocker,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get done => $composableBuilder(
    column: $table.done,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get dirty => $composableBuilder(
    column: $table.dirty,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlanDaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlanDaysTable> {
  $$PlanDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<String> get skill =>
      $composableBuilder(column: $table.skill, builder: (column) => column);

  GeneratedColumn<String> get focus =>
      $composableBuilder(column: $table.focus, builder: (column) => column);

  GeneratedColumn<String> get blocker =>
      $composableBuilder(column: $table.blocker, builder: (column) => column);

  GeneratedColumn<bool> get done =>
      $composableBuilder(column: $table.done, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);
}

class $$PlanDaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlanDaysTable,
          PlanDay,
          $$PlanDaysTableFilterComposer,
          $$PlanDaysTableOrderingComposer,
          $$PlanDaysTableAnnotationComposer,
          $$PlanDaysTableCreateCompanionBuilder,
          $$PlanDaysTableUpdateCompanionBuilder,
          (PlanDay, BaseReferences<_$AppDatabase, $PlanDaysTable, PlanDay>),
          PlanDay,
          PrefetchHooks Function()
        > {
  $$PlanDaysTableTableManager(_$AppDatabase db, $PlanDaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlanDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlanDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlanDaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> day = const Value.absent(),
                Value<String> skill = const Value.absent(),
                Value<String> focus = const Value.absent(),
                Value<String?> blocker = const Value.absent(),
                Value<bool> done = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
              }) => PlanDaysCompanion(
                day: day,
                skill: skill,
                focus: focus,
                blocker: blocker,
                done: done,
                updatedAt: updatedAt,
                dirty: dirty,
              ),
          createCompanionCallback:
              ({
                Value<int> day = const Value.absent(),
                required String skill,
                required String focus,
                Value<String?> blocker = const Value.absent(),
                Value<bool> done = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<bool> dirty = const Value.absent(),
              }) => PlanDaysCompanion.insert(
                day: day,
                skill: skill,
                focus: focus,
                blocker: blocker,
                done: done,
                updatedAt: updatedAt,
                dirty: dirty,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlanDaysTable, PlanDay>(table),
                  BaseReferences<_$AppDatabase, $PlanDaysTable, PlanDay>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlanDaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlanDaysTable,
      PlanDay,
      $$PlanDaysTableFilterComposer,
      $$PlanDaysTableOrderingComposer,
      $$PlanDaysTableAnnotationComposer,
      $$PlanDaysTableCreateCompanionBuilder,
      $$PlanDaysTableUpdateCompanionBuilder,
      (PlanDay, BaseReferences<_$AppDatabase, $PlanDaysTable, PlanDay>),
      PlanDay,
      PrefetchHooks Function()
    >;
typedef $$DiagnosticEntriesTableCreateCompanionBuilder =
    DiagnosticEntriesCompanion Function({
      required String uuid,
      required String bandsJson,
      required double overallBand,
      required int score120,
      Value<String> blockers,
      required DateTime createdAt,
      Value<DateTime?> syncedAt,
      Value<int> rowid,
    });
typedef $$DiagnosticEntriesTableUpdateCompanionBuilder =
    DiagnosticEntriesCompanion Function({
      Value<String> uuid,
      Value<String> bandsJson,
      Value<double> overallBand,
      Value<int> score120,
      Value<String> blockers,
      Value<DateTime> createdAt,
      Value<DateTime?> syncedAt,
      Value<int> rowid,
    });

class $$DiagnosticEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $DiagnosticEntriesTable> {
  $$DiagnosticEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bandsJson => $composableBuilder(
    column: $table.bandsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get overallBand => $composableBuilder(
    column: $table.overallBand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get score120 => $composableBuilder(
    column: $table.score120,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get blockers => $composableBuilder(
    column: $table.blockers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DiagnosticEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $DiagnosticEntriesTable> {
  $$DiagnosticEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bandsJson => $composableBuilder(
    column: $table.bandsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get overallBand => $composableBuilder(
    column: $table.overallBand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get score120 => $composableBuilder(
    column: $table.score120,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get blockers => $composableBuilder(
    column: $table.blockers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DiagnosticEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DiagnosticEntriesTable> {
  $$DiagnosticEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get bandsJson =>
      $composableBuilder(column: $table.bandsJson, builder: (column) => column);

  GeneratedColumn<double> get overallBand => $composableBuilder(
    column: $table.overallBand,
    builder: (column) => column,
  );

  GeneratedColumn<int> get score120 =>
      $composableBuilder(column: $table.score120, builder: (column) => column);

  GeneratedColumn<String> get blockers =>
      $composableBuilder(column: $table.blockers, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);
}

class $$DiagnosticEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DiagnosticEntriesTable,
          DiagnosticEntry,
          $$DiagnosticEntriesTableFilterComposer,
          $$DiagnosticEntriesTableOrderingComposer,
          $$DiagnosticEntriesTableAnnotationComposer,
          $$DiagnosticEntriesTableCreateCompanionBuilder,
          $$DiagnosticEntriesTableUpdateCompanionBuilder,
          (
            DiagnosticEntry,
            BaseReferences<
              _$AppDatabase,
              $DiagnosticEntriesTable,
              DiagnosticEntry
            >,
          ),
          DiagnosticEntry,
          PrefetchHooks Function()
        > {
  $$DiagnosticEntriesTableTableManager(
    _$AppDatabase db,
    $DiagnosticEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiagnosticEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DiagnosticEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DiagnosticEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> bandsJson = const Value.absent(),
                Value<double> overallBand = const Value.absent(),
                Value<int> score120 = const Value.absent(),
                Value<String> blockers = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiagnosticEntriesCompanion(
                uuid: uuid,
                bandsJson: bandsJson,
                overallBand: overallBand,
                score120: score120,
                blockers: blockers,
                createdAt: createdAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String bandsJson,
                required double overallBand,
                required int score120,
                Value<String> blockers = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiagnosticEntriesCompanion.insert(
                uuid: uuid,
                bandsJson: bandsJson,
                overallBand: overallBand,
                score120: score120,
                blockers: blockers,
                createdAt: createdAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DiagnosticEntriesTable, DiagnosticEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DiagnosticEntriesTable,
                    DiagnosticEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DiagnosticEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DiagnosticEntriesTable,
      DiagnosticEntry,
      $$DiagnosticEntriesTableFilterComposer,
      $$DiagnosticEntriesTableOrderingComposer,
      $$DiagnosticEntriesTableAnnotationComposer,
      $$DiagnosticEntriesTableCreateCompanionBuilder,
      $$DiagnosticEntriesTableUpdateCompanionBuilder,
      (
        DiagnosticEntry,
        BaseReferences<_$AppDatabase, $DiagnosticEntriesTable, DiagnosticEntry>,
      ),
      DiagnosticEntry,
      PrefetchHooks Function()
    >;
typedef $$RemoteContentItemsTableCreateCompanionBuilder =
    RemoteContentItemsCompanion Function({
      required String id,
      required String kind,
      required int level,
      Value<bool> isPremium,
      Value<String> payloadJson,
      Value<bool> retired,
      Value<int> rowid,
    });
typedef $$RemoteContentItemsTableUpdateCompanionBuilder =
    RemoteContentItemsCompanion Function({
      Value<String> id,
      Value<String> kind,
      Value<int> level,
      Value<bool> isPremium,
      Value<String> payloadJson,
      Value<bool> retired,
      Value<int> rowid,
    });

class $$RemoteContentItemsTableFilterComposer
    extends Composer<_$AppDatabase, $RemoteContentItemsTable> {
  $$RemoteContentItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPremium => $composableBuilder(
    column: $table.isPremium,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RemoteContentItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $RemoteContentItemsTable> {
  $$RemoteContentItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPremium => $composableBuilder(
    column: $table.isPremium,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RemoteContentItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RemoteContentItemsTable> {
  $$RemoteContentItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<bool> get isPremium =>
      $composableBuilder(column: $table.isPremium, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);
}

class $$RemoteContentItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RemoteContentItemsTable,
          RemoteContentItem,
          $$RemoteContentItemsTableFilterComposer,
          $$RemoteContentItemsTableOrderingComposer,
          $$RemoteContentItemsTableAnnotationComposer,
          $$RemoteContentItemsTableCreateCompanionBuilder,
          $$RemoteContentItemsTableUpdateCompanionBuilder,
          (
            RemoteContentItem,
            BaseReferences<
              _$AppDatabase,
              $RemoteContentItemsTable,
              RemoteContentItem
            >,
          ),
          RemoteContentItem,
          PrefetchHooks Function()
        > {
  $$RemoteContentItemsTableTableManager(
    _$AppDatabase db,
    $RemoteContentItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RemoteContentItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RemoteContentItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RemoteContentItemsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<bool> isPremium = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RemoteContentItemsCompanion(
                id: id,
                kind: kind,
                level: level,
                isPremium: isPremium,
                payloadJson: payloadJson,
                retired: retired,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String kind,
                required int level,
                Value<bool> isPremium = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RemoteContentItemsCompanion.insert(
                id: id,
                kind: kind,
                level: level,
                isPremium: isPremium,
                payloadJson: payloadJson,
                retired: retired,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RemoteContentItemsTable, RemoteContentItem>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $RemoteContentItemsTable,
                    RemoteContentItem
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RemoteContentItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RemoteContentItemsTable,
      RemoteContentItem,
      $$RemoteContentItemsTableFilterComposer,
      $$RemoteContentItemsTableOrderingComposer,
      $$RemoteContentItemsTableAnnotationComposer,
      $$RemoteContentItemsTableCreateCompanionBuilder,
      $$RemoteContentItemsTableUpdateCompanionBuilder,
      (
        RemoteContentItem,
        BaseReferences<
          _$AppDatabase,
          $RemoteContentItemsTable,
          RemoteContentItem
        >,
      ),
      RemoteContentItem,
      PrefetchHooks Function()
    >;
typedef $$CoursesTableCreateCompanionBuilder = CoursesCompanion Function({
  required String id,
  Value<String?> skill,
  Value<int?> level,
  Value<String> locale,
  required String title,
  Value<String> summary,
  required String body,
  Value<int> position,
  Value<bool> isPremium,
  Value<bool> retired,
  Value<int> rowid,
});
typedef $$CoursesTableUpdateCompanionBuilder = CoursesCompanion Function({
  Value<String> id,
  Value<String?> skill,
  Value<int?> level,
  Value<String> locale,
  Value<String> title,
  Value<String> summary,
  Value<String> body,
  Value<int> position,
  Value<bool> isPremium,
  Value<bool> retired,
  Value<int> rowid,
});

class $$CoursesTableFilterComposer
    extends Composer<_$AppDatabase, $CoursesTable> {
  $$CoursesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skill => $composableBuilder(
    column: $table.skill,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get locale => $composableBuilder(
    column: $table.locale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPremium => $composableBuilder(
    column: $table.isPremium,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CoursesTableOrderingComposer
    extends Composer<_$AppDatabase, $CoursesTable> {
  $$CoursesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skill => $composableBuilder(
    column: $table.skill,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locale => $composableBuilder(
    column: $table.locale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPremium => $composableBuilder(
    column: $table.isPremium,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retired => $composableBuilder(
    column: $table.retired,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CoursesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CoursesTable> {
  $$CoursesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get skill =>
      $composableBuilder(column: $table.skill, builder: (column) => column);

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<String> get locale =>
      $composableBuilder(column: $table.locale, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<bool> get isPremium =>
      $composableBuilder(column: $table.isPremium, builder: (column) => column);

  GeneratedColumn<bool> get retired =>
      $composableBuilder(column: $table.retired, builder: (column) => column);
}

class $$CoursesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CoursesTable,
          CourseRow,
          $$CoursesTableFilterComposer,
          $$CoursesTableOrderingComposer,
          $$CoursesTableAnnotationComposer,
          $$CoursesTableCreateCompanionBuilder,
          $$CoursesTableUpdateCompanionBuilder,
          (CourseRow, BaseReferences<_$AppDatabase, $CoursesTable, CourseRow>),
          CourseRow,
          PrefetchHooks Function()
        > {
  $$CoursesTableTableManager(_$AppDatabase db, $CoursesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CoursesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CoursesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CoursesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> skill = const Value.absent(),
                Value<int?> level = const Value.absent(),
                Value<String> locale = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<bool> isPremium = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CoursesCompanion(
                id: id,
                skill: skill,
                level: level,
                locale: locale,
                title: title,
                summary: summary,
                body: body,
                position: position,
                isPremium: isPremium,
                retired: retired,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> skill = const Value.absent(),
                Value<int?> level = const Value.absent(),
                Value<String> locale = const Value.absent(),
                required String title,
                Value<String> summary = const Value.absent(),
                required String body,
                Value<int> position = const Value.absent(),
                Value<bool> isPremium = const Value.absent(),
                Value<bool> retired = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CoursesCompanion.insert(
                id: id,
                skill: skill,
                level: level,
                locale: locale,
                title: title,
                summary: summary,
                body: body,
                position: position,
                isPremium: isPremium,
                retired: retired,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CoursesTable, CourseRow>(table),
                  BaseReferences<_$AppDatabase, $CoursesTable, CourseRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CoursesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CoursesTable,
      CourseRow,
      $$CoursesTableFilterComposer,
      $$CoursesTableOrderingComposer,
      $$CoursesTableAnnotationComposer,
      $$CoursesTableCreateCompanionBuilder,
      $$CoursesTableUpdateCompanionBuilder,
      (CourseRow, BaseReferences<_$AppDatabase, $CoursesTable, CourseRow>),
      CourseRow,
      PrefetchHooks Function()
    >;
typedef $$AppNotificationsTableCreateCompanionBuilder =
    AppNotificationsCompanion Function({
      Value<int> id,
      required String kind,
      required String title,
      required String body,
      Value<String> dataJson,
      required DateTime createdAt,
      Value<bool> read,
    });
typedef $$AppNotificationsTableUpdateCompanionBuilder =
    AppNotificationsCompanion Function({
      Value<int> id,
      Value<String> kind,
      Value<String> title,
      Value<String> body,
      Value<String> dataJson,
      Value<DateTime> createdAt,
      Value<bool> read,
    });

class $$AppNotificationsTableFilterComposer
    extends Composer<_$AppDatabase, $AppNotificationsTable> {
  $$AppNotificationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dataJson => $composableBuilder(
    column: $table.dataJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get read => $composableBuilder(
    column: $table.read,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppNotificationsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppNotificationsTable> {
  $$AppNotificationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dataJson => $composableBuilder(
    column: $table.dataJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get read => $composableBuilder(
    column: $table.read,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppNotificationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppNotificationsTable> {
  $$AppNotificationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get dataJson =>
      $composableBuilder(column: $table.dataJson, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get read =>
      $composableBuilder(column: $table.read, builder: (column) => column);
}

class $$AppNotificationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppNotificationsTable,
          AppNotification,
          $$AppNotificationsTableFilterComposer,
          $$AppNotificationsTableOrderingComposer,
          $$AppNotificationsTableAnnotationComposer,
          $$AppNotificationsTableCreateCompanionBuilder,
          $$AppNotificationsTableUpdateCompanionBuilder,
          (
            AppNotification,
            BaseReferences<
              _$AppDatabase,
              $AppNotificationsTable,
              AppNotification
            >,
          ),
          AppNotification,
          PrefetchHooks Function()
        > {
  $$AppNotificationsTableTableManager(
    _$AppDatabase db,
    $AppNotificationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppNotificationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppNotificationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppNotificationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String> dataJson = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> read = const Value.absent(),
              }) => AppNotificationsCompanion(
                id: id,
                kind: kind,
                title: title,
                body: body,
                dataJson: dataJson,
                createdAt: createdAt,
                read: read,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String kind,
                required String title,
                required String body,
                Value<String> dataJson = const Value.absent(),
                required DateTime createdAt,
                Value<bool> read = const Value.absent(),
              }) => AppNotificationsCompanion.insert(
                id: id,
                kind: kind,
                title: title,
                body: body,
                dataJson: dataJson,
                createdAt: createdAt,
                read: read,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppNotificationsTable, AppNotification>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AppNotificationsTable,
                    AppNotification
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppNotificationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppNotificationsTable,
      AppNotification,
      $$AppNotificationsTableFilterComposer,
      $$AppNotificationsTableOrderingComposer,
      $$AppNotificationsTableAnnotationComposer,
      $$AppNotificationsTableCreateCompanionBuilder,
      $$AppNotificationsTableUpdateCompanionBuilder,
      (
        AppNotification,
        BaseReferences<_$AppDatabase, $AppNotificationsTable, AppNotification>,
      ),
      AppNotification,
      PrefetchHooks Function()
    >;
typedef $$SyncMetaTableCreateCompanionBuilder = SyncMetaCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$SyncMetaTableUpdateCompanionBuilder = SyncMetaCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$SyncMetaTableFilterComposer
    extends Composer<_$AppDatabase, $SyncMetaTable> {
  $$SyncMetaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncMetaTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncMetaTable> {
  $$SyncMetaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncMetaTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncMetaTable> {
  $$SyncMetaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SyncMetaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncMetaTable,
          SyncMetaData,
          $$SyncMetaTableFilterComposer,
          $$SyncMetaTableOrderingComposer,
          $$SyncMetaTableAnnotationComposer,
          $$SyncMetaTableCreateCompanionBuilder,
          $$SyncMetaTableUpdateCompanionBuilder,
          (
            SyncMetaData,
            BaseReferences<_$AppDatabase, $SyncMetaTable, SyncMetaData>,
          ),
          SyncMetaData,
          PrefetchHooks Function()
        > {
  $$SyncMetaTableTableManager(_$AppDatabase db, $SyncMetaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => SyncMetaCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) => SyncMetaCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncMetaTable, SyncMetaData>(table),
                  BaseReferences<_$AppDatabase, $SyncMetaTable, SyncMetaData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncMetaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncMetaTable,
      SyncMetaData,
      $$SyncMetaTableFilterComposer,
      $$SyncMetaTableOrderingComposer,
      $$SyncMetaTableAnnotationComposer,
      $$SyncMetaTableCreateCompanionBuilder,
      $$SyncMetaTableUpdateCompanionBuilder,
      (
        SyncMetaData,
        BaseReferences<_$AppDatabase, $SyncMetaTable, SyncMetaData>,
      ),
      SyncMetaData,
      PrefetchHooks Function()
    >;
typedef $$AnalysisEntriesTableCreateCompanionBuilder =
    AnalysisEntriesCompanion Function({
      required String id,
      required String taskType,
      required String purpose,
      Value<String?> groupId,
      required String recordJson,
      required String requestJson,
      required String devicePrompt,
      required String defaultReformulation,
      required String fallbackJson,
      required String stage,
      required String engine,
      Value<int> progress,
      Value<bool> sent,
      Value<bool> limitReached,
      Value<String?> error,
      Value<String?> resultJson,
      Value<int?> sessionId,
      Value<bool> opened,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$AnalysisEntriesTableUpdateCompanionBuilder =
    AnalysisEntriesCompanion Function({
      Value<String> id,
      Value<String> taskType,
      Value<String> purpose,
      Value<String?> groupId,
      Value<String> recordJson,
      Value<String> requestJson,
      Value<String> devicePrompt,
      Value<String> defaultReformulation,
      Value<String> fallbackJson,
      Value<String> stage,
      Value<String> engine,
      Value<int> progress,
      Value<bool> sent,
      Value<bool> limitReached,
      Value<String?> error,
      Value<String?> resultJson,
      Value<int?> sessionId,
      Value<bool> opened,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$AnalysisEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $AnalysisEntriesTable> {
  $$AnalysisEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taskType => $composableBuilder(
    column: $table.taskType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get purpose => $composableBuilder(
    column: $table.purpose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordJson => $composableBuilder(
    column: $table.recordJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requestJson => $composableBuilder(
    column: $table.requestJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get devicePrompt => $composableBuilder(
    column: $table.devicePrompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultReformulation => $composableBuilder(
    column: $table.defaultReformulation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fallbackJson => $composableBuilder(
    column: $table.fallbackJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get engine => $composableBuilder(
    column: $table.engine,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sent => $composableBuilder(
    column: $table.sent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get limitReached => $composableBuilder(
    column: $table.limitReached,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get error => $composableBuilder(
    column: $table.error,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resultJson => $composableBuilder(
    column: $table.resultJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get opened => $composableBuilder(
    column: $table.opened,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AnalysisEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $AnalysisEntriesTable> {
  $$AnalysisEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taskType => $composableBuilder(
    column: $table.taskType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purpose => $composableBuilder(
    column: $table.purpose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordJson => $composableBuilder(
    column: $table.recordJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requestJson => $composableBuilder(
    column: $table.requestJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get devicePrompt => $composableBuilder(
    column: $table.devicePrompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultReformulation => $composableBuilder(
    column: $table.defaultReformulation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fallbackJson => $composableBuilder(
    column: $table.fallbackJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get engine => $composableBuilder(
    column: $table.engine,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get progress => $composableBuilder(
    column: $table.progress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sent => $composableBuilder(
    column: $table.sent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get limitReached => $composableBuilder(
    column: $table.limitReached,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get error => $composableBuilder(
    column: $table.error,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resultJson => $composableBuilder(
    column: $table.resultJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get opened => $composableBuilder(
    column: $table.opened,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AnalysisEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnalysisEntriesTable> {
  $$AnalysisEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get taskType =>
      $composableBuilder(column: $table.taskType, builder: (column) => column);

  GeneratedColumn<String> get purpose =>
      $composableBuilder(column: $table.purpose, builder: (column) => column);

  GeneratedColumn<String> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get recordJson => $composableBuilder(
    column: $table.recordJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get requestJson => $composableBuilder(
    column: $table.requestJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get devicePrompt => $composableBuilder(
    column: $table.devicePrompt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get defaultReformulation => $composableBuilder(
    column: $table.defaultReformulation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fallbackJson => $composableBuilder(
    column: $table.fallbackJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);

  GeneratedColumn<String> get engine =>
      $composableBuilder(column: $table.engine, builder: (column) => column);

  GeneratedColumn<int> get progress =>
      $composableBuilder(column: $table.progress, builder: (column) => column);

  GeneratedColumn<bool> get sent =>
      $composableBuilder(column: $table.sent, builder: (column) => column);

  GeneratedColumn<bool> get limitReached => $composableBuilder(
    column: $table.limitReached,
    builder: (column) => column,
  );

  GeneratedColumn<String> get error =>
      $composableBuilder(column: $table.error, builder: (column) => column);

  GeneratedColumn<String> get resultJson => $composableBuilder(
    column: $table.resultJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<bool> get opened =>
      $composableBuilder(column: $table.opened, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AnalysisEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnalysisEntriesTable,
          AnalysisEntry,
          $$AnalysisEntriesTableFilterComposer,
          $$AnalysisEntriesTableOrderingComposer,
          $$AnalysisEntriesTableAnnotationComposer,
          $$AnalysisEntriesTableCreateCompanionBuilder,
          $$AnalysisEntriesTableUpdateCompanionBuilder,
          (
            AnalysisEntry,
            BaseReferences<_$AppDatabase, $AnalysisEntriesTable, AnalysisEntry>,
          ),
          AnalysisEntry,
          PrefetchHooks Function()
        > {
  $$AnalysisEntriesTableTableManager(
    _$AppDatabase db,
    $AnalysisEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnalysisEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnalysisEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnalysisEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> taskType = const Value.absent(),
                Value<String> purpose = const Value.absent(),
                Value<String?> groupId = const Value.absent(),
                Value<String> recordJson = const Value.absent(),
                Value<String> requestJson = const Value.absent(),
                Value<String> devicePrompt = const Value.absent(),
                Value<String> defaultReformulation = const Value.absent(),
                Value<String> fallbackJson = const Value.absent(),
                Value<String> stage = const Value.absent(),
                Value<String> engine = const Value.absent(),
                Value<int> progress = const Value.absent(),
                Value<bool> sent = const Value.absent(),
                Value<bool> limitReached = const Value.absent(),
                Value<String?> error = const Value.absent(),
                Value<String?> resultJson = const Value.absent(),
                Value<int?> sessionId = const Value.absent(),
                Value<bool> opened = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnalysisEntriesCompanion(
                id: id,
                taskType: taskType,
                purpose: purpose,
                groupId: groupId,
                recordJson: recordJson,
                requestJson: requestJson,
                devicePrompt: devicePrompt,
                defaultReformulation: defaultReformulation,
                fallbackJson: fallbackJson,
                stage: stage,
                engine: engine,
                progress: progress,
                sent: sent,
                limitReached: limitReached,
                error: error,
                resultJson: resultJson,
                sessionId: sessionId,
                opened: opened,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String taskType,
                required String purpose,
                Value<String?> groupId = const Value.absent(),
                required String recordJson,
                required String requestJson,
                required String devicePrompt,
                required String defaultReformulation,
                required String fallbackJson,
                required String stage,
                required String engine,
                Value<int> progress = const Value.absent(),
                Value<bool> sent = const Value.absent(),
                Value<bool> limitReached = const Value.absent(),
                Value<String?> error = const Value.absent(),
                Value<String?> resultJson = const Value.absent(),
                Value<int?> sessionId = const Value.absent(),
                Value<bool> opened = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AnalysisEntriesCompanion.insert(
                id: id,
                taskType: taskType,
                purpose: purpose,
                groupId: groupId,
                recordJson: recordJson,
                requestJson: requestJson,
                devicePrompt: devicePrompt,
                defaultReformulation: defaultReformulation,
                fallbackJson: fallbackJson,
                stage: stage,
                engine: engine,
                progress: progress,
                sent: sent,
                limitReached: limitReached,
                error: error,
                resultJson: resultJson,
                sessionId: sessionId,
                opened: opened,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AnalysisEntriesTable, AnalysisEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AnalysisEntriesTable,
                    AnalysisEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AnalysisEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnalysisEntriesTable,
      AnalysisEntry,
      $$AnalysisEntriesTableFilterComposer,
      $$AnalysisEntriesTableOrderingComposer,
      $$AnalysisEntriesTableAnnotationComposer,
      $$AnalysisEntriesTableCreateCompanionBuilder,
      $$AnalysisEntriesTableUpdateCompanionBuilder,
      (
        AnalysisEntry,
        BaseReferences<_$AppDatabase, $AnalysisEntriesTable, AnalysisEntry>,
      ),
      AnalysisEntry,
      PrefetchHooks Function()
    >;
typedef $$AnalysisGroupsTableCreateCompanionBuilder =
    AnalysisGroupsCompanion Function({
      required String id,
      required String kind,
      required String payloadJson,
      Value<bool> finalized,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$AnalysisGroupsTableUpdateCompanionBuilder =
    AnalysisGroupsCompanion Function({
      Value<String> id,
      Value<String> kind,
      Value<String> payloadJson,
      Value<bool> finalized,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$AnalysisGroupsTableFilterComposer
    extends Composer<_$AppDatabase, $AnalysisGroupsTable> {
  $$AnalysisGroupsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get finalized => $composableBuilder(
    column: $table.finalized,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AnalysisGroupsTableOrderingComposer
    extends Composer<_$AppDatabase, $AnalysisGroupsTable> {
  $$AnalysisGroupsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get finalized => $composableBuilder(
    column: $table.finalized,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AnalysisGroupsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnalysisGroupsTable> {
  $$AnalysisGroupsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get finalized =>
      $composableBuilder(column: $table.finalized, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AnalysisGroupsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnalysisGroupsTable,
          AnalysisGroup,
          $$AnalysisGroupsTableFilterComposer,
          $$AnalysisGroupsTableOrderingComposer,
          $$AnalysisGroupsTableAnnotationComposer,
          $$AnalysisGroupsTableCreateCompanionBuilder,
          $$AnalysisGroupsTableUpdateCompanionBuilder,
          (
            AnalysisGroup,
            BaseReferences<_$AppDatabase, $AnalysisGroupsTable, AnalysisGroup>,
          ),
          AnalysisGroup,
          PrefetchHooks Function()
        > {
  $$AnalysisGroupsTableTableManager(
    _$AppDatabase db,
    $AnalysisGroupsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnalysisGroupsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnalysisGroupsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnalysisGroupsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<bool> finalized = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnalysisGroupsCompanion(
                id: id,
                kind: kind,
                payloadJson: payloadJson,
                finalized: finalized,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String kind,
                required String payloadJson,
                Value<bool> finalized = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => AnalysisGroupsCompanion.insert(
                id: id,
                kind: kind,
                payloadJson: payloadJson,
                finalized: finalized,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AnalysisGroupsTable, AnalysisGroup>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AnalysisGroupsTable,
                    AnalysisGroup
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AnalysisGroupsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnalysisGroupsTable,
      AnalysisGroup,
      $$AnalysisGroupsTableFilterComposer,
      $$AnalysisGroupsTableOrderingComposer,
      $$AnalysisGroupsTableAnnotationComposer,
      $$AnalysisGroupsTableCreateCompanionBuilder,
      $$AnalysisGroupsTableUpdateCompanionBuilder,
      (
        AnalysisGroup,
        BaseReferences<_$AppDatabase, $AnalysisGroupsTable, AnalysisGroup>,
      ),
      AnalysisGroup,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SessionEntriesTableTableManager get sessionEntries =>
      $$SessionEntriesTableTableManager(_db, _db.sessionEntries);
  $$SkillLevelsTableTableManager get skillLevels =>
      $$SkillLevelsTableTableManager(_db, _db.skillLevels);
  $$PlanDaysTableTableManager get planDays =>
      $$PlanDaysTableTableManager(_db, _db.planDays);
  $$DiagnosticEntriesTableTableManager get diagnosticEntries =>
      $$DiagnosticEntriesTableTableManager(_db, _db.diagnosticEntries);
  $$RemoteContentItemsTableTableManager get remoteContentItems =>
      $$RemoteContentItemsTableTableManager(_db, _db.remoteContentItems);
  $$CoursesTableTableManager get courses =>
      $$CoursesTableTableManager(_db, _db.courses);
  $$AppNotificationsTableTableManager get appNotifications =>
      $$AppNotificationsTableTableManager(_db, _db.appNotifications);
  $$SyncMetaTableTableManager get syncMeta =>
      $$SyncMetaTableTableManager(_db, _db.syncMeta);
  $$AnalysisEntriesTableTableManager get analysisEntries =>
      $$AnalysisEntriesTableTableManager(_db, _db.analysisEntries);
  $$AnalysisGroupsTableTableManager get analysisGroups =>
      $$AnalysisGroupsTableTableManager(_db, _db.analysisGroups);
}
