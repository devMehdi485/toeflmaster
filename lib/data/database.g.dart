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
  @override
  List<GeneratedColumn> get $columns => [
    id,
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
    );
  }

  @override
  $SessionEntriesTable createAlias(String alias) {
    return $SessionEntriesTable(attachedDatabase, alias);
  }
}

class SessionEntry extends DataClass implements Insertable<SessionEntry> {
  final int id;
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
  const SessionEntry({
    required this.id,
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
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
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
    return map;
  }

  SessionEntriesCompanion toCompanion(bool nullToAbsent) {
    return SessionEntriesCompanion(
      id: Value(id),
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
    );
  }

  factory SessionEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SessionEntry(
      id: serializer.fromJson<int>(json['id']),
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
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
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
    };
  }

  SessionEntry copyWith({
    int? id,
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
  }) => SessionEntry(
    id: id ?? this.id,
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
  );
  SessionEntry copyWithCompanion(SessionEntriesCompanion data) {
    return SessionEntry(
      id: data.id.present ? data.id.value : this.id,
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
    );
  }

  @override
  String toString() {
    return (StringBuffer('SessionEntry(')
          ..write('id: $id, ')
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
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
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
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SessionEntry &&
          other.id == this.id &&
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
          other.createdAt == this.createdAt);
}

class SessionEntriesCompanion extends UpdateCompanion<SessionEntry> {
  final Value<int> id;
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
  const SessionEntriesCompanion({
    this.id = const Value.absent(),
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
  });
  SessionEntriesCompanion.insert({
    this.id = const Value.absent(),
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
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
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
    });
  }

  SessionEntriesCompanion copyWith({
    Value<int>? id,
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
  }) {
    return SessionEntriesCompanion(
      id: id ?? this.id,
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
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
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
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionEntriesCompanion(')
          ..write('id: $id, ')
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
          ..write('createdAt: $createdAt')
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
  @override
  List<GeneratedColumn> get $columns => [skill, level];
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
  const SkillLevel({required this.skill, required this.level});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['skill'] = Variable<String>(skill);
    map['level'] = Variable<int>(level);
    return map;
  }

  SkillLevelsCompanion toCompanion(bool nullToAbsent) {
    return SkillLevelsCompanion(skill: Value(skill), level: Value(level));
  }

  factory SkillLevel.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SkillLevel(
      skill: serializer.fromJson<String>(json['skill']),
      level: serializer.fromJson<int>(json['level']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'skill': serializer.toJson<String>(skill),
      'level': serializer.toJson<int>(level),
    };
  }

  SkillLevel copyWith({String? skill, int? level}) =>
      SkillLevel(skill: skill ?? this.skill, level: level ?? this.level);
  SkillLevel copyWithCompanion(SkillLevelsCompanion data) {
    return SkillLevel(
      skill: data.skill.present ? data.skill.value : this.skill,
      level: data.level.present ? data.level.value : this.level,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SkillLevel(')
          ..write('skill: $skill, ')
          ..write('level: $level')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(skill, level);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SkillLevel &&
          other.skill == this.skill &&
          other.level == this.level);
}

class SkillLevelsCompanion extends UpdateCompanion<SkillLevel> {
  final Value<String> skill;
  final Value<int> level;
  final Value<int> rowid;
  const SkillLevelsCompanion({
    this.skill = const Value.absent(),
    this.level = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SkillLevelsCompanion.insert({
    required String skill,
    required int level,
    this.rowid = const Value.absent(),
  }) : skill = Value(skill),
       level = Value(level);
  static Insertable<SkillLevel> custom({
    Expression<String>? skill,
    Expression<int>? level,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (skill != null) 'skill': skill,
      if (level != null) 'level': level,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SkillLevelsCompanion copyWith({
    Value<String>? skill,
    Value<int>? level,
    Value<int>? rowid,
  }) {
    return SkillLevelsCompanion(
      skill: skill ?? this.skill,
      level: level ?? this.level,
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
  @override
  List<GeneratedColumn> get $columns => [day, skill, focus, blocker, done];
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
  const PlanDay({
    required this.day,
    required this.skill,
    required this.focus,
    this.blocker,
    required this.done,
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
    };
  }

  PlanDay copyWith({
    int? day,
    String? skill,
    String? focus,
    Value<String?> blocker = const Value.absent(),
    bool? done,
  }) => PlanDay(
    day: day ?? this.day,
    skill: skill ?? this.skill,
    focus: focus ?? this.focus,
    blocker: blocker.present ? blocker.value : this.blocker,
    done: done ?? this.done,
  );
  PlanDay copyWithCompanion(PlanDaysCompanion data) {
    return PlanDay(
      day: data.day.present ? data.day.value : this.day,
      skill: data.skill.present ? data.skill.value : this.skill,
      focus: data.focus.present ? data.focus.value : this.focus,
      blocker: data.blocker.present ? data.blocker.value : this.blocker,
      done: data.done.present ? data.done.value : this.done,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlanDay(')
          ..write('day: $day, ')
          ..write('skill: $skill, ')
          ..write('focus: $focus, ')
          ..write('blocker: $blocker, ')
          ..write('done: $done')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(day, skill, focus, blocker, done);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanDay &&
          other.day == this.day &&
          other.skill == this.skill &&
          other.focus == this.focus &&
          other.blocker == this.blocker &&
          other.done == this.done);
}

class PlanDaysCompanion extends UpdateCompanion<PlanDay> {
  final Value<int> day;
  final Value<String> skill;
  final Value<String> focus;
  final Value<String?> blocker;
  final Value<bool> done;
  const PlanDaysCompanion({
    this.day = const Value.absent(),
    this.skill = const Value.absent(),
    this.focus = const Value.absent(),
    this.blocker = const Value.absent(),
    this.done = const Value.absent(),
  });
  PlanDaysCompanion.insert({
    this.day = const Value.absent(),
    required String skill,
    required String focus,
    this.blocker = const Value.absent(),
    this.done = const Value.absent(),
  }) : skill = Value(skill),
       focus = Value(focus);
  static Insertable<PlanDay> custom({
    Expression<int>? day,
    Expression<String>? skill,
    Expression<String>? focus,
    Expression<String>? blocker,
    Expression<bool>? done,
  }) {
    return RawValuesInsertable({
      if (day != null) 'day': day,
      if (skill != null) 'skill': skill,
      if (focus != null) 'focus': focus,
      if (blocker != null) 'blocker': blocker,
      if (done != null) 'done': done,
    });
  }

  PlanDaysCompanion copyWith({
    Value<int>? day,
    Value<String>? skill,
    Value<String>? focus,
    Value<String?>? blocker,
    Value<bool>? done,
  }) {
    return PlanDaysCompanion(
      day: day ?? this.day,
      skill: skill ?? this.skill,
      focus: focus ?? this.focus,
      blocker: blocker ?? this.blocker,
      done: done ?? this.done,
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
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlanDaysCompanion(')
          ..write('day: $day, ')
          ..write('skill: $skill, ')
          ..write('focus: $focus, ')
          ..write('blocker: $blocker, ')
          ..write('done: $done')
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
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sessionEntries,
    skillLevels,
    planDays,
  ];
}

typedef $$SessionEntriesTableCreateCompanionBuilder =
    SessionEntriesCompanion Function({
      Value<int> id,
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
    });
typedef $$SessionEntriesTableUpdateCompanionBuilder =
    SessionEntriesCompanion Function({
      Value<int> id,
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
              }) => SessionEntriesCompanion(
                id: id,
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
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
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
              }) => SessionEntriesCompanion.insert(
                id: id,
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
      Value<int> rowid,
    });
typedef $$SkillLevelsTableUpdateCompanionBuilder =
    SkillLevelsCompanion Function({
      Value<String> skill,
      Value<int> level,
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
          updateCompanionCallback: ({
            Value<String> skill = const Value.absent(),
            Value<int> level = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => SkillLevelsCompanion(skill: skill, level: level, rowid: rowid),
          createCompanionCallback:
              ({
                required String skill,
                required int level,
                Value<int> rowid = const Value.absent(),
              }) => SkillLevelsCompanion.insert(
                skill: skill,
                level: level,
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
});
typedef $$PlanDaysTableUpdateCompanionBuilder = PlanDaysCompanion Function({
  Value<int> day,
  Value<String> skill,
  Value<String> focus,
  Value<String?> blocker,
  Value<bool> done,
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
              }) => PlanDaysCompanion(
                day: day,
                skill: skill,
                focus: focus,
                blocker: blocker,
                done: done,
              ),
          createCompanionCallback:
              ({
                Value<int> day = const Value.absent(),
                required String skill,
                required String focus,
                Value<String?> blocker = const Value.absent(),
                Value<bool> done = const Value.absent(),
              }) => PlanDaysCompanion.insert(
                day: day,
                skill: skill,
                focus: focus,
                blocker: blocker,
                done: done,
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

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SessionEntriesTableTableManager get sessionEntries =>
      $$SessionEntriesTableTableManager(_db, _db.sessionEntries);
  $$SkillLevelsTableTableManager get skillLevels =>
      $$SkillLevelsTableTableManager(_db, _db.skillLevels);
  $$PlanDaysTableTableManager get planDays =>
      $$PlanDaysTableTableManager(_db, _db.planDays);
}
