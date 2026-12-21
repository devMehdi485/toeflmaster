import 'models.dart';

/// Adjusts the difficulty level (1–5) of a skill after each series.
///
/// The rule agreed for V1: move up one level at 80 % or more, down one level
/// below 50 %, otherwise stay.
class AdaptiveEngine {
  const AdaptiveEngine({this.upThreshold = 0.8, this.downThreshold = 0.5});

  final double upThreshold;
  final double downThreshold;

  static const minLevel = 1;
  static const maxLevel = 5;

  int nextLevel({required int current, required double accuracy}) {
    var next = current;
    if (accuracy >= upThreshold) {
      next = current + 1;
    } else if (accuracy < downThreshold) {
      next = current - 1;
    }
    return next.clamp(minLevel, maxLevel);
  }

  /// Level for a production task (Writing, Speaking) from its band: a band of
  /// 4.5 or more counts as success, below 3.0 as a struggle.
  int nextLevelFromBand({required int current, required double band}) {
    final accuracy = band >= 4.5 ? 1.0 : (band < 3.0 ? 0.0 : 0.6);
    return nextLevel(current: current, accuracy: accuracy);
  }

  /// Starting level after the diagnostic test, from a section band.
  static int levelFromBand(double band) {
    if (band >= 5.5) return 5;
    if (band >= 4.5) return 4;
    if (band >= 3.5) return 3;
    if (band >= 2.5) return 2;
    return 1;
  }

  /// Blockers that came up most often across answered questions.
  static List<Blocker> dominantBlockers(
    Iterable<Blocker> missed, {
    int limit = 2,
  }) {
    final counts = <Blocker, int>{};
    for (final b in missed) {
      counts[b] = (counts[b] ?? 0) + 1;
    }
    final sorted = counts.entries.toList()
      ..sort((a, b) {
        final byCount = b.value.compareTo(a.value);
        return byCount != 0 ? byCount : a.key.index.compareTo(b.key.index);
      });
    return sorted.take(limit).map((e) => e.key).toList();
  }
}
