// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'Home';

  @override
  String get navPractice => 'Practice';

  @override
  String get navCoach => 'AI Coach';

  @override
  String get navStats => 'Stats';

  @override
  String get navSettings => 'Settings';

  @override
  String get actionContinue => 'Continue';

  @override
  String get actionNext => 'Next';

  @override
  String get actionPrevious => 'Previous';

  @override
  String get actionSubmit => 'Submit';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionRetry => 'Try again';

  @override
  String get actionStart => 'Start';

  @override
  String get actionSkip => 'Skip';

  @override
  String get backToDashboard => 'Back to Dashboard';

  @override
  String get pedagogicalEstimate => 'Pedagogical Estimate';

  @override
  String get notOfficial => 'Pedagogical Estimate • Not Official';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'Approx. $score / 120 (2026 scale)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return 'Level $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'Lvl $level/5';
  }

  @override
  String get adaptive => 'Adaptive';

  @override
  String get quitTitle => 'Leave this exercise?';

  @override
  String get quitBody => 'Your answers will not be saved.';

  @override
  String get quitLeave => 'Leave';

  @override
  String get quitStay => 'Stay';

  @override
  String get loadError => 'The content could not be loaded.';

  @override
  String get skillReading => 'Reading';

  @override
  String get skillListening => 'Listening';

  @override
  String get skillWriting => 'Writing';

  @override
  String get skillSpeaking => 'Speaking';

  @override
  String get taskDescCompleteTheWords =>
      'Fill in the missing letters of words in a paragraph.';

  @override
  String get taskDescReadDailyLife =>
      'Short everyday texts: notices, messages, schedules.';

  @override
  String get taskDescReadAcademicPassage =>
      'An academic passage of about 200 words, 5 questions.';

  @override
  String get taskDescListenChooseResponse =>
      'Hear one sentence and choose the best reply.';

  @override
  String get taskDescListenConversation => 'A short conversation, 2 questions.';

  @override
  String get taskDescListenAnnouncement =>
      'A campus or class announcement, 2 questions.';

  @override
  String get taskDescListenAcademicTalk => 'A short lecture, 4 questions.';

  @override
  String get taskDescBuildSentence =>
      'Put the words in order to make a correct reply.';

  @override
  String get taskDescWriteEmail => 'Write an email in 7 minutes.';

  @override
  String get taskDescAcademicDiscussion =>
      'Join a class discussion in 10 minutes.';

  @override
  String get taskDescListenAndRepeat =>
      'Repeat 7 sentences exactly as you hear them.';

  @override
  String get taskDescTakeInterview =>
      'Answer 4 interview questions, 45 seconds each.';

  @override
  String get blockerTimeManagement => 'Time management';

  @override
  String get blockerFluency => 'Fluency';

  @override
  String get blockerArgumentation => 'Argumentation';

  @override
  String get blockerOrganization => 'Organization';

  @override
  String get blockerVocabulary => 'Vocabulary';

  @override
  String get blockerGrammar => 'Grammar';

  @override
  String get blockerDetailComprehension => 'Detail comprehension';

  @override
  String get blockerInference => 'Inference';

  @override
  String get blockerSocialConventions => 'Tone and conventions';

  @override
  String get blockerIntelligibility => 'Intelligibility';

  @override
  String get blockerTipTimeManagement =>
      'You run short of time or rush the end. Train with the timer and move on from items that block you.';

  @override
  String get blockerTipFluency =>
      'Pauses and fillers cut your answers short. Practise speaking for the full time without stopping.';

  @override
  String get blockerTipArgumentation =>
      'State a clear position, then support it with a reason and a concrete example.';

  @override
  String get blockerTipOrganization =>
      'Link your ideas with connectors and keep one main idea per sentence.';

  @override
  String get blockerTipVocabulary =>
      'Unknown words block your understanding. Learn words in context and reuse synonyms.';

  @override
  String get blockerTipGrammar =>
      'Grammar slips lower your accuracy. Check verb forms, agreement and word order.';

  @override
  String get blockerTipDetailComprehension =>
      'You miss specific details. Find the exact sentence that answers before choosing.';

  @override
  String get blockerTipInference =>
      'Implied meaning trips you up. Ask what the speaker suggests, not only what is said.';

  @override
  String get blockerTipSocialConventions =>
      'Match the tone to the reader: a greeting, polite requests and a closing.';

  @override
  String get blockerTipIntelligibility =>
      'Some words were not recognised. Speak clearly and keep a steady pace.';

  @override
  String get focusTargetedDrill => 'Targeted drill';

  @override
  String get focusGuidedPractice => 'Guided practice';

  @override
  String get focusCoachTask => 'AI-coached task';

  @override
  String get focusTimedSection => 'Timed section';

  @override
  String get focusReview => 'Weekly review';

  @override
  String hello(String name) {
    return 'Hello, $name';
  }

  @override
  String get helloNoName => 'Hello';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-day study streak',
      one: '1-day study streak',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'Dual Estimated Score';

  @override
  String get noScoreYet => 'Take the level test to get your first estimate.';

  @override
  String get notAssessed => 'Not assessed';

  @override
  String get markDayDone => 'Mark as done';

  @override
  String get practiceTitle => 'Skill Practice';

  @override
  String get practiceForYou => 'Recommended for You';

  @override
  String get modeGuided => 'Guided Practice';

  @override
  String get modeTimed => 'Timed Section';

  @override
  String get guidedHelp =>
      'Hints, transcripts and an explanation after each answer.';

  @override
  String get timedHelp =>
      'Official timing. Reading and Listening adapt between Module 1 and Module 2.';

  @override
  String startSection(String skill) {
    return 'Start $skill Section';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'About $minutes min • $items tasks';
  }

  @override
  String get coachBadge => 'AI Coach';

  @override
  String questionOf(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String get showHint => 'Show Guided Hint';

  @override
  String get hint => 'Hint';

  @override
  String get answerCorrect => 'Correct';

  @override
  String get answerIncorrect => 'Not quite';

  @override
  String get explanation => 'Explanation';

  @override
  String blockerLabel(String blocker) {
    return 'Blocker: $blocker';
  }

  @override
  String get checkAnswer => 'Check';

  @override
  String get seeResults => 'See Results';

  @override
  String get timeLeft => 'Time left';

  @override
  String get completeWordsInstruction =>
      'Fill in the missing letters to complete the text.';

  @override
  String gapSemantics(String start) {
    return 'Missing letters after $start';
  }

  @override
  String get playAudio => 'Play';

  @override
  String get pauseAudio => 'Pause';

  @override
  String get replayAudio => 'Replay';

  @override
  String get listenOnce => 'Timed mode: you can listen only once.';

  @override
  String speedLabel(String value) {
    return 'Speed ${value}x';
  }

  @override
  String get viewTranscript => 'View Transcript (Guided Mode)';

  @override
  String get hideTranscript => 'Hide transcript';

  @override
  String get listenFirst => 'Listen to the audio, then answer the questions.';

  @override
  String get nowPlaying => 'Playing…';

  @override
  String get audioDone => 'Audio finished';

  @override
  String get ttsUnavailable =>
      'Audio playback failed. Check the text-to-speech engine in the phone settings.';

  @override
  String get buildSentenceInstruction =>
      'Tap the words in order to complete the reply. One word does not belong.';

  @override
  String get clearAnswer => 'Clear';

  @override
  String itemOf(int current, int total) {
    return 'Item $current of $total';
  }

  @override
  String get yourAnswer => 'Your answer';

  @override
  String get correctAnswer => 'Correct answer';

  @override
  String get noAnswer => 'No answer';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count words',
      one: '1 word',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words words';
  }

  @override
  String get draftSaved => 'Draft saved locally';

  @override
  String get submitToCoach => 'Submit for AI Coach Analysis';

  @override
  String get emailTo => 'To';

  @override
  String get emailSubject => 'Subject';

  @override
  String get inYourEmail => 'In your email:';

  @override
  String get writeHere => 'Start writing…';

  @override
  String get professorQuestion => 'Professor\'s question';

  @override
  String get classmates => 'Classmates';

  @override
  String get submitEmptyTitle => 'Submit a short answer?';

  @override
  String get submitEmptyBody =>
      'Your answer is under the suggested length. Short answers score lower.';

  @override
  String get repeatInstruction =>
      'Listen to each sentence, then repeat it exactly as you heard it.';

  @override
  String sentenceOf(int current, int total) {
    return 'Sentence $current of $total';
  }

  @override
  String get listenNow => 'Listen…';

  @override
  String get recordingTapToFinish => 'Recording… Tap to finish';

  @override
  String get sttReady => 'Local Speech-to-Text Ready';

  @override
  String get sttUnavailable =>
      'Speech recognition is unavailable. Allow the microphone and install the English offline speech pack.';

  @override
  String get weHeard => 'We heard';

  @override
  String get missingWords => 'Missing words';

  @override
  String get nothingHeard => 'Nothing was recognised.';

  @override
  String get interviewInstruction =>
      'Answer each question as fully as you can. You have 45 seconds per question.';

  @override
  String get getReady => 'Get ready…';

  @override
  String repeatScore(String score) {
    return 'Score $score / 5';
  }

  @override
  String get modelAnswer => 'Model answer';

  @override
  String get resultsTitle => 'Results';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'Estimated Band';

  @override
  String levelUp(int level) {
    return 'Level up: next exercises at level $level.';
  }

  @override
  String levelDown(int level) {
    return 'Level adjusted to $level to consolidate.';
  }

  @override
  String levelSame(int level) {
    return 'Level $level kept.';
  }

  @override
  String get reviewAnswers => 'Review your answers';

  @override
  String get practiseAgain => 'Practise Again';

  @override
  String get allCorrect => 'Every answer is correct.';

  @override
  String get feedbackTitle => 'AI Coaching Feedback';

  @override
  String get onDeviceBadge => 'Offline Analysis Pack';

  @override
  String get rulesBadge => 'Rule-based rubric';

  @override
  String taskScore(String score) {
    return 'Task score $score / 5';
  }

  @override
  String get whatWentWell => 'What You Did Well';

  @override
  String get priorityImprovements => 'Priority Improvements';

  @override
  String get modelReformulation => 'Model Reformulation';

  @override
  String get copy => 'Copy';

  @override
  String get copied => 'Copied';

  @override
  String get addToPlan => 'Add to My Program';

  @override
  String get addedToPlan => 'Your program now targets these priorities.';

  @override
  String get feedbackLanguageNote =>
      'The model answer stays in English, the language of the test.';

  @override
  String get coachTitle => 'AI Coach';

  @override
  String get coachIntro =>
      'Corrects your Writing and Speaking with the TOEFL criteria: strengths, 2–3 priorities and a model answer.';

  @override
  String get modelReady => 'Downloaded & Ready';

  @override
  String get modelNotInstalled => 'Not downloaded';

  @override
  String modelDownloading(int percent) {
    return 'Downloading… $percent%';
  }

  @override
  String get modelErrorWifi =>
      'Connect to Wi-Fi to download, or turn off \"Wi-Fi only\".';

  @override
  String get modelErrorFailed =>
      'Download failed. Check your connection and try again.';

  @override
  String get modelErrorDevice =>
      'This phone cannot run the offline analysis pack. The rule-based rubric will correct your answers.';

  @override
  String get usingRules =>
      'Until the pack is ready, the rule-based rubric corrects your answers.';

  @override
  String get coachedTasks => 'Coached tasks';

  @override
  String get recurringBlockers => 'Your recurring blockers';

  @override
  String get noBlockers => 'No blocker identified yet.';

  @override
  String get recentFeedback => 'Recent feedback';

  @override
  String get noFeedback =>
      'Submit a Writing or Speaking task to get your first feedback.';

  @override
  String get downloadModel => 'Download the Pack';

  @override
  String get welcomeTitle => 'Find your TOEFL level';

  @override
  String get welcomeBody =>
      'Take the level test once: it measures the four skills and shapes a program made for you, up to exam day.';

  @override
  String get yourName => 'Your first name';

  @override
  String get diagnosticCardBody =>
      'Reading, Listening, Writing and Speaking in the 2026 TOEFL iBT format.';

  @override
  String partOf(int current, int total) {
    return 'Part $current of $total';
  }

  @override
  String get diagnosticSaving => 'Calculating your baseline…';

  @override
  String get baselineTitle => 'Your Baseline';

  @override
  String get diagnosticComplete => 'Level Test Complete';

  @override
  String get priorityBlocker => 'Priority Blocker';

  @override
  String get startingLevels => 'Starting levels are set for adaptive practice.';

  @override
  String get statsTitle => 'Progress';

  @override
  String get scoreEvolution => 'Score Evolution';

  @override
  String get last30Days => 'Last 30 days';

  @override
  String get notEnoughData => 'Complete a few sessions to see your curve.';

  @override
  String get skillMastery => 'Skill Mastery';

  @override
  String get recentSessions => 'Recent Sessions';

  @override
  String get showMore => 'Show More';

  @override
  String get noSessions => 'No sessions yet.';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String targetBand(String band) {
    return 'Target $band';
  }

  @override
  String chartSemantics(String band) {
    return 'Overall band over the last 30 days, latest $band';
  }

  @override
  String get settingsTitle => 'Settings';

  @override
  String get offlineCoach => 'Offline Analysis Pack';

  @override
  String get packStandardHint =>
      'Best feedback. Suits phones with 8 GB of RAM or more.';

  @override
  String get packCompactHint => 'Lighter pack for phones with less memory.';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'Download on Wi-Fi only';

  @override
  String get verifyModel => 'Verify';

  @override
  String get removeModel => 'Remove';

  @override
  String get removeModelConfirm =>
      'Remove the pack from this phone? You can download it again later.';

  @override
  String get preferences => 'Preferences';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'System';

  @override
  String get displayName => 'First name';

  @override
  String get reminderTime => 'Daily study reminder';

  @override
  String get explanationsInEnglish => 'Explanations in English';

  @override
  String get explanationsInEnglishHint =>
      'Show hints, explanations and coach feedback in English instead of the interface language. The tests are always in English.';

  @override
  String get ruleFallback => 'Rule-based fallback';

  @override
  String get ruleFallbackHint =>
      'Correct answers with the rubric when the model is unavailable.';

  @override
  String get about => 'About';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get trademark =>
      'TOEFL and TOEFL iBT are registered trademarks of ETS. TOEFL MASTER is an independent educational app, not endorsed or approved by ETS.';

  @override
  String get estimateDisclaimer =>
      'Scores are pedagogical estimates, not official TOEFL scores.';

  @override
  String get retakeDiagnostic => 'Retake the Level Test';

  @override
  String get resetProgress => 'Reset progress';

  @override
  String get resetConfirm => 'Delete every session, level and your program?';

  @override
  String get resetAction => 'Reset';

  @override
  String moduleLabel(int module) {
    return 'Module $module';
  }

  @override
  String get adaptiveEasier => 'Adaptive: Easier';

  @override
  String get adaptiveHarder => 'Adaptive: Harder';

  @override
  String get adaptiveSame => 'Adaptive: Same level';

  @override
  String moduleComplete(int module) {
    return 'Module $module complete';
  }

  @override
  String get module2Intro => 'Module 2 adapts to how you did in Module 1.';

  @override
  String get sectionComplete => 'Section complete';

  @override
  String sectionBand(String skill) {
    return '$skill section';
  }

  @override
  String get showTable => 'Show data table';

  @override
  String get showChart => 'Show chart';

  @override
  String get progressHeader => 'Progress';

  @override
  String get modelChoiceLabel => 'Pack version';

  @override
  String get nameNotSet => 'Not set';

  @override
  String get actionSave => 'Save';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'Your personal coach for the TOEFL iBT';

  @override
  String get loginTitle => 'Welcome';

  @override
  String get loginBody =>
      'Sign in with your Google account to start. Your progress and your plan stay safe and follow you on every phone.';

  @override
  String get loginBenefitSync => 'Progress saved and synced across your phones';

  @override
  String get loginBenefitPlan => 'A program made for you, up to exam day';

  @override
  String get loginBenefitAlerts =>
      'Notified as soon as new exercises and lessons arrive';

  @override
  String get loginOffline =>
      'No internet connection. Signing in needs the internet; afterwards the app also works offline.';

  @override
  String get sessionExpired =>
      'Your session has expired. Please sign in again: your progress on this phone is kept.';

  @override
  String get accountHeader => 'Account & Sync';

  @override
  String get signInGoogle => 'Continue with Google';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'Sign-in failed: $reason';
  }

  @override
  String get syncNow => 'Sync now';

  @override
  String syncLast(String time) {
    return 'Last sync: $time';
  }

  @override
  String get syncNever => 'Not synced yet';

  @override
  String get syncRunning => 'Syncing…';

  @override
  String get syncOffline =>
      'Offline. Your work is saved on this phone and will sync later.';

  @override
  String get syncFailed => 'Sync failed. It will be retried automatically.';

  @override
  String get signOut => 'Sign out';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count results have not reached the server yet. Signing out now deletes them from this phone.',
      one: '1 result has not reached the server yet. Signing out now deletes it from this phone.',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'Sign out anyway';

  @override
  String get deleteAccount => 'Delete my account';

  @override
  String get deleteAccountConfirm =>
      'Delete your account and all your progress on our server? This cannot be undone.';

  @override
  String get deleteAccountFailed =>
      'The account could not be deleted. Check your connection and try again.';

  @override
  String get resetNeedsNetwork =>
      'Connect to the internet to reset your account\'s progress.';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty =>
      'No notifications yet. New lessons and exercises will show up here.';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifications, $count unread',
      one: 'Notifications, 1 unread',
      zero: 'Notifications',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'Open';

  @override
  String get newContentTitle => 'New content available';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new items are ready.',
      one: '1 new item is ready.',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'Lessons';

  @override
  String get coursesEmpty =>
      'No lessons yet. They download automatically when you are online.';

  @override
  String get coursesEntry => 'Lessons & Methods';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lessons, readable offline',
      one: '1 lesson, readable offline',
      zero: 'Downloaded when you are online',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'Clear position';

  @override
  String get fbClearPositionBody =>
      'You state where you stand early, so your contribution is easy to follow.';

  @override
  String get fbJoinDiscussionTitle => 'You join the discussion';

  @override
  String get fbJoinDiscussionBody =>
      'Referring to a classmate\'s post shows you are contributing to a real conversation.';

  @override
  String get fbConcreteSupportTitle => 'Concrete support';

  @override
  String get fbConcreteSupportBody =>
      'Your example or detail makes the argument convincing.';

  @override
  String get fbEveryPointCoveredTitle => 'Every point covered';

  @override
  String get fbEveryPointCoveredBody =>
      'Your email addresses each thing the task asks you to do.';

  @override
  String get fbPoliteRequestsTitle => 'Polite requests';

  @override
  String get fbPoliteRequestsBody =>
      'Phrases such as \"Could you…\" keep the tone appropriate for the reader.';

  @override
  String get fbLinkedIdeasTitle => 'Linked ideas';

  @override
  String get fbLinkedIdeasBody =>
      'You use several different transitions to connect your sentences.';

  @override
  String get fbWellDevelopedTitle => 'Well developed';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words words',
      one: '1 word',
    );
    return 'At $_temp0 you go beyond the minimum for this task.';
  }

  @override
  String get fbCompletedTaskTitle => 'You completed the task';

  @override
  String get fbCompletedTaskBody =>
      'Writing a full answer under time pressure is the first step; now let us make it stronger.';

  @override
  String get fbCoverBulletsTitle => 'Cover every bullet point';

  @override
  String get fbCoverBulletsBody =>
      'Raters check that the email does all three things asked. Give each one at least a sentence.';

  @override
  String get fbOpenGreetingTitle => 'Open with a greeting';

  @override
  String get fbOpenGreetingBody =>
      'Start with \"Dear…\" or \"Hi…\" followed by the reader\'s name or role.';

  @override
  String get fbCloseEmailTitle => 'Close the email properly';

  @override
  String get fbCloseEmailBody =>
      'End with a line such as \"Thank you for your help. Best regards,\" and your name.';

  @override
  String get fbOpinionFirstTitle => 'State your opinion first';

  @override
  String get fbOpinionFirstBody =>
      'Open with one sentence that answers the professor\'s question, for example \"I believe…\".';

  @override
  String get fbAddExampleTitle => 'Add a specific example';

  @override
  String get fbAddExampleBody =>
      'Support your main reason with one concrete case introduced by \"For example\".';

  @override
  String get fbRespondClassmateTitle => 'Respond to a classmate';

  @override
  String fbRespondClassmateBody(String name) {
    return 'Mention $name\'s idea, then agree or explain why you see it differently.';
  }

  @override
  String get fbDevelopAnswerTitle => 'Develop your answer';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words words',
      one: '1 word',
    );
    return 'Aim for at least $_temp0: add a reason and explain why it matters.';
  }

  @override
  String get fbVaryTransitionsTitle => 'Vary your transitions';

  @override
  String fbVaryTransitionsBody(String word) {
    return 'You repeat \"$word\". Alternate with \"In addition\", \"Consequently\" or \"As a result\".';
  }

  @override
  String get fbCapitalizationTitle => 'Check capitalization';

  @override
  String get fbCapitalizationBody =>
      'Start every sentence with a capital letter and always write \"I\" in capitals.';

  @override
  String get fbBroadenVocabularyTitle => 'Broaden your vocabulary';

  @override
  String get fbBroadenVocabularyBody =>
      'Several words come back often. Use synonyms to show range.';

  @override
  String get fbConversationalPaceTitle => 'Conversational pace';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm words',
      one: '1 word',
    );
    return 'About $_temp0 per minute: natural and easy to follow.';
  }

  @override
  String get fbPersonalExamplesTitle => 'Personal examples';

  @override
  String get fbPersonalExamplesBody =>
      'You support your answers with your own experience, as the interview invites.';

  @override
  String get fbClearOpinionsTitle => 'Clear opinions';

  @override
  String get fbClearOpinionsBody =>
      'When asked for your view, you state it directly before explaining.';

  @override
  String get fbFewHesitationsTitle => 'Few hesitations';

  @override
  String get fbFewHesitationsBody =>
      'Fillers such as \"um\" are rare and do not get in the way of meaning.';

  @override
  String get fbAnsweredEveryTitle => 'You answered every question';

  @override
  String get fbAnsweredEveryBody =>
      'Keeping the conversation going under time pressure is the core skill. Keep practising aloud daily.';

  @override
  String get fbUseFullTimeTitle => 'Use the full 45 seconds';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds seconds',
      one: '1 second',
    );
    return 'You spoke for about $_temp0 per question. Add a reason and an example to each answer.';
  }

  @override
  String get fbBuildFluencyTitle => 'Build fluency';

  @override
  String get fbBuildFluencyBody =>
      'Your pace was slow. Rehearse openers such as \"The main reason is…\" until they come automatically.';

  @override
  String get fbReduceFillersTitle => 'Reduce fillers';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fillers',
      one: '1 filler',
    );
    return 'We counted $_temp0. A short silent pause sounds more confident than \"um\".';
  }

  @override
  String get fbGiveExamplesTitle => 'Give examples';

  @override
  String get fbGiveExamplesBody =>
      'The first questions ask about your experience: describe one specific moment for each.';

  @override
  String get fbLinkIdeasTitle => 'Link your ideas';

  @override
  String get fbLinkIdeasBody =>
      'Use connectors such as \"because\", \"for example\" and \"on the other hand\" between sentences.';

  @override
  String get fbFirstAttemptTitle => 'A first attempt';

  @override
  String get fbFirstAttemptBody =>
      'There was almost nothing to assess this time. Try again and write or speak as much as you can.';

  @override
  String get fbFullAnswerTitle => 'Produce a full answer';

  @override
  String get fbFullAnswerBody =>
      'A blank or very short answer scores 0. Start with one sentence that answers the question.';

  @override
  String get fbUseModelTitle => 'Use the model answer';

  @override
  String get fbUseModelBody =>
      'Read the reformulation below aloud, then try the task again in your own words.';

  @override
  String get fbVaryStructureTitle => 'Vary sentence structure';

  @override
  String get fbVaryStructureBody =>
      'Mix short sentences with longer ones that use \"although\", \"which\" or \"because\".';

  @override
  String get fbPreciseWordsTitle => 'Use more precise words';

  @override
  String get fbPreciseWordsBody =>
      'Replace general words such as \"good\" or \"things\" with precise vocabulary.';

  @override
  String get criterionElaboration => 'Elaboration';

  @override
  String get criterionLanguageRange => 'Language range';

  @override
  String get criterionAccuracy => 'Accuracy';

  @override
  String get criterionSocialConventions => 'Social conventions';

  @override
  String get criterionPaceFluency => 'Pace & fluency';

  @override
  String get analysisTitle => 'Answer analysis';

  @override
  String get analysisStepPrepare => 'Preparing your answer';

  @override
  String get analysisStepSend => 'Sending your answer';

  @override
  String get analysisStepAnalyse => 'Checking grammar and structure';

  @override
  String get analysisStepAnalyseDevice =>
      'Checking grammar and structure on this phone';

  @override
  String get analysisStepPlan => 'Updating your program';

  @override
  String get analysisStepSave => 'Saving your result';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: '$ahead answers ahead of yours.',
      one: '1 answer ahead of yours.',
      zero: 'Your answer is next in line.',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'No connection. The analysis starts as soon as you are back online.';

  @override
  String get analysisFailedBody =>
      'The analysis could not be finished. Try again, or use the instant estimate.';

  @override
  String get analysisCancelled =>
      'Analysis cancelled. This answer was not saved.';

  @override
  String get analysisReadyTitle => 'Your feedback is ready';

  @override
  String analysisReadyBody(String task) {
    return '$task: see your score and corrections.';
  }

  @override
  String get analysisCancelTitle => 'Cancel this analysis?';

  @override
  String get analysisCancelBody =>
      'This answer will not be scored or saved in your history.';

  @override
  String get analysisKeep => 'Keep analysing';

  @override
  String get analysisCancel => 'Cancel analysis';

  @override
  String get analysisUseEstimate => 'Use the instant estimate';

  @override
  String get analysisOpenFeedback => 'See my feedback';

  @override
  String get analysisBackground => 'Continue in the background';

  @override
  String get analysisLimitReached =>
      'You have used today\'s analyses on the server. This answer is scored on this phone instead.';

  @override
  String get analysisBackgroundHint =>
      'You can leave this screen and keep practising. We will tell you as soon as your feedback is ready.';

  @override
  String get analysisNotFound => 'This analysis is no longer available.';

  @override
  String get analysisStripWaiting => 'Analysis waiting for a connection';

  @override
  String get analysingShort => 'Analysing…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Analysing $count answers',
      one: 'Analysing your answer',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      'Your overall estimate appears once your Writing and Speaking answers are analysed. You can leave this screen: we will tell you when it is ready.';

  @override
  String get sectionPendingBody =>
      'Your section score appears once your answers are analysed. You can leave this screen: we will tell you when it is ready.';

  @override
  String get engineBadge => 'Pedagogical Analysis Engine';

  @override
  String get engineNote =>
      'Your Writing answers and the transcripts of your Speaking answers are sent to our server, where the pedagogical analysis engine scores them. Your voice is never sent. With no connection, the Offline Analysis Pack takes over if it is downloaded; otherwise the analysis waits until you are back online.';

  @override
  String get signingIn => 'Signing in…';

  @override
  String get micStarting => 'Starting the microphone…';

  @override
  String get sessionTitle => 'Today\'s Session';

  @override
  String sessionStart(String duration) {
    return 'Start a $duration Session';
  }

  @override
  String get sessionAgain => 'Another Session';

  @override
  String get sessionSheetTitle => 'How much time do you have?';

  @override
  String get sessionSheetHint =>
      'The session adapts to your time. Your choice is kept for next time.';

  @override
  String get sessionFlash => 'Flash';

  @override
  String get sessionStandard => 'Standard';

  @override
  String get sessionFull => 'Complete';

  @override
  String get sessionFlashHint => '2 or 3 short exercises on your weak point';

  @override
  String get sessionStandardHint =>
      'A full module on today\'s skill, then quick review';

  @override
  String get sessionFullHint =>
      'Timed modules as on test day, with a Writing or Speaking task';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercises',
      one: '1 exercise',
    );
    return '$_temp0 • about $minutes min';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'Built from day $day of your plan: $skill';
  }

  @override
  String get sessionDoneTitle => 'Session complete';

  @override
  String get sessionXpPending =>
      'The XP for your Writing and Speaking answers is added when their feedback is ready.';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String hoursShort(int hours) {
    return '$hours h';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Exam in $days days',
      one: 'Exam tomorrow',
      zero: 'Exam today',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'Intensive mode';

  @override
  String get intensiveNote =>
      'Intensive mode: every exercise is timed, as on test day.';

  @override
  String xpEarned(int xp) {
    return '+$xp XP';
  }

  @override
  String xpValue(int xp) {
    return '$xp XP';
  }

  @override
  String xpLevel(int level) {
    return 'Level $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return '$xp XP to level $level';
  }

  @override
  String xpToTier(int xp, String tier) {
    return '$xp XP to $tier';
  }

  @override
  String get goalTitle => 'Daily goal';

  @override
  String get goalReached => 'Daily goal reached';

  @override
  String goalProgress(int xp, int goal) {
    return '$xp / $goal XP today';
  }

  @override
  String get tierFoundations => 'Foundations';

  @override
  String get tierIntermediate => 'Intermediate';

  @override
  String get tierAdvanced => 'Advanced';

  @override
  String get tierExpert => 'Expert';

  @override
  String get tierMastery => 'Mastery';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier, mastery tier $index of 5';
  }

  @override
  String get badgeFirstSteps => 'First Steps';

  @override
  String get badgeFirstStepsHint => 'Finish your first exercise.';

  @override
  String get badgeDiagnostic => 'Starting Point';

  @override
  String get badgeDiagnosticHint => 'Complete the level test.';

  @override
  String get badgeAllSkills => 'All-Rounder';

  @override
  String get badgeAllSkillsHint =>
      'Practise each of the four skills at least once.';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-Day Streak',
      one: '1-Day Streak',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Study $count days in a row. One rest day a week does not break a streak.',
      one: 'Study 1 day in a row. One rest day a week does not break a streak.',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'Flawless';

  @override
  String get badgeFlawlessHint =>
      'Get every point on an exercise worth at least 5 points.';

  @override
  String get badgeCoached => '10 Coach Reviews';

  @override
  String get badgeCoachedHint =>
      'Send 10 Writing or Speaking answers for feedback.';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'Earn $xp XP in total.';
  }

  @override
  String get badgeAdvanced => 'Advanced Tier';

  @override
  String get badgeAdvancedHint => 'Reach the Advanced tier in one skill.';

  @override
  String get badgeMastery => 'Full Mastery';

  @override
  String get badgeMasteryHint => 'Reach the Mastery tier in one skill.';

  @override
  String badgeBand(String band) {
    return 'Band $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'Reach an overall estimate of $band.';
  }

  @override
  String get badgeGoal => 'Steady Week';

  @override
  String get badgeGoalHint => 'Reach your daily goal on 7 different days.';

  @override
  String get badgeEarned => 'Earned';

  @override
  String get badgeLocked => 'Not earned yet';

  @override
  String get badgesTitle => 'Badges';

  @override
  String badgesCount(int count, int total) {
    return '$count of $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'Level $level reached';
  }

  @override
  String get rewardLevelBody =>
      'Steady work pays off. Harder exercises earn more XP.';

  @override
  String rewardTierTitle(String tier) {
    return '$tier tier reached';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: you have moved up a mastery tier.';
  }

  @override
  String rewardGoalBody(int xp) {
    return '$xp XP today. Come back tomorrow to keep your streak going.';
  }

  @override
  String get rewardAlso => 'Also earned';

  @override
  String get studyHeader => 'Study';

  @override
  String get examDate => 'Exam date';

  @override
  String get sessionLengthSetting => 'Usual session length';

  @override
  String reminderHint(String time) {
    return 'A notification at $time on days you have not studied yet.';
  }

  @override
  String get reminderAt => 'Reminder time';

  @override
  String get soundHeader => 'Sound';

  @override
  String get soundEffects => 'Sound effects';

  @override
  String get soundEffectsHint =>
      'Subtle sounds for right answers, finished modules and new levels.';

  @override
  String get studyMusic => 'Focus music';

  @override
  String get studyMusicHint =>
      'Light lo-fi music during exercises. It pauses for listening audio and while you speak.';

  @override
  String get reminderChannel => 'Study reminders';

  @override
  String get reminderChannelHint =>
      'One reminder a day, at the time you chose.';

  @override
  String get reminderTitle => 'Your TOEFL session is ready';

  @override
  String reminderBody(String duration) {
    return 'A $duration session today keeps you moving forward.';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Keep your $count-day streak going: a short session is enough.',
      one: 'Keep your 1-day streak going: a short session is enough.',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Exam in $days days: today\'s session is ready.',
      one: 'Exam tomorrow: today\'s session is ready.',
      zero: 'Exam day: a light review is enough. Good luck!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'Welcome back';

  @override
  String get diagnosticResumeBody =>
      'Your level test is paused. Your answers are saved: pick up where you left off.';

  @override
  String diagnosticProgress(int done, int total) {
    return 'Exercises done: $done / $total';
  }

  @override
  String get diagnosticResume => 'Resume the Test';

  @override
  String get levelTestTitle => 'Level Test';

  @override
  String get levelTestStart => 'Start the Test';

  @override
  String minutesAbout(int minutes) {
    return 'About $minutes min';
  }

  @override
  String get welcomeWhyLevel => 'Your level in each of the four skills';

  @override
  String get welcomeWhyProgram => 'A program built around your exam date';

  @override
  String get welcomeWhyUnique => 'A test drawn just for you: no two are alike';

  @override
  String get diagnosticPauseTitle => 'Pause the test?';

  @override
  String get diagnosticPauseBody =>
      'Your answers are saved. You will pick up at this exercise, with the same questions.';

  @override
  String get diagnosticPauseStay => 'Keep Going';

  @override
  String get diagnosticPauseLeave => 'Pause';

  @override
  String get buildMyProgram => 'Build My Program';

  @override
  String get programFollowsAnalyses =>
      'Your Writing and Speaking answers are still being analysed. Your program will take them into account as soon as they are ready.';

  @override
  String get goalDateTitle => 'When is your exam?';

  @override
  String get goalDateBody =>
      'Your program counts down to that day: method first, then full simulations in the last weeks.';

  @override
  String get goalDatePick => 'Choose the date';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'In $months months',
      one: 'In 1 month',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'No date yet';

  @override
  String get goalNoDateHint =>
      'Your program runs week by week. Add the date once you book.';

  @override
  String get goalTargetTitle => 'What score are you aiming for?';

  @override
  String get goalTargetBody =>
      'Check what your university or employer asks for, then choose that band.';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'About $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'Your level today: $band';
  }

  @override
  String get goalTimeTitle => 'How much time per day?';

  @override
  String get goalTimeBody =>
      'Choose what you can keep up every day. You can still change it before each session.';

  @override
  String get programCreate => 'Create My Program';

  @override
  String get programUpdate => 'Update My Program';

  @override
  String get programBuildingResults => 'Reading your results…';

  @override
  String get programBuildingWeeks => 'Planning your weeks…';

  @override
  String get programBuildingReady => 'Your program is ready';

  @override
  String get programTitle => 'My Program';

  @override
  String get programEdit => 'Change my goal';

  @override
  String get programThisWeek => 'This week';

  @override
  String programWeekOf(int week, int total) {
    return 'Week $week of $total';
  }

  @override
  String programFocus(String skill) {
    return 'Focus of the week: $skill';
  }

  @override
  String get programUpcoming => 'Coming up';

  @override
  String get programCountdown => 'Days until your exam';

  @override
  String programExamOn(String date) {
    return 'Exam on $date';
  }

  @override
  String get programOpenTitle => 'Your program, week by week';

  @override
  String get programOpenBody =>
      'Add your exam date and the program will count down to it.';

  @override
  String get programTodayBand => 'Today';

  @override
  String get programGoalBand => 'Goal';

  @override
  String programPace(String time) {
    return '$time a day. Each session follows the plan of the day.';
  }

  @override
  String get programAmbitious =>
      'Your goal is ambitious for the time left. Keep a steady pace, or move your exam date if you can.';

  @override
  String get programReached =>
      'You are already at your target level. The program keeps it steady and builds a safety margin.';

  @override
  String get phaseFoundations => 'Foundations';

  @override
  String get phaseStrengthening => 'Strengthening';

  @override
  String get phaseSimulation => 'Simulations';

  @override
  String get phaseFinalStretch => 'Final stretch';

  @override
  String get phaseFoundationsHint =>
      'Short guided exercises on your weakest skills, to learn the method.';

  @override
  String get phaseStrengtheningHint =>
      'Longer exercises and timed sections, with a review of your mistakes.';

  @override
  String get phaseSimulationHint =>
      'Test conditions: timed sections and a full mock test each week.';

  @override
  String get phaseFinalStretchHint =>
      'Light, regular practice so you arrive rested and confident.';

  @override
  String get homeWeekDone => 'This week\'s plan is done';

  @override
  String get myGoal => 'My goal';
}
