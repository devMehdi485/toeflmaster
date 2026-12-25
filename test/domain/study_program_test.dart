import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/domain/models.dart';
import 'package:toefl_master/domain/revision_plan.dart';
import 'package:toefl_master/domain/study_program.dart';

void main() {
  final start = DateTime(2027, 1, 4);
  final bands = {
    Skill.reading: 4.5,
    Skill.listening: 4.0,
    Skill.writing: 3.0,
    Skill.speaking: 3.5,
  };

  StudyProgram build({
    DateTime? exam,
    DateTime? today,
    double target = 5.0,
    Map<Skill, double>? withBands,
  }) => StudyProgram.build(
    start: start,
    examDate: exam,
    targetBand: target,
    bands: withBands ?? bands,
    dailyMinutes: 30,
    today: today ?? start,
  );

  group('with an exam date', () {
    final exam = DateTime(2027, 3, 1); // 8 weeks and a day after the start.
    final program = build(exam: exam);

    test('weeks are counted back from the exam, the first one shorter', () {
      expect(program.weeks.last.end, exam);
      expect(program.weeks.first.start, start);
      expect(program.weeks.first.days, lessThanOrEqualTo(7));
      for (final w in program.weeks.skip(1)) {
        expect(w.days, 7, reason: 'week ${w.number}');
      }
      for (var i = 1; i < program.weeks.length; i++) {
        expect(
          program.weeks[i].start,
          program.weeks[i - 1].end.add(const Duration(days: 1)),
        );
      }
    });

    test('phases run from foundations to the final stretch', () {
      final phases = [for (final w in program.weeks) w.phase];
      expect(phases.first, ProgramPhase.foundations);
      expect(phases.last, ProgramPhase.finalStretch);
      expect(phases[phases.length - 2], ProgramPhase.simulation);
      expect(phases[phases.length - 3], ProgramPhase.simulation);
      expect(program.phases, ProgramPhase.values);
      // Phases never go backwards.
      for (var i = 1; i < phases.length; i++) {
        expect(phases[i].index, greaterThanOrEqualTo(phases[i - 1].index));
      }
    });

    test('a two-week program goes straight to simulations', () {
      final short = build(exam: start.add(const Duration(days: 13)));
      expect(
        [for (final w in short.weeks) w.phase],
        [ProgramPhase.simulation, ProgramPhase.finalStretch],
      );
    });

    test('an exam today is a one-day final stretch', () {
      final p = build(exam: start);
      expect(p.weeks, hasLength(1));
      expect(p.weeks.single.days, 1);
      expect(p.phase, ProgramPhase.finalStretch);
      expect(p.daysToExam, 0);
    });

    test('the countdown, the current week and the elapsed share move on', () {
      final later = build(exam: exam, today: DateTime(2027, 2, 20));
      expect(later.daysToExam, 9);
      expect(later.currentWeek.contains(DateTime(2027, 2, 20)), isTrue);
      expect(later.phase, ProgramPhase.simulation);
      expect(later.elapsed, greaterThan(0.7));
      expect(later.elapsed, lessThan(1));
    });

    test('a target far above the level is ambitious', () {
      expect(build(exam: exam, target: 5.0).ambitious, isFalse);
      final soon = start.add(const Duration(days: 20));
      expect(build(exam: soon, target: 6.0).ambitious, isTrue);
    });
  });

  group('without an exam date', () {
    test('runs eight weeks, foundations first', () {
      final p = build();
      expect(p.examDate, isNull);
      expect(p.daysToExam, isNull);
      expect(p.weeks, hasLength(StudyProgram.openWeeks));
      expect(p.weeks.take(3).map((w) => w.phase).toSet(), {
        ProgramPhase.foundations,
      });
      expect(p.weeks.last.phase, ProgramPhase.strengthening);
      expect(p.ambitious, isFalse);
    });

    test('grows by four weeks near its end', () {
      final p = build(today: start.add(const Duration(days: 7 * 6)));
      expect(p.weeks, hasLength(StudyProgram.openWeeks + 4));
      expect(p.weeksLeft, greaterThan(2));
    });
  });

  test('the skills furthest from the target get the most weeks', () {
    final p = build(exam: start.add(const Duration(days: 7 * 12 - 1)));
    final count = {
      for (final s in Skill.values)
        s: p.weeks.where((w) => w.focus == s).length,
    };
    expect(count[Skill.writing], greaterThanOrEqualTo(count[Skill.reading]!));
    expect(count[Skill.speaking], greaterThanOrEqualTo(count[Skill.reading]!));
    expect(p.weeks.first.focus, Skill.writing);
    // Never the same skill three weeks running.
    for (var i = 2; i < p.weeks.length; i++) {
      final same =
          p.weeks[i].focus == p.weeks[i - 1].focus &&
          p.weeks[i].focus == p.weeks[i - 2].focus;
      expect(same, isFalse, reason: 'week ${i + 1}');
    }
  });

  test('a reached target is no gap', () {
    final p = build(target: 3.5);
    expect(p.gap, lessThanOrEqualTo(0));
    expect(build(withBands: const {}).currentBand, isNull);
  });

  group('the week plan follows the phase', () {
    const planner = RevisionPlanner();
    for (final phase in ProgramPhase.values) {
      test(phase.name, () {
        final plan = planner.build(
          bands: bands,
          blockers: const [Blocker.fluency],
          phase: phase,
        );
        expect(plan.map((d) => d.day), [1, 2, 3, 4, 5, 6, 7]);
        expect(plan.map((d) => d.skill).toSet(), contains(Skill.writing));
      });
    }

    test('simulations are mostly timed sections', () {
      int timed(ProgramPhase p) => planner
          .build(bands: bands, blockers: const [], phase: p)
          .where((d) => d.focus == RevisionFocus.timedSection)
          .length;
      expect(
        timed(ProgramPhase.simulation),
        greaterThan(timed(ProgramPhase.foundations)),
      );
      expect(timed(ProgramPhase.simulation), greaterThanOrEqualTo(4));
    });
  });
}
