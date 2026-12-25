// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'হোম';

  @override
  String get navPractice => 'অনুশীলন';

  @override
  String get navCoach => 'AI কোচ';

  @override
  String get navStats => 'অগ্রগতি';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String get actionContinue => 'চালিয়ে যান';

  @override
  String get actionNext => 'পরবর্তী';

  @override
  String get actionPrevious => 'আগের';

  @override
  String get actionSubmit => 'জমা দিন';

  @override
  String get actionCancel => 'বাতিল';

  @override
  String get actionRetry => 'আবার চেষ্টা করুন';

  @override
  String get actionStart => 'শুরু করুন';

  @override
  String get actionSkip => 'এড়িয়ে যান';

  @override
  String get backToDashboard => 'হোমে ফিরুন';

  @override
  String get pedagogicalEstimate => 'অনুশীলনের জন্য আনুমানিক স্কোর';

  @override
  String get notOfficial => 'আনুমানিক স্কোর • অফিসিয়াল নয়';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'প্রায় $score / 120 (2026 স্কেল)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return 'লেভেল $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'লেভেল $level/5';
  }

  @override
  String get adaptive => 'অভিযোজিত';

  @override
  String get quitTitle => 'এই অনুশীলন ছেড়ে যাবেন?';

  @override
  String get quitBody => 'আপনার উত্তরগুলো সংরক্ষণ হবে না।';

  @override
  String get quitLeave => 'ছেড়ে যান';

  @override
  String get quitStay => 'থাকুন';

  @override
  String get loadError => 'কনটেন্ট লোড করা যায়নি।';

  @override
  String get skillReading => 'রিডিং';

  @override
  String get skillListening => 'লিসেনিং';

  @override
  String get skillWriting => 'রাইটিং';

  @override
  String get skillSpeaking => 'স্পিকিং';

  @override
  String get taskDescCompleteTheWords =>
      'অনুচ্ছেদের শব্দগুলোর বাদ পড়া অক্ষর পূরণ করুন।';

  @override
  String get taskDescReadDailyLife =>
      'দৈনন্দিন ছোট লেখা: নোটিশ, মেসেজ, সময়সূচি।';

  @override
  String get taskDescReadAcademicPassage =>
      'প্রায় 200 শব্দের একটি একাডেমিক লেখা, 5টি প্রশ্ন।';

  @override
  String get taskDescListenChooseResponse =>
      'একটি বাক্য শুনে সবচেয়ে উপযুক্ত উত্তর বেছে নিন।';

  @override
  String get taskDescListenConversation => 'একটি ছোট কথোপকথন, 2টি প্রশ্ন।';

  @override
  String get taskDescListenAnnouncement =>
      'ক্যাম্পাস বা ক্লাসের একটি ঘোষণা, 2টি প্রশ্ন।';

  @override
  String get taskDescListenAcademicTalk => 'একটি ছোট লেকচার, 4টি প্রশ্ন।';

  @override
  String get taskDescBuildSentence => 'শব্দগুলো সাজিয়ে সঠিক উত্তর তৈরি করুন।';

  @override
  String get taskDescWriteEmail => '7 মিনিটে একটি ইমেল লিখুন।';

  @override
  String get taskDescAcademicDiscussion =>
      '10 মিনিটে ক্লাসের আলোচনায় অংশ নিন।';

  @override
  String get taskDescListenAndRepeat => '7টি বাক্য ঠিক যেমন শুনবেন তেমনই বলুন।';

  @override
  String get taskDescTakeInterview =>
      'ইন্টারভিউয়ের 4টি প্রশ্নের উত্তর দিন, প্রতিটির জন্য 45 সেকেন্ড।';

  @override
  String get blockerTimeManagement => 'সময় ব্যবস্থাপনা';

  @override
  String get blockerFluency => 'সাবলীলতা';

  @override
  String get blockerArgumentation => 'যুক্তি';

  @override
  String get blockerOrganization => 'গঠন';

  @override
  String get blockerVocabulary => 'শব্দভান্ডার';

  @override
  String get blockerGrammar => 'ব্যাকরণ';

  @override
  String get blockerDetailComprehension => 'খুঁটিনাটি বোঝা';

  @override
  String get blockerInference => 'অনুমান করা';

  @override
  String get blockerSocialConventions => 'সুর ও সৌজন্য';

  @override
  String get blockerIntelligibility => 'স্পষ্ট উচ্চারণ';

  @override
  String get blockerTipTimeManagement =>
      'আপনার সময় ফুরিয়ে যায় বা শেষে তাড়াহুড়ো করতে হয়। টাইমার দিয়ে অনুশীলন করুন এবং আটকে গেলে পরের প্রশ্নে যান।';

  @override
  String get blockerTipFluency =>
      'থেমে যাওয়া আর ফিলার শব্দে আপনার উত্তর ছোট হয়ে যায়। নির্ধারিত সময় পর্যন্ত না থেমে কথা বলার অনুশীলন করুন।';

  @override
  String get blockerTipArgumentation =>
      'আপনার অবস্থান স্পষ্ট করে বলুন, তারপর একটি কারণ ও একটি নির্দিষ্ট উদাহরণ দিয়ে তা সমর্থন করুন।';

  @override
  String get blockerTipOrganization =>
      'সংযোগকারী শব্দ দিয়ে ভাবনাগুলো জুড়ুন এবং প্রতিটি বাক্যে একটিই মূল কথা রাখুন।';

  @override
  String get blockerTipVocabulary =>
      'অচেনা শব্দ বুঝতে বাধা দেয়। প্রসঙ্গের মধ্যে শব্দ শিখুন এবং সমার্থক শব্দ ব্যবহার করুন।';

  @override
  String get blockerTipGrammar =>
      'ব্যাকরণের ভুল নির্ভুলতা কমায়। ক্রিয়ার রূপ, কর্তা-ক্রিয়ার মিল ও শব্দক্রম যাচাই করুন।';

  @override
  String get blockerTipDetailComprehension =>
      'নির্দিষ্ট খুঁটিনাটি বাদ পড়ে যাচ্ছে। বেছে নেওয়ার আগে ঠিক যে বাক্যে উত্তর আছে সেটি খুঁজুন।';

  @override
  String get blockerTipInference =>
      'পরোক্ষ অর্থের প্রশ্নে ভুল হচ্ছে। শুধু কী বলা হয়েছে তা নয়, বক্তা কী বোঝাতে চাইছেন সেটাও ভাবুন।';

  @override
  String get blockerTipSocialConventions =>
      'পাঠক অনুযায়ী সুর ঠিক করুন: সম্ভাষণ, বিনীত অনুরোধ ও সমাপনী বাক্য।';

  @override
  String get blockerTipIntelligibility =>
      'কিছু শব্দ শনাক্ত হয়নি। স্পষ্ট করে এবং একই গতিতে কথা বলুন।';

  @override
  String get focusTargetedDrill => 'নির্দিষ্ট অনুশীলন';

  @override
  String get focusGuidedPractice => 'গাইডেড অনুশীলন';

  @override
  String get focusCoachTask => 'AI কোচের মূল্যায়নসহ টাস্ক';

  @override
  String get focusTimedSection => 'সময়বদ্ধ সেকশন';

  @override
  String get focusReview => 'সাপ্তাহিক রিভিশন';

  @override
  String hello(String name) {
    return 'হ্যালো, $name';
  }

  @override
  String get helloNoName => 'হ্যালো';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন',
      one: '$count দিন',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'টানা $count দিন অনুশীলন',
      one: 'টানা $count দিন অনুশীলন',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'দ্বৈত আনুমানিক স্কোর';

  @override
  String get noScoreYet => 'আপনার প্রথম আনুমানিক স্কোর পেতে লেভেল টেস্ট দিন।';

  @override
  String get notAssessed => 'এখনো মূল্যায়ন হয়নি';

  @override
  String get markDayDone => 'সম্পন্ন হিসেবে চিহ্নিত করুন';

  @override
  String get practiceTitle => 'দক্ষতা অনুশীলন';

  @override
  String get practiceForYou => 'আপনার জন্য প্রস্তাবিত';

  @override
  String get modeGuided => 'গাইডেড অনুশীলন';

  @override
  String get modeTimed => 'সময়বদ্ধ সেকশন';

  @override
  String get guidedHelp =>
      'হিন্ট, ট্রান্সক্রিপ্ট এবং প্রতিটি উত্তরের পরে ব্যাখ্যা।';

  @override
  String get timedHelp =>
      'অফিসিয়াল সময়সীমা। রিডিং ও লিসেনিংয়ে মডিউল 1 ও মডিউল 2-এর মধ্যে কঠিনতা বদলায়।';

  @override
  String startSection(String skill) {
    return '$skill সেকশন শুরু করুন';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'প্রায় $minutes মিনিট • $itemsটি টাস্ক';
  }

  @override
  String get coachBadge => 'AI কোচ';

  @override
  String questionOf(int current, int total) {
    return 'প্রশ্ন $current / $total';
  }

  @override
  String get showHint => 'হিন্ট দেখুন';

  @override
  String get hint => 'হিন্ট';

  @override
  String get answerCorrect => 'সঠিক';

  @override
  String get answerIncorrect => 'পুরোপুরি ঠিক নয়';

  @override
  String get explanation => 'ব্যাখ্যা';

  @override
  String blockerLabel(String blocker) {
    return 'দুর্বলতা: $blocker';
  }

  @override
  String get checkAnswer => 'যাচাই করুন';

  @override
  String get seeResults => 'ফলাফল দেখুন';

  @override
  String get timeLeft => 'বাকি সময়';

  @override
  String get completeWordsInstruction =>
      'বাদ পড়া অক্ষরগুলো পূরণ করে লেখাটি সম্পূর্ণ করুন।';

  @override
  String gapSemantics(String start) {
    return 'বাদ পড়া অক্ষর, শুরু: $start';
  }

  @override
  String get playAudio => 'চালান';

  @override
  String get pauseAudio => 'থামান';

  @override
  String get replayAudio => 'আবার শুনুন';

  @override
  String get listenOnce => 'সময়বদ্ধ মোড: অডিও একবারই চলবে।';

  @override
  String speedLabel(String value) {
    return 'গতি ${value}x';
  }

  @override
  String get viewTranscript => 'ট্রান্সক্রিপ্ট দেখুন (গাইডেড মোড)';

  @override
  String get hideTranscript => 'ট্রান্সক্রিপ্ট লুকান';

  @override
  String get listenFirst => 'আগে অডিও শুনুন, তারপর প্রশ্নের উত্তর দিন।';

  @override
  String get nowPlaying => 'চলছে…';

  @override
  String get audioDone => 'অডিও শেষ';

  @override
  String get ttsUnavailable =>
      'অডিও চালানো যায়নি। ফোনের সেটিংসে টেক্সট-টু-স্পিচ ইঞ্জিন দেখে নিন।';

  @override
  String get buildSentenceInstruction =>
      'উত্তর সম্পূর্ণ করতে শব্দগুলোতে ক্রমানুসারে ট্যাপ করুন। একটি শব্দ ব্যবহার হবে না।';

  @override
  String get clearAnswer => 'মুছুন';

  @override
  String itemOf(int current, int total) {
    return 'আইটেম $current / $total';
  }

  @override
  String get yourAnswer => 'আপনার উত্তর';

  @override
  String get correctAnswer => 'সঠিক উত্তর';

  @override
  String get noAnswer => 'কোনো উত্তর নেই';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count শব্দ',
      one: '$count শব্দ',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words শব্দ';
  }

  @override
  String get draftSaved => 'খসড়া ফোনে সংরক্ষিত হয়েছে';

  @override
  String get submitToCoach => 'AI কোচকে বিশ্লেষণ করতে দিন';

  @override
  String get emailTo => 'প্রাপক';

  @override
  String get emailSubject => 'বিষয়';

  @override
  String get inYourEmail => 'আপনার ইমেলে:';

  @override
  String get writeHere => 'লেখা শুরু করুন…';

  @override
  String get professorQuestion => 'অধ্যাপকের প্রশ্ন';

  @override
  String get classmates => 'সহপাঠীরা';

  @override
  String get submitEmptyTitle => 'ছোট উত্তর জমা দেবেন?';

  @override
  String get submitEmptyBody =>
      'আপনার উত্তর প্রস্তাবিত দৈর্ঘ্যের চেয়ে ছোট। ছোট উত্তরে কম নম্বর আসে।';

  @override
  String get repeatInstruction =>
      'প্রতিটি বাক্য শুনুন, তারপর ঠিক যেমন শুনেছেন তেমনই বলুন।';

  @override
  String sentenceOf(int current, int total) {
    return 'বাক্য $current / $total';
  }

  @override
  String get listenNow => 'শুনুন…';

  @override
  String get recordingTapToFinish => 'রেকর্ড হচ্ছে… শেষ করতে ট্যাপ করুন';

  @override
  String get sttReady => 'ফোনে ভয়েস শনাক্তকরণ প্রস্তুত';

  @override
  String get sttUnavailable =>
      'ভয়েস শনাক্তকরণ পাওয়া যাচ্ছে না। মাইক্রোফোনের অনুমতি দিন এবং ইংরেজির অফলাইন ভয়েস প্যাক ইনস্টল করুন।';

  @override
  String get weHeard => 'আমরা যা শুনেছি';

  @override
  String get missingWords => 'বাদ পড়া শব্দ';

  @override
  String get nothingHeard => 'কিছুই শোনা যায়নি।';

  @override
  String get interviewInstruction =>
      'প্রতিটি প্রশ্নের যতটা সম্ভব পূর্ণ উত্তর দিন। প্রতিটি প্রশ্নের জন্য 45 সেকেন্ড।';

  @override
  String get getReady => 'প্রস্তুত হোন…';

  @override
  String repeatScore(String score) {
    return 'স্কোর $score / 5';
  }

  @override
  String get modelAnswer => 'আদর্শ উত্তর';

  @override
  String get resultsTitle => 'ফলাফল';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'আনুমানিক ব্যান্ড';

  @override
  String levelUp(int level) {
    return 'লেভেল বেড়েছে: পরের অনুশীলনের লেভেল $level।';
  }

  @override
  String levelDown(int level) {
    return 'ভিত মজবুত করতে পরের অনুশীলনের লেভেল $level।';
  }

  @override
  String levelSame(int level) {
    return 'পরের অনুশীলনের লেভেলও $level।';
  }

  @override
  String get reviewAnswers => 'আপনার উত্তরগুলো দেখুন';

  @override
  String get practiseAgain => 'আবার অনুশীলন করুন';

  @override
  String get allCorrect => 'সব উত্তর সঠিক।';

  @override
  String get feedbackTitle => 'AI কোচের ফিডব্যাক';

  @override
  String get onDeviceBadge => 'অফলাইন বিশ্লেষণ প্যাক';

  @override
  String get rulesBadge => 'নিয়মভিত্তিক মূল্যায়ন';

  @override
  String taskScore(String score) {
    return 'টাস্ক স্কোর $score / 5';
  }

  @override
  String get whatWentWell => 'যা ভালো হয়েছে';

  @override
  String get priorityImprovements => 'অগ্রাধিকারের উন্নতি';

  @override
  String get modelReformulation => 'আদর্শ পুনর্লিখন';

  @override
  String get copy => 'কপি করুন';

  @override
  String get copied => 'কপি হয়েছে';

  @override
  String get addToPlan => 'আমার প্রোগ্রামে যোগ করুন';

  @override
  String get addedToPlan => 'এখন আপনার প্রোগ্রাম এই অগ্রাধিকারগুলোতে জোর দেবে।';

  @override
  String get feedbackLanguageNote =>
      'আদর্শ উত্তর ইংরেজিতেই থাকে, কারণ টেস্টের ভাষা ইংরেজি।';

  @override
  String get coachTitle => 'AI কোচ';

  @override
  String get coachIntro =>
      'TOEFL রুব্রিক অনুযায়ী আপনার রাইটিং ও স্পিকিংয়ের ফিডব্যাক: শক্তির দিক, 2–3টি অগ্রাধিকার এবং একটি আদর্শ উত্তর।';

  @override
  String get modelReady => 'ডাউনলোড হয়েছে, ব্যবহারের জন্য প্রস্তুত';

  @override
  String get modelNotInstalled => 'ডাউনলোড করা হয়নি';

  @override
  String modelDownloading(int percent) {
    return 'ডাউনলোড হচ্ছে… $percent%';
  }

  @override
  String get modelErrorWifi =>
      'ডাউনলোড করতে Wi-Fi-তে যুক্ত হোন অথবা “শুধু Wi-Fi” বন্ধ করুন।';

  @override
  String get modelErrorFailed => 'ডাউনলোড হয়নি। সংযোগ দেখে আবার চেষ্টা করুন।';

  @override
  String get modelErrorDevice =>
      'এই ফোনে অফলাইন বিশ্লেষণ প্যাক চলবে না। আপনার উত্তর নিয়মভিত্তিক মূল্যায়নে যাচাই হবে।';

  @override
  String get usingRules =>
      'প্যাক প্রস্তুত না হওয়া পর্যন্ত আপনার উত্তর নিয়মভিত্তিক মূল্যায়নে যাচাই হবে।';

  @override
  String get coachedTasks => 'মূল্যায়িত টাস্ক';

  @override
  String get recurringBlockers => 'বারবার দেখা দুর্বলতা';

  @override
  String get noBlockers => 'এখনো কোনো দুর্বলতা পাওয়া যায়নি।';

  @override
  String get recentFeedback => 'সাম্প্রতিক ফিডব্যাক';

  @override
  String get noFeedback =>
      'প্রথম ফিডব্যাক পেতে একটি রাইটিং বা স্পিকিং টাস্ক জমা দিন।';

  @override
  String get downloadModel => 'প্যাক ডাউনলোড করুন';

  @override
  String get welcomeTitle => 'আপনার TOEFL লেভেল জানুন';

  @override
  String get welcomeBody =>
      'একবার লেভেল টেস্ট দিন: এটি চারটি দক্ষতা মাপে এবং পরীক্ষার দিন পর্যন্ত আপনার জন্য বিশেষ প্রোগ্রাম সাজায়।';

  @override
  String get yourName => 'আপনার নাম';

  @override
  String get diagnosticCardBody =>
      '2026 TOEFL iBT ফরম্যাটে রিডিং, লিসেনিং, রাইটিং ও স্পিকিং।';

  @override
  String partOf(int current, int total) {
    return 'অংশ $current / $total';
  }

  @override
  String get diagnosticSaving => 'আপনার শুরুর অবস্থান হিসাব করা হচ্ছে…';

  @override
  String get baselineTitle => 'আপনার শুরুর অবস্থান';

  @override
  String get diagnosticComplete => 'লেভেল টেস্ট সম্পন্ন';

  @override
  String get priorityBlocker => 'প্রধান দুর্বলতা';

  @override
  String get startingLevels => 'অভিযোজিত অনুশীলনের শুরুর লেভেল ঠিক করা হয়েছে।';

  @override
  String get statsTitle => 'অগ্রগতি';

  @override
  String get scoreEvolution => 'স্কোরের পরিবর্তন';

  @override
  String get last30Days => 'গত 30 দিন';

  @override
  String get notEnoughData => 'কয়েকবার অনুশীলন করলে আপনার গ্রাফ দেখা যাবে।';

  @override
  String get skillMastery => 'দক্ষতায় দখল';

  @override
  String get recentSessions => 'সাম্প্রতিক অনুশীলন';

  @override
  String get showMore => 'আরও দেখুন';

  @override
  String get noSessions => 'এখনো কোনো অনুশীলন হয়নি।';

  @override
  String get today => 'আজ';

  @override
  String get yesterday => 'গতকাল';

  @override
  String targetBand(String band) {
    return 'লক্ষ্য $band';
  }

  @override
  String chartSemantics(String band) {
    return 'গত 30 দিনের সামগ্রিক ব্যান্ড, সর্বশেষ $band';
  }

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get offlineCoach => 'অফলাইন বিশ্লেষণ প্যাক';

  @override
  String get packStandardHint =>
      'সবচেয়ে ভালো ফিডব্যাক। 8 GB বা তার বেশি RAM-এর ফোনের জন্য।';

  @override
  String get packCompactHint => 'কম মেমরির ফোনের জন্য হালকা প্যাক।';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'শুধু Wi-Fi-তে ডাউনলোড করুন';

  @override
  String get verifyModel => 'যাচাই করুন';

  @override
  String get removeModel => 'সরান';

  @override
  String get removeModelConfirm =>
      'এই ফোন থেকে প্যাকটি সরাবেন? পরে আবার ডাউনলোড করা যাবে।';

  @override
  String get preferences => 'পছন্দসমূহ';

  @override
  String get language => 'ভাষা';

  @override
  String get languageSystem => 'সিস্টেমের ভাষা';

  @override
  String get displayName => 'নাম';

  @override
  String get reminderTime => 'প্রতিদিনের অনুশীলন রিমাইন্ডার';

  @override
  String get explanationsInEnglish => 'ব্যাখ্যা ইংরেজিতে দেখান';

  @override
  String get explanationsInEnglishHint =>
      'হিন্ট, ব্যাখ্যা ও কোচের ফিডব্যাক অ্যাপের ভাষার বদলে ইংরেজিতে দেখায়। টেস্ট সবসময় ইংরেজিতে থাকে।';

  @override
  String get ruleFallback => 'নিয়মভিত্তিক বিকল্প মূল্যায়ন';

  @override
  String get ruleFallbackHint =>
      'মডেল না পাওয়া গেলে রুব্রিক দিয়ে উত্তর যাচাই করে।';

  @override
  String get about => 'অ্যাপ সম্পর্কে';

  @override
  String versionLabel(String version) {
    return 'সংস্করণ $version';
  }

  @override
  String get trademark =>
      'TOEFL ও TOEFL iBT হলো ETS-এর নিবন্ধিত ট্রেডমার্ক। TOEFL MASTER একটি স্বাধীন শিক্ষামূলক অ্যাপ, যা ETS অনুমোদিত বা সমর্থিত নয়।';

  @override
  String get estimateDisclaimer =>
      'স্কোরগুলো অনুশীলনের জন্য অনুমান, TOEFL-এর অফিসিয়াল স্কোর নয়।';

  @override
  String get retakeDiagnostic => 'আবার লেভেল টেস্ট দিন';

  @override
  String get resetProgress => 'অগ্রগতি রিসেট করুন';

  @override
  String get resetConfirm => 'সব সেশন, লেভেল ও আপনার প্রোগ্রাম মুছে ফেলবেন?';

  @override
  String get resetAction => 'রিসেট করুন';

  @override
  String moduleLabel(int module) {
    return 'মডিউল $module';
  }

  @override
  String get adaptiveEasier => 'অভিযোজিত: সহজ';

  @override
  String get adaptiveHarder => 'অভিযোজিত: কঠিন';

  @override
  String get adaptiveSame => 'অভিযোজিত: একই লেভেল';

  @override
  String moduleComplete(int module) {
    return 'মডিউল $module সম্পন্ন';
  }

  @override
  String get module2Intro => 'মডিউল 1-এ আপনার ফলাফল অনুযায়ী মডিউল 2 বদলায়।';

  @override
  String get sectionComplete => 'সেকশন সম্পন্ন';

  @override
  String sectionBand(String skill) {
    return '$skill সেকশন';
  }

  @override
  String get showTable => 'ডেটা টেবিল দেখান';

  @override
  String get showChart => 'গ্রাফ দেখান';

  @override
  String get progressHeader => 'অগ্রগতি';

  @override
  String get modelChoiceLabel => 'প্যাকের সংস্করণ';

  @override
  String get nameNotSet => 'সেট করা নেই';

  @override
  String get actionSave => 'সংরক্ষণ করুন';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'TOEFL iBT-র জন্য আপনার নিজস্ব কোচ';

  @override
  String get loginTitle => 'স্বাগতম';

  @override
  String get loginBody =>
      'শুরু করতে আপনার Google অ্যাকাউন্ট দিয়ে সাইন ইন করুন। আপনার অগ্রগতি ও প্ল্যান নিরাপদে সংরক্ষিত থাকে এবং প্রতিটি ফোনে আপনার সঙ্গে থাকে।';

  @override
  String get loginBenefitSync =>
      'অগ্রগতি সংরক্ষিত থাকে এবং আপনার ফোনগুলোর মধ্যে সিঙ্ক হয়';

  @override
  String get loginBenefitPlan =>
      'আপনার জন্য বিশেষ প্রোগ্রাম, পরীক্ষার দিন পর্যন্ত';

  @override
  String get loginBenefitAlerts => 'নতুন অনুশীলন ও পাঠ এলেই নোটিফিকেশন';

  @override
  String get loginOffline =>
      'ইন্টারনেট সংযোগ নেই। সাইন ইন করতে ইন্টারনেট লাগে; তারপর অ্যাপ অফলাইনেও চলে।';

  @override
  String get sessionExpired =>
      'আপনার সেশনের মেয়াদ শেষ। আবার সাইন ইন করুন: এই ফোনে আপনার অগ্রগতি থেকে যাবে।';

  @override
  String get accountHeader => 'অ্যাকাউন্ট ও সিঙ্ক';

  @override
  String get signInGoogle => 'Google দিয়ে চালিয়ে যান';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'সাইন ইন করা যায়নি: $reason';
  }

  @override
  String get syncNow => 'এখনই সিঙ্ক করুন';

  @override
  String syncLast(String time) {
    return 'শেষ সিঙ্ক: $time';
  }

  @override
  String get syncNever => 'এখনো সিঙ্ক হয়নি';

  @override
  String get syncRunning => 'সিঙ্ক হচ্ছে…';

  @override
  String get syncOffline =>
      'আপনি অফলাইনে আছেন। আপনার অনুশীলন এই ফোনে সংরক্ষিত এবং পরে সিঙ্ক হবে।';

  @override
  String get syncFailed =>
      'সিঙ্ক করা যায়নি। অ্যাপ নিজে থেকে আবার চেষ্টা করবে।';

  @override
  String get signOut => 'সাইন আউট করুন';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countটি ফলাফল এখনো সার্ভারে পাঠানো হয়নি। এখন সাইন আউট করলে এগুলো এই ফোন থেকে মুছে যাবে।',
      one:
          '$countটি ফলাফল এখনো সার্ভারে পাঠানো হয়নি। এখন সাইন আউট করলে এটি এই ফোন থেকে মুছে যাবে।',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'তবুও সাইন আউট করুন';

  @override
  String get deleteAccount => 'আমার অ্যাকাউন্ট মুছুন';

  @override
  String get deleteAccountConfirm =>
      'আপনার অ্যাকাউন্ট ও সার্ভারে থাকা সব অগ্রগতি মুছে ফেলবেন? এটি আর ফেরানো যাবে না।';

  @override
  String get deleteAccountFailed =>
      'অ্যাকাউন্ট মোছা যায়নি। সংযোগ দেখে আবার চেষ্টা করুন।';

  @override
  String get resetNeedsNetwork =>
      'অ্যাকাউন্টের অগ্রগতি রিসেট করতে ইন্টারনেটে যুক্ত হোন।';

  @override
  String get notificationsTitle => 'নোটিফিকেশন';

  @override
  String get notificationsEmpty =>
      'এখনো কোনো নোটিফিকেশন নেই। নতুন পাঠ ও অনুশীলন এখানে দেখা যাবে।';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'নোটিফিকেশন, $countটি অপঠিত',
      one: 'নোটিফিকেশন, $countটি অপঠিত',
      zero: 'নোটিফিকেশন',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'খুলুন';

  @override
  String get newContentTitle => 'নতুন কনটেন্ট এসেছে';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি নতুন কনটেন্ট প্রস্তুত।',
      one: '$countটি নতুন কনটেন্ট প্রস্তুত।',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'পাঠ';

  @override
  String get coursesEmpty =>
      'এখনো কোনো পাঠ নেই। অনলাইনে থাকলে নিজে থেকে ডাউনলোড হবে।';

  @override
  String get coursesEntry => 'পাঠ ও কৌশল';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি পাঠ, অফলাইনে পড়ুন',
      one: '$countটি পাঠ, অফলাইনে পড়ুন',
      zero: 'অনলাইনে থাকলে ডাউনলোড হবে',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'স্পষ্ট অবস্থান';

  @override
  String get fbClearPositionBody =>
      'শুরুতেই আপনি নিজের অবস্থান জানিয়েছেন, তাই পোস্টটি অনুসরণ করা সহজ।';

  @override
  String get fbJoinDiscussionTitle => 'আপনি আলোচনায় অংশ নিয়েছেন';

  @override
  String get fbJoinDiscussionBody =>
      'সহপাঠীর পোস্টের উল্লেখ করায় বোঝা যায়, আপনি সত্যিকারের কথোপকথনে অংশ নিচ্ছেন।';

  @override
  String get fbConcreteSupportTitle => 'নির্দিষ্ট সমর্থন';

  @override
  String get fbConcreteSupportBody =>
      'আপনার উদাহরণ বা খুঁটিনাটি যুক্তিকে বিশ্বাসযোগ্য করে।';

  @override
  String get fbEveryPointCoveredTitle => 'সব পয়েন্ট আছে';

  @override
  String get fbEveryPointCoveredBody =>
      'টাস্কে যা যা চাওয়া হয়েছে, আপনার ইমেল তার সবকিছুর উত্তর দেয়।';

  @override
  String get fbPoliteRequestsTitle => 'বিনীত অনুরোধ';

  @override
  String get fbPoliteRequestsBody =>
      '“Could you…” জাতীয় বাক্যাংশ পাঠকের জন্য উপযুক্ত সুর বজায় রাখে।';

  @override
  String get fbLinkedIdeasTitle => 'যুক্ত ভাবনা';

  @override
  String get fbLinkedIdeasBody =>
      'বাক্যগুলো জুড়তে আপনি নানা রকম সংযোগকারী শব্দ ব্যবহার করেছেন।';

  @override
  String get fbWellDevelopedTitle => 'ভালোভাবে বিস্তারিত';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words শব্দে',
      one: '$words শব্দে',
    );
    return '$_temp0 আপনি এই টাস্কের ন্যূনতম সীমা ছাড়িয়ে গেছেন।';
  }

  @override
  String get fbCompletedTaskTitle => 'আপনি টাস্কটি শেষ করেছেন';

  @override
  String get fbCompletedTaskBody =>
      'সময়ের চাপে পুরো উত্তর লেখাই প্রথম ধাপ। এবার এটিকে আরও শক্তিশালী করুন।';

  @override
  String get fbCoverBulletsTitle => 'প্রতিটি পয়েন্টের উত্তর দিন';

  @override
  String get fbCoverBulletsBody =>
      'পরীক্ষকেরা দেখেন ইমেলটি চাওয়া তিনটি কাজই করেছে কি না। প্রতিটির জন্য অন্তত একটি বাক্য লিখুন।';

  @override
  String get fbOpenGreetingTitle => 'সম্ভাষণ দিয়ে শুরু করুন';

  @override
  String get fbOpenGreetingBody =>
      '“Dear…” বা “Hi…” দিয়ে শুরু করুন, তারপর পাঠকের নাম বা পদবি লিখুন।';

  @override
  String get fbCloseEmailTitle => 'ইমেল ঠিকভাবে শেষ করুন';

  @override
  String get fbCloseEmailBody =>
      '“Thank you for your help. Best regards,” জাতীয় একটি বাক্য আর আপনার নাম দিয়ে শেষ করুন।';

  @override
  String get fbOpinionFirstTitle => 'আগে মতামত দিন';

  @override
  String get fbOpinionFirstBody =>
      'অধ্যাপকের প্রশ্নের উত্তর দেয় এমন একটি বাক্য দিয়ে শুরু করুন, যেমন “I believe…”।';

  @override
  String get fbAddExampleTitle => 'একটি নির্দিষ্ট উদাহরণ যোগ করুন';

  @override
  String get fbAddExampleBody =>
      '“For example” দিয়ে শুরু হওয়া একটি নির্দিষ্ট উদাহরণ দিয়ে আপনার মূল কারণকে সমর্থন করুন।';

  @override
  String get fbRespondClassmateTitle => 'একজন সহপাঠীর উত্তর দিন';

  @override
  String fbRespondClassmateBody(String name) {
    return 'সহপাঠী $name যা বলেছেন তার উল্লেখ করুন, তারপর একমত হোন বা ব্যাখ্যা করুন কেন আপনার মত আলাদা।';
  }

  @override
  String get fbDevelopAnswerTitle => 'উত্তর আরও বিস্তারিত করুন';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words শব্দ',
      one: '$words শব্দ',
    );
    return 'অন্তত $_temp0 লেখার লক্ষ্য রাখুন: একটি কারণ যোগ করুন এবং কেন তা গুরুত্বপূর্ণ ব্যাখ্যা করুন।';
  }

  @override
  String get fbVaryTransitionsTitle => 'সংযোগকারী শব্দ বদলান';

  @override
  String fbVaryTransitionsBody(String word) {
    return 'আপনি “$word” বারবার ব্যবহার করেছেন। মাঝে মাঝে “In addition”, “Consequently” বা “As a result” লিখুন।';
  }

  @override
  String get fbCapitalizationTitle => 'বড় হাতের অক্ষর দেখুন';

  @override
  String get fbCapitalizationBody =>
      'প্রতিটি বাক্য বড় হাতের অক্ষর দিয়ে শুরু করুন, আর “I” সবসময় বড় হাতের লিখুন।';

  @override
  String get fbBroadenVocabularyTitle => 'শব্দভান্ডার বাড়ান';

  @override
  String get fbBroadenVocabularyBody =>
      'কিছু শব্দ বারবার এসেছে। শব্দভান্ডারের বৈচিত্র্য দেখাতে সমার্থক শব্দ ব্যবহার করুন।';

  @override
  String get fbConversationalPaceTitle => 'কথোপকথনের মতো গতি';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm শব্দ',
      one: '$wpm শব্দ',
    );
    return 'মিনিটে প্রায় $_temp0: স্বাভাবিক ও সহজে বোঝা যায়।';
  }

  @override
  String get fbPersonalExamplesTitle => 'নিজের উদাহরণ';

  @override
  String get fbPersonalExamplesBody =>
      'ইন্টারভিউয়ের চাহিদা অনুযায়ী আপনি নিজের অভিজ্ঞতা দিয়ে উত্তরগুলো সমর্থন করেছেন।';

  @override
  String get fbClearOpinionsTitle => 'স্পষ্ট মতামত';

  @override
  String get fbClearOpinionsBody =>
      'মতামত জানতে চাইলে আপনি ব্যাখ্যার আগে স্পষ্ট করে মত দিয়েছেন।';

  @override
  String get fbFewHesitationsTitle => 'কম দ্বিধা';

  @override
  String get fbFewHesitationsBody =>
      '“um” জাতীয় ফিলার শব্দ কম ছিল এবং অর্থে বাধা দেয়নি।';

  @override
  String get fbAnsweredEveryTitle => 'আপনি প্রতিটি প্রশ্নের উত্তর দিয়েছেন';

  @override
  String get fbAnsweredEveryBody =>
      'সময়ের চাপে কথোপকথন চালিয়ে যাওয়াই মূল দক্ষতা। প্রতিদিন জোরে বলে অনুশীলন চালিয়ে যান।';

  @override
  String get fbUseFullTimeTitle => 'পুরো 45 সেকেন্ড ব্যবহার করুন';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds সেকেন্ড',
      one: '$seconds সেকেন্ড',
    );
    return 'প্রতিটি প্রশ্নে আপনি প্রায় $_temp0 বলেছেন। প্রতিটি উত্তরে একটি কারণ ও একটি উদাহরণ যোগ করুন।';
  }

  @override
  String get fbBuildFluencyTitle => 'সাবলীলতা বাড়ান';

  @override
  String get fbBuildFluencyBody =>
      'আপনার কথার গতি ধীর ছিল। “The main reason is…” জাতীয় শুরুর বাক্য এমনভাবে অনুশীলন করুন যাতে সেগুলো আপনা থেকেই বেরিয়ে আসে।';

  @override
  String get fbReduceFillersTitle => 'ফিলার শব্দ কমান';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ফিলার শব্দ',
      one: '$countটি ফিলার শব্দ',
    );
    return 'আমরা $_temp0 গুনেছি। “um” না বলে ছোট একটি বিরতি নিলে বেশি আত্মবিশ্বাসী শোনায়।';
  }

  @override
  String get fbGiveExamplesTitle => 'উদাহরণ দিন';

  @override
  String get fbGiveExamplesBody =>
      'প্রথম দিকের প্রশ্নগুলো আপনার অভিজ্ঞতা নিয়ে: প্রতিবার একটি নির্দিষ্ট মুহূর্তের বর্ণনা দিন।';

  @override
  String get fbLinkIdeasTitle => 'ভাবনাগুলো জুড়ুন';

  @override
  String get fbLinkIdeasBody =>
      'বাক্যের মাঝে “because”, “for example” ও “on the other hand” জাতীয় সংযোগকারী শব্দ ব্যবহার করুন।';

  @override
  String get fbFirstAttemptTitle => 'প্রথম চেষ্টা';

  @override
  String get fbFirstAttemptBody =>
      'এবার মূল্যায়নের মতো প্রায় কিছুই ছিল না। আবার চেষ্টা করুন এবং যতটা সম্ভব লিখুন বা বলুন।';

  @override
  String get fbFullAnswerTitle => 'পূর্ণ উত্তর দিন';

  @override
  String get fbFullAnswerBody =>
      'ফাঁকা বা খুব ছোট উত্তরে 0 পাওয়া যায়। প্রশ্নের উত্তর দেয় এমন একটি বাক্য দিয়ে শুরু করুন।';

  @override
  String get fbUseModelTitle => 'আদর্শ উত্তর কাজে লাগান';

  @override
  String get fbUseModelBody =>
      'নিচের পুনর্লিখনটি জোরে পড়ুন, তারপর নিজের ভাষায় টাস্কটি আবার করুন।';

  @override
  String get fbVaryStructureTitle => 'বাক্যের গঠন বদলান';

  @override
  String get fbVaryStructureBody =>
      'ছোট বাক্যের সঙ্গে “although”, “which” বা “because” দিয়ে লম্বা বাক্যও লিখুন।';

  @override
  String get fbPreciseWordsTitle => 'নির্দিষ্ট শব্দ ব্যবহার করুন';

  @override
  String get fbPreciseWordsBody =>
      '“good” বা “things” জাতীয় সাধারণ শব্দের বদলে আরও নির্দিষ্ট শব্দ ব্যবহার করুন।';

  @override
  String get criterionElaboration => 'বিস্তার';

  @override
  String get criterionLanguageRange => 'ভাষার বৈচিত্র্য';

  @override
  String get criterionAccuracy => 'নির্ভুলতা';

  @override
  String get criterionSocialConventions => 'সামাজিক রীতি';

  @override
  String get criterionPaceFluency => 'গতি ও সাবলীলতা';

  @override
  String get analysisTitle => 'উত্তরের বিশ্লেষণ';

  @override
  String get analysisStepPrepare => 'আপনার উত্তর প্রস্তুত করা হচ্ছে';

  @override
  String get analysisStepSend => 'আপনার উত্তর পাঠানো হচ্ছে';

  @override
  String get analysisStepAnalyse => 'ব্যাকরণ ও গঠন যাচাই করা হচ্ছে';

  @override
  String get analysisStepAnalyseDevice =>
      'এই ফোনে ব্যাকরণ ও গঠন যাচাই করা হচ্ছে';

  @override
  String get analysisStepPlan => 'আপনার প্রোগ্রাম আপডেট করা হচ্ছে';

  @override
  String get analysisStepSave => 'আপনার ফলাফল সংরক্ষণ করা হচ্ছে';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: 'আপনার উত্তরের আগে সারিতে $aheadটি উত্তর আছে।',
      one: 'আপনার উত্তরের আগে সারিতে 1টি উত্তর আছে।',
      zero: 'এরপরই আপনার উত্তরের পালা।',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'সংযোগ নেই। আপনি আবার অনলাইনে এলেই বিশ্লেষণ শুরু হবে।';

  @override
  String get analysisFailedBody =>
      'বিশ্লেষণ শেষ করা যায়নি। আবার চেষ্টা করুন অথবা তাৎক্ষণিক অনুমান ব্যবহার করুন।';

  @override
  String get analysisCancelled =>
      'বিশ্লেষণ বাতিল হয়েছে। এই উত্তরটি সংরক্ষণ করা হয়নি।';

  @override
  String get analysisReadyTitle => 'আপনার ফিডব্যাক প্রস্তুত';

  @override
  String analysisReadyBody(String task) {
    return '$task: আপনার স্কোর ও সংশোধনগুলো দেখুন।';
  }

  @override
  String get analysisCancelTitle => 'এই বিশ্লেষণ বাতিল করবেন?';

  @override
  String get analysisCancelBody =>
      'এই উত্তরের কোনো স্কোর হবে না এবং এটি আপনার ইতিহাসে সংরক্ষিত হবে না।';

  @override
  String get analysisKeep => 'বিশ্লেষণ চালিয়ে যান';

  @override
  String get analysisCancel => 'বিশ্লেষণ বাতিল করুন';

  @override
  String get analysisUseEstimate => 'তাৎক্ষণিক অনুমান ব্যবহার করুন';

  @override
  String get analysisOpenFeedback => 'ফিডব্যাক দেখুন';

  @override
  String get analysisBackground => 'ব্যাকগ্রাউন্ডে চালিয়ে যান';

  @override
  String get analysisLimitReached =>
      'সার্ভারে আজকের বিশ্লেষণগুলো আপনি ব্যবহার করে ফেলেছেন, তাই এই উত্তরটি এই ফোনেই যাচাই করা হচ্ছে।';

  @override
  String get analysisBackgroundHint =>
      'আপনি এই স্ক্রিন ছেড়ে অনুশীলন চালিয়ে যেতে পারেন। ফিডব্যাক প্রস্তুত হলেই আমরা আপনাকে জানাব।';

  @override
  String get analysisNotFound => 'এই বিশ্লেষণটি আর পাওয়া যাচ্ছে না।';

  @override
  String get analysisStripWaiting => 'বিশ্লেষণ সংযোগের অপেক্ষায়';

  @override
  String get analysingShort => 'বিশ্লেষণ চলছে…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি উত্তর বিশ্লেষণ করা হচ্ছে',
      one: 'আপনার উত্তর বিশ্লেষণ করা হচ্ছে',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      'রাইটিং ও স্পিকিংয়ের উত্তরগুলো বিশ্লেষণ হয়ে গেলে আপনার সামগ্রিক অনুমান দেখা যাবে। আপনি এই স্ক্রিন ছেড়ে যেতে পারেন, আমরা আপনাকে জানাব।';

  @override
  String get sectionPendingBody =>
      'আপনার উত্তরগুলো বিশ্লেষণ হয়ে গেলে এই সেকশনের স্কোর দেখা যাবে। আপনি এই স্ক্রিন ছেড়ে যেতে পারেন, আমরা আপনাকে জানাব।';

  @override
  String get engineBadge => 'শিক্ষামূলক বিশ্লেষণ ইঞ্জিন';

  @override
  String get engineNote =>
      'আপনার রাইটিংয়ের উত্তর এবং স্পিকিংয়ের উত্তরের লিখিত রূপ আমাদের সার্ভারে পাঠানো হয়, যেখানে শিক্ষামূলক বিশ্লেষণ ইঞ্জিন সেগুলো মূল্যায়ন করে। আপনার কণ্ঠস্বর কখনো পাঠানো হয় না। সংযোগ না থাকলে, অফলাইন বিশ্লেষণ প্যাক ডাউনলোড করা থাকলে সেটিই মূল্যায়ন করে; না থাকলে আপনি আবার অনলাইনে না আসা পর্যন্ত বিশ্লেষণ অপেক্ষা করে।';

  @override
  String get signingIn => 'সাইন ইন হচ্ছে…';

  @override
  String get micStarting => 'মাইক্রোফোন চালু হচ্ছে…';

  @override
  String get sessionTitle => 'আজকের সেশন';

  @override
  String sessionStart(String duration) {
    return '$duration সেশন শুরু করুন';
  }

  @override
  String get sessionAgain => 'আরেকটি সেশন';

  @override
  String get sessionSheetTitle => 'আপনার হাতে কতটা সময় আছে?';

  @override
  String get sessionSheetHint =>
      'সেশনটি আপনার সময় অনুযায়ী মানিয়ে নেয়। আপনার বাছাই পরের বারের জন্য সংরক্ষিত থাকে।';

  @override
  String get sessionFlash => 'ঝটপট';

  @override
  String get sessionStandard => 'স্ট্যান্ডার্ড';

  @override
  String get sessionFull => 'পূর্ণাঙ্গ';

  @override
  String get sessionFlashHint => 'আপনার দুর্বল দিকের ওপর 2 বা 3টি ছোট অনুশীলন';

  @override
  String get sessionStandardHint =>
      'আজকের দক্ষতার একটি পূর্ণ মডিউল, তারপর দ্রুত রিভিশন';

  @override
  String get sessionFullHint =>
      'পরীক্ষার দিনের মতো সময়বদ্ধ মডিউল, সঙ্গে একটি রাইটিং বা স্পিকিং টাস্ক';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অনুশীলন',
      one: '$countটি অনুশীলন',
    );
    return '$_temp0 • প্রায় $minutes মিনিট';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'আপনার প্ল্যানের দিন $day অনুযায়ী: $skill';
  }

  @override
  String get sessionDoneTitle => 'সেশন সম্পন্ন';

  @override
  String get sessionXpPending =>
      'রাইটিং ও স্পিকিং উত্তরের XP ফিডব্যাক তৈরি হলে যোগ হবে।';

  @override
  String minutesShort(int minutes) {
    return '$minutes মিনিট';
  }

  @override
  String hoursShort(int hours) {
    return '$hours ঘণ্টা';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'পরীক্ষার আর $days দিন বাকি',
      one: 'কাল পরীক্ষা',
      zero: 'আজ পরীক্ষা',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'ইনটেনসিভ মোড';

  @override
  String get intensiveNote =>
      'ইনটেনসিভ মোড: পরীক্ষার দিনের মতো প্রতিটি অনুশীলন সময়বদ্ধ।';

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
    return 'লেভেল $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return 'লেভেল $level পর্যন্ত আরও $xp XP';
  }

  @override
  String xpToTier(int xp, String tier) {
    return '$tier পর্যন্ত আরও $xp XP';
  }

  @override
  String get goalTitle => 'আজকের লক্ষ্য';

  @override
  String get goalReached => 'আজকের লক্ষ্য পূরণ';

  @override
  String goalProgress(int xp, int goal) {
    return 'আজ $xp / $goal XP';
  }

  @override
  String get tierFoundations => 'ভিত্তি';

  @override
  String get tierIntermediate => 'মধ্যম';

  @override
  String get tierAdvanced => 'উন্নত';

  @override
  String get tierExpert => 'বিশেষজ্ঞ';

  @override
  String get tierMastery => 'নৈপুণ্য';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier, দক্ষতার স্তর $index / 5';
  }

  @override
  String get badgeFirstSteps => 'প্রথম পদক্ষেপ';

  @override
  String get badgeFirstStepsHint => 'আপনার প্রথম অনুশীলন শেষ করুন।';

  @override
  String get badgeDiagnostic => 'শুরুর বিন্দু';

  @override
  String get badgeDiagnosticHint => 'লেভেল টেস্ট সম্পন্ন করুন।';

  @override
  String get badgeAllSkills => 'সব দিকেই দক্ষ';

  @override
  String get badgeAllSkillsHint =>
      'চারটি দক্ষতার প্রতিটি অন্তত একবার অনুশীলন করুন।';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'টানা $count দিন',
      one: 'টানা $count দিন',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'টানা $count দিন অনুশীলন করুন। সপ্তাহে এক দিন বিশ্রামে ধারা ভাঙে না।',
      one:
          'টানা $count দিন অনুশীলন করুন। সপ্তাহে এক দিন বিশ্রামে ধারা ভাঙে না।',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'নিখুঁত';

  @override
  String get badgeFlawlessHint =>
      'অন্তত 5 পয়েন্টের একটি অনুশীলনে সব পয়েন্ট পান।';

  @override
  String get badgeCoached => 'কোচের 10টি রিভিউ';

  @override
  String get badgeCoachedHint =>
      'ফিডব্যাকের জন্য রাইটিং বা স্পিকিংয়ের 10টি উত্তর পাঠান।';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'মোট $xp XP অর্জন করুন।';
  }

  @override
  String get badgeAdvanced => 'উন্নত স্তর';

  @override
  String get badgeAdvancedHint => 'যেকোনো একটি দক্ষতায় “উন্নত” স্তরে পৌঁছান।';

  @override
  String get badgeMastery => 'পূর্ণ নৈপুণ্য';

  @override
  String get badgeMasteryHint => 'যেকোনো একটি দক্ষতায় “নৈপুণ্য” স্তরে পৌঁছান।';

  @override
  String badgeBand(String band) {
    return 'ব্যান্ড $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'সামগ্রিক আনুমানিক স্কোর $band পর্যন্ত তুলুন।';
  }

  @override
  String get badgeGoal => 'নিয়মিত সপ্তাহ';

  @override
  String get badgeGoalHint => '7টি আলাদা দিনে দৈনিক লক্ষ্য পূরণ করুন।';

  @override
  String get badgeEarned => 'অর্জিত';

  @override
  String get badgeLocked => 'এখনো অর্জিত হয়নি';

  @override
  String get badgesTitle => 'ব্যাজ';

  @override
  String badgesCount(int count, int total) {
    return '$count / $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'লেভেল $level অর্জিত';
  }

  @override
  String get rewardLevelBody =>
      'নিয়মিত চর্চার ফল মেলে। কঠিন অনুশীলনে বেশি XP পাওয়া যায়।';

  @override
  String rewardTierTitle(String tier) {
    return '$tier স্তর অর্জিত';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: দক্ষতার একটি স্তর ওপরে উঠলেন।';
  }

  @override
  String rewardGoalBody(int xp) {
    return 'আজ $xp XP। ধারা বজায় রাখতে কাল আবার আসুন।';
  }

  @override
  String get rewardAlso => 'আরও অর্জন';

  @override
  String get studyHeader => 'পড়াশোনা';

  @override
  String get examDate => 'পরীক্ষার তারিখ';

  @override
  String get sessionLengthSetting => 'সেশনের সাধারণ দৈর্ঘ্য';

  @override
  String reminderHint(String time) {
    return 'যেদিন এখনো পড়া হয়নি, সেদিন $time সময়ে একটি নোটিফিকেশন।';
  }

  @override
  String get reminderAt => 'রিমাইন্ডারের সময়';

  @override
  String get soundHeader => 'শব্দ';

  @override
  String get soundEffects => 'সাউন্ড ইফেক্ট';

  @override
  String get soundEffectsHint =>
      'সঠিক উত্তর, শেষ হওয়া মডিউল ও নতুন লেভেলের জন্য মৃদু শব্দ।';

  @override
  String get studyMusic => 'মনোযোগের মিউজিক';

  @override
  String get studyMusicHint =>
      'অনুশীলনের সময় হালকা লো-ফাই মিউজিক। লিসেনিং অডিও চলার সময় এবং আপনি কথা বললে এটি থেমে থাকে।';

  @override
  String get reminderChannel => 'পড়াশোনার রিমাইন্ডার';

  @override
  String get reminderChannelHint =>
      'আপনার বেছে নেওয়া সময়ে দিনে একটি রিমাইন্ডার।';

  @override
  String get reminderTitle => 'আপনার TOEFL সেশন প্রস্তুত';

  @override
  String reminderBody(String duration) {
    return 'আজ $duration সেশন করলেই এগিয়ে চলা অব্যাহত থাকবে।';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'টানা $count দিনের ধারা বজায় রাখুন: একটি ছোট সেশনই যথেষ্ট।',
      one: 'টানা $count দিনের ধারা বজায় রাখুন: একটি ছোট সেশনই যথেষ্ট।',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'পরীক্ষার আর $days দিন বাকি: আজকের সেশন প্রস্তুত।',
      one: 'কাল পরীক্ষা: আজকের সেশন প্রস্তুত।',
      zero: 'আজ পরীক্ষা: হালকা রিভিশনই যথেষ্ট। শুভকামনা!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'আবার স্বাগতম';

  @override
  String get diagnosticResumeBody =>
      'আপনার লেভেল টেস্ট থামানো আছে। উত্তরগুলো সংরক্ষিত: যেখানে থেমেছিলেন, সেখান থেকে চালিয়ে যান।';

  @override
  String diagnosticProgress(int done, int total) {
    return 'শেষ হওয়া অনুশীলন: $done / $total';
  }

  @override
  String get diagnosticResume => 'টেস্ট চালিয়ে যান';

  @override
  String get levelTestTitle => 'লেভেল টেস্ট';

  @override
  String get levelTestStart => 'টেস্ট শুরু করুন';

  @override
  String minutesAbout(int minutes) {
    return 'প্রায় $minutes মিনিট';
  }

  @override
  String get welcomeWhyLevel => 'চারটি দক্ষতার প্রতিটিতে আপনার লেভেল';

  @override
  String get welcomeWhyProgram => 'আপনার পরীক্ষার তারিখ ঘিরে সাজানো প্রোগ্রাম';

  @override
  String get welcomeWhyUnique =>
      'শুধু আপনার জন্য বাছাই করা টেস্ট: কোনো দুটি এক রকম নয়';

  @override
  String get diagnosticPauseTitle => 'টেস্ট থামাবেন?';

  @override
  String get diagnosticPauseBody =>
      'আপনার উত্তরগুলো সংরক্ষিত। এই অনুশীলন থেকেই, একই প্রশ্ন দিয়ে আবার শুরু করবেন।';

  @override
  String get diagnosticPauseStay => 'চালিয়ে যান';

  @override
  String get diagnosticPauseLeave => 'থামান';

  @override
  String get buildMyProgram => 'আমার প্রোগ্রাম তৈরি করুন';

  @override
  String get programFollowsAnalyses =>
      'আপনার রাইটিং ও স্পিকিং উত্তরের বিশ্লেষণ এখনো চলছে। তৈরি হলেই আপনার প্রোগ্রাম সেগুলো হিসাবে নেবে।';

  @override
  String get goalDateTitle => 'আপনার পরীক্ষা কবে?';

  @override
  String get goalDateBody =>
      'আপনার প্রোগ্রাম সেই দিন পর্যন্ত কাউন্টডাউন করে: আগে পদ্ধতি, তারপর শেষ সপ্তাহগুলোতে পূর্ণাঙ্গ মক টেস্ট।';

  @override
  String get goalDatePick => 'তারিখ বেছে নিন';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months মাস পরে',
      one: '1 মাস পরে',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'এখনো তারিখ ঠিক হয়নি';

  @override
  String get goalNoDateHint =>
      'আপনার প্রোগ্রাম সপ্তাহে সপ্তাহে এগোয়। রেজিস্ট্রেশনের পর তারিখ যোগ করুন।';

  @override
  String get goalTargetTitle => 'আপনার লক্ষ্য কোন স্কোর?';

  @override
  String get goalTargetBody =>
      'আপনার বিশ্ববিদ্যালয় বা প্রতিষ্ঠান কত স্কোর চায় দেখে নিন, তারপর সেই ব্যান্ড বেছে নিন।';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'প্রায় $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'আজ আপনার লেভেল: $band';
  }

  @override
  String get goalTimeTitle => 'প্রতিদিন কতটা সময়?';

  @override
  String get goalTimeBody =>
      'এমন সময় বেছে নিন যা প্রতিদিন ধরে রাখতে পারবেন। প্রতিটি সেশনের আগে এটি বদলানোও যাবে।';

  @override
  String get programCreate => 'আমার প্রোগ্রাম বানান';

  @override
  String get programUpdate => 'আমার প্রোগ্রাম আপডেট করুন';

  @override
  String get programBuildingResults => 'আপনার ফলাফল দেখা হচ্ছে…';

  @override
  String get programBuildingWeeks => 'আপনার সপ্তাহগুলো সাজানো হচ্ছে…';

  @override
  String get programBuildingReady => 'আপনার প্রোগ্রাম তৈরি';

  @override
  String get programTitle => 'আমার প্রোগ্রাম';

  @override
  String get programEdit => 'লক্ষ্য বদলান';

  @override
  String get programThisWeek => 'এই সপ্তাহ';

  @override
  String programWeekOf(int week, int total) {
    return 'সপ্তাহ $week / $total';
  }

  @override
  String programFocus(String skill) {
    return 'এই সপ্তাহের ফোকাস: $skill';
  }

  @override
  String get programUpcoming => 'সামনের সপ্তাহগুলো';

  @override
  String get programCountdown => 'পরীক্ষার আর বাকি দিন';

  @override
  String programExamOn(String date) {
    return 'পরীক্ষার তারিখ: $date';
  }

  @override
  String get programOpenTitle => 'আপনার প্রোগ্রাম, সপ্তাহে সপ্তাহে';

  @override
  String get programOpenBody =>
      'পরীক্ষার তারিখ যোগ করুন, প্রোগ্রাম সেই দিন পর্যন্ত কাউন্টডাউন করবে।';

  @override
  String get programTodayBand => 'আজ';

  @override
  String get programGoalBand => 'লক্ষ্য';

  @override
  String programPace(String time) {
    return 'প্রতিদিন $time। প্রতিটি সেশন দিনের প্ল্যান মেনে চলে।';
  }

  @override
  String get programAmbitious =>
      'বাকি সময়ের তুলনায় আপনার লক্ষ্য উচ্চাভিলাষী। নিয়মিত গতি বজায় রাখুন, অথবা সম্ভব হলে পরীক্ষার তারিখ পিছিয়ে নিন।';

  @override
  String get programReached =>
      'আপনি ইতিমধ্যে লক্ষ্যের লেভেলে পৌঁছেছেন। প্রোগ্রাম সেটি ধরে রাখে এবং বাড়তি নিরাপত্তার ব্যবধান তৈরি করে।';

  @override
  String get phaseFoundations => 'ভিত্তি';

  @override
  String get phaseStrengthening => 'মজবুতকরণ';

  @override
  String get phaseSimulation => 'মক টেস্ট';

  @override
  String get phaseFinalStretch => 'শেষ ধাপ';

  @override
  String get phaseFoundationsHint =>
      'সবচেয়ে দুর্বল দক্ষতাগুলোতে ছোট গাইডেড অনুশীলন, পদ্ধতি শেখার জন্য।';

  @override
  String get phaseStrengtheningHint =>
      'দীর্ঘ অনুশীলন ও সময়বদ্ধ সেকশন, সঙ্গে ভুলগুলোর পর্যালোচনা।';

  @override
  String get phaseSimulationHint =>
      'পরীক্ষার মতো পরিবেশ: সময়বদ্ধ সেকশন আর প্রতি সপ্তাহে একটি পূর্ণাঙ্গ মক টেস্ট।';

  @override
  String get phaseFinalStretchHint =>
      'হালকা ও নিয়মিত অনুশীলন, যাতে স্বস্তি ও আত্মবিশ্বাস নিয়ে পরীক্ষায় বসতে পারেন।';

  @override
  String get homeWeekDone => 'এই সপ্তাহের প্ল্যান শেষ';

  @override
  String get myGoal => 'আমার লক্ষ্য';
}
