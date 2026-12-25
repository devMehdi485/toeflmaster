import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/data/content_repository.dart';
import 'package:toefl_master/domain/models.dart';
import 'package:toefl_master/features/diagnostic/diagnostic_plan.dart';
import 'package:toefl_master/features/tasks/task_kit.dart';
import 'package:toefl_master/state/diagnostic_draft.dart';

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

  List<String> idsOf(List<TaskContent> test) => [
    for (final c in test) ...c.ids,
  ];

  test('every diagnostic follows the plan', () {
    final test = DiagnosticPlan.draw(bank, random: Random(1));
    expect(
      [for (final c in test) c.type],
      [for (final (type, _) in DiagnosticPlan.steps) type],
    );
  });

  test('learners do not get the same diagnostic', () {
    final drawn = {
      for (var seed = 0; seed < 12; seed++)
        idsOf(DiagnosticPlan.draw(bank, random: Random(seed))).join(','),
    };
    expect(drawn.length, greaterThan(8));
  });

  test('items already seen come last', () {
    final first = DiagnosticPlan.draw(bank, random: Random(3));
    final seen = idsOf(first).toSet();
    final again = DiagnosticPlan.draw(bank, seen: seen, random: Random(3));
    final reused = idsOf(again).where(seen.contains).length;
    expect(reused, lessThan(seen.length ~/ 2));
  });

  test('a step is rebuilt from its ids, with the same questions', () {
    for (final c in DiagnosticPlan.draw(bank, random: Random(5))) {
      final back = contentFromIds(bank, c.type, c.ids, level: c.level);
      expect(back, isNotNull, reason: c.type.name);
      expect(back!.ids, c.ids);
      expect(back.type, c.type);
    }
    expect(
      contentFromIds(bank, TaskType.completeTheWords, const [
        'missing',
      ], level: 2),
      isNull,
    );
  });

  test('a paused diagnostic survives a JSON round trip', () {
    final draft =
        DiagnosticDraft(
          groupId: 'g1',
          steps: const [
            DraftStep(type: TaskType.completeTheWords, level: 2, ids: ['a']),
            DraftStep(type: TaskType.writeEmail, level: 3, ids: ['b']),
          ],
          index: 0,
          records: const [],
          startedAt: DateTime(2027, 1, 4, 9),
        ).advance(
          SessionRecord(
            type: TaskType.completeTheWords,
            title: 'Words',
            level: 2,
            band: 4.0,
            createdAt: DateTime(2027, 1, 4, 9, 5),
            points: 8,
            maxPoints: 10,
            blockers: const [Blocker.vocabulary],
            contentIds: const ['a'],
          ),
        );
    final back = DiagnosticDraft.fromJson(
      jsonDecode(jsonEncode(draft.toJson())) as Map<String, dynamic>,
    );
    expect(back.groupId, 'g1');
    expect(back.index, 1);
    expect(back.steps.map((s) => s.ids), [
      ['a'],
      ['b'],
    ]);
    expect(back.steps.last.type, TaskType.writeEmail);
    final r = back.records.single;
    expect(r.band, 4.0);
    expect(r.points, 8);
    expect(r.blockers, [Blocker.vocabulary]);
    expect(r.contentIds, ['a']);
    expect(r.createdAt, DateTime(2027, 1, 4, 9, 5));
  });
}
