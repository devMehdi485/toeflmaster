import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_ne.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('ne'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
  ];

  /// App name. Do not translate.
  ///
  /// In en, this message translates to:
  /// **'TOEFL MASTER'**
  String get appTitle;

  /// Bottom navigation tab: one short word if possible (about 10 characters).
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// Bottom navigation tab: one short word if possible (about 10 characters).
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get navPractice;

  /// Bottom navigation tab: one short word if possible (about 10 characters).
  ///
  /// In en, this message translates to:
  /// **'AI Coach'**
  String get navCoach;

  /// Bottom navigation tab: one short word if possible (about 10 characters).
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get navStats;

  /// Bottom navigation tab: one short word if possible (about 10 characters).
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// Button label: keep it short (about 20 characters).
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get actionContinue;

  /// Button label: keep it short (about 20 characters).
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get actionNext;

  /// Button label: keep it short (about 20 characters).
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get actionPrevious;

  /// Button label: keep it short (about 20 characters).
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get actionSubmit;

  /// Button label: keep it short (about 20 characters).
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// Button label: keep it short (about 20 characters).
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get actionRetry;

  /// Button label: keep it short (about 20 characters).
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get actionStart;

  /// Button label: keep it short (about 20 characters).
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get actionSkip;

  /// Button label: keep it short (about 20 characters). Goes back to the home screen.
  ///
  /// In en, this message translates to:
  /// **'Back to Dashboard'**
  String get backToDashboard;

  /// Badge next to the estimated score: the score is an estimate made for teaching, not an official result.
  ///
  /// In en, this message translates to:
  /// **'Pedagogical Estimate'**
  String get pedagogicalEstimate;

  /// Label under an estimated score. Must make clear the score is not an official TOEFL score.
  ///
  /// In en, this message translates to:
  /// **'Pedagogical Estimate • Not Official'**
  String get notOfficial;

  /// Shown right after a band score, e.g. '4.5 / 6.0'. Keep it as written: scores are shown with a decimal point in every language.
  ///
  /// In en, this message translates to:
  /// **'/ 6.0'**
  String get bandScale;

  /// Estimated total on the 0-120 scale. {score} is a number such as 86+.
  ///
  /// In en, this message translates to:
  /// **'Approx. {score} / 120 (2026 scale)'**
  String approxTotal(String score);

  /// CEFR level (A1 to C2) of the learner. {cefr} is the level code; translate 'CEFR' with the local acronym (e.g. CECRL in French) if there is one.
  ///
  /// In en, this message translates to:
  /// **'CEFR {cefr}'**
  String cefrLevel(String cefr);

  /// Difficulty level of an exercise, from 1 to 5.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String levelN(int level);

  /// Very short: current level of a skill out of 5, in a small tile.
  ///
  /// In en, this message translates to:
  /// **'Lvl {level}/5'**
  String levelOutOf5(int level);

  /// Small badge: the exercise adapts to the learner's level.
  ///
  /// In en, this message translates to:
  /// **'Adaptive'**
  String get adaptive;

  /// Dialog title when leaving an exercise before the end.
  ///
  /// In en, this message translates to:
  /// **'Leave this exercise?'**
  String get quitTitle;

  /// Dialog text when leaving an exercise before the end.
  ///
  /// In en, this message translates to:
  /// **'Your answers will not be saved.'**
  String get quitBody;

  /// Button label: keep it short (about 20 characters). Leaves the exercise.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get quitLeave;

  /// Button label: keep it short (about 20 characters). Stays in the exercise.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get quitStay;

  /// Error message when the exercises could not be loaded.
  ///
  /// In en, this message translates to:
  /// **'The content could not be loaded.'**
  String get loadError;

  /// Name of one of the four TOEFL skills. Keep the English name if that is what learners of your language use for the test sections; otherwise translate.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get skillReading;

  /// Name of one of the four TOEFL skills. Keep the English name if that is what learners of your language use for the test sections; otherwise translate.
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get skillListening;

  /// Name of one of the four TOEFL skills. Keep the English name if that is what learners of your language use for the test sections; otherwise translate.
  ///
  /// In en, this message translates to:
  /// **'Writing'**
  String get skillWriting;

  /// Name of one of the four TOEFL skills. Keep the English name if that is what learners of your language use for the test sections; otherwise translate.
  ///
  /// In en, this message translates to:
  /// **'Speaking'**
  String get skillSpeaking;

  /// One-line description of a TOEFL task type, under its official English name (the name itself is not translated).
  ///
  /// In en, this message translates to:
  /// **'Fill in the missing letters of words in a paragraph.'**
  String get taskDescCompleteTheWords;

  /// One-line description of a TOEFL task type, under its official English name (the name itself is not translated).
  ///
  /// In en, this message translates to:
  /// **'Short everyday texts: notices, messages, schedules.'**
  String get taskDescReadDailyLife;

  /// One-line description of a TOEFL task type, under its official English name (the name itself is not translated).
  ///
  /// In en, this message translates to:
  /// **'An academic passage of about 200 words, 5 questions.'**
  String get taskDescReadAcademicPassage;

  /// One-line description of a TOEFL task type, under its official English name (the name itself is not translated).
  ///
  /// In en, this message translates to:
  /// **'Hear one sentence and choose the best reply.'**
  String get taskDescListenChooseResponse;

  /// One-line description of a TOEFL task type, under its official English name (the name itself is not translated).
  ///
  /// In en, this message translates to:
  /// **'A short conversation, 2 questions.'**
  String get taskDescListenConversation;

  /// One-line description of a TOEFL task type, under its official English name (the name itself is not translated).
  ///
  /// In en, this message translates to:
  /// **'A campus or class announcement, 2 questions.'**
  String get taskDescListenAnnouncement;

  /// One-line description of a TOEFL task type, under its official English name (the name itself is not translated).
  ///
  /// In en, this message translates to:
  /// **'A short lecture, 4 questions.'**
  String get taskDescListenAcademicTalk;

  /// One-line description of a TOEFL task type, under its official English name (the name itself is not translated).
  ///
  /// In en, this message translates to:
  /// **'Put the words in order to make a correct reply.'**
  String get taskDescBuildSentence;

  /// One-line description of a TOEFL task type, under its official English name (the name itself is not translated).
  ///
  /// In en, this message translates to:
  /// **'Write an email in 7 minutes.'**
  String get taskDescWriteEmail;

  /// One-line description of a TOEFL task type, under its official English name (the name itself is not translated).
  ///
  /// In en, this message translates to:
  /// **'Join a class discussion in 10 minutes.'**
  String get taskDescAcademicDiscussion;

  /// One-line description of a TOEFL task type, under its official English name (the name itself is not translated).
  ///
  /// In en, this message translates to:
  /// **'Repeat 7 sentences exactly as you hear them.'**
  String get taskDescListenAndRepeat;

  /// One-line description of a TOEFL task type, under its official English name (the name itself is not translated).
  ///
  /// In en, this message translates to:
  /// **'Answer 4 interview questions, 45 seconds each.'**
  String get taskDescTakeInterview;

  /// Name of a recurring weakness ('blocker') detected in the learner's answers: 1 to 3 words.
  ///
  /// In en, this message translates to:
  /// **'Time management'**
  String get blockerTimeManagement;

  /// Name of a recurring weakness ('blocker') detected in the learner's answers: 1 to 3 words.
  ///
  /// In en, this message translates to:
  /// **'Fluency'**
  String get blockerFluency;

  /// Name of a recurring weakness ('blocker') detected in the learner's answers: 1 to 3 words.
  ///
  /// In en, this message translates to:
  /// **'Argumentation'**
  String get blockerArgumentation;

  /// Name of a recurring weakness ('blocker') detected in the learner's answers: 1 to 3 words.
  ///
  /// In en, this message translates to:
  /// **'Organization'**
  String get blockerOrganization;

  /// Name of a recurring weakness ('blocker') detected in the learner's answers: 1 to 3 words.
  ///
  /// In en, this message translates to:
  /// **'Vocabulary'**
  String get blockerVocabulary;

  /// Name of a recurring weakness ('blocker') detected in the learner's answers: 1 to 3 words.
  ///
  /// In en, this message translates to:
  /// **'Grammar'**
  String get blockerGrammar;

  /// Name of a recurring weakness ('blocker') detected in the learner's answers: 1 to 3 words.
  ///
  /// In en, this message translates to:
  /// **'Detail comprehension'**
  String get blockerDetailComprehension;

  /// Name of a recurring weakness ('blocker') detected in the learner's answers: 1 to 3 words.
  ///
  /// In en, this message translates to:
  /// **'Inference'**
  String get blockerInference;

  /// Name of a recurring weakness ('blocker') detected in the learner's answers: 1 to 3 words.
  ///
  /// In en, this message translates to:
  /// **'Tone and conventions'**
  String get blockerSocialConventions;

  /// Name of a recurring weakness ('blocker') detected in the learner's answers: 1 to 3 words.
  ///
  /// In en, this message translates to:
  /// **'Intelligibility'**
  String get blockerIntelligibility;

  /// Advice shown for a recurring weakness ('blocker'): one or two short sentences, encouraging tone.
  ///
  /// In en, this message translates to:
  /// **'You run short of time or rush the end. Train with the timer and move on from items that block you.'**
  String get blockerTipTimeManagement;

  /// Advice shown for a recurring weakness ('blocker'): one or two short sentences, encouraging tone.
  ///
  /// In en, this message translates to:
  /// **'Pauses and fillers cut your answers short. Practise speaking for the full time without stopping.'**
  String get blockerTipFluency;

  /// Advice shown for a recurring weakness ('blocker'): one or two short sentences, encouraging tone.
  ///
  /// In en, this message translates to:
  /// **'State a clear position, then support it with a reason and a concrete example.'**
  String get blockerTipArgumentation;

  /// Advice shown for a recurring weakness ('blocker'): one or two short sentences, encouraging tone.
  ///
  /// In en, this message translates to:
  /// **'Link your ideas with connectors and keep one main idea per sentence.'**
  String get blockerTipOrganization;

  /// Advice shown for a recurring weakness ('blocker'): one or two short sentences, encouraging tone.
  ///
  /// In en, this message translates to:
  /// **'Unknown words block your understanding. Learn words in context and reuse synonyms.'**
  String get blockerTipVocabulary;

  /// Advice shown for a recurring weakness ('blocker'): one or two short sentences, encouraging tone.
  ///
  /// In en, this message translates to:
  /// **'Grammar slips lower your accuracy. Check verb forms, agreement and word order.'**
  String get blockerTipGrammar;

  /// Advice shown for a recurring weakness ('blocker'): one or two short sentences, encouraging tone.
  ///
  /// In en, this message translates to:
  /// **'You miss specific details. Find the exact sentence that answers before choosing.'**
  String get blockerTipDetailComprehension;

  /// Advice shown for a recurring weakness ('blocker'): one or two short sentences, encouraging tone.
  ///
  /// In en, this message translates to:
  /// **'Implied meaning trips you up. Ask what the speaker suggests, not only what is said.'**
  String get blockerTipInference;

  /// Advice shown for a recurring weakness ('blocker'): one or two short sentences, encouraging tone.
  ///
  /// In en, this message translates to:
  /// **'Match the tone to the reader: a greeting, polite requests and a closing.'**
  String get blockerTipSocialConventions;

  /// Advice shown for a recurring weakness ('blocker'): one or two short sentences, encouraging tone.
  ///
  /// In en, this message translates to:
  /// **'Some words were not recognised. Speak clearly and keep a steady pace.'**
  String get blockerTipIntelligibility;

  /// Kind of session in the 7-day study plan: 2 or 3 words.
  ///
  /// In en, this message translates to:
  /// **'Targeted drill'**
  String get focusTargetedDrill;

  /// Kind of session in the 7-day study plan: 2 or 3 words.
  ///
  /// In en, this message translates to:
  /// **'Guided practice'**
  String get focusGuidedPractice;

  /// Kind of session in the 7-day study plan: 2 or 3 words.
  ///
  /// In en, this message translates to:
  /// **'AI-coached task'**
  String get focusCoachTask;

  /// Kind of session in the 7-day study plan: 2 or 3 words.
  ///
  /// In en, this message translates to:
  /// **'Timed section'**
  String get focusTimedSection;

  /// Kind of session in the 7-day study plan: 2 or 3 words.
  ///
  /// In en, this message translates to:
  /// **'Weekly review'**
  String get focusReview;

  /// Greeting on the home screen. {name} is the learner's first name.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String hello(String name);

  /// Greeting on the home screen when no first name is set.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get helloNoName;

  /// Number of consecutive study days, in a small pill with a flame icon.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String streakDays(int count);

  /// Screen reader text for the study streak pill.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1-day study streak} other{{count}-day study streak}}'**
  String streakSemantics(int count);

  /// Title of the home card showing the band score (1-6) and the 0-120 estimate.
  ///
  /// In en, this message translates to:
  /// **'Dual Estimated Score'**
  String get dualScore;

  /// Home card text before the first level test.
  ///
  /// In en, this message translates to:
  /// **'Take the level test to get your first estimate.'**
  String get noScoreYet;

  /// Shown instead of a score when a skill has not been tested yet: 2 or 3 words.
  ///
  /// In en, this message translates to:
  /// **'Not assessed'**
  String get notAssessed;

  /// Button label: keep it short (about 20 characters). Marks a day of the plan as done.
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get markDayDone;

  /// Title of the practice tab.
  ///
  /// In en, this message translates to:
  /// **'Skill Practice'**
  String get practiceTitle;

  /// Label at the top of the Practice tab's main card, above the exercise suggested from today's program.
  ///
  /// In en, this message translates to:
  /// **'Recommended for You'**
  String get practiceForYou;

  /// Practice mode with hints and explanations (segmented button).
  ///
  /// In en, this message translates to:
  /// **'Guided Practice'**
  String get modeGuided;

  /// Practice mode with official timing (segmented button).
  ///
  /// In en, this message translates to:
  /// **'Timed Section'**
  String get modeTimed;

  /// Explains guided mode, under the mode selector.
  ///
  /// In en, this message translates to:
  /// **'Hints, transcripts and an explanation after each answer.'**
  String get guidedHelp;

  /// Explains timed mode, under the mode selector. 'Module 1' and 'Module 2' are the official section parts.
  ///
  /// In en, this message translates to:
  /// **'Official timing. Reading and Listening adapt between Module 1 and Module 2.'**
  String get timedHelp;

  /// Button label: keep it short (about 20 characters). Starts a full timed section. {skill} is a skill name.
  ///
  /// In en, this message translates to:
  /// **'Start {skill} Section'**
  String startSection(String skill);

  /// Length of a timed section. {minutes} and {items} are numbers.
  ///
  /// In en, this message translates to:
  /// **'About {minutes} min • {items} tasks'**
  String sectionLength(int items, int minutes);

  /// Badge on tasks corrected by the AI coach.
  ///
  /// In en, this message translates to:
  /// **'AI Coach'**
  String get coachBadge;

  /// Progress inside an exercise, e.g. 'Question 2 of 5'.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String questionOf(int current, int total);

  /// Button label: keep it short (about 20 characters). Reveals a hint in guided mode.
  ///
  /// In en, this message translates to:
  /// **'Show Guided Hint'**
  String get showHint;

  /// Title of the hint box.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get hint;

  /// Feedback after checking a correct answer: 1 or 2 words.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get answerCorrect;

  /// Feedback after checking a wrong answer: 1 or 2 words, kind tone.
  ///
  /// In en, this message translates to:
  /// **'Not quite'**
  String get answerIncorrect;

  /// Title of the box explaining the right answer.
  ///
  /// In en, this message translates to:
  /// **'Explanation'**
  String get explanation;

  /// Under an explanation: the weakness this question trains. {blocker} is a blocker name.
  ///
  /// In en, this message translates to:
  /// **'Blocker: {blocker}'**
  String blockerLabel(String blocker);

  /// Button label: keep it short (about 20 characters). Checks the selected answer.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get checkAnswer;

  /// Button label: keep it short (about 20 characters). Opens the results at the end of an exercise.
  ///
  /// In en, this message translates to:
  /// **'See Results'**
  String get seeResults;

  /// Screen reader label of the countdown timer.
  ///
  /// In en, this message translates to:
  /// **'Time left'**
  String get timeLeft;

  /// Instruction for the 'Complete the Words' task. The text itself stays in English.
  ///
  /// In en, this message translates to:
  /// **'Fill in the missing letters to complete the text.'**
  String get completeWordsInstruction;

  /// Screen reader label of a gap in 'Complete the Words'. {start} is the beginning of the English word, e.g. 'bea'.
  ///
  /// In en, this message translates to:
  /// **'Missing letters after {start}'**
  String gapSemantics(String start);

  /// Button label: keep it short (about 20 characters). Plays the recording.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get playAudio;

  /// Button label: keep it short (about 20 characters). Pauses the recording.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pauseAudio;

  /// Button label: keep it short (about 20 characters). Plays the recording again.
  ///
  /// In en, this message translates to:
  /// **'Replay'**
  String get replayAudio;

  /// Note under the audio player in timed mode.
  ///
  /// In en, this message translates to:
  /// **'Timed mode: you can listen only once.'**
  String get listenOnce;

  /// Playback speed, e.g. 'Speed 0.75x'. {value} is a decimal number.
  ///
  /// In en, this message translates to:
  /// **'Speed {value}x'**
  String speedLabel(String value);

  /// Button label: keep it short (about 20 characters). Shows the written script of the recording (guided mode only).
  ///
  /// In en, this message translates to:
  /// **'View Transcript (Guided Mode)'**
  String get viewTranscript;

  /// Button label: keep it short (about 20 characters). Hides the written script.
  ///
  /// In en, this message translates to:
  /// **'Hide transcript'**
  String get hideTranscript;

  /// Shown before the questions of a listening task.
  ///
  /// In en, this message translates to:
  /// **'Listen to the audio, then answer the questions.'**
  String get listenFirst;

  /// State of the audio player while it plays.
  ///
  /// In en, this message translates to:
  /// **'Playing…'**
  String get nowPlaying;

  /// State of the audio player at the end.
  ///
  /// In en, this message translates to:
  /// **'Audio finished'**
  String get audioDone;

  /// Error when the phone cannot read the script aloud. 'Text-to-speech' is the phone setting of that name.
  ///
  /// In en, this message translates to:
  /// **'Audio playback failed. Check the text-to-speech engine in the phone settings.'**
  String get ttsUnavailable;

  /// Instruction for 'Build a Sentence'. The words themselves stay in English.
  ///
  /// In en, this message translates to:
  /// **'Tap the words in order to complete the reply. One word does not belong.'**
  String get buildSentenceInstruction;

  /// Button label: keep it short (about 20 characters). Removes the words placed so far.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearAnswer;

  /// Progress inside an exercise, e.g. 'Item 2 of 5'.
  ///
  /// In en, this message translates to:
  /// **'Item {current} of {total}'**
  String itemOf(int current, int total);

  /// Label above the learner's answer in the review.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get yourAnswer;

  /// Label above the right answer in the review.
  ///
  /// In en, this message translates to:
  /// **'Correct answer'**
  String get correctAnswer;

  /// Shown when the learner gave no answer.
  ///
  /// In en, this message translates to:
  /// **'No answer'**
  String get noAnswer;

  /// Live word count under the writing area.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 word} other{{count} words}}'**
  String wordCount(int count);

  /// Word count against the target, e.g. '85 / 100 words'. {count} is written so far, {words} the target.
  ///
  /// In en, this message translates to:
  /// **'{count} / {words} words'**
  String wordTarget(int count, int words);

  /// Small note: the draft is saved on the phone.
  ///
  /// In en, this message translates to:
  /// **'Draft saved locally'**
  String get draftSaved;

  /// Button label: keep it short (about 20 characters). Sends a written or spoken answer for correction.
  ///
  /// In en, this message translates to:
  /// **'Submit for AI Coach Analysis'**
  String get submitToCoach;

  /// Label of the 'To' line of an email (task 'Write an Email').
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get emailTo;

  /// Label of the 'Subject' line of an email.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get emailSubject;

  /// Before the list of things the email must do.
  ///
  /// In en, this message translates to:
  /// **'In your email:'**
  String get inYourEmail;

  /// Placeholder in the empty writing area. The learner writes in English.
  ///
  /// In en, this message translates to:
  /// **'Start writing…'**
  String get writeHere;

  /// Label under the professor's name in 'Academic Discussion'.
  ///
  /// In en, this message translates to:
  /// **'Professor\'s question'**
  String get professorQuestion;

  /// Title above the classmates' posts in 'Academic Discussion'.
  ///
  /// In en, this message translates to:
  /// **'Classmates'**
  String get classmates;

  /// Dialog title before sending a short answer.
  ///
  /// In en, this message translates to:
  /// **'Submit a short answer?'**
  String get submitEmptyTitle;

  /// Dialog text before sending a short answer.
  ///
  /// In en, this message translates to:
  /// **'Your answer is under the suggested length. Short answers score lower.'**
  String get submitEmptyBody;

  /// Instruction for 'Listen and Repeat'.
  ///
  /// In en, this message translates to:
  /// **'Listen to each sentence, then repeat it exactly as you heard it.'**
  String get repeatInstruction;

  /// Progress in 'Listen and Repeat', e.g. 'Sentence 3 of 7'.
  ///
  /// In en, this message translates to:
  /// **'Sentence {current} of {total}'**
  String sentenceOf(int current, int total);

  /// Shown while a sentence is being played.
  ///
  /// In en, this message translates to:
  /// **'Listen…'**
  String get listenNow;

  /// Shown while recording; tapping stops it.
  ///
  /// In en, this message translates to:
  /// **'Recording… Tap to finish'**
  String get recordingTapToFinish;

  /// Status: the phone's speech recognition works offline.
  ///
  /// In en, this message translates to:
  /// **'Local Speech-to-Text Ready'**
  String get sttReady;

  /// Error when speech recognition cannot run. The learner speaks English, so the English offline pack is needed.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition is unavailable. Allow the microphone and install the English offline speech pack.'**
  String get sttUnavailable;

  /// Label above what speech recognition understood.
  ///
  /// In en, this message translates to:
  /// **'We heard'**
  String get weHeard;

  /// Label above the words the learner did not say.
  ///
  /// In en, this message translates to:
  /// **'Missing words'**
  String get missingWords;

  /// Shown when speech recognition understood nothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing was recognised.'**
  String get nothingHeard;

  /// Instruction for 'Take an Interview'.
  ///
  /// In en, this message translates to:
  /// **'Answer each question as fully as you can. You have 45 seconds per question.'**
  String get interviewInstruction;

  /// Shown just before recording starts.
  ///
  /// In en, this message translates to:
  /// **'Get ready…'**
  String get getReady;

  /// Score of one repeated sentence, out of 5.
  ///
  /// In en, this message translates to:
  /// **'Score {score} / 5'**
  String repeatScore(String score);

  /// Title of the example answer (in English).
  ///
  /// In en, this message translates to:
  /// **'Model answer'**
  String get modelAnswer;

  /// Title of the results screen.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get resultsTitle;

  /// Points scored, e.g. '4 / 5'.
  ///
  /// In en, this message translates to:
  /// **'{points} / {max}'**
  String pointsOutOf(String max, String points);

  /// Label of the estimated band score (1-6) on the results screen.
  ///
  /// In en, this message translates to:
  /// **'Estimated Band'**
  String get estimatedBand;

  /// After an exercise: the level goes up. {level} is 1 to 5.
  ///
  /// In en, this message translates to:
  /// **'Level up: next exercises at level {level}.'**
  String levelUp(int level);

  /// After an exercise: the level goes down, said kindly.
  ///
  /// In en, this message translates to:
  /// **'Level adjusted to {level} to consolidate.'**
  String levelDown(int level);

  /// After an exercise: the level stays the same.
  ///
  /// In en, this message translates to:
  /// **'Level {level} kept.'**
  String levelSame(int level);

  /// Section title on the results screen.
  ///
  /// In en, this message translates to:
  /// **'Review your answers'**
  String get reviewAnswers;

  /// Button label: keep it short (about 20 characters). Starts the same kind of exercise again.
  ///
  /// In en, this message translates to:
  /// **'Practise Again'**
  String get practiseAgain;

  /// Shown when every answer is right.
  ///
  /// In en, this message translates to:
  /// **'Every answer is correct.'**
  String get allCorrect;

  /// Title of the coach feedback screen.
  ///
  /// In en, this message translates to:
  /// **'AI Coaching Feedback'**
  String get feedbackTitle;

  /// Badge: this feedback was made by the offline analysis pack. Never name the AI model.
  ///
  /// In en, this message translates to:
  /// **'Offline Analysis Pack'**
  String get onDeviceBadge;

  /// Badge: this feedback was made by the rule-based rubric (no AI).
  ///
  /// In en, this message translates to:
  /// **'Rule-based rubric'**
  String get rulesBadge;

  /// Score of a writing or speaking task on the official 0-5 task scale.
  ///
  /// In en, this message translates to:
  /// **'Task score {score} / 5'**
  String taskScore(String score);

  /// Feedback section title: strengths.
  ///
  /// In en, this message translates to:
  /// **'What You Did Well'**
  String get whatWentWell;

  /// Feedback section title: the 2 or 3 most important things to improve.
  ///
  /// In en, this message translates to:
  /// **'Priority Improvements'**
  String get priorityImprovements;

  /// Feedback section title: the learner's answer rewritten in better English.
  ///
  /// In en, this message translates to:
  /// **'Model Reformulation'**
  String get modelReformulation;

  /// Button label: keep it short (about 20 characters). Copies the text.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// Confirmation after copying.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// Button label: keep it short (about 20 characters). Adds the feedback's priorities to the study plan.
  ///
  /// In en, this message translates to:
  /// **'Add to My Program'**
  String get addToPlan;

  /// Confirmation after adding priorities to the plan.
  ///
  /// In en, this message translates to:
  /// **'Your program now targets these priorities.'**
  String get addedToPlan;

  /// Note under the model answer, which stays in English.
  ///
  /// In en, this message translates to:
  /// **'The model answer stays in English, the language of the test.'**
  String get feedbackLanguageNote;

  /// Title of the coach tab.
  ///
  /// In en, this message translates to:
  /// **'AI Coach'**
  String get coachTitle;

  /// Introduction on the coach tab.
  ///
  /// In en, this message translates to:
  /// **'Corrects your Writing and Speaking with the TOEFL criteria: strengths, 2–3 priorities and a model answer.'**
  String get coachIntro;

  /// Offline analysis pack (downloadable on-device engine) status, in Settings and on the coach screen. Never name the underlying AI model.
  ///
  /// In en, this message translates to:
  /// **'Downloaded & Ready'**
  String get modelReady;

  /// Offline analysis pack (downloadable on-device engine) status, in Settings and on the coach screen. Never name the underlying AI model.
  ///
  /// In en, this message translates to:
  /// **'Not downloaded'**
  String get modelNotInstalled;

  /// Offline analysis pack (downloadable on-device engine) status, in Settings and on the coach screen. Never name the underlying AI model.
  ///
  /// In en, this message translates to:
  /// **'Downloading… {percent}%'**
  String modelDownloading(int percent);

  /// Offline analysis pack (downloadable on-device engine) status, in Settings and on the coach screen. Never name the underlying AI model.
  ///
  /// In en, this message translates to:
  /// **'Connect to Wi-Fi to download, or turn off \"Wi-Fi only\".'**
  String get modelErrorWifi;

  /// Offline analysis pack (downloadable on-device engine) status, in Settings and on the coach screen. Never name the underlying AI model.
  ///
  /// In en, this message translates to:
  /// **'Download failed. Check your connection and try again.'**
  String get modelErrorFailed;

  /// Offline analysis pack (downloadable on-device engine) status, in Settings and on the coach screen. Never name the underlying AI model.
  ///
  /// In en, this message translates to:
  /// **'This phone cannot run the offline analysis pack. The rule-based rubric will correct your answers.'**
  String get modelErrorDevice;

  /// Note while the offline pack is not ready.
  ///
  /// In en, this message translates to:
  /// **'Until the pack is ready, the rule-based rubric corrects your answers.'**
  String get usingRules;

  /// Section title: tasks corrected by the coach.
  ///
  /// In en, this message translates to:
  /// **'Coached tasks'**
  String get coachedTasks;

  /// Section title: the learner's recurring weaknesses.
  ///
  /// In en, this message translates to:
  /// **'Your recurring blockers'**
  String get recurringBlockers;

  /// Shown when no recurring weakness has been found.
  ///
  /// In en, this message translates to:
  /// **'No blocker identified yet.'**
  String get noBlockers;

  /// Section title: latest feedback.
  ///
  /// In en, this message translates to:
  /// **'Recent feedback'**
  String get recentFeedback;

  /// Shown before the first corrected task.
  ///
  /// In en, this message translates to:
  /// **'Submit a Writing or Speaking task to get your first feedback.'**
  String get noFeedback;

  /// Button label: keep it short (about 20 characters). Downloads the offline analysis pack.
  ///
  /// In en, this message translates to:
  /// **'Download the Pack'**
  String get downloadModel;

  /// Title of the first screen after signing in.
  ///
  /// In en, this message translates to:
  /// **'Find your TOEFL level'**
  String get welcomeTitle;

  /// Text of the first screen after signing in.
  ///
  /// In en, this message translates to:
  /// **'Take the level test once: it measures the four skills and shapes a program made for you, up to exam day.'**
  String get welcomeBody;

  /// Label of the first-name field.
  ///
  /// In en, this message translates to:
  /// **'Your first name'**
  String get yourName;

  /// Text of the free diagnostic card. Keep the skill names as in your 'skill' translations.
  ///
  /// In en, this message translates to:
  /// **'Reading, Listening, Writing and Speaking in the 2026 TOEFL iBT format.'**
  String get diagnosticCardBody;

  /// Progress in the diagnostic, e.g. 'Part 2 of 4'.
  ///
  /// In en, this message translates to:
  /// **'Part {current} of {total}'**
  String partOf(int current, int total);

  /// Shown while the diagnostic results are computed.
  ///
  /// In en, this message translates to:
  /// **'Calculating your baseline…'**
  String get diagnosticSaving;

  /// Title of the diagnostic results: the learner's starting level.
  ///
  /// In en, this message translates to:
  /// **'Your Baseline'**
  String get baselineTitle;

  /// Badge at the top of the level test results.
  ///
  /// In en, this message translates to:
  /// **'Level Test Complete'**
  String get diagnosticComplete;

  /// Label of the main weakness found by the diagnostic.
  ///
  /// In en, this message translates to:
  /// **'Priority Blocker'**
  String get priorityBlocker;

  /// Note: starting levels were set from the diagnostic.
  ///
  /// In en, this message translates to:
  /// **'Starting levels are set for adaptive practice.'**
  String get startingLevels;

  /// Title of the statistics tab.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get statsTitle;

  /// Chart title: score over time.
  ///
  /// In en, this message translates to:
  /// **'Score Evolution'**
  String get scoreEvolution;

  /// Chart period.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get last30Days;

  /// Shown when there is not enough data for the chart.
  ///
  /// In en, this message translates to:
  /// **'Complete a few sessions to see your curve.'**
  String get notEnoughData;

  /// Section title: level in each skill.
  ///
  /// In en, this message translates to:
  /// **'Skill Mastery'**
  String get skillMastery;

  /// Section title: latest sessions.
  ///
  /// In en, this message translates to:
  /// **'Recent Sessions'**
  String get recentSessions;

  /// Button label under the recent sessions list in Stats: shows more sessions.
  ///
  /// In en, this message translates to:
  /// **'Show More'**
  String get showMore;

  /// Shown before the first session.
  ///
  /// In en, this message translates to:
  /// **'No sessions yet.'**
  String get noSessions;

  /// Relative date in a list.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// Relative date in a list.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// Target band score line on the chart, e.g. 'Target 5.0'.
  ///
  /// In en, this message translates to:
  /// **'Target {band}'**
  String targetBand(String band);

  /// Screen reader description of the score chart. {band} is the latest score.
  ///
  /// In en, this message translates to:
  /// **'Overall band over the last 30 days, latest {band}'**
  String chartSemantics(String band);

  /// Title of the settings tab.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Settings section title for the offline analysis pack. Never name the AI model.
  ///
  /// In en, this message translates to:
  /// **'Offline Analysis Pack'**
  String get offlineCoach;

  /// Offline analysis pack (downloadable on-device engine). Never name the underlying AI model.
  ///
  /// In en, this message translates to:
  /// **'Best feedback. Suits phones with 8 GB of RAM or more.'**
  String get packStandardHint;

  /// Offline analysis pack (downloadable on-device engine). Never name the underlying AI model.
  ///
  /// In en, this message translates to:
  /// **'Lighter pack for phones with less memory.'**
  String get packCompactHint;

  /// Download size, e.g. '3.7 GB'. Use the local abbreviation for gigabytes.
  ///
  /// In en, this message translates to:
  /// **'{size} GB'**
  String modelSize(String size);

  /// Settings switch: download only on Wi-Fi.
  ///
  /// In en, this message translates to:
  /// **'Download on Wi-Fi only'**
  String get wifiOnly;

  /// Button label: keep it short (about 20 characters). Checks the downloaded pack.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verifyModel;

  /// Button label: keep it short (about 20 characters). Deletes the downloaded pack.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeModel;

  /// Dialog text before deleting the pack.
  ///
  /// In en, this message translates to:
  /// **'Remove the pack from this phone? You can download it again later.'**
  String get removeModelConfirm;

  /// Settings section title.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// Settings row and picker title: interface language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// First choice of the language picker: follow the phone's language.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// Settings row: the learner's first name.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get displayName;

  /// Settings row: time of the daily study reminder.
  ///
  /// In en, this message translates to:
  /// **'Daily study reminder'**
  String get reminderTime;

  /// Settings switch (title).
  ///
  /// In en, this message translates to:
  /// **'Explanations in English'**
  String get explanationsInEnglish;

  /// Settings switch (explanation under the title).
  ///
  /// In en, this message translates to:
  /// **'Show hints, explanations and coach feedback in English instead of the interface language. The tests are always in English.'**
  String get explanationsInEnglishHint;

  /// Settings switch: correct answers with the rule-based rubric when the offline pack cannot.
  ///
  /// In en, this message translates to:
  /// **'Rule-based fallback'**
  String get ruleFallback;

  /// Explanation under the rule-based fallback switch.
  ///
  /// In en, this message translates to:
  /// **'Correct answers with the rubric when the model is unavailable.'**
  String get ruleFallbackHint;

  /// Settings section title.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// App version, e.g. 'Version 1.0.0'.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String versionLabel(String version);

  /// Legal notice required on the login and settings screens. Keep the meaning exact: the app is independent and not endorsed by ETS; TOEFL and TOEFL iBT stay as written.
  ///
  /// In en, this message translates to:
  /// **'TOEFL and TOEFL iBT are registered trademarks of ETS. TOEFL MASTER is an independent educational app, not endorsed or approved by ETS.'**
  String get trademark;

  /// Legal note: the scores are estimates, not official TOEFL scores. Keep the meaning exact.
  ///
  /// In en, this message translates to:
  /// **'Scores are pedagogical estimates, not official TOEFL scores.'**
  String get estimateDisclaimer;

  /// Button label: keep it short (about 20 characters). A Settings row that starts the level test again.
  ///
  /// In en, this message translates to:
  /// **'Retake the Level Test'**
  String get retakeDiagnostic;

  /// Button label: keep it short (about 20 characters). Deletes all progress.
  ///
  /// In en, this message translates to:
  /// **'Reset progress'**
  String get resetProgress;

  /// Dialog text before deleting all progress.
  ///
  /// In en, this message translates to:
  /// **'Delete every session, level and your program?'**
  String get resetConfirm;

  /// Button label: keep it short (about 20 characters). Confirms deleting all progress.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetAction;

  /// Part of a timed section, e.g. 'Module 1'.
  ///
  /// In en, this message translates to:
  /// **'Module {module}'**
  String moduleLabel(int module);

  /// Badge: Module 2 is easier, based on Module 1.
  ///
  /// In en, this message translates to:
  /// **'Adaptive: Easier'**
  String get adaptiveEasier;

  /// Badge: Module 2 is harder, based on Module 1.
  ///
  /// In en, this message translates to:
  /// **'Adaptive: Harder'**
  String get adaptiveHarder;

  /// Badge: Module 2 stays at the same level.
  ///
  /// In en, this message translates to:
  /// **'Adaptive: Same level'**
  String get adaptiveSame;

  /// Shown at the end of a module, e.g. 'Module 1 complete'.
  ///
  /// In en, this message translates to:
  /// **'Module {module} complete'**
  String moduleComplete(int module);

  /// Shown before Module 2.
  ///
  /// In en, this message translates to:
  /// **'Module 2 adapts to how you did in Module 1.'**
  String get module2Intro;

  /// Title at the end of a timed section.
  ///
  /// In en, this message translates to:
  /// **'Section complete'**
  String get sectionComplete;

  /// Score label for a section. {skill} is a skill name.
  ///
  /// In en, this message translates to:
  /// **'{skill} section'**
  String sectionBand(String skill);

  /// Button label: keep it short (about 20 characters). Shows the chart data as a table (accessibility).
  ///
  /// In en, this message translates to:
  /// **'Show data table'**
  String get showTable;

  /// Button label: keep it short (about 20 characters). Shows the chart again.
  ///
  /// In en, this message translates to:
  /// **'Show chart'**
  String get showChart;

  /// Settings section title.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressHeader;

  /// Settings: choice between the Standard and Compact packs.
  ///
  /// In en, this message translates to:
  /// **'Pack version'**
  String get modelChoiceLabel;

  /// Shown when no first name is set.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get nameNotSet;

  /// Button label: keep it short (about 20 characters). Saves.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// Name of the larger offline analysis pack (best feedback). A coach's name: write "Coach Mehdi" exactly like this in every language. Never name the underlying AI model.
  ///
  /// In en, this message translates to:
  /// **'Coach Mehdi'**
  String get packStandard;

  /// Name of the lighter offline analysis pack. A coach's name: write "Coach Aaron" exactly like this in every language. Never name the underlying AI model.
  ///
  /// In en, this message translates to:
  /// **'Coach Aaron'**
  String get packCompact;

  /// Login screen, under the logo. Keep 'TOEFL iBT'.
  ///
  /// In en, this message translates to:
  /// **'Your personal coach for the TOEFL iBT'**
  String get loginTagline;

  /// Login screen card title: one word if possible.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get loginTitle;

  /// Login screen card text: why signing in with Google is required.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Google account to start. Your progress and your plan stay safe and follow you on every phone.'**
  String get loginBody;

  /// Login screen, benefit 1 (with a cloud icon).
  ///
  /// In en, this message translates to:
  /// **'Progress saved and synced across your phones'**
  String get loginBenefitSync;

  /// Login screen, benefit 2 (with a calendar icon).
  ///
  /// In en, this message translates to:
  /// **'A program made for you, up to exam day'**
  String get loginBenefitPlan;

  /// Login screen, benefit 3 (with a bell icon).
  ///
  /// In en, this message translates to:
  /// **'Notified as soon as new exercises and lessons arrive'**
  String get loginBenefitAlerts;

  /// Login screen error when there is no internet connection.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Signing in needs the internet; afterwards the app also works offline.'**
  String get loginOffline;

  /// Login screen message when the server ended the session.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again: your progress on this phone is kept.'**
  String get sessionExpired;

  /// Settings section title: the learner's account and synchronisation.
  ///
  /// In en, this message translates to:
  /// **'Account & Sync'**
  String get accountHeader;

  /// Google sign-in button. Use the wording Google uses in your language for 'Continue with Google' (it appears in Google's own sign-in screens).
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get signInGoogle;

  /// Developers only (debug builds). May stay in English.
  ///
  /// In en, this message translates to:
  /// **'Developer sign-in'**
  String get signInDev;

  /// Sign-in error. {reason} is a technical reason, often in English.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed: {reason}'**
  String signInFailed(String reason);

  /// Settings, account card: state of the synchronisation with the server.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// Settings, account card: state of the synchronisation with the server.
  ///
  /// In en, this message translates to:
  /// **'Last sync: {time}'**
  String syncLast(String time);

  /// Settings, account card: state of the synchronisation with the server.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get syncNever;

  /// Settings, account card: state of the synchronisation with the server.
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get syncRunning;

  /// Settings, account card: state of the synchronisation with the server.
  ///
  /// In en, this message translates to:
  /// **'Offline. Your work is saved on this phone and will sync later.'**
  String get syncOffline;

  /// Settings, account card: state of the synchronisation with the server.
  ///
  /// In en, this message translates to:
  /// **'Sync failed. It will be retried automatically.'**
  String get syncFailed;

  /// Button label: keep it short (about 20 characters). Signs out.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// Dialog before signing out when some results have not been uploaded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 result has not reached the server yet. Signing out now deletes it from this phone.} other{{count} results have not reached the server yet. Signing out now deletes them from this phone.}}'**
  String signOutPending(int count);

  /// Button label: keep it short (about 20 characters). Signs out despite unsent results.
  ///
  /// In en, this message translates to:
  /// **'Sign out anyway'**
  String get signOutAnyway;

  /// Button label: keep it short (about 20 characters). Deletes the account (red).
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get deleteAccount;

  /// Dialog text before deleting the account.
  ///
  /// In en, this message translates to:
  /// **'Delete your account and all your progress on our server? This cannot be undone.'**
  String get deleteAccountConfirm;

  /// Error when the account could not be deleted.
  ///
  /// In en, this message translates to:
  /// **'The account could not be deleted. Check your connection and try again.'**
  String get deleteAccountFailed;

  /// Error: resetting progress needs the internet.
  ///
  /// In en, this message translates to:
  /// **'Connect to the internet to reset your account\'s progress.'**
  String get resetNeedsNetwork;

  /// Title of the notifications screen.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// Shown when there are no notifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet. New lessons and exercises will show up here.'**
  String get notificationsEmpty;

  /// Screen reader label of the bell button with the unread count.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Notifications} =1{Notifications, 1 unread} other{Notifications, {count} unread}}'**
  String notificationsSemantics(int count);

  /// Button label: keep it short (about 20 characters). In the banner at the top of the screen: opens the new content.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get bannerOpen;

  /// Banner title when new exercises or lessons arrive.
  ///
  /// In en, this message translates to:
  /// **'New content available'**
  String get newContentTitle;

  /// Banner text when new exercises or lessons arrive.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new item is ready.} other{{count} new items are ready.}}'**
  String newContentBody(int count);

  /// Title of the lessons screen.
  ///
  /// In en, this message translates to:
  /// **'Lessons'**
  String get coursesTitle;

  /// Shown when no lesson has been downloaded yet.
  ///
  /// In en, this message translates to:
  /// **'No lessons yet. They download automatically when you are online.'**
  String get coursesEmpty;

  /// Card title on the practice tab, opens the lessons.
  ///
  /// In en, this message translates to:
  /// **'Lessons & Methods'**
  String get coursesEntry;

  /// Card text under 'Lessons & Methods'.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Downloaded when you are online} =1{1 lesson, readable offline} other{{count} lessons, readable offline}}'**
  String coursesEntryCount(int count);

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Clear position'**
  String get fbClearPositionTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'You state where you stand early, so your contribution is easy to follow.'**
  String get fbClearPositionBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'You join the discussion'**
  String get fbJoinDiscussionTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Referring to a classmate\'s post shows you are contributing to a real conversation.'**
  String get fbJoinDiscussionBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Concrete support'**
  String get fbConcreteSupportTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Your example or detail makes the argument convincing.'**
  String get fbConcreteSupportBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Every point covered'**
  String get fbEveryPointCoveredTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Your email addresses each thing the task asks you to do.'**
  String get fbEveryPointCoveredBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Polite requests'**
  String get fbPoliteRequestsTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Phrases such as \"Could you…\" keep the tone appropriate for the reader.'**
  String get fbPoliteRequestsBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Linked ideas'**
  String get fbLinkedIdeasTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'You use several different transitions to connect your sentences.'**
  String get fbLinkedIdeasBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Well developed'**
  String get fbWellDevelopedTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'At {words, plural, =1{1 word} other{{words} words}} you go beyond the minimum for this task.'**
  String fbWellDevelopedBody(int words);

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'You completed the task'**
  String get fbCompletedTaskTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Writing a full answer under time pressure is the first step; now let us make it stronger.'**
  String get fbCompletedTaskBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Cover every bullet point'**
  String get fbCoverBulletsTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Raters check that the email does all three things asked. Give each one at least a sentence.'**
  String get fbCoverBulletsBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Open with a greeting'**
  String get fbOpenGreetingTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Start with \"Dear…\" or \"Hi…\" followed by the reader\'s name or role.'**
  String get fbOpenGreetingBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Close the email properly'**
  String get fbCloseEmailTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'End with a line such as \"Thank you for your help. Best regards,\" and your name.'**
  String get fbCloseEmailBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'State your opinion first'**
  String get fbOpinionFirstTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Open with one sentence that answers the professor\'s question, for example \"I believe…\".'**
  String get fbOpinionFirstBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Add a specific example'**
  String get fbAddExampleTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Support your main reason with one concrete case introduced by \"For example\".'**
  String get fbAddExampleBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Respond to a classmate'**
  String get fbRespondClassmateTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Mention {name}\'s idea, then agree or explain why you see it differently.'**
  String fbRespondClassmateBody(String name);

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Develop your answer'**
  String get fbDevelopAnswerTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Aim for at least {words, plural, =1{1 word} other{{words} words}}: add a reason and explain why it matters.'**
  String fbDevelopAnswerBody(int words);

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Vary your transitions'**
  String get fbVaryTransitionsTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'You repeat \"{word}\". Alternate with \"In addition\", \"Consequently\" or \"As a result\".'**
  String fbVaryTransitionsBody(String word);

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Check capitalization'**
  String get fbCapitalizationTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Start every sentence with a capital letter and always write \"I\" in capitals.'**
  String get fbCapitalizationBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Broaden your vocabulary'**
  String get fbBroadenVocabularyTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Several words come back often. Use synonyms to show range.'**
  String get fbBroadenVocabularyBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Conversational pace'**
  String get fbConversationalPaceTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'About {wpm, plural, =1{1 word} other{{wpm} words}} per minute: natural and easy to follow.'**
  String fbConversationalPaceBody(int wpm);

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Personal examples'**
  String get fbPersonalExamplesTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'You support your answers with your own experience, as the interview invites.'**
  String get fbPersonalExamplesBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Clear opinions'**
  String get fbClearOpinionsTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'When asked for your view, you state it directly before explaining.'**
  String get fbClearOpinionsBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Few hesitations'**
  String get fbFewHesitationsTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Fillers such as \"um\" are rare and do not get in the way of meaning.'**
  String get fbFewHesitationsBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'You answered every question'**
  String get fbAnsweredEveryTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Keeping the conversation going under time pressure is the core skill. Keep practising aloud daily.'**
  String get fbAnsweredEveryBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Use the full 45 seconds'**
  String get fbUseFullTimeTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'You spoke for about {seconds, plural, =1{1 second} other{{seconds} seconds}} per question. Add a reason and an example to each answer.'**
  String fbUseFullTimeBody(int seconds);

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Build fluency'**
  String get fbBuildFluencyTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Your pace was slow. Rehearse openers such as \"The main reason is…\" until they come automatically.'**
  String get fbBuildFluencyBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Reduce fillers'**
  String get fbReduceFillersTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'We counted {count, plural, =1{1 filler} other{{count} fillers}}. A short silent pause sounds more confident than \"um\".'**
  String fbReduceFillersBody(int count);

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Give examples'**
  String get fbGiveExamplesTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'The first questions ask about your experience: describe one specific moment for each.'**
  String get fbGiveExamplesBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Link your ideas'**
  String get fbLinkIdeasTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Use connectors such as \"because\", \"for example\" and \"on the other hand\" between sentences.'**
  String get fbLinkIdeasBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'A first attempt'**
  String get fbFirstAttemptTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'There was almost nothing to assess this time. Try again and write or speak as much as you can.'**
  String get fbFirstAttemptBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Produce a full answer'**
  String get fbFullAnswerTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'A blank or very short answer scores 0. Start with one sentence that answers the question.'**
  String get fbFullAnswerBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Use the model answer'**
  String get fbUseModelTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Read the reformulation below aloud, then try the task again in your own words.'**
  String get fbUseModelBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Vary sentence structure'**
  String get fbVaryStructureTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Mix short sentences with longer ones that use \"although\", \"which\" or \"because\".'**
  String get fbVaryStructureBody;

  /// Coach feedback point (title), rubric coach. Quoted English phrases are examples for the test: keep them in English.
  ///
  /// In en, this message translates to:
  /// **'Use more precise words'**
  String get fbPreciseWordsTitle;

  /// Coach feedback point (explanation), rubric coach. Quoted English words and phrases are examples to use in the test: keep them in English, with the local quotation marks.
  ///
  /// In en, this message translates to:
  /// **'Replace general words such as \"good\" or \"things\" with precise vocabulary.'**
  String get fbPreciseWordsBody;

  /// Name of a scoring criterion shown with its score out of 5 on the feedback screen.
  ///
  /// In en, this message translates to:
  /// **'Elaboration'**
  String get criterionElaboration;

  /// Name of a scoring criterion shown with its score out of 5 on the feedback screen.
  ///
  /// In en, this message translates to:
  /// **'Language range'**
  String get criterionLanguageRange;

  /// Name of a scoring criterion shown with its score out of 5 on the feedback screen.
  ///
  /// In en, this message translates to:
  /// **'Accuracy'**
  String get criterionAccuracy;

  /// Name of a scoring criterion shown with its score out of 5 on the feedback screen.
  ///
  /// In en, this message translates to:
  /// **'Social conventions'**
  String get criterionSocialConventions;

  /// Name of a scoring criterion shown with its score out of 5 on the feedback screen.
  ///
  /// In en, this message translates to:
  /// **'Pace & fluency'**
  String get criterionPaceFluency;

  /// Title of the screen that follows the analysis of one Writing or Speaking answer, with a 0-100% bar.
  ///
  /// In en, this message translates to:
  /// **'Answer analysis'**
  String get analysisTitle;

  /// Step 1 of 4 of the analysis of an answer, in a checklist: the answer is saved and compressed on the phone.
  ///
  /// In en, this message translates to:
  /// **'Preparing your answer'**
  String get analysisStepPrepare;

  /// Step 2 of 4 of the analysis: the answer is sent to the server.
  ///
  /// In en, this message translates to:
  /// **'Sending your answer'**
  String get analysisStepSend;

  /// Step 3 of 4 of the analysis: the pedagogical analysis engine on the server checks the grammar and structure of the answer.
  ///
  /// In en, this message translates to:
  /// **'Checking grammar and structure'**
  String get analysisStepAnalyse;

  /// Step 3 of 4 when there is no connection: the Offline Analysis Pack checks the answer on the phone.
  ///
  /// In en, this message translates to:
  /// **'Checking grammar and structure on this phone'**
  String get analysisStepAnalyseDevice;

  /// Last step of the analysis of a practice task: the 7-day revision plan is updated from the new score.
  ///
  /// In en, this message translates to:
  /// **'Updating your program'**
  String get analysisStepPlan;

  /// Last step of the analysis during the diagnostic or a timed section: the score is saved.
  ///
  /// In en, this message translates to:
  /// **'Saving your result'**
  String get analysisStepSave;

  /// The answer waits its turn on the server. {ahead} is how many answers will be analysed before it (0: it is next).
  ///
  /// In en, this message translates to:
  /// **'{ahead, plural, =0{Your answer is next in line.} =1{1 answer ahead of yours.} other{{ahead} answers ahead of yours.}}'**
  String analysisQueued(int ahead);

  /// The phone is offline and the Offline Analysis Pack is not downloaded, so the analysis waits for the internet.
  ///
  /// In en, this message translates to:
  /// **'No connection. The analysis starts as soon as you are back online.'**
  String get analysisWaitingNetwork;

  /// The analysis failed. The instant estimate is the rule-based score, available at once.
  ///
  /// In en, this message translates to:
  /// **'The analysis could not be finished. Try again, or use the instant estimate.'**
  String get analysisFailedBody;

  /// Status after the learner cancelled an analysis.
  ///
  /// In en, this message translates to:
  /// **'Analysis cancelled. This answer was not saved.'**
  String get analysisCancelled;

  /// Banner title and status: the analysis is finished and the coach's feedback can be read.
  ///
  /// In en, this message translates to:
  /// **'Your feedback is ready'**
  String get analysisReadyTitle;

  /// Banner text under 'Your feedback is ready'. {task} is the official English task name, such as Write an Email; it is not translated.
  ///
  /// In en, this message translates to:
  /// **'{task}: see your score and corrections.'**
  String analysisReadyBody(String task);

  /// Title of the dialog that confirms cancelling an analysis.
  ///
  /// In en, this message translates to:
  /// **'Cancel this analysis?'**
  String get analysisCancelTitle;

  /// Text of the dialog that confirms cancelling an analysis.
  ///
  /// In en, this message translates to:
  /// **'This answer will not be scored or saved in your history.'**
  String get analysisCancelBody;

  /// Button label: keep it short (about 20 characters). In the cancel dialog: do not cancel, the analysis goes on.
  ///
  /// In en, this message translates to:
  /// **'Keep analysing'**
  String get analysisKeep;

  /// Button label: keep it short (about 20 characters). Stops the analysis of the answer.
  ///
  /// In en, this message translates to:
  /// **'Cancel analysis'**
  String get analysisCancel;

  /// Button label: keep it short (about 20 characters). Skips the detailed analysis: the answer is scored at once by the rule-based rubric.
  ///
  /// In en, this message translates to:
  /// **'Use the instant estimate'**
  String get analysisUseEstimate;

  /// Button label: keep it short (about 20 characters). Opens the coach's feedback once the analysis is done.
  ///
  /// In en, this message translates to:
  /// **'See my feedback'**
  String get analysisOpenFeedback;

  /// Button label: keep it short (about 20 characters). Leaves the waiting screen; the analysis carries on while the learner uses the app.
  ///
  /// In en, this message translates to:
  /// **'Continue in the background'**
  String get analysisBackground;

  /// The free plan's daily number of server analyses is used up, so the answer is scored on the phone.
  ///
  /// In en, this message translates to:
  /// **'You have used today\'s analyses on the server. This answer is scored on this phone instead.'**
  String get analysisLimitReached;

  /// Note on the waiting screen: the learner may leave it and will be told when the feedback is ready.
  ///
  /// In en, this message translates to:
  /// **'You can leave this screen and keep practising. We will tell you as soon as your feedback is ready.'**
  String get analysisBackgroundHint;

  /// Shown when opening an analysis that was deleted, for example after signing out.
  ///
  /// In en, this message translates to:
  /// **'This analysis is no longer available.'**
  String get analysisNotFound;

  /// Strip above the bottom tabs: the analyses in progress wait for the internet.
  ///
  /// In en, this message translates to:
  /// **'Analysis waiting for a connection'**
  String get analysisStripWaiting;

  /// Very short, in a results table: this skill's score is still being analysed.
  ///
  /// In en, this message translates to:
  /// **'Analysing…'**
  String get analysingShort;

  /// Strip above the bottom tabs, and results screens: how many answers are being analysed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Analysing your answer} other{Analysing {count} answers}}'**
  String analysingCount(int count);

  /// A percentage, such as 62%. Write it the way your language does (space, sign before or after the number).
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String percentValue(int percent);

  /// Diagnostic results screen while the Writing and Speaking answers are still being analysed.
  ///
  /// In en, this message translates to:
  /// **'Your overall estimate appears once your Writing and Speaking answers are analysed. You can leave this screen: we will tell you when it is ready.'**
  String get diagnosticPendingBody;

  /// End of a timed section while Writing or Speaking answers are still being analysed.
  ///
  /// In en, this message translates to:
  /// **'Your section score appears once your answers are analysed. You can leave this screen: we will tell you when it is ready.'**
  String get sectionPendingBody;

  /// Name of the analysis engine on the server: a badge on feedback, and a Settings heading. Never name the AI model. Keep it parallel to 'Offline Analysis Pack'.
  ///
  /// In en, this message translates to:
  /// **'Pedagogical Analysis Engine'**
  String get engineBadge;

  /// Settings: what is sent to the server to be analysed (privacy), and what happens with no connection.
  ///
  /// In en, this message translates to:
  /// **'Your Writing answers and the transcripts of your Speaking answers are sent to our server, where the pedagogical analysis engine scores them. Your voice is never sent. With no connection, the Offline Analysis Pack takes over if it is downloaded; otherwise the analysis waits until you are back online.'**
  String get engineNote;

  /// Shown in the Google button while the sign-in is in progress.
  ///
  /// In en, this message translates to:
  /// **'Signing in…'**
  String get signingIn;

  /// Speaking tasks: shown while speech recognition starts, before the learner can speak.
  ///
  /// In en, this message translates to:
  /// **'Starting the microphone…'**
  String get micStarting;

  /// Title of the home card and of the screen of the daily session, which adapts to the time the learner has.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Session'**
  String get sessionTitle;

  /// Button label: keep it short (about 20 characters). Opens the daily session. {duration} is a length such as '30 min' or '1 h'.
  ///
  /// In en, this message translates to:
  /// **'Start a {duration} Session'**
  String sessionStart(String duration);

  /// Button label: keep it short (about 20 characters). Starts one more daily session after one was already done today.
  ///
  /// In en, this message translates to:
  /// **'Another Session'**
  String get sessionAgain;

  /// Title of the sheet that asks how long the daily session should be (10 min, 30 min or 1 h).
  ///
  /// In en, this message translates to:
  /// **'How much time do you have?'**
  String get sessionSheetTitle;

  /// Under the question about the time available.
  ///
  /// In en, this message translates to:
  /// **'The session adapts to your time. Your choice is kept for next time.'**
  String get sessionSheetHint;

  /// Name of the 10-minute session format: short and intensive. One word if possible.
  ///
  /// In en, this message translates to:
  /// **'Flash'**
  String get sessionFlash;

  /// Name of the 30-minute session format. One word if possible.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get sessionStandard;

  /// Name of the 1-hour session format: full modules, like the real test. One word if possible (agrees with 'session' if your language needs it).
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get sessionFull;

  /// Description of the 10-minute 'Flash' session, under its name.
  ///
  /// In en, this message translates to:
  /// **'2 or 3 short exercises on your weak point'**
  String get sessionFlashHint;

  /// Description of the 30-minute 'Standard' session, under its name.
  ///
  /// In en, this message translates to:
  /// **'A full module on today\'s skill, then quick review'**
  String get sessionStandardHint;

  /// Description of the 1-hour 'Complete' session. Writing and Speaking are skill names: write them as in the rest of the app.
  ///
  /// In en, this message translates to:
  /// **'Timed modules as on test day, with a Writing or Speaking task'**
  String get sessionFullHint;

  /// Size of the daily session before it starts. {count} is the number of exercises, {minutes} a number of minutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 exercise} other{{count} exercises}} • about {minutes} min'**
  String sessionLength(int count, int minutes);

  /// The daily session follows the 7-day plan. {day} is 1 to 7; {skill} is a skill name.
  ///
  /// In en, this message translates to:
  /// **'Built from day {day} of your plan: {skill}'**
  String sessionFromPlan(int day, String skill);

  /// Title of the screen at the end of the daily session.
  ///
  /// In en, this message translates to:
  /// **'Session complete'**
  String get sessionDoneTitle;

  /// End of the daily session: Writing and Speaking answers are still being analysed, so their experience points (XP) come later.
  ///
  /// In en, this message translates to:
  /// **'The XP for your Writing and Speaking answers is added when their feedback is ready.'**
  String get sessionXpPending;

  /// A short length in minutes, such as '10 min'. Use your language's abbreviation.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String minutesShort(int minutes);

  /// A length in hours, such as '1 h'. Use your language's abbreviation.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String hoursShort(int hours);

  /// Countdown to the learner's TOEFL exam date, in a small pill.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Exam today} =1{Exam tomorrow} other{Exam in {days} days}}'**
  String examIn(int days);

  /// Short label: within two weeks of the exam, every exercise is timed.
  ///
  /// In en, this message translates to:
  /// **'Intensive mode'**
  String get intensiveMode;

  /// Shown within two weeks of the exam date.
  ///
  /// In en, this message translates to:
  /// **'Intensive mode: every exercise is timed, as on test day.'**
  String get intensiveNote;

  /// Experience points just earned, such as '+45 XP'. 'XP' (experience points) may be kept or replaced by your language's usual abbreviation.
  ///
  /// In en, this message translates to:
  /// **'+{xp} XP'**
  String xpEarned(int xp);

  /// An amount of experience points, such as '320 XP'. Use the same abbreviation as in '+{xp} XP'.
  ///
  /// In en, this message translates to:
  /// **'{xp} XP'**
  String xpValue(int xp);

  /// The learner's overall level, earned with experience points (XP). Not the difficulty of an exercise.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String xpLevel(int level);

  /// Experience points still needed to reach the next overall level.
  ///
  /// In en, this message translates to:
  /// **'{xp} XP to level {level}'**
  String xpToNext(int xp, int level);

  /// Experience points still needed in a skill to reach its next mastery tier. {tier} is a tier name, such as Advanced.
  ///
  /// In en, this message translates to:
  /// **'{xp} XP to {tier}'**
  String xpToTier(int xp, String tier);

  /// The day's experience-point goal, which follows the session length chosen (10, 30 or 60 minutes).
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get goalTitle;

  /// The day's experience-point goal is reached. Also the title of the small celebration.
  ///
  /// In en, this message translates to:
  /// **'Daily goal reached'**
  String get goalReached;

  /// Experience points earned today against the daily goal.
  ///
  /// In en, this message translates to:
  /// **'{xp} / {goal} XP today'**
  String goalProgress(int xp, int goal);

  /// Mastery tier 1 of 5 in a skill, earned with practice. Sober, academic tone; 1 or 2 words.
  ///
  /// In en, this message translates to:
  /// **'Foundations'**
  String get tierFoundations;

  /// Mastery tier 2 of 5 in a skill. 1 or 2 words.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get tierIntermediate;

  /// Mastery tier 3 of 5 in a skill. 1 or 2 words.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get tierAdvanced;

  /// Mastery tier 4 of 5 in a skill. 1 or 2 words.
  ///
  /// In en, this message translates to:
  /// **'Expert'**
  String get tierExpert;

  /// Mastery tier 5 of 5, the highest, in a skill. 1 or 2 words.
  ///
  /// In en, this message translates to:
  /// **'Mastery'**
  String get tierMastery;

  /// Screen reader text for the tier pips. {tier} is a tier name; {index} is 1 to 5.
  ///
  /// In en, this message translates to:
  /// **'{tier}, mastery tier {index} of 5'**
  String tierSemantics(String tier, int index);

  /// Badge name. Sober, academic tone, 1 to 3 words.
  ///
  /// In en, this message translates to:
  /// **'First Steps'**
  String get badgeFirstSteps;

  /// How to earn the 'First Steps' badge.
  ///
  /// In en, this message translates to:
  /// **'Finish your first exercise.'**
  String get badgeFirstStepsHint;

  /// Badge name: the diagnostic test was done. 1 to 3 words.
  ///
  /// In en, this message translates to:
  /// **'Starting Point'**
  String get badgeDiagnostic;

  /// How to earn the 'Starting Point' badge.
  ///
  /// In en, this message translates to:
  /// **'Complete the level test.'**
  String get badgeDiagnosticHint;

  /// Badge name: all four skills were practised. 1 to 3 words, gender-neutral.
  ///
  /// In en, this message translates to:
  /// **'All-Rounder'**
  String get badgeAllSkills;

  /// How to earn the 'All-Rounder' badge.
  ///
  /// In en, this message translates to:
  /// **'Practise each of the four skills at least once.'**
  String get badgeAllSkillsHint;

  /// Badge name: studied {count} days in a row (3, 7 or 30).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1-Day Streak} other{{count}-Day Streak}}'**
  String badgeStreak(int count);

  /// How to earn a streak badge. {count} is 3, 7 or 30.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Study 1 day in a row. One rest day a week does not break a streak.} other{Study {count} days in a row. One rest day a week does not break a streak.}}'**
  String badgeStreakHint(int count);

  /// Badge name: every point on one exercise. 1 to 3 words.
  ///
  /// In en, this message translates to:
  /// **'Flawless'**
  String get badgeFlawless;

  /// How to earn the 'Flawless' badge.
  ///
  /// In en, this message translates to:
  /// **'Get every point on an exercise worth at least 5 points.'**
  String get badgeFlawlessHint;

  /// Badge name: 10 Writing or Speaking answers were sent for feedback.
  ///
  /// In en, this message translates to:
  /// **'10 Coach Reviews'**
  String get badgeCoached;

  /// How to earn the '10 Coach Reviews' badge.
  ///
  /// In en, this message translates to:
  /// **'Send 10 Writing or Speaking answers for feedback.'**
  String get badgeCoachedHint;

  /// Badge name: total experience points, such as '1000 XP'.
  ///
  /// In en, this message translates to:
  /// **'{xp} XP'**
  String badgeXp(int xp);

  /// How to earn an experience-point badge.
  ///
  /// In en, this message translates to:
  /// **'Earn {xp} XP in total.'**
  String badgeXpHint(int xp);

  /// Badge name: the Advanced mastery tier in one skill. Use the same word as the tier name.
  ///
  /// In en, this message translates to:
  /// **'Advanced Tier'**
  String get badgeAdvanced;

  /// How to earn the 'Advanced Tier' badge. Use the tier name as written for the tiers.
  ///
  /// In en, this message translates to:
  /// **'Reach the Advanced tier in one skill.'**
  String get badgeAdvancedHint;

  /// Badge name: the Mastery tier, the highest, in one skill.
  ///
  /// In en, this message translates to:
  /// **'Full Mastery'**
  String get badgeMastery;

  /// How to earn the 'Full Mastery' badge. Use the tier name as written for the tiers.
  ///
  /// In en, this message translates to:
  /// **'Reach the Mastery tier in one skill.'**
  String get badgeMasteryHint;

  /// Badge name: an overall band estimate, such as 'Band 4.0'. Use the word for 'band' used elsewhere in the app.
  ///
  /// In en, this message translates to:
  /// **'Band {band}'**
  String badgeBand(String band);

  /// How to earn a band badge. {band} is a score such as 4.0 (pedagogical estimate).
  ///
  /// In en, this message translates to:
  /// **'Reach an overall estimate of {band}.'**
  String badgeBandHint(String band);

  /// Badge name: the daily goal was reached on 7 days. 1 to 3 words.
  ///
  /// In en, this message translates to:
  /// **'Steady Week'**
  String get badgeGoal;

  /// How to earn the 'Steady Week' badge.
  ///
  /// In en, this message translates to:
  /// **'Reach your daily goal on 7 different days.'**
  String get badgeGoalHint;

  /// State of a badge: the learner has it.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get badgeEarned;

  /// State of a badge: the learner does not have it yet.
  ///
  /// In en, this message translates to:
  /// **'Not earned yet'**
  String get badgeLocked;

  /// Heading of the badge grid on the progress screen.
  ///
  /// In en, this message translates to:
  /// **'Badges'**
  String get badgesTitle;

  /// How many badges are earned out of all of them, such as '4 of 15'.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total}'**
  String badgesCount(int count, int total);

  /// Title of the small celebration for a new overall level.
  ///
  /// In en, this message translates to:
  /// **'Level {level} reached'**
  String rewardLevelTitle(int level);

  /// Text under 'Level {level} reached'. Warm, adult tone.
  ///
  /// In en, this message translates to:
  /// **'Steady work pays off. Harder exercises earn more XP.'**
  String get rewardLevelBody;

  /// Title of the celebration for a new mastery tier in a skill. {tier} is a tier name, such as Advanced.
  ///
  /// In en, this message translates to:
  /// **'{tier} tier reached'**
  String rewardTierTitle(String tier);

  /// Text under the new-tier title. {skill} is a skill name.
  ///
  /// In en, this message translates to:
  /// **'{skill}: you have moved up a mastery tier.'**
  String rewardTierBody(String skill);

  /// Text of the daily-goal celebration. Encouraging, never guilt-tripping.
  ///
  /// In en, this message translates to:
  /// **'{xp} XP today. Come back tomorrow to keep your streak going.'**
  String rewardGoalBody(int xp);

  /// Heading above the other rewards earned at the same time.
  ///
  /// In en, this message translates to:
  /// **'Also earned'**
  String get rewardAlso;

  /// Settings heading: exam date, session length and the daily reminder.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get studyHeader;

  /// Settings: the date of the learner's TOEFL exam. Also the title of the date picker.
  ///
  /// In en, this message translates to:
  /// **'Exam date'**
  String get examDate;

  /// Settings: the length preselected for the daily session (10 min, 30 min or 1 h).
  ///
  /// In en, this message translates to:
  /// **'Usual session length'**
  String get sessionLengthSetting;

  /// Settings, under the daily reminder switch. {time} is a time of day, such as 19:00.
  ///
  /// In en, this message translates to:
  /// **'A notification at {time} on days you have not studied yet.'**
  String reminderHint(String time);

  /// Settings: the time of day of the daily reminder.
  ///
  /// In en, this message translates to:
  /// **'Reminder time'**
  String get reminderAt;

  /// Settings heading: sound effects and study music.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get soundHeader;

  /// Settings switch: short interface sounds.
  ///
  /// In en, this message translates to:
  /// **'Sound effects'**
  String get soundEffects;

  /// Settings, under the sound effects switch.
  ///
  /// In en, this message translates to:
  /// **'Subtle sounds for right answers, finished modules and new levels.'**
  String get soundEffectsHint;

  /// Settings switch: calm background music while studying.
  ///
  /// In en, this message translates to:
  /// **'Focus music'**
  String get studyMusic;

  /// Settings, under the focus music switch. 'Lo-fi' is a music style; keep the usual word.
  ///
  /// In en, this message translates to:
  /// **'Light lo-fi music during exercises. It pauses for listening audio and while you speak.'**
  String get studyMusicHint;

  /// Name of the Android notification category, shown in the phone's settings.
  ///
  /// In en, this message translates to:
  /// **'Study reminders'**
  String get reminderChannel;

  /// Description of the Android notification category.
  ///
  /// In en, this message translates to:
  /// **'One reminder a day, at the time you chose.'**
  String get reminderChannelHint;

  /// Title of the daily study reminder notification. Keep 'TOEFL'.
  ///
  /// In en, this message translates to:
  /// **'Your TOEFL session is ready'**
  String get reminderTitle;

  /// Text of the daily reminder. {duration} is a length such as '30 min'. Encouraging, never guilt-tripping.
  ///
  /// In en, this message translates to:
  /// **'A {duration} session today keeps you moving forward.'**
  String reminderBody(String duration);

  /// Text of the daily reminder when the learner has a study streak of {count} days.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Keep your 1-day streak going: a short session is enough.} other{Keep your {count}-day streak going: a short session is enough.}}'**
  String reminderBodyStreak(int count);

  /// Text of the daily reminder in the two weeks before the exam.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Exam day: a light review is enough. Good luck!} =1{Exam tomorrow: today\'s session is ready.} other{Exam in {days} days: today\'s session is ready.}}'**
  String reminderBodyExam(int days);

  /// Title of the first screen when a level test was started and paused.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBackTitle;

  /// Text of the first screen when a level test was paused.
  ///
  /// In en, this message translates to:
  /// **'Your level test is paused. Your answers are saved: pick up where you left off.'**
  String get diagnosticResumeBody;

  /// How far the paused level test went. {done} and {total} are numbers.
  ///
  /// In en, this message translates to:
  /// **'Exercises done: {done} / {total}'**
  String diagnosticProgress(int done, int total);

  /// Button label: continues the paused level test.
  ///
  /// In en, this message translates to:
  /// **'Resume the Test'**
  String get diagnosticResume;

  /// Name of the test taken once at the start, which measures the four skills. Title case if your language uses it.
  ///
  /// In en, this message translates to:
  /// **'Level Test'**
  String get levelTestTitle;

  /// Button label: starts the level test.
  ///
  /// In en, this message translates to:
  /// **'Start the Test'**
  String get levelTestStart;

  /// Approximate length, e.g. 'About 30 min'. {minutes} is a number.
  ///
  /// In en, this message translates to:
  /// **'About {minutes} min'**
  String minutesAbout(int minutes);

  /// One of three short benefits of the level test, next to an icon.
  ///
  /// In en, this message translates to:
  /// **'Your level in each of the four skills'**
  String get welcomeWhyLevel;

  /// One of three short benefits of the level test, next to an icon.
  ///
  /// In en, this message translates to:
  /// **'A program built around your exam date'**
  String get welcomeWhyProgram;

  /// One of three short benefits of the level test: the questions are picked at random for each learner.
  ///
  /// In en, this message translates to:
  /// **'A test drawn just for you: no two are alike'**
  String get welcomeWhyUnique;

  /// Title of the dialog shown when the learner leaves the level test before the end.
  ///
  /// In en, this message translates to:
  /// **'Pause the test?'**
  String get diagnosticPauseTitle;

  /// Text of the dialog shown when the learner leaves the level test before the end.
  ///
  /// In en, this message translates to:
  /// **'Your answers are saved. You will pick up at this exercise, with the same questions.'**
  String get diagnosticPauseBody;

  /// Button label: stays in the level test.
  ///
  /// In en, this message translates to:
  /// **'Keep Going'**
  String get diagnosticPauseStay;

  /// Button label: leaves the level test; it can be resumed later.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get diagnosticPauseLeave;

  /// Button label at the end of the level test: opens the questions (exam date, target, time) that shape the program.
  ///
  /// In en, this message translates to:
  /// **'Build My Program'**
  String get buildMyProgram;

  /// Note under the level test results while some scores are not ready yet. Keep the skill names as in your 'skill' translations.
  ///
  /// In en, this message translates to:
  /// **'Your Writing and Speaking answers are still being analysed. Your program will take them into account as soon as they are ready.'**
  String get programFollowsAnalyses;

  /// Question title, first step of setting the goal.
  ///
  /// In en, this message translates to:
  /// **'When is your exam?'**
  String get goalDateTitle;

  /// Text under the exam date question.
  ///
  /// In en, this message translates to:
  /// **'Your program counts down to that day: method first, then full simulations in the last weeks.'**
  String get goalDateBody;

  /// Shown on the exam date card before a date is chosen.
  ///
  /// In en, this message translates to:
  /// **'Choose the date'**
  String get goalDatePick;

  /// Quick choice for the exam date, e.g. 'In 2 months'. {months} is a number.
  ///
  /// In en, this message translates to:
  /// **'{months, plural, =1{In 1 month} other{In {months} months}}'**
  String goalInMonths(int months);

  /// Switch title: the learner has not booked the exam yet. Also shown in Settings when no exam date is set.
  ///
  /// In en, this message translates to:
  /// **'No date yet'**
  String get goalNoDate;

  /// Text under the 'No date yet' switch.
  ///
  /// In en, this message translates to:
  /// **'Your program runs week by week. Add the date once you book.'**
  String get goalNoDateHint;

  /// Question title, second step of setting the goal.
  ///
  /// In en, this message translates to:
  /// **'What score are you aiming for?'**
  String get goalTargetTitle;

  /// Text under the target score question.
  ///
  /// In en, this message translates to:
  /// **'Check what your university or employer asks for, then choose that band.'**
  String get goalTargetBody;

  /// What the chosen band means. {total} is a score such as '95', {cefr} a level such as 'B2'.
  ///
  /// In en, this message translates to:
  /// **'About {total} / 120 • CEFR {cefr}'**
  String goalTargetEquivalent(String total, String cefr);

  /// Under the target slider. {band} is a band score such as '4.5'.
  ///
  /// In en, this message translates to:
  /// **'Your level today: {band}'**
  String goalTargetToday(String band);

  /// Question title, third step of setting the goal.
  ///
  /// In en, this message translates to:
  /// **'How much time per day?'**
  String get goalTimeTitle;

  /// Text under the daily time question.
  ///
  /// In en, this message translates to:
  /// **'Choose what you can keep up every day. You can still change it before each session.'**
  String get goalTimeBody;

  /// Button label: last step of setting the goal; builds the program.
  ///
  /// In en, this message translates to:
  /// **'Create My Program'**
  String get programCreate;

  /// Button label: saves a changed goal and rebuilds the program.
  ///
  /// In en, this message translates to:
  /// **'Update My Program'**
  String get programUpdate;

  /// Shown while the program is built, first line.
  ///
  /// In en, this message translates to:
  /// **'Reading your results…'**
  String get programBuildingResults;

  /// Shown while the program is built, second line.
  ///
  /// In en, this message translates to:
  /// **'Planning your weeks…'**
  String get programBuildingWeeks;

  /// Shown when the program is built.
  ///
  /// In en, this message translates to:
  /// **'Your program is ready'**
  String get programBuildingReady;

  /// Title of the screen and card with the learner's training program up to the exam.
  ///
  /// In en, this message translates to:
  /// **'My Program'**
  String get programTitle;

  /// Tooltip of the button that opens the goal questions again.
  ///
  /// In en, this message translates to:
  /// **'Change my goal'**
  String get programEdit;

  /// Section title: the seven days of the current week.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get programThisWeek;

  /// Position in the program. {week} and {total} are numbers.
  ///
  /// In en, this message translates to:
  /// **'Week {week} of {total}'**
  String programWeekOf(int week, int total);

  /// {skill} is a skill name such as 'Reading'.
  ///
  /// In en, this message translates to:
  /// **'Focus of the week: {skill}'**
  String programFocus(String skill);

  /// Section title: the next weeks of the program.
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get programUpcoming;

  /// Label above a large number: the days left until the exam.
  ///
  /// In en, this message translates to:
  /// **'Days until your exam'**
  String get programCountdown;

  /// {date} is a full date.
  ///
  /// In en, this message translates to:
  /// **'Exam on {date}'**
  String programExamOn(String date);

  /// Shown instead of the countdown when no exam date is set.
  ///
  /// In en, this message translates to:
  /// **'Your program, week by week'**
  String get programOpenTitle;

  /// Shown instead of the countdown when no exam date is set.
  ///
  /// In en, this message translates to:
  /// **'Add your exam date and the program will count down to it.'**
  String get programOpenBody;

  /// Label above the current band score.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get programTodayBand;

  /// Label above the target band score.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get programGoalBand;

  /// {time} is a length such as '30 min' or '1 h'.
  ///
  /// In en, this message translates to:
  /// **'{time} a day. Each session follows the plan of the day.'**
  String programPace(String time);

  /// Note on the program when the target is far above the current level for the weeks left.
  ///
  /// In en, this message translates to:
  /// **'Your goal is ambitious for the time left. Keep a steady pace, or move your exam date if you can.'**
  String get programAmbitious;

  /// Note on the program when the current level reaches the target.
  ///
  /// In en, this message translates to:
  /// **'You are already at your target level. The program keeps it steady and builds a safety margin.'**
  String get programReached;

  /// Name of the first phase of the program.
  ///
  /// In en, this message translates to:
  /// **'Foundations'**
  String get phaseFoundations;

  /// Name of the second phase of the program.
  ///
  /// In en, this message translates to:
  /// **'Strengthening'**
  String get phaseStrengthening;

  /// Name of the phase with full timed practice tests.
  ///
  /// In en, this message translates to:
  /// **'Simulations'**
  String get phaseSimulation;

  /// Name of the last week before the exam.
  ///
  /// In en, this message translates to:
  /// **'Final stretch'**
  String get phaseFinalStretch;

  /// What the first phase is about.
  ///
  /// In en, this message translates to:
  /// **'Short guided exercises on your weakest skills, to learn the method.'**
  String get phaseFoundationsHint;

  /// What the second phase is about.
  ///
  /// In en, this message translates to:
  /// **'Longer exercises and timed sections, with a review of your mistakes.'**
  String get phaseStrengtheningHint;

  /// What the simulation phase is about.
  ///
  /// In en, this message translates to:
  /// **'Test conditions: timed sections and a full mock test each week.'**
  String get phaseSimulationHint;

  /// What the last week is about.
  ///
  /// In en, this message translates to:
  /// **'Light, regular practice so you arrive rested and confident.'**
  String get phaseFinalStretchHint;

  /// Shown on the home screen when every day of the week's plan is done.
  ///
  /// In en, this message translates to:
  /// **'This week\'s plan is done'**
  String get homeWeekDone;

  /// Settings row that opens the goal (exam date, target, time per day).
  ///
  /// In en, this message translates to:
  /// **'My goal'**
  String get myGoal;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fa',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'ne',
    'pt',
    'ru',
    'th',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hant':
            return AppLocalizationsZhHant();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'ne':
      return AppLocalizationsNe();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
