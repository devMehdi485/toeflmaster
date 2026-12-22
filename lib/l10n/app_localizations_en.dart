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
  String get actionFinish => 'Finish';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionRetry => 'Try again';

  @override
  String get actionClose => 'Close';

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
  String minutesShort(int minutes) {
    return '$minutes min';
  }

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
  String get homeKicker => 'TOEFL MASTER • AI Coach';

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
  String get noScoreYet => 'Take the diagnostic to get your first estimate.';

  @override
  String get startFreeTest => 'Start Free Test';

  @override
  String get planTitle => '7-Day AI Revision Plan';

  @override
  String planDayFocus(int day, String skill) {
    return 'Day $day • $skill focus';
  }

  @override
  String get planDone =>
      'Plan complete. Generate a new one from your latest results.';

  @override
  String get continueToday => 'Continue Today\'s Session';

  @override
  String get newPlan => 'Generate a New Plan';

  @override
  String get noPlan => 'Your plan appears after the diagnostic.';

  @override
  String get skillBreakdown => 'Skill Breakdown';

  @override
  String get viewStats => 'View stats';

  @override
  String get notAssessed => 'Not assessed';

  @override
  String get markDayDone => 'Mark as done';

  @override
  String get planProgress => '7-Day AI Revision Plan progress';

  @override
  String get practiceTitle => 'Skill Practice';

  @override
  String get practiceSubtitle =>
      'Adaptive exercises based on your current level.';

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
  String sectionLength(int minutes, int items) {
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
  String get timeUp => 'Time is up. Your answers were submitted.';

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
  String get analysing => 'The AI Coach is analysing your answer…';

  @override
  String get analysingHint => 'On-device analysis can take up to a minute.';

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
  String get speakNow => 'Speak now';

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
  String secondsLeft(int seconds) {
    return '$seconds s';
  }

  @override
  String repeatScore(String score) {
    return 'Score $score / 5';
  }

  @override
  String get modelAnswer => 'Model answer';

  @override
  String get resultsTitle => 'Results';

  @override
  String pointsOutOf(String points, String max) {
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
  String get criteria => 'Criteria';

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
  String get addToPlan => 'Add to 7-Day Revision Plan';

  @override
  String get addedToPlan => 'Your 7-day plan now targets these priorities.';

  @override
  String get coachUnavailable =>
      'The offline analysis pack is not installed and the rule-based fallback is off. Download the pack or turn the fallback on in Settings.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get feedbackLanguageNote =>
      'Feedback is written in English, the language of the test.';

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
      'A condensed diagnostic across the four skills gives your starting band and a personalised 7-day plan.';

  @override
  String get yourName => 'Your first name';

  @override
  String diagnosticKicker(int minutes) {
    return '$minutes MIN CONDENSED';
  }

  @override
  String get diagnosticCardTitle => 'Free Diagnostic Test';

  @override
  String get diagnosticCardBody =>
      'Reading, Listening, Writing and Speaking in the 2026 TOEFL iBT format.';

  @override
  String get skipForNow => 'Skip for now';

  @override
  String get plansTitle => 'Plans';

  @override
  String get planFreeName => 'Free Starter';

  @override
  String get planFreePrice => '\$0';

  @override
  String get planFreeFeature1 => 'Condensed diagnostic';

  @override
  String get planFreeFeature2 => 'Guided and timed practice in all four skills';

  @override
  String get planFreeFeature3 => 'Offline AI Coach on your phone';

  @override
  String get planPassName => 'Exam Pass';

  @override
  String get planPassPrice => '\$29 / month';

  @override
  String get planPassDuration => '1 to 3 Months';

  @override
  String get planPassFeature1 => 'Full-length timed mock tests';

  @override
  String get planPassFeature2 => 'Larger question banks';

  @override
  String get planPassFeature3 => 'Detailed progress reports';

  @override
  String get mostPopular => 'Most Popular';

  @override
  String get comingSoon => 'Coming Soon';

  @override
  String get currentPlan => 'Current Plan';

  @override
  String get diagnosticTitle => 'Diagnostic';

  @override
  String partOf(int current, int total) {
    return 'Part $current of $total';
  }

  @override
  String get diagnosticSaving => 'Calculating your baseline…';

  @override
  String get baselineTitle => 'Your Baseline';

  @override
  String get diagnosticComplete => 'Diagnostic Complete';

  @override
  String get priorityBlocker => 'Priority Blocker';

  @override
  String get generatePlan => 'Generate My 7-Day AI Plan';

  @override
  String get planGenerated => 'Your 7-day plan is ready.';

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
  String get noSessions => 'No sessions yet.';

  @override
  String get diagnosticTag => 'Diagnostic';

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
  String get reminderNote =>
      'Saved for a later version: reminders are not sent yet.';

  @override
  String get ruleFallback => 'Rule-based fallback';

  @override
  String get ruleFallbackHint =>
      'Correct answers with the rubric when the model is unavailable.';

  @override
  String get targetScore => 'Target band';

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
  String get retakeDiagnostic => 'Retake the diagnostic';

  @override
  String get resetProgress => 'Reset progress';

  @override
  String get resetConfirm =>
      'Delete every session, level and the revision plan?';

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
  String get packStandard => 'Standard';

  @override
  String get packCompact => 'Compact';

  @override
  String get accountHeader => 'Account & Sync';

  @override
  String get accountGuestTitle => 'Back up your progress';

  @override
  String get accountGuestBody =>
      'Sign in to save your work, find it on another phone and be told when new lessons arrive. The app keeps working without an account.';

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
  String get notificationsSignIn =>
      'Sign in from Settings to receive notifications.';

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
}
