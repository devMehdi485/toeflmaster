import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/content_repository.dart';
import '../../domain/adaptive_engine.dart';
import '../../domain/models.dart';
import '../../domain/score_mapper.dart';
import '../../services/analysis/analysis_models.dart';
import '../../services/sound_service.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';

/// One answer to show again on the result screen.
class ReviewItem {
  const ReviewItem({
    required this.prompt,
    required this.correct,
    this.yourAnswer,
    this.correctAnswer,
    this.explanation,
    this.blocker,
  });

  final String prompt;
  final bool correct;
  final String? yourAnswer;
  final String? correctAnswer;
  final String? explanation;
  final Blocker? blocker;
}

/// What a finished task hands back: the record to store and the answers.
class TaskOutcome {
  const TaskOutcome({
    required SessionRecord this.record,
    this.review = const [],
  }) : analysisId = null;

  /// A Writing or Speaking answer now being analysed in the background:
  /// its result is recorded by the analysis service when it is ready.
  const TaskOutcome.analysing(String this.analysisId)
    : record = null,
      review = const [];

  final SessionRecord? record;
  final String? analysisId;
  final List<ReviewItem> review;
}

/// The bank item(s) one task runs on.
sealed class TaskContent {
  const TaskContent();
  TaskType get type;
  int get level;
  String get title;
  List<String> get ids;

  /// Expected duration, for section and diagnostic estimates.
  int get seconds;
}

class CompleteWordsContent extends TaskContent {
  const CompleteWordsContent(this.item);
  final CompleteWordsItem item;
  @override
  TaskType get type => TaskType.completeTheWords;
  @override
  int get level => item.level;
  @override
  String get title => item.title;
  @override
  List<String> get ids => [item.id];
  @override
  int get seconds => item.timeLimitSec;
}

/// Reading and Listening sets. Listen and Choose a Response groups several
/// one-question sets, each with its own audio.
class ChoiceContent extends TaskContent {
  const ChoiceContent(this.sets);
  final List<ComprehensionSet> sets;
  @override
  TaskType get type => sets.first.type;
  @override
  int get level => sets.first.level;
  @override
  String get title => sets.length == 1 ? sets.first.title : type.officialName;
  @override
  List<String> get ids => [for (final s in sets) s.id];
  @override
  int get seconds => sets.fold(
    0,
    (n, set) =>
        n +
        set.timeLimitSec +
        (set.skill == Skill.listening ? _audioSeconds(set) : 0),
  );

  static int _audioSeconds(ComprehensionSet s) =>
      (s.lines.fold<int>(0, (n, l) => n + l.text.split(' ').length) / 2.5)
          .round();
}

class BuildSentenceContent extends TaskContent {
  const BuildSentenceContent(this.items, this.level);
  final List<BuildSentenceItem> items;
  @override
  final int level;
  @override
  TaskType get type => TaskType.buildSentence;
  @override
  String get title => TaskType.buildSentence.officialName;
  @override
  List<String> get ids => [for (final i in items) i.id];
  @override
  int get seconds => items.length * 36;
}

class WritingContent extends TaskContent {
  const WritingContent(this.task);
  final WritingTask task;
  @override
  TaskType get type => task.type;
  @override
  int get level => task.level;
  @override
  String get title => task.title;
  @override
  List<String> get ids => [task.id];
  @override
  int get seconds => task.timeLimitSec;
}

class RepeatContent extends TaskContent {
  const RepeatContent(this.set);
  final RepeatSet set;
  @override
  TaskType get type => TaskType.listenAndRepeat;
  @override
  int get level => set.level;
  @override
  String get title => set.title;
  @override
  List<String> get ids => [set.id];
  @override
  int get seconds =>
      set.sentences.fold(0, (n, s) => n + RepeatSet.answerSeconds(s) + 6);
}

class InterviewContent extends TaskContent {
  const InterviewContent(this.set);
  final InterviewSet set;
  @override
  TaskType get type => TaskType.takeInterview;
  @override
  int get level => set.level;
  @override
  String get title => set.title;
  @override
  List<String> get ids => [set.id];
  @override
  int get seconds => set.questions.length * (set.answerSeconds + 10);
}

/// The bank item(s) for [type] closest to [level], new ones first. With
/// [random], equally good items are drawn at random.
TaskContent pickContent(
  ContentBank bank,
  TaskType type,
  int level, {
  Set<String> seen = const {},
  int buildSentenceCount = 5,
  Random? random,
}) => switch (type) {
  TaskType.completeTheWords => CompleteWordsContent(
    bank.completeWordsFor(level, seen: seen, random: random),
  ),
  TaskType.buildSentence => BuildSentenceContent(
    bank.buildSentencesFor(
      level,
      count: buildSentenceCount,
      seen: seen,
      random: random,
    ),
    level,
  ),
  TaskType.writeEmail || TaskType.academicDiscussion => WritingContent(
    bank.writingFor(type, level, seen: seen, random: random),
  ),
  TaskType.listenAndRepeat => RepeatContent(
    bank.repeatFor(level, seen: seen, random: random),
  ),
  TaskType.takeInterview => InterviewContent(
    bank.interviewFor(level, seen: seen, random: random),
  ),
  TaskType.listenChooseResponse => ChoiceContent(
    bank.setsFor(type, level, count: 4, seen: seen, random: random)
      ..sort((a, b) => a.level.compareTo(b.level)),
  ),
  _ => ChoiceContent([bank.setFor(type, level, seen: seen, random: random)]),
};

/// The content made of the bank items [ids] (as in [TaskContent.ids]), or
/// null if one of them is no longer in the bank.
TaskContent? contentFromIds(
  ContentBank bank,
  TaskType type,
  List<String> ids, {
  required int level,
}) {
  if (ids.isEmpty) return null;
  T? find<T>(List<T> items, String Function(T) idOf, String id) {
    for (final i in items) {
      if (idOf(i) == id) return i;
    }
    return null;
  }

  switch (type) {
    case TaskType.completeTheWords:
      final item = find(bank.completeWords, (i) => i.id, ids.first);
      return item == null ? null : CompleteWordsContent(item);
    case TaskType.buildSentence:
      final items = [
        for (final id in ids) find(bank.buildSentences, (i) => i.id, id),
      ];
      if (items.contains(null)) return null;
      return BuildSentenceContent(items.cast<BuildSentenceItem>(), level);
    case TaskType.writeEmail || TaskType.academicDiscussion:
      final task = find(bank.writingOf(type), (t) => t.id, ids.first);
      return task == null ? null : WritingContent(task);
    case TaskType.listenAndRepeat:
      final set = find(bank.repeats, (r) => r.id, ids.first);
      return set == null ? null : RepeatContent(set);
    case TaskType.takeInterview:
      final set = find(bank.interviews, (r) => r.id, ids.first);
      return set == null ? null : InterviewContent(set);
    default:
      final sets = [
        for (final id in ids) find(bank.setsOf(type), (s) => s.id, id),
      ];
      if (sets.contains(null)) return null;
      return ChoiceContent(sets.cast<ComprehensionSet>());
  }
}

/// Builds the record for a task scored by right answers.
SessionRecord objectiveRecord(
  TaskContent content, {
  required num correct,
  required num total,
  required Iterable<Blocker> missed,
}) => SessionRecord(
  type: content.type,
  title: content.title,
  level: content.level,
  band: ScoreMapper.bandFromAccuracy(
    correct: correct,
    total: total,
    level: content.level,
  ),
  createdAt: DateTime.now(),
  points: correct.toDouble(),
  maxPoints: total.toDouble(),
  blockers: AdaptiveEngine.dominantBlockers(missed.toList(), limit: 2),
  contentIds: content.ids,
);

/// Builds the record for a coached task.
SessionRecord coachedRecord(TaskContent content, CoachFeedback feedback) =>
    SessionRecord(
      type: content.type,
      title: content.title,
      level: content.level,
      band: ScoreMapper.bandFromTaskScore(feedback.taskScore),
      createdAt: DateTime.now(),
      points: feedback.taskScore,
      maxPoints: 5,
      blockers: <Blocker>{for (final p in feedback.improvements) ?p.blocker}
          .take(2)
          .toList(),
      feedback: feedback,
      contentIds: content.ids,
    );

/// Exam bar from the mockups: close button, badge, optional timer.
class TaskFrame extends StatelessWidget {
  const TaskFrame({
    super.key,
    required this.badge,
    required this.onQuit,
    required this.body,
    this.countdown,
    this.bottom,
  });

  final String badge;
  final VoidCallback onQuit;
  final Widget body;
  final Countdown? countdown;
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) onQuit();
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          titleSpacing: Space.page,
          title: Row(
            children: [
              CircleIconButton(
                icon: Icons.close,
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                onPressed: onQuit,
              ),
              const SizedBox(width: Space.sm),
              Expanded(child: Center(child: Pill.royal(context, badge))),
              const SizedBox(width: Space.sm),
              if (countdown != null)
                TimerPill(countdown: countdown!)
              else
                const SizedBox(width: 40),
            ],
          ),
        ),
        body: SafeArea(bottom: bottom == null, child: body),
        bottomNavigationBar: bottom,
      ),
    );
  }
}

/// Title block at the top of a task: official name and the instruction.
class TaskIntro extends StatelessWidget {
  const TaskIntro({super.key, required this.type, required this.instruction});
  final TaskType type;
  final String instruction;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          type.officialName.toUpperCase(),
          style: context.text.labelSmall?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: Space.xs),
        Text(instruction, style: context.text.bodyMedium),
      ],
    );
  }
}

const optionLetters = ['A', 'B', 'C', 'D', 'E', 'F'];

/// Common parameters of every task view.
class TaskViewArgs {
  const TaskViewArgs({
    required this.mode,
    required this.badge,
    required this.onDone,
    required this.onQuit,
    this.onSkip,
    this.purpose = AnalysisPurpose.practice,
    this.groupId,
  });

  final PracticeMode mode;
  final String badge;
  final ValueChanged<TaskOutcome> onDone;
  final VoidCallback onQuit;

  /// How an analysed answer is recorded, and the diagnostic or section it
  /// belongs to.
  final AnalysisPurpose purpose;
  final String? groupId;

  /// Moves past a task that cannot run (no microphone) without scoring it.
  /// Without it, skipping leaves the task like quitting does.
  final VoidCallback? onSkip;

  VoidCallback get skip => onSkip ?? onQuit;

  bool get guided => mode == PracticeMode.guided;
}

/// Interface sounds of the exercises. A soft chime for a right answer in
/// guided practice; nothing for a wrong one.
abstract final class TaskSounds {
  static SoundService _of(BuildContext context) => ProviderScope.containerOf(
    context,
    listen: false,
  ).read(soundServiceProvider);

  static void select(BuildContext context) => _of(context).play(Sfx.select);

  static void checked(BuildContext context, {required bool right}) {
    if (right) _of(context).play(Sfx.correct);
  }
}
