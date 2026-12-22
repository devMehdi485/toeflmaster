import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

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
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'TOEFL MASTER'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navPractice.
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get navPractice;

  /// No description provided for @navCoach.
  ///
  /// In en, this message translates to:
  /// **'AI Coach'**
  String get navCoach;

  /// No description provided for @navStats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get navStats;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @actionContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get actionContinue;

  /// No description provided for @actionNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get actionNext;

  /// No description provided for @actionPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get actionPrevious;

  /// No description provided for @actionSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get actionSubmit;

  /// No description provided for @actionFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get actionFinish;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get actionRetry;

  /// No description provided for @actionClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get actionClose;

  /// No description provided for @actionStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get actionStart;

  /// No description provided for @actionSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get actionSkip;

  /// No description provided for @backToDashboard.
  ///
  /// In en, this message translates to:
  /// **'Back to Dashboard'**
  String get backToDashboard;

  /// No description provided for @pedagogicalEstimate.
  ///
  /// In en, this message translates to:
  /// **'Pedagogical Estimate'**
  String get pedagogicalEstimate;

  /// No description provided for @notOfficial.
  ///
  /// In en, this message translates to:
  /// **'Pedagogical Estimate • Not Official'**
  String get notOfficial;

  /// No description provided for @bandScale.
  ///
  /// In en, this message translates to:
  /// **'/ 6.0'**
  String get bandScale;

  /// No description provided for @approxTotal.
  ///
  /// In en, this message translates to:
  /// **'Approx. {score} / 120 (2026 scale)'**
  String approxTotal(String score);

  /// No description provided for @cefrLevel.
  ///
  /// In en, this message translates to:
  /// **'CEFR {cefr}'**
  String cefrLevel(String cefr);

  /// No description provided for @levelN.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String levelN(int level);

  /// No description provided for @levelOutOf5.
  ///
  /// In en, this message translates to:
  /// **'Lvl {level}/5'**
  String levelOutOf5(int level);

  /// No description provided for @adaptive.
  ///
  /// In en, this message translates to:
  /// **'Adaptive'**
  String get adaptive;

  /// No description provided for @minutesShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String minutesShort(int minutes);

  /// No description provided for @quitTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave this exercise?'**
  String get quitTitle;

  /// No description provided for @quitBody.
  ///
  /// In en, this message translates to:
  /// **'Your answers will not be saved.'**
  String get quitBody;

  /// No description provided for @quitLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get quitLeave;

  /// No description provided for @quitStay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get quitStay;

  /// No description provided for @loadError.
  ///
  /// In en, this message translates to:
  /// **'The content could not be loaded.'**
  String get loadError;

  /// No description provided for @skillReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get skillReading;

  /// No description provided for @skillListening.
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get skillListening;

  /// No description provided for @skillWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing'**
  String get skillWriting;

  /// No description provided for @skillSpeaking.
  ///
  /// In en, this message translates to:
  /// **'Speaking'**
  String get skillSpeaking;

  /// No description provided for @taskDescCompleteTheWords.
  ///
  /// In en, this message translates to:
  /// **'Fill in the missing letters of words in a paragraph.'**
  String get taskDescCompleteTheWords;

  /// No description provided for @taskDescReadDailyLife.
  ///
  /// In en, this message translates to:
  /// **'Short everyday texts: notices, messages, schedules.'**
  String get taskDescReadDailyLife;

  /// No description provided for @taskDescReadAcademicPassage.
  ///
  /// In en, this message translates to:
  /// **'An academic passage of about 200 words, 5 questions.'**
  String get taskDescReadAcademicPassage;

  /// No description provided for @taskDescListenChooseResponse.
  ///
  /// In en, this message translates to:
  /// **'Hear one sentence and choose the best reply.'**
  String get taskDescListenChooseResponse;

  /// No description provided for @taskDescListenConversation.
  ///
  /// In en, this message translates to:
  /// **'A short conversation, 2 questions.'**
  String get taskDescListenConversation;

  /// No description provided for @taskDescListenAnnouncement.
  ///
  /// In en, this message translates to:
  /// **'A campus or class announcement, 2 questions.'**
  String get taskDescListenAnnouncement;

  /// No description provided for @taskDescListenAcademicTalk.
  ///
  /// In en, this message translates to:
  /// **'A short lecture, 4 questions.'**
  String get taskDescListenAcademicTalk;

  /// No description provided for @taskDescBuildSentence.
  ///
  /// In en, this message translates to:
  /// **'Put the words in order to make a correct reply.'**
  String get taskDescBuildSentence;

  /// No description provided for @taskDescWriteEmail.
  ///
  /// In en, this message translates to:
  /// **'Write an email in 7 minutes.'**
  String get taskDescWriteEmail;

  /// No description provided for @taskDescAcademicDiscussion.
  ///
  /// In en, this message translates to:
  /// **'Join a class discussion in 10 minutes.'**
  String get taskDescAcademicDiscussion;

  /// No description provided for @taskDescListenAndRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat 7 sentences exactly as you hear them.'**
  String get taskDescListenAndRepeat;

  /// No description provided for @taskDescTakeInterview.
  ///
  /// In en, this message translates to:
  /// **'Answer 4 interview questions, 45 seconds each.'**
  String get taskDescTakeInterview;

  /// No description provided for @blockerTimeManagement.
  ///
  /// In en, this message translates to:
  /// **'Time management'**
  String get blockerTimeManagement;

  /// No description provided for @blockerFluency.
  ///
  /// In en, this message translates to:
  /// **'Fluency'**
  String get blockerFluency;

  /// No description provided for @blockerArgumentation.
  ///
  /// In en, this message translates to:
  /// **'Argumentation'**
  String get blockerArgumentation;

  /// No description provided for @blockerOrganization.
  ///
  /// In en, this message translates to:
  /// **'Organization'**
  String get blockerOrganization;

  /// No description provided for @blockerVocabulary.
  ///
  /// In en, this message translates to:
  /// **'Vocabulary'**
  String get blockerVocabulary;

  /// No description provided for @blockerGrammar.
  ///
  /// In en, this message translates to:
  /// **'Grammar'**
  String get blockerGrammar;

  /// No description provided for @blockerDetailComprehension.
  ///
  /// In en, this message translates to:
  /// **'Detail comprehension'**
  String get blockerDetailComprehension;

  /// No description provided for @blockerInference.
  ///
  /// In en, this message translates to:
  /// **'Inference'**
  String get blockerInference;

  /// No description provided for @blockerSocialConventions.
  ///
  /// In en, this message translates to:
  /// **'Tone and conventions'**
  String get blockerSocialConventions;

  /// No description provided for @blockerIntelligibility.
  ///
  /// In en, this message translates to:
  /// **'Intelligibility'**
  String get blockerIntelligibility;

  /// No description provided for @blockerTipTimeManagement.
  ///
  /// In en, this message translates to:
  /// **'You run short of time or rush the end. Train with the timer and move on from items that block you.'**
  String get blockerTipTimeManagement;

  /// No description provided for @blockerTipFluency.
  ///
  /// In en, this message translates to:
  /// **'Pauses and fillers cut your answers short. Practise speaking for the full time without stopping.'**
  String get blockerTipFluency;

  /// No description provided for @blockerTipArgumentation.
  ///
  /// In en, this message translates to:
  /// **'State a clear position, then support it with a reason and a concrete example.'**
  String get blockerTipArgumentation;

  /// No description provided for @blockerTipOrganization.
  ///
  /// In en, this message translates to:
  /// **'Link your ideas with connectors and keep one main idea per sentence.'**
  String get blockerTipOrganization;

  /// No description provided for @blockerTipVocabulary.
  ///
  /// In en, this message translates to:
  /// **'Unknown words block your understanding. Learn words in context and reuse synonyms.'**
  String get blockerTipVocabulary;

  /// No description provided for @blockerTipGrammar.
  ///
  /// In en, this message translates to:
  /// **'Grammar slips lower your accuracy. Check verb forms, agreement and word order.'**
  String get blockerTipGrammar;

  /// No description provided for @blockerTipDetailComprehension.
  ///
  /// In en, this message translates to:
  /// **'You miss specific details. Find the exact sentence that answers before choosing.'**
  String get blockerTipDetailComprehension;

  /// No description provided for @blockerTipInference.
  ///
  /// In en, this message translates to:
  /// **'Implied meaning trips you up. Ask what the speaker suggests, not only what is said.'**
  String get blockerTipInference;

  /// No description provided for @blockerTipSocialConventions.
  ///
  /// In en, this message translates to:
  /// **'Match the tone to the reader: a greeting, polite requests and a closing.'**
  String get blockerTipSocialConventions;

  /// No description provided for @blockerTipIntelligibility.
  ///
  /// In en, this message translates to:
  /// **'Some words were not recognised. Speak clearly and keep a steady pace.'**
  String get blockerTipIntelligibility;

  /// No description provided for @focusTargetedDrill.
  ///
  /// In en, this message translates to:
  /// **'Targeted drill'**
  String get focusTargetedDrill;

  /// No description provided for @focusGuidedPractice.
  ///
  /// In en, this message translates to:
  /// **'Guided practice'**
  String get focusGuidedPractice;

  /// No description provided for @focusCoachTask.
  ///
  /// In en, this message translates to:
  /// **'AI-coached task'**
  String get focusCoachTask;

  /// No description provided for @focusTimedSection.
  ///
  /// In en, this message translates to:
  /// **'Timed section'**
  String get focusTimedSection;

  /// No description provided for @focusReview.
  ///
  /// In en, this message translates to:
  /// **'Weekly review'**
  String get focusReview;

  /// No description provided for @homeKicker.
  ///
  /// In en, this message translates to:
  /// **'TOEFL MASTER • AI Coach'**
  String get homeKicker;

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String hello(String name);

  /// No description provided for @helloNoName.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get helloNoName;

  /// No description provided for @streakDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String streakDays(int count);

  /// No description provided for @streakSemantics.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1-day study streak} other{{count}-day study streak}}'**
  String streakSemantics(int count);

  /// No description provided for @dualScore.
  ///
  /// In en, this message translates to:
  /// **'Dual Estimated Score'**
  String get dualScore;

  /// No description provided for @noScoreYet.
  ///
  /// In en, this message translates to:
  /// **'Take the diagnostic to get your first estimate.'**
  String get noScoreYet;

  /// No description provided for @startFreeTest.
  ///
  /// In en, this message translates to:
  /// **'Start Free Test'**
  String get startFreeTest;

  /// No description provided for @planTitle.
  ///
  /// In en, this message translates to:
  /// **'7-Day AI Revision Plan'**
  String get planTitle;

  /// No description provided for @planDayFocus.
  ///
  /// In en, this message translates to:
  /// **'Day {day} • {skill} focus'**
  String planDayFocus(int day, String skill);

  /// No description provided for @planDone.
  ///
  /// In en, this message translates to:
  /// **'Plan complete. Generate a new one from your latest results.'**
  String get planDone;

  /// No description provided for @continueToday.
  ///
  /// In en, this message translates to:
  /// **'Continue Today\'s Session'**
  String get continueToday;

  /// No description provided for @newPlan.
  ///
  /// In en, this message translates to:
  /// **'Generate a New Plan'**
  String get newPlan;

  /// No description provided for @noPlan.
  ///
  /// In en, this message translates to:
  /// **'Your plan appears after the diagnostic.'**
  String get noPlan;

  /// No description provided for @skillBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Skill Breakdown'**
  String get skillBreakdown;

  /// No description provided for @viewStats.
  ///
  /// In en, this message translates to:
  /// **'View stats'**
  String get viewStats;

  /// No description provided for @notAssessed.
  ///
  /// In en, this message translates to:
  /// **'Not assessed'**
  String get notAssessed;

  /// No description provided for @markDayDone.
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get markDayDone;

  /// No description provided for @planProgress.
  ///
  /// In en, this message translates to:
  /// **'7-Day AI Revision Plan progress'**
  String get planProgress;

  /// No description provided for @practiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Skill Practice'**
  String get practiceTitle;

  /// No description provided for @practiceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adaptive exercises based on your current level.'**
  String get practiceSubtitle;

  /// No description provided for @modeGuided.
  ///
  /// In en, this message translates to:
  /// **'Guided Practice'**
  String get modeGuided;

  /// No description provided for @modeTimed.
  ///
  /// In en, this message translates to:
  /// **'Timed Section'**
  String get modeTimed;

  /// No description provided for @guidedHelp.
  ///
  /// In en, this message translates to:
  /// **'Hints, transcripts and an explanation after each answer.'**
  String get guidedHelp;

  /// No description provided for @timedHelp.
  ///
  /// In en, this message translates to:
  /// **'Official timing. Reading and Listening adapt between Module 1 and Module 2.'**
  String get timedHelp;

  /// No description provided for @startSection.
  ///
  /// In en, this message translates to:
  /// **'Start {skill} Section'**
  String startSection(String skill);

  /// No description provided for @sectionLength.
  ///
  /// In en, this message translates to:
  /// **'About {minutes} min • {items} tasks'**
  String sectionLength(int minutes, int items);

  /// No description provided for @coachBadge.
  ///
  /// In en, this message translates to:
  /// **'AI Coach'**
  String get coachBadge;

  /// No description provided for @questionOf.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String questionOf(int current, int total);

  /// No description provided for @showHint.
  ///
  /// In en, this message translates to:
  /// **'Show Guided Hint'**
  String get showHint;

  /// No description provided for @hint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get hint;

  /// No description provided for @answerCorrect.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get answerCorrect;

  /// No description provided for @answerIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Not quite'**
  String get answerIncorrect;

  /// No description provided for @explanation.
  ///
  /// In en, this message translates to:
  /// **'Explanation'**
  String get explanation;

  /// No description provided for @blockerLabel.
  ///
  /// In en, this message translates to:
  /// **'Blocker: {blocker}'**
  String blockerLabel(String blocker);

  /// No description provided for @checkAnswer.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get checkAnswer;

  /// No description provided for @seeResults.
  ///
  /// In en, this message translates to:
  /// **'See Results'**
  String get seeResults;

  /// No description provided for @timeUp.
  ///
  /// In en, this message translates to:
  /// **'Time is up. Your answers were submitted.'**
  String get timeUp;

  /// No description provided for @timeLeft.
  ///
  /// In en, this message translates to:
  /// **'Time left'**
  String get timeLeft;

  /// No description provided for @completeWordsInstruction.
  ///
  /// In en, this message translates to:
  /// **'Fill in the missing letters to complete the text.'**
  String get completeWordsInstruction;

  /// No description provided for @gapSemantics.
  ///
  /// In en, this message translates to:
  /// **'Missing letters after {start}'**
  String gapSemantics(String start);

  /// No description provided for @playAudio.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get playAudio;

  /// No description provided for @pauseAudio.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pauseAudio;

  /// No description provided for @replayAudio.
  ///
  /// In en, this message translates to:
  /// **'Replay'**
  String get replayAudio;

  /// No description provided for @listenOnce.
  ///
  /// In en, this message translates to:
  /// **'Timed mode: you can listen only once.'**
  String get listenOnce;

  /// No description provided for @speedLabel.
  ///
  /// In en, this message translates to:
  /// **'Speed {value}x'**
  String speedLabel(String value);

  /// No description provided for @viewTranscript.
  ///
  /// In en, this message translates to:
  /// **'View Transcript (Guided Mode)'**
  String get viewTranscript;

  /// No description provided for @hideTranscript.
  ///
  /// In en, this message translates to:
  /// **'Hide transcript'**
  String get hideTranscript;

  /// No description provided for @listenFirst.
  ///
  /// In en, this message translates to:
  /// **'Listen to the audio, then answer the questions.'**
  String get listenFirst;

  /// No description provided for @nowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Playing…'**
  String get nowPlaying;

  /// No description provided for @audioDone.
  ///
  /// In en, this message translates to:
  /// **'Audio finished'**
  String get audioDone;

  /// No description provided for @ttsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Audio playback failed. Check the text-to-speech engine in the phone settings.'**
  String get ttsUnavailable;

  /// No description provided for @buildSentenceInstruction.
  ///
  /// In en, this message translates to:
  /// **'Tap the words in order to complete the reply. One word does not belong.'**
  String get buildSentenceInstruction;

  /// No description provided for @clearAnswer.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearAnswer;

  /// No description provided for @itemOf.
  ///
  /// In en, this message translates to:
  /// **'Item {current} of {total}'**
  String itemOf(int current, int total);

  /// No description provided for @yourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get yourAnswer;

  /// No description provided for @correctAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer'**
  String get correctAnswer;

  /// No description provided for @noAnswer.
  ///
  /// In en, this message translates to:
  /// **'No answer'**
  String get noAnswer;

  /// No description provided for @wordCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 word} other{{count} words}}'**
  String wordCount(int count);

  /// No description provided for @wordTarget.
  ///
  /// In en, this message translates to:
  /// **'{count} / {words} words'**
  String wordTarget(int count, int words);

  /// No description provided for @draftSaved.
  ///
  /// In en, this message translates to:
  /// **'Draft saved locally'**
  String get draftSaved;

  /// No description provided for @submitToCoach.
  ///
  /// In en, this message translates to:
  /// **'Submit for AI Coach Analysis'**
  String get submitToCoach;

  /// No description provided for @emailTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get emailTo;

  /// No description provided for @emailSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get emailSubject;

  /// No description provided for @inYourEmail.
  ///
  /// In en, this message translates to:
  /// **'In your email:'**
  String get inYourEmail;

  /// No description provided for @writeHere.
  ///
  /// In en, this message translates to:
  /// **'Start writing…'**
  String get writeHere;

  /// No description provided for @professorQuestion.
  ///
  /// In en, this message translates to:
  /// **'Professor\'s question'**
  String get professorQuestion;

  /// No description provided for @classmates.
  ///
  /// In en, this message translates to:
  /// **'Classmates'**
  String get classmates;

  /// No description provided for @analysing.
  ///
  /// In en, this message translates to:
  /// **'The AI Coach is analysing your answer…'**
  String get analysing;

  /// No description provided for @analysingHint.
  ///
  /// In en, this message translates to:
  /// **'On-device analysis can take up to a minute.'**
  String get analysingHint;

  /// No description provided for @submitEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Submit a short answer?'**
  String get submitEmptyTitle;

  /// No description provided for @submitEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Your answer is under the suggested length. Short answers score lower.'**
  String get submitEmptyBody;

  /// No description provided for @repeatInstruction.
  ///
  /// In en, this message translates to:
  /// **'Listen to each sentence, then repeat it exactly as you heard it.'**
  String get repeatInstruction;

  /// No description provided for @sentenceOf.
  ///
  /// In en, this message translates to:
  /// **'Sentence {current} of {total}'**
  String sentenceOf(int current, int total);

  /// No description provided for @listenNow.
  ///
  /// In en, this message translates to:
  /// **'Listen…'**
  String get listenNow;

  /// No description provided for @recordingTapToFinish.
  ///
  /// In en, this message translates to:
  /// **'Recording… Tap to finish'**
  String get recordingTapToFinish;

  /// No description provided for @speakNow.
  ///
  /// In en, this message translates to:
  /// **'Speak now'**
  String get speakNow;

  /// No description provided for @sttReady.
  ///
  /// In en, this message translates to:
  /// **'Local Speech-to-Text Ready'**
  String get sttReady;

  /// No description provided for @sttUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition is unavailable. Allow the microphone and install the English offline speech pack.'**
  String get sttUnavailable;

  /// No description provided for @weHeard.
  ///
  /// In en, this message translates to:
  /// **'We heard'**
  String get weHeard;

  /// No description provided for @missingWords.
  ///
  /// In en, this message translates to:
  /// **'Missing words'**
  String get missingWords;

  /// No description provided for @nothingHeard.
  ///
  /// In en, this message translates to:
  /// **'Nothing was recognised.'**
  String get nothingHeard;

  /// No description provided for @interviewInstruction.
  ///
  /// In en, this message translates to:
  /// **'Answer each question as fully as you can. You have 45 seconds per question.'**
  String get interviewInstruction;

  /// No description provided for @getReady.
  ///
  /// In en, this message translates to:
  /// **'Get ready…'**
  String get getReady;

  /// No description provided for @secondsLeft.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s'**
  String secondsLeft(int seconds);

  /// No description provided for @repeatScore.
  ///
  /// In en, this message translates to:
  /// **'Score {score} / 5'**
  String repeatScore(String score);

  /// No description provided for @modelAnswer.
  ///
  /// In en, this message translates to:
  /// **'Model answer'**
  String get modelAnswer;

  /// No description provided for @resultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get resultsTitle;

  /// No description provided for @pointsOutOf.
  ///
  /// In en, this message translates to:
  /// **'{points} / {max}'**
  String pointsOutOf(String points, String max);

  /// No description provided for @estimatedBand.
  ///
  /// In en, this message translates to:
  /// **'Estimated Band'**
  String get estimatedBand;

  /// No description provided for @levelUp.
  ///
  /// In en, this message translates to:
  /// **'Level up: next exercises at level {level}.'**
  String levelUp(int level);

  /// No description provided for @levelDown.
  ///
  /// In en, this message translates to:
  /// **'Level adjusted to {level} to consolidate.'**
  String levelDown(int level);

  /// No description provided for @levelSame.
  ///
  /// In en, this message translates to:
  /// **'Level {level} kept.'**
  String levelSame(int level);

  /// No description provided for @reviewAnswers.
  ///
  /// In en, this message translates to:
  /// **'Review your answers'**
  String get reviewAnswers;

  /// No description provided for @practiseAgain.
  ///
  /// In en, this message translates to:
  /// **'Practise Again'**
  String get practiseAgain;

  /// No description provided for @allCorrect.
  ///
  /// In en, this message translates to:
  /// **'Every answer is correct.'**
  String get allCorrect;

  /// No description provided for @feedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Coaching Feedback'**
  String get feedbackTitle;

  /// No description provided for @onDeviceBadge.
  ///
  /// In en, this message translates to:
  /// **'Offline Analysis Pack'**
  String get onDeviceBadge;

  /// No description provided for @rulesBadge.
  ///
  /// In en, this message translates to:
  /// **'Rule-based rubric'**
  String get rulesBadge;

  /// No description provided for @taskScore.
  ///
  /// In en, this message translates to:
  /// **'Task score {score} / 5'**
  String taskScore(String score);

  /// No description provided for @criteria.
  ///
  /// In en, this message translates to:
  /// **'Criteria'**
  String get criteria;

  /// No description provided for @whatWentWell.
  ///
  /// In en, this message translates to:
  /// **'What You Did Well'**
  String get whatWentWell;

  /// No description provided for @priorityImprovements.
  ///
  /// In en, this message translates to:
  /// **'Priority Improvements'**
  String get priorityImprovements;

  /// No description provided for @modelReformulation.
  ///
  /// In en, this message translates to:
  /// **'Model Reformulation'**
  String get modelReformulation;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @addToPlan.
  ///
  /// In en, this message translates to:
  /// **'Add to 7-Day Revision Plan'**
  String get addToPlan;

  /// No description provided for @addedToPlan.
  ///
  /// In en, this message translates to:
  /// **'Your 7-day plan now targets these priorities.'**
  String get addedToPlan;

  /// No description provided for @coachUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The offline analysis pack is not installed and the rule-based fallback is off. Download the pack or turn the fallback on in Settings.'**
  String get coachUnavailable;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettings;

  /// No description provided for @feedbackLanguageNote.
  ///
  /// In en, this message translates to:
  /// **'Feedback is written in English, the language of the test.'**
  String get feedbackLanguageNote;

  /// No description provided for @coachTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Coach'**
  String get coachTitle;

  /// No description provided for @coachIntro.
  ///
  /// In en, this message translates to:
  /// **'Corrects your Writing and Speaking with the TOEFL criteria: strengths, 2–3 priorities and a model answer.'**
  String get coachIntro;

  /// No description provided for @modelReady.
  ///
  /// In en, this message translates to:
  /// **'Downloaded & Ready'**
  String get modelReady;

  /// No description provided for @modelNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'Not downloaded'**
  String get modelNotInstalled;

  /// No description provided for @modelDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading… {percent}%'**
  String modelDownloading(int percent);

  /// No description provided for @modelErrorWifi.
  ///
  /// In en, this message translates to:
  /// **'Connect to Wi-Fi to download, or turn off \"Wi-Fi only\".'**
  String get modelErrorWifi;

  /// No description provided for @modelErrorFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed. Check your connection and try again.'**
  String get modelErrorFailed;

  /// No description provided for @modelErrorDevice.
  ///
  /// In en, this message translates to:
  /// **'This phone cannot run the offline analysis pack. The rule-based rubric will correct your answers.'**
  String get modelErrorDevice;

  /// No description provided for @usingRules.
  ///
  /// In en, this message translates to:
  /// **'Until the pack is ready, the rule-based rubric corrects your answers.'**
  String get usingRules;

  /// No description provided for @coachedTasks.
  ///
  /// In en, this message translates to:
  /// **'Coached tasks'**
  String get coachedTasks;

  /// No description provided for @recurringBlockers.
  ///
  /// In en, this message translates to:
  /// **'Your recurring blockers'**
  String get recurringBlockers;

  /// No description provided for @noBlockers.
  ///
  /// In en, this message translates to:
  /// **'No blocker identified yet.'**
  String get noBlockers;

  /// No description provided for @recentFeedback.
  ///
  /// In en, this message translates to:
  /// **'Recent feedback'**
  String get recentFeedback;

  /// No description provided for @noFeedback.
  ///
  /// In en, this message translates to:
  /// **'Submit a Writing or Speaking task to get your first feedback.'**
  String get noFeedback;

  /// No description provided for @downloadModel.
  ///
  /// In en, this message translates to:
  /// **'Download the Pack'**
  String get downloadModel;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Find your TOEFL level'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In en, this message translates to:
  /// **'A condensed diagnostic across the four skills gives your starting band and a personalised 7-day plan.'**
  String get welcomeBody;

  /// No description provided for @yourName.
  ///
  /// In en, this message translates to:
  /// **'Your first name'**
  String get yourName;

  /// No description provided for @diagnosticKicker.
  ///
  /// In en, this message translates to:
  /// **'{minutes} MIN CONDENSED'**
  String diagnosticKicker(int minutes);

  /// No description provided for @diagnosticCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Free Diagnostic Test'**
  String get diagnosticCardTitle;

  /// No description provided for @diagnosticCardBody.
  ///
  /// In en, this message translates to:
  /// **'Reading, Listening, Writing and Speaking in the 2026 TOEFL iBT format.'**
  String get diagnosticCardBody;

  /// No description provided for @skipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get skipForNow;

  /// No description provided for @plansTitle.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get plansTitle;

  /// No description provided for @planFreeName.
  ///
  /// In en, this message translates to:
  /// **'Free Starter'**
  String get planFreeName;

  /// No description provided for @planFreePrice.
  ///
  /// In en, this message translates to:
  /// **'\$0'**
  String get planFreePrice;

  /// No description provided for @planFreeFeature1.
  ///
  /// In en, this message translates to:
  /// **'Condensed diagnostic'**
  String get planFreeFeature1;

  /// No description provided for @planFreeFeature2.
  ///
  /// In en, this message translates to:
  /// **'Guided and timed practice in all four skills'**
  String get planFreeFeature2;

  /// No description provided for @planFreeFeature3.
  ///
  /// In en, this message translates to:
  /// **'Offline AI Coach on your phone'**
  String get planFreeFeature3;

  /// No description provided for @planPassName.
  ///
  /// In en, this message translates to:
  /// **'Exam Pass'**
  String get planPassName;

  /// No description provided for @planPassPrice.
  ///
  /// In en, this message translates to:
  /// **'\$29 / month'**
  String get planPassPrice;

  /// No description provided for @planPassDuration.
  ///
  /// In en, this message translates to:
  /// **'1 to 3 Months'**
  String get planPassDuration;

  /// No description provided for @planPassFeature1.
  ///
  /// In en, this message translates to:
  /// **'Full-length timed mock tests'**
  String get planPassFeature1;

  /// No description provided for @planPassFeature2.
  ///
  /// In en, this message translates to:
  /// **'Larger question banks'**
  String get planPassFeature2;

  /// No description provided for @planPassFeature3.
  ///
  /// In en, this message translates to:
  /// **'Detailed progress reports'**
  String get planPassFeature3;

  /// No description provided for @mostPopular.
  ///
  /// In en, this message translates to:
  /// **'Most Popular'**
  String get mostPopular;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get comingSoon;

  /// No description provided for @currentPlan.
  ///
  /// In en, this message translates to:
  /// **'Current Plan'**
  String get currentPlan;

  /// No description provided for @diagnosticTitle.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic'**
  String get diagnosticTitle;

  /// No description provided for @partOf.
  ///
  /// In en, this message translates to:
  /// **'Part {current} of {total}'**
  String partOf(int current, int total);

  /// No description provided for @diagnosticSaving.
  ///
  /// In en, this message translates to:
  /// **'Calculating your baseline…'**
  String get diagnosticSaving;

  /// No description provided for @baselineTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Baseline'**
  String get baselineTitle;

  /// No description provided for @diagnosticComplete.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic Complete'**
  String get diagnosticComplete;

  /// No description provided for @priorityBlocker.
  ///
  /// In en, this message translates to:
  /// **'Priority Blocker'**
  String get priorityBlocker;

  /// No description provided for @generatePlan.
  ///
  /// In en, this message translates to:
  /// **'Generate My 7-Day AI Plan'**
  String get generatePlan;

  /// No description provided for @planGenerated.
  ///
  /// In en, this message translates to:
  /// **'Your 7-day plan is ready.'**
  String get planGenerated;

  /// No description provided for @startingLevels.
  ///
  /// In en, this message translates to:
  /// **'Starting levels are set for adaptive practice.'**
  String get startingLevels;

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get statsTitle;

  /// No description provided for @scoreEvolution.
  ///
  /// In en, this message translates to:
  /// **'Score Evolution'**
  String get scoreEvolution;

  /// No description provided for @last30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get last30Days;

  /// No description provided for @notEnoughData.
  ///
  /// In en, this message translates to:
  /// **'Complete a few sessions to see your curve.'**
  String get notEnoughData;

  /// No description provided for @skillMastery.
  ///
  /// In en, this message translates to:
  /// **'Skill Mastery'**
  String get skillMastery;

  /// No description provided for @recentSessions.
  ///
  /// In en, this message translates to:
  /// **'Recent Sessions'**
  String get recentSessions;

  /// No description provided for @noSessions.
  ///
  /// In en, this message translates to:
  /// **'No sessions yet.'**
  String get noSessions;

  /// No description provided for @diagnosticTag.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic'**
  String get diagnosticTag;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @targetBand.
  ///
  /// In en, this message translates to:
  /// **'Target {band}'**
  String targetBand(String band);

  /// No description provided for @chartSemantics.
  ///
  /// In en, this message translates to:
  /// **'Overall band over the last 30 days, latest {band}'**
  String chartSemantics(String band);

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @offlineCoach.
  ///
  /// In en, this message translates to:
  /// **'Offline Analysis Pack'**
  String get offlineCoach;

  /// No description provided for @packStandardHint.
  ///
  /// In en, this message translates to:
  /// **'Best feedback. Suits phones with 8 GB of RAM or more.'**
  String get packStandardHint;

  /// No description provided for @packCompactHint.
  ///
  /// In en, this message translates to:
  /// **'Lighter pack for phones with less memory.'**
  String get packCompactHint;

  /// No description provided for @modelSize.
  ///
  /// In en, this message translates to:
  /// **'{size} GB'**
  String modelSize(String size);

  /// No description provided for @wifiOnly.
  ///
  /// In en, this message translates to:
  /// **'Download on Wi-Fi only'**
  String get wifiOnly;

  /// No description provided for @verifyModel.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verifyModel;

  /// No description provided for @removeModel.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeModel;

  /// No description provided for @removeModelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove the pack from this phone? You can download it again later.'**
  String get removeModelConfirm;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @displayName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get displayName;

  /// No description provided for @reminderTime.
  ///
  /// In en, this message translates to:
  /// **'Daily study reminder'**
  String get reminderTime;

  /// No description provided for @reminderNote.
  ///
  /// In en, this message translates to:
  /// **'Saved for a later version: reminders are not sent yet.'**
  String get reminderNote;

  /// No description provided for @ruleFallback.
  ///
  /// In en, this message translates to:
  /// **'Rule-based fallback'**
  String get ruleFallback;

  /// No description provided for @ruleFallbackHint.
  ///
  /// In en, this message translates to:
  /// **'Correct answers with the rubric when the model is unavailable.'**
  String get ruleFallbackHint;

  /// No description provided for @targetScore.
  ///
  /// In en, this message translates to:
  /// **'Target band'**
  String get targetScore;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @versionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String versionLabel(String version);

  /// No description provided for @trademark.
  ///
  /// In en, this message translates to:
  /// **'TOEFL and TOEFL iBT are registered trademarks of ETS. TOEFL MASTER is an independent educational app, not endorsed or approved by ETS.'**
  String get trademark;

  /// No description provided for @estimateDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Scores are pedagogical estimates, not official TOEFL scores.'**
  String get estimateDisclaimer;

  /// No description provided for @retakeDiagnostic.
  ///
  /// In en, this message translates to:
  /// **'Retake the diagnostic'**
  String get retakeDiagnostic;

  /// No description provided for @resetProgress.
  ///
  /// In en, this message translates to:
  /// **'Reset progress'**
  String get resetProgress;

  /// No description provided for @resetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete every session, level and the revision plan?'**
  String get resetConfirm;

  /// No description provided for @resetAction.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetAction;

  /// No description provided for @moduleLabel.
  ///
  /// In en, this message translates to:
  /// **'Module {module}'**
  String moduleLabel(int module);

  /// No description provided for @adaptiveEasier.
  ///
  /// In en, this message translates to:
  /// **'Adaptive: Easier'**
  String get adaptiveEasier;

  /// No description provided for @adaptiveHarder.
  ///
  /// In en, this message translates to:
  /// **'Adaptive: Harder'**
  String get adaptiveHarder;

  /// No description provided for @adaptiveSame.
  ///
  /// In en, this message translates to:
  /// **'Adaptive: Same level'**
  String get adaptiveSame;

  /// No description provided for @moduleComplete.
  ///
  /// In en, this message translates to:
  /// **'Module {module} complete'**
  String moduleComplete(int module);

  /// No description provided for @module2Intro.
  ///
  /// In en, this message translates to:
  /// **'Module 2 adapts to how you did in Module 1.'**
  String get module2Intro;

  /// No description provided for @sectionComplete.
  ///
  /// In en, this message translates to:
  /// **'Section complete'**
  String get sectionComplete;

  /// No description provided for @sectionBand.
  ///
  /// In en, this message translates to:
  /// **'{skill} section'**
  String sectionBand(String skill);

  /// No description provided for @showTable.
  ///
  /// In en, this message translates to:
  /// **'Show data table'**
  String get showTable;

  /// No description provided for @showChart.
  ///
  /// In en, this message translates to:
  /// **'Show chart'**
  String get showChart;

  /// No description provided for @progressHeader.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressHeader;

  /// No description provided for @modelChoiceLabel.
  ///
  /// In en, this message translates to:
  /// **'Pack version'**
  String get modelChoiceLabel;

  /// No description provided for @nameNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get nameNotSet;

  /// No description provided for @actionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// No description provided for @packStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get packStandard;

  /// No description provided for @packCompact.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get packCompact;

  /// No description provided for @accountHeader.
  ///
  /// In en, this message translates to:
  /// **'Account & Sync'**
  String get accountHeader;

  /// No description provided for @accountGuestTitle.
  ///
  /// In en, this message translates to:
  /// **'Back up your progress'**
  String get accountGuestTitle;

  /// No description provided for @accountGuestBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in to save your work, find it on another phone and be told when new lessons arrive. The app keeps working without an account.'**
  String get accountGuestBody;

  /// No description provided for @signInGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get signInGoogle;

  /// No description provided for @signInDev.
  ///
  /// In en, this message translates to:
  /// **'Developer sign-in'**
  String get signInDev;

  /// No description provided for @signInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed: {reason}'**
  String signInFailed(String reason);

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// No description provided for @syncLast.
  ///
  /// In en, this message translates to:
  /// **'Last sync: {time}'**
  String syncLast(String time);

  /// No description provided for @syncNever.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get syncNever;

  /// No description provided for @syncRunning.
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get syncRunning;

  /// No description provided for @syncOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline. Your work is saved on this phone and will sync later.'**
  String get syncOffline;

  /// No description provided for @syncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed. It will be retried automatically.'**
  String get syncFailed;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signOutPending.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 result has not reached the server yet. Signing out now deletes it from this phone.} other{{count} results have not reached the server yet. Signing out now deletes them from this phone.}}'**
  String signOutPending(int count);

  /// No description provided for @signOutAnyway.
  ///
  /// In en, this message translates to:
  /// **'Sign out anyway'**
  String get signOutAnyway;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete your account and all your progress on our server? This cannot be undone.'**
  String get deleteAccountConfirm;

  /// No description provided for @deleteAccountFailed.
  ///
  /// In en, this message translates to:
  /// **'The account could not be deleted. Check your connection and try again.'**
  String get deleteAccountFailed;

  /// No description provided for @resetNeedsNetwork.
  ///
  /// In en, this message translates to:
  /// **'Connect to the internet to reset your account\'s progress.'**
  String get resetNeedsNetwork;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet. New lessons and exercises will show up here.'**
  String get notificationsEmpty;

  /// No description provided for @notificationsSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in from Settings to receive notifications.'**
  String get notificationsSignIn;

  /// No description provided for @notificationsSemantics.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Notifications} =1{Notifications, 1 unread} other{Notifications, {count} unread}}'**
  String notificationsSemantics(int count);

  /// No description provided for @bannerOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get bannerOpen;

  /// No description provided for @newContentTitle.
  ///
  /// In en, this message translates to:
  /// **'New content available'**
  String get newContentTitle;

  /// No description provided for @newContentBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new item is ready.} other{{count} new items are ready.}}'**
  String newContentBody(int count);

  /// No description provided for @coursesTitle.
  ///
  /// In en, this message translates to:
  /// **'Lessons'**
  String get coursesTitle;

  /// No description provided for @coursesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No lessons yet. They download automatically when you are online.'**
  String get coursesEmpty;

  /// No description provided for @coursesEntry.
  ///
  /// In en, this message translates to:
  /// **'Lessons & Methods'**
  String get coursesEntry;

  /// No description provided for @coursesEntryCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Downloaded when you are online} =1{1 lesson, readable offline} other{{count} lessons, readable offline}}'**
  String coursesEntryCount(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
