import 'models.dart';
import 'progress_stats.dart';

/// One exercise of the daily session.
class SessionStep {
  const SessionStep(this.type, this.level, this.mode);
  final TaskType type;
  final int level;
  final PracticeMode mode;

  @override
  String toString() => '${type.name}@$level/${mode.name}';
}

/// Builds the daily session from the time the learner has, the day of the
/// 7-day plan, their levels and estimates.
///
/// - 10 minutes, "flash": two or three short exercises aimed at the day's
///   blocker, no long Writing or Speaking task.
/// - 30 minutes: a full module on the day's skill, with one Writing or
///   Speaking task when the skill is a productive one.
/// - 1 hour: full modules, timed like the test, on the day's skill then the
///   next weakest one, with a Writing or Speaking task.
///
/// Within two weeks of the exam ([intensive]) every exercise is timed.
abstract final class DailySessionPlanner {
  static List<SessionStep> build({
    required int minutes,
    required RevisionDay? today,
    required Map<Skill, int> levels,
    required Map<Skill, double> bands,
    required bool intensive,
    required double Function(TaskType type) minutesOf,
  }) {
    final ranked = Skill.values.toList()
      ..sort((a, b) {
        final c = (bands[a] ?? 1.0).compareTo(bands[b] ?? 1.0);
        return c != 0 ? c : a.index.compareTo(b.index);
      });
    final skill = today?.skill ?? ranked.first;
    final blocker = today?.blocker;
    final primary = PlanRoutes.taskFor(skill, blocker);
    final mode = intensive || minutes >= 60
        ? PracticeMode.timed
        : PracticeMode.guided;

    final others = ranked.where((s) => s != skill).toList();
    final List<TaskType> pool;
    final double target;
    final int maxSteps;
    if (minutes <= 10) {
      // Short, objective exercises only.
      bool short(TaskType t) => !t.isCoached && minutesOf(t) <= 5;
      pool = [
        if (short(primary)) primary,
        ..._byLength(TaskType.of(skill).where(short), minutesOf),
        for (final o in others)
          ..._byLength(TaskType.of(o).where(short), minutesOf),
      ];
      target = 7;
      maxSteps = 3;
    } else if (minutes <= 30) {
      // The day's skill as a module, a Writing or Speaking task when it is
      // one, then short review on the weakest skills.
      pool = [
        primary,
        ?_coachedFor(skill, blocker),
        ...TaskType.of(skill).where((t) => !t.isCoached),
        for (final o in others) ...TaskType.of(o).where((t) => !t.isCoached),
      ];
      target = 25;
      maxSteps = 6;
    } else {
      // Full modules: the day's skill, a Writing or Speaking task, then the
      // other skills from the weakest.
      final production = [
        skill,
        ...others,
      ].firstWhere((s) => s == Skill.writing || s == Skill.speaking);
      pool = [
        ...TaskType.of(skill).where((t) => !t.isCoached),
        ?_coachedFor(production, blocker),
        for (final o in others) ...TaskType.of(o),
      ];
      target = 50;
      maxSteps = 12;
    }

    final steps = <SessionStep>[];
    final seen = <TaskType>{};
    var total = 0.0;
    for (final t in pool) {
      if (steps.length >= maxSteps || total >= target) break;
      if (!seen.add(t)) continue;
      steps.add(SessionStep(t, levels[t.skill] ?? 1, mode));
      total += minutesOf(t);
    }
    return steps;
  }

  /// The Writing or Speaking task the plan would choose for [skill], or
  /// null for Reading and Listening.
  static TaskType? _coachedFor(Skill skill, Blocker? blocker) =>
      switch (skill) {
        Skill.speaking => TaskType.takeInterview,
        Skill.writing =>
          blocker == Blocker.socialConventions
              ? TaskType.writeEmail
              : TaskType.academicDiscussion,
        _ => null,
      };

  static List<TaskType> _byLength(
    Iterable<TaskType> types,
    double Function(TaskType) minutesOf,
  ) => types.toList()..sort((a, b) => minutesOf(a).compareTo(minutesOf(b)));

  /// Rough length of each task, used before the content is picked.
  static double typicalMinutes(TaskType t) => switch (t) {
    TaskType.completeTheWords => 3,
    TaskType.readDailyLife => 4,
    TaskType.readAcademicPassage => 7,
    TaskType.listenChooseResponse => 3,
    TaskType.listenConversation => 4,
    TaskType.listenAnnouncement => 3,
    TaskType.listenAcademicTalk => 6,
    TaskType.buildSentence => 4,
    TaskType.writeEmail => 7,
    TaskType.academicDiscussion => 10,
    TaskType.listenAndRepeat => 3,
    TaskType.takeInterview => 4,
  };
}
