/// Core domain types shared by content, scoring, coaching and storage.
///
/// Task types follow the updated TOEFL iBT (2026) structure: Reading,
/// Listening, Writing and Speaking, in that order, each with its own task
/// types.
library;

enum Skill { reading, listening, writing, speaking }

enum TaskType {
  completeTheWords(Skill.reading),
  readDailyLife(Skill.reading),
  readAcademicPassage(Skill.reading),
  listenChooseResponse(Skill.listening),
  listenConversation(Skill.listening),
  listenAnnouncement(Skill.listening),
  listenAcademicTalk(Skill.listening),
  buildSentence(Skill.writing),
  writeEmail(Skill.writing),
  academicDiscussion(Skill.writing),
  listenAndRepeat(Skill.speaking),
  takeInterview(Skill.speaking);

  const TaskType(this.skill);
  final Skill skill;

  static List<TaskType> of(Skill skill) =>
      values.where((t) => t.skill == skill).toList();

  /// Tasks scored by the AI coach (or its rule-based fallback) on 0–5.
  bool get isCoached =>
      this == writeEmail || this == academicDiscussion || this == takeInterview;
}

/// A recurring obstacle the app diagnoses, rather than only marking answers.
enum Blocker {
  timeManagement,
  fluency,
  argumentation,
  organization,
  vocabulary,
  grammar,
  detailComprehension,
  inference,
  socialConventions,
  intelligibility,
}

/// Guided practice shows hints and explains each answer at once;
/// timed practice runs the clock and explains at the end.
enum PracticeMode { guided, timed }

Blocker _blocker(Object? name) =>
    Blocker.values.asNameMap()[name as String? ?? ''] ??
    Blocker.detailComprehension;

class ChoiceQuestion {
  const ChoiceQuestion({
    required this.id,
    required this.prompt,
    required this.options,
    required this.answerIndex,
    required this.explanation,
    required this.blocker,
    this.hint,
  });

  final String id;
  final String prompt;
  final List<String> options;
  final int answerIndex;
  final String explanation;
  final Blocker blocker;
  final String? hint;

  /// This question with its explanation and hint in another language
  /// (missing translations keep the English text).
  ChoiceQuestion translated(Map<String, String>? t) => t == null
      ? this
      : ChoiceQuestion(
          id: id,
          prompt: prompt,
          options: options,
          answerIndex: answerIndex,
          explanation: t['explanation'] ?? explanation,
          blocker: blocker,
          hint: t['hint'] ?? hint,
        );

  factory ChoiceQuestion.fromJson(Map<String, dynamic> j) => ChoiceQuestion(
    id: j['id'] as String,
    prompt: j['prompt'] as String,
    options: (j['options'] as List).cast<String>(),
    answerIndex: j['answer'] as int,
    explanation: j['explanation'] as String,
    blocker: _blocker(j['blocker']),
    hint: j['hint'] as String?,
  );
}

/// One line of a listening script. [speaker] picks the synthetic voice.
class ScriptLine {
  const ScriptLine(this.text, {this.speaker});
  final String? speaker;
  final String text;

  factory ScriptLine.fromJson(Object j) => j is String
      ? ScriptLine(j)
      : ScriptLine(
          (j as Map<String, dynamic>)['text'] as String,
          speaker: j['speaker'] as String?,
        );
}

/// Read in Daily Life, Read an Academic Passage, and every Listening task:
/// a text or script followed by multiple-choice questions.
class ComprehensionSet {
  const ComprehensionSet({
    required this.id,
    required this.type,
    required this.level,
    required this.title,
    required this.context,
    required this.lines,
    required this.questions,
    required this.timeLimitSec,
    this.audio,
  });

  final String id;
  final TaskType type;

  /// Difficulty from 1 to 5.
  final int level;
  final String title;

  /// The instruction shown first, such as "Read a notice." or
  /// "Listen to an announcement in a classroom."
  final String context;

  /// Reading: the paragraphs. Listening: the script read aloud by
  /// text-to-speech, shown only as a transcript in guided mode.
  final List<ScriptLine> lines;
  final List<ChoiceQuestion> questions;
  final int timeLimitSec;

  /// Listening: a recording of [lines], as an asset path. Without one, the
  /// script is read by text-to-speech.
  final String? audio;

  Skill get skill => type.skill;

  ComprehensionSet withQuestions(List<ChoiceQuestion> questions) =>
      ComprehensionSet(
        id: id,
        type: type,
        level: level,
        title: title,
        context: context,
        lines: lines,
        questions: questions,
        timeLimitSec: timeLimitSec,
        audio: audio,
      );

  factory ComprehensionSet.fromJson(Map<String, dynamic> j) => ComprehensionSet(
    id: j['id'] as String,
    type: TaskType.values.byName(j['type'] as String),
    level: j['level'] as int,
    title: j['title'] as String,
    context: j['context'] as String? ?? '',
    lines: (j['lines'] as List)
        .map((l) => ScriptLine.fromJson(l as Object))
        .toList(),
    questions: (j['questions'] as List)
        .map((q) => ChoiceQuestion.fromJson(q as Map<String, dynamic>))
        .toList(),
    timeLimitSec: j['timeLimitSec'] as int,
    audio: j['audio'] as String?,
  );
}

/// One word of a Complete the Words paragraph.
class WordGap {
  const WordGap(this.shown, this.missing);
  final String shown;
  final String missing;
  String get full => shown + missing;
}

/// Complete the Words: a short academic paragraph in which the second half
/// of every second word is removed. In the JSON, `mi[ght]` marks a gap with
/// "mi" shown and "ght" to type.
class CompleteWordsItem {
  CompleteWordsItem({
    required this.id,
    required this.level,
    required this.title,
    required this.text,
    required this.timeLimitSec,
  }) : segments = parse(text);

  final String id;
  final int level;
  final String title;
  final String text;
  final int timeLimitSec;

  /// Plain strings and [WordGap]s, in reading order.
  final List<Object> segments;

  List<WordGap> get gaps => segments.whereType<WordGap>().toList();

  static final _gap = RegExp(r"([A-Za-z']*)\[([A-Za-z']+)\]");

  static List<Object> parse(String text) {
    final out = <Object>[];
    var last = 0;
    for (final m in _gap.allMatches(text)) {
      if (m.start > last) out.add(text.substring(last, m.start));
      out.add(WordGap(m.group(1)!, m.group(2)!));
      last = m.end;
    }
    if (last < text.length) out.add(text.substring(last));
    return out;
  }

  factory CompleteWordsItem.fromJson(Map<String, dynamic> j) =>
      CompleteWordsItem(
        id: j['id'] as String,
        level: j['level'] as int,
        title: j['title'] as String,
        text: j['text'] as String,
        timeLimitSec: j['timeLimitSec'] as int? ?? 180,
      );
}

/// Build a Sentence: reorder chunks into a reply to [prompt].
class BuildSentenceItem {
  const BuildSentenceItem({
    required this.id,
    required this.level,
    required this.prompt,
    required this.prefix,
    required this.suffix,
    required this.answer,
    required this.distractors,
    required this.explanation,
  });

  final String id;
  final int level;

  /// The first speaker's sentence.
  final String prompt;

  /// Words already in place before and after the blanks.
  final String prefix;
  final String suffix;

  /// The chunks in the correct order.
  final List<String> answer;

  /// Chunks that do not belong in the sentence.
  final List<String> distractors;
  final String explanation;

  String get fullAnswer => [prefix, ...answer, suffix]
      .where((s) => s.isNotEmpty)
      .join(' ')
      .replaceAll(' .', '.')
      .replaceAll(' ?', '?');

  bool isCorrect(List<String> chunks) =>
      chunks.length == answer.length &&
      Iterable<int>.generate(answer.length)
          .every((i) => chunks[i] == answer[i]);

  BuildSentenceItem translated(Map<String, String>? t) =>
      t?['explanation'] == null
      ? this
      : BuildSentenceItem(
          id: id,
          level: level,
          prompt: prompt,
          prefix: prefix,
          suffix: suffix,
          answer: answer,
          distractors: distractors,
          explanation: t!['explanation']!,
        );

  factory BuildSentenceItem.fromJson(Map<String, dynamic> j) =>
      BuildSentenceItem(
        id: j['id'] as String,
        level: j['level'] as int,
        prompt: j['prompt'] as String,
        prefix: j['prefix'] as String? ?? '',
        suffix: j['suffix'] as String? ?? '',
        answer: (j['answer'] as List).cast<String>(),
        distractors: ((j['distractors'] as List?) ?? const []).cast<String>(),
        explanation: j['explanation'] as String? ?? '',
      );
}

class DiscussionPost {
  const DiscussionPost(this.author, this.text);
  final String author;
  final String text;

  factory DiscussionPost.fromJson(Map<String, dynamic> j) =>
      DiscussionPost(j['author'] as String, j['text'] as String);
}

/// Write an Email or Write for an Academic Discussion.
class WritingTask {
  const WritingTask({
    required this.id,
    required this.type,
    required this.level,
    required this.title,
    required this.scenario,
    required this.bullets,
    required this.modelAnswer,
    required this.timeLimitSec,
    required this.minWords,
    this.emailTo,
    this.emailSubject,
    this.professor,
    this.studentPosts = const [],
  });

  final String id;
  final TaskType type;
  final int level;
  final String title;

  /// Email: the situation. Discussion: the class context.
  final String scenario;

  /// Email: the three things to do. Discussion: the instructions.
  final List<String> bullets;

  /// A strong sample answer, used as the reformulation when the AI model
  /// is not available.
  final String modelAnswer;
  final int timeLimitSec;
  final int minWords;
  final String? emailTo;
  final String? emailSubject;
  final DiscussionPost? professor;
  final List<DiscussionPost> studentPosts;

  /// The text the learner answers, for the coach prompt.
  String get promptText => type == TaskType.writeEmail
      ? '$scenario\nIn your email: ${bullets.join(' ')}'
      : '${professor?.author}: ${professor?.text}\n'
            '${studentPosts.map((p) => '${p.author}: ${p.text}').join('\n')}';

  factory WritingTask.fromJson(Map<String, dynamic> j) {
    final type = TaskType.values.byName(j['type'] as String);
    return WritingTask(
      id: j['id'] as String,
      type: type,
      level: j['level'] as int,
      title: j['title'] as String,
      scenario: j['scenario'] as String,
      bullets: ((j['bullets'] as List?) ?? const []).cast<String>(),
      modelAnswer: j['modelAnswer'] as String,
      timeLimitSec:
          j['timeLimitSec'] as int? ??
          (type == TaskType.writeEmail ? 420 : 600),
      minWords:
          j['minWords'] as int? ?? (type == TaskType.writeEmail ? 80 : 100),
      emailTo: j['emailTo'] as String?,
      emailSubject: j['emailSubject'] as String?,
      professor: j['professor'] == null
          ? null
          : DiscussionPost.fromJson(j['professor'] as Map<String, dynamic>),
      studentPosts: ((j['students'] as List?) ?? const [])
          .map((p) => DiscussionPost.fromJson(p as Map<String, dynamic>))
          .toList(),
    );
  }
}

/// Listen and Repeat: seven sentences in one scenario, getting longer.
class RepeatSet {
  const RepeatSet({
    required this.id,
    required this.level,
    required this.title,
    required this.scenario,
    required this.sentences,
    this.audio = const [],
  });

  final String id;
  final int level;
  final String title;
  final String scenario;
  final List<String> sentences;

  /// Recordings of [sentences], in the same order, or empty for
  /// text-to-speech.
  final List<String> audio;

  /// The recording of sentence [i], if there is one.
  String? audioAt(int i) => i < audio.length ? audio[i] : null;

  /// Seconds allowed to repeat a sentence: 8 to 12 depending on length.
  static int answerSeconds(String sentence) {
    final words = sentence.split(RegExp(r'\s+')).length;
    return (6 + words * 0.5).round().clamp(8, 12);
  }

  factory RepeatSet.fromJson(Map<String, dynamic> j) => RepeatSet(
    id: j['id'] as String,
    level: j['level'] as int,
    title: j['title'] as String,
    scenario: j['scenario'] as String,
    sentences: (j['sentences'] as List).cast<String>(),
    audio: ((j['audio'] as List?) ?? const []).cast<String>(),
  );
}

/// Take an Interview: four questions, 45 seconds each.
class InterviewSet {
  const InterviewSet({
    required this.id,
    required this.level,
    required this.title,
    required this.scenario,
    required this.questions,
    required this.modelAnswers,
    this.answerSeconds = 45,
    this.audio = const [],
  });

  final String id;
  final int level;
  final String title;
  final String scenario;
  final List<String> questions;
  final List<String> modelAnswers;
  final int answerSeconds;

  /// Recordings of [questions], in the same order, or empty for
  /// text-to-speech.
  final List<String> audio;

  /// The recording of question [i], if there is one.
  String? audioAt(int i) => i < audio.length ? audio[i] : null;

  factory InterviewSet.fromJson(Map<String, dynamic> j) => InterviewSet(
    id: j['id'] as String,
    level: j['level'] as int,
    title: j['title'] as String,
    scenario: j['scenario'] as String,
    questions: (j['questions'] as List).cast<String>(),
    modelAnswers: (j['modelAnswers'] as List).cast<String>(),
    answerSeconds: j['answerSeconds'] as int? ?? 45,
    audio: ((j['audio'] as List?) ?? const []).cast<String>(),
  );
}

/// One criterion of a coached answer, scored 0–5 like the task itself.
class RubricScore {
  const RubricScore(this.criterion, this.score);
  final String criterion;
  final double score;

  Map<String, dynamic> toJson() => {'criterion': criterion, 'score': score};
  factory RubricScore.fromJson(Map<String, dynamic> j) =>
      RubricScore(j['criterion'] as String, (j['score'] as num).toDouble());
}

class FeedbackPoint {
  const FeedbackPoint(
    this.title,
    this.detail, {
    this.blocker,
    this.code,
    this.args = const {},
  });

  /// English text, kept for storage and for points without a [code].
  final String title;
  final String detail;
  final Blocker? blocker;

  /// Set by the rubric coach: the interface shows the translation of this
  /// point (ui/feedback_text.dart) in the learner's language, with [args]
  /// filled in. Points written by the analysis engine have no code: they
  /// are already in the learner's language.
  final String? code;
  final Map<String, Object> args;

  Map<String, dynamic> toJson() => {
    'title': title,
    'detail': detail,
    if (blocker != null) 'blocker': blocker!.name,
    if (code != null) 'code': code,
    if (args.isNotEmpty) 'args': args,
  };
  factory FeedbackPoint.fromJson(Map<String, dynamic> j) => FeedbackPoint(
    j['title'] as String,
    j['detail'] as String,
    blocker: j['blocker'] == null ? null : _blocker(j['blocker']),
    code: j['code'] as String?,
    args:
        (j['args'] as Map<String, dynamic>?)?.cast<String, Object>() ??
        const {},
  );
}

/// Who wrote the feedback: the server's analysis engine, the offline pack on
/// the phone, or the rubric.
enum FeedbackSource { onDeviceModel, rules, analysisEngine }

/// Coach output in the three parts the product promises: what went well,
/// two or three priority improvements, and a model reformulation.
class CoachFeedback {
  const CoachFeedback({
    required this.type,
    required this.taskScore,
    required this.rubric,
    required this.strengths,
    required this.improvements,
    required this.reformulation,
    required this.source,
  });

  final TaskType type;

  /// The task score on the official 0–5 task scale.
  final double taskScore;
  final List<RubricScore> rubric;
  final List<FeedbackPoint> strengths;
  final List<FeedbackPoint> improvements;
  final String reformulation;
  final FeedbackSource source;

  Skill get skill => type.skill;

  Map<String, dynamic> toJson() => {
    'type': type.name,
    'taskScore': taskScore,
    'rubric': rubric.map((r) => r.toJson()).toList(),
    'strengths': strengths.map((p) => p.toJson()).toList(),
    'improvements': improvements.map((p) => p.toJson()).toList(),
    'reformulation': reformulation,
    'source': source.name,
  };

  factory CoachFeedback.fromJson(Map<String, dynamic> j) => CoachFeedback(
    type: TaskType.values.byName(j['type'] as String),
    taskScore: (j['taskScore'] as num).toDouble(),
    rubric: (j['rubric'] as List)
        .map((r) => RubricScore.fromJson(r as Map<String, dynamic>))
        .toList(),
    strengths: (j['strengths'] as List)
        .map((p) => FeedbackPoint.fromJson(p as Map<String, dynamic>))
        .toList(),
    improvements: (j['improvements'] as List)
        .map((p) => FeedbackPoint.fromJson(p as Map<String, dynamic>))
        .toList(),
    reformulation: j['reformulation'] as String,
    source: FeedbackSource.values.byName(j['source'] as String),
  );
}

/// The result of one practice task or series, as stored in history.
class SessionRecord {
  const SessionRecord({
    this.id,
    this.uuid,
    required this.type,
    required this.title,
    required this.level,
    required this.band,
    required this.createdAt,
    required this.points,
    required this.maxPoints,
    this.blockers = const [],
    this.feedback,
    this.contentIds = const [],
  });

  final int? id;

  /// Id shared with the server, set when the record is stored.
  final String? uuid;
  final TaskType type;
  final String title;

  /// Ids of the bank items practised, so the next pick favours new ones.
  final List<String> contentIds;
  final int level;

  /// Estimated band (1–6) for this piece of work.
  final double band;
  final DateTime createdAt;

  /// Raw points earned: correct answers, or a 0–5 task score.
  final double points;
  final double maxPoints;
  final List<Blocker> blockers;
  final CoachFeedback? feedback;

  Skill get skill => type.skill;
  double get accuracy => maxPoints <= 0 ? 0 : points / maxPoints;
}

class RevisionDay {
  const RevisionDay({
    required this.day,
    required this.skill,
    required this.focus,
    required this.blocker,
    this.done = false,
  });

  /// 1 to 7.
  final int day;
  final Skill skill;
  final Blocker? blocker;

  /// An activity key from `RevisionFocus`, shown as localized text.
  final String focus;
  final bool done;

  RevisionDay copyWith({bool? done}) => RevisionDay(
    day: day,
    skill: skill,
    focus: focus,
    blocker: blocker,
    done: done ?? this.done,
  );

  Map<String, dynamic> toJson() => {
    'day': day,
    'skill': skill.name,
    'focus': focus,
    'blocker': blocker?.name,
    'done': done,
  };

  factory RevisionDay.fromJson(Map<String, dynamic> j) => RevisionDay(
    day: j['day'] as int,
    skill: Skill.values.byName(j['skill'] as String),
    focus: j['focus'] as String,
    blocker: j['blocker'] == null ? null : _blocker(j['blocker']),
    done: j['done'] as bool? ?? false,
  );
}
