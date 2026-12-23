import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/domain/gamification.dart';
import 'package:toefl_master/domain/models.dart';

SessionRecord _s(
  TaskType type, {
  DateTime? at,
  double points = 1,
  double max = 1,
  int level = 1,
  double band = 4,
}) => SessionRecord(
  type: type,
  title: 't',
  level: level,
  band: band,
  createdAt: at ?? DateTime(2026, 12, 23, 10),
  points: points,
  maxPoints: max,
);

void main() {
  group('XP', () {
    test('rewards effort, accuracy and harder levels', () {
      expect(Gamification.xpFor(_s(TaskType.completeTheWords, points: 0)), 10);
      expect(Gamification.xpFor(_s(TaskType.completeTheWords)), 30);
      expect(Gamification.xpFor(_s(TaskType.readAcademicPassage)), 35);
      expect(
        Gamification.xpFor(_s(TaskType.writeEmail, max: 5, points: 5)),
        50,
      );
      expect(
        Gamification.xpFor(
          _s(TaskType.academicDiscussion, max: 5, points: 5, level: 5),
        ),
        70,
      );
    });

    test('levels need more XP each time and never skip', () {
      expect(Gamification.levelFor(0), 1);
      expect(Gamification.levelFor(99), 1);
      expect(Gamification.levelFor(100), 2);
      expect(Gamification.levelFor(299), 2);
      expect(Gamification.levelFor(300), 3);
      expect(Gamification.levelFor(1000), 5);
    });

    test('mastery tiers follow the skill XP and the progress to the next', () {
      expect(Gamification.tierFor(0), MasteryTier.foundations);
      expect(Gamification.tierFor(150), MasteryTier.intermediate);
      expect(Gamification.tierFor(499), MasteryTier.intermediate);
      expect(Gamification.tierFor(2500), MasteryTier.mastery);
      expect(Gamification.tierProgress(75), closeTo(0.5, 1e-9));
      expect(Gamification.tierProgress(9999), 1);
    });

    test('the daily goal follows the time available', () {
      expect(Gamification.dailyGoal(10), 30);
      expect(Gamification.dailyGoal(30), 60);
      expect(Gamification.dailyGoal(60), 120);
    });
  });

  group('streak', () {
    // Wednesday 23 December 2026.
    final now = DateTime(2026, 12, 23, 20);
    DateTime day(int d) => DateTime(2026, 12, d, 9);

    test('counts consecutive days, today still open', () {
      expect(Gamification.streak([day(21), day(22), day(23)], now), 3);
      expect(Gamification.streak([day(21), day(22)], now), 2);
      expect(Gamification.streak(const [], now), 0);
    });

    test('one missed day a week is a rest day', () {
      // Missed Tuesday 22: rest day, the streak holds (but 22 does not count).
      expect(Gamification.streak([day(20), day(21), day(23)], now), 3);
      // Yesterday was the rest day and today is still open.
      expect(Gamification.streak([day(20), day(21)], now), 2);
    });

    test('a second missed day the same week breaks it', () {
      // Week of Monday 21: missed 22 (rest) and 24 would need a second rest.
      final friday = DateTime(2026, 12, 25, 20);
      expect(
        Gamification.streak([day(21), day(23), day(25)], friday),
        2,
        reason: '25 and 23; the gap on 24 is the second one that week',
      );
    });

    test('two missed days in a row always break it', () {
      expect(Gamification.streak([day(19), day(20), day(23)], now), 1);
    });

    test('the best streak looks at the whole history', () {
      expect(
        Gamification.bestStreak([for (var d = 1; d <= 9; d++) day(d), day(20)]),
        9,
      );
    });
  });

  group('badges', () {
    test('are earned by the history, and the snapshot adds them up', () {
      final sessions = [
        for (final (i, t) in [
          TaskType.completeTheWords,
          TaskType.listenConversation,
          TaskType.writeEmail,
          TaskType.takeInterview,
        ].indexed)
          _s(t, at: DateTime(2026, 12, 21 + i % 3, 9), max: 5, points: 5),
      ];
      final badges = Gamification.badges(
        sessions: sessions,
        diagnosticDone: true,
        sessionMinutes: 10,
      );
      expect(
        badges,
        containsAll([
          BadgeId.firstSteps,
          BadgeId.diagnostic,
          BadgeId.allSkills,
          BadgeId.streak3,
          BadgeId.flawless,
          BadgeId.band4,
        ]),
      );
      expect(badges, isNot(contains(BadgeId.band5)));
      expect(badges, isNot(contains(BadgeId.streak7)));

      final snap = ProgressSnapshot(
        sessions: sessions,
        diagnosticDone: true,
        sessionMinutes: 30,
        now: DateTime(2026, 12, 23, 20),
      );
      expect(snap.xp, sessions.map(Gamification.xpFor).reduce((a, b) => a + b));
      expect(snap.streak, 3);
      expect(snap.dailyGoal, 60);
      expect(snap.studiedToday, isTrue);
    });

    test('nothing for a new learner', () {
      expect(
        Gamification.badges(
          sessions: const [],
          diagnosticDone: false,
          sessionMinutes: 30,
        ),
        isEmpty,
      );
    });
  });
}
