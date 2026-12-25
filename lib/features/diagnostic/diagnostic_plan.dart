import 'dart:math';

import '../../data/content_repository.dart';
import '../../domain/models.dart';
import '../tasks/task_kit.dart';

/// The condensed diagnostic: one or two tasks per skill at middle levels,
/// timed like the test.
abstract final class DiagnosticPlan {
  static const steps = <(TaskType, int)>[
    (TaskType.completeTheWords, 2),
    (TaskType.readAcademicPassage, 3),
    (TaskType.listenConversation, 2),
    (TaskType.listenAcademicTalk, 3),
    (TaskType.buildSentence, 3),
    (TaskType.writeEmail, 3),
    (TaskType.listenAndRepeat, 2),
    (TaskType.takeInterview, 3),
  ];

  /// The steps with items drawn at random among those at the right level,
  /// so no two learners take the same diagnostic; items in [seen] (a
  /// previous diagnostic, practice) come last.
  static List<TaskContent> draw(
    ContentBank bank, {
    Set<String> seen = const {},
    Random? random,
  }) {
    final rng = random ?? Random();
    return [
      for (final (type, level) in steps)
        pickContent(
          bank,
          type,
          level,
          seen: seen,
          buildSentenceCount: 3,
          random: rng,
        ),
    ];
  }

  /// About how long the diagnostic takes.
  static int minutes(ContentBank bank) =>
      (draw(bank, random: Random(0)).fold<int>(0, (n, c) => n + c.seconds) / 60)
          .ceil();
}

/// What the results screen shows.
class DiagnosticResult {
  const DiagnosticResult({required this.groupId});

  /// The analysis group holding the scores; Writing and Speaking fill in
  /// as their analyses finish.
  final String groupId;
}
