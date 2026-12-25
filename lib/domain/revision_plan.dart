import 'models.dart';

/// Activity keys the interface turns into localized text.
abstract final class RevisionFocus {
  static const targetedDrill = 'targetedDrill';
  static const guidedPractice = 'guidedPractice';
  static const coachTask = 'coachTask';
  static const timedSection = 'timedSection';
  static const review = 'review';
}

/// Builds the 7-day plan from the weakest skills and the blockers found.
///
/// Days 1–2 attack the main blocker, days 3–5 alternate the two weakest
/// skills, day 6 is a timed section, day 7 reviews the week.
class RevisionPlanner {
  const RevisionPlanner();

  List<RevisionDay> build({
    required Map<Skill, double> bands,
    required List<Blocker> blockers,
  }) {
    final ranked = Skill.values.toList()
      ..sort((a, b) {
        final cmp = (bands[a] ?? 1.0).compareTo(bands[b] ?? 1.0);
        return cmp != 0 ? cmp : a.index.compareTo(b.index);
      });
    final weakest = ranked.first;
    final second = ranked[1];
    final mainBlocker = blockers.isEmpty ? null : blockers.first;
    final otherBlocker = blockers.length > 1 ? blockers[1] : mainBlocker;
    final blockerSkill = mainBlocker == null
        ? weakest
        : skillFor(mainBlocker, weakest);

    return [
      RevisionDay(
        day: 1,
        skill: blockerSkill,
        blocker: mainBlocker,
        focus: RevisionFocus.targetedDrill,
      ),
      RevisionDay(
        day: 2,
        skill: _isProduction(blockerSkill) ? blockerSkill : weakest,
        blocker: mainBlocker,
        focus: _isProduction(blockerSkill)
            ? RevisionFocus.coachTask
            : RevisionFocus.guidedPractice,
      ),
      RevisionDay(
        day: 3,
        skill: weakest,
        blocker: otherBlocker,
        focus: _isProduction(weakest)
            ? RevisionFocus.coachTask
            : RevisionFocus.guidedPractice,
      ),
      RevisionDay(
        day: 4,
        skill: second,
        blocker: otherBlocker,
        focus: _isProduction(second)
            ? RevisionFocus.coachTask
            : RevisionFocus.guidedPractice,
      ),
      RevisionDay(
        day: 5,
        skill: weakest,
        blocker: mainBlocker,
        focus: RevisionFocus.targetedDrill,
      ),
      RevisionDay(
        day: 6,
        skill: second,
        blocker: Blocker.timeManagement,
        focus: RevisionFocus.timedSection,
      ),
      RevisionDay(
        day: 7,
        skill: weakest,
        blocker: null,
        focus: RevisionFocus.review,
      ),
    ];
  }

  static bool _isProduction(Skill s) =>
      s == Skill.writing || s == Skill.speaking;

  /// The skill where a blocker is best trained.
  static Skill skillFor(Blocker blocker, Skill fallback) => switch (blocker) {
    Blocker.fluency => Skill.speaking,
    Blocker.argumentation || Blocker.organization =>
      fallback == Skill.speaking ? Skill.speaking : Skill.writing,
    Blocker.detailComprehension || Blocker.inference =>
      fallback == Skill.listening ? Skill.listening : Skill.reading,
    Blocker.vocabulary || Blocker.grammar => Skill.reading,
    Blocker.socialConventions => Skill.writing,
    Blocker.intelligibility => Skill.speaking,
    Blocker.timeManagement => fallback,
  };

  /// Share of days completed, 0–1.
  static double progress(List<RevisionDay> plan) =>
      plan.isEmpty ? 0 : plan.where((d) => d.done).length / plan.length;

  /// The first day not yet done, or null when the plan is complete.
  static RevisionDay? today(List<RevisionDay> plan) {
    for (final d in plan) {
      if (!d.done) return d;
    }
    return null;
  }
}
