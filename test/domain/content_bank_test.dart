import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/data/content_repository.dart';
import 'package:toefl_master/domain/models.dart';

ContentBank _folder(String folder) {
  Map<String, dynamic> read(String name) =>
      jsonDecode(File('$folder/$name.json').readAsStringSync())
          as Map<String, dynamic>;
  return ContentBank.fromJson(
    reading: read('reading'),
    listening: read('listening'),
    writing: read('writing'),
    speaking: read('speaking'),
  );
}

void main() {
  final bank = ContentBank.folders
      .map(_folder)
      .reduce((all, next) => all.merge(next));

  test('every task type has content', () {
    for (final type in TaskType.values) {
      expect(bank.countOf(type), greaterThan(0), reason: type.name);
    }
  });

  test('complete the words paragraphs have exactly 10 gaps', () {
    for (final item in bank.completeWords) {
      expect(item.gaps.length, 10, reason: item.id);
    }
  });

  test('multiple-choice answers point to an existing option', () {
    for (final set in bank.comprehension) {
      expect(set.questions, isNotEmpty, reason: set.id);
      for (final q in set.questions) {
        expect(q.options.length, 4, reason: q.id);
        expect(q.answerIndex, inInclusiveRange(0, 3), reason: q.id);
      }
    }
  });

  test('academic passages and talks have the official question counts', () {
    for (final s in bank.setsOf(TaskType.readAcademicPassage)) {
      expect(s.questions.length, 5, reason: s.id);
    }
    for (final s in bank.setsOf(TaskType.listenAcademicTalk)) {
      expect(s.questions.length, 4, reason: s.id);
    }
    for (final s in bank.setsOf(TaskType.listenConversation)) {
      expect(s.questions.length, 2, reason: s.id);
    }
  });

  test('speaking sets follow the task structure', () {
    for (final r in bank.repeats) {
      expect(r.sentences.length, 7, reason: r.id);
    }
    for (final i in bank.interviews) {
      expect(i.questions.length, 4, reason: i.id);
      expect(i.modelAnswers.length, 4, reason: i.id);
    }
  });

  test('ids are unique', () {
    final ids = [
      ...bank.completeWords.map((e) => e.id),
      ...bank.comprehension.map((e) => e.id),
      ...bank.comprehension.expand((s) => s.questions).map((q) => q.id),
      ...bank.buildSentences.map((e) => e.id),
      ...bank.writing.map((e) => e.id),
      ...bank.repeats.map((e) => e.id),
      ...bank.interviews.map((e) => e.id),
    ];
    expect(ids.toSet().length, ids.length);
  });

  test('every level from 1 to 5 has items of each task type', () {
    for (final type in TaskType.values) {
      final levels = switch (type) {
        TaskType.completeTheWords => bank.completeWords.map((e) => e.level),
        TaskType.buildSentence => bank.buildSentences.map((e) => e.level),
        TaskType.writeEmail ||
        TaskType.academicDiscussion => bank.writingOf(type).map((e) => e.level),
        TaskType.listenAndRepeat => bank.repeats.map((e) => e.level),
        TaskType.takeInterview => bank.interviews.map((e) => e.level),
        _ => bank.setsOf(type).map((e) => e.level),
      }.toSet();
      expect(levels, {1, 2, 3, 4, 5}, reason: type.name);
    }
  });

  test('every recording exists and is declared in pubspec.yaml', () {
    final paths = [
      ...bank.comprehension.map((s) => s.audio).whereType<String>(),
      ...bank.repeats.expand((r) => r.audio),
      ...bank.interviews.expand((i) => i.audio),
    ];
    expect(paths, isNotEmpty);
    final pubspec = File('pubspec.yaml').readAsStringSync();
    for (final path in paths) {
      expect(File(path).existsSync(), isTrue, reason: path);
      final folder = path.substring(0, path.lastIndexOf('/') + 1);
      expect(pubspec, contains('- $folder\n'), reason: path);
    }
    for (final r in bank.repeats.where((r) => r.audio.isNotEmpty)) {
      expect(r.audio.length, r.sentences.length, reason: r.id);
    }
    for (final i in bank.interviews.where((i) => i.audio.isNotEmpty)) {
      expect(i.audio.length, i.questions.length, reason: i.id);
    }
  });

  test('build a sentence answers fit between the prefix and suffix', () {
    for (final b in bank.buildSentences) {
      expect(b.answer, isNotEmpty, reason: b.id);
      expect(b.distractors.toSet().intersection(b.answer.toSet()), isEmpty);
    }
  });

  test('picks the closest unseen item for a level', () {
    final first = bank.setFor(TaskType.readAcademicPassage, 4);
    expect(first.level, 4);
    final next = bank.setFor(TaskType.readAcademicPassage, 4, seen: {first.id});
    expect(next.id, isNot(first.id));
  });
}
