import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/domain/models.dart';
import 'package:toefl_master/domain/score_mapper.dart';

void main() {
  group('ScoreMapper', () {
    test('rounds to half bands within 1–6', () {
      expect(ScoreMapper.roundBand(4.26), 4.5);
      expect(ScoreMapper.roundBand(4.24), 4.0);
      expect(ScoreMapper.roundBand(0.2), 1.0);
      expect(ScoreMapper.roundBand(7.3), 6.0);
    });

    test('0–120 equivalents follow the published concordance', () {
      expect(ScoreMapper.totalEquivalent(6.0), 114);
      expect(ScoreMapper.totalEquivalent(5.5), 107);
      expect(ScoreMapper.totalEquivalent(4.5), 86);
      expect(ScoreMapper.totalEquivalent(4.0), 72);
      expect(ScoreMapper.totalEquivalent(1.0), 0);
      expect(ScoreMapper.formatTotal(4.5), '86+');
      expect(ScoreMapper.formatTotal(6.0), '114');
    });

    test('CEFR levels follow the published mapping', () {
      expect(ScoreMapper.cefr(6.0), CefrLevel.c2);
      expect(ScoreMapper.cefr(5.5), CefrLevel.c1);
      expect(ScoreMapper.cefr(4.0), CefrLevel.b2);
      expect(ScoreMapper.cefr(3.5), CefrLevel.b1);
      expect(ScoreMapper.cefr(2.0), CefrLevel.a2);
      expect(ScoreMapper.cefr(1.5), CefrLevel.a1);
    });

    test('overall band is the rounded mean of sections', () {
      expect(
        ScoreMapper.overallBand({
          Skill.reading: 4.5,
          Skill.listening: 4.0,
          Skill.writing: 3.5,
          Skill.speaking: 3.5,
        }),
        4.0,
      );
      expect(ScoreMapper.overallBand({}), 1.0);
    });

    test('accuracy band rewards harder levels', () {
      expect(
        ScoreMapper.bandFromAccuracy(correct: 10, total: 10, level: 5),
        6.0,
      );
      expect(
        ScoreMapper.bandFromAccuracy(correct: 10, total: 10, level: 1),
        4.5,
      );
      expect(
        ScoreMapper.bandFromAccuracy(correct: 0, total: 10, level: 3),
        1.0,
      );
      expect(ScoreMapper.bandFromAccuracy(correct: 0, total: 0, level: 3), 1.0);
      expect(
        ScoreMapper.bandFromAccuracy(correct: 8, total: 10, level: 4),
        greaterThan(
          ScoreMapper.bandFromAccuracy(correct: 8, total: 10, level: 2),
        ),
      );
    });

    test('task scores map 0–5 onto bands', () {
      expect(ScoreMapper.bandFromTaskScore(5), 6.0);
      expect(ScoreMapper.bandFromTaskScore(0), 1.0);
      expect(ScoreMapper.bandFromTaskScore(4), 5.0);
    });

    test('formats bands with one decimal', () {
      expect(ScoreMapper.formatBand(4), '4.0');
      expect(ScoreMapper.formatBand(4.5), '4.5');
    });
  });
}
