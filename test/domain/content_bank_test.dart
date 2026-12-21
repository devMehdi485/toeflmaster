import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/data/content_repository.dart';
import 'package:toefl_master/domain/models.dart';

Map<String, dynamic> _read(String name) =>
    jsonDecode(File('assets/content/$name.json').readAsStringSync())
        as Map<String, dynamic>;

void main() {
  final bank = ContentBank.fromJson(
    reading: _read('reading'),
    listening: _read('listening'),
    writing: _read('writing'),
    speaking: _read('speaking'),
  );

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

  test('picks the closest unseen item for a level', () {
    final first = bank.setFor(TaskType.readAcademicPassage, 4);
    expect(first.level, 4);
    final next = bank.setFor(TaskType.readAcademicPassage, 4, seen: {first.id});
    expect(next.id, isNot(first.id));
  });
}
