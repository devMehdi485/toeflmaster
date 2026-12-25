import 'models.dart';
import 'study_program.dart';

/// Activity keys the interface turns into localized text.
abstract final class RevisionFocus {
  static const targetedDrill = 'targetedDrill';
  static const guidedPractice = 'guidedPractice';
  static const coachTask = 'coachTask';
  static const timedSection = 'timedSection';
  static const review = 'review';
}

/// Builds the current week of the program from the weakest skills, the
/// blockers found and the program's phase.
///
/// Foundations: days 1–2 attack the main blocker, days 3–5 alternate the
/// two weakest skills, day 6 is a timed section, day 7 reviews the week.
/// The later phases move to more timed sections (see [_strengthening],
/// [_simulation] and [_finalStretch]).
class RevisionPlanner {
  const RevisionPlanner();

  /// With a [focus] (the program's skill of the week), that skill leads
  /// the week and only its blockers are attacked; otherwise the weakest
  /// skill and the main blocker do.
  List<RevisionDay> build({
    required Map<Skill, double> bands,
    required List<Blocker> blockers,
    ProgramPhase phase = ProgramPhase.foundations,
    Skill? focus,
  }) {
    final ranked = Skill.values.toList()
      ..sort((a, b) {
        final cmp = (bands[a] ?? 1.0).compareTo(bands[b] ?? 1.0);
        return cmp != 0 ? cmp : a.index.compareTo(b.index);
      });
    if (focus != null) {
      ranked
        ..remove(focus)
        ..insert(0, focus);
    }
    final weakest = ranked.first;
    final second = ranked[1];
    final attacked = focus == null
        ? blockers
        : [
            for (final b in blockers)
              if (skillFor(b, focus) == focus) b,
          ];
    final mainBlocker = attacked.isEmpty ? null : attacked.first;
    final otherBlocker = attacked.length > 1 ? attacked[1] : mainBlocker;
    final blockerSkill =
        focus ??
        (mainBlocker == null ? weakest : skillFor(mainBlocker, weakest));

    switch (phase) {
      case ProgramPhase.foundations:
        break;
      case ProgramPhase.strengthening:
        return _strengthening(ranked, mainBlocker, otherBlocker, blockerSkill);
      case ProgramPhase.simulation:
        return _simulation(ranked, mainBlocker, blockerSkill);
      case ProgramPhase.finalStretch:
        return _finalStretch(ranked, mainBlocker, blockerSkill);
    }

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

  static String _practice(Skill s) =>
      _isProduction(s) ? RevisionFocus.coachTask : RevisionFocus.guidedPractice;

  /// Guided work and drills on both weak skills, two timed sections.
  static List<RevisionDay> _strengthening(
    List<Skill> ranked,
    Blocker? main,
    Blocker? other,
    Skill blockerSkill,
  ) {
    final [weakest, second, ...] = ranked;
    return [
      RevisionDay(
        day: 1,
        skill: blockerSkill,
        blocker: main,
        focus: RevisionFocus.targetedDrill,
      ),
      RevisionDay(
        day: 2,
        skill: weakest,
        blocker: main,
        focus: _practice(weakest),
      ),
      RevisionDay(
        day: 3,
        skill: second,
        blocker: Blocker.timeManagement,
        focus: RevisionFocus.timedSection,
      ),
      RevisionDay(
        day: 4,
        skill: second,
        blocker: other,
        focus: _practice(second),
      ),
      RevisionDay(
        day: 5,
        skill: weakest,
        blocker: other,
        focus: RevisionFocus.targetedDrill,
      ),
      RevisionDay(
        day: 6,
        skill: weakest,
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

  /// A timed section in every skill, a drill on the main blocker.
  static List<RevisionDay> _simulation(
    List<Skill> ranked,
    Blocker? main,
    Skill blockerSkill,
  ) {
    RevisionDay timed(int day, Skill skill) => RevisionDay(
      day: day,
      skill: skill,
      blocker: Blocker.timeManagement,
      focus: RevisionFocus.timedSection,
    );
    return [
      timed(1, ranked[0]),
      timed(2, ranked[1]),
      RevisionDay(
        day: 3,
        skill: blockerSkill,
        blocker: main,
        focus: RevisionFocus.targetedDrill,
      ),
      timed(4, ranked[2]),
      timed(5, ranked[3]),
      RevisionDay(
        day: 6,
        skill: ranked[0],
        blocker: main,
        focus: _practice(ranked[0]),
      ),
      RevisionDay(
        day: 7,
        skill: ranked[0],
        blocker: null,
        focus: RevisionFocus.review,
      ),
    ];
  }

  /// The last week: short timed sections and reviews, lighter at the end.
  static List<RevisionDay> _finalStretch(
    List<Skill> ranked,
    Blocker? main,
    Skill blockerSkill,
  ) => [
    RevisionDay(
      day: 1,
      skill: ranked[0],
      blocker: Blocker.timeManagement,
      focus: RevisionFocus.timedSection,
    ),
    RevisionDay(
      day: 2,
      skill: blockerSkill,
      blocker: main,
      focus: RevisionFocus.targetedDrill,
    ),
    RevisionDay(
      day: 3,
      skill: ranked[1],
      blocker: Blocker.timeManagement,
      focus: RevisionFocus.timedSection,
    ),
    RevisionDay(
      day: 4,
      skill: ranked[0],
      blocker: null,
      focus: RevisionFocus.review,
    ),
    RevisionDay(
      day: 5,
      skill: ranked[2],
      blocker: Blocker.timeManagement,
      focus: RevisionFocus.timedSection,
    ),
    RevisionDay(
      day: 6,
      skill: blockerSkill,
      blocker: main,
      focus: RevisionFocus.targetedDrill,
    ),
    RevisionDay(
      day: 7,
      skill: ranked[0],
      blocker: null,
      focus: RevisionFocus.review,
    ),
  ];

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
