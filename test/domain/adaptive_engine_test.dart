import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/domain/adaptive_engine.dart';
import 'package:toefl_master/domain/models.dart';

void main() {
  const engine = AdaptiveEngine();

  test('moves up at 80 % or more', () {
    expect(engine.nextLevel(current: 3, accuracy: 0.8), 4);
    expect(engine.nextLevel(current: 3, accuracy: 1.0), 4);
  });

  test('stays between 50 % and 80 %', () {
    expect(engine.nextLevel(current: 3, accuracy: 0.5), 3);
    expect(engine.nextLevel(current: 3, accuracy: 0.79), 3);
  });

  test('moves down below 50 %', () {
    expect(engine.nextLevel(current: 3, accuracy: 0.49), 2);
  });

  test('stays within levels 1 to 5', () {
    expect(engine.nextLevel(current: 5, accuracy: 1), 5);
    expect(engine.nextLevel(current: 1, accuracy: 0), 1);
  });

  test('production tasks adapt from their band', () {
    expect(engine.nextLevelFromBand(current: 2, band: 5.0), 3);
    expect(engine.nextLevelFromBand(current: 2, band: 3.5), 2);
    expect(engine.nextLevelFromBand(current: 2, band: 2.5), 1);
  });

  test('diagnostic band sets the starting level', () {
    expect(AdaptiveEngine.levelFromBand(6.0), 5);
    expect(AdaptiveEngine.levelFromBand(4.5), 4);
    expect(AdaptiveEngine.levelFromBand(3.5), 3);
    expect(AdaptiveEngine.levelFromBand(1.0), 1);
  });

  test('dominant blockers are ranked by frequency', () {
    expect(
      AdaptiveEngine.dominantBlockers([
        Blocker.inference,
        Blocker.vocabulary,
        Blocker.inference,
        Blocker.timeManagement,
        Blocker.vocabulary,
        Blocker.inference,
      ]),
      [Blocker.inference, Blocker.vocabulary],
    );
  });
}
