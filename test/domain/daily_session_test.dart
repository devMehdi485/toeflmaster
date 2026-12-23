import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/domain/daily_session.dart';
import 'package:toefl_master/domain/models.dart';
import 'package:toefl_master/domain/revision_plan.dart';

void main() {
  const levels = {
    Skill.reading: 2,
    Skill.listening: 3,
    Skill.writing: 1,
    Skill.speaking: 2,
  };
  const bands = {
    Skill.reading: 3.5,
    Skill.listening: 4.0,
    Skill.writing: 3.0,
    Skill.speaking: 4.5,
  };
  const readingDay = RevisionDay(
    day: 1,
    skill: Skill.reading,
    blocker: Blocker.vocabulary,
    focus: RevisionFocus.targetedDrill,
  );

  List<SessionStep> build(
    int minutes, {
    RevisionDay? day,
    bool intensive = false,
  }) => DailySessionPlanner.build(
    minutes: minutes,
    today: day,
    levels: levels,
    bands: bands,
    intensive: intensive,
    minutesOf: DailySessionPlanner.typicalMinutes,
  );

  double length(List<SessionStep> steps) =>
      steps.fold(0, (n, s) => n + DailySessionPlanner.typicalMinutes(s.type));

  test('flash: a few short exercises on the blocker, guided', () {
    final steps = build(10, day: readingDay);
    expect(steps.first.type, TaskType.completeTheWords, reason: 'vocabulary');
    expect(steps.length, inInclusiveRange(2, 3));
    expect(steps.every((s) => !s.type.isCoached), isTrue);
    expect(length(steps), inInclusiveRange(6, 12));
    expect(steps.every((s) => s.mode == PracticeMode.guided), isTrue);
    expect(steps.first.level, 2);
  });

  test('30 minutes: a module on the day\'s skill, coached for production', () {
    final reading = build(30, day: readingDay);
    expect(reading.first.type.skill, Skill.reading);
    expect(length(reading), inInclusiveRange(25, 40));
    expect(reading.map((s) => s.type).toSet().length, reading.length);

    final writing = build(
      30,
      day: const RevisionDay(
        day: 2,
        skill: Skill.writing,
        blocker: null,
        focus: RevisionFocus.coachTask,
      ),
    );
    expect(writing.map((s) => s.type), contains(TaskType.academicDiscussion));
  });

  test('1 hour: timed full modules and a Writing or Speaking task', () {
    final steps = build(60, day: readingDay);
    expect(steps.every((s) => s.mode == PracticeMode.timed), isTrue);
    expect(length(steps), greaterThanOrEqualTo(50));
    expect(steps.any((s) => s.type.isCoached), isTrue);
    expect(steps.map((s) => s.type.skill).toSet().length, greaterThan(1));
  });

  test('without a plan it works on the weakest skill', () {
    expect(build(30).first.type.skill, Skill.writing);
  });

  test('near the exam every exercise is timed', () {
    expect(
      build(
        10,
        day: readingDay,
        intensive: true,
      ).every((s) => s.mode == PracticeMode.timed),
      isTrue,
    );
  });
}
