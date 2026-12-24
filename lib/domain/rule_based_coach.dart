import 'models.dart';

/// Deterministic feedback used when the on-device model is not installed,
/// is busy, or returns something unusable.
///
/// Task scores use the official 0–5 task scale. The criteria paraphrase what
/// the published TOEFL scoring guides look for (elaboration, range of
/// language, accuracy, social conventions for emails; elaboration, pace and
/// language for the interview). Text measures cannot judge meaning, so these
/// scores are rough estimates meant to be checked by a teacher.
///
/// Feedback text is English, like the test itself.
class RuleBasedCoach {
  const RuleBasedCoach();

  static const connectors = {
    'however',
    'therefore',
    'furthermore',
    'moreover',
    'consequently',
    'in addition',
    'for example',
    'for instance',
    'such as',
    'because',
    'although',
    'while',
    'whereas',
    'as a result',
    'in contrast',
    'on the other hand',
    'first',
    'second',
    'finally',
    'in conclusion',
    'similarly',
    'nevertheless',
    'thus',
    'since',
    'also',
    "what's more",
  };

  static const _exampleMarkers = {
    'for example',
    'for instance',
    'such as',
    'last year',
    'last summer',
    'last semester',
    'when i',
    'in my experience',
    'once',
    'my friend',
  };

  static const _positionMarkers = {
    'i believe',
    'i think',
    'in my opinion',
    'i agree',
    'i disagree',
    'should',
    'i would argue',
    'from my perspective',
    'i support',
    'i prefer',
    'i feel',
  };

  static const _fillers = {'um', 'uh', 'erm', 'like', 'you know', 'kind of'};
  static const _greetings = {
    'dear',
    'hi',
    'hello',
    'good morning',
    'good afternoon',
  };
  static const _closings = {
    'best regards',
    'kind regards',
    'regards',
    'sincerely',
    'thank you',
    'thanks',
    'best wishes',
    'looking forward',
  };
  static const _politeForms = {
    'could you',
    'would you',
    'please',
    'i would appreciate',
    'would it be possible',
    'i was wondering',
    'can you',
  };

  // ---- Writing ------------------------------------------------------------

  CoachFeedback evaluateWriting(WritingTask task, String text) {
    final a = TextAnalysis(text);
    final isEmail = task.type == TaskType.writeEmail;
    if (a.wordCount < 5) return _blank(task.type, task.modelAnswer);

    final lengthRatio = a.wordCount / task.minWords;
    final elaboration = _clamp5(
      (lengthRatio >= 1 ? 2.5 : lengthRatio * 2.5) +
          (a.hasExample || isEmail ? 1.0 : 0) +
          (a.sentenceCount >= 5 ? 1.5 : a.sentenceCount * 0.3),
    );
    final range = _clamp5(
      (a.lexicalVariety >= 0.6 ? 2.0 : (a.lexicalVariety >= 0.5 ? 1.5 : 0.8)) +
          (a.distinctConnectors.length >= 3
              ? 2.0
              : a.distinctConnectors.length * 0.6) +
          (a.sentenceLengthSpread >= 5 ? 1.0 : 0.5),
    );
    final accuracy = _clamp5(
      5 -
          a.lowercaseSentenceStarts * 0.5 -
          a.lowercaseI * 0.5 -
          (a.averageSentenceLength > 32 ? 1.0 : 0) -
          a.repeatedConnectors.length * 0.5,
    );

    final coverage = isEmail ? _bulletCoverage(task, a) : 1.0;
    final conventions = isEmail
        ? _clamp5(
            (a.startsWithAny(_greetings) ? 1.5 : 0) +
                (a.containsAny(_closings) ? 1.5 : 0) +
                (a.containsAny(_politeForms) ? 1.0 : 0) +
                coverage,
          )
        : null;

    final engagesPeers =
        !isEmail &&
        task.studentPosts.any((p) => a.mentions(p.author.toLowerCase()));

    final rubric = [
      RubricScore('Elaboration', elaboration),
      RubricScore('Language range', range),
      RubricScore('Accuracy', accuracy),
      if (conventions != null) RubricScore('Social conventions', conventions),
    ];

    final strengths = <FeedbackPoint>[
      if (!isEmail && a.hasPosition)
        const FeedbackPoint(
          'Clear position',
          'You state where you stand early, so your contribution is easy to follow.',
          code: 'clearPosition',
        ),
      if (engagesPeers)
        const FeedbackPoint(
          'You join the discussion',
          'Referring to a classmate\'s post shows you are contributing to a real conversation.',
          code: 'joinDiscussion',
        ),
      if (a.hasExample && !isEmail)
        const FeedbackPoint(
          'Concrete support',
          'Your example or detail makes the argument convincing.',
          code: 'concreteSupport',
        ),
      if (isEmail && coverage >= 0.9)
        const FeedbackPoint(
          'Every point covered',
          'Your email addresses each thing the task asks you to do.',
          code: 'everyPointCovered',
        ),
      if (isEmail && a.containsAny(_politeForms))
        const FeedbackPoint(
          'Polite requests',
          'Phrases such as "Could you…" keep the tone appropriate for the reader.',
          code: 'politeRequests',
        ),
      if (a.distinctConnectors.length >= 3)
        const FeedbackPoint(
          'Linked ideas',
          'You use several different transitions to connect your sentences.',
          code: 'linkedIdeas',
        ),
      if (lengthRatio >= 1)
        FeedbackPoint(
          'Well developed',
          'At ${a.wordCount} words you go beyond the minimum for this task.',
          code: 'wellDeveloped',
          args: {'words': a.wordCount},
        ),
    ];
    if (strengths.isEmpty) {
      strengths.add(
        const FeedbackPoint(
          'You completed the task',
          'Writing a full answer under time pressure is the first step; now let us make it stronger.',
          code: 'completedTask',
        ),
      );
    }

    final improvements = <FeedbackPoint>[
      if (isEmail && coverage < 0.9)
        const FeedbackPoint(
          'Cover every bullet point',
          'Raters check that the email does all three things asked. Give each one at least a sentence.',
          blocker: Blocker.argumentation,
          code: 'coverBullets',
        ),
      if (isEmail && !a.startsWithAny(_greetings))
        const FeedbackPoint(
          'Open with a greeting',
          'Start with "Dear…" or "Hi…" followed by the reader\'s name or role.',
          blocker: Blocker.socialConventions,
          code: 'openGreeting',
        ),
      if (isEmail && !a.containsAny(_closings))
        const FeedbackPoint(
          'Close the email properly',
          'End with a line such as "Thank you for your help. Best regards," and your name.',
          blocker: Blocker.socialConventions,
          code: 'closeEmail',
        ),
      if (!isEmail && !a.hasPosition)
        const FeedbackPoint(
          'State your opinion first',
          'Open with one sentence that answers the professor\'s question, for example "I believe…".',
          blocker: Blocker.argumentation,
          code: 'opinionFirst',
        ),
      if (!isEmail && !a.hasExample)
        const FeedbackPoint(
          'Add a specific example',
          'Support your main reason with one concrete case introduced by "For example".',
          blocker: Blocker.argumentation,
          code: 'addExample',
        ),
      if (!isEmail && !engagesPeers && task.studentPosts.isNotEmpty)
        FeedbackPoint(
          'Respond to a classmate',
          'Mention ${task.studentPosts.first.author}\'s idea, then agree or explain why you see it differently.',
          blocker: Blocker.argumentation,
          code: 'respondClassmate',
          args: {'name': task.studentPosts.first.author},
        ),
      if (lengthRatio < 1)
        FeedbackPoint(
          'Develop your answer',
          'Aim for at least ${task.minWords} words: add a reason and explain why it matters.',
          blocker: Blocker.timeManagement,
          code: 'developAnswer',
          args: {'words': task.minWords},
        ),
      if (a.repeatedConnectors.isNotEmpty)
        FeedbackPoint(
          'Vary your transitions',
          'You repeat "${a.repeatedConnectors.first}". Alternate with "In addition", "Consequently" or "As a result".',
          blocker: Blocker.organization,
          code: 'varyTransitions',
          args: {'word': a.repeatedConnectors.first},
        ),
      if (a.lowercaseSentenceStarts + a.lowercaseI > 0)
        const FeedbackPoint(
          'Check capitalization',
          'Start every sentence with a capital letter and always write "I" in capitals.',
          blocker: Blocker.grammar,
          code: 'capitalization',
        ),
      if (a.lexicalVariety < 0.5)
        const FeedbackPoint(
          'Broaden your vocabulary',
          'Several words come back often. Use synonyms to show range.',
          blocker: Blocker.vocabulary,
          code: 'broadenVocabulary',
        ),
    ];
    _ensureTwo(improvements);

    return CoachFeedback(
      type: task.type,
      taskScore: _taskScore(rubric, cap: _lengthCap(lengthRatio)),
      rubric: rubric,
      strengths: strengths.take(3).toList(),
      improvements: improvements.take(3).toList(),
      reformulation: task.modelAnswer,
      source: FeedbackSource.rules,
    );
  }

  double _bulletCoverage(WritingTask task, TextAnalysis a) {
    if (task.bullets.isEmpty) return 1.0;
    var covered = 0;
    for (final b in task.bullets) {
      final keywords = TextAnalysis(b).words.where((w) => w.length > 4).toSet();
      if (keywords.isEmpty || keywords.any(a.words.contains)) covered++;
    }
    return covered / task.bullets.length;
  }

  // ---- Speaking: Take an Interview ----------------------------------------

  /// [answers] holds one transcript per question; [seconds] the time spoken
  /// for each.
  CoachFeedback evaluateInterview(
    InterviewSet set,
    List<String> answers,
    List<int> seconds,
  ) {
    final analyses = [for (final t in answers) TextAnalysis(t)];
    final spoken = [
      for (var i = 0; i < analyses.length; i++)
        (seconds.length > i ? seconds[i] : set.answerSeconds),
    ];
    final totalWords = analyses.fold<int>(0, (s, a) => s + a.wordCount);
    if (totalWords < 5) {
      return _blank(TaskType.takeInterview, set.modelAnswers.join('\n\n'));
    }

    final perAnswerWords = totalWords / analyses.length;
    final totalSeconds = spoken.fold<int>(0, (a, b) => a + b);
    final wpm = totalSeconds == 0 ? 0.0 : totalWords / (totalSeconds / 60);
    final fillers = analyses.fold<int>(0, (s, a) => s + a.countAny(_fillers));
    final fillerRate = totalWords == 0 ? 0.0 : fillers / totalWords;
    final usedTime = totalSeconds / (set.answerSeconds * analyses.length);
    final withExample = analyses.where((a) => a.hasExample).length;
    final withConnectors = analyses
        .where((a) => a.distinctConnectors.length >= 2)
        .length;
    final opinionAnswered = analyses.length >= 3 && analyses[2].hasPosition;

    final elaboration = _clamp5(
      (perAnswerWords >= 70 ? 2.5 : perAnswerWords / 28) +
          withExample * 0.5 +
          (usedTime >= 0.75 ? 1.0 : usedTime),
    );
    final pace = _clamp5(
      (wpm >= 100 && wpm <= 175 ? 3.0 : (wpm >= 80 ? 2.0 : 1.0)) +
          (fillerRate <= 0.04 ? 2.0 : (fillerRate <= 0.08 ? 1.0 : 0)),
    );
    final language = _clamp5(
      withConnectors * 0.75 +
          (analyses
                          .map((a) => a.lexicalVariety)
                          .fold<double>(0, (s, v) => s + v) /
                      analyses.length >=
                  0.55
              ? 2.0
              : 1.0),
    );

    final rubric = [
      RubricScore('Elaboration', elaboration),
      RubricScore('Pace & fluency', pace),
      RubricScore('Language range', language),
    ];

    final strengths = <FeedbackPoint>[
      if (wpm >= 100 && wpm <= 175)
        FeedbackPoint(
          'Conversational pace',
          'About ${wpm.round()} words per minute: natural and easy to follow.',
          code: 'conversationalPace',
          args: {'wpm': wpm.round()},
        ),
      if (withExample >= 2)
        const FeedbackPoint(
          'Personal examples',
          'You support your answers with your own experience, as the interview invites.',
          code: 'personalExamples',
        ),
      if (opinionAnswered)
        const FeedbackPoint(
          'Clear opinions',
          'When asked for your view, you state it directly before explaining.',
          code: 'clearOpinions',
        ),
      if (fillerRate <= 0.04)
        const FeedbackPoint(
          'Few hesitations',
          'Fillers such as "um" are rare and do not get in the way of meaning.',
          code: 'fewHesitations',
        ),
    ];
    if (strengths.isEmpty) {
      strengths.add(
        const FeedbackPoint(
          'You answered every question',
          'Keeping the conversation going under time pressure is the core skill. Keep practising aloud daily.',
          code: 'answeredEvery',
        ),
      );
    }

    final improvements = <FeedbackPoint>[
      if (usedTime < 0.75)
        FeedbackPoint(
          'Use the full 45 seconds',
          'You spoke for about ${(totalSeconds / analyses.length).round()} s per question. Add a reason and an example to each answer.',
          blocker: Blocker.timeManagement,
          code: 'useFullTime',
          args: {'seconds': (totalSeconds / analyses.length).round()},
        ),
      if (wpm > 0 && wpm < 100)
        const FeedbackPoint(
          'Build fluency',
          'Your pace was slow. Rehearse openers such as "The main reason is…" until they come automatically.',
          blocker: Blocker.fluency,
          code: 'buildFluency',
        ),
      if (fillerRate > 0.08)
        FeedbackPoint(
          'Reduce fillers',
          'We counted $fillers fillers. A short silent pause sounds more confident than "um".',
          blocker: Blocker.fluency,
          code: 'reduceFillers',
          args: {'count': fillers},
        ),
      if (withExample < 2)
        const FeedbackPoint(
          'Give examples',
          'The first questions ask about your experience: describe one specific moment for each.',
          blocker: Blocker.argumentation,
          code: 'giveExamples',
        ),
      if (withConnectors < 2)
        const FeedbackPoint(
          'Link your ideas',
          'Use connectors such as "because", "for example" and "on the other hand" between sentences.',
          blocker: Blocker.organization,
          code: 'linkIdeas',
        ),
    ];
    _ensureTwo(improvements);

    return CoachFeedback(
      type: TaskType.takeInterview,
      taskScore: _taskScore(rubric, cap: _lengthCap(perAnswerWords / 60)),
      rubric: rubric,
      strengths: strengths.take(3).toList(),
      improvements: improvements.take(3).toList(),
      reformulation: set.modelAnswers.join('\n\n'),
      source: FeedbackSource.rules,
    );
  }

  // ---- Helpers ------------------------------------------------------------

  static CoachFeedback _blank(TaskType type, String model) => CoachFeedback(
    type: type,
    taskScore: 0,
    rubric: const [],
    strengths: const [
      FeedbackPoint(
        'A first attempt',
        'There was almost nothing to assess this time. Try again and write or speak as much as you can.',
        code: 'firstAttempt',
      ),
    ],
    improvements: const [
      FeedbackPoint(
        'Produce a full answer',
        'A blank or very short answer scores 0. Start with one sentence that answers the question.',
        blocker: Blocker.timeManagement,
        code: 'fullAnswer',
      ),
      FeedbackPoint(
        'Use the model answer',
        'Read the reformulation below aloud, then try the task again in your own words.',
        blocker: Blocker.argumentation,
        code: 'useModel',
      ),
    ],
    reformulation: model,
    source: FeedbackSource.rules,
  );

  static double _clamp5(double v) => (v.clamp(0.0, 5.0) * 2).round() / 2;

  /// The task score is a whole number from 0 to 5, like the official scale.
  /// An underdeveloped answer cannot reach the top of the scale, however
  /// clean its sentences are. [ratio] is the length against the expected one.
  static double _lengthCap(double ratio) => ratio < 0.4
      ? 2
      : ratio < 0.7
      ? 3
      : ratio < 1
      ? 4
      : 5;

  static double _taskScore(List<RubricScore> rubric, {double cap = 5}) {
    if (rubric.isEmpty) return 0;
    final mean =
        rubric.map((r) => r.score).fold<double>(0, (a, b) => a + b) /
        rubric.length;
    return mean.round().clamp(1, cap.toInt()).toDouble();
  }

  static void _ensureTwo(List<FeedbackPoint> list) {
    const fallbacks = [
      FeedbackPoint(
        'Vary sentence structure',
        'Mix short sentences with longer ones that use "although", "which" or "because".',
        blocker: Blocker.grammar,
        code: 'varyStructure',
      ),
      FeedbackPoint(
        'Use more precise words',
        'Replace general words such as "good" or "things" with precise vocabulary.',
        blocker: Blocker.vocabulary,
        code: 'preciseWords',
      ),
    ];
    for (final f in fallbacks) {
      if (list.length >= 2) break;
      if (!list.any((p) => p.title == f.title)) list.add(f);
    }
  }
}

/// Simple text measures for English answers.
class TextAnalysis {
  TextAnalysis(String text)
    : _text = text.trim(),
      _lower = text.toLowerCase().replaceAll('’', "'") {
    words = RegExp(r"[a-z']+")
        .allMatches(_lower)
        .map((m) => m.group(0)!)
        .toList();
    sentences = _text
        .split(RegExp(r'(?<=[.!?])\s+|\n+'))
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
  }

  final String _text;
  final String _lower;
  late final List<String> words;
  late final List<String> sentences;

  int get wordCount => words.length;
  int get sentenceCount => sentences.length;

  double get averageSentenceLength =>
      sentenceCount == 0 ? 0 : wordCount / sentenceCount;

  /// Difference between the longest and shortest sentence, in words.
  int get sentenceLengthSpread {
    if (sentences.length < 2) return 0;
    final lengths = sentences.map((s) => TextAnalysis._count(s)).toList()
      ..sort();
    return lengths.last - lengths.first;
  }

  static int _count(String s) => RegExp(r"[A-Za-z']+").allMatches(s).length;

  /// Distinct words over total words.
  double get lexicalVariety =>
      wordCount == 0 ? 0 : words.toSet().length / wordCount;

  bool get hasExample => containsAny(RuleBasedCoach._exampleMarkers);
  bool get hasPosition {
    final opening = sentences.take(2).join(' ').toLowerCase();
    return RuleBasedCoach._positionMarkers.any(opening.contains);
  }

  Set<String> get distinctConnectors =>
      RuleBasedCoach.connectors.where((c) => occurrences(c) > 0).toSet();

  /// Formal connectors used three times or more, or long ones twice.
  List<String> get repeatedConnectors => RuleBasedCoach.connectors
      .where(
        (c) => !const {
          'because',
          'while',
          'since',
          'also',
          'first',
          'second',
        }.contains(c),
      )
      .where(
        (c) => occurrences(c) >= 3 || (c.length > 8 && occurrences(c) >= 2),
      )
      .toList();

  int get lowercaseSentenceStarts =>
      sentences.where((s) => RegExp(r'^[a-z]').hasMatch(s)).length;

  int get lowercaseI =>
      RegExp(r"(^|\s)i('m|'ve|'d|'ll)?(\s|$)").allMatches(_text).length;

  bool startsWithAny(Set<String> phrases) =>
      phrases.any((p) => _lower.trimLeft().startsWith(p));

  bool mentions(String word) => occurrences(word) > 0;

  int countAny(Set<String> phrases) =>
      phrases.fold(0, (sum, p) => sum + occurrences(p));

  bool containsAny(Set<String> phrases) =>
      phrases.any((p) => occurrences(p) > 0);

  int occurrences(String phrase) =>
      RegExp('\\b${RegExp.escape(phrase)}\\b').allMatches(_lower).length;
}
