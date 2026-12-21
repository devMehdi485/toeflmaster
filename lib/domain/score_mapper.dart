import 'models.dart';

enum CefrLevel { a1, a2, b1, b2, c1, c2 }

/// Score estimates on the updated TOEFL iBT scales.
///
/// The test reports each section and the overall score as bands from 1 to 6
/// in half steps; the overall band is the average of the four section bands,
/// rounded to the nearest half band. For two years score reports also give
/// the 0–120 equivalent, using the concordance table ETS publishes in the
/// Updated TOEFL iBT Test Overview (Table 3), reproduced in
/// [_overallConcordance].
///
/// How raw answers become a band is not published. [bandFromFraction] is this
/// app's estimate, so every band here is a pedagogical estimate, never an
/// official score.
class ScoreMapper {
  const ScoreMapper._();

  /// Lowest 0–120 total for each overall band, from 1.0 to 6.0 in half
  /// steps (Table 3: 0+, 12+, 24+, 34+, 44+, 58+, 72+, 86+, 95+, 107+, 114).
  static const List<int> _overallConcordance = [
    0, 12, 24, 34, 44, 58, 72, 86, 95, 107, 114, //
  ];

  /// Raw score ranges per section (Table 1): Reading 0–30, Listening 0–30,
  /// Writing 0–20, Speaking 0–55.
  static const Map<Skill, int> sectionRawMax = {
    Skill.reading: 30,
    Skill.listening: 30,
    Skill.writing: 20,
    Skill.speaking: 55,
  };

  /// Rounds to the nearest half band and keeps it within 1–6.
  static double roundBand(double band) {
    final clamped = band.clamp(1.0, 6.0);
    return (clamped * 2).round() / 2;
  }

  /// Estimated band from the share of points earned (0–1).
  static double bandFromFraction(double fraction) =>
      roundBand(1 + 5 * fraction.clamp(0.0, 1.0));

  /// Band for a multiple-choice series. The share of correct answers counts
  /// most; harder content counts more, as in the multistage adaptive test.
  /// A perfect series at level 5 reaches 6.0; at level 1 it reaches 4.5.
  static double bandFromAccuracy({
    required num correct,
    required num total,
    required int level,
  }) {
    if (total <= 0) return 1.0;
    final accuracy = (correct / total).clamp(0.0, 1.0);
    final difficulty = (level.clamp(1, 5) - 1) / 4;
    return bandFromFraction(accuracy * (0.7 + 0.3 * difficulty));
  }

  /// Band for one task scored 0–5 (email, discussion, interview, repeat).
  static double bandFromTaskScore(double score) => bandFromFraction(score / 5);

  /// Overall band: the mean of the section bands, to the nearest half band.
  static double overallBand(Map<Skill, double> sections) {
    if (sections.isEmpty) return 1.0;
    final sum = sections.values.fold<double>(0, (a, b) => a + b);
    return roundBand(sum / sections.length);
  }

  /// The 0–120 equivalent of an overall band (Table 3).
  static int totalEquivalent(double overallBand) =>
      _overallConcordance[((roundBand(overallBand) - 1) * 2).round()];

  /// CEFR level of a band (Table 2).
  static CefrLevel cefr(double band) {
    final b = roundBand(band);
    if (b >= 6) return CefrLevel.c2;
    if (b >= 5) return CefrLevel.c1;
    if (b >= 4) return CefrLevel.b2;
    if (b >= 3) return CefrLevel.b1;
    if (b >= 2) return CefrLevel.a2;
    return CefrLevel.a1;
  }

  /// Formats a band the way the design shows it: 4.5, 4.0.
  static String formatBand(double band) => roundBand(band).toStringAsFixed(1);

  /// "86+" for 4.5; "114" for 6.0, which the table gives without a plus.
  static String formatTotal(double overallBand) {
    final total = totalEquivalent(overallBand);
    return roundBand(overallBand) >= 6 ? '$total' : '$total+';
  }
}
