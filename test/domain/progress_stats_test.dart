import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/domain/models.dart';
import 'package:toefl_master/domain/progress_stats.dart';
import 'package:toefl_master/domain/revision_plan.dart';

SessionRecord _s(TaskType type, double band, DateTime at) => SessionRecord(
  type: type,
  title: type.name,
  level: 2,
  band: band,
  createdAt: at,
  points: 1,
  maxPoints: 2,
);

void main() {
  final now = DateTime(2026, 12, 21, 18);

  test('current bands average the last three sessions of each skill', () {
    final sessions = [
      _s(TaskType.readAcademicPassage, 5.0, now),
      _s(
        TaskType.completeTheWords,
        4.0,
        now.subtract(const Duration(hours: 1)),
      ),
      _s(TaskType.readDailyLife, 3.0, now.subtract(const Duration(hours: 2))),
      _s(TaskType.readDailyLife, 1.0, now.subtract(const Duration(hours: 3))),
      _s(TaskType.writeEmail, 3.5, now),
    ];
    final bands = ProgressStats.currentBands(sessions);
    expect(bands[Skill.reading], 4.0);
    expect(bands[Skill.writing], 3.5);
    expect(bands.containsKey(Skill.listening), isFalse);
  });

  test('streak counts consecutive days ending today or yesterday', () {
    DateTime d(int daysAgo) => now.subtract(Duration(days: daysAgo));
    expect(ProgressStats.streak([d(0), d(1), d(2), d(4)], now), 3);
    expect(ProgressStats.streak([d(1), d(2)], now), 2);
    expect(ProgressStats.streak([d(2), d(3)], now), 0);
    expect(ProgressStats.streak([], now), 0);
  });

  test('overall band by day uses the history up to each day', () {
    final sessions = [
      _s(TaskType.listenAcademicTalk, 5.0, now),
      _s(
        TaskType.readAcademicPassage,
        3.0,
        now.subtract(const Duration(days: 1)),
      ),
      _s(
        TaskType.readAcademicPassage,
        2.0,
        now.subtract(const Duration(days: 40)),
      ),
    ];
    final points = ProgressStats.overallByDay(sessions, now);
    expect(points, hasLength(2));
    expect(points.first.band, 2.5); // reading (3 + 2) / 2 on day one
    expect(
      points.last.band,
      4.0,
    ); // mean of reading 2.5 and listening 5.0, rounded to a half band
  });

  test('plan days open a matching exercise', () {
    expect(
      PlanRoutes.routeFor(
        const RevisionDay(
          day: 1,
          skill: Skill.reading,
          focus: RevisionFocus.targetedDrill,
          blocker: Blocker.vocabulary,
        ),
      ),
      '/task/completeTheWords?mode=guided&day=1',
    );
    expect(
      PlanRoutes.routeFor(
        const RevisionDay(
          day: 2,
          skill: Skill.writing,
          focus: RevisionFocus.coachTask,
          blocker: Blocker.socialConventions,
        ),
      ),
      '/task/writeEmail?mode=guided&day=2',
    );
    expect(
      PlanRoutes.routeFor(
        const RevisionDay(
          day: 6,
          skill: Skill.listening,
          focus: RevisionFocus.timedSection,
          blocker: Blocker.timeManagement,
        ),
      ),
      '/section/listening?day=6',
    );
    expect(
      PlanRoutes.routeFor(
        const RevisionDay(
          day: 3,
          skill: Skill.speaking,
          focus: RevisionFocus.coachTask,
          blocker: Blocker.fluency,
        ),
      ),
      '/task/takeInterview?mode=guided&day=3',
    );
  });
}
