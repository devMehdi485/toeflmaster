import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/domain/models.dart';
import 'package:toefl_master/domain/revision_plan.dart';

void main() {
  const planner = RevisionPlanner();
  final bands = {
    Skill.reading: 4.5,
    Skill.listening: 4.0,
    Skill.writing: 3.5,
    Skill.speaking: 3.0,
  };

  test('builds seven days starting with the main blocker', () {
    final plan = planner.build(
      bands: bands,
      blockers: [Blocker.fluency, Blocker.argumentation],
    );
    expect(plan.length, 7);
    expect(plan.map((d) => d.day), [1, 2, 3, 4, 5, 6, 7]);
    expect(plan.first.skill, Skill.speaking);
    expect(plan.first.blocker, Blocker.fluency);
    expect(plan.last.focus, RevisionFocus.review);
  });

  test('targets the weakest skills', () {
    final plan = planner.build(bands: bands, blockers: const []);
    final skills = plan.map((d) => d.skill).toSet();
    expect(skills, containsAll([Skill.speaking, Skill.writing]));
  });

  test('progress and today follow completed days', () {
    var plan = planner.build(bands: bands, blockers: const []);
    expect(RevisionPlanner.progress(plan), 0);
    plan = [for (final d in plan) d.day <= 2 ? d.copyWith(done: true) : d];
    expect(RevisionPlanner.today(plan)!.day, 3);
    expect(RevisionPlanner.progress(plan), closeTo(2 / 7, 1e-9));
  });

  test('days survive a JSON round trip', () {
    final d = planner.build(bands: bands, blockers: [Blocker.vocabulary]).first;
    final back = RevisionDay.fromJson(d.toJson());
    expect(back.skill, d.skill);
    expect(back.blocker, d.blocker);
  });
}
