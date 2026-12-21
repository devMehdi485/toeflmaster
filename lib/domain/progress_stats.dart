import 'models.dart';
import 'revision_plan.dart';
import 'score_mapper.dart';

/// Progress figures derived from the session history.
abstract final class ProgressStats {
  /// Current estimate per skill: the mean band of the latest three sessions
  /// of that skill. [sessions] must be newest first.
  static Map<Skill, double> currentBands(List<SessionRecord> sessions) {
    final out = <Skill, double>{};
    for (final skill in Skill.values) {
      final recent = sessions.where((s) => s.skill == skill).take(3).toList();
      if (recent.isEmpty) continue;
      out[skill] = ScoreMapper.roundBand(
        recent.map((s) => s.band).reduce((a, b) => a + b) / recent.length,
      );
    }
    return out;
  }

  /// Days in a row with at least one session, ending today or yesterday.
  static int streak(Iterable<DateTime> sessionDates, DateTime now) {
    final days = {for (final d in sessionDates) _day(d)};
    var cursor = _day(now);
    if (!days.contains(cursor)) {
      cursor = cursor.subtract(const Duration(days: 1));
    }
    var count = 0;
    while (days.contains(cursor)) {
      count++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return count;
  }

  /// Overall band at the end of each day that had a session, over the
  /// last [days] days. [sessions] must be newest first.
  static List<({DateTime day, double band})> overallByDay(
    List<SessionRecord> sessions,
    DateTime now, {
    int days = 30,
  }) {
    final from = _day(now).subtract(Duration(days: days - 1));
    final activeDays = {
      for (final s in sessions)
        if (!s.createdAt.isBefore(from)) _day(s.createdAt),
    }.toList()..sort();
    return [
      for (final day in activeDays)
        (
          day: day,
          band: ScoreMapper.overallBand(
            currentBands(
              sessions
                  .where(
                    (s) =>
                        s.createdAt.isBefore(day.add(const Duration(days: 1))),
                  )
                  .toList(),
            ),
          ),
        ),
    ];
  }

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);
}

/// Which exercise a revision day opens.
abstract final class PlanRoutes {
  static TaskType taskFor(Skill skill, Blocker? blocker) => switch (skill) {
    Skill.reading => switch (blocker) {
      Blocker.vocabulary || Blocker.grammar => TaskType.completeTheWords,
      Blocker.timeManagement => TaskType.readDailyLife,
      _ => TaskType.readAcademicPassage,
    },
    Skill.listening => switch (blocker) {
      Blocker.detailComprehension => TaskType.listenConversation,
      Blocker.vocabulary ||
      Blocker.timeManagement => TaskType.listenChooseResponse,
      _ => TaskType.listenAcademicTalk,
    },
    Skill.writing => switch (blocker) {
      Blocker.grammar || Blocker.vocabulary => TaskType.buildSentence,
      Blocker.socialConventions => TaskType.writeEmail,
      _ => TaskType.academicDiscussion,
    },
    Skill.speaking => switch (blocker) {
      Blocker.intelligibility ||
      Blocker.detailComprehension => TaskType.listenAndRepeat,
      _ => TaskType.takeInterview,
    },
  };

  /// The route for a plan day, carrying the day so it is ticked when done.
  static String routeFor(RevisionDay d) {
    if (d.focus == RevisionFocus.timedSection) {
      return '/section/${d.skill.name}?day=${d.day}';
    }
    final type = d.focus == RevisionFocus.coachTask
        ? (d.skill == Skill.speaking
              ? TaskType.takeInterview
              : d.blocker == Blocker.socialConventions
              ? TaskType.writeEmail
              : TaskType.academicDiscussion)
        : taskFor(d.skill, d.blocker);
    return '/task/${type.name}?mode=guided&day=${d.day}';
  }
}
