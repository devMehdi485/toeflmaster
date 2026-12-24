import 'dart:convert';

import 'package:flutter/services.dart' show AssetBundle, rootBundle;

import '../domain/models.dart';

/// The question bank, loaded from the JSON files in `assets/content/` and
/// its `practice_tests/` folder.
///
/// The format is documented in `docs/CONTENT_FORMAT.md`, so new banks can be
/// added without touching code.
class ContentBank {
  const ContentBank({
    required this.completeWords,
    required this.comprehension,
    required this.buildSentences,
    required this.writing,
    required this.repeats,
    required this.interviews,
  });

  final List<CompleteWordsItem> completeWords;

  /// Read in Daily Life, Read an Academic Passage and all Listening sets.
  final List<ComprehensionSet> comprehension;
  final List<BuildSentenceItem> buildSentences;

  /// Write an Email and Write for an Academic Discussion.
  final List<WritingTask> writing;
  final List<RepeatSet> repeats;
  final List<InterviewSet> interviews;

  List<ComprehensionSet> setsOf(TaskType type) =>
      comprehension.where((s) => s.type == type).toList();

  List<WritingTask> writingOf(TaskType type) =>
      writing.where((t) => t.type == type).toList();

  /// Number of practice items available for a task type.
  int countOf(TaskType type) => switch (type) {
    TaskType.completeTheWords => completeWords.length,
    TaskType.buildSentence => buildSentences.length,
    TaskType.writeEmail ||
    TaskType.academicDiscussion => writingOf(type).length,
    TaskType.listenAndRepeat => repeats.length,
    TaskType.takeInterview => interviews.length,
    _ => setsOf(type).length,
  };

  /// The item closest to [level], preferring ones not in [seenIds].
  static T pickForLevel<T>(
    List<T> items,
    int level, {
    required int Function(T) levelOf,
    required String Function(T) idOf,
    Set<String> seenIds = const {},
  }) {
    if (items.isEmpty) {
      throw StateError('The content bank has no item of this type.');
    }
    int distance(T item) => (levelOf(item) - level).abs();
    final sorted = [...items]
      ..sort((a, b) {
        final seenA = seenIds.contains(idOf(a)) ? 1 : 0;
        final seenB = seenIds.contains(idOf(b)) ? 1 : 0;
        final bySeen = seenA.compareTo(seenB);
        if (bySeen != 0) return bySeen;
        final byDistance = distance(a).compareTo(distance(b));
        return byDistance != 0 ? byDistance : levelOf(a).compareTo(levelOf(b));
      });
    return sorted.first;
  }

  ComprehensionSet setFor(
    TaskType type,
    int level, {
    Set<String> seen = const {},
  }) => pickForLevel(
    setsOf(type),
    level,
    levelOf: (s) => s.level,
    idOf: (s) => s.id,
    seenIds: seen,
  );

  CompleteWordsItem completeWordsFor(
    int level, {
    Set<String> seen = const {},
  }) => pickForLevel(
    completeWords,
    level,
    levelOf: (s) => s.level,
    idOf: (s) => s.id,
    seenIds: seen,
  );

  WritingTask writingFor(
    TaskType type,
    int level, {
    Set<String> seen = const {},
  }) => pickForLevel(
    writingOf(type),
    level,
    levelOf: (s) => s.level,
    idOf: (s) => s.id,
    seenIds: seen,
  );

  RepeatSet repeatFor(int level, {Set<String> seen = const {}}) => pickForLevel(
    repeats,
    level,
    levelOf: (s) => s.level,
    idOf: (s) => s.id,
    seenIds: seen,
  );

  InterviewSet interviewFor(int level, {Set<String> seen = const {}}) =>
      pickForLevel(
        interviews,
        level,
        levelOf: (s) => s.level,
        idOf: (s) => s.id,
        seenIds: seen,
      );

  /// Up to [count] Build a Sentence items near [level], unseen ones first.
  List<BuildSentenceItem> buildSentencesFor(
    int level, {
    int count = 5,
    Set<String> seen = const {},
  }) {
    final sorted = [...buildSentences]
      ..sort((a, b) {
        final bySeen = (seen.contains(a.id) ? 1 : 0).compareTo(
          seen.contains(b.id) ? 1 : 0,
        );
        if (bySeen != 0) return bySeen;
        return (a.level - level).abs().compareTo((b.level - level).abs());
      });
    return sorted.take(count).toList();
  }

  /// Asset folders that hold a bank, merged in this order: the original
  /// items, then the imported practice tests (see
  /// `tool/import_practice_tests.py`).
  static const folders = ['assets/content', 'assets/content/practice_tests'];

  static Future<ContentBank> load([AssetBundle? bundle]) async {
    final b = bundle ?? rootBundle;
    final banks = await Future.wait(folders.map((f) => _loadFolder(b, f)));
    return banks.reduce((all, next) => all.merge(next));
  }

  static Future<ContentBank> _loadFolder(AssetBundle b, String folder) async {
    // Read the bytes and decode here: loadString hands large files to a
    // background isolate, which never answers inside widget tests.
    Future<Map<String, dynamic>> read(String name) async {
      final data = await b.load('$folder/$name.json');
      final text = utf8.decode(
        data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
      );
      return jsonDecode(text) as Map<String, dynamic>;
    }

    final files = await Future.wait([
      read('reading'),
      read('listening'),
      read('writing'),
      read('speaking'),
    ]);
    return fromJson(
      reading: files[0],
      listening: files[1],
      writing: files[2],
      speaking: files[3],
    );
  }

  /// This bank with hints and explanations in another language. [t] maps
  /// the id of a question or a Build a Sentence item to its translated
  /// fields (`explanation`, `hint`). The tests themselves stay in English.
  ContentBank localized(Map<String, Map<String, String>> t) => t.isEmpty
      ? this
      : ContentBank(
          completeWords: completeWords,
          comprehension: [
            for (final s in comprehension)
              s.withQuestions([
                for (final q in s.questions) q.translated(t[q.id]),
              ]),
          ],
          buildSentences: [
            for (final b in buildSentences) b.translated(t[b.id]),
          ],
          writing: writing,
          repeats: repeats,
          interviews: interviews,
        );

  /// Translations of the bundled bank's hints and explanations
  /// (`assets/content/i18n/<language>.json`); empty if there are none.
  static Future<Map<String, Map<String, String>>> loadTranslations(
    String language, [
    AssetBundle? bundle,
  ]) async {
    try {
      final data = await (bundle ?? rootBundle).load(
        'assets/content/i18n/$language.json',
      );
      final json = jsonDecode(
        utf8.decode(
          data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
        ),
      ) as Map<String, dynamic>;
      return parseTranslations(json);
    } on Object {
      return {};
    }
  }

  static Map<String, Map<String, String>> parseTranslations(
    Map<String, dynamic>? json,
  ) => {
    for (final e in (json ?? const {}).entries)
      if (e.value is Map)
        e.key: {
          for (final f in (e.value as Map).entries)
            if (f.value is String) '${f.key}': f.value as String,
        },
  };

  /// This bank with [remote] items laid over it: a remote item replaces the
  /// bundled item with the same id, and [retired] ids disappear.
  ContentBank overlay(ContentBank remote, Set<String> retired) {
    List<T> merge<T>(List<T> base, List<T> extra, String Function(T) id) {
      final hidden = {...retired, ...extra.map(id)};
      return [
        ...base.where((x) => !hidden.contains(id(x))),
        ...extra.where((x) => !retired.contains(id(x))),
      ];
    }

    return ContentBank(
      completeWords: merge(completeWords, remote.completeWords, (x) => x.id),
      comprehension: merge(comprehension, remote.comprehension, (x) => x.id),
      buildSentences: merge(buildSentences, remote.buildSentences, (x) => x.id),
      writing: merge(writing, remote.writing, (x) => x.id),
      repeats: merge(repeats, remote.repeats, (x) => x.id),
      interviews: merge(interviews, remote.interviews, (x) => x.id),
    );
  }

  /// Builds a bank from downloaded items ([kind] and JSON payload, as the
  /// server sends them). An item the app cannot read is skipped, so one bad
  /// item never breaks the bank.
  static ContentBank fromRemote(
    Iterable<(String kind, Map<String, dynamic>)> items,
  ) {
    final completeWords = <CompleteWordsItem>[];
    final comprehension = <ComprehensionSet>[];
    final buildSentences = <BuildSentenceItem>[];
    final writing = <WritingTask>[];
    final repeats = <RepeatSet>[];
    final interviews = <InterviewSet>[];
    for (final (kind, j) in items) {
      try {
        switch (kind) {
          case 'completeTheWords':
            completeWords.add(CompleteWordsItem.fromJson(j));
          case 'set':
            comprehension.add(ComprehensionSet.fromJson(j));
          case 'buildSentence':
            buildSentences.add(BuildSentenceItem.fromJson(j));
          case 'writingTask':
            writing.add(WritingTask.fromJson(j));
          case 'listenAndRepeat':
            repeats.add(RepeatSet.fromJson(j));
          case 'interview':
            interviews.add(InterviewSet.fromJson(j));
        }
      } on Object {
        // Unknown format: probably made for a newer app version.
      }
    }
    return ContentBank(
      completeWords: completeWords,
      comprehension: comprehension,
      buildSentences: buildSentences,
      writing: writing,
      repeats: repeats,
      interviews: interviews,
    );
  }

  /// This bank followed by the items of [other].
  ContentBank merge(ContentBank other) => ContentBank(
    completeWords: [...completeWords, ...other.completeWords],
    comprehension: [...comprehension, ...other.comprehension],
    buildSentences: [...buildSentences, ...other.buildSentences],
    writing: [...writing, ...other.writing],
    repeats: [...repeats, ...other.repeats],
    interviews: [...interviews, ...other.interviews],
  );

  static ContentBank fromJson({
    required Map<String, dynamic> reading,
    required Map<String, dynamic> listening,
    required Map<String, dynamic> writing,
    required Map<String, dynamic> speaking,
  }) {
    List<Map<String, dynamic>> list(Map<String, dynamic> j, String key) =>
        ((j[key] as List?) ?? const []).cast<Map<String, dynamic>>();

    return ContentBank(
      completeWords: list(
        reading,
        'completeTheWords',
      ).map(CompleteWordsItem.fromJson).toList(),
      comprehension: [
        ...list(reading, 'sets').map(ComprehensionSet.fromJson),
        ...list(listening, 'sets').map(ComprehensionSet.fromJson),
      ],
      buildSentences: list(
        writing,
        'buildSentence',
      ).map(BuildSentenceItem.fromJson).toList(),
      writing: list(writing, 'tasks').map(WritingTask.fromJson).toList(),
      repeats: list(
        speaking,
        'listenAndRepeat',
      ).map(RepeatSet.fromJson).toList(),
      interviews: list(
        speaking,
        'interviews',
      ).map(InterviewSet.fromJson).toList(),
    );
  }
}
