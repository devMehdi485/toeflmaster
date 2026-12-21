import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/domain/models.dart';
import 'package:toefl_master/domain/objective_scoring.dart';

void main() {
  group('Complete the Words', () {
    final item = CompleteWordsItem(
      id: 'c',
      level: 1,
      title: 't',
      timeLimitSec: 60,
      text: 'First sentence. We mi[ght] think th[at] it i[s] fine.',
    );

    test('parses gaps and plain text in order', () {
      expect(item.gaps.map((g) => g.full), ['might', 'that', 'is']);
      expect(item.segments.first, 'First sentence. We ');
    });

    test('counts correct letters, ignoring case and spaces', () {
      expect(
        ObjectiveScoring.completeWordsCorrect(item, ['GHT', ' at', 'x']),
        2,
      );
      expect(ObjectiveScoring.completeWordsCorrect(item, []), 0);
    });
  });

  group('Build a Sentence', () {
    const item = BuildSentenceItem(
      id: 'b',
      level: 2,
      prompt: 'What was the highlight?',
      prefix: 'The',
      suffix: '.',
      answer: ['museum', 'was', 'great'],
      distractors: ['were'],
      explanation: '',
    );
    test('only the exact order is correct', () {
      expect(item.isCorrect(['museum', 'was', 'great']), isTrue);
      expect(item.isCorrect(['museum', 'were', 'great']), isFalse);
      expect(item.isCorrect(['was', 'museum', 'great']), isFalse);
      expect(item.fullAnswer, 'The museum was great.');
    });
  });

  group('Listen and Repeat', () {
    const target = 'Bears, wolves, and large cats are to the right.';

    test('exact repetition scores 5', () {
      expect(
        ObjectiveScoring.scoreRepeat(
          target,
          'bears wolves and large cats are to the right',
        ).score,
        5,
      );
    });

    test('a missing function word scores 4', () {
      expect(
        ObjectiveScoring.scoreRepeat(
          target,
          'bears wolves large cats are to the right',
        ).score,
        4,
      );
    });

    test('most content words but a changed meaning scores 3', () {
      expect(
        ObjectiveScoring.scoreRepeat(
          target,
          'bears and cats are on the right side',
        ).score,
        3,
      );
    });

    test('large parts missing score 2 or 1, silence scores 0', () {
      expect(ObjectiveScoring.scoreRepeat(target, 'bears wolves').score, 2);
      expect(ObjectiveScoring.scoreRepeat(target, 'the right').score, 1);
      expect(ObjectiveScoring.scoreRepeat(target, '').score, 0);
    });

    test('reports the words that were missed', () {
      final r = ObjectiveScoring.scoreRepeat(
        target,
        'bears and large cats are to the right',
      );
      expect(r.missingWords, ['wolves']);
    });
  });

  test('answer time for repeat sentences stays within 8–12 seconds', () {
    expect(RepeatSet.answerSeconds('Short one.'), 8);
    expect(RepeatSet.answerSeconds(List.filled(30, 'word').join(' ')), 12);
  });
}
