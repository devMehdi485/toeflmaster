// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navPractice => 'التدريب';

  @override
  String get navCoach => 'المدرب الذكي';

  @override
  String get navStats => 'التقدم';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get actionContinue => 'متابعة';

  @override
  String get actionNext => 'التالي';

  @override
  String get actionPrevious => 'السابق';

  @override
  String get actionSubmit => 'إرسال';

  @override
  String get actionCancel => 'إلغاء';

  @override
  String get actionRetry => 'إعادة المحاولة';

  @override
  String get actionStart => 'بدء';

  @override
  String get actionSkip => 'تخطي';

  @override
  String get backToDashboard => 'العودة إلى الرئيسية';

  @override
  String get pedagogicalEstimate => 'تقدير تعليمي للدرجة';

  @override
  String get notOfficial => 'تقدير تعليمي • ليس نتيجة رسمية';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'نحو $score / 120 (مقياس 2026)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return 'المستوى $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'المستوى $level/5';
  }

  @override
  String get adaptive => 'تكيّفي';

  @override
  String get quitTitle => 'مغادرة هذا التدريب؟';

  @override
  String get quitBody => 'لن تُحفظ الإجابات.';

  @override
  String get quitLeave => 'مغادرة';

  @override
  String get quitStay => 'البقاء';

  @override
  String get loadError => 'تعذّر تحميل المحتوى.';

  @override
  String get skillReading => 'القراءة';

  @override
  String get skillListening => 'الاستماع';

  @override
  String get skillWriting => 'الكتابة';

  @override
  String get skillSpeaking => 'التحدث';

  @override
  String get taskDescCompleteTheWords =>
      'إكمال الحروف الناقصة في كلمات الفقرة.';

  @override
  String get taskDescReadDailyLife =>
      'نصوص قصيرة من الحياة اليومية: إعلانات ورسائل وجداول مواعيد.';

  @override
  String get taskDescReadAcademicPassage =>
      'نص أكاديمي من نحو 200 كلمة، و5 أسئلة.';

  @override
  String get taskDescListenChooseResponse =>
      'الاستماع إلى جملة واختيار أنسب رد.';

  @override
  String get taskDescListenConversation => 'محادثة قصيرة، وسؤالان.';

  @override
  String get taskDescListenAnnouncement =>
      'إعلان في الحرم الجامعي أو الصف، وسؤالان.';

  @override
  String get taskDescListenAcademicTalk => 'محاضرة قصيرة، و4 أسئلة.';

  @override
  String get taskDescBuildSentence => 'ترتيب الكلمات لتكوين الرد الصحيح.';

  @override
  String get taskDescWriteEmail => 'كتابة رسالة بريد إلكتروني في 7 دقائق.';

  @override
  String get taskDescAcademicDiscussion =>
      'المشاركة في نقاش صفّي خلال 10 دقائق.';

  @override
  String get taskDescListenAndRepeat => 'تكرار 7 جمل كما سُمعت تمامًا.';

  @override
  String get taskDescTakeInterview =>
      'الإجابة عن 4 أسئلة مقابلة، 45 ثانية لكل سؤال.';

  @override
  String get blockerTimeManagement => 'إدارة الوقت';

  @override
  String get blockerFluency => 'الطلاقة';

  @override
  String get blockerArgumentation => 'الحِجاج';

  @override
  String get blockerOrganization => 'التنظيم';

  @override
  String get blockerVocabulary => 'المفردات';

  @override
  String get blockerGrammar => 'القواعد';

  @override
  String get blockerDetailComprehension => 'فهم التفاصيل';

  @override
  String get blockerInference => 'الاستنتاج';

  @override
  String get blockerSocialConventions => 'النبرة وآداب التواصل';

  @override
  String get blockerIntelligibility => 'وضوح النطق';

  @override
  String get blockerTipTimeManagement =>
      'الوقت ينفد أو تأتي الإجابات متسرعة في النهاية. يُنصح بالتدرّب مع مؤقّت وتجاوز السؤال الذي يستعصي.';

  @override
  String get blockerTipFluency =>
      'التوقفات وكلمات الحشو تقصّر الإجابات. يُنصح بالتدرّب على الكلام دون توقف طوال الوقت المحدد.';

  @override
  String get blockerTipArgumentation =>
      'يُنصح بإعلان الموقف بوضوح، ثم دعمه بسبب ومثال محدد.';

  @override
  String get blockerTipOrganization =>
      'يُنصح بربط الأفكار بأدوات الربط، والاكتفاء بفكرة رئيسية واحدة في كل جملة.';

  @override
  String get blockerTipVocabulary =>
      'الكلمات غير المعروفة تعيق الفهم. يُنصح بتعلّم الكلمات في سياقها واستخدام المرادفات.';

  @override
  String get blockerTipGrammar =>
      'الأخطاء النحوية تقلل الدقة. يُنصح بمراجعة صيغ الأفعال والمطابقة وترتيب الكلمات.';

  @override
  String get blockerTipDetailComprehension =>
      'بعض التفاصيل المحددة تفوت. قبل الاختيار، يُنصح بالعثور على الجملة التي تحمل الإجابة بالضبط.';

  @override
  String get blockerTipInference =>
      'المعاني الضمنية تسبب أخطاء. لا يكفي النظر إلى ما قيل، بل يلزم التفكير فيما يلمّح إليه المتحدث.';

  @override
  String get blockerTipSocialConventions =>
      'تُكيَّف النبرة بحسب القارئ: تحية، وطلب مهذب، وعبارة ختام.';

  @override
  String get blockerTipIntelligibility =>
      'لم يُتعرَّف على بعض الكلمات. يُنصح بالنطق بوضوح وبإيقاع ثابت.';

  @override
  String get focusTargetedDrill => 'تدريب مركّز';

  @override
  String get focusGuidedPractice => 'تدريب موجَّه';

  @override
  String get focusCoachTask => 'مهمة يقيّمها المدرب الذكي';

  @override
  String get focusTimedSection => 'قسم بتوقيت رسمي';

  @override
  String get focusReview => 'مراجعة أسبوعية';

  @override
  String hello(String name) {
    return 'مرحبًا، $name';
  }

  @override
  String get helloNoName => 'مرحبًا';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '$count يوم',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم من التدرّب المتواصل',
      many: '$count يومًا من التدرّب المتواصل',
      few: '$count أيام من التدرّب المتواصل',
      two: 'يومان من التدرّب المتواصل',
      one: 'يوم واحد من التدرّب المتواصل',
      zero: '$count يوم من التدرّب المتواصل',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'تقدير مزدوج';

  @override
  String get noScoreYet =>
      'يظهر أول تقدير للدرجة بعد إجراء اختبار تحديد المستوى.';

  @override
  String get notAssessed => 'لم يُقيَّم بعد';

  @override
  String get markDayDone => 'تعليم كمكتمل';

  @override
  String get practiceTitle => 'التدريب على المهارات';

  @override
  String get practiceForYou => 'مقترح لك';

  @override
  String get modeGuided => 'تدريب موجَّه';

  @override
  String get modeTimed => 'قسم بتوقيت رسمي';

  @override
  String get guidedHelp => 'تلميحات ونص مكتوب للتسجيل وشرح بعد كل إجابة.';

  @override
  String get timedHelp =>
      'التوقيت الرسمي. تتغير الصعوبة في القراءة والاستماع بين الوحدة 1 والوحدة 2.';

  @override
  String startSection(String skill) {
    return 'بدء قسم $skill';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'المدة: نحو $minutes د • المهام: $items';
  }

  @override
  String get coachBadge => 'المدرب الذكي';

  @override
  String questionOf(int current, int total) {
    return 'السؤال $current من $total';
  }

  @override
  String get showHint => 'إظهار التلميح';

  @override
  String get hint => 'تلميح';

  @override
  String get answerCorrect => 'صحيح';

  @override
  String get answerIncorrect => 'ليس تمامًا';

  @override
  String get explanation => 'الشرح';

  @override
  String blockerLabel(String blocker) {
    return 'نقطة الضعف: $blocker';
  }

  @override
  String get checkAnswer => 'التحقق';

  @override
  String get seeResults => 'عرض النتائج';

  @override
  String get timeLeft => 'الوقت المتبقي';

  @override
  String get completeWordsInstruction => 'إكمال الحروف الناقصة لإتمام النص.';

  @override
  String gapSemantics(String start) {
    return 'حروف ناقصة بعد $start';
  }

  @override
  String get playAudio => 'تشغيل';

  @override
  String get pauseAudio => 'إيقاف مؤقت';

  @override
  String get replayAudio => 'إعادة الاستماع';

  @override
  String get listenOnce => 'الوضع الموقّت: يُشغَّل التسجيل مرة واحدة فقط.';

  @override
  String speedLabel(String value) {
    return 'السرعة ${value}x';
  }

  @override
  String get viewTranscript => 'عرض النص المكتوب (الوضع الموجَّه)';

  @override
  String get hideTranscript => 'إخفاء النص المكتوب';

  @override
  String get listenFirst =>
      'الاستماع إلى التسجيل أولًا، ثم الإجابة عن الأسئلة.';

  @override
  String get nowPlaying => 'جارٍ التشغيل…';

  @override
  String get audioDone => 'انتهى التسجيل';

  @override
  String get ttsUnavailable =>
      'تعذّر تشغيل الصوت. يُرجى التحقق من محرك تحويل النص إلى كلام في إعدادات الهاتف.';

  @override
  String get buildSentenceInstruction =>
      'النقر على الكلمات بالترتيب لإكمال الرد. هناك كلمة واحدة لن تُستخدم.';

  @override
  String get clearAnswer => 'مسح';

  @override
  String itemOf(int current, int total) {
    return 'البند $current من $total';
  }

  @override
  String get yourAnswer => 'الإجابة المقدَّمة';

  @override
  String get correctAnswer => 'الإجابة الصحيحة';

  @override
  String get noAnswer => 'لا توجد إجابة';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كلمة',
      many: '$count كلمة',
      few: '$count كلمات',
      two: 'كلمتان',
      one: 'كلمة واحدة',
      zero: '$count كلمة',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words كلمة';
  }

  @override
  String get draftSaved => 'حُفظت المسودة على الهاتف';

  @override
  String get submitToCoach => 'إرسال إلى المدرب الذكي للتحليل';

  @override
  String get emailTo => 'إلى';

  @override
  String get emailSubject => 'الموضوع';

  @override
  String get inYourEmail => 'ما تتضمنه الرسالة:';

  @override
  String get writeHere => 'مساحة الكتابة…';

  @override
  String get professorQuestion => 'سؤال الأستاذ';

  @override
  String get classmates => 'الزملاء';

  @override
  String get submitEmptyTitle => 'إرسال إجابة قصيرة؟';

  @override
  String get submitEmptyBody =>
      'الإجابة أقصر من الطول المقترح. الإجابات القصيرة تحصل على درجات أقل.';

  @override
  String get repeatInstruction =>
      'الاستماع إلى كل جملة، ثم تكرارها كما سُمعت تمامًا.';

  @override
  String sentenceOf(int current, int total) {
    return 'الجملة $current من $total';
  }

  @override
  String get listenNow => 'الاستماع الآن…';

  @override
  String get recordingTapToFinish => 'جارٍ التسجيل… (النقر للإنهاء)';

  @override
  String get sttReady => 'التعرّف على الكلام على الهاتف جاهز';

  @override
  String get sttUnavailable =>
      'التعرّف على الكلام غير متاح. يُرجى السماح باستخدام الميكروفون وتثبيت حزمة الصوت الإنجليزية دون اتصال.';

  @override
  String get weHeard => 'ما التقطناه';

  @override
  String get missingWords => 'الكلمات الناقصة';

  @override
  String get nothingHeard => 'لم يُلتقط أي كلام.';

  @override
  String get interviewInstruction =>
      'الإجابة عن كل سؤال بأكبر قدر ممكن من التفصيل. لكل سؤال 45 ثانية.';

  @override
  String get getReady => 'الاستعداد…';

  @override
  String repeatScore(String score) {
    return 'الدرجة $score / 5';
  }

  @override
  String get modelAnswer => 'إجابة نموذجية';

  @override
  String get resultsTitle => 'النتائج';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'الدرجة التقديرية';

  @override
  String levelUp(int level) {
    return 'ارتقاء في المستوى: التمارين القادمة من المستوى $level.';
  }

  @override
  String levelDown(int level) {
    return 'لتثبيت الأساس، التمارين القادمة من المستوى $level.';
  }

  @override
  String levelSame(int level) {
    return 'التمارين القادمة من المستوى $level أيضًا.';
  }

  @override
  String get reviewAnswers => 'مراجعة الإجابات';

  @override
  String get practiseAgain => 'التدرّب من جديد';

  @override
  String get allCorrect => 'كل الإجابات صحيحة.';

  @override
  String get feedbackTitle => 'ملاحظات المدرب الذكي';

  @override
  String get onDeviceBadge => 'حزمة التحليل دون اتصال';

  @override
  String get rulesBadge => 'تقييم قائم على القواعد';

  @override
  String taskScore(String score) {
    return 'درجة المهمة $score / 5';
  }

  @override
  String get whatWentWell => 'نقاط القوة';

  @override
  String get priorityImprovements => 'تحسينات ذات أولوية';

  @override
  String get modelReformulation => 'صياغة نموذجية';

  @override
  String get copy => 'نسخ';

  @override
  String get copied => 'تم النسخ';

  @override
  String get addToPlan => 'إضافة إلى برنامجي';

  @override
  String get addedToPlan => 'سيركّز البرنامج الآن على هذه الأولويات.';

  @override
  String get feedbackLanguageNote =>
      'تبقى الإجابة النموذجية بالإنجليزية، لغة الاختبار.';

  @override
  String get coachTitle => 'المدرب الذكي';

  @override
  String get coachIntro =>
      'ملاحظات على الكتابة والتحدث وفق معايير TOEFL: نقاط القوة، و2–3 أولويات، وإجابة نموذجية.';

  @override
  String get modelReady => 'نُزّلت وهي جاهزة للاستخدام';

  @override
  String get modelNotInstalled => 'لم تُنزَّل';

  @override
  String modelDownloading(int percent) {
    return 'جارٍ التنزيل… $percent%';
  }

  @override
  String get modelErrorWifi =>
      'يُرجى الاتصال بشبكة Wi-Fi للتنزيل، أو إيقاف خيار «عبر Wi-Fi فقط».';

  @override
  String get modelErrorFailed =>
      'تعذّر التنزيل. يُرجى التحقق من الاتصال والمحاولة مرة أخرى.';

  @override
  String get modelErrorDevice =>
      'لا يمكن تشغيل حزمة التحليل دون اتصال على هذا الهاتف. ستُقيَّم الإجابات بالتقييم القائم على القواعد.';

  @override
  String get usingRules =>
      'إلى أن تجهز الحزمة، تُقيَّم الإجابات بالتقييم القائم على القواعد.';

  @override
  String get coachedTasks => 'المهام المُقيَّمة';

  @override
  String get recurringBlockers => 'نقاط الضعف المتكررة';

  @override
  String get noBlockers => 'لم تُرصد أي نقاط ضعف بعد.';

  @override
  String get recentFeedback => 'أحدث الملاحظات';

  @override
  String get noFeedback => 'تصل أول الملاحظات بعد إرسال مهمة كتابة أو تحدث.';

  @override
  String get downloadModel => 'تنزيل الحزمة';

  @override
  String get welcomeTitle => 'معرفة مستواك في TOEFL';

  @override
  String get welcomeBody =>
      'اختبار تحديد مستوى يُجرى مرة واحدة: يقيس المهارات الأربع ويُعدّ برنامجًا مخصصًا حتى يوم الاختبار.';

  @override
  String get yourName => 'الاسم الأول';

  @override
  String get diagnosticCardBody =>
      'القراءة والاستماع والكتابة والتحدث بصيغة TOEFL iBT لعام 2026.';

  @override
  String partOf(int current, int total) {
    return 'الجزء $current من $total';
  }

  @override
  String get diagnosticSaving => 'جارٍ حساب نقطة البداية…';

  @override
  String get baselineTitle => 'نقطة البداية';

  @override
  String get diagnosticComplete => 'اكتمل اختبار تحديد المستوى';

  @override
  String get priorityBlocker => 'نقطة الضعف الأولى';

  @override
  String get startingLevels => 'حُدّدت مستويات البداية للتدريب التكيّفي.';

  @override
  String get statsTitle => 'التقدم';

  @override
  String get scoreEvolution => 'تطوّر الدرجة';

  @override
  String get last30Days => 'آخر 30 يومًا';

  @override
  String get notEnoughData => 'يظهر المنحنى بعد بضع جلسات.';

  @override
  String get skillMastery => 'إتقان المهارات';

  @override
  String get recentSessions => 'الجلسات الأخيرة';

  @override
  String get showMore => 'عرض المزيد';

  @override
  String get noSessions => 'لا توجد جلسات بعد.';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'أمس';

  @override
  String targetBand(String band) {
    return 'الهدف $band';
  }

  @override
  String chartSemantics(String band) {
    return 'الدرجة الإجمالية خلال آخر 30 يومًا، وأحدثها $band';
  }

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get offlineCoach => 'حزمة التحليل دون اتصال';

  @override
  String get packStandardHint =>
      'أفضل جودة للملاحظات. للهواتف التي تملك ذاكرة RAM بسعة 8 GB أو أكثر.';

  @override
  String get packCompactHint => 'حزمة أخف للهواتف ذات الذاكرة الأقل.';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'التنزيل عبر Wi-Fi فقط';

  @override
  String get verifyModel => 'التحقق';

  @override
  String get removeModel => 'إزالة';

  @override
  String get removeModelConfirm =>
      'إزالة الحزمة من هذا الهاتف؟ يمكن تنزيلها مرة أخرى لاحقًا.';

  @override
  String get preferences => 'التفضيلات';

  @override
  String get language => 'اللغة';

  @override
  String get languageSystem => 'لغة النظام';

  @override
  String get displayName => 'الاسم الأول';

  @override
  String get reminderTime => 'تذكير يومي بالتدرّب';

  @override
  String get explanationsInEnglish => 'عرض الشروح بالإنجليزية';

  @override
  String get explanationsInEnglishHint =>
      'تُعرض التلميحات والشروح وملاحظات المدرب بالإنجليزية بدلًا من لغة التطبيق. يبقى الاختبار بالإنجليزية دائمًا.';

  @override
  String get ruleFallback => 'تقييم احتياطي قائم على القواعد';

  @override
  String get ruleFallbackHint =>
      'يقيّم الإجابات وفق المعايير عندما لا يتوفر النموذج.';

  @override
  String get about => 'حول التطبيق';

  @override
  String versionLabel(String version) {
    return 'الإصدار $version';
  }

  @override
  String get trademark =>
      'TOEFL وTOEFL iBT علامتان تجاريتان مسجلتان لمؤسسة ETS. أما TOEFL MASTER فتطبيق تعليمي مستقل لا تعتمده ETS ولا توافق عليه.';

  @override
  String get estimateDisclaimer =>
      'الدرجات تقديرات تعليمية، وليست نتائج TOEFL رسمية.';

  @override
  String get retakeDiagnostic => 'إعادة اختبار تحديد المستوى';

  @override
  String get resetProgress => 'إعادة ضبط التقدم';

  @override
  String get resetConfirm => 'حذف كل الجلسات والمستويات والبرنامج؟';

  @override
  String get resetAction => 'إعادة الضبط';

  @override
  String moduleLabel(int module) {
    return 'الوحدة $module';
  }

  @override
  String get adaptiveEasier => 'تكيّفي: أسهل';

  @override
  String get adaptiveHarder => 'تكيّفي: أصعب';

  @override
  String get adaptiveSame => 'تكيّفي: المستوى نفسه';

  @override
  String moduleComplete(int module) {
    return 'اكتملت الوحدة $module';
  }

  @override
  String get module2Intro => 'تتكيّف الوحدة 2 مع الأداء في الوحدة 1.';

  @override
  String get sectionComplete => 'اكتمل القسم';

  @override
  String sectionBand(String skill) {
    return 'قسم $skill';
  }

  @override
  String get showTable => 'عرض جدول البيانات';

  @override
  String get showChart => 'عرض الرسم البياني';

  @override
  String get progressHeader => 'التقدم';

  @override
  String get modelChoiceLabel => 'إصدار الحزمة';

  @override
  String get nameNotSet => 'غير محدد';

  @override
  String get actionSave => 'حفظ';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'مدرب شخصي لاختبار TOEFL iBT';

  @override
  String get loginTitle => 'أهلًا وسهلًا';

  @override
  String get loginBody =>
      'يبدأ كل شيء بتسجيل الدخول بحساب Google. يُحفظ التقدم والخطة بأمان ويرافقانك على كل هاتف.';

  @override
  String get loginBenefitSync => 'تقدّم محفوظ ومتزامن بين الهواتف';

  @override
  String get loginBenefitPlan => 'برنامج مُعدّ خصيصًا، حتى يوم الاختبار';

  @override
  String get loginBenefitAlerts => 'تنبيه فور وصول تمارين ودروس جديدة';

  @override
  String get loginOffline =>
      'لا يوجد اتصال بالإنترنت. يتطلب تسجيل الدخول اتصالًا، وبعده يعمل التطبيق دون اتصال أيضًا.';

  @override
  String get sessionExpired =>
      'انتهت الجلسة. يُرجى تسجيل الدخول مرة أخرى: يبقى التقدم المحفوظ على هذا الهاتف.';

  @override
  String get accountHeader => 'الحساب والمزامنة';

  @override
  String get signInGoogle => 'المتابعة باستخدام Google';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'تعذّر تسجيل الدخول: $reason';
  }

  @override
  String get syncNow => 'المزامنة الآن';

  @override
  String syncLast(String time) {
    return 'آخر مزامنة: $time';
  }

  @override
  String get syncNever => 'لم تتم المزامنة بعد';

  @override
  String get syncRunning => 'جارٍ المزامنة…';

  @override
  String get syncOffline =>
      'لا يوجد اتصال. الجلسات محفوظة على هذا الهاتف وستُزامَن لاحقًا.';

  @override
  String get syncFailed => 'تعذّرت المزامنة. ستُعاد المحاولة تلقائيًا.';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count نتيجة لم تُرسل إلى الخادم بعد. عند تسجيل الخروج الآن ستُحذف من هذا الهاتف.',
      many:
          '$count نتيجة لم تُرسل إلى الخادم بعد. عند تسجيل الخروج الآن ستُحذف من هذا الهاتف.',
      few:
          '$count نتائج لم تُرسل إلى الخادم بعد. عند تسجيل الخروج الآن ستُحذف من هذا الهاتف.',
      two: 'نتيجتان لم تُرسلا إلى الخادم بعد. عند تسجيل الخروج الآن ستُحذفان من هذا الهاتف.',
      one: 'نتيجة واحدة لم تُرسل إلى الخادم بعد. عند تسجيل الخروج الآن ستُحذف من هذا الهاتف.',
      zero: '$count نتيجة لم تُرسل إلى الخادم بعد.',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'تسجيل الخروج رغم ذلك';

  @override
  String get deleteAccount => 'حذف حسابي';

  @override
  String get deleteAccountConfirm =>
      'حذف الحساب وكل التقدم المحفوظ على الخادم؟ لا يمكن التراجع عن ذلك.';

  @override
  String get deleteAccountFailed =>
      'تعذّر حذف الحساب. يُرجى التحقق من الاتصال والمحاولة مرة أخرى.';

  @override
  String get resetNeedsNetwork =>
      'يلزم الاتصال بالإنترنت لإعادة ضبط تقدّم الحساب.';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get notificationsEmpty =>
      'لا توجد إشعارات بعد. ستظهر هنا الدروس والتمارين الجديدة.';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الإشعارات، $count إشعار غير مقروء',
      many: 'الإشعارات، $count إشعارًا غير مقروء',
      few: 'الإشعارات، $count إشعارات غير مقروءة',
      two: 'الإشعارات، إشعاران غير مقروءين',
      one: 'الإشعارات، إشعار واحد غير مقروء',
      zero: 'الإشعارات',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'فتح';

  @override
  String get newContentTitle => 'محتوى جديد متاح';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر جديد جاهز.',
      many: '$count عنصرًا جديدًا جاهزًا.',
      few: '$count عناصر جديدة جاهزة.',
      two: 'عنصران جديدان جاهزان.',
      one: 'عنصر جديد واحد جاهز.',
      zero: 'لا يوجد محتوى جديد.',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'الدروس';

  @override
  String get coursesEmpty =>
      'لا توجد دروس بعد. ستُنزَّل تلقائيًا عند الاتصال بالإنترنت.';

  @override
  String get coursesEntry => 'الدروس والأساليب';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count درس، متاحة دون اتصال',
      many: '$count درسًا، متاحة دون اتصال',
      few: '$count دروس، متاحة دون اتصال',
      two: 'درسان، متاحان دون اتصال',
      one: 'درس واحد، متاح دون اتصال',
      zero: 'تُنزَّل عند الاتصال',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'موقف واضح';

  @override
  String get fbClearPositionBody =>
      'الموقف معلن منذ البداية، فيسهل تتبّع المنشور.';

  @override
  String get fbJoinDiscussionTitle => 'مشاركة فعلية في النقاش';

  @override
  String get fbJoinDiscussionBody =>
      'الإشارة إلى منشور أحد الزملاء تُظهر مشاركة حقيقية في الحوار.';

  @override
  String get fbConcreteSupportTitle => 'دعم ملموس';

  @override
  String get fbConcreteSupportBody => 'الأمثلة أو التفاصيل تجعل الحجة مقنعة.';

  @override
  String get fbEveryPointCoveredTitle => 'كل النقاط مغطاة';

  @override
  String get fbEveryPointCoveredBody => 'الرسالة تجيب عن كل ما تطلبه المهمة.';

  @override
  String get fbPoliteRequestsTitle => 'طلبات مهذبة';

  @override
  String get fbPoliteRequestsBody =>
      'عبارات مثل «Could you…‎» تحافظ على نبرة مناسبة للقارئ.';

  @override
  String get fbLinkedIdeasTitle => 'أفكار مترابطة';

  @override
  String get fbLinkedIdeasBody => 'الجمل مربوطة بأدوات ربط متنوعة.';

  @override
  String get fbWellDevelopedTitle => 'تطوير جيد';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words كلمة',
      many: '$words كلمة',
      few: '$words كلمات',
      two: 'كلمتين',
      one: 'كلمة واحدة',
      zero: '$words كلمة',
    );
    return 'الإجابة من $_temp0، أي أكثر من الحد الأدنى لهذه المهمة.';
  }

  @override
  String get fbCompletedTaskTitle => 'المهمة مكتملة';

  @override
  String get fbCompletedTaskBody =>
      'كتابة إجابة كاملة تحت ضغط الوقت هي الخطوة الأولى. الخطوة التالية: جعلها أقوى.';

  @override
  String get fbCoverBulletsTitle => 'الرد على كل نقطة';

  @override
  String get fbCoverBulletsBody =>
      'يتحقق المقيّمون من أن الرسالة أنجزت الأمور الثلاثة المطلوبة. جملة واحدة على الأقل لكل نقطة.';

  @override
  String get fbOpenGreetingTitle => 'البدء بتحية';

  @override
  String get fbOpenGreetingBody =>
      'تبدأ الرسالة بـ«Dear…‎» أو «Hi…‎» متبوعةً باسم القارئ أو صفته.';

  @override
  String get fbCloseEmailTitle => 'إنهاء الرسالة كما ينبغي';

  @override
  String get fbCloseEmailBody =>
      'تُختم الرسالة بجملة مثل «Thank you for your help. Best regards,‎» ثم الاسم.';

  @override
  String get fbOpinionFirstTitle => 'الرأي أولًا';

  @override
  String get fbOpinionFirstBody =>
      'البداية بجملة تجيب عن سؤال الأستاذ، مثل «I believe…‎».';

  @override
  String get fbAddExampleTitle => 'إضافة مثال محدد';

  @override
  String get fbAddExampleBody =>
      'دعم السبب الرئيسي بحالة ملموسة تبدأ بـ«For example».';

  @override
  String get fbRespondClassmateTitle => 'الرد على أحد الزملاء';

  @override
  String fbRespondClassmateBody(String name) {
    return 'ذكر فكرة $name، ثم إبداء الموافقة أو شرح سبب الاختلاف في الرأي.';
  }

  @override
  String get fbDevelopAnswerTitle => 'تطوير الإجابة';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words كلمة',
      many: '$words كلمة',
      few: '$words كلمات',
      two: 'كلمتان',
      one: 'كلمة واحدة',
      zero: '$words كلمة',
    );
    return 'الهدف $_temp0 على الأقل: إضافة سبب وشرح أهميته.';
  }

  @override
  String get fbVaryTransitionsTitle => 'تنويع أدوات الربط';

  @override
  String fbVaryTransitionsBody(String word) {
    return 'تكررت «$word». يمكن التناوب بين «In addition» و«Consequently» و«As a result».';
  }

  @override
  String get fbCapitalizationTitle => 'مراجعة الأحرف الكبيرة';

  @override
  String get fbCapitalizationBody =>
      'تبدأ كل جملة بحرف كبير، ويُكتب «I» بحرف كبير دائمًا.';

  @override
  String get fbBroadenVocabularyTitle => 'توسيع المفردات';

  @override
  String get fbBroadenVocabularyBody =>
      'تتكرر بعض الكلمات. المرادفات تُظهر تنوّع المفردات.';

  @override
  String get fbConversationalPaceTitle => 'إيقاع حواري';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm كلمة',
      many: '$wpm كلمة',
      few: '$wpm كلمات',
      two: 'كلمتين',
      one: 'كلمة واحدة',
      zero: '$wpm كلمة',
    );
    return 'نحو $_temp0 في الدقيقة: إيقاع طبيعي وسهل المتابعة.';
  }

  @override
  String get fbPersonalExamplesTitle => 'أمثلة شخصية';

  @override
  String get fbPersonalExamplesBody =>
      'الإجابات مدعومة بتجارب شخصية، كما تتطلب المقابلة.';

  @override
  String get fbClearOpinionsTitle => 'آراء واضحة';

  @override
  String get fbClearOpinionsBody =>
      'عند السؤال عن الرأي، جاء الرأي واضحًا قبل الشرح.';

  @override
  String get fbFewHesitationsTitle => 'تردد قليل';

  @override
  String get fbFewHesitationsBody =>
      'كلمات الحشو مثل «um» قليلة ولا تعيق المعنى.';

  @override
  String get fbAnsweredEveryTitle => 'الإجابة عن كل الأسئلة';

  @override
  String get fbAnsweredEveryBody =>
      'مواصلة الحديث تحت ضغط الوقت مهارة أساسية. التدرّب بصوت مرتفع كل يوم يعزّزها.';

  @override
  String get fbUseFullTimeTitle => 'استغلال الـ45 ثانية كاملة';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds ثانية',
      many: '$seconds ثانية',
      few: '$seconds ثوانٍ',
      two: 'ثانيتين',
      one: 'ثانية واحدة',
      zero: '$seconds ثانية',
    );
    return 'استغرقت كل إجابة نحو $_temp0. يُنصح بإضافة سبب ومثال إلى كل إجابة.';
  }

  @override
  String get fbBuildFluencyTitle => 'تعزيز الطلاقة';

  @override
  String get fbBuildFluencyBody =>
      'الإيقاع كان بطيئًا. يُنصح بالتدرّب على عبارات افتتاحية مثل «The main reason is…‎» حتى تصبح تلقائية.';

  @override
  String get fbReduceFillersTitle => 'تقليل كلمات الحشو';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كلمة حشو',
      many: '$count كلمة حشو',
      few: '$count كلمات حشو',
      two: 'كلمتا حشو',
      one: 'كلمة حشو واحدة',
      zero: '$count كلمة حشو',
    );
    return 'رُصدت $_temp0. التوقف القصير يبدو أكثر ثقة من «um».';
  }

  @override
  String get fbGiveExamplesTitle => 'تقديم أمثلة';

  @override
  String get fbGiveExamplesBody =>
      'الأسئلة الأولى تتناول التجارب الشخصية: وصف لحظة محددة في كل مرة.';

  @override
  String get fbLinkIdeasTitle => 'ربط الأفكار';

  @override
  String get fbLinkIdeasBody =>
      'استخدام أدوات ربط مثل «because» و«for example» و«on the other hand» بين الجمل.';

  @override
  String get fbFirstAttemptTitle => 'محاولة أولى';

  @override
  String get fbFirstAttemptBody =>
      'لم يكن هناك ما يكفي للتقييم هذه المرة. محاولة جديدة بكتابة أو قول أكبر قدر ممكن ستساعد.';

  @override
  String get fbFullAnswerTitle => 'إجابة كاملة';

  @override
  String get fbFullAnswerBody =>
      'الإجابة الفارغة أو القصيرة جدًا تحصل على 0. البداية بجملة واحدة تجيب عن السؤال.';

  @override
  String get fbUseModelTitle => 'الاستفادة من النموذج';

  @override
  String get fbUseModelBody =>
      'قراءة الصياغة أدناه بصوت مرتفع، ثم إعادة المهمة بكلمات شخصية.';

  @override
  String get fbVaryStructureTitle => 'تنويع بنية الجمل';

  @override
  String get fbVaryStructureBody =>
      'المزج بين جمل قصيرة وأخرى أطول تستخدم «although» أو «which» أو «because».';

  @override
  String get fbPreciseWordsTitle => 'كلمات أدق';

  @override
  String get fbPreciseWordsBody =>
      'استبدال الكلمات العامة مثل «good» و«things» بمفردات أدق.';

  @override
  String get criterionElaboration => 'التوسّع في الأفكار';

  @override
  String get criterionLanguageRange => 'تنوّع اللغة';

  @override
  String get criterionAccuracy => 'الدقة';

  @override
  String get criterionSocialConventions => 'الأعراف الاجتماعية';

  @override
  String get criterionPaceFluency => 'الإيقاع والطلاقة';

  @override
  String get analysisTitle => 'تحليل الإجابة';

  @override
  String get analysisStepPrepare => 'تجهيز الإجابة';

  @override
  String get analysisStepSend => 'إرسال الإجابة';

  @override
  String get analysisStepAnalyse => 'فحص القواعد والبنية';

  @override
  String get analysisStepAnalyseDevice => 'فحص القواعد والبنية على هذا الهاتف';

  @override
  String get analysisStepPlan => 'تحديث البرنامج';

  @override
  String get analysisStepSave => 'حفظ النتيجة';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: 'أمام هذه الإجابة $ahead إجابة في الدور.',
      many: 'أمام هذه الإجابة $ahead إجابة في الدور.',
      few: 'أمام هذه الإجابة $ahead إجابات في الدور.',
      two: 'أمام هذه الإجابة إجابتان في الدور.',
      one: 'أمام هذه الإجابة إجابة واحدة في الدور.',
      zero: 'هذه الإجابة هي التالية في الدور.',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'لا يوجد اتصال. يبدأ التحليل فور عودة الاتصال.';

  @override
  String get analysisFailedBody =>
      'تعذّر إكمال التحليل. يمكن إعادة المحاولة أو استخدام التقدير الفوري.';

  @override
  String get analysisCancelled => 'أُلغي التحليل. لم تُحفظ هذه الإجابة.';

  @override
  String get analysisReadyTitle => 'ملاحظات المدرب جاهزة';

  @override
  String analysisReadyBody(String task) {
    return 'مهمة $task: الدرجة والتصحيحات جاهزة للاطلاع.';
  }

  @override
  String get analysisCancelTitle => 'إلغاء هذا التحليل؟';

  @override
  String get analysisCancelBody => 'لن تُقيَّم هذه الإجابة ولن تُحفظ في السجل.';

  @override
  String get analysisKeep => 'متابعة التحليل';

  @override
  String get analysisCancel => 'إلغاء التحليل';

  @override
  String get analysisUseEstimate => 'استخدام التقدير الفوري';

  @override
  String get analysisOpenFeedback => 'عرض الملاحظات';

  @override
  String get analysisBackground => 'المتابعة في الخلفية';

  @override
  String get analysisLimitReached =>
      'استُنفدت تحليلات اليوم على الخادم، لذا تُقيَّم هذه الإجابة على هذا الهاتف.';

  @override
  String get analysisBackgroundHint =>
      'يمكن مغادرة هذه الشاشة ومواصلة التدريب. يصل تنبيه فور جاهزية الملاحظات.';

  @override
  String get analysisNotFound => 'هذا التحليل لم يعد متاحًا.';

  @override
  String get analysisStripWaiting => 'التحليل بانتظار الاتصال';

  @override
  String get analysingShort => 'جارٍ التحليل…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'جارٍ تحليل $count إجابة',
      many: 'جارٍ تحليل $count إجابة',
      few: 'جارٍ تحليل $count إجابات',
      two: 'جارٍ تحليل إجابتين',
      one: 'جارٍ تحليل الإجابة',
      zero: 'لا توجد إجابات قيد التحليل',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      'يظهر التقدير العام بعد تحليل إجابات الكتابة والتحدث. يمكن مغادرة هذه الشاشة، وسيصل تنبيه عند جاهزيته.';

  @override
  String get sectionPendingBody =>
      'تظهر درجة القسم بعد تحليل الإجابات. يمكن مغادرة هذه الشاشة، وسيصل تنبيه عند جاهزيتها.';

  @override
  String get engineBadge => 'محرك التحليل التعليمي';

  @override
  String get engineNote =>
      'تُرسَل إجابات الكتابة والنصوص المكتوبة لإجابات التحدث إلى خادمنا، حيث يقيّمها محرك التحليل التعليمي. لا يُرسَل الصوت أبدًا. عند انقطاع الاتصال تتولى حزمة التحليل دون اتصال التقييم إن كانت منزّلة، وإلا ينتظر التحليل عودة الاتصال.';

  @override
  String get signingIn => 'جارٍ تسجيل الدخول…';

  @override
  String get micStarting => 'جارٍ تشغيل الميكروفون…';

  @override
  String get sessionTitle => 'جلسة اليوم';

  @override
  String sessionStart(String duration) {
    return 'بدء جلسة مدتها $duration';
  }

  @override
  String get sessionAgain => 'جلسة أخرى';

  @override
  String get sessionSheetTitle => 'ما الوقت المتاح اليوم؟';

  @override
  String get sessionSheetHint =>
      'تتكيّف الجلسة مع الوقت المتاح، ويُحفَظ الاختيار للمرة القادمة.';

  @override
  String get sessionFlash => 'سريعة';

  @override
  String get sessionStandard => 'قياسية';

  @override
  String get sessionFull => 'كاملة';

  @override
  String get sessionFlashHint => 'تمرينان أو ثلاثة تمارين قصيرة على نقطة الضعف';

  @override
  String get sessionStandardHint =>
      'وحدة كاملة في مهارة اليوم، ثم مراجعة سريعة';

  @override
  String get sessionFullHint =>
      'وحدات بتوقيت رسمي كما في يوم الاختبار، مع مهمة في الكتابة أو التحدث';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تمرين',
      many: '$count تمرينًا',
      few: '$count تمارين',
      two: 'تمرينان',
      one: 'تمرين واحد',
      zero: 'بلا تمارين',
    );
    return '$_temp0 • نحو $minutes د';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'مبنية على اليوم $day من الخطة: $skill';
  }

  @override
  String get sessionDoneTitle => 'اكتملت الجلسة';

  @override
  String get sessionXpPending =>
      'تُضاف نقاط الخبرة (XP) لإجابات الكتابة والتحدث عند جاهزية الملاحظات.';

  @override
  String minutesShort(int minutes) {
    return '$minutes د';
  }

  @override
  String hoursShort(int hours) {
    return '$hours س';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'الاختبار بعد $days يوم',
      many: 'الاختبار بعد $days يومًا',
      few: 'الاختبار بعد $days أيام',
      two: 'الاختبار بعد يومين',
      one: 'الاختبار غدًا',
      zero: 'الاختبار اليوم',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'الوضع المكثف';

  @override
  String get intensiveNote =>
      'الوضع المكثف: كل التمارين بتوقيت، كما في يوم الاختبار.';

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
    return 'المستوى $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return '$xp XP للوصول إلى المستوى $level';
  }

  @override
  String xpToTier(int xp, String tier) {
    return '$xp XP للوصول إلى «$tier»';
  }

  @override
  String get goalTitle => 'هدف اليوم';

  @override
  String get goalReached => 'تحقّق هدف اليوم';

  @override
  String goalProgress(int xp, int goal) {
    return '$xp / $goal XP اليوم';
  }

  @override
  String get tierFoundations => 'الأساسيات';

  @override
  String get tierIntermediate => 'متوسط';

  @override
  String get tierAdvanced => 'متقدم';

  @override
  String get tierExpert => 'خبير';

  @override
  String get tierMastery => 'إتقان';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier، درجة الإتقان $index من 5';
  }

  @override
  String get badgeFirstSteps => 'الخطوات الأولى';

  @override
  String get badgeFirstStepsHint => 'إنهاء التمرين الأول.';

  @override
  String get badgeDiagnostic => 'نقطة الانطلاق';

  @override
  String get badgeDiagnosticHint => 'إكمال اختبار تحديد المستوى.';

  @override
  String get badgeAllSkills => 'المهارات الأربع';

  @override
  String get badgeAllSkillsHint =>
      'التدرّب على كل مهارة من المهارات الأربع مرة واحدة على الأقل.';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم متتالٍ',
      many: '$count يومًا متتاليًا',
      few: '$count أيام متتالية',
      two: 'يومان متتاليان',
      one: 'يوم واحد',
      zero: 'بلا أيام متتالية',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'التدرّب $count يوم متتالٍ. يوم راحة واحد في الأسبوع لا يقطع السلسلة.',
      many:
          'التدرّب $count يومًا متتاليًا. يوم راحة واحد في الأسبوع لا يقطع السلسلة.',
      few:
          'التدرّب $count أيام متتالية. يوم راحة واحد في الأسبوع لا يقطع السلسلة.',
      two: 'التدرّب يومين متتاليين. يوم راحة واحد في الأسبوع لا يقطع السلسلة.',
      one: 'التدرّب يومًا واحدًا. يوم راحة واحد في الأسبوع لا يقطع السلسلة.',
      zero: 'يوم راحة واحد في الأسبوع لا يقطع السلسلة.',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'دون أخطاء';

  @override
  String get badgeFlawlessHint =>
      'الحصول على كل النقاط في تمرين من 5 نقاط أو أكثر.';

  @override
  String get badgeCoached => '10 مراجعات من المدرب';

  @override
  String get badgeCoachedHint =>
      'إرسال 10 إجابات في الكتابة أو التحدث للحصول على ملاحظات.';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'جمع $xp XP إجمالًا.';
  }

  @override
  String get badgeAdvanced => 'درجة «متقدم»';

  @override
  String get badgeAdvancedHint => 'بلوغ درجة «متقدم» في مهارة واحدة.';

  @override
  String get badgeMastery => 'إتقان تام';

  @override
  String get badgeMasteryHint => 'بلوغ درجة «إتقان» في مهارة واحدة.';

  @override
  String badgeBand(String band) {
    return 'الدرجة $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'بلوغ تقدير إجمالي قدره $band.';
  }

  @override
  String get badgeGoal => 'أسبوع منتظم';

  @override
  String get badgeGoalHint => 'تحقيق هدف اليوم في 7 أيام مختلفة.';

  @override
  String get badgeEarned => 'تم الحصول عليها';

  @override
  String get badgeLocked => 'لم يُحصَل عليها بعد';

  @override
  String get badgesTitle => 'الشارات';

  @override
  String badgesCount(int count, int total) {
    return '$count من $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'بلوغ المستوى $level';
  }

  @override
  String get rewardLevelBody =>
      'الانتظام يؤتي ثماره. التمارين الأصعب تمنح نقاط خبرة أكثر.';

  @override
  String rewardTierTitle(String tier) {
    return 'بلوغ درجة «$tier»';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: ارتقاء درجة في الإتقان.';
  }

  @override
  String rewardGoalBody(int xp) {
    return '$xp XP اليوم. العودة غدًا تحافظ على السلسلة.';
  }

  @override
  String get rewardAlso => 'تم الحصول أيضًا على';

  @override
  String get studyHeader => 'الدراسة';

  @override
  String get examDate => 'موعد الاختبار';

  @override
  String get sessionLengthSetting => 'المدة المعتادة للجلسة';

  @override
  String reminderHint(String time) {
    return 'إشعار في الساعة $time في الأيام التي لم تتم فيها الدراسة بعد.';
  }

  @override
  String get reminderAt => 'وقت التذكير';

  @override
  String get soundHeader => 'الصوت';

  @override
  String get soundEffects => 'المؤثرات الصوتية';

  @override
  String get soundEffectsHint =>
      'أصوات هادئة للإجابات الصحيحة والوحدات المكتملة والمستويات الجديدة.';

  @override
  String get studyMusic => 'موسيقى للتركيز';

  @override
  String get studyMusicHint =>
      'موسيقى لو-فاي خفيفة أثناء التمارين. تتوقف مؤقتًا عند تشغيل مقاطع الاستماع وأثناء التحدث.';

  @override
  String get reminderChannel => 'تذكيرات الدراسة';

  @override
  String get reminderChannelHint => 'تذكير واحد يوميًا في الوقت المختار.';

  @override
  String get reminderTitle => 'جلسة TOEFL جاهزة';

  @override
  String reminderBody(String duration) {
    return 'جلسة مدتها $duration اليوم تكفي لمواصلة التقدم.';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'للحفاظ على سلسلة $count يوم تكفي جلسة قصيرة.',
      many: 'للحفاظ على سلسلة $count يومًا تكفي جلسة قصيرة.',
      few: 'للحفاظ على سلسلة $count أيام تكفي جلسة قصيرة.',
      two: 'للحفاظ على سلسلة يومين تكفي جلسة قصيرة.',
      one: 'للحفاظ على سلسلة يوم واحد تكفي جلسة قصيرة.',
      zero: 'تكفي جلسة قصيرة لبدء سلسلة جديدة.',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'الاختبار بعد $days يوم: جلسة اليوم جاهزة.',
      many: 'الاختبار بعد $days يومًا: جلسة اليوم جاهزة.',
      few: 'الاختبار بعد $days أيام: جلسة اليوم جاهزة.',
      two: 'الاختبار بعد يومين: جلسة اليوم جاهزة.',
      one: 'الاختبار غدًا: جلسة اليوم جاهزة.',
      zero: 'يوم الاختبار: تكفي مراجعة خفيفة. بالتوفيق!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'أهلًا من جديد';

  @override
  String get diagnosticResumeBody =>
      'اختبار تحديد المستوى متوقف مؤقتًا. الإجابات محفوظة، ويمكن المتابعة من حيث توقّف الاختبار.';

  @override
  String diagnosticProgress(int done, int total) {
    return 'التمارين المنجزة: $done / $total';
  }

  @override
  String get diagnosticResume => 'استئناف الاختبار';

  @override
  String get levelTestTitle => 'اختبار تحديد المستوى';

  @override
  String get levelTestStart => 'بدء الاختبار';

  @override
  String minutesAbout(int minutes) {
    return 'نحو $minutes د';
  }

  @override
  String get welcomeWhyLevel => 'المستوى في كل مهارة من المهارات الأربع';

  @override
  String get welcomeWhyProgram => 'برنامج مبنيّ حول موعد الاختبار';

  @override
  String get welcomeWhyUnique =>
      'اختبار يُسحب خصيصًا لكل متعلّم: لا يتشابه اختباران';

  @override
  String get diagnosticPauseTitle => 'إيقاف الاختبار مؤقتًا؟';

  @override
  String get diagnosticPauseBody =>
      'الإجابات محفوظة. سيُستأنف الاختبار من هذا التمرين، بالأسئلة نفسها.';

  @override
  String get diagnosticPauseStay => 'المتابعة';

  @override
  String get diagnosticPauseLeave => 'إيقاف مؤقت';

  @override
  String get buildMyProgram => 'إعداد برنامجي';

  @override
  String get programFollowsAnalyses =>
      'ما زالت إجابات الكتابة والتحدث قيد التحليل. سيأخذها البرنامج في الحسبان فور جاهزيتها.';

  @override
  String get goalDateTitle => 'متى موعد الاختبار؟';

  @override
  String get goalDateBody =>
      'يعدّ البرنامج تنازليًا حتى ذلك اليوم: المنهجية أولًا، ثم اختبارات محاكاة كاملة في الأسابيع الأخيرة.';

  @override
  String get goalDatePick => 'اختيار التاريخ';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'بعد $months شهر',
      many: 'بعد $months شهرًا',
      few: 'بعد $months أشهر',
      two: 'بعد شهرين',
      one: 'بعد شهر واحد',
      zero: 'بعد $months شهر',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'لا يوجد موعد بعد';

  @override
  String get goalNoDateHint =>
      'يسير البرنامج أسبوعًا بعد أسبوع، ويمكن إضافة الموعد بعد التسجيل في الاختبار.';

  @override
  String get goalTargetTitle => 'ما الدرجة المستهدفة؟';

  @override
  String get goalTargetBody =>
      'يُنصح بالتحقق من الدرجة التي تطلبها الجامعة أو جهة العمل، ثم اختيارها.';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'نحو $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'المستوى الحالي: $band';
  }

  @override
  String get goalTimeTitle => 'كم من الوقت يوميًا؟';

  @override
  String get goalTimeBody =>
      'يُنصح باختيار وقت يمكن الالتزام به كل يوم، ويمكن تغييره قبل كل جلسة.';

  @override
  String get programCreate => 'إنشاء برنامجي';

  @override
  String get programUpdate => 'تحديث برنامجي';

  @override
  String get programBuildingResults => 'قراءة النتائج…';

  @override
  String get programBuildingWeeks => 'تخطيط الأسابيع…';

  @override
  String get programBuildingReady => 'البرنامج جاهز';

  @override
  String get programTitle => 'برنامجي';

  @override
  String get programEdit => 'تغيير الهدف';

  @override
  String get programThisWeek => 'هذا الأسبوع';

  @override
  String programWeekOf(int week, int total) {
    return 'الأسبوع $week من $total';
  }

  @override
  String programFocus(String skill) {
    return 'تركيز الأسبوع: $skill';
  }

  @override
  String get programUpcoming => 'الأسابيع القادمة';

  @override
  String get programCountdown => 'الأيام المتبقية حتى الاختبار';

  @override
  String programExamOn(String date) {
    return 'موعد الاختبار: $date';
  }

  @override
  String get programOpenTitle => 'البرنامج، أسبوعًا بعد أسبوع';

  @override
  String get programOpenBody =>
      'بإضافة موعد الاختبار، يبدأ البرنامج العدّ التنازلي حتى ذلك اليوم.';

  @override
  String get programTodayBand => 'الآن';

  @override
  String get programGoalBand => 'الهدف';

  @override
  String programPace(String time) {
    return '$time يوميًا. تتبع كل جلسة خطة اليوم.';
  }

  @override
  String get programAmbitious =>
      'الهدف طموح بالنسبة إلى الوقت المتبقي. يُنصح بالحفاظ على وتيرة منتظمة، أو تأجيل موعد الاختبار إن أمكن.';

  @override
  String get programReached =>
      'تم بلوغ المستوى المستهدف بالفعل. يحافظ البرنامج عليه ويبني هامش أمان.';

  @override
  String get phaseFoundations => 'الأساسيات';

  @override
  String get phaseStrengthening => 'التعزيز';

  @override
  String get phaseSimulation => 'اختبارات المحاكاة';

  @override
  String get phaseFinalStretch => 'المرحلة الأخيرة';

  @override
  String get phaseFoundationsHint =>
      'تمارين موجّهة قصيرة على أضعف المهارات، لتعلّم المنهجية.';

  @override
  String get phaseStrengtheningHint =>
      'تمارين أطول وأقسام بتوقيت، مع مراجعة الأخطاء.';

  @override
  String get phaseSimulationHint =>
      'ظروف الاختبار الحقيقي: أقسام بتوقيت واختبار تجريبي كامل كل أسبوع.';

  @override
  String get phaseFinalStretchHint =>
      'تدريب خفيف ومنتظم للوصول إلى يوم الاختبار براحة وثقة.';

  @override
  String get homeWeekDone => 'اكتملت خطة هذا الأسبوع';

  @override
  String get myGoal => 'هدفي';
}
