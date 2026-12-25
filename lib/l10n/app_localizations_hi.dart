// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'होम';

  @override
  String get navPractice => 'अभ्यास';

  @override
  String get navCoach => 'AI कोच';

  @override
  String get navStats => 'प्रगति';

  @override
  String get navSettings => 'सेटिंग';

  @override
  String get actionContinue => 'जारी रखें';

  @override
  String get actionNext => 'आगे';

  @override
  String get actionPrevious => 'पीछे';

  @override
  String get actionSubmit => 'जमा करें';

  @override
  String get actionCancel => 'रद्द करें';

  @override
  String get actionRetry => 'फिर कोशिश करें';

  @override
  String get actionStart => 'शुरू करें';

  @override
  String get actionSkip => 'छोड़ें';

  @override
  String get backToDashboard => 'होम पर लौटें';

  @override
  String get pedagogicalEstimate => 'अभ्यास के लिए अनुमानित स्कोर';

  @override
  String get notOfficial => 'अनुमानित स्कोर • आधिकारिक नहीं';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'लगभग $score / 120 (2026 स्केल)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return 'लेवल $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'लेवल $level/5';
  }

  @override
  String get adaptive => 'अनुकूली';

  @override
  String get quitTitle => 'यह अभ्यास छोड़ें?';

  @override
  String get quitBody => 'आपके जवाब सेव नहीं होंगे।';

  @override
  String get quitLeave => 'छोड़ें';

  @override
  String get quitStay => 'यहीं रहें';

  @override
  String get loadError => 'सामग्री लोड नहीं हो सकी।';

  @override
  String get skillReading => 'रीडिंग';

  @override
  String get skillListening => 'लिसनिंग';

  @override
  String get skillWriting => 'राइटिंग';

  @override
  String get skillSpeaking => 'स्पीकिंग';

  @override
  String get taskDescCompleteTheWords =>
      'पैराग्राफ़ के शब्दों में छूटे हुए अक्षर भरें।';

  @override
  String get taskDescReadDailyLife =>
      'रोज़मर्रा के छोटे पाठ: सूचनाएँ, संदेश, समय-सारणी।';

  @override
  String get taskDescReadAcademicPassage =>
      'लगभग 200 शब्दों का अकादमिक पाठ, 5 प्रश्न।';

  @override
  String get taskDescListenChooseResponse =>
      'एक वाक्य सुनें और सबसे सही जवाब चुनें।';

  @override
  String get taskDescListenConversation => 'एक छोटी बातचीत, 2 प्रश्न।';

  @override
  String get taskDescListenAnnouncement =>
      'कैंपस या कक्षा की एक घोषणा, 2 प्रश्न।';

  @override
  String get taskDescListenAcademicTalk => 'एक छोटा व्याख्यान, 4 प्रश्न।';

  @override
  String get taskDescBuildSentence =>
      'शब्दों को क्रम में लगाकर सही जवाब बनाएँ।';

  @override
  String get taskDescWriteEmail => '7 मिनट में एक ईमेल लिखें।';

  @override
  String get taskDescAcademicDiscussion =>
      '10 मिनट में कक्षा की चर्चा में हिस्सा लें।';

  @override
  String get taskDescListenAndRepeat =>
      '7 वाक्य ठीक वैसे ही दोहराएँ जैसे सुनाई दें।';

  @override
  String get taskDescTakeInterview =>
      'इंटरव्यू के 4 प्रश्नों के जवाब दें, हर एक के लिए 45 सेकंड।';

  @override
  String get blockerTimeManagement => 'समय प्रबंधन';

  @override
  String get blockerFluency => 'प्रवाह';

  @override
  String get blockerArgumentation => 'तर्क';

  @override
  String get blockerOrganization => 'संरचना';

  @override
  String get blockerVocabulary => 'शब्दावली';

  @override
  String get blockerGrammar => 'व्याकरण';

  @override
  String get blockerDetailComprehension => 'विवरण की समझ';

  @override
  String get blockerInference => 'निष्कर्ष निकालना';

  @override
  String get blockerSocialConventions => 'लहजा और शिष्टाचार';

  @override
  String get blockerIntelligibility => 'साफ़ उच्चारण';

  @override
  String get blockerTipTimeManagement =>
      'समय खत्म हो जाता है या आखिर में जल्दबाज़ी करनी पड़ती है। टाइमर के साथ अभ्यास करें और अटकाने वाले प्रश्न को छोड़कर आगे बढ़ें।';

  @override
  String get blockerTipFluency =>
      'रुकावटों और भराव शब्दों से आपके जवाब छोटे हो जाते हैं। तय समय तक बिना रुके बोलने का अभ्यास करें।';

  @override
  String get blockerTipArgumentation =>
      'अपनी राय साफ़ बताएँ, फिर उसे एक कारण और एक ठोस उदाहरण से मज़बूत करें।';

  @override
  String get blockerTipOrganization =>
      'विचारों को संयोजक शब्दों से जोड़ें और हर वाक्य में एक ही मुख्य बात रखें।';

  @override
  String get blockerTipVocabulary =>
      'अनजान शब्द समझने में रुकावट डालते हैं। शब्दों को संदर्भ में सीखें और पर्यायवाची शब्दों का इस्तेमाल करें।';

  @override
  String get blockerTipGrammar =>
      'व्याकरण की गलतियाँ सटीकता घटाती हैं। क्रिया के रूप, कर्ता-क्रिया का मेल और शब्द-क्रम जाँचें।';

  @override
  String get blockerTipDetailComprehension =>
      'कुछ खास विवरण छूट जाते हैं। विकल्प चुनने से पहले ठीक वह वाक्य ढूँढें जिसमें जवाब है।';

  @override
  String get blockerTipInference =>
      'छिपे हुए अर्थ वाले प्रश्नों में गलती होती है। सिर्फ़ यह न देखें कि क्या कहा गया, यह भी सोचें कि वक्ता का इशारा किस ओर है।';

  @override
  String get blockerTipSocialConventions =>
      'पढ़ने वाले के हिसाब से लहजा चुनें: अभिवादन, विनम्र अनुरोध और समापन।';

  @override
  String get blockerTipIntelligibility =>
      'कुछ शब्द पहचाने नहीं गए। साफ़ और एक जैसी गति से बोलें।';

  @override
  String get focusTargetedDrill => 'लक्षित अभ्यास';

  @override
  String get focusGuidedPractice => 'गाइडेड अभ्यास';

  @override
  String get focusCoachTask => 'AI कोच वाला टास्क';

  @override
  String get focusTimedSection => 'समयबद्ध सेक्शन';

  @override
  String get focusReview => 'साप्ताहिक दोहराव';

  @override
  String hello(String name) {
    return 'नमस्ते, $name';
  }

  @override
  String get helloNoName => 'नमस्ते';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '$count दिन',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन से लगातार अभ्यास',
      one: '$count दिन से लगातार अभ्यास',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'दोहरा अनुमानित स्कोर';

  @override
  String get noScoreYet =>
      'अपना पहला अनुमानित स्कोर पाने के लिए लेवल टेस्ट दें।';

  @override
  String get notAssessed => 'अभी आकलन नहीं हुआ';

  @override
  String get markDayDone => 'पूरा हुआ चिह्नित करें';

  @override
  String get practiceTitle => 'कौशल अभ्यास';

  @override
  String get practiceForYou => 'आपके लिए सुझाव';

  @override
  String get modeGuided => 'गाइडेड अभ्यास';

  @override
  String get modeTimed => 'समयबद्ध सेक्शन';

  @override
  String get guidedHelp => 'संकेत, ट्रांसक्रिप्ट और हर जवाब के बाद व्याख्या।';

  @override
  String get timedHelp =>
      'आधिकारिक समय सीमा। रीडिंग और लिसनिंग में मॉड्यूल 1 और मॉड्यूल 2 के बीच कठिनाई बदलती है।';

  @override
  String startSection(String skill) {
    return '$skill सेक्शन शुरू करें';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'लगभग $minutes मिनट • $items टास्क';
  }

  @override
  String get coachBadge => 'AI कोच';

  @override
  String questionOf(int current, int total) {
    return 'प्रश्न $current / $total';
  }

  @override
  String get showHint => 'संकेत दिखाएँ';

  @override
  String get hint => 'संकेत';

  @override
  String get answerCorrect => 'सही';

  @override
  String get answerIncorrect => 'सही नहीं';

  @override
  String get explanation => 'व्याख्या';

  @override
  String blockerLabel(String blocker) {
    return 'कमज़ोरी: $blocker';
  }

  @override
  String get checkAnswer => 'जाँचें';

  @override
  String get seeResults => 'नतीजे देखें';

  @override
  String get timeLeft => 'बचा समय';

  @override
  String get completeWordsInstruction => 'छूटे हुए अक्षर भरकर पाठ पूरा करें।';

  @override
  String gapSemantics(String start) {
    return '$start के बाद छूटे हुए अक्षर';
  }

  @override
  String get playAudio => 'चलाएँ';

  @override
  String get pauseAudio => 'रोकें';

  @override
  String get replayAudio => 'फिर से सुनें';

  @override
  String get listenOnce => 'समयबद्ध मोड: ऑडियो सिर्फ़ एक बार चलता है।';

  @override
  String speedLabel(String value) {
    return 'गति ${value}x';
  }

  @override
  String get viewTranscript => 'ट्रांसक्रिप्ट देखें (गाइडेड मोड)';

  @override
  String get hideTranscript => 'ट्रांसक्रिप्ट छिपाएँ';

  @override
  String get listenFirst => 'पहले ऑडियो सुनें, फिर प्रश्नों के जवाब दें।';

  @override
  String get nowPlaying => 'चल रहा है…';

  @override
  String get audioDone => 'ऑडियो खत्म हुआ';

  @override
  String get ttsUnavailable =>
      'ऑडियो नहीं चल सका। फ़ोन की सेटिंग में टेक्स्ट-टू-स्पीच इंजन जाँचें।';

  @override
  String get buildSentenceInstruction =>
      'जवाब पूरा करने के लिए शब्दों पर क्रम से टैप करें। एक शब्द इस्तेमाल नहीं होगा।';

  @override
  String get clearAnswer => 'मिटाएँ';

  @override
  String itemOf(int current, int total) {
    return 'आइटम $current / $total';
  }

  @override
  String get yourAnswer => 'आपका जवाब';

  @override
  String get correctAnswer => 'सही जवाब';

  @override
  String get noAnswer => 'कोई जवाब नहीं';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count शब्द',
      one: '$count शब्द',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words शब्द';
  }

  @override
  String get draftSaved => 'ड्राफ़्ट फ़ोन पर सेव हो गया';

  @override
  String get submitToCoach => 'AI कोच से विश्लेषण कराएँ';

  @override
  String get emailTo => 'प्रति';

  @override
  String get emailSubject => 'विषय';

  @override
  String get inYourEmail => 'आपके ईमेल में:';

  @override
  String get writeHere => 'लिखना शुरू करें…';

  @override
  String get professorQuestion => 'प्रोफ़ेसर का प्रश्न';

  @override
  String get classmates => 'सहपाठी';

  @override
  String get submitEmptyTitle => 'छोटा जवाब जमा करें?';

  @override
  String get submitEmptyBody =>
      'आपका जवाब सुझाई गई लंबाई से छोटा है। छोटे जवाबों को कम अंक मिलते हैं।';

  @override
  String get repeatInstruction =>
      'हर वाक्य सुनें, फिर उसे ठीक वैसे ही दोहराएँ जैसे सुनाई दिया।';

  @override
  String sentenceOf(int current, int total) {
    return 'वाक्य $current / $total';
  }

  @override
  String get listenNow => 'सुनिए…';

  @override
  String get recordingTapToFinish =>
      'रिकॉर्डिंग जारी… खत्म करने के लिए टैप करें';

  @override
  String get sttReady => 'फ़ोन पर बोली पहचानने की सुविधा तैयार है';

  @override
  String get sttUnavailable =>
      'बोली पहचानने की सुविधा उपलब्ध नहीं है। माइक्रोफ़ोन की अनुमति दें और अंग्रेज़ी का ऑफ़लाइन वॉइस पैक इंस्टॉल करें।';

  @override
  String get weHeard => 'हमने सुना';

  @override
  String get missingWords => 'छूटे हुए शब्द';

  @override
  String get nothingHeard => 'कुछ सुनाई नहीं दिया।';

  @override
  String get interviewInstruction =>
      'हर प्रश्न का जितना हो सके पूरा जवाब दें। हर प्रश्न के लिए 45 सेकंड हैं।';

  @override
  String get getReady => 'तैयार हो जाइए…';

  @override
  String repeatScore(String score) {
    return 'स्कोर $score / 5';
  }

  @override
  String get modelAnswer => 'आदर्श उत्तर';

  @override
  String get resultsTitle => 'नतीजे';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'अनुमानित बैंड';

  @override
  String levelUp(int level) {
    return 'लेवल बढ़ा: अगला अभ्यास लेवल $level पर होगा।';
  }

  @override
  String levelDown(int level) {
    return 'मज़बूती के लिए अगला अभ्यास लेवल $level पर होगा।';
  }

  @override
  String levelSame(int level) {
    return 'अगला अभ्यास भी लेवल $level पर होगा।';
  }

  @override
  String get reviewAnswers => 'अपने जवाब देखें';

  @override
  String get practiseAgain => 'फिर से अभ्यास करें';

  @override
  String get allCorrect => 'सभी जवाब सही हैं।';

  @override
  String get feedbackTitle => 'AI कोच का फ़ीडबैक';

  @override
  String get onDeviceBadge => 'ऑफ़लाइन विश्लेषण पैक';

  @override
  String get rulesBadge => 'नियम-आधारित स्कोरिंग';

  @override
  String taskScore(String score) {
    return 'टास्क स्कोर $score / 5';
  }

  @override
  String get whatWentWell => 'क्या अच्छा रहा';

  @override
  String get priorityImprovements => 'प्राथमिक सुधार';

  @override
  String get modelReformulation => 'आदर्श पुनर्लेखन';

  @override
  String get copy => 'कॉपी करें';

  @override
  String get copied => 'कॉपी हो गया';

  @override
  String get addToPlan => 'मेरे प्रोग्राम में जोड़ें';

  @override
  String get addedToPlan =>
      'अब आपका प्रोग्राम इन्हीं प्राथमिकताओं पर ध्यान देगा।';

  @override
  String get feedbackLanguageNote =>
      'आदर्श उत्तर अंग्रेज़ी में ही रहता है, जो टेस्ट की भाषा है।';

  @override
  String get coachTitle => 'AI कोच';

  @override
  String get coachIntro =>
      'आपकी राइटिंग और स्पीकिंग पर TOEFL रूब्रिक के अनुसार फ़ीडबैक: खूबियाँ, 2–3 प्राथमिकताएँ और एक आदर्श उत्तर।';

  @override
  String get modelReady => 'डाउनलोड हो गया, इस्तेमाल के लिए तैयार';

  @override
  String get modelNotInstalled => 'डाउनलोड नहीं हुआ';

  @override
  String modelDownloading(int percent) {
    return 'डाउनलोड हो रहा है… $percent%';
  }

  @override
  String get modelErrorWifi =>
      'डाउनलोड के लिए Wi-Fi से जुड़ें या “सिर्फ़ Wi-Fi” बंद करें।';

  @override
  String get modelErrorFailed =>
      'डाउनलोड नहीं हो सका। कनेक्शन जाँचकर फिर कोशिश करें।';

  @override
  String get modelErrorDevice =>
      'यह फ़ोन ऑफ़लाइन विश्लेषण पैक नहीं चला सकता। आपके जवाब नियम-आधारित स्कोरिंग से जाँचे जाएँगे।';

  @override
  String get usingRules =>
      'पैक तैयार होने तक आपके जवाब नियम-आधारित स्कोरिंग से जाँचे जाएँगे।';

  @override
  String get coachedTasks => 'जाँचे गए टास्क';

  @override
  String get recurringBlockers => 'बार-बार आने वाली कमज़ोरियाँ';

  @override
  String get noBlockers => 'अभी कोई कमज़ोरी नहीं मिली।';

  @override
  String get recentFeedback => 'हाल का फ़ीडबैक';

  @override
  String get noFeedback =>
      'पहला फ़ीडबैक पाने के लिए राइटिंग या स्पीकिंग का कोई टास्क जमा करें।';

  @override
  String get downloadModel => 'पैक डाउनलोड करें';

  @override
  String get welcomeTitle => 'अपना TOEFL लेवल जानें';

  @override
  String get welcomeBody =>
      'एक बार लेवल टेस्ट दें: यह चारों कौशलों को मापता है और परीक्षा के दिन तक आपके लिए खास प्रोग्राम बनाता है।';

  @override
  String get yourName => 'आपका नाम';

  @override
  String get diagnosticCardBody =>
      '2026 के TOEFL iBT फ़ॉर्मेट में रीडिंग, लिसनिंग, राइटिंग और स्पीकिंग।';

  @override
  String partOf(int current, int total) {
    return 'भाग $current / $total';
  }

  @override
  String get diagnosticSaving => 'आपका शुरुआती स्तर निकाला जा रहा है…';

  @override
  String get baselineTitle => 'आपका शुरुआती स्तर';

  @override
  String get diagnosticComplete => 'लेवल टेस्ट पूरा हुआ';

  @override
  String get priorityBlocker => 'सबसे बड़ी कमज़ोरी';

  @override
  String get startingLevels => 'अनुकूली अभ्यास के शुरुआती लेवल तय हो गए।';

  @override
  String get statsTitle => 'प्रगति';

  @override
  String get scoreEvolution => 'स्कोर में बदलाव';

  @override
  String get last30Days => 'पिछले 30 दिन';

  @override
  String get notEnoughData => 'कुछ अभ्यास करने के बाद आपका ग्राफ़ दिखेगा।';

  @override
  String get skillMastery => 'कौशल पर पकड़';

  @override
  String get recentSessions => 'हाल के अभ्यास';

  @override
  String get showMore => 'और दिखाएँ';

  @override
  String get noSessions => 'अभी कोई अभ्यास नहीं हुआ।';

  @override
  String get today => 'आज';

  @override
  String get yesterday => 'कल';

  @override
  String targetBand(String band) {
    return 'लक्ष्य $band';
  }

  @override
  String chartSemantics(String band) {
    return 'पिछले 30 दिनों का कुल बैंड, सबसे नया $band';
  }

  @override
  String get settingsTitle => 'सेटिंग';

  @override
  String get offlineCoach => 'ऑफ़लाइन विश्लेषण पैक';

  @override
  String get packStandardHint =>
      'सबसे अच्छा फ़ीडबैक। 8 GB या ज़्यादा RAM वाले फ़ोन के लिए।';

  @override
  String get packCompactHint => 'कम मेमोरी वाले फ़ोन के लिए हल्का पैक।';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'सिर्फ़ Wi-Fi पर डाउनलोड करें';

  @override
  String get verifyModel => 'जाँचें';

  @override
  String get removeModel => 'हटाएँ';

  @override
  String get removeModelConfirm =>
      'इस फ़ोन से पैक हटाएँ? इसे बाद में फिर डाउनलोड किया जा सकता है।';

  @override
  String get preferences => 'पसंद';

  @override
  String get language => 'भाषा';

  @override
  String get languageSystem => 'सिस्टम की भाषा';

  @override
  String get displayName => 'नाम';

  @override
  String get reminderTime => 'रोज़ाना अभ्यास रिमाइंडर';

  @override
  String get explanationsInEnglish => 'व्याख्याएँ अंग्रेज़ी में दिखाएँ';

  @override
  String get explanationsInEnglishHint =>
      'संकेत, व्याख्याएँ और कोच का फ़ीडबैक ऐप की भाषा के बजाय अंग्रेज़ी में दिखते हैं। टेस्ट हमेशा अंग्रेज़ी में रहता है।';

  @override
  String get ruleFallback => 'नियम-आधारित बैकअप स्कोरिंग';

  @override
  String get ruleFallbackHint =>
      'मॉडल उपलब्ध न होने पर जवाबों को रूब्रिक से जाँचता है।';

  @override
  String get about => 'ऐप के बारे में';

  @override
  String versionLabel(String version) {
    return 'वर्ज़न $version';
  }

  @override
  String get trademark =>
      'TOEFL और TOEFL iBT, ETS के पंजीकृत ट्रेडमार्क हैं। TOEFL MASTER एक स्वतंत्र शैक्षिक ऐप है, जिसे ETS का समर्थन या मंज़ूरी प्राप्त नहीं है।';

  @override
  String get estimateDisclaimer =>
      'स्कोर अभ्यास के लिए अनुमान हैं, ये TOEFL के आधिकारिक स्कोर नहीं हैं।';

  @override
  String get retakeDiagnostic => 'लेवल टेस्ट फिर से दें';

  @override
  String get resetProgress => 'प्रगति रीसेट करें';

  @override
  String get resetConfirm => 'सभी सेशन, लेवल और आपका प्रोग्राम मिटाएँ?';

  @override
  String get resetAction => 'रीसेट करें';

  @override
  String moduleLabel(int module) {
    return 'मॉड्यूल $module';
  }

  @override
  String get adaptiveEasier => 'अनुकूली: आसान';

  @override
  String get adaptiveHarder => 'अनुकूली: कठिन';

  @override
  String get adaptiveSame => 'अनुकूली: वही लेवल';

  @override
  String moduleComplete(int module) {
    return 'मॉड्यूल $module पूरा हुआ';
  }

  @override
  String get module2Intro =>
      'मॉड्यूल 2, मॉड्यूल 1 में आपके प्रदर्शन के अनुसार बदलता है।';

  @override
  String get sectionComplete => 'सेक्शन पूरा हुआ';

  @override
  String sectionBand(String skill) {
    return '$skill सेक्शन';
  }

  @override
  String get showTable => 'डेटा टेबल दिखाएँ';

  @override
  String get showChart => 'ग्राफ़ दिखाएँ';

  @override
  String get progressHeader => 'प्रगति';

  @override
  String get modelChoiceLabel => 'पैक वर्ज़न';

  @override
  String get nameNotSet => 'सेट नहीं है';

  @override
  String get actionSave => 'सेव करें';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'TOEFL iBT के लिए आपका अपना कोच';

  @override
  String get loginTitle => 'स्वागत है';

  @override
  String get loginBody =>
      'शुरू करने के लिए अपने Google खाते से साइन इन करें। आपकी प्रगति और प्लान सुरक्षित रहते हैं और हर फ़ोन पर आपके साथ रहते हैं।';

  @override
  String get loginBenefitSync =>
      'प्रगति सेव होती है और आपके फ़ोनों के बीच सिंक होती है';

  @override
  String get loginBenefitPlan => 'आपके लिए खास प्रोग्राम, परीक्षा के दिन तक';

  @override
  String get loginBenefitAlerts => 'नए अभ्यास और पाठ आते ही सूचना';

  @override
  String get loginOffline =>
      'इंटरनेट कनेक्शन नहीं है। साइन इन के लिए इंटरनेट चाहिए; उसके बाद ऐप ऑफ़लाइन भी चलता है।';

  @override
  String get sessionExpired =>
      'आपका सेशन खत्म हो गया। फिर से साइन इन करें: इस फ़ोन पर आपकी प्रगति बनी रहेगी।';

  @override
  String get accountHeader => 'खाता और सिंक';

  @override
  String get signInGoogle => 'Google के साथ जारी रखें';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'साइन इन नहीं हो सका: $reason';
  }

  @override
  String get syncNow => 'अभी सिंक करें';

  @override
  String syncLast(String time) {
    return 'पिछला सिंक: $time';
  }

  @override
  String get syncNever => 'अभी तक सिंक नहीं हुआ';

  @override
  String get syncRunning => 'सिंक हो रहा है…';

  @override
  String get syncOffline =>
      'इंटरनेट नहीं है। आपके अभ्यास इस फ़ोन पर सेव हैं और बाद में सिंक होंगे।';

  @override
  String get syncFailed => 'सिंक नहीं हो सका। ऐप अपने आप फिर कोशिश करेगा।';

  @override
  String get signOut => 'साइन आउट करें';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count नतीजे अभी सर्वर पर नहीं भेजे गए हैं। अभी साइन आउट करने पर ये इस फ़ोन से मिट जाएँगे।',
      one:
          '$count नतीजा अभी सर्वर पर नहीं भेजा गया है। अभी साइन आउट करने पर यह इस फ़ोन से मिट जाएगा।',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'फिर भी साइन आउट करें';

  @override
  String get deleteAccount => 'मेरा खाता मिटाएँ';

  @override
  String get deleteAccountConfirm =>
      'अपना खाता और सर्वर पर मौजूद सारी प्रगति मिटाएँ? इसे वापस नहीं लाया जा सकता।';

  @override
  String get deleteAccountFailed =>
      'खाता नहीं मिटाया जा सका। कनेक्शन जाँचकर फिर कोशिश करें।';

  @override
  String get resetNeedsNetwork =>
      'खाते की प्रगति रीसेट करने के लिए इंटरनेट से जुड़ें।';

  @override
  String get notificationsTitle => 'सूचनाएँ';

  @override
  String get notificationsEmpty =>
      'अभी कोई सूचना नहीं। नए पाठ और अभ्यास यहाँ दिखेंगे।';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सूचनाएँ, $count अपठित',
      one: 'सूचनाएँ, $count अपठित',
      zero: 'सूचनाएँ',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'खोलें';

  @override
  String get newContentTitle => 'नई सामग्री उपलब्ध';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नई सामग्रियाँ तैयार हैं।',
      one: '$count नई सामग्री तैयार है।',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'पाठ';

  @override
  String get coursesEmpty =>
      'अभी कोई पाठ नहीं। ऑनलाइन होने पर ये अपने आप डाउनलोड होंगे।';

  @override
  String get coursesEntry => 'पाठ और तरीके';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पाठ, ऑफ़लाइन भी पढ़ें',
      one: '$count पाठ, ऑफ़लाइन भी पढ़ें',
      zero: 'ऑनलाइन होने पर डाउनलोड होंगे',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'साफ़ राय';

  @override
  String get fbClearPositionBody =>
      'आपने शुरुआत में ही अपनी राय बता दी, जिससे पोस्ट को समझना आसान है।';

  @override
  String get fbJoinDiscussionTitle => 'आपने चर्चा में हिस्सा लिया';

  @override
  String get fbJoinDiscussionBody =>
      'सहपाठी की पोस्ट का ज़िक्र करने से पता चलता है कि आप सच में बातचीत में शामिल हैं।';

  @override
  String get fbConcreteSupportTitle => 'ठोस आधार';

  @override
  String get fbConcreteSupportBody =>
      'आपके उदाहरण या विवरण तर्क को विश्वसनीय बनाते हैं।';

  @override
  String get fbEveryPointCoveredTitle => 'हर बिंदु शामिल';

  @override
  String get fbEveryPointCoveredBody =>
      'आपका ईमेल टास्क में माँगी गई हर बात का जवाब देता है।';

  @override
  String get fbPoliteRequestsTitle => 'विनम्र अनुरोध';

  @override
  String get fbPoliteRequestsBody =>
      '“Could you…” जैसे वाक्यांश पढ़ने वाले के लिए सही लहजा बनाए रखते हैं।';

  @override
  String get fbLinkedIdeasTitle => 'जुड़े हुए विचार';

  @override
  String get fbLinkedIdeasBody =>
      'आपने वाक्यों को जोड़ने के लिए अलग-अलग संयोजक शब्दों का इस्तेमाल किया।';

  @override
  String get fbWellDevelopedTitle => 'अच्छा विस्तार';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words शब्द',
      one: '$words शब्द',
    );
    return '$_temp0 के साथ, आपका जवाब इस टास्क की न्यूनतम सीमा से आगे है।';
  }

  @override
  String get fbCompletedTaskTitle => 'आपने टास्क पूरा किया';

  @override
  String get fbCompletedTaskBody =>
      'समय के दबाव में पूरा जवाब लिखना पहला कदम है। अब इसे और मज़बूत बनाएँ।';

  @override
  String get fbCoverBulletsTitle => 'हर बिंदु का जवाब दें';

  @override
  String get fbCoverBulletsBody =>
      'परीक्षक देखते हैं कि ईमेल में माँगी गई तीनों बातें हैं या नहीं। हर बात पर कम से कम एक वाक्य लिखें।';

  @override
  String get fbOpenGreetingTitle => 'अभिवादन से शुरू करें';

  @override
  String get fbOpenGreetingBody =>
      '“Dear…” या “Hi…” से शुरू करें और उसके बाद पढ़ने वाले का नाम या पद लिखें।';

  @override
  String get fbCloseEmailTitle => 'ईमेल ठीक से खत्म करें';

  @override
  String get fbCloseEmailBody =>
      '“Thank you for your help. Best regards,” जैसे वाक्य और अपने नाम से खत्म करें।';

  @override
  String get fbOpinionFirstTitle => 'पहले अपनी राय दें';

  @override
  String get fbOpinionFirstBody =>
      'प्रोफ़ेसर के प्रश्न का जवाब देने वाले एक वाक्य से शुरू करें, जैसे “I believe…”।';

  @override
  String get fbAddExampleTitle => 'एक ठोस उदाहरण जोड़ें';

  @override
  String get fbAddExampleBody =>
      'अपने मुख्य कारण को “For example” से शुरू होने वाले किसी ठोस उदाहरण से मज़बूत करें।';

  @override
  String get fbRespondClassmateTitle => 'किसी सहपाठी को जवाब दें';

  @override
  String fbRespondClassmateBody(String name) {
    return '$name के विचार का ज़िक्र करें, फिर सहमति जताएँ या बताएँ कि आपकी राय अलग क्यों है।';
  }

  @override
  String get fbDevelopAnswerTitle => 'अपना जवाब बढ़ाएँ';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words शब्द',
      one: '$words शब्द',
    );
    return 'कम से कम $_temp0 का लक्ष्य रखें: एक कारण जोड़ें और बताएँ कि वह क्यों मायने रखता है।';
  }

  @override
  String get fbVaryTransitionsTitle => 'संयोजक शब्द बदलते रहें';

  @override
  String fbVaryTransitionsBody(String word) {
    return 'आपने “$word” कई बार दोहराया। “In addition”, “Consequently” या “As a result” भी इस्तेमाल करें।';
  }

  @override
  String get fbCapitalizationTitle => 'कैपिटल अक्षर जाँचें';

  @override
  String get fbCapitalizationBody =>
      'हर वाक्य कैपिटल अक्षर से शुरू करें और “I” हमेशा कैपिटल में लिखें।';

  @override
  String get fbBroadenVocabularyTitle => 'शब्दावली बढ़ाएँ';

  @override
  String get fbBroadenVocabularyBody =>
      'कुछ शब्द बार-बार आते हैं। अपनी शब्दावली की विविधता दिखाने के लिए पर्यायवाची शब्द इस्तेमाल करें।';

  @override
  String get fbConversationalPaceTitle => 'बातचीत जैसी गति';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm शब्द',
      one: '$wpm शब्द',
    );
    return 'प्रति मिनट लगभग $_temp0: स्वाभाविक और समझने में आसान।';
  }

  @override
  String get fbPersonalExamplesTitle => 'अपने उदाहरण';

  @override
  String get fbPersonalExamplesBody =>
      'आपने इंटरव्यू की ज़रूरत के मुताबिक अपने अनुभव से जवाबों को मज़बूत किया।';

  @override
  String get fbClearOpinionsTitle => 'साफ़ राय';

  @override
  String get fbClearOpinionsBody =>
      'राय पूछे जाने पर, आपने समझाने से पहले साफ़ तौर पर अपनी राय बताई।';

  @override
  String get fbFewHesitationsTitle => 'कम हिचकिचाहट';

  @override
  String get fbFewHesitationsBody =>
      '“um” जैसे भराव शब्द कम थे और अर्थ में रुकावट नहीं डालते।';

  @override
  String get fbAnsweredEveryTitle => 'आपने हर प्रश्न का जवाब दिया';

  @override
  String get fbAnsweredEveryBody =>
      'समय के दबाव में बातचीत जारी रखना सबसे ज़रूरी कौशल है। रोज़ ज़ोर से बोलकर अभ्यास करते रहें।';

  @override
  String get fbUseFullTimeTitle => 'पूरे 45 सेकंड इस्तेमाल करें';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds सेकंड',
      one: '$seconds सेकंड',
    );
    return 'आपने हर प्रश्न पर लगभग $_temp0 बात की। हर जवाब में एक कारण और एक उदाहरण जोड़ें।';
  }

  @override
  String get fbBuildFluencyTitle => 'प्रवाह बढ़ाएँ';

  @override
  String get fbBuildFluencyBody =>
      'बोलने की गति धीमी थी। “The main reason is…” जैसी शुरुआती पंक्तियों का तब तक अभ्यास करें जब तक वे अपने आप न निकलने लगें।';

  @override
  String get fbReduceFillersTitle => 'भराव शब्द कम करें';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भराव शब्द',
      one: '$count भराव शब्द',
    );
    return 'हमने $_temp0 गिने। “um” की जगह छोटा-सा ठहराव ज़्यादा आत्मविश्वास भरा लगता है।';
  }

  @override
  String get fbGiveExamplesTitle => 'उदाहरण दें';

  @override
  String get fbGiveExamplesBody =>
      'शुरुआती प्रश्न आपके अनुभव के बारे में हैं: हर बार किसी एक खास पल का वर्णन करें।';

  @override
  String get fbLinkIdeasTitle => 'अपने विचार जोड़ें';

  @override
  String get fbLinkIdeasBody =>
      'वाक्यों के बीच “because”, “for example” और “on the other hand” जैसे संयोजक शब्दों का इस्तेमाल करें।';

  @override
  String get fbFirstAttemptTitle => 'पहला प्रयास';

  @override
  String get fbFirstAttemptBody =>
      'इस बार आकलन के लिए लगभग कुछ नहीं था। फिर कोशिश करें और जितना हो सके उतना लिखें या बोलें।';

  @override
  String get fbFullAnswerTitle => 'पूरा जवाब दें';

  @override
  String get fbFullAnswerBody =>
      'खाली या बहुत छोटे जवाब को 0 अंक मिलते हैं। प्रश्न का जवाब देने वाले एक वाक्य से शुरू करें।';

  @override
  String get fbUseModelTitle => 'आदर्श उत्तर का इस्तेमाल करें';

  @override
  String get fbUseModelBody =>
      'नीचे दिए गए पुनर्लेखन को ज़ोर से पढ़ें, फिर अपने शब्दों में टास्क दोबारा करें।';

  @override
  String get fbVaryStructureTitle => 'वाक्य-संरचना बदलें';

  @override
  String get fbVaryStructureBody =>
      'छोटे वाक्यों के साथ “although”, “which” या “because” वाले लंबे वाक्य भी लिखें।';

  @override
  String get fbPreciseWordsTitle => 'सटीक शब्द चुनें';

  @override
  String get fbPreciseWordsBody =>
      '“good” या “things” जैसे आम शब्दों की जगह ज़्यादा सटीक शब्द इस्तेमाल करें।';

  @override
  String get criterionElaboration => 'विस्तार';

  @override
  String get criterionLanguageRange => 'भाषा की विविधता';

  @override
  String get criterionAccuracy => 'सटीकता';

  @override
  String get criterionSocialConventions => 'सामाजिक शिष्टाचार';

  @override
  String get criterionPaceFluency => 'गति और प्रवाह';

  @override
  String get analysisTitle => 'जवाब का विश्लेषण';

  @override
  String get analysisStepPrepare => 'आपका जवाब तैयार किया जा रहा है';

  @override
  String get analysisStepSend => 'आपका जवाब भेजा जा रहा है';

  @override
  String get analysisStepAnalyse => 'व्याकरण और संरचना की जाँच हो रही है';

  @override
  String get analysisStepAnalyseDevice =>
      'इस फ़ोन पर व्याकरण और संरचना की जाँच हो रही है';

  @override
  String get analysisStepPlan => 'आपका प्रोग्राम अपडेट हो रहा है';

  @override
  String get analysisStepSave => 'आपका नतीजा सेव हो रहा है';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: 'आपके जवाब से पहले कतार में $ahead जवाब हैं।',
      one: 'आपके जवाब से पहले कतार में 1 जवाब है।',
      zero: 'अगली बारी आपके जवाब की है।',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'कनेक्शन नहीं है। आपके दोबारा ऑनलाइन होते ही विश्लेषण शुरू हो जाएगा।';

  @override
  String get analysisFailedBody =>
      'विश्लेषण पूरा नहीं हो सका। फिर कोशिश करें या तुरंत अनुमान का इस्तेमाल करें।';

  @override
  String get analysisCancelled =>
      'विश्लेषण रद्द कर दिया गया। यह जवाब सेव नहीं हुआ।';

  @override
  String get analysisReadyTitle => 'आपका फ़ीडबैक तैयार है';

  @override
  String analysisReadyBody(String task) {
    return '$task: अपना स्कोर और सुधार देखें।';
  }

  @override
  String get analysisCancelTitle => 'यह विश्लेषण रद्द करें?';

  @override
  String get analysisCancelBody =>
      'इस जवाब को न स्कोर मिलेगा, न यह आपकी हिस्ट्री में सेव होगा।';

  @override
  String get analysisKeep => 'विश्लेषण जारी रखें';

  @override
  String get analysisCancel => 'विश्लेषण रद्द करें';

  @override
  String get analysisUseEstimate => 'तुरंत अनुमान इस्तेमाल करें';

  @override
  String get analysisOpenFeedback => 'फ़ीडबैक देखें';

  @override
  String get analysisBackground => 'बैकग्राउंड में जारी रखें';

  @override
  String get analysisLimitReached =>
      'आप सर्वर पर आज के विश्लेषण इस्तेमाल कर चुके हैं, इसलिए इस जवाब की जाँच इसी फ़ोन पर हो रही है।';

  @override
  String get analysisBackgroundHint =>
      'आप यह स्क्रीन छोड़कर अभ्यास जारी रख सकते हैं। फ़ीडबैक तैयार होते ही हम आपको बता देंगे।';

  @override
  String get analysisNotFound => 'यह विश्लेषण अब उपलब्ध नहीं है।';

  @override
  String get analysisStripWaiting => 'विश्लेषण कनेक्शन का इंतज़ार कर रहा है';

  @override
  String get analysingShort => 'विश्लेषण हो रहा है…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जवाबों का विश्लेषण हो रहा है',
      one: 'आपके जवाब का विश्लेषण हो रहा है',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      'राइटिंग और स्पीकिंग के जवाबों का विश्लेषण होने के बाद आपका कुल अनुमान दिखेगा। आप यह स्क्रीन छोड़ सकते हैं, हम आपको बता देंगे।';

  @override
  String get sectionPendingBody =>
      'आपके जवाबों का विश्लेषण होने के बाद इस सेक्शन का स्कोर दिखेगा। आप यह स्क्रीन छोड़ सकते हैं, हम आपको बता देंगे।';

  @override
  String get engineBadge => 'शैक्षिक विश्लेषण इंजन';

  @override
  String get engineNote =>
      'आपके राइटिंग के जवाब और स्पीकिंग के जवाबों का लिखित रूप हमारे सर्वर पर भेजा जाता है, जहाँ शैक्षिक विश्लेषण इंजन उनकी जाँच करता है। आपकी आवाज़ कभी नहीं भेजी जाती। कनेक्शन न होने पर, अगर ऑफ़लाइन विश्लेषण पैक डाउनलोड है तो वह यह काम संभाल लेता है; नहीं तो विश्लेषण आपके दोबारा ऑनलाइन होने तक रुका रहता है।';

  @override
  String get signingIn => 'साइन इन हो रहा है…';

  @override
  String get micStarting => 'माइक्रोफ़ोन चालू हो रहा है…';

  @override
  String get sessionTitle => 'आज का सेशन';

  @override
  String sessionStart(String duration) {
    return '$duration का सेशन शुरू करें';
  }

  @override
  String get sessionAgain => 'एक और सेशन';

  @override
  String get sessionSheetTitle => 'आपके पास कितना समय है?';

  @override
  String get sessionSheetHint =>
      'सेशन आपके समय के हिसाब से ढल जाता है। आपकी पसंद अगली बार के लिए सेव रहती है।';

  @override
  String get sessionFlash => 'झटपट';

  @override
  String get sessionStandard => 'मानक';

  @override
  String get sessionFull => 'पूरा';

  @override
  String get sessionFlashHint => 'आपकी कमज़ोरी पर 2 या 3 छोटे अभ्यास';

  @override
  String get sessionStandardHint =>
      'आज के कौशल का एक पूरा मॉड्यूल, फिर तेज़ दोहराव';

  @override
  String get sessionFullHint =>
      'परीक्षा के दिन जैसे समयबद्ध मॉड्यूल, साथ में एक राइटिंग या स्पीकिंग टास्क';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अभ्यास',
      one: '$count अभ्यास',
    );
    return '$_temp0 • लगभग $minutes मिनट';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'आपके प्लान के दिन $day के आधार पर: $skill';
  }

  @override
  String get sessionDoneTitle => 'सेशन पूरा हुआ';

  @override
  String get sessionXpPending =>
      'राइटिंग और स्पीकिंग जवाबों के XP फ़ीडबैक तैयार होने पर जुड़ेंगे।';

  @override
  String minutesShort(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String hoursShort(int hours) {
    return '$hours घंटा';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'परीक्षा में $days दिन बाकी',
      one: 'परीक्षा कल है',
      zero: 'परीक्षा आज है',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'इंटेंसिव मोड';

  @override
  String get intensiveNote =>
      'इंटेंसिव मोड: परीक्षा के दिन की तरह हर अभ्यास समयबद्ध है।';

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
    return 'लेवल $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return 'लेवल $level तक $xp XP';
  }

  @override
  String xpToTier(int xp, String tier) {
    return '$tier तक $xp XP';
  }

  @override
  String get goalTitle => 'आज का लक्ष्य';

  @override
  String get goalReached => 'आज का लक्ष्य पूरा';

  @override
  String goalProgress(int xp, int goal) {
    return 'आज $xp / $goal XP';
  }

  @override
  String get tierFoundations => 'बुनियाद';

  @override
  String get tierIntermediate => 'मध्यम';

  @override
  String get tierAdvanced => 'उन्नत';

  @override
  String get tierExpert => 'विशेषज्ञ';

  @override
  String get tierMastery => 'महारत';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier, महारत का स्तर $index / 5';
  }

  @override
  String get badgeFirstSteps => 'पहले कदम';

  @override
  String get badgeFirstStepsHint => 'अपना पहला अभ्यास पूरा करें।';

  @override
  String get badgeDiagnostic => 'शुरुआती बिंदु';

  @override
  String get badgeDiagnosticHint => 'लेवल टेस्ट पूरा करें।';

  @override
  String get badgeAllSkills => 'हरफ़नमौला';

  @override
  String get badgeAllSkillsHint =>
      'चारों कौशलों में से हर एक का कम से कम एक बार अभ्यास करें।';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'लगातार $count दिन',
      one: 'लगातार $count दिन',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'लगातार $count दिन अभ्यास करें। हफ़्ते में एक दिन आराम से सिलसिला नहीं टूटता।',
      one:
          'लगातार $count दिन अभ्यास करें। हफ़्ते में एक दिन आराम से सिलसिला नहीं टूटता।',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'बेदाग़';

  @override
  String get badgeFlawlessHint =>
      'कम से कम 5 अंकों वाले अभ्यास में सारे अंक पाएँ।';

  @override
  String get badgeCoached => 'कोच की 10 समीक्षाएँ';

  @override
  String get badgeCoachedHint =>
      'फ़ीडबैक के लिए राइटिंग या स्पीकिंग के 10 जवाब भेजें।';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'कुल $xp XP कमाएँ।';
  }

  @override
  String get badgeAdvanced => 'उन्नत स्तर';

  @override
  String get badgeAdvancedHint => 'किसी एक कौशल में “उन्नत” स्तर तक पहुँचें।';

  @override
  String get badgeMastery => 'पूरी महारत';

  @override
  String get badgeMasteryHint => 'किसी एक कौशल में “महारत” स्तर तक पहुँचें।';

  @override
  String badgeBand(String band) {
    return 'बैंड $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'कुल अनुमानित स्कोर $band तक पहुँचाएँ।';
  }

  @override
  String get badgeGoal => 'नियमित हफ़्ता';

  @override
  String get badgeGoalHint =>
      '7 अलग-अलग दिनों में अपना दैनिक लक्ष्य पूरा करें।';

  @override
  String get badgeEarned => 'मिल गया';

  @override
  String get badgeLocked => 'अभी नहीं मिला';

  @override
  String get badgesTitle => 'बैज';

  @override
  String badgesCount(int count, int total) {
    return '$total में से $count';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'लेवल $level हासिल';
  }

  @override
  String get rewardLevelBody =>
      'नियमित मेहनत रंग लाती है। कठिन अभ्यासों से ज़्यादा XP मिलते हैं।';

  @override
  String rewardTierTitle(String tier) {
    return '$tier स्तर हासिल';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: महारत में एक स्तर ऊपर।';
  }

  @override
  String rewardGoalBody(int xp) {
    return 'आज $xp XP। अपना सिलसिला जारी रखने के लिए कल फिर आएँ।';
  }

  @override
  String get rewardAlso => 'यह भी मिला';

  @override
  String get studyHeader => 'पढ़ाई';

  @override
  String get examDate => 'परीक्षा की तारीख़';

  @override
  String get sessionLengthSetting => 'सेशन की सामान्य अवधि';

  @override
  String reminderHint(String time) {
    return 'जिन दिनों अभी पढ़ाई नहीं हुई हो, उन दिनों $time पर एक सूचना।';
  }

  @override
  String get reminderAt => 'रिमाइंडर का समय';

  @override
  String get soundHeader => 'आवाज़';

  @override
  String get soundEffects => 'साउंड इफ़ेक्ट';

  @override
  String get soundEffectsHint =>
      'सही जवाबों, पूरे हुए मॉड्यूल और नए लेवल के लिए हल्की आवाज़ें।';

  @override
  String get studyMusic => 'फ़ोकस म्यूज़िक';

  @override
  String get studyMusicHint =>
      'अभ्यास के दौरान हल्का लो-फ़ाई संगीत। लिसनिंग ऑडियो के दौरान और बोलते समय यह रुक जाता है।';

  @override
  String get reminderChannel => 'पढ़ाई के रिमाइंडर';

  @override
  String get reminderChannelHint => 'आपके चुने हुए समय पर रोज़ एक रिमाइंडर।';

  @override
  String get reminderTitle => 'आपका TOEFL सेशन तैयार है';

  @override
  String reminderBody(String duration) {
    return 'आज $duration का सेशन, और प्रगति जारी।';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अपना $count दिन का सिलसिला बनाए रखें: एक छोटा सेशन काफ़ी है।',
      one: 'अपना $count दिन का सिलसिला बनाए रखें: एक छोटा सेशन काफ़ी है।',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'परीक्षा में $days दिन बाकी: आज का सेशन तैयार है।',
      one: 'परीक्षा कल है: आज का सेशन तैयार है।',
      zero: 'परीक्षा का दिन: हल्का दोहराव काफ़ी है। शुभकामनाएँ!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'फिर से स्वागत है';

  @override
  String get diagnosticResumeBody =>
      'आपका लेवल टेस्ट रुका हुआ है। आपके जवाब सेव हैं: जहाँ छोड़ा था, वहीं से जारी रखें।';

  @override
  String diagnosticProgress(int done, int total) {
    return 'पूरे हुए अभ्यास: $done / $total';
  }

  @override
  String get diagnosticResume => 'टेस्ट जारी रखें';

  @override
  String get levelTestTitle => 'लेवल टेस्ट';

  @override
  String get levelTestStart => 'टेस्ट शुरू करें';

  @override
  String minutesAbout(int minutes) {
    return 'लगभग $minutes मिनट';
  }

  @override
  String get welcomeWhyLevel => 'चारों कौशलों में से हर एक में आपका लेवल';

  @override
  String get welcomeWhyProgram =>
      'आपकी परीक्षा की तारीख के हिसाब से बना प्रोग्राम';

  @override
  String get welcomeWhyUnique =>
      'सिर्फ़ आपके लिए चुना गया टेस्ट: कोई दो टेस्ट एक जैसे नहीं';

  @override
  String get diagnosticPauseTitle => 'टेस्ट रोकें?';

  @override
  String get diagnosticPauseBody =>
      'आपके जवाब सेव हैं। टेस्ट इसी अभ्यास से, इन्हीं सवालों के साथ फिर शुरू होगा।';

  @override
  String get diagnosticPauseStay => 'जारी रखें';

  @override
  String get diagnosticPauseLeave => 'रोकें';

  @override
  String get buildMyProgram => 'अपना प्रोग्राम तैयार करें';

  @override
  String get programFollowsAnalyses =>
      'आपके राइटिंग और स्पीकिंग जवाबों का विश्लेषण अभी चल रहा है। तैयार होते ही आपका प्रोग्राम उन्हें शामिल कर लेगा।';

  @override
  String get goalDateTitle => 'आपकी परीक्षा कब है?';

  @override
  String get goalDateBody =>
      'आपका प्रोग्राम उस दिन तक उलटी गिनती करता है: पहले तरीका, फिर आख़िरी हफ़्तों में पूरे मॉक टेस्ट।';

  @override
  String get goalDatePick => 'तारीख चुनें';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months महीनों में',
      one: '1 महीने में',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'अभी कोई तारीख नहीं';

  @override
  String get goalNoDateHint =>
      'आपका प्रोग्राम हफ़्ते-दर-हफ़्ते चलता है। रजिस्ट्रेशन के बाद तारीख जोड़ें।';

  @override
  String get goalTargetTitle => 'आपका लक्ष्य कौन-सा स्कोर है?';

  @override
  String get goalTargetBody =>
      'देखें कि आपकी यूनिवर्सिटी या संस्था कितना स्कोर माँगती है, फिर वही बैंड चुनें।';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'लगभग $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'आज आपका लेवल: $band';
  }

  @override
  String get goalTimeTitle => 'रोज़ कितना समय?';

  @override
  String get goalTimeBody =>
      'उतना समय चुनें जो रोज़ निभाया जा सके। हर सेशन से पहले इसे बदला भी जा सकता है।';

  @override
  String get programCreate => 'मेरा प्रोग्राम बनाएँ';

  @override
  String get programUpdate => 'मेरा प्रोग्राम अपडेट करें';

  @override
  String get programBuildingResults => 'आपके नतीजे देखे जा रहे हैं…';

  @override
  String get programBuildingWeeks => 'आपके हफ़्तों की योजना बन रही है…';

  @override
  String get programBuildingReady => 'आपका प्रोग्राम तैयार है';

  @override
  String get programTitle => 'मेरा प्रोग्राम';

  @override
  String get programEdit => 'अपना लक्ष्य बदलें';

  @override
  String get programThisWeek => 'इस हफ़्ते';

  @override
  String programWeekOf(int week, int total) {
    return 'हफ़्ता $week / $total';
  }

  @override
  String programFocus(String skill) {
    return 'इस हफ़्ते का फ़ोकस: $skill';
  }

  @override
  String get programUpcoming => 'आगे के हफ़्ते';

  @override
  String get programCountdown => 'परीक्षा में बाकी दिन';

  @override
  String programExamOn(String date) {
    return 'परीक्षा की तारीख: $date';
  }

  @override
  String get programOpenTitle => 'आपका प्रोग्राम, हफ़्ते-दर-हफ़्ते';

  @override
  String get programOpenBody =>
      'परीक्षा की तारीख जोड़ें, प्रोग्राम उस दिन तक उलटी गिनती करेगा।';

  @override
  String get programTodayBand => 'आज';

  @override
  String get programGoalBand => 'लक्ष्य';

  @override
  String programPace(String time) {
    return 'रोज़ $time। हर सेशन उस दिन के प्लान के हिसाब से चलता है।';
  }

  @override
  String get programAmbitious =>
      'बचे हुए समय के हिसाब से आपका लक्ष्य ऊँचा है। नियमित रफ़्तार बनाए रखें, या हो सके तो परीक्षा की तारीख आगे बढ़ा लें।';

  @override
  String get programReached =>
      'आपका लेवल पहले ही लक्ष्य तक पहुँच चुका है। प्रोग्राम उसे बनाए रखता है और सुरक्षा का मार्जिन बनाता है।';

  @override
  String get phaseFoundations => 'बुनियाद';

  @override
  String get phaseStrengthening => 'मज़बूती';

  @override
  String get phaseSimulation => 'मॉक टेस्ट';

  @override
  String get phaseFinalStretch => 'आख़िरी दौर';

  @override
  String get phaseFoundationsHint =>
      'सबसे कमज़ोर कौशलों पर छोटे गाइडेड अभ्यास, ताकि तरीका सीखा जा सके।';

  @override
  String get phaseStrengtheningHint =>
      'लंबे अभ्यास और समयबद्ध सेक्शन, साथ में गलतियों की समीक्षा।';

  @override
  String get phaseSimulationHint =>
      'परीक्षा जैसी स्थिति: समयबद्ध सेक्शन और हर हफ़्ते एक पूरा मॉक टेस्ट।';

  @override
  String get phaseFinalStretchHint =>
      'हल्का और नियमित अभ्यास, ताकि परीक्षा के दिन सुकून और आत्मविश्वास बना रहे।';

  @override
  String get homeWeekDone => 'इस हफ़्ते का प्लान पूरा हुआ';

  @override
  String get myGoal => 'मेरा लक्ष्य';
}
