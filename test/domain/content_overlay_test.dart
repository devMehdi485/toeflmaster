import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/data/content_repository.dart';

Map<String, dynamic> set(String id, {String title = 'T', int level = 2}) => {
  'id': id,
  'type': 'readDailyLife',
  'level': level,
  'title': title,
  'context': 'Read a notice.',
  'timeLimitSec': 120,
  'lines': ['Text.'],
  'questions': [
    {
      'id': '$id-q1',
      'prompt': 'Why?',
      'options': ['A', 'B'],
      'answer': 0,
      'explanation': 'Because.',
      'blocker': 'inference',
    },
  ],
};

void main() {
  final bundled = ContentBank.fromJson(
    reading: {
      'sets': [set('a', title: 'Old A'), set('b')],
    },
    listening: const {},
    writing: const {},
    speaking: const {},
  );

  test('remote items replace bundled ones with the same id', () {
    final remote = ContentBank.fromRemote([
      ('set', set('a', title: 'New A')),
      ('set', set('c')),
    ]);
    final bank = bundled.overlay(remote, const {});
    expect(
      {for (final s in bank.comprehension) s.id: s.title},
      {'b': 'T', 'a': 'New A', 'c': 'T'},
    );
  });

  test('retired ids disappear, bundled or downloaded', () {
    final remote = ContentBank.fromRemote([('set', set('c'))]);
    final bank = bundled.overlay(remote, {'b', 'c'});
    expect(bank.comprehension.map((s) => s.id), ['a']);
  });

  test('an unreadable remote item is skipped, not fatal', () {
    final remote = ContentBank.fromRemote([
      ('set', {'id': 'broken'}),
      ('set', set('ok')),
      ('futureKind', set('x')),
    ]);
    expect(remote.comprehension.map((s) => s.id), ['ok']);
  });
}
