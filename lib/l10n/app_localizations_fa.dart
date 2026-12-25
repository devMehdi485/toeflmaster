// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'خانه';

  @override
  String get navPractice => 'تمرین';

  @override
  String get navCoach => 'مربی هوشمند';

  @override
  String get navStats => 'پیشرفت';

  @override
  String get navSettings => 'تنظیمات';

  @override
  String get actionContinue => 'ادامه';

  @override
  String get actionNext => 'بعدی';

  @override
  String get actionPrevious => 'قبلی';

  @override
  String get actionSubmit => 'ارسال';

  @override
  String get actionCancel => 'لغو';

  @override
  String get actionRetry => 'تلاش دوباره';

  @override
  String get actionStart => 'شروع';

  @override
  String get actionSkip => 'رد شدن';

  @override
  String get backToDashboard => 'بازگشت به خانه';

  @override
  String get pedagogicalEstimate => 'برآورد آموزشی نمره';

  @override
  String get notOfficial => 'برآورد آموزشی • غیررسمی';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'حدود $score / 120 (مقیاس 2026)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return 'سطح $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'سطح $level/5';
  }

  @override
  String get adaptive => 'تطبیقی';

  @override
  String get quitTitle => 'از این تمرین خارج می‌شوید؟';

  @override
  String get quitBody => 'پاسخ‌هایتان ذخیره نمی‌شود.';

  @override
  String get quitLeave => 'خروج';

  @override
  String get quitStay => 'ماندن';

  @override
  String get loadError => 'محتوا بارگیری نشد.';

  @override
  String get skillReading => 'ریدینگ';

  @override
  String get skillListening => 'لیسنینگ';

  @override
  String get skillWriting => 'رایتینگ';

  @override
  String get skillSpeaking => 'اسپیکینگ';

  @override
  String get taskDescCompleteTheWords =>
      'حروف جاافتادهٔ کلمات پاراگراف را کامل کنید.';

  @override
  String get taskDescReadDailyLife =>
      'متن‌های کوتاه روزمره: اطلاعیه، پیام، برنامهٔ زمانی.';

  @override
  String get taskDescReadAcademicPassage =>
      'یک متن دانشگاهی حدود 200 کلمه‌ای، 5 پرسش.';

  @override
  String get taskDescListenChooseResponse =>
      'یک جمله را بشنوید و مناسب‌ترین پاسخ را انتخاب کنید.';

  @override
  String get taskDescListenConversation => 'یک گفتگوی کوتاه، 2 پرسش.';

  @override
  String get taskDescListenAnnouncement =>
      'یک اطلاعیهٔ دانشگاه یا کلاس، 2 پرسش.';

  @override
  String get taskDescListenAcademicTalk => 'یک سخنرانی کوتاه، 4 پرسش.';

  @override
  String get taskDescBuildSentence =>
      'کلمات را مرتب کنید تا پاسخ درست ساخته شود.';

  @override
  String get taskDescWriteEmail => 'در 7 دقیقه یک ایمیل بنویسید.';

  @override
  String get taskDescAcademicDiscussion =>
      'در 10 دقیقه در بحث کلاسی شرکت کنید.';

  @override
  String get taskDescListenAndRepeat =>
      '7 جمله را دقیقاً همان‌طور که می‌شنوید تکرار کنید.';

  @override
  String get taskDescTakeInterview =>
      'به 4 پرسش مصاحبه پاسخ دهید، هر کدام 45 ثانیه.';

  @override
  String get blockerTimeManagement => 'مدیریت زمان';

  @override
  String get blockerFluency => 'روانی';

  @override
  String get blockerArgumentation => 'استدلال';

  @override
  String get blockerOrganization => 'سازمان‌دهی';

  @override
  String get blockerVocabulary => 'واژگان';

  @override
  String get blockerGrammar => 'دستور زبان';

  @override
  String get blockerDetailComprehension => 'درک جزئیات';

  @override
  String get blockerInference => 'استنباط';

  @override
  String get blockerSocialConventions => 'لحن و ادب';

  @override
  String get blockerIntelligibility => 'وضوح تلفظ';

  @override
  String get blockerTipTimeManagement =>
      'وقت کم می‌آورید یا در پایان عجله می‌کنید. با زمان‌سنج تمرین کنید و از پرسشی که در آن گیر کرده‌اید بگذرید.';

  @override
  String get blockerTipFluency =>
      'مکث‌ها و کلمات پرکننده پاسخ‌هایتان را کوتاه می‌کنند. تمرین کنید تا پایان زمان بدون توقف صحبت کنید.';

  @override
  String get blockerTipArgumentation =>
      'موضعتان را روشن بیان کنید، سپس با یک دلیل و یک مثال مشخص از آن پشتیبانی کنید.';

  @override
  String get blockerTipOrganization =>
      'ایده‌ها را با کلمات ربط به هم وصل کنید و در هر جمله فقط یک نکتهٔ اصلی بگذارید.';

  @override
  String get blockerTipVocabulary =>
      'کلمات ناآشنا مانع درک می‌شوند. کلمات را در بافت یاد بگیرید و از مترادف‌ها استفاده کنید.';

  @override
  String get blockerTipGrammar =>
      'خطاهای دستوری دقت را پایین می‌آورند. شکل فعل‌ها، مطابقت و ترتیب کلمات را بررسی کنید.';

  @override
  String get blockerTipDetailComprehension =>
      'جزئیات مشخص را از دست می‌دهید. پیش از انتخاب، دقیقاً جمله‌ای را پیدا کنید که پاسخ در آن است.';

  @override
  String get blockerTipInference =>
      'معنای ضمنی باعث اشتباهتان می‌شود. فقط به آنچه گفته شده توجه نکنید؛ به آنچه گوینده القا می‌کند هم فکر کنید.';

  @override
  String get blockerTipSocialConventions =>
      'لحن را با خواننده هماهنگ کنید: سلام، درخواست مؤدبانه و جملهٔ پایانی.';

  @override
  String get blockerTipIntelligibility =>
      'بعضی کلمات تشخیص داده نشدند. واضح و با سرعتی یکنواخت صحبت کنید.';

  @override
  String get focusTargetedDrill => 'تمرین هدفمند';

  @override
  String get focusGuidedPractice => 'تمرین راهنمایی‌شده';

  @override
  String get focusCoachTask => 'تکلیف با ارزیابی مربی هوشمند';

  @override
  String get focusTimedSection => 'بخش زمان‌دار';

  @override
  String get focusReview => 'مرور هفتگی';

  @override
  String hello(String name) {
    return 'سلام، $name';
  }

  @override
  String get helloNoName => 'سلام';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روز',
      one: '$count روز',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روز تمرین پیاپی',
      one: '$count روز تمرین پیاپی',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'برآورد دوگانه';

  @override
  String get noScoreYet =>
      'آزمون تعیین سطح را بدهید تا اولین برآورد نمره‌تان را ببینید.';

  @override
  String get notAssessed => 'ارزیابی نشده';

  @override
  String get markDayDone => 'علامت‌گذاری به‌عنوان انجام‌شده';

  @override
  String get practiceTitle => 'تمرین مهارت‌ها';

  @override
  String get practiceForYou => 'پیشنهاد برای شما';

  @override
  String get modeGuided => 'تمرین راهنمایی‌شده';

  @override
  String get modeTimed => 'بخش زمان‌دار';

  @override
  String get guidedHelp => 'راهنما، متن فایل صوتی و توضیح پس از هر پاسخ.';

  @override
  String get timedHelp =>
      'زمان‌بندی رسمی. ریدینگ و لیسنینگ بین ماژول 1 و ماژول 2 سخت‌تر یا آسان‌تر می‌شوند.';

  @override
  String startSection(String skill) {
    return 'شروع بخش $skill';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'حدود $minutes دقیقه • $items تکلیف';
  }

  @override
  String get coachBadge => 'مربی هوشمند';

  @override
  String questionOf(int current, int total) {
    return 'پرسش $current از $total';
  }

  @override
  String get showHint => 'نمایش راهنما';

  @override
  String get hint => 'راهنما';

  @override
  String get answerCorrect => 'درست';

  @override
  String get answerIncorrect => 'نه کاملاً';

  @override
  String get explanation => 'توضیح';

  @override
  String blockerLabel(String blocker) {
    return 'نقطهٔ ضعف: $blocker';
  }

  @override
  String get checkAnswer => 'بررسی';

  @override
  String get seeResults => 'مشاهدهٔ نتایج';

  @override
  String get timeLeft => 'زمان باقی‌مانده';

  @override
  String get completeWordsInstruction =>
      'حروف جاافتاده را کامل کنید تا متن تمام شود.';

  @override
  String gapSemantics(String start) {
    return 'حروف جاافتاده پس از $start';
  }

  @override
  String get playAudio => 'پخش';

  @override
  String get pauseAudio => 'توقف';

  @override
  String get replayAudio => 'پخش دوباره';

  @override
  String get listenOnce => 'حالت زمان‌دار: فایل صوتی فقط یک بار پخش می‌شود.';

  @override
  String speedLabel(String value) {
    return 'سرعت ${value}x';
  }

  @override
  String get viewTranscript => 'نمایش متن (حالت راهنمایی‌شده)';

  @override
  String get hideTranscript => 'پنهان کردن متن';

  @override
  String get listenFirst =>
      'اول فایل صوتی را گوش دهید، بعد به پرسش‌ها پاسخ دهید.';

  @override
  String get nowPlaying => 'در حال پخش…';

  @override
  String get audioDone => 'پخش تمام شد';

  @override
  String get ttsUnavailable =>
      'فایل صوتی پخش نشد. موتور تبدیل متن به گفتار را در تنظیمات گوشی بررسی کنید.';

  @override
  String get buildSentenceInstruction =>
      'برای کامل کردن پاسخ، به ترتیب روی کلمات بزنید. یکی از کلمات استفاده نمی‌شود.';

  @override
  String get clearAnswer => 'پاک کردن';

  @override
  String itemOf(int current, int total) {
    return 'مورد $current از $total';
  }

  @override
  String get yourAnswer => 'پاسخ شما';

  @override
  String get correctAnswer => 'پاسخ درست';

  @override
  String get noAnswer => 'بدون پاسخ';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کلمه',
      one: '$count کلمه',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words کلمه';
  }

  @override
  String get draftSaved => 'پیش‌نویس روی گوشی ذخیره شد';

  @override
  String get submitToCoach => 'ارسال برای تحلیل مربی هوشمند';

  @override
  String get emailTo => 'به';

  @override
  String get emailSubject => 'موضوع';

  @override
  String get inYourEmail => 'در ایمیل شما:';

  @override
  String get writeHere => 'نوشتن را شروع کنید…';

  @override
  String get professorQuestion => 'پرسش استاد';

  @override
  String get classmates => 'هم‌کلاسی‌ها';

  @override
  String get submitEmptyTitle => 'پاسخ کوتاه ارسال شود؟';

  @override
  String get submitEmptyBody =>
      'پاسخ شما از طول پیشنهادی کوتاه‌تر است. پاسخ‌های کوتاه نمرهٔ کمتری می‌گیرند.';

  @override
  String get repeatInstruction =>
      'هر جمله را گوش دهید و دقیقاً همان‌طور که شنیدید تکرار کنید.';

  @override
  String sentenceOf(int current, int total) {
    return 'جملهٔ $current از $total';
  }

  @override
  String get listenNow => 'گوش دهید…';

  @override
  String get recordingTapToFinish => 'در حال ضبط… برای پایان ضربه بزنید';

  @override
  String get sttReady => 'تشخیص گفتار روی گوشی آماده است';

  @override
  String get sttUnavailable =>
      'تشخیص گفتار در دسترس نیست. اجازهٔ استفاده از میکروفون را بدهید و بستهٔ صوتی آفلاین انگلیسی را نصب کنید.';

  @override
  String get weHeard => 'آنچه شنیدیم';

  @override
  String get missingWords => 'کلمات جاافتاده';

  @override
  String get nothingHeard => 'چیزی شنیده نشد.';

  @override
  String get interviewInstruction =>
      'به هر پرسش تا جای ممکن کامل پاسخ دهید. برای هر پرسش 45 ثانیه وقت دارید.';

  @override
  String get getReady => 'آماده شوید…';

  @override
  String repeatScore(String score) {
    return 'نمره $score / 5';
  }

  @override
  String get modelAnswer => 'پاسخ نمونه';

  @override
  String get resultsTitle => 'نتایج';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'نمرهٔ برآوردی';

  @override
  String levelUp(int level) {
    return 'ارتقای سطح: تمرین‌های بعدی در سطح $level هستند.';
  }

  @override
  String levelDown(int level) {
    return 'برای تثبیت پایه، تمرین‌های بعدی در سطح $level هستند.';
  }

  @override
  String levelSame(int level) {
    return 'تمرین‌های بعدی هم در سطح $level هستند.';
  }

  @override
  String get reviewAnswers => 'مرور پاسخ‌ها';

  @override
  String get practiseAgain => 'تمرین دوباره';

  @override
  String get allCorrect => 'همهٔ پاسخ‌ها درست بود.';

  @override
  String get feedbackTitle => 'بازخورد مربی هوشمند';

  @override
  String get onDeviceBadge => 'بستهٔ تحلیل آفلاین';

  @override
  String get rulesBadge => 'ارزیابی قاعده‌محور';

  @override
  String taskScore(String score) {
    return 'نمرهٔ تکلیف $score / 5';
  }

  @override
  String get whatWentWell => 'نقاط قوت';

  @override
  String get priorityImprovements => 'بهبودهای اولویت‌دار';

  @override
  String get modelReformulation => 'بازنویسی نمونه';

  @override
  String get copy => 'کپی';

  @override
  String get copied => 'کپی شد';

  @override
  String get addToPlan => 'افزودن به برنامهٔ من';

  @override
  String get addedToPlan =>
      'برنامهٔ شما اکنون روی همین اولویت‌ها تمرکز می‌کند.';

  @override
  String get feedbackLanguageNote =>
      'پاسخ نمونه به انگلیسی، یعنی زبان آزمون، باقی می‌ماند.';

  @override
  String get coachTitle => 'مربی هوشمند';

  @override
  String get coachIntro =>
      'بازخورد رایتینگ و اسپیکینگ شما بر اساس معیارهای TOEFL: نقاط قوت، 2 تا 3 اولویت و یک پاسخ نمونه.';

  @override
  String get modelReady => 'دانلود شده، آمادهٔ استفاده';

  @override
  String get modelNotInstalled => 'دانلود نشده';

  @override
  String modelDownloading(int percent) {
    return 'در حال دانلود… $percent%';
  }

  @override
  String get modelErrorWifi =>
      'برای دانلود به Wi-Fi وصل شوید یا گزینهٔ «فقط Wi-Fi» را خاموش کنید.';

  @override
  String get modelErrorFailed =>
      'دانلود ناموفق بود. اتصال را بررسی کنید و دوباره تلاش کنید.';

  @override
  String get modelErrorDevice =>
      'این گوشی نمی‌تواند بستهٔ تحلیل آفلاین را اجرا کند. پاسخ‌هایتان با ارزیابی قاعده‌محور بررسی می‌شود.';

  @override
  String get usingRules =>
      'تا آماده شدن بسته، پاسخ‌هایتان با ارزیابی قاعده‌محور بررسی می‌شود.';

  @override
  String get coachedTasks => 'تکالیف ارزیابی‌شده';

  @override
  String get recurringBlockers => 'نقاط ضعف تکراری';

  @override
  String get noBlockers => 'هنوز نقطهٔ ضعفی پیدا نشده است.';

  @override
  String get recentFeedback => 'بازخوردهای اخیر';

  @override
  String get noFeedback =>
      'یک تکلیف رایتینگ یا اسپیکینگ ارسال کنید تا اولین بازخوردتان را بگیرید.';

  @override
  String get downloadModel => 'دانلود بسته';

  @override
  String get welcomeTitle => 'سطح TOEFL خود را بشناسید';

  @override
  String get welcomeBody =>
      'یک بار آزمون تعیین سطح را بدهید: چهار مهارت را می‌سنجد و برنامه‌ای مخصوص شما تا روز آزمون می‌سازد.';

  @override
  String get yourName => 'نام شما';

  @override
  String get diagnosticCardBody =>
      'ریدینگ، لیسنینگ، رایتینگ و اسپیکینگ با قالب TOEFL iBT سال 2026.';

  @override
  String partOf(int current, int total) {
    return 'بخش $current از $total';
  }

  @override
  String get diagnosticSaving => 'در حال محاسبهٔ نقطهٔ شروع شما…';

  @override
  String get baselineTitle => 'نقطهٔ شروع شما';

  @override
  String get diagnosticComplete => 'آزمون تعیین سطح تمام شد';

  @override
  String get priorityBlocker => 'مهم‌ترین نقطهٔ ضعف';

  @override
  String get startingLevels => 'سطح‌های شروع تمرین تطبیقی تعیین شد.';

  @override
  String get statsTitle => 'پیشرفت';

  @override
  String get scoreEvolution => 'روند نمره';

  @override
  String get last30Days => '30 روز اخیر';

  @override
  String get notEnoughData =>
      'پس از چند جلسه تمرین، نمودار شما نمایش داده می‌شود.';

  @override
  String get skillMastery => 'تسلط بر مهارت‌ها';

  @override
  String get recentSessions => 'جلسه‌های اخیر';

  @override
  String get showMore => 'نمایش بیشتر';

  @override
  String get noSessions => 'هنوز جلسه‌ای ثبت نشده است.';

  @override
  String get today => 'امروز';

  @override
  String get yesterday => 'دیروز';

  @override
  String targetBand(String band) {
    return 'هدف $band';
  }

  @override
  String chartSemantics(String band) {
    return 'نمرهٔ کل در 30 روز اخیر، آخرین نمره $band';
  }

  @override
  String get settingsTitle => 'تنظیمات';

  @override
  String get offlineCoach => 'بستهٔ تحلیل آفلاین';

  @override
  String get packStandardHint =>
      'بهترین بازخورد. برای گوشی‌هایی با 8 GB رم یا بیشتر.';

  @override
  String get packCompactHint => 'بسته‌ای سبک‌تر برای گوشی‌هایی با حافظهٔ کمتر.';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'دانلود فقط با Wi-Fi';

  @override
  String get verifyModel => 'بررسی';

  @override
  String get removeModel => 'حذف';

  @override
  String get removeModelConfirm =>
      'بسته از این گوشی حذف شود؟ بعداً می‌توانید دوباره دانلودش کنید.';

  @override
  String get preferences => 'ترجیحات';

  @override
  String get language => 'زبان';

  @override
  String get languageSystem => 'زبان سیستم';

  @override
  String get displayName => 'نام';

  @override
  String get reminderTime => 'یادآور روزانهٔ تمرین';

  @override
  String get explanationsInEnglish => 'نمایش توضیحات به انگلیسی';

  @override
  String get explanationsInEnglishHint =>
      'راهنماها، توضیحات و بازخورد مربی به‌جای زبان برنامه به انگلیسی نمایش داده می‌شوند. آزمون همیشه انگلیسی است.';

  @override
  String get ruleFallback => 'ارزیابی پشتیبان قاعده‌محور';

  @override
  String get ruleFallbackHint =>
      'وقتی مدل در دسترس نیست، پاسخ‌ها را با معیارهای ارزیابی بررسی می‌کند.';

  @override
  String get about => 'دربارهٔ برنامه';

  @override
  String versionLabel(String version) {
    return 'نسخهٔ $version';
  }

  @override
  String get trademark =>
      'TOEFL و TOEFL iBT علائم تجاری ثبت‌شدهٔ ETS هستند. TOEFL MASTER یک برنامهٔ آموزشی مستقل است و مورد تأیید یا حمایت ETS نیست.';

  @override
  String get estimateDisclaimer =>
      'نمره‌ها برآوردهای آموزشی هستند، نه نمره‌های رسمی TOEFL.';

  @override
  String get retakeDiagnostic => 'انجام دوبارهٔ آزمون تعیین سطح';

  @override
  String get resetProgress => 'بازنشانی پیشرفت';

  @override
  String get resetConfirm => 'همهٔ جلسه‌ها، سطح‌ها و برنامهٔ شما حذف شوند؟';

  @override
  String get resetAction => 'بازنشانی';

  @override
  String moduleLabel(int module) {
    return 'ماژول $module';
  }

  @override
  String get adaptiveEasier => 'تطبیقی: آسان‌تر';

  @override
  String get adaptiveHarder => 'تطبیقی: سخت‌تر';

  @override
  String get adaptiveSame => 'تطبیقی: همان سطح';

  @override
  String moduleComplete(int module) {
    return 'ماژول $module تمام شد';
  }

  @override
  String get module2Intro =>
      'ماژول 2 بر اساس عملکرد شما در ماژول 1 تنظیم می‌شود.';

  @override
  String get sectionComplete => 'بخش تمام شد';

  @override
  String sectionBand(String skill) {
    return 'بخش $skill';
  }

  @override
  String get showTable => 'نمایش جدول داده‌ها';

  @override
  String get showChart => 'نمایش نمودار';

  @override
  String get progressHeader => 'پیشرفت';

  @override
  String get modelChoiceLabel => 'نسخهٔ بسته';

  @override
  String get nameNotSet => 'تنظیم نشده';

  @override
  String get actionSave => 'ذخیره';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'مربی شخصی شما برای TOEFL iBT';

  @override
  String get loginTitle => 'خوش آمدید';

  @override
  String get loginBody =>
      'برای شروع با حساب Google وارد شوید. پیشرفت و برنامهٔ شما ایمن ذخیره می‌شود و روی هر گوشی همراهتان است.';

  @override
  String get loginBenefitSync =>
      'پیشرفت ذخیره می‌شود و بین گوشی‌هایتان همگام می‌شود';

  @override
  String get loginBenefitPlan => 'برنامه‌ای مخصوص شما، تا روز آزمون';

  @override
  String get loginBenefitAlerts =>
      'اطلاع‌رسانی فوری هنگام رسیدن تمرین‌ها و درس‌های تازه';

  @override
  String get loginOffline =>
      'به اینترنت وصل نیستید. ورود به اینترنت نیاز دارد؛ پس از آن برنامه آفلاین هم کار می‌کند.';

  @override
  String get sessionExpired =>
      'نشست شما منقضی شد. دوباره وارد شوید: پیشرفت شما روی این گوشی حفظ می‌شود.';

  @override
  String get accountHeader => 'حساب و همگام‌سازی';

  @override
  String get signInGoogle => 'ادامه با Google';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'ورود انجام نشد: $reason';
  }

  @override
  String get syncNow => 'همگام‌سازی اکنون';

  @override
  String syncLast(String time) {
    return 'آخرین همگام‌سازی: $time';
  }

  @override
  String get syncNever => 'هنوز همگام‌سازی نشده';

  @override
  String get syncRunning => 'در حال همگام‌سازی…';

  @override
  String get syncOffline =>
      'آفلاین هستید. جلسه‌هایتان روی این گوشی ذخیره شده و بعداً همگام می‌شوند.';

  @override
  String get syncFailed =>
      'همگام‌سازی انجام نشد. به‌طور خودکار دوباره تلاش می‌شود.';

  @override
  String get signOut => 'خروج از حساب';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count نتیجه هنوز به سرور ارسال نشده‌اند. اگر اکنون خارج شوید، از این گوشی حذف می‌شوند.',
      one:
          '$count نتیجه هنوز به سرور ارسال نشده است. اگر اکنون خارج شوید، از این گوشی حذف می‌شود.',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'خروج در هر صورت';

  @override
  String get deleteAccount => 'حذف حساب من';

  @override
  String get deleteAccountConfirm =>
      'حساب شما و همهٔ پیشرفت روی سرور حذف شود؟ این کار برگشت‌پذیر نیست.';

  @override
  String get deleteAccountFailed =>
      'حساب حذف نشد. اتصال را بررسی کنید و دوباره تلاش کنید.';

  @override
  String get resetNeedsNetwork =>
      'برای بازنشانی پیشرفت حساب به اینترنت وصل شوید.';

  @override
  String get notificationsTitle => 'اعلان‌ها';

  @override
  String get notificationsEmpty =>
      'هنوز اعلانی ندارید. درس‌ها و تمرین‌های تازه اینجا نمایش داده می‌شوند.';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'اعلان‌ها، $count خوانده‌نشده',
      one: 'اعلان‌ها، $count خوانده‌نشده',
      zero: 'اعلان‌ها',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'باز کردن';

  @override
  String get newContentTitle => 'محتوای تازه رسید';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مورد تازه آماده است.',
      one: '$count مورد تازه آماده است.',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'درس‌ها';

  @override
  String get coursesEmpty =>
      'هنوز درسی نیست. هنگام اتصال به اینترنت خودکار دانلود می‌شوند.';

  @override
  String get coursesEntry => 'درس‌ها و روش‌ها';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count درس، قابل خواندن به‌صورت آفلاین',
      one: '$count درس، قابل خواندن به‌صورت آفلاین',
      zero: 'هنگام اتصال دانلود می‌شوند',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'موضع روشن';

  @override
  String get fbClearPositionBody =>
      'از همان ابتدا موضعتان را گفتید، پس دنبال کردن پست آسان است.';

  @override
  String get fbJoinDiscussionTitle => 'در بحث شرکت کردید';

  @override
  String get fbJoinDiscussionBody =>
      'اشاره به پست یک هم‌کلاسی نشان می‌دهد که واقعاً وارد گفتگو شده‌اید.';

  @override
  String get fbConcreteSupportTitle => 'پشتوانهٔ مشخص';

  @override
  String get fbConcreteSupportBody =>
      'مثال‌ها یا جزئیات شما استدلال را قانع‌کننده می‌کنند.';

  @override
  String get fbEveryPointCoveredTitle => 'همهٔ نکات پوشش داده شد';

  @override
  String get fbEveryPointCoveredBody =>
      'ایمیل شما به همهٔ خواسته‌های تکلیف پاسخ می‌دهد.';

  @override
  String get fbPoliteRequestsTitle => 'درخواست‌های مؤدبانه';

  @override
  String get fbPoliteRequestsBody =>
      'عبارت‌هایی مثل «Could you…‎» لحن را برای خواننده مناسب نگه می‌دارند.';

  @override
  String get fbLinkedIdeasTitle => 'ایده‌های پیوسته';

  @override
  String get fbLinkedIdeasBody =>
      'جمله‌ها را با کلمات ربط گوناگون به هم وصل کردید.';

  @override
  String get fbWellDevelopedTitle => 'پرورش خوب';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words کلمه',
      one: '$words کلمه',
    );
    return 'با $_temp0 از حداقل این تکلیف فراتر رفتید.';
  }

  @override
  String get fbCompletedTaskTitle => 'تکلیف را تمام کردید';

  @override
  String get fbCompletedTaskBody =>
      'نوشتن پاسخ کامل زیر فشار زمان قدم اول است. حالا آن را قوی‌تر کنید.';

  @override
  String get fbCoverBulletsTitle => 'به همهٔ موارد پاسخ دهید';

  @override
  String get fbCoverBulletsBody =>
      'ارزیاب‌ها بررسی می‌کنند که ایمیل هر سه خواسته را انجام داده باشد. برای هر مورد دست‌کم یک جمله بنویسید.';

  @override
  String get fbOpenGreetingTitle => 'با سلام شروع کنید';

  @override
  String get fbOpenGreetingBody =>
      'با «Dear…‎» یا «Hi…‎» شروع کنید و بعد نام یا عنوان خواننده را بنویسید.';

  @override
  String get fbCloseEmailTitle => 'ایمیل را درست تمام کنید';

  @override
  String get fbCloseEmailBody =>
      'با جمله‌ای مثل «Thank you for your help. Best regards,‎» و نام خودتان تمام کنید.';

  @override
  String get fbOpinionFirstTitle => 'اول نظرتان را بگویید';

  @override
  String get fbOpinionFirstBody =>
      'با جمله‌ای شروع کنید که به پرسش استاد پاسخ می‌دهد، مثلاً «I believe…‎».';

  @override
  String get fbAddExampleTitle => 'یک مثال مشخص اضافه کنید';

  @override
  String get fbAddExampleBody =>
      'دلیل اصلی‌تان را با یک نمونهٔ مشخص که با «For example» شروع می‌شود پشتیبانی کنید.';

  @override
  String get fbRespondClassmateTitle => 'به یک هم‌کلاسی پاسخ دهید';

  @override
  String fbRespondClassmateBody(String name) {
    return 'به ایدهٔ $name اشاره کنید، سپس موافقت کنید یا توضیح دهید چرا نظر دیگری دارید.';
  }

  @override
  String get fbDevelopAnswerTitle => 'پاسخ را گسترش دهید';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words کلمه',
      one: '$words کلمه',
    );
    return 'دست‌کم $_temp0 بنویسید: دلیلی اضافه کنید و توضیح دهید چرا مهم است.';
  }

  @override
  String get fbVaryTransitionsTitle => 'کلمات ربط را تنوع دهید';

  @override
  String fbVaryTransitionsBody(String word) {
    return '«$word» را تکرار کردید. «In addition»، «Consequently» یا «As a result» را هم به کار ببرید.';
  }

  @override
  String get fbCapitalizationTitle => 'حروف بزرگ را بررسی کنید';

  @override
  String get fbCapitalizationBody =>
      'هر جمله را با حرف بزرگ شروع کنید و «I» را همیشه بزرگ بنویسید.';

  @override
  String get fbBroadenVocabularyTitle => 'دامنهٔ واژگان را گسترش دهید';

  @override
  String get fbBroadenVocabularyBody =>
      'چند کلمه بارها تکرار شده‌اند. با مترادف‌ها گسترهٔ واژگانتان را نشان دهید.';

  @override
  String get fbConversationalPaceTitle => 'سرعت گفتگویی';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm کلمه',
      one: '$wpm کلمه',
    );
    return 'حدود $_temp0 در دقیقه: طبیعی و قابل‌فهم.';
  }

  @override
  String get fbPersonalExamplesTitle => 'مثال‌های شخصی';

  @override
  String get fbPersonalExamplesBody =>
      'همان‌طور که مصاحبه می‌خواهد، پاسخ‌هایتان را با تجربهٔ خودتان پشتیبانی کردید.';

  @override
  String get fbClearOpinionsTitle => 'نظرهای روشن';

  @override
  String get fbClearOpinionsBody =>
      'وقتی نظرتان پرسیده شد، پیش از توضیح، آن را روشن بیان کردید.';

  @override
  String get fbFewHesitationsTitle => 'تردید کم';

  @override
  String get fbFewHesitationsBody =>
      'کلمات پرکننده‌ای مثل «um» کم بودند و مانع فهم معنا نشدند.';

  @override
  String get fbAnsweredEveryTitle => 'به همهٔ پرسش‌ها پاسخ دادید';

  @override
  String get fbAnsweredEveryBody =>
      'ادامه دادن گفتگو زیر فشار زمان مهارتی کلیدی است. هر روز با صدای بلند تمرین کنید.';

  @override
  String get fbUseFullTimeTitle => 'از همهٔ 45 ثانیه استفاده کنید';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds ثانیه',
      one: '$seconds ثانیه',
    );
    return 'برای هر پرسش حدود $_temp0 صحبت کردید. به هر پاسخ یک دلیل و یک مثال اضافه کنید.';
  }

  @override
  String get fbBuildFluencyTitle => 'روانی را تقویت کنید';

  @override
  String get fbBuildFluencyBody =>
      'سرعت صحبتتان کند بود. جمله‌های آغازینی مثل «The main reason is…‎» را آن‌قدر تمرین کنید تا خودبه‌خود بیایند.';

  @override
  String get fbReduceFillersTitle => 'کلمات پرکننده را کم کنید';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کلمهٔ پرکننده',
      one: '$count کلمهٔ پرکننده',
    );
    return '$_temp0 شمردیم. یک مکث کوتاه از «um» مطمئن‌تر به نظر می‌رسد.';
  }

  @override
  String get fbGiveExamplesTitle => 'مثال بزنید';

  @override
  String get fbGiveExamplesBody =>
      'پرسش‌های اول دربارهٔ تجربهٔ شماست: هر بار یک لحظهٔ مشخص را توصیف کنید.';

  @override
  String get fbLinkIdeasTitle => 'ایده‌ها را به هم وصل کنید';

  @override
  String get fbLinkIdeasBody =>
      'بین جمله‌ها از کلمات ربطی مثل «because»، «for example» و «on the other hand» استفاده کنید.';

  @override
  String get fbFirstAttemptTitle => 'اولین تلاش';

  @override
  String get fbFirstAttemptBody =>
      'این بار تقریباً چیزی برای ارزیابی نبود. دوباره امتحان کنید و تا جای ممکن بنویسید یا صحبت کنید.';

  @override
  String get fbFullAnswerTitle => 'پاسخ کامل بدهید';

  @override
  String get fbFullAnswerBody =>
      'پاسخ خالی یا خیلی کوتاه نمرهٔ 0 می‌گیرد. با یک جمله که به پرسش پاسخ می‌دهد شروع کنید.';

  @override
  String get fbUseModelTitle => 'از پاسخ نمونه استفاده کنید';

  @override
  String get fbUseModelBody =>
      'بازنویسی زیر را بلند بخوانید، سپس تکلیف را با کلمات خودتان دوباره انجام دهید.';

  @override
  String get fbVaryStructureTitle => 'ساختار جمله‌ها را تنوع دهید';

  @override
  String get fbVaryStructureBody =>
      'جمله‌های کوتاه را با جمله‌های بلندتری که «although»، «which» یا «because» دارند ترکیب کنید.';

  @override
  String get fbPreciseWordsTitle => 'کلمات دقیق‌تر';

  @override
  String get fbPreciseWordsBody =>
      'کلمات کلی مثل «good» یا «things» را با واژه‌های دقیق‌تر جایگزین کنید.';

  @override
  String get criterionElaboration => 'پرورش ایده';

  @override
  String get criterionLanguageRange => 'گسترهٔ زبانی';

  @override
  String get criterionAccuracy => 'دقت';

  @override
  String get criterionSocialConventions => 'آداب اجتماعی';

  @override
  String get criterionPaceFluency => 'سرعت و روانی';

  @override
  String get analysisTitle => 'تحلیل پاسخ';

  @override
  String get analysisStepPrepare => 'آماده‌سازی پاسخ شما';

  @override
  String get analysisStepSend => 'ارسال پاسخ شما';

  @override
  String get analysisStepAnalyse => 'بررسی دستور زبان و ساختار';

  @override
  String get analysisStepAnalyseDevice =>
      'بررسی دستور زبان و ساختار روی این گوشی';

  @override
  String get analysisStepPlan => 'به‌روزرسانی برنامهٔ شما';

  @override
  String get analysisStepSave => 'ذخیرهٔ نتیجهٔ شما';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: '$ahead پاسخ پیش از پاسخ شما در صف است.',
      one: '1 پاسخ پیش از پاسخ شما در صف است.',
      zero: 'نوبت بعدی با پاسخ شماست.',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'اتصال برقرار نیست. به‌محض اینکه دوباره آنلاین شوید، تحلیل شروع می‌شود.';

  @override
  String get analysisFailedBody =>
      'تحلیل کامل نشد. دوباره تلاش کنید یا از برآورد فوری استفاده کنید.';

  @override
  String get analysisCancelled => 'تحلیل لغو شد. این پاسخ ذخیره نشد.';

  @override
  String get analysisReadyTitle => 'بازخورد شما آماده است';

  @override
  String analysisReadyBody(String task) {
    return 'تکلیف $task: نمره و اصلاحات خود را ببینید.';
  }

  @override
  String get analysisCancelTitle => 'این تحلیل لغو شود؟';

  @override
  String get analysisCancelBody =>
      'این پاسخ نه نمره می‌گیرد و نه در سابقهٔ شما ذخیره می‌شود.';

  @override
  String get analysisKeep => 'ادامهٔ تحلیل';

  @override
  String get analysisCancel => 'لغو تحلیل';

  @override
  String get analysisUseEstimate => 'استفاده از برآورد فوری';

  @override
  String get analysisOpenFeedback => 'دیدن بازخورد';

  @override
  String get analysisBackground => 'ادامه در پس‌زمینه';

  @override
  String get analysisLimitReached =>
      'تحلیل‌های امروز روی سرور را استفاده کرده‌اید. به همین دلیل این پاسخ روی همین گوشی ارزیابی می‌شود.';

  @override
  String get analysisBackgroundHint =>
      'می‌توانید از این صفحه خارج شوید و به تمرین ادامه دهید. به‌محض آماده شدن بازخورد، به شما خبر می‌دهیم.';

  @override
  String get analysisNotFound => 'این تحلیل دیگر در دسترس نیست.';

  @override
  String get analysisStripWaiting => 'تحلیل در انتظار اتصال';

  @override
  String get analysingShort => 'در حال تحلیل…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'در حال تحلیل $count پاسخ',
      one: 'در حال تحلیل پاسخ شما',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      'برآورد کلی شما پس از تحلیل پاسخ‌های رایتینگ و اسپیکینگ نمایش داده می‌شود. می‌توانید از این صفحه خارج شوید؛ به شما خبر می‌دهیم.';

  @override
  String get sectionPendingBody =>
      'نمرهٔ این بخش پس از تحلیل پاسخ‌هایتان نمایش داده می‌شود. می‌توانید از این صفحه خارج شوید؛ به شما خبر می‌دهیم.';

  @override
  String get engineBadge => 'موتور تحلیل آموزشی';

  @override
  String get engineNote =>
      'پاسخ‌های رایتینگ و متن پیاده‌شدهٔ پاسخ‌های اسپیکینگ شما به سرور ما ارسال می‌شود و موتور تحلیل آموزشی آن‌ها را ارزیابی می‌کند. صدای شما هرگز ارسال نمی‌شود. بدون اتصال، اگر بستهٔ تحلیل آفلاین دانلود شده باشد، ارزیابی را بر عهده می‌گیرد؛ در غیر این صورت تحلیل منتظر می‌ماند تا دوباره آنلاین شوید.';

  @override
  String get signingIn => 'در حال ورود…';

  @override
  String get micStarting => 'در حال روشن کردن میکروفون…';

  @override
  String get sessionTitle => 'جلسهٔ امروز';

  @override
  String sessionStart(String duration) {
    return 'شروع جلسهٔ $duration';
  }

  @override
  String get sessionAgain => 'یک جلسهٔ دیگر';

  @override
  String get sessionSheetTitle => 'چقدر وقت دارید؟';

  @override
  String get sessionSheetHint =>
      'جلسه با وقت شما تنظیم می‌شود. انتخابتان برای دفعهٔ بعد ذخیره می‌شود.';

  @override
  String get sessionFlash => 'سریع';

  @override
  String get sessionStandard => 'استاندارد';

  @override
  String get sessionFull => 'کامل';

  @override
  String get sessionFlashHint => '2 یا 3 تمرین کوتاه روی نقطه‌ضعف شما';

  @override
  String get sessionStandardHint =>
      'یک واحد کامل از مهارت امروز، بعد یک مرور سریع';

  @override
  String get sessionFullHint =>
      'واحدهای زمان‌دار مثل روز آزمون، همراه با یک تکلیف رایتینگ یا اسپیکینگ';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تمرین',
      one: '$count تمرین',
    );
    return '$_temp0 • حدود $minutes دقیقه';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'بر اساس روز $day برنامهٔ شما: $skill';
  }

  @override
  String get sessionDoneTitle => 'جلسه تمام شد';

  @override
  String get sessionXpPending =>
      'XP پاسخ‌های رایتینگ و اسپیکینگ شما وقتی بازخوردشان آماده شد اضافه می‌شود.';

  @override
  String minutesShort(int minutes) {
    return '$minutes دقیقه';
  }

  @override
  String hoursShort(int hours) {
    return '$hours ساعت';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days روز تا آزمون',
      one: 'آزمون فرداست',
      zero: 'آزمون امروز است',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'حالت فشرده';

  @override
  String get intensiveNote =>
      'حالت فشرده: همهٔ تمرین‌ها مثل روز آزمون زمان‌دار هستند.';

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
    return 'سطح $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return '$xp XP تا سطح $level';
  }

  @override
  String xpToTier(int xp, String tier) {
    return '$xp XP تا «$tier»';
  }

  @override
  String get goalTitle => 'هدف امروز';

  @override
  String get goalReached => 'به هدف امروز رسیدید';

  @override
  String goalProgress(int xp, int goal) {
    return '$xp / $goal XP امروز';
  }

  @override
  String get tierFoundations => 'پایه';

  @override
  String get tierIntermediate => 'متوسط';

  @override
  String get tierAdvanced => 'پیشرفته';

  @override
  String get tierExpert => 'خبره';

  @override
  String get tierMastery => 'تسلط';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier، مرحلهٔ تسلط $index از 5';
  }

  @override
  String get badgeFirstSteps => 'قدم‌های اول';

  @override
  String get badgeFirstStepsHint => 'اولین تمرینتان را تمام کنید.';

  @override
  String get badgeDiagnostic => 'نقطهٔ شروع';

  @override
  String get badgeDiagnosticHint => 'آزمون تعیین سطح را کامل کنید.';

  @override
  String get badgeAllSkills => 'همه‌فن‌حریف';

  @override
  String get badgeAllSkillsHint =>
      'هر یک از چهار مهارت را دست‌کم یک بار تمرین کنید.';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count روز پیاپی',
      one: '$count روز پیاپی',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count روز پیاپی تمرین کنید. یک روز استراحت در هفته رشته را قطع نمی‌کند.',
      one:
          '$count روز پیاپی تمرین کنید. یک روز استراحت در هفته رشته را قطع نمی‌کند.',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'بدون خطا';

  @override
  String get badgeFlawlessHint =>
      'در تمرینی با دست‌کم 5 امتیاز، همهٔ امتیازها را بگیرید.';

  @override
  String get badgeCoached => '10 بازخورد مربی';

  @override
  String get badgeCoachedHint =>
      '10 پاسخ رایتینگ یا اسپیکینگ برای بازخورد بفرستید.';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'در مجموع $xp XP به دست آورید.';
  }

  @override
  String get badgeAdvanced => 'مرحلهٔ پیشرفته';

  @override
  String get badgeAdvancedHint => 'در یک مهارت به مرحلهٔ «پیشرفته» برسید.';

  @override
  String get badgeMastery => 'تسلط کامل';

  @override
  String get badgeMasteryHint => 'در یک مهارت به مرحلهٔ «تسلط» برسید.';

  @override
  String badgeBand(String band) {
    return 'نمرهٔ $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'به برآورد کلی $band برسید.';
  }

  @override
  String get badgeGoal => 'هفتهٔ منظم';

  @override
  String get badgeGoalHint => 'در 7 روز مختلف به هدف روزانه برسید.';

  @override
  String get badgeEarned => 'کسب شده';

  @override
  String get badgeLocked => 'هنوز کسب نشده';

  @override
  String get badgesTitle => 'نشان‌ها';

  @override
  String badgesCount(int count, int total) {
    return '$count از $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'به سطح $level رسیدید';
  }

  @override
  String get rewardLevelBody =>
      'استمرار نتیجه می‌دهد. تمرین‌های سخت‌تر XP بیشتری دارند.';

  @override
  String rewardTierTitle(String tier) {
    return 'به مرحلهٔ «$tier» رسیدید';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: یک مرحله در تسلط بالا رفتید.';
  }

  @override
  String rewardGoalBody(int xp) {
    return 'امروز $xp XP. فردا برگردید تا رشتهٔ روزهایتان ادامه پیدا کند.';
  }

  @override
  String get rewardAlso => 'همچنین کسب کردید';

  @override
  String get studyHeader => 'مطالعه';

  @override
  String get examDate => 'تاریخ آزمون';

  @override
  String get sessionLengthSetting => 'مدت معمول هر جلسه';

  @override
  String reminderHint(String time) {
    return 'اعلانی در ساعت $time در روزهایی که هنوز تمرین نکرده‌اید.';
  }

  @override
  String get reminderAt => 'ساعت یادآوری';

  @override
  String get soundHeader => 'صدا';

  @override
  String get soundEffects => 'جلوه‌های صوتی';

  @override
  String get soundEffectsHint =>
      'صداهای ملایم برای پاسخ‌های درست، واحدهای تمام‌شده و سطح‌های جدید.';

  @override
  String get studyMusic => 'موسیقی تمرکز';

  @override
  String get studyMusicHint =>
      'موسیقی لوفای ملایم هنگام تمرین. هنگام پخش صوت لیسنینگ و وقتی صحبت می‌کنید مکث می‌کند.';

  @override
  String get reminderChannel => 'یادآورهای مطالعه';

  @override
  String get reminderChannelHint =>
      'روزی یک یادآوری، در ساعتی که انتخاب کرده‌اید.';

  @override
  String get reminderTitle => 'جلسهٔ TOEFL شما آماده است';

  @override
  String reminderBody(String duration) {
    return 'یک جلسهٔ $duration امروز، و همچنان پیشرفت می‌کنید.';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'رشتهٔ $count روزهٔ خود را حفظ کنید: یک جلسهٔ کوتاه کافی است.',
      one: 'رشتهٔ $count روزهٔ خود را حفظ کنید: یک جلسهٔ کوتاه کافی است.',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days روز تا آزمون: جلسهٔ امروز آماده است.',
      one: 'آزمون فرداست: جلسهٔ امروز آماده است.',
      zero: 'روز آزمون: یک مرور سبک کافی است. موفق باشید!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'خوش برگشتید';

  @override
  String get diagnosticResumeBody =>
      'آزمون تعیین سطح شما متوقف شده است. پاسخ‌هایتان ذخیره شده‌اند: از همان جایی که ماندید ادامه دهید.';

  @override
  String diagnosticProgress(int done, int total) {
    return 'تمرین‌های انجام‌شده: $done / $total';
  }

  @override
  String get diagnosticResume => 'ادامهٔ آزمون';

  @override
  String get levelTestTitle => 'آزمون تعیین سطح';

  @override
  String get levelTestStart => 'شروع آزمون';

  @override
  String minutesAbout(int minutes) {
    return 'حدود $minutes دقیقه';
  }

  @override
  String get welcomeWhyLevel => 'سطح شما در هر یک از چهار مهارت';

  @override
  String get welcomeWhyProgram =>
      'برنامه‌ای که بر اساس تاریخ آزمونتان ساخته می‌شود';

  @override
  String get welcomeWhyUnique =>
      'آزمونی که فقط برای شما انتخاب می‌شود: هیچ دو آزمونی یکسان نیستند';

  @override
  String get diagnosticPauseTitle => 'آزمون متوقف شود؟';

  @override
  String get diagnosticPauseBody =>
      'پاسخ‌هایتان ذخیره شده‌اند. از همین تمرین و با همین سؤال‌ها ادامه خواهید داد.';

  @override
  String get diagnosticPauseStay => 'ادامه';

  @override
  String get diagnosticPauseLeave => 'توقف';

  @override
  String get buildMyProgram => 'ساختن برنامهٔ من';

  @override
  String get programFollowsAnalyses =>
      'پاسخ‌های رایتینگ و اسپیکینگ شما هنوز در حال تحلیل‌اند. برنامه به‌محض آماده‌شدن آن‌ها را در نظر می‌گیرد.';

  @override
  String get goalDateTitle => 'آزمونتان کی است؟';

  @override
  String get goalDateBody =>
      'برنامهٔ شما تا آن روز شمارش معکوس می‌کند: اول روش کار، بعد در هفته‌های آخر شبیه‌سازی‌های کامل.';

  @override
  String get goalDatePick => 'انتخاب تاریخ';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months ماه دیگر',
      one: '1 ماه دیگر',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'هنوز تاریخی ندارم';

  @override
  String get goalNoDateHint =>
      'برنامهٔ شما هفته به هفته پیش می‌رود. پس از ثبت‌نام، تاریخ را اضافه کنید.';

  @override
  String get goalTargetTitle => 'هدفتان چه نمره‌ای است؟';

  @override
  String get goalTargetBody =>
      'ببینید دانشگاه یا کارفرمایتان چه نمره‌ای می‌خواهد، سپس همان را انتخاب کنید.';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'حدود $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'سطح امروز شما: $band';
  }

  @override
  String get goalTimeTitle => 'روزی چقدر وقت دارید؟';

  @override
  String get goalTimeBody =>
      'مقداری را انتخاب کنید که بتوانید هر روز ادامه دهید. پیش از هر جلسه هم می‌توانید آن را تغییر دهید.';

  @override
  String get programCreate => 'ساخت برنامهٔ من';

  @override
  String get programUpdate => 'به‌روزرسانی برنامهٔ من';

  @override
  String get programBuildingResults => 'در حال بررسی نتایج شما…';

  @override
  String get programBuildingWeeks => 'در حال برنامه‌ریزی هفته‌ها…';

  @override
  String get programBuildingReady => 'برنامهٔ شما آماده است';

  @override
  String get programTitle => 'برنامهٔ من';

  @override
  String get programEdit => 'تغییر هدف';

  @override
  String get programThisWeek => 'این هفته';

  @override
  String programWeekOf(int week, int total) {
    return 'هفتهٔ $week از $total';
  }

  @override
  String programFocus(String skill) {
    return 'تمرکز این هفته: $skill';
  }

  @override
  String get programUpcoming => 'هفته‌های بعد';

  @override
  String get programCountdown => 'روزهای باقی‌مانده تا آزمون';

  @override
  String programExamOn(String date) {
    return 'تاریخ آزمون: $date';
  }

  @override
  String get programOpenTitle => 'برنامهٔ شما، هفته به هفته';

  @override
  String get programOpenBody =>
      'تاریخ آزمون را اضافه کنید تا برنامه تا آن روز شمارش معکوس کند.';

  @override
  String get programTodayBand => 'امروز';

  @override
  String get programGoalBand => 'هدف';

  @override
  String programPace(String time) {
    return 'روزی $time. هر جلسه طبق برنامهٔ همان روز پیش می‌رود.';
  }

  @override
  String get programAmbitious =>
      'هدفتان برای زمان باقی‌مانده بلندپروازانه است. با ریتمی منظم پیش بروید یا اگر می‌توانید، تاریخ آزمون را عقب بیندازید.';

  @override
  String get programReached =>
      'شما همین حالا به سطح هدف رسیده‌اید. برنامه آن را حفظ می‌کند و حاشیهٔ اطمینان می‌سازد.';

  @override
  String get phaseFoundations => 'پایه‌ها';

  @override
  String get phaseStrengthening => 'تقویت';

  @override
  String get phaseSimulation => 'شبیه‌سازی آزمون';

  @override
  String get phaseFinalStretch => 'مرحلهٔ پایانی';

  @override
  String get phaseFoundationsHint =>
      'تمرین‌های کوتاه راهنمایی‌شده روی ضعیف‌ترین مهارت‌ها، برای یادگرفتن روش کار.';

  @override
  String get phaseStrengtheningHint =>
      'تمرین‌های طولانی‌تر و بخش‌های زمان‌دار، همراه با مرور اشتباه‌ها.';

  @override
  String get phaseSimulationHint =>
      'شرایط واقعی آزمون: بخش‌های زمان‌دار و هر هفته یک آزمون آزمایشی کامل.';

  @override
  String get phaseFinalStretchHint =>
      'تمرین سبک و منظم تا با آرامش و اعتمادبه‌نفس به آزمون برسید.';

  @override
  String get homeWeekDone => 'برنامهٔ این هفته تمام شد';

  @override
  String get myGoal => 'هدف من';
}
