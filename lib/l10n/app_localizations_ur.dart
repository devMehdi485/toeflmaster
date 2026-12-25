// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'ہوم';

  @override
  String get navPractice => 'مشق';

  @override
  String get navCoach => 'AI کوچ';

  @override
  String get navStats => 'پیش رفت';

  @override
  String get navSettings => 'ترتیبات';

  @override
  String get actionContinue => 'جاری رکھیں';

  @override
  String get actionNext => 'اگلا';

  @override
  String get actionPrevious => 'پچھلا';

  @override
  String get actionSubmit => 'جمع کرائیں';

  @override
  String get actionCancel => 'منسوخ کریں';

  @override
  String get actionRetry => 'دوبارہ کوشش کریں';

  @override
  String get actionStart => 'شروع کریں';

  @override
  String get actionSkip => 'چھوڑیں';

  @override
  String get backToDashboard => 'ہوم پر واپس جائیں';

  @override
  String get pedagogicalEstimate => 'مشق کے لیے اندازاً اسکور';

  @override
  String get notOfficial => 'اندازاً اسکور • سرکاری نہیں';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'تقریباً $score / 120 (2026 کا پیمانہ)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return 'لیول $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'لیول $level/5';
  }

  @override
  String get adaptive => 'انطباقی';

  @override
  String get quitTitle => 'یہ مشق چھوڑ دیں؟';

  @override
  String get quitBody => 'آپ کے جوابات محفوظ نہیں ہوں گے۔';

  @override
  String get quitLeave => 'چھوڑ دیں';

  @override
  String get quitStay => 'یہیں رہیں';

  @override
  String get loadError => 'مواد لوڈ نہیں ہو سکا۔';

  @override
  String get skillReading => 'ریڈنگ';

  @override
  String get skillListening => 'لسننگ';

  @override
  String get skillWriting => 'رائٹنگ';

  @override
  String get skillSpeaking => 'اسپیکنگ';

  @override
  String get taskDescCompleteTheWords =>
      'پیراگراف کے الفاظ میں چھوٹے ہوئے حروف بھریں۔';

  @override
  String get taskDescReadDailyLife =>
      'روزمرہ کی مختصر تحریریں: نوٹس، پیغامات، اوقاتِ کار۔';

  @override
  String get taskDescReadAcademicPassage =>
      'تقریباً 200 الفاظ کی ایک تعلیمی تحریر، 5 سوالات۔';

  @override
  String get taskDescListenChooseResponse =>
      'ایک جملہ سنیں اور سب سے موزوں جواب چنیں۔';

  @override
  String get taskDescListenConversation => 'ایک مختصر گفتگو، 2 سوالات۔';

  @override
  String get taskDescListenAnnouncement =>
      'کیمپس یا کلاس کا ایک اعلان، 2 سوالات۔';

  @override
  String get taskDescListenAcademicTalk => 'ایک مختصر لیکچر، 4 سوالات۔';

  @override
  String get taskDescBuildSentence => 'الفاظ کو ترتیب دے کر درست جواب بنائیں۔';

  @override
  String get taskDescWriteEmail => '7 منٹ میں ایک ای میل لکھیں۔';

  @override
  String get taskDescAcademicDiscussion =>
      '10 منٹ میں کلاس کی بحث میں حصہ لیں۔';

  @override
  String get taskDescListenAndRepeat =>
      '7 جملے بالکل ویسے ہی دہرائیں جیسے سنائی دیں۔';

  @override
  String get taskDescTakeInterview =>
      'انٹرویو کے 4 سوالات کے جواب دیں، ہر ایک کے لیے 45 سیکنڈ۔';

  @override
  String get blockerTimeManagement => 'وقت کا انتظام';

  @override
  String get blockerFluency => 'روانی';

  @override
  String get blockerArgumentation => 'دلیل';

  @override
  String get blockerOrganization => 'ترتیب و تنظیم';

  @override
  String get blockerVocabulary => 'ذخیرۂ الفاظ';

  @override
  String get blockerGrammar => 'گرامر';

  @override
  String get blockerDetailComprehension => 'تفصیلات کی سمجھ';

  @override
  String get blockerInference => 'نتیجہ اخذ کرنا';

  @override
  String get blockerSocialConventions => 'لہجہ اور آداب';

  @override
  String get blockerIntelligibility => 'واضح تلفظ';

  @override
  String get blockerTipTimeManagement =>
      'وقت ختم ہو جاتا ہے یا آخر میں جلدی کرنی پڑتی ہے۔ ٹائمر کے ساتھ مشق کریں اور اٹکانے والے سوال کو چھوڑ کر آگے بڑھیں۔';

  @override
  String get blockerTipFluency =>
      'رکاوٹوں اور فلر الفاظ سے آپ کے جواب مختصر ہو جاتے ہیں۔ مقررہ وقت تک رکے بغیر بولنے کی مشق کریں۔';

  @override
  String get blockerTipArgumentation =>
      'اپنا مؤقف واضح طور پر بتائیں، پھر ایک وجہ اور ایک ٹھوس مثال سے اس کی تائید کریں۔';

  @override
  String get blockerTipOrganization =>
      'خیالات کو ربط کے الفاظ سے جوڑیں اور ہر جملے میں ایک ہی مرکزی بات رکھیں۔';

  @override
  String get blockerTipVocabulary =>
      'انجان الفاظ سمجھنے میں رکاوٹ بنتے ہیں۔ الفاظ سیاق و سباق میں سیکھیں اور مترادفات استعمال کریں۔';

  @override
  String get blockerTipGrammar =>
      'گرامر کی غلطیاں درستی کم کرتی ہیں۔ فعل کی شکلیں، فاعل اور فعل کی مطابقت اور الفاظ کی ترتیب جانچیں۔';

  @override
  String get blockerTipDetailComprehension =>
      'کچھ خاص تفصیلات رہ جاتی ہیں۔ انتخاب سے پہلے بالکل وہ جملہ تلاش کریں جس میں جواب ہے۔';

  @override
  String get blockerTipInference =>
      'پوشیدہ معنی والے سوالات میں غلطی ہوتی ہے۔ صرف یہ نہ دیکھیں کہ کیا کہا گیا، یہ بھی سوچیں کہ بولنے والے کا اشارہ کس طرف ہے۔';

  @override
  String get blockerTipSocialConventions =>
      'پڑھنے والے کے مطابق لہجہ اپنائیں: سلام، شائستہ درخواست اور اختتامی جملہ۔';

  @override
  String get blockerTipIntelligibility =>
      'کچھ الفاظ پہچانے نہیں گئے۔ واضح طور پر اور یکساں رفتار سے بولیں۔';

  @override
  String get focusTargetedDrill => 'مخصوص مشق';

  @override
  String get focusGuidedPractice => 'رہنمائی والی مشق';

  @override
  String get focusCoachTask => 'AI کوچ سے جانچا جانے والا ٹاسک';

  @override
  String get focusTimedSection => 'وقت کی پابندی والا سیکشن';

  @override
  String get focusReview => 'ہفتہ وار دہرائی';

  @override
  String hello(String name) {
    return 'ہیلو، $name';
  }

  @override
  String get helloNoName => 'ہیلو';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن',
      one: '$count دن',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مسلسل $count دن سے مشق',
      one: 'مسلسل $count دن سے مشق',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'دوہرا اندازاً اسکور';

  @override
  String get noScoreYet =>
      'اپنا پہلا اندازاً اسکور حاصل کرنے کے لیے لیول ٹیسٹ دیں۔';

  @override
  String get notAssessed => 'ابھی جانچ نہیں ہوئی';

  @override
  String get markDayDone => 'مکمل کے طور پر نشان لگائیں';

  @override
  String get practiceTitle => 'مہارت کی مشق';

  @override
  String get practiceForYou => 'آپ کے لیے تجویز';

  @override
  String get modeGuided => 'رہنمائی والی مشق';

  @override
  String get modeTimed => 'وقت کی پابندی والا سیکشن';

  @override
  String get guidedHelp => 'اشارے، ٹرانسکرپٹ اور ہر جواب کے بعد وضاحت۔';

  @override
  String get timedHelp =>
      'سرکاری وقت کی حد۔ ریڈنگ اور لسننگ میں ماڈیول 1 اور ماڈیول 2 کے درمیان مشکل بدلتی ہے۔';

  @override
  String startSection(String skill) {
    return '$skill سیکشن شروع کریں';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'تقریباً $minutes منٹ • $items ٹاسک';
  }

  @override
  String get coachBadge => 'AI کوچ';

  @override
  String questionOf(int current, int total) {
    return 'سوال $current / $total';
  }

  @override
  String get showHint => 'اشارہ دکھائیں';

  @override
  String get hint => 'اشارہ';

  @override
  String get answerCorrect => 'درست';

  @override
  String get answerIncorrect => 'درست نہیں';

  @override
  String get explanation => 'وضاحت';

  @override
  String blockerLabel(String blocker) {
    return 'کمزوری: $blocker';
  }

  @override
  String get checkAnswer => 'جانچیں';

  @override
  String get seeResults => 'نتائج دیکھیں';

  @override
  String get timeLeft => 'باقی وقت';

  @override
  String get completeWordsInstruction =>
      'چھوٹے ہوئے حروف بھر کر تحریر مکمل کریں۔';

  @override
  String gapSemantics(String start) {
    return '$start کے بعد چھوٹے ہوئے حروف';
  }

  @override
  String get playAudio => 'چلائیں';

  @override
  String get pauseAudio => 'روکیں';

  @override
  String get replayAudio => 'دوبارہ سنیں';

  @override
  String get listenOnce => 'وقت کی پابندی والا موڈ: آڈیو صرف ایک بار چلتا ہے۔';

  @override
  String speedLabel(String value) {
    return 'رفتار ${value}x';
  }

  @override
  String get viewTranscript => 'ٹرانسکرپٹ دیکھیں (رہنمائی موڈ)';

  @override
  String get hideTranscript => 'ٹرانسکرپٹ چھپائیں';

  @override
  String get listenFirst => 'پہلے آڈیو سنیں، پھر سوالات کے جواب دیں۔';

  @override
  String get nowPlaying => 'چل رہا ہے…';

  @override
  String get audioDone => 'آڈیو ختم ہو گیا';

  @override
  String get ttsUnavailable =>
      'آڈیو نہیں چل سکا۔ فون کی ترتیبات میں ٹیکسٹ ٹو اسپیچ انجن چیک کریں۔';

  @override
  String get buildSentenceInstruction =>
      'جواب مکمل کرنے کے لیے الفاظ پر ترتیب سے ٹیپ کریں۔ ایک لفظ استعمال نہیں ہوگا۔';

  @override
  String get clearAnswer => 'مٹائیں';

  @override
  String itemOf(int current, int total) {
    return 'آئٹم $current / $total';
  }

  @override
  String get yourAnswer => 'آپ کا جواب';

  @override
  String get correctAnswer => 'درست جواب';

  @override
  String get noAnswer => 'کوئی جواب نہیں';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count الفاظ',
      one: '$count لفظ',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words الفاظ';
  }

  @override
  String get draftSaved => 'مسودہ فون پر محفوظ ہو گیا';

  @override
  String get submitToCoach => 'AI کوچ سے تجزیہ کروائیں';

  @override
  String get emailTo => 'بنام';

  @override
  String get emailSubject => 'موضوع';

  @override
  String get inYourEmail => 'آپ کی ای میل میں:';

  @override
  String get writeHere => 'لکھنا شروع کریں…';

  @override
  String get professorQuestion => 'پروفیسر کا سوال';

  @override
  String get classmates => 'ہم جماعت';

  @override
  String get submitEmptyTitle => 'مختصر جواب جمع کرائیں؟';

  @override
  String get submitEmptyBody =>
      'آپ کا جواب تجویز کردہ طوالت سے کم ہے۔ مختصر جوابات کو کم نمبر ملتے ہیں۔';

  @override
  String get repeatInstruction =>
      'ہر جملہ سنیں، پھر اسے بالکل ویسے ہی دہرائیں جیسے سنائی دیا۔';

  @override
  String sentenceOf(int current, int total) {
    return 'جملہ $current / $total';
  }

  @override
  String get listenNow => 'سنیے…';

  @override
  String get recordingTapToFinish =>
      'ریکارڈنگ جاری ہے… ختم کرنے کے لیے ٹیپ کریں';

  @override
  String get sttReady => 'فون پر آواز کی شناخت تیار ہے';

  @override
  String get sttUnavailable =>
      'آواز کی شناخت دستیاب نہیں۔ مائیکروفون کی اجازت دیں اور انگریزی کا آف لائن وائس پیک انسٹال کریں۔';

  @override
  String get weHeard => 'ہم نے سنا';

  @override
  String get missingWords => 'چھوٹے ہوئے الفاظ';

  @override
  String get nothingHeard => 'کچھ سنائی نہیں دیا۔';

  @override
  String get interviewInstruction =>
      'ہر سوال کا جتنا ہو سکے مکمل جواب دیں۔ ہر سوال کے لیے 45 سیکنڈ ہیں۔';

  @override
  String get getReady => 'تیار ہو جائیں…';

  @override
  String repeatScore(String score) {
    return 'اسکور $score / 5';
  }

  @override
  String get modelAnswer => 'مثالی جواب';

  @override
  String get resultsTitle => 'نتائج';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'اندازاً بینڈ';

  @override
  String levelUp(int level) {
    return 'لیول بڑھ گیا: اگلی مشق لیول $level پر ہوگی۔';
  }

  @override
  String levelDown(int level) {
    return 'بنیاد مضبوط کرنے کے لیے اگلی مشق لیول $level پر ہوگی۔';
  }

  @override
  String levelSame(int level) {
    return 'اگلی مشق بھی لیول $level پر ہوگی۔';
  }

  @override
  String get reviewAnswers => 'اپنے جوابات دیکھیں';

  @override
  String get practiseAgain => 'دوبارہ مشق کریں';

  @override
  String get allCorrect => 'تمام جوابات درست ہیں۔';

  @override
  String get feedbackTitle => 'AI کوچ کی رائے';

  @override
  String get onDeviceBadge => 'آف لائن تجزیاتی پیک';

  @override
  String get rulesBadge => 'اصولوں پر مبنی جانچ';

  @override
  String taskScore(String score) {
    return 'ٹاسک اسکور $score / 5';
  }

  @override
  String get whatWentWell => 'کیا اچھا رہا';

  @override
  String get priorityImprovements => 'ترجیحی بہتری';

  @override
  String get modelReformulation => 'مثالی نظرِ ثانی';

  @override
  String get copy => 'کاپی کریں';

  @override
  String get copied => 'کاپی ہو گیا';

  @override
  String get addToPlan => 'میرے پروگرام میں شامل کریں';

  @override
  String get addedToPlan => 'اب آپ کا پروگرام انہی ترجیحات پر توجہ دے گا۔';

  @override
  String get feedbackLanguageNote =>
      'مثالی جواب انگریزی ہی میں رہتا ہے، جو ٹیسٹ کی زبان ہے۔';

  @override
  String get coachTitle => 'AI کوچ';

  @override
  String get coachIntro =>
      'TOEFL کے معیار کے مطابق آپ کی رائٹنگ اور اسپیکنگ پر رائے: خوبیاں، 2–3 ترجیحات اور ایک مثالی جواب۔';

  @override
  String get modelReady => 'ڈاؤن لوڈ ہو گیا، استعمال کے لیے تیار';

  @override
  String get modelNotInstalled => 'ڈاؤن لوڈ نہیں ہوا';

  @override
  String modelDownloading(int percent) {
    return 'ڈاؤن لوڈ ہو رہا ہے… $percent%';
  }

  @override
  String get modelErrorWifi =>
      'ڈاؤن لوڈ کے لیے Wi-Fi سے جڑیں یا «صرف Wi-Fi» بند کریں۔';

  @override
  String get modelErrorFailed =>
      'ڈاؤن لوڈ نہیں ہو سکا۔ کنکشن چیک کر کے دوبارہ کوشش کریں۔';

  @override
  String get modelErrorDevice =>
      'یہ فون آف لائن تجزیاتی پیک نہیں چلا سکتا۔ آپ کے جوابات اصولوں پر مبنی جانچ سے پرکھے جائیں گے۔';

  @override
  String get usingRules =>
      'پیک تیار ہونے تک آپ کے جوابات اصولوں پر مبنی جانچ سے پرکھے جائیں گے۔';

  @override
  String get coachedTasks => 'جانچے گئے ٹاسک';

  @override
  String get recurringBlockers => 'بار بار آنے والی کمزوریاں';

  @override
  String get noBlockers => 'ابھی کوئی کمزوری نہیں ملی۔';

  @override
  String get recentFeedback => 'حالیہ رائے';

  @override
  String get noFeedback =>
      'پہلی رائے حاصل کرنے کے لیے رائٹنگ یا اسپیکنگ کا کوئی ٹاسک جمع کرائیں۔';

  @override
  String get downloadModel => 'پیک ڈاؤن لوڈ کریں';

  @override
  String get welcomeTitle => 'اپنا TOEFL لیول جانیں';

  @override
  String get welcomeBody =>
      'ایک بار لیول ٹیسٹ دیں: یہ چاروں مہارتوں کو جانچتا ہے اور امتحان کے دن تک آپ کے لیے خاص پروگرام بناتا ہے۔';

  @override
  String get yourName => 'آپ کا نام';

  @override
  String get diagnosticCardBody =>
      '2026 کے TOEFL iBT فارمیٹ میں ریڈنگ، لسننگ، رائٹنگ اور اسپیکنگ۔';

  @override
  String partOf(int current, int total) {
    return 'حصہ $current / $total';
  }

  @override
  String get diagnosticSaving => 'آپ کی ابتدائی سطح معلوم کی جا رہی ہے…';

  @override
  String get baselineTitle => 'آپ کی ابتدائی سطح';

  @override
  String get diagnosticComplete => 'لیول ٹیسٹ مکمل';

  @override
  String get priorityBlocker => 'سب سے بڑی کمزوری';

  @override
  String get startingLevels => 'انطباقی مشق کے ابتدائی لیول طے ہو گئے۔';

  @override
  String get statsTitle => 'پیش رفت';

  @override
  String get scoreEvolution => 'اسکور میں تبدیلی';

  @override
  String get last30Days => 'پچھلے 30 دن';

  @override
  String get notEnoughData => 'چند مشقوں کے بعد آپ کا گراف نظر آئے گا۔';

  @override
  String get skillMastery => 'مہارت پر عبور';

  @override
  String get recentSessions => 'حالیہ مشقیں';

  @override
  String get showMore => 'مزید دکھائیں';

  @override
  String get noSessions => 'ابھی کوئی مشق نہیں ہوئی۔';

  @override
  String get today => 'آج';

  @override
  String get yesterday => 'گزشتہ کل';

  @override
  String targetBand(String band) {
    return 'ہدف $band';
  }

  @override
  String chartSemantics(String band) {
    return 'پچھلے 30 دنوں کا مجموعی بینڈ، تازہ ترین $band';
  }

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get offlineCoach => 'آف لائن تجزیاتی پیک';

  @override
  String get packStandardHint =>
      'بہترین رائے۔ 8 GB یا اس سے زیادہ RAM والے فونز کے لیے۔';

  @override
  String get packCompactHint => 'کم میموری والے فونز کے لیے ہلکا پیک۔';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'صرف Wi-Fi پر ڈاؤن لوڈ کریں';

  @override
  String get verifyModel => 'تصدیق کریں';

  @override
  String get removeModel => 'ہٹائیں';

  @override
  String get removeModelConfirm =>
      'اس فون سے پیک ہٹا دیں؟ اسے بعد میں دوبارہ ڈاؤن لوڈ کیا جا سکتا ہے۔';

  @override
  String get preferences => 'ترجیحات';

  @override
  String get language => 'زبان';

  @override
  String get languageSystem => 'سسٹم کی زبان';

  @override
  String get displayName => 'نام';

  @override
  String get reminderTime => 'روزانہ مشق کی یاد دہانی';

  @override
  String get explanationsInEnglish => 'وضاحتیں انگریزی میں دکھائیں';

  @override
  String get explanationsInEnglishHint =>
      'اشارے، وضاحتیں اور کوچ کی رائے ایپ کی زبان کے بجائے انگریزی میں دکھائی جاتی ہیں۔ ٹیسٹ ہمیشہ انگریزی میں ہوتا ہے۔';

  @override
  String get ruleFallback => 'اصولوں پر مبنی متبادل جانچ';

  @override
  String get ruleFallbackHint =>
      'ماڈل دستیاب نہ ہونے پر جوابات کو معیار کے مطابق جانچتا ہے۔';

  @override
  String get about => 'ایپ کے بارے میں';

  @override
  String versionLabel(String version) {
    return 'ورژن $version';
  }

  @override
  String get trademark =>
      'TOEFL اور TOEFL iBT، ETS کے رجسٹرڈ ٹریڈ مارک ہیں۔ TOEFL MASTER ایک آزاد تعلیمی ایپ ہے، جسے ETS کی تائید یا منظوری حاصل نہیں۔';

  @override
  String get estimateDisclaimer =>
      'اسکور مشق کے لیے اندازے ہیں، یہ TOEFL کے سرکاری اسکور نہیں ہیں۔';

  @override
  String get retakeDiagnostic => 'لیول ٹیسٹ دوبارہ دیں';

  @override
  String get resetProgress => 'پیش رفت ری سیٹ کریں';

  @override
  String get resetConfirm => 'تمام سیشن، لیول اور آپ کا پروگرام حذف کر دیں؟';

  @override
  String get resetAction => 'ری سیٹ کریں';

  @override
  String moduleLabel(int module) {
    return 'ماڈیول $module';
  }

  @override
  String get adaptiveEasier => 'انطباقی: آسان';

  @override
  String get adaptiveHarder => 'انطباقی: مشکل';

  @override
  String get adaptiveSame => 'انطباقی: وہی لیول';

  @override
  String moduleComplete(int module) {
    return 'ماڈیول $module مکمل';
  }

  @override
  String get module2Intro =>
      'ماڈیول 2، ماڈیول 1 میں آپ کی کارکردگی کے مطابق بدلتا ہے۔';

  @override
  String get sectionComplete => 'سیکشن مکمل';

  @override
  String sectionBand(String skill) {
    return '$skill سیکشن';
  }

  @override
  String get showTable => 'ڈیٹا ٹیبل دکھائیں';

  @override
  String get showChart => 'گراف دکھائیں';

  @override
  String get progressHeader => 'پیش رفت';

  @override
  String get modelChoiceLabel => 'پیک کا ورژن';

  @override
  String get nameNotSet => 'سیٹ نہیں';

  @override
  String get actionSave => 'محفوظ کریں';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'TOEFL iBT کے لیے آپ کا اپنا کوچ';

  @override
  String get loginTitle => 'خوش آمدید';

  @override
  String get loginBody =>
      'شروع کرنے کے لیے اپنے Google اکاؤنٹ سے سائن ان کریں۔ آپ کی پیش رفت اور پلان محفوظ رہتے ہیں اور ہر فون پر آپ کے ساتھ رہتے ہیں۔';

  @override
  String get loginBenefitSync =>
      'پیش رفت محفوظ ہوتی ہے اور آپ کے فونز کے درمیان سنک ہوتی ہے';

  @override
  String get loginBenefitPlan => 'آپ کے لیے خاص پروگرام، امتحان کے دن تک';

  @override
  String get loginBenefitAlerts => 'نئی مشقیں اور اسباق آتے ہی اطلاع';

  @override
  String get loginOffline =>
      'انٹرنیٹ کنکشن نہیں ہے۔ سائن ان کے لیے انٹرنیٹ درکار ہے؛ اس کے بعد ایپ آف لائن بھی چلتی ہے۔';

  @override
  String get sessionExpired =>
      'آپ کا سیشن ختم ہو گیا۔ دوبارہ سائن ان کریں: اس فون پر آپ کی پیش رفت برقرار رہے گی۔';

  @override
  String get accountHeader => 'اکاؤنٹ اور سنک';

  @override
  String get signInGoogle => 'Google کے ساتھ جاری رکھیں';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'سائن ان نہیں ہو سکا: $reason';
  }

  @override
  String get syncNow => 'ابھی سنک کریں';

  @override
  String syncLast(String time) {
    return 'آخری سنک: $time';
  }

  @override
  String get syncNever => 'ابھی تک سنک نہیں ہوا';

  @override
  String get syncRunning => 'سنک ہو رہا ہے…';

  @override
  String get syncOffline =>
      'انٹرنیٹ نہیں ہے۔ آپ کی مشقیں اس فون پر محفوظ ہیں اور بعد میں سنک ہوں گی۔';

  @override
  String get syncFailed => 'سنک نہیں ہو سکا۔ ایپ خود دوبارہ کوشش کرے گی۔';

  @override
  String get signOut => 'سائن آؤٹ کریں';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count نتائج ابھی سرور پر نہیں بھیجے گئے۔ ابھی سائن آؤٹ کرنے پر یہ اس فون سے حذف ہو جائیں گے۔',
      one:
          '$count نتیجہ ابھی سرور پر نہیں بھیجا گیا۔ ابھی سائن آؤٹ کرنے پر یہ اس فون سے حذف ہو جائے گا۔',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'پھر بھی سائن آؤٹ کریں';

  @override
  String get deleteAccount => 'میرا اکاؤنٹ حذف کریں';

  @override
  String get deleteAccountConfirm =>
      'اپنا اکاؤنٹ اور سرور پر موجود تمام پیش رفت حذف کر دیں؟ یہ عمل واپس نہیں ہو سکتا۔';

  @override
  String get deleteAccountFailed =>
      'اکاؤنٹ حذف نہیں ہو سکا۔ کنکشن چیک کر کے دوبارہ کوشش کریں۔';

  @override
  String get resetNeedsNetwork =>
      'اکاؤنٹ کی پیش رفت ری سیٹ کرنے کے لیے انٹرنیٹ سے جڑیں۔';

  @override
  String get notificationsTitle => 'اطلاعات';

  @override
  String get notificationsEmpty =>
      'ابھی کوئی اطلاع نہیں۔ نئے اسباق اور مشقیں یہاں نظر آئیں گی۔';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اطلاعات، $count غیر پڑھی ہوئی',
      one: 'اطلاعات، $count غیر پڑھی ہوئی',
      zero: 'اطلاعات',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'کھولیں';

  @override
  String get newContentTitle => 'نیا مواد دستیاب';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نئے آئٹم تیار ہیں۔',
      one: '$count نیا آئٹم تیار ہے۔',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'اسباق';

  @override
  String get coursesEmpty =>
      'ابھی کوئی سبق نہیں۔ آن لائن ہونے پر یہ خود بخود ڈاؤن لوڈ ہوں گے۔';

  @override
  String get coursesEntry => 'اسباق اور طریقے';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اسباق، آف لائن پڑھیں',
      one: '$count سبق، آف لائن پڑھیں',
      zero: 'آن لائن ہونے پر ڈاؤن لوڈ ہوں گے',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'واضح مؤقف';

  @override
  String get fbClearPositionBody =>
      'آپ نے شروع میں ہی اپنا مؤقف بتا دیا، اس لیے پوسٹ کو سمجھنا آسان ہے۔';

  @override
  String get fbJoinDiscussionTitle => 'آپ نے بحث میں حصہ لیا';

  @override
  String get fbJoinDiscussionBody =>
      'ہم جماعت کی پوسٹ کا ذکر کرنے سے پتا چلتا ہے کہ آپ واقعی گفتگو میں شامل ہیں۔';

  @override
  String get fbConcreteSupportTitle => 'ٹھوس دلائل';

  @override
  String get fbConcreteSupportBody =>
      'آپ کی مثالیں یا تفصیلات دلیل کو قابلِ اعتبار بناتی ہیں۔';

  @override
  String get fbEveryPointCoveredTitle => 'ہر نکتہ شامل';

  @override
  String get fbEveryPointCoveredBody =>
      'آپ کی ای میل ٹاسک میں مانگی گئی ہر بات کا جواب دیتی ہے۔';

  @override
  String get fbPoliteRequestsTitle => 'شائستہ درخواستیں';

  @override
  String get fbPoliteRequestsBody =>
      '«Could you…‎» جیسے جملے پڑھنے والے کے لیے مناسب لہجہ برقرار رکھتے ہیں۔';

  @override
  String get fbLinkedIdeasTitle => 'مربوط خیالات';

  @override
  String get fbLinkedIdeasBody =>
      'آپ نے جملوں کو جوڑنے کے لیے مختلف ربط کے الفاظ استعمال کیے۔';

  @override
  String get fbWellDevelopedTitle => 'اچھی طرح تفصیلی';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words الفاظ',
      one: '$words لفظ',
    );
    return '$_temp0 کے ساتھ، آپ کا جواب اس ٹاسک کی کم از کم حد سے آگے ہے۔';
  }

  @override
  String get fbCompletedTaskTitle => 'آپ نے ٹاسک مکمل کیا';

  @override
  String get fbCompletedTaskBody =>
      'وقت کے دباؤ میں مکمل جواب لکھنا پہلا قدم ہے۔ اب اسے اور مضبوط بنائیں۔';

  @override
  String get fbCoverBulletsTitle => 'ہر نکتے کا جواب دیں';

  @override
  String get fbCoverBulletsBody =>
      'ممتحن دیکھتے ہیں کہ ای میل میں مانگی گئی تینوں باتیں ہیں یا نہیں۔ ہر بات پر کم از کم ایک جملہ لکھیں۔';

  @override
  String get fbOpenGreetingTitle => 'سلام سے آغاز کریں';

  @override
  String get fbOpenGreetingBody =>
      '«Dear…‎» یا «Hi…‎» سے شروع کریں، پھر پڑھنے والے کا نام یا عہدہ لکھیں۔';

  @override
  String get fbCloseEmailTitle => 'ای میل مناسب طریقے سے ختم کریں';

  @override
  String get fbCloseEmailBody =>
      '«Thank you for your help. Best regards,‎» جیسے جملے اور اپنے نام سے اختتام کریں۔';

  @override
  String get fbOpinionFirstTitle => 'پہلے اپنی رائے دیں';

  @override
  String get fbOpinionFirstBody =>
      'پروفیسر کے سوال کا جواب دینے والے ایک جملے سے شروع کریں، جیسے «I believe…‎»۔';

  @override
  String get fbAddExampleTitle => 'ایک ٹھوس مثال شامل کریں';

  @override
  String get fbAddExampleBody =>
      'اپنی بنیادی وجہ کی تائید «For example» سے شروع ہونے والی کسی ٹھوس مثال سے کریں۔';

  @override
  String get fbRespondClassmateTitle => 'کسی ہم جماعت کو جواب دیں';

  @override
  String fbRespondClassmateBody(String name) {
    return '$name کے خیال کا ذکر کریں، پھر اتفاق کریں یا بتائیں کہ آپ کی رائے مختلف کیوں ہے۔';
  }

  @override
  String get fbDevelopAnswerTitle => 'اپنا جواب بڑھائیں';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words الفاظ',
      one: '$words لفظ',
    );
    return 'کم از کم $_temp0 کا ہدف رکھیں: ایک وجہ شامل کریں اور بتائیں کہ وہ کیوں اہم ہے۔';
  }

  @override
  String get fbVaryTransitionsTitle => 'ربط کے الفاظ بدلتے رہیں';

  @override
  String fbVaryTransitionsBody(String word) {
    return 'آپ نے «$word» کئی بار دہرایا۔ «In addition»، «Consequently» یا «As a result» بھی استعمال کریں۔';
  }

  @override
  String get fbCapitalizationTitle => 'بڑے حروف چیک کریں';

  @override
  String get fbCapitalizationBody =>
      'ہر جملہ بڑے حرف سے شروع کریں اور «I» ہمیشہ بڑا لکھیں۔';

  @override
  String get fbBroadenVocabularyTitle => 'ذخیرۂ الفاظ بڑھائیں';

  @override
  String get fbBroadenVocabularyBody =>
      'کچھ الفاظ بار بار آتے ہیں۔ ذخیرۂ الفاظ کا تنوع دکھانے کے لیے مترادفات استعمال کریں۔';

  @override
  String get fbConversationalPaceTitle => 'گفتگو جیسی رفتار';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm الفاظ',
      one: '$wpm لفظ',
    );
    return 'فی منٹ تقریباً $_temp0: فطری اور سمجھنے میں آسان۔';
  }

  @override
  String get fbPersonalExamplesTitle => 'ذاتی مثالیں';

  @override
  String get fbPersonalExamplesBody =>
      'آپ نے انٹرویو کی ضرورت کے مطابق اپنے تجربے سے جوابات کی تائید کی۔';

  @override
  String get fbClearOpinionsTitle => 'واضح رائے';

  @override
  String get fbClearOpinionsBody =>
      'رائے پوچھے جانے پر آپ نے وضاحت سے پہلے صاف طور پر اپنی رائے بتائی۔';

  @override
  String get fbFewHesitationsTitle => 'کم ہچکچاہٹ';

  @override
  String get fbFewHesitationsBody =>
      '«um» جیسے فلر الفاظ کم تھے اور مطلب میں رکاوٹ نہیں بنے۔';

  @override
  String get fbAnsweredEveryTitle => 'آپ نے ہر سوال کا جواب دیا';

  @override
  String get fbAnsweredEveryBody =>
      'وقت کے دباؤ میں گفتگو جاری رکھنا بنیادی مہارت ہے۔ روزانہ بلند آواز میں بول کر مشق جاری رکھیں۔';

  @override
  String get fbUseFullTimeTitle => 'پورے 45 سیکنڈ استعمال کریں';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds سیکنڈ',
      one: '$seconds سیکنڈ',
    );
    return 'ہر سوال پر آپ کا جواب تقریباً $_temp0 کا تھا۔ ہر جواب میں ایک وجہ اور ایک مثال شامل کریں۔';
  }

  @override
  String get fbBuildFluencyTitle => 'روانی بڑھائیں';

  @override
  String get fbBuildFluencyBody =>
      'بولنے کی رفتار سست تھی۔ «The main reason is…‎» جیسے ابتدائی جملوں کی اتنی مشق کریں کہ وہ خود بخود زبان پر آنے لگیں۔';

  @override
  String get fbReduceFillersTitle => 'فلر الفاظ کم کریں';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فلر الفاظ',
      one: '$count فلر لفظ',
    );
    return 'ہم نے $_temp0 گنے۔ «um» کے بجائے مختصر سا وقفہ زیادہ پُراعتماد لگتا ہے۔';
  }

  @override
  String get fbGiveExamplesTitle => 'مثالیں دیں';

  @override
  String get fbGiveExamplesBody =>
      'ابتدائی سوالات آپ کے تجربے کے بارے میں ہیں: ہر بار کسی ایک خاص لمحے کو بیان کریں۔';

  @override
  String get fbLinkIdeasTitle => 'اپنے خیالات جوڑیں';

  @override
  String get fbLinkIdeasBody =>
      'جملوں کے درمیان «because»، «for example» اور «on the other hand» جیسے ربط کے الفاظ استعمال کریں۔';

  @override
  String get fbFirstAttemptTitle => 'پہلی کوشش';

  @override
  String get fbFirstAttemptBody =>
      'اس بار جانچنے کے لیے تقریباً کچھ نہیں تھا۔ دوبارہ کوشش کریں اور جتنا ہو سکے لکھیں یا بولیں۔';

  @override
  String get fbFullAnswerTitle => 'مکمل جواب دیں';

  @override
  String get fbFullAnswerBody =>
      'خالی یا بہت مختصر جواب کو 0 ملتا ہے۔ سوال کا جواب دینے والے ایک جملے سے شروع کریں۔';

  @override
  String get fbUseModelTitle => 'مثالی جواب سے فائدہ اٹھائیں';

  @override
  String get fbUseModelBody =>
      'نیچے دی گئی نظرِ ثانی بلند آواز میں پڑھیں، پھر اپنے الفاظ میں ٹاسک دوبارہ کریں۔';

  @override
  String get fbVaryStructureTitle => 'جملوں کی ساخت بدلیں';

  @override
  String get fbVaryStructureBody =>
      'مختصر جملوں کے ساتھ «although»، «which» یا «because» والے لمبے جملے بھی لکھیں۔';

  @override
  String get fbPreciseWordsTitle => 'درست الفاظ چنیں';

  @override
  String get fbPreciseWordsBody =>
      '«good» یا «things» جیسے عام الفاظ کی جگہ زیادہ درست الفاظ استعمال کریں۔';

  @override
  String get criterionElaboration => 'تفصیل';

  @override
  String get criterionLanguageRange => 'زبان کا تنوع';

  @override
  String get criterionAccuracy => 'درستی';

  @override
  String get criterionSocialConventions => 'سماجی آداب';

  @override
  String get criterionPaceFluency => 'رفتار اور روانی';

  @override
  String get analysisTitle => 'جواب کا تجزیہ';

  @override
  String get analysisStepPrepare => 'آپ کا جواب تیار کیا جا رہا ہے';

  @override
  String get analysisStepSend => 'آپ کا جواب بھیجا جا رہا ہے';

  @override
  String get analysisStepAnalyse => 'گرامر اور ساخت کی جانچ ہو رہی ہے';

  @override
  String get analysisStepAnalyseDevice =>
      'اس فون پر گرامر اور ساخت کی جانچ ہو رہی ہے';

  @override
  String get analysisStepPlan => 'آپ کا پروگرام اپ ڈیٹ ہو رہا ہے';

  @override
  String get analysisStepSave => 'آپ کا نتیجہ محفوظ ہو رہا ہے';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: 'آپ کے جواب سے پہلے قطار میں $ahead جوابات ہیں۔',
      one: 'آپ کے جواب سے پہلے قطار میں 1 جواب ہے۔',
      zero: 'اگلی باری آپ کے جواب کی ہے۔',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'کنکشن نہیں ہے۔ آپ کے دوبارہ آن لائن ہوتے ہی تجزیہ شروع ہو جائے گا۔';

  @override
  String get analysisFailedBody =>
      'تجزیہ مکمل نہیں ہو سکا۔ دوبارہ کوشش کریں یا فوری اندازہ استعمال کریں۔';

  @override
  String get analysisCancelled => 'تجزیہ منسوخ ہو گیا۔ یہ جواب محفوظ نہیں ہوا۔';

  @override
  String get analysisReadyTitle => 'کوچ کی رائے تیار ہے';

  @override
  String analysisReadyBody(String task) {
    return 'ٹاسک $task: اپنا اسکور اور اصلاحات دیکھیں۔';
  }

  @override
  String get analysisCancelTitle => 'یہ تجزیہ منسوخ کریں؟';

  @override
  String get analysisCancelBody =>
      'اس جواب کو نہ اسکور ملے گا اور نہ یہ آپ کی ہسٹری میں محفوظ ہوگا۔';

  @override
  String get analysisKeep => 'تجزیہ جاری رکھیں';

  @override
  String get analysisCancel => 'تجزیہ منسوخ کریں';

  @override
  String get analysisUseEstimate => 'فوری اندازہ استعمال کریں';

  @override
  String get analysisOpenFeedback => 'رائے دیکھیں';

  @override
  String get analysisBackground => 'پس منظر میں جاری رکھیں';

  @override
  String get analysisLimitReached =>
      'آپ سرور پر آج کے تجزیے استعمال کر چکے ہیں، اس لیے اس جواب کی جانچ اسی فون پر ہو رہی ہے۔';

  @override
  String get analysisBackgroundHint =>
      'آپ یہ اسکرین چھوڑ کر مشق جاری رکھ سکتے ہیں۔ رائے تیار ہوتے ہی ہم آپ کو بتا دیں گے۔';

  @override
  String get analysisNotFound => 'یہ تجزیہ اب دستیاب نہیں ہے۔';

  @override
  String get analysisStripWaiting => 'تجزیہ کنکشن کا منتظر ہے';

  @override
  String get analysingShort => 'تجزیہ ہو رہا ہے…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جوابات کا تجزیہ ہو رہا ہے',
      one: 'آپ کے جواب کا تجزیہ ہو رہا ہے',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      'رائٹنگ اور اسپیکنگ کے جوابات کے تجزیے کے بعد آپ کا مجموعی اندازہ دکھایا جائے گا۔ آپ یہ اسکرین چھوڑ سکتے ہیں؛ ہم آپ کو بتا دیں گے۔';

  @override
  String get sectionPendingBody =>
      'آپ کے جوابات کے تجزیے کے بعد اس سیکشن کا اسکور دکھایا جائے گا۔ آپ یہ اسکرین چھوڑ سکتے ہیں؛ ہم آپ کو بتا دیں گے۔';

  @override
  String get engineBadge => 'تعلیمی تجزیاتی انجن';

  @override
  String get engineNote =>
      'آپ کے رائٹنگ کے جوابات اور اسپیکنگ کے جوابات کی تحریری نقل ہمارے سرور پر بھیجی جاتی ہے، جہاں تعلیمی تجزیاتی انجن ان کی جانچ کرتا ہے۔ آپ کی آواز کبھی نہیں بھیجی جاتی۔ کنکشن نہ ہو تو، آف لائن تجزیاتی پیک ڈاؤن لوڈ ہونے کی صورت میں یہ کام سنبھال لیتا ہے؛ ورنہ تجزیہ آپ کے دوبارہ آن لائن ہونے کا انتظار کرتا ہے۔';

  @override
  String get signingIn => 'سائن ان ہو رہا ہے…';

  @override
  String get micStarting => 'مائیکروفون شروع ہو رہا ہے…';

  @override
  String get sessionTitle => 'آج کا سیشن';

  @override
  String sessionStart(String duration) {
    return '$duration کا سیشن شروع کریں';
  }

  @override
  String get sessionAgain => 'ایک اور سیشن';

  @override
  String get sessionSheetTitle => 'آپ کے پاس کتنا وقت ہے؟';

  @override
  String get sessionSheetHint =>
      'سیشن آپ کے وقت کے مطابق ڈھل جاتا ہے۔ آپ کا انتخاب اگلی بار کے لیے محفوظ رہتا ہے۔';

  @override
  String get sessionFlash => 'فوری';

  @override
  String get sessionStandard => 'معیاری';

  @override
  String get sessionFull => 'مکمل';

  @override
  String get sessionFlashHint => 'آپ کی کمزوری پر 2 یا 3 مختصر مشقیں';

  @override
  String get sessionStandardHint =>
      'آج کی مہارت کا ایک مکمل ماڈیول، پھر مختصر دہرائی';

  @override
  String get sessionFullHint =>
      'امتحان کے دن جیسے وقت کی پابندی والے ماڈیول، ساتھ میں رائٹنگ یا اسپیکنگ کا ایک ٹاسک';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مشقیں',
      one: '$count مشق',
    );
    return '$_temp0 • تقریباً $minutes منٹ';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'آپ کے پلان کے دن $day سے تیار کردہ: $skill';
  }

  @override
  String get sessionDoneTitle => 'سیشن مکمل';

  @override
  String get sessionXpPending =>
      'رائٹنگ اور اسپیکنگ کے جوابات کے XP فیڈبیک تیار ہونے پر شامل ہوں گے۔';

  @override
  String minutesShort(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String hoursShort(int hours) {
    return '$hours گھنٹہ';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'امتحان میں $days دن باقی',
      one: 'امتحان کل ہے',
      zero: 'امتحان آج ہے',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'تیز رفتار موڈ';

  @override
  String get intensiveNote =>
      'تیز رفتار موڈ: امتحان کے دن کی طرح ہر مشق وقت کی پابندی کے ساتھ۔';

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
    return 'لیول $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return 'لیول $level تک $xp XP';
  }

  @override
  String xpToTier(int xp, String tier) {
    return '«$tier» تک $xp XP';
  }

  @override
  String get goalTitle => 'آج کا ہدف';

  @override
  String get goalReached => 'آج کا ہدف پورا ہو گیا';

  @override
  String goalProgress(int xp, int goal) {
    return 'آج $xp / $goal XP';
  }

  @override
  String get tierFoundations => 'بنیادی';

  @override
  String get tierIntermediate => 'درمیانہ';

  @override
  String get tierAdvanced => 'اعلیٰ';

  @override
  String get tierExpert => 'ماہر';

  @override
  String get tierMastery => 'مکمل مہارت';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier، عبور کا درجہ $index از 5';
  }

  @override
  String get badgeFirstSteps => 'پہلے قدم';

  @override
  String get badgeFirstStepsHint => 'اپنی پہلی مشق مکمل کریں۔';

  @override
  String get badgeDiagnostic => 'نقطۂ آغاز';

  @override
  String get badgeDiagnosticHint => 'لیول ٹیسٹ مکمل کریں۔';

  @override
  String get badgeAllSkills => 'ہمہ جہت';

  @override
  String get badgeAllSkillsHint =>
      'چاروں مہارتوں میں سے ہر ایک کی کم از کم ایک بار مشق کریں۔';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مسلسل $count دن',
      one: 'مسلسل $count دن',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'مسلسل $count دن مشق کریں۔ ہفتے میں ایک دن آرام سے سلسلہ نہیں ٹوٹتا۔',
      one:
          'مسلسل $count دن مشق کریں۔ ہفتے میں ایک دن آرام سے سلسلہ نہیں ٹوٹتا۔',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'بے عیب';

  @override
  String get badgeFlawlessHint =>
      'کم از کم 5 پوائنٹس والی مشق میں تمام پوائنٹس حاصل کریں۔';

  @override
  String get badgeCoached => 'کوچ کے 10 جائزے';

  @override
  String get badgeCoachedHint =>
      'فیڈبیک کے لیے رائٹنگ یا اسپیکنگ کے 10 جوابات بھیجیں۔';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'مجموعی طور پر $xp XP حاصل کریں۔';
  }

  @override
  String get badgeAdvanced => 'اعلیٰ درجہ';

  @override
  String get badgeAdvancedHint => 'کسی ایک مہارت میں «اعلیٰ» درجے تک پہنچیں۔';

  @override
  String get badgeMastery => 'مکمل عبور';

  @override
  String get badgeMasteryHint =>
      'کسی ایک مہارت میں «مکمل مہارت» کے درجے تک پہنچیں۔';

  @override
  String badgeBand(String band) {
    return 'بینڈ $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'مجموعی اندازہ $band تک پہنچائیں۔';
  }

  @override
  String get badgeGoal => 'باقاعدہ ہفتہ';

  @override
  String get badgeGoalHint => '7 مختلف دنوں میں اپنا روزانہ ہدف پورا کریں۔';

  @override
  String get badgeEarned => 'حاصل شدہ';

  @override
  String get badgeLocked => 'ابھی حاصل نہیں ہوا';

  @override
  String get badgesTitle => 'بیجز';

  @override
  String badgesCount(int count, int total) {
    return '$total میں سے $count';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'لیول $level تک رسائی';
  }

  @override
  String get rewardLevelBody =>
      'باقاعدگی کا پھل ملتا ہے۔ مشکل مشقوں سے زیادہ XP ملتے ہیں۔';

  @override
  String rewardTierTitle(String tier) {
    return '«$tier» درجے تک رسائی';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: عبور کا ایک درجہ بلند ہوا۔';
  }

  @override
  String rewardGoalBody(int xp) {
    return 'آج $xp XP۔ اپنا سلسلہ جاری رکھنے کے لیے کل پھر آئیں۔';
  }

  @override
  String get rewardAlso => 'یہ بھی حاصل ہوا';

  @override
  String get studyHeader => 'مطالعہ';

  @override
  String get examDate => 'امتحان کی تاریخ';

  @override
  String get sessionLengthSetting => 'سیشن کا معمول کا دورانیہ';

  @override
  String reminderHint(String time) {
    return 'جن دنوں ابھی مطالعہ نہ ہوا ہو، ان دنوں $time پر ایک اطلاع۔';
  }

  @override
  String get reminderAt => 'یاد دہانی کا وقت';

  @override
  String get soundHeader => 'آواز';

  @override
  String get soundEffects => 'صوتی اثرات';

  @override
  String get soundEffectsHint =>
      'درست جوابات، مکمل ماڈیولز اور نئے لیولز کے لیے ہلکی آوازیں۔';

  @override
  String get studyMusic => 'توجہ کے لیے موسیقی';

  @override
  String get studyMusicHint =>
      'مشقوں کے دوران ہلکی لو-فائی موسیقی۔ لسننگ آڈیو کے دوران اور بولتے وقت یہ رک جاتی ہے۔';

  @override
  String get reminderChannel => 'مطالعے کی یاد دہانیاں';

  @override
  String get reminderChannelHint =>
      'آپ کے منتخب کردہ وقت پر روزانہ ایک یاد دہانی۔';

  @override
  String get reminderTitle => 'آپ کا TOEFL سیشن تیار ہے';

  @override
  String reminderBody(String duration) {
    return 'آج $duration کا سیشن، اور پیش رفت جاری۔';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اپنا $count دن کا سلسلہ قائم رکھیں: ایک مختصر سیشن کافی ہے۔',
      one: 'اپنا $count دن کا سلسلہ قائم رکھیں: ایک مختصر سیشن کافی ہے۔',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'امتحان میں $days دن باقی: آج کا سیشن تیار ہے۔',
      one: 'امتحان کل ہے: آج کا سیشن تیار ہے۔',
      zero: 'امتحان کا دن: ہلکی سی دہرائی کافی ہے۔ نیک خواہشات!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'دوبارہ خوش آمدید';

  @override
  String get diagnosticResumeBody =>
      'آپ کا لیول ٹیسٹ رکا ہوا ہے۔ آپ کے جوابات محفوظ ہیں: وہیں سے جاری رکھیں جہاں چھوڑا تھا۔';

  @override
  String diagnosticProgress(int done, int total) {
    return 'مکمل مشقیں: $done / $total';
  }

  @override
  String get diagnosticResume => 'ٹیسٹ جاری رکھیں';

  @override
  String get levelTestTitle => 'لیول ٹیسٹ';

  @override
  String get levelTestStart => 'ٹیسٹ شروع کریں';

  @override
  String minutesAbout(int minutes) {
    return 'تقریباً $minutes منٹ';
  }

  @override
  String get welcomeWhyLevel => 'چاروں مہارتوں میں سے ہر ایک میں آپ کا لیول';

  @override
  String get welcomeWhyProgram => 'آپ کے امتحان کی تاریخ کے گرد بنا پروگرام';

  @override
  String get welcomeWhyUnique =>
      'صرف آپ کے لیے چنا گیا ٹیسٹ: کوئی دو ٹیسٹ ایک جیسے نہیں';

  @override
  String get diagnosticPauseTitle => 'ٹیسٹ روک دیں؟';

  @override
  String get diagnosticPauseBody =>
      'آپ کے جوابات محفوظ ہیں۔ ٹیسٹ اسی مشق سے، انہی سوالوں کے ساتھ دوبارہ شروع ہو گا۔';

  @override
  String get diagnosticPauseStay => 'جاری رکھیں';

  @override
  String get diagnosticPauseLeave => 'روکیں';

  @override
  String get buildMyProgram => 'اپنا پروگرام تیار کریں';

  @override
  String get programFollowsAnalyses =>
      'آپ کے رائٹنگ اور اسپیکنگ کے جوابات کا ابھی تجزیہ ہو رہا ہے۔ تیار ہوتے ہی آپ کا پروگرام انہیں شامل کر لے گا۔';

  @override
  String get goalDateTitle => 'آپ کا امتحان کب ہے؟';

  @override
  String get goalDateBody =>
      'آپ کا پروگرام اس دن تک الٹی گنتی کرتا ہے: پہلے طریقہ، پھر آخری ہفتوں میں مکمل ماک ٹیسٹ۔';

  @override
  String get goalDatePick => 'تاریخ منتخب کریں';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months مہینوں میں',
      one: '1 مہینے میں',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'ابھی کوئی تاریخ نہیں';

  @override
  String get goalNoDateHint =>
      'آپ کا پروگرام ہفتہ بہ ہفتہ چلتا ہے۔ رجسٹریشن کے بعد تاریخ شامل کریں۔';

  @override
  String get goalTargetTitle => 'آپ کا ہدف کون سا اسکور ہے؟';

  @override
  String get goalTargetBody =>
      'دیکھیں کہ آپ کی یونیورسٹی یا ادارہ کتنا اسکور مانگتا ہے، پھر وہی بینڈ منتخب کریں۔';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'تقریباً $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'آج آپ کا لیول: $band';
  }

  @override
  String get goalTimeTitle => 'روزانہ کتنا وقت؟';

  @override
  String get goalTimeBody =>
      'اتنا وقت منتخب کریں جو ہر روز نبھایا جا سکے۔ ہر سیشن سے پہلے اسے بدلا بھی جا سکتا ہے۔';

  @override
  String get programCreate => 'میرا پروگرام بنائیں';

  @override
  String get programUpdate => 'میرا پروگرام اپ ڈیٹ کریں';

  @override
  String get programBuildingResults => 'آپ کے نتائج دیکھے جا رہے ہیں…';

  @override
  String get programBuildingWeeks => 'آپ کے ہفتوں کی منصوبہ بندی ہو رہی ہے…';

  @override
  String get programBuildingReady => 'آپ کا پروگرام تیار ہے';

  @override
  String get programTitle => 'میرا پروگرام';

  @override
  String get programEdit => 'اپنا ہدف بدلیں';

  @override
  String get programThisWeek => 'اس ہفتے';

  @override
  String programWeekOf(int week, int total) {
    return 'ہفتہ $week / $total';
  }

  @override
  String programFocus(String skill) {
    return 'اس ہفتے کی توجہ: $skill';
  }

  @override
  String get programUpcoming => 'اگلے ہفتے';

  @override
  String get programCountdown => 'امتحان میں باقی دن';

  @override
  String programExamOn(String date) {
    return 'امتحان کی تاریخ: $date';
  }

  @override
  String get programOpenTitle => 'آپ کا پروگرام، ہفتہ بہ ہفتہ';

  @override
  String get programOpenBody =>
      'امتحان کی تاریخ شامل کریں، پروگرام اس دن تک الٹی گنتی کرے گا۔';

  @override
  String get programTodayBand => 'آج';

  @override
  String get programGoalBand => 'ہدف';

  @override
  String programPace(String time) {
    return 'روزانہ $time۔ ہر سیشن اس دن کے پلان کے مطابق ہوتا ہے۔';
  }

  @override
  String get programAmbitious =>
      'باقی وقت کے لحاظ سے آپ کا ہدف بلند ہے۔ باقاعدہ رفتار رکھیں، یا ممکن ہو تو امتحان کی تاریخ آگے کر لیں۔';

  @override
  String get programReached =>
      'آپ کا لیول پہلے ہی ہدف تک پہنچ چکا ہے۔ پروگرام اسے برقرار رکھتا ہے اور حفاظتی گنجائش بناتا ہے۔';

  @override
  String get phaseFoundations => 'بنیادیں';

  @override
  String get phaseStrengthening => 'مضبوطی';

  @override
  String get phaseSimulation => 'ماک ٹیسٹ';

  @override
  String get phaseFinalStretch => 'آخری مرحلہ';

  @override
  String get phaseFoundationsHint =>
      'سب سے کمزور مہارتوں پر مختصر رہنمائی والی مشقیں، تاکہ طریقہ سیکھا جا سکے۔';

  @override
  String get phaseStrengtheningHint =>
      'لمبی مشقیں اور وقت کی پابندی والے سیکشن، ساتھ میں غلطیوں کا جائزہ۔';

  @override
  String get phaseSimulationHint =>
      'امتحان جیسے حالات: وقت کی پابندی والے سیکشن اور ہر ہفتے ایک مکمل ماک ٹیسٹ۔';

  @override
  String get phaseFinalStretchHint =>
      'ہلکی اور باقاعدہ مشق، تاکہ امتحان کے دن سکون اور اعتماد ساتھ ہو۔';

  @override
  String get homeWeekDone => 'اس ہفتے کا پلان مکمل ہو گیا';

  @override
  String get myGoal => 'میرا ہدف';
}
