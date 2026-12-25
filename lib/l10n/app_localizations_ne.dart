// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Nepali (`ne`).
class AppLocalizationsNe extends AppLocalizations {
  AppLocalizationsNe([String locale = 'ne']) : super(locale);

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
  String get navSettings => 'सेटिङ';

  @override
  String get actionContinue => 'जारी राख्नुहोस्';

  @override
  String get actionNext => 'अर्को';

  @override
  String get actionPrevious => 'अघिल्लो';

  @override
  String get actionSubmit => 'पेस गर्नुहोस्';

  @override
  String get actionCancel => 'रद्द गर्नुहोस्';

  @override
  String get actionRetry => 'फेरि प्रयास गर्नुहोस्';

  @override
  String get actionStart => 'सुरु गर्नुहोस्';

  @override
  String get actionSkip => 'छोड्नुहोस्';

  @override
  String get backToDashboard => 'होममा फर्कनुहोस्';

  @override
  String get pedagogicalEstimate => 'अभ्यासका लागि अनुमानित स्कोर';

  @override
  String get notOfficial => 'अनुमानित स्कोर • आधिकारिक होइन';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'करिब $score / 120 (2026 स्केल)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return 'लेभल $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'लेभल $level/5';
  }

  @override
  String get adaptive => 'अनुकूली';

  @override
  String get quitTitle => 'यो अभ्यास छोड्ने हो?';

  @override
  String get quitBody => 'तपाईंका उत्तरहरू सेभ हुने छैनन्।';

  @override
  String get quitLeave => 'छोड्नुहोस्';

  @override
  String get quitStay => 'यहीँ रहनुहोस्';

  @override
  String get loadError => 'सामग्री लोड गर्न सकिएन।';

  @override
  String get skillReading => 'रिडिङ';

  @override
  String get skillListening => 'लिसनिङ';

  @override
  String get skillWriting => 'राइटिङ';

  @override
  String get skillSpeaking => 'स्पिकिङ';

  @override
  String get taskDescCompleteTheWords =>
      'अनुच्छेदका शब्दहरूमा छुटेका अक्षर भर्नुहोस्।';

  @override
  String get taskDescReadDailyLife =>
      'दैनिक जीवनका छोटा पाठ: सूचना, सन्देश, समय तालिका।';

  @override
  String get taskDescReadAcademicPassage =>
      'करिब 200 शब्दको शैक्षिक पाठ, 5 प्रश्न।';

  @override
  String get taskDescListenChooseResponse =>
      'एउटा वाक्य सुन्नुहोस् र सबैभन्दा उपयुक्त जवाफ छान्नुहोस्।';

  @override
  String get taskDescListenConversation => 'छोटो कुराकानी, 2 प्रश्न।';

  @override
  String get taskDescListenAnnouncement =>
      'क्याम्पस वा कक्षाको घोषणा, 2 प्रश्न।';

  @override
  String get taskDescListenAcademicTalk => 'छोटो प्रवचन, 4 प्रश्न।';

  @override
  String get taskDescBuildSentence => 'शब्दहरू मिलाएर सही जवाफ बनाउनुहोस्।';

  @override
  String get taskDescWriteEmail => '7 मिनेटमा एउटा इमेल लेख्नुहोस्।';

  @override
  String get taskDescAcademicDiscussion =>
      '10 मिनेटमा कक्षाको छलफलमा भाग लिनुहोस्।';

  @override
  String get taskDescListenAndRepeat => '7 वाक्य सुनेजस्तै फेरि भन्नुहोस्।';

  @override
  String get taskDescTakeInterview =>
      'अन्तर्वार्ताका 4 प्रश्नको जवाफ दिनुहोस्, प्रत्येकका लागि 45 सेकेन्ड।';

  @override
  String get blockerTimeManagement => 'समय व्यवस्थापन';

  @override
  String get blockerFluency => 'प्रवाह';

  @override
  String get blockerArgumentation => 'तर्क';

  @override
  String get blockerOrganization => 'संरचना';

  @override
  String get blockerVocabulary => 'शब्दभण्डार';

  @override
  String get blockerGrammar => 'व्याकरण';

  @override
  String get blockerDetailComprehension => 'विवरणको बुझाइ';

  @override
  String get blockerInference => 'अनुमान गर्ने क्षमता';

  @override
  String get blockerSocialConventions => 'लवज र शिष्टाचार';

  @override
  String get blockerIntelligibility => 'स्पष्ट उच्चारण';

  @override
  String get blockerTipTimeManagement =>
      'तपाईंको समय सकिन्छ वा अन्त्यमा हतार हुन्छ। टाइमर राखेर अभ्यास गर्नुहोस् र अड्किएको प्रश्न छोडेर अगाडि बढ्नुहोस्।';

  @override
  String get blockerTipFluency =>
      'रोकावट र फिलर शब्दले तपाईंका जवाफ छोटा हुन्छन्। तोकिएको समयभर नरोकी बोल्ने अभ्यास गर्नुहोस्।';

  @override
  String get blockerTipArgumentation =>
      'आफ्नो धारणा स्पष्ट भन्नुहोस्, त्यसपछि एउटा कारण र एउटा ठोस उदाहरणले त्यसलाई पुष्टि गर्नुहोस्।';

  @override
  String get blockerTipOrganization =>
      'विचारहरूलाई जोड्ने शब्दले जोड्नुहोस् र प्रत्येक वाक्यमा एउटै मुख्य कुरा राख्नुहोस्।';

  @override
  String get blockerTipVocabulary =>
      'नचिनेका शब्दले बुझ्न गाह्रो बनाउँछन्। शब्दहरू सन्दर्भमै सिक्नुहोस् र पर्यायवाची शब्द प्रयोग गर्नुहोस्।';

  @override
  String get blockerTipGrammar =>
      'व्याकरणका गल्तीले शुद्धता घटाउँछन्। क्रियाका रूप, कर्ता-क्रियाको मेल र शब्दक्रम जाँच्नुहोस्।';

  @override
  String get blockerTipDetailComprehension =>
      'केही खास विवरण छुटिरहेका छन्। छान्नुअघि ठ्याक्कै जवाफ भएको वाक्य खोज्नुहोस्।';

  @override
  String get blockerTipInference =>
      'लुकेको अर्थ भएका प्रश्नमा गल्ती हुन्छ। के भनियो मात्र होइन, वक्ताले के संकेत गर्न खोजेको हो त्यो पनि सोच्नुहोस्।';

  @override
  String get blockerTipSocialConventions =>
      'पाठकअनुसार लवज मिलाउनुहोस्: अभिवादन, विनम्र अनुरोध र समापन।';

  @override
  String get blockerTipIntelligibility =>
      'केही शब्द पहिचान भएनन्। स्पष्ट र एकनासको गतिमा बोल्नुहोस्।';

  @override
  String get focusTargetedDrill => 'लक्षित अभ्यास';

  @override
  String get focusGuidedPractice => 'निर्देशित अभ्यास';

  @override
  String get focusCoachTask => 'AI कोचले जाँच्ने टास्क';

  @override
  String get focusTimedSection => 'समयबद्ध खण्ड';

  @override
  String get focusReview => 'साप्ताहिक पुनरावलोकन';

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
      other: 'लगातार $count दिनदेखि अभ्यास',
      one: 'लगातार $count दिनदेखि अभ्यास',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'दोहोरो अनुमानित स्कोर';

  @override
  String get noScoreYet =>
      'आफ्नो पहिलो अनुमानित स्कोर पाउन लेभल टेस्ट दिनुहोस्।';

  @override
  String get notAssessed => 'मूल्याङ्कन भएको छैन';

  @override
  String get markDayDone => 'पूरा भयो भनी चिनो लगाउनुहोस्';

  @override
  String get practiceTitle => 'सीप अभ्यास';

  @override
  String get practiceForYou => 'तपाईंका लागि सिफारिस';

  @override
  String get modeGuided => 'निर्देशित अभ्यास';

  @override
  String get modeTimed => 'समयबद्ध खण्ड';

  @override
  String get guidedHelp => 'संकेत, ट्रान्सक्रिप्ट र हरेक जवाफपछि व्याख्या।';

  @override
  String get timedHelp =>
      'आधिकारिक समयसीमा। रिडिङ र लिसनिङमा मोड्युल 1 र मोड्युल 2 बीच कठिनाइ बदलिन्छ।';

  @override
  String startSection(String skill) {
    return '$skill खण्ड सुरु गर्नुहोस्';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'करिब $minutes मिनेट • $items टास्क';
  }

  @override
  String get coachBadge => 'AI कोच';

  @override
  String questionOf(int current, int total) {
    return 'प्रश्न $current / $total';
  }

  @override
  String get showHint => 'संकेत देखाउनुहोस्';

  @override
  String get hint => 'संकेत';

  @override
  String get answerCorrect => 'सही';

  @override
  String get answerIncorrect => 'ठ्याक्कै होइन';

  @override
  String get explanation => 'व्याख्या';

  @override
  String blockerLabel(String blocker) {
    return 'कमजोरी: $blocker';
  }

  @override
  String get checkAnswer => 'जाँच्नुहोस्';

  @override
  String get seeResults => 'नतिजा हेर्नुहोस्';

  @override
  String get timeLeft => 'बाँकी समय';

  @override
  String get completeWordsInstruction =>
      'छुटेका अक्षर भरेर पाठ पूरा गर्नुहोस्।';

  @override
  String gapSemantics(String start) {
    return '$start पछि छुटेका अक्षर';
  }

  @override
  String get playAudio => 'बजाउनुहोस्';

  @override
  String get pauseAudio => 'रोक्नुहोस्';

  @override
  String get replayAudio => 'फेरि सुन्नुहोस्';

  @override
  String get listenOnce => 'समयबद्ध मोड: अडियो एक पटक मात्र बज्छ।';

  @override
  String speedLabel(String value) {
    return 'गति ${value}x';
  }

  @override
  String get viewTranscript => 'ट्रान्सक्रिप्ट हेर्नुहोस् (निर्देशित मोड)';

  @override
  String get hideTranscript => 'ट्रान्सक्रिप्ट लुकाउनुहोस्';

  @override
  String get listenFirst =>
      'पहिले अडियो सुन्नुहोस्, त्यसपछि प्रश्नको जवाफ दिनुहोस्।';

  @override
  String get nowPlaying => 'बज्दै छ…';

  @override
  String get audioDone => 'अडियो सकियो';

  @override
  String get ttsUnavailable =>
      'अडियो बजाउन सकिएन। फोनको सेटिङमा टेक्स्ट-टु-स्पिच इन्जिन जाँच्नुहोस्।';

  @override
  String get buildSentenceInstruction =>
      'जवाफ पूरा गर्न शब्दहरूमा क्रमैसँग ट्याप गर्नुहोस्। एउटा शब्द प्रयोग हुँदैन।';

  @override
  String get clearAnswer => 'मेटाउनुहोस्';

  @override
  String itemOf(int current, int total) {
    return 'आइटम $current / $total';
  }

  @override
  String get yourAnswer => 'तपाईंको जवाफ';

  @override
  String get correctAnswer => 'सही जवाफ';

  @override
  String get noAnswer => 'जवाफ छैन';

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
  String get draftSaved => 'ड्राफ्ट फोनमा सेभ भयो';

  @override
  String get submitToCoach => 'AI कोचलाई विश्लेषण गर्न दिनुहोस्';

  @override
  String get emailTo => 'प्रापक';

  @override
  String get emailSubject => 'विषय';

  @override
  String get inYourEmail => 'तपाईंको इमेलमा:';

  @override
  String get writeHere => 'लेख्न सुरु गर्नुहोस्…';

  @override
  String get professorQuestion => 'प्राध्यापकको प्रश्न';

  @override
  String get classmates => 'सहपाठीहरू';

  @override
  String get submitEmptyTitle => 'छोटो जवाफ पेस गर्ने हो?';

  @override
  String get submitEmptyBody =>
      'तपाईंको जवाफ सिफारिस गरिएको लम्बाइभन्दा छोटो छ। छोटा जवाफले कम अङ्क पाउँछन्।';

  @override
  String get repeatInstruction =>
      'हरेक वाक्य सुन्नुहोस्, त्यसपछि सुनेजस्तै फेरि भन्नुहोस्।';

  @override
  String sentenceOf(int current, int total) {
    return 'वाक्य $current / $total';
  }

  @override
  String get listenNow => 'सुन्नुहोस्…';

  @override
  String get recordingTapToFinish => 'रेकर्ड हुँदै छ… सक्न ट्याप गर्नुहोस्';

  @override
  String get sttReady => 'फोनमा बोली पहिचान तयार छ';

  @override
  String get sttUnavailable =>
      'बोली पहिचान उपलब्ध छैन। माइक्रोफोनको अनुमति दिनुहोस् र अङ्ग्रेजीको अफलाइन भ्वाइस प्याक इन्स्टल गर्नुहोस्।';

  @override
  String get weHeard => 'हामीले सुनेको';

  @override
  String get missingWords => 'छुटेका शब्द';

  @override
  String get nothingHeard => 'केही सुनिएन।';

  @override
  String get interviewInstruction =>
      'हरेक प्रश्नको सकेसम्म पूरा जवाफ दिनुहोस्। प्रत्येक प्रश्नका लागि 45 सेकेन्ड छ।';

  @override
  String get getReady => 'तयार हुनुहोस्…';

  @override
  String repeatScore(String score) {
    return 'स्कोर $score / 5';
  }

  @override
  String get modelAnswer => 'नमुना उत्तर';

  @override
  String get resultsTitle => 'नतिजा';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'अनुमानित ब्यान्ड';

  @override
  String levelUp(int level) {
    return 'लेभल बढ्यो: अर्को अभ्यास लेभल $level मा हुन्छ।';
  }

  @override
  String levelDown(int level) {
    return 'आधार बलियो बनाउन अर्को अभ्यास लेभल $level मा हुन्छ।';
  }

  @override
  String levelSame(int level) {
    return 'अर्को अभ्यास पनि लेभल $level मा हुन्छ।';
  }

  @override
  String get reviewAnswers => 'आफ्ना जवाफ हेर्नुहोस्';

  @override
  String get practiseAgain => 'फेरि अभ्यास गर्नुहोस्';

  @override
  String get allCorrect => 'सबै जवाफ सही छन्।';

  @override
  String get feedbackTitle => 'AI कोचको प्रतिक्रिया';

  @override
  String get onDeviceBadge => 'अफलाइन विश्लेषण प्याक';

  @override
  String get rulesBadge => 'नियममा आधारित मूल्याङ्कन';

  @override
  String taskScore(String score) {
    return 'टास्क स्कोर $score / 5';
  }

  @override
  String get whatWentWell => 'के राम्रो भयो';

  @override
  String get priorityImprovements => 'प्राथमिक सुधार';

  @override
  String get modelReformulation => 'नमुना पुनर्लेखन';

  @override
  String get copy => 'कपी गर्नुहोस्';

  @override
  String get copied => 'कपी भयो';

  @override
  String get addToPlan => 'मेरो कार्यक्रममा थप्नुहोस्';

  @override
  String get addedToPlan =>
      'अब तपाईंको कार्यक्रमले यिनै प्राथमिकतामा ध्यान दिन्छ।';

  @override
  String get feedbackLanguageNote =>
      'नमुना उत्तर अङ्ग्रेजीमै रहन्छ, किनकि टेस्टको भाषा अङ्ग्रेजी हो।';

  @override
  String get coachTitle => 'AI कोच';

  @override
  String get coachIntro =>
      'TOEFL रुब्रिकअनुसार तपाईंको राइटिङ र स्पिकिङमा प्रतिक्रिया: राम्रा पक्ष, 2–3 प्राथमिकता र एउटा नमुना उत्तर।';

  @override
  String get modelReady => 'डाउनलोड भयो, प्रयोगका लागि तयार';

  @override
  String get modelNotInstalled => 'डाउनलोड गरिएको छैन';

  @override
  String modelDownloading(int percent) {
    return 'डाउनलोड हुँदै छ… $percent%';
  }

  @override
  String get modelErrorWifi =>
      'डाउनलोड गर्न Wi-Fi मा जोडिनुहोस् वा “Wi-Fi मा मात्र” बन्द गर्नुहोस्।';

  @override
  String get modelErrorFailed =>
      'डाउनलोड हुन सकेन। जडान जाँचेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get modelErrorDevice =>
      'यो फोनमा अफलाइन विश्लेषण प्याक चल्दैन। तपाईंका जवाफ नियममा आधारित मूल्याङ्कनले जाँचिन्छन्।';

  @override
  String get usingRules =>
      'प्याक तयार नभएसम्म तपाईंका जवाफ नियममा आधारित मूल्याङ्कनले जाँचिन्छन्।';

  @override
  String get coachedTasks => 'जाँचिएका टास्क';

  @override
  String get recurringBlockers => 'बारम्बार देखिने कमजोरी';

  @override
  String get noBlockers => 'अहिलेसम्म कुनै कमजोरी भेटिएको छैन।';

  @override
  String get recentFeedback => 'हालको प्रतिक्रिया';

  @override
  String get noFeedback =>
      'पहिलो प्रतिक्रिया पाउन राइटिङ वा स्पिकिङको कुनै टास्क पेस गर्नुहोस्।';

  @override
  String get downloadModel => 'प्याक डाउनलोड गर्नुहोस्';

  @override
  String get welcomeTitle => 'आफ्नो TOEFL लेभल थाहा पाउनुहोस्';

  @override
  String get welcomeBody =>
      'एक पटक लेभल टेस्ट दिनुहोस्: यसले चारै सीप मापन गर्छ र परीक्षाको दिनसम्म तपाईंका लागि विशेष कार्यक्रम बनाउँछ।';

  @override
  String get yourName => 'तपाईंको नाम';

  @override
  String get diagnosticCardBody =>
      '2026 को TOEFL iBT ढाँचामा रिडिङ, लिसनिङ, राइटिङ र स्पिकिङ।';

  @override
  String partOf(int current, int total) {
    return 'भाग $current / $total';
  }

  @override
  String get diagnosticSaving => 'तपाईंको सुरुको स्तर निकालिँदै छ…';

  @override
  String get baselineTitle => 'तपाईंको सुरुको स्तर';

  @override
  String get diagnosticComplete => 'लेभल टेस्ट पूरा भयो';

  @override
  String get priorityBlocker => 'मुख्य कमजोरी';

  @override
  String get startingLevels => 'अनुकूली अभ्यासका सुरुको लेभल तोकियो।';

  @override
  String get statsTitle => 'प्रगति';

  @override
  String get scoreEvolution => 'स्कोरमा परिवर्तन';

  @override
  String get last30Days => 'पछिल्ला 30 दिन';

  @override
  String get notEnoughData => 'केही पटक अभ्यास गरेपछि तपाईंको ग्राफ देखिन्छ।';

  @override
  String get skillMastery => 'सीपमा दक्षता';

  @override
  String get recentSessions => 'हालका अभ्यास';

  @override
  String get showMore => 'थप हेर्नुहोस्';

  @override
  String get noSessions => 'अहिलेसम्म कुनै अभ्यास भएको छैन।';

  @override
  String get today => 'आज';

  @override
  String get yesterday => 'हिजो';

  @override
  String targetBand(String band) {
    return 'लक्ष्य $band';
  }

  @override
  String chartSemantics(String band) {
    return 'पछिल्ला 30 दिनको समग्र ब्यान्ड, पछिल्लो $band';
  }

  @override
  String get settingsTitle => 'सेटिङ';

  @override
  String get offlineCoach => 'अफलाइन विश्लेषण प्याक';

  @override
  String get packStandardHint =>
      'सबैभन्दा राम्रो प्रतिक्रिया। 8 GB वा बढी RAM भएका फोनका लागि।';

  @override
  String get packCompactHint => 'कम मेमोरी भएका फोनका लागि हल्का प्याक।';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'Wi-Fi मा मात्र डाउनलोड गर्नुहोस्';

  @override
  String get verifyModel => 'जाँच्नुहोस्';

  @override
  String get removeModel => 'हटाउनुहोस्';

  @override
  String get removeModelConfirm =>
      'यो फोनबाट प्याक हटाउने हो? पछि फेरि डाउनलोड गर्न सकिन्छ।';

  @override
  String get preferences => 'प्राथमिकताहरू';

  @override
  String get language => 'भाषा';

  @override
  String get languageSystem => 'प्रणालीको भाषा';

  @override
  String get displayName => 'नाम';

  @override
  String get reminderTime => 'दैनिक अभ्यास रिमाइन्डर';

  @override
  String get explanationsInEnglish => 'व्याख्या अङ्ग्रेजीमा देखाउनुहोस्';

  @override
  String get explanationsInEnglishHint =>
      'संकेत, व्याख्या र कोचको प्रतिक्रिया एपको भाषाको सट्टा अङ्ग्रेजीमा देखाउँछ। टेस्ट सधैँ अङ्ग्रेजीमा हुन्छ।';

  @override
  String get ruleFallback => 'नियममा आधारित वैकल्पिक मूल्याङ्कन';

  @override
  String get ruleFallbackHint =>
      'मोडेल उपलब्ध नहुँदा जवाफहरू रुब्रिकले जाँच्छ।';

  @override
  String get about => 'एपको बारेमा';

  @override
  String versionLabel(String version) {
    return 'संस्करण $version';
  }

  @override
  String get trademark =>
      'TOEFL र TOEFL iBT, ETS का दर्ता गरिएका ट्रेडमार्क हुन्। TOEFL MASTER एक स्वतन्त्र शैक्षिक एप हो, जसलाई ETS ले समर्थन वा स्वीकृति दिएको छैन।';

  @override
  String get estimateDisclaimer =>
      'स्कोरहरू अभ्यासका लागि अनुमान हुन्, TOEFL का आधिकारिक स्कोर होइनन्।';

  @override
  String get retakeDiagnostic => 'लेभल टेस्ट फेरि दिनुहोस्';

  @override
  String get resetProgress => 'प्रगति रिसेट गर्नुहोस्';

  @override
  String get resetConfirm => 'सबै सेसन, लेभल र तपाईंको कार्यक्रम मेटाउने हो?';

  @override
  String get resetAction => 'रिसेट गर्नुहोस्';

  @override
  String moduleLabel(int module) {
    return 'मोड्युल $module';
  }

  @override
  String get adaptiveEasier => 'अनुकूली: सजिलो';

  @override
  String get adaptiveHarder => 'अनुकूली: कठिन';

  @override
  String get adaptiveSame => 'अनुकूली: उही लेभल';

  @override
  String moduleComplete(int module) {
    return 'मोड्युल $module पूरा भयो';
  }

  @override
  String get module2Intro =>
      'मोड्युल 2 मोड्युल 1 मा तपाईंको प्रदर्शनअनुसार बदलिन्छ।';

  @override
  String get sectionComplete => 'खण्ड पूरा भयो';

  @override
  String sectionBand(String skill) {
    return '$skill खण्ड';
  }

  @override
  String get showTable => 'डेटा तालिका देखाउनुहोस्';

  @override
  String get showChart => 'ग्राफ देखाउनुहोस्';

  @override
  String get progressHeader => 'प्रगति';

  @override
  String get modelChoiceLabel => 'प्याकको संस्करण';

  @override
  String get nameNotSet => 'सेट गरिएको छैन';

  @override
  String get actionSave => 'सेभ गर्नुहोस्';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'TOEFL iBT का लागि तपाईंको आफ्नै कोच';

  @override
  String get loginTitle => 'स्वागत छ';

  @override
  String get loginBody =>
      'सुरु गर्न आफ्नो Google खाताबाट साइन इन गर्नुहोस्। तपाईंको प्रगति र योजना सुरक्षित रहन्छन् र हरेक फोनमा तपाईंसँगै रहन्छन्।';

  @override
  String get loginBenefitSync =>
      'प्रगति सेभ हुन्छ र तपाईंका फोनहरूबीच सिंक हुन्छ';

  @override
  String get loginBenefitPlan =>
      'तपाईंका लागि विशेष कार्यक्रम, परीक्षाको दिनसम्म';

  @override
  String get loginBenefitAlerts => 'नयाँ अभ्यास र पाठ आउनेबित्तिकै सूचना';

  @override
  String get loginOffline =>
      'इन्टरनेट जडान छैन। साइन इन गर्न इन्टरनेट चाहिन्छ; त्यसपछि एप अफलाइन पनि चल्छ।';

  @override
  String get sessionExpired =>
      'तपाईंको सत्र सकियो। फेरि साइन इन गर्नुहोस्: यो फोनमा तपाईंको प्रगति रहिरहन्छ।';

  @override
  String get accountHeader => 'खाता र सिंक';

  @override
  String get signInGoogle => 'Google बाट जारी राख्नुहोस्';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'साइन इन हुन सकेन: $reason';
  }

  @override
  String get syncNow => 'अहिले सिंक गर्नुहोस्';

  @override
  String syncLast(String time) {
    return 'पछिल्लो सिंक: $time';
  }

  @override
  String get syncNever => 'अहिलेसम्म सिंक भएको छैन';

  @override
  String get syncRunning => 'सिंक हुँदै छ…';

  @override
  String get syncOffline =>
      'तपाईं अफलाइन हुनुहुन्छ। तपाईंका अभ्यास यो फोनमा सेभ छन् र पछि सिंक हुन्छन्।';

  @override
  String get syncFailed => 'सिंक हुन सकेन। एपले आफैँ फेरि प्रयास गर्छ।';

  @override
  String get signOut => 'साइन आउट गर्नुहोस्';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count नतिजा अझै सर्भरमा पठाइएका छैनन्। अहिले साइन आउट गर्दा यी यस फोनबाट मेटिन्छन्।',
      one:
          '$count नतिजा अझै सर्भरमा पठाइएको छैन। अहिले साइन आउट गर्दा यो यस फोनबाट मेटिन्छ।',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'जे भए पनि साइन आउट गर्नुहोस्';

  @override
  String get deleteAccount => 'मेरो खाता मेटाउनुहोस्';

  @override
  String get deleteAccountConfirm =>
      'तपाईंको खाता र सर्भरमा भएको सबै प्रगति मेटाउने हो? यो फर्काउन सकिँदैन।';

  @override
  String get deleteAccountFailed =>
      'खाता मेटाउन सकिएन। जडान जाँचेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get resetNeedsNetwork =>
      'खाताको प्रगति रिसेट गर्न इन्टरनेटमा जोडिनुहोस्।';

  @override
  String get notificationsTitle => 'सूचनाहरू';

  @override
  String get notificationsEmpty =>
      'अहिले कुनै सूचना छैन। नयाँ पाठ र अभ्यास यहाँ देखिन्छन्।';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सूचनाहरू, $count नपढिएका',
      one: 'सूचनाहरू, $count नपढिएको',
      zero: 'सूचनाहरू',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'खोल्नुहोस्';

  @override
  String get newContentTitle => 'नयाँ सामग्री उपलब्ध';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नयाँ सामग्री तयार छन्।',
      one: '$count नयाँ सामग्री तयार छ।',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'पाठहरू';

  @override
  String get coursesEmpty =>
      'अहिले कुनै पाठ छैन। अनलाइन हुँदा आफैँ डाउनलोड हुन्छन्।';

  @override
  String get coursesEntry => 'पाठ र विधि';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पाठ, अफलाइन पढ्नुहोस्',
      one: '$count पाठ, अफलाइन पढ्नुहोस्',
      zero: 'अनलाइन हुँदा डाउनलोड हुन्छन्',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'स्पष्ट धारणा';

  @override
  String get fbClearPositionBody =>
      'तपाईंले सुरुमै आफ्नो धारणा भन्नुभयो, त्यसैले पोस्ट बुझ्न सजिलो छ।';

  @override
  String get fbJoinDiscussionTitle => 'तपाईंले छलफलमा भाग लिनुभयो';

  @override
  String get fbJoinDiscussionBody =>
      'सहपाठीको पोस्टको उल्लेख गर्दा तपाईं साँच्चै कुराकानीमा सहभागी भएको देखिन्छ।';

  @override
  String get fbConcreteSupportTitle => 'ठोस आधार';

  @override
  String get fbConcreteSupportBody =>
      'तपाईंका उदाहरण वा विवरणले तर्कलाई विश्वसनीय बनाउँछन्।';

  @override
  String get fbEveryPointCoveredTitle => 'सबै बुँदा समेटिए';

  @override
  String get fbEveryPointCoveredBody =>
      'टास्कले मागेका सबै कुराको जवाफ तपाईंको इमेलले दिन्छ।';

  @override
  String get fbPoliteRequestsTitle => 'विनम्र अनुरोध';

  @override
  String get fbPoliteRequestsBody =>
      '“Could you…” जस्ता वाक्यांशले पाठकका लागि उपयुक्त लवज कायम राख्छन्।';

  @override
  String get fbLinkedIdeasTitle => 'जोडिएका विचार';

  @override
  String get fbLinkedIdeasBody =>
      'वाक्य जोड्न तपाईंले विभिन्न जोड्ने शब्द प्रयोग गर्नुभयो।';

  @override
  String get fbWellDevelopedTitle => 'राम्रोसँग विस्तार गरिएको';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words शब्दसहित',
      one: '$words शब्दसहित',
    );
    return '$_temp0, तपाईंको जवाफ यो टास्कको न्यूनतम सीमाभन्दा माथि छ।';
  }

  @override
  String get fbCompletedTaskTitle => 'तपाईंले टास्क पूरा गर्नुभयो';

  @override
  String get fbCompletedTaskBody =>
      'समयको दबाबमा पूरा जवाफ लेख्नु पहिलो कदम हो। अब यसलाई अझ बलियो बनाउनुहोस्।';

  @override
  String get fbCoverBulletsTitle => 'हरेक बुँदाको जवाफ दिनुहोस्';

  @override
  String get fbCoverBulletsBody =>
      'परीक्षकले इमेलमा मागिएका तीनै कुरा छन् कि छैनन् भनेर हेर्छन्। हरेकका लागि कम्तीमा एउटा वाक्य लेख्नुहोस्।';

  @override
  String get fbOpenGreetingTitle => 'अभिवादनबाट सुरु गर्नुहोस्';

  @override
  String get fbOpenGreetingBody =>
      '“Dear…” वा “Hi…” बाट सुरु गर्नुहोस्, त्यसपछि पाठकको नाम वा पद लेख्नुहोस्।';

  @override
  String get fbCloseEmailTitle => 'इमेल राम्रोसँग टुङ्ग्याउनुहोस्';

  @override
  String get fbCloseEmailBody =>
      '“Thank you for your help. Best regards,” जस्तो वाक्य र आफ्नो नामले अन्त्य गर्नुहोस्।';

  @override
  String get fbOpinionFirstTitle => 'पहिले आफ्नो राय दिनुहोस्';

  @override
  String get fbOpinionFirstBody =>
      'प्राध्यापकको प्रश्नको जवाफ दिने एउटा वाक्यबाट सुरु गर्नुहोस्, जस्तै “I believe…”।';

  @override
  String get fbAddExampleTitle => 'एउटा ठोस उदाहरण थप्नुहोस्';

  @override
  String get fbAddExampleBody =>
      '“For example” बाट सुरु हुने ठोस उदाहरणले आफ्नो मुख्य कारणलाई पुष्टि गर्नुहोस्।';

  @override
  String get fbRespondClassmateTitle => 'सहपाठीलाई जवाफ दिनुहोस्';

  @override
  String fbRespondClassmateBody(String name) {
    return '$name को विचारको उल्लेख गर्नुहोस्, त्यसपछि सहमति जनाउनुहोस् वा तपाईंको राय किन फरक छ भनी बताउनुहोस्।';
  }

  @override
  String get fbDevelopAnswerTitle => 'जवाफ विस्तार गर्नुहोस्';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words शब्द',
      one: '$words शब्द',
    );
    return 'कम्तीमा $_temp0 लेख्ने लक्ष्य राख्नुहोस्: एउटा कारण थप्नुहोस् र त्यो किन महत्त्वपूर्ण छ भनी बताउनुहोस्।';
  }

  @override
  String get fbVaryTransitionsTitle => 'जोड्ने शब्द फेरबदल गर्नुहोस्';

  @override
  String fbVaryTransitionsBody(String word) {
    return 'तपाईंले “$word” धेरै पटक प्रयोग गर्नुभयो। “In addition”, “Consequently” वा “As a result” पनि प्रयोग गर्नुहोस्।';
  }

  @override
  String get fbCapitalizationTitle => 'ठूला अक्षर जाँच्नुहोस्';

  @override
  String get fbCapitalizationBody =>
      'हरेक वाक्य ठूलो अक्षरबाट सुरु गर्नुहोस् र “I” सधैँ ठूलो अक्षरमा लेख्नुहोस्।';

  @override
  String get fbBroadenVocabularyTitle => 'शब्दभण्डार बढाउनुहोस्';

  @override
  String get fbBroadenVocabularyBody =>
      'केही शब्द बारम्बार आउँछन्। शब्दभण्डारको विविधता देखाउन पर्यायवाची शब्द प्रयोग गर्नुहोस्।';

  @override
  String get fbConversationalPaceTitle => 'कुराकानीजस्तो गति';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm शब्द',
      one: '$wpm शब्द',
    );
    return 'प्रति मिनेट करिब $_temp0: स्वाभाविक र बुझ्न सजिलो।';
  }

  @override
  String get fbPersonalExamplesTitle => 'आफ्नै उदाहरण';

  @override
  String get fbPersonalExamplesBody =>
      'अन्तर्वार्ताले मागेअनुसार तपाईंले आफ्नै अनुभवले जवाफलाई पुष्टि गर्नुभयो।';

  @override
  String get fbClearOpinionsTitle => 'स्पष्ट राय';

  @override
  String get fbClearOpinionsBody =>
      'राय सोधिँदा तपाईंले व्याख्या गर्नुअघि स्पष्ट रूपमा आफ्नो राय दिनुभयो।';

  @override
  String get fbFewHesitationsTitle => 'कम हिचकिचाहट';

  @override
  String get fbFewHesitationsBody =>
      '“um” जस्ता फिलर शब्द कम थिए र अर्थमा बाधा पारेनन्।';

  @override
  String get fbAnsweredEveryTitle => 'तपाईंले हरेक प्रश्नको जवाफ दिनुभयो';

  @override
  String get fbAnsweredEveryBody =>
      'समयको दबाबमा कुराकानी जारी राख्नु मुख्य सीप हो। दिनहुँ ठूलो स्वरमा बोलेर अभ्यास गरिरहनुहोस्।';

  @override
  String get fbUseFullTimeTitle => 'पूरा 45 सेकेन्ड प्रयोग गर्नुहोस्';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds सेकेन्ड',
      one: '$seconds सेकेन्ड',
    );
    return 'तपाईं हरेक प्रश्नमा करिब $_temp0 बोल्नुभयो। हरेक जवाफमा एउटा कारण र एउटा उदाहरण थप्नुहोस्।';
  }

  @override
  String get fbBuildFluencyTitle => 'प्रवाह बढाउनुहोस्';

  @override
  String get fbBuildFluencyBody =>
      'तपाईंको बोल्ने गति ढिलो थियो। “The main reason is…” जस्ता सुरुका वाक्यांश सहजै मुखबाट ननिस्किएसम्म अभ्यास गर्नुहोस्।';

  @override
  String get fbReduceFillersTitle => 'फिलर शब्द घटाउनुहोस्';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फिलर शब्द',
      one: '$count फिलर शब्द',
    );
    return 'हामीले $_temp0 गन्यौँ। “um” भन्नुको सट्टा छोटो विराम लिँदा बढी आत्मविश्वासी सुनिन्छ।';
  }

  @override
  String get fbGiveExamplesTitle => 'उदाहरण दिनुहोस्';

  @override
  String get fbGiveExamplesBody =>
      'सुरुका प्रश्न तपाईंको अनुभवबारे हुन्: हरेक पटक एउटा ठोस क्षणको वर्णन गर्नुहोस्।';

  @override
  String get fbLinkIdeasTitle => 'विचारहरू जोड्नुहोस्';

  @override
  String get fbLinkIdeasBody =>
      'वाक्यहरूबीच “because”, “for example” र “on the other hand” जस्ता जोड्ने शब्द प्रयोग गर्नुहोस्।';

  @override
  String get fbFirstAttemptTitle => 'पहिलो प्रयास';

  @override
  String get fbFirstAttemptBody =>
      'यस पटक मूल्याङ्कन गर्ने कुरा लगभग थिएन। फेरि प्रयास गर्नुहोस् र सकेसम्म धेरै लेख्नुहोस् वा बोल्नुहोस्।';

  @override
  String get fbFullAnswerTitle => 'पूरा जवाफ दिनुहोस्';

  @override
  String get fbFullAnswerBody =>
      'खाली वा धेरै छोटो जवाफले 0 पाउँछ। प्रश्नको जवाफ दिने एउटा वाक्यबाट सुरु गर्नुहोस्।';

  @override
  String get fbUseModelTitle => 'नमुना उत्तरको प्रयोग गर्नुहोस्';

  @override
  String get fbUseModelBody =>
      'तलको पुनर्लेखन ठूलो स्वरमा पढ्नुहोस्, त्यसपछि आफ्नै शब्दमा टास्क फेरि गर्नुहोस्।';

  @override
  String get fbVaryStructureTitle => 'वाक्यको संरचना फेरबदल गर्नुहोस्';

  @override
  String get fbVaryStructureBody =>
      'छोटा वाक्यसँगै “although”, “which” वा “because” भएका लामा वाक्य पनि लेख्नुहोस्।';

  @override
  String get fbPreciseWordsTitle => 'सटीक शब्द रोज्नुहोस्';

  @override
  String get fbPreciseWordsBody =>
      '“good” वा “things” जस्ता सामान्य शब्दको सट्टा अझ सटीक शब्द प्रयोग गर्नुहोस्।';

  @override
  String get criterionElaboration => 'विस्तार';

  @override
  String get criterionLanguageRange => 'भाषाको विविधता';

  @override
  String get criterionAccuracy => 'शुद्धता';

  @override
  String get criterionSocialConventions => 'सामाजिक शिष्टाचार';

  @override
  String get criterionPaceFluency => 'गति र प्रवाह';

  @override
  String get analysisTitle => 'जवाफको विश्लेषण';

  @override
  String get analysisStepPrepare => 'तपाईंको जवाफ तयार गरिँदै छ';

  @override
  String get analysisStepSend => 'तपाईंको जवाफ पठाइँदै छ';

  @override
  String get analysisStepAnalyse => 'व्याकरण र संरचना जाँचिँदै छ';

  @override
  String get analysisStepAnalyseDevice =>
      'यो फोनमा व्याकरण र संरचना जाँचिँदै छ';

  @override
  String get analysisStepPlan => 'तपाईंको कार्यक्रम अपडेट हुँदै छ';

  @override
  String get analysisStepSave => 'तपाईंको नतिजा सेभ हुँदै छ';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: 'तपाईंको जवाफभन्दा अगाडि लाइनमा $ahead जवाफ छन्।',
      one: 'तपाईंको जवाफभन्दा अगाडि लाइनमा 1 जवाफ छ।',
      zero: 'अब तपाईंको जवाफको पालो हो।',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'जडान छैन। तपाईं फेरि अनलाइन हुनासाथ विश्लेषण सुरु हुन्छ।';

  @override
  String get analysisFailedBody =>
      'विश्लेषण पूरा हुन सकेन। फेरि प्रयास गर्नुहोस् वा तत्काल अनुमान प्रयोग गर्नुहोस्।';

  @override
  String get analysisCancelled => 'विश्लेषण रद्द गरियो। यो जवाफ सेभ भएन।';

  @override
  String get analysisReadyTitle => 'तपाईंको प्रतिक्रिया तयार छ';

  @override
  String analysisReadyBody(String task) {
    return '$task: आफ्नो स्कोर र सुधारहरू हेर्नुहोस्।';
  }

  @override
  String get analysisCancelTitle => 'यो विश्लेषण रद्द गर्ने?';

  @override
  String get analysisCancelBody =>
      'यो जवाफलाई स्कोर दिइने छैन, र यो तपाईंको इतिहासमा सेभ पनि हुने छैन।';

  @override
  String get analysisKeep => 'विश्लेषण जारी राख्नुहोस्';

  @override
  String get analysisCancel => 'विश्लेषण रद्द गर्नुहोस्';

  @override
  String get analysisUseEstimate => 'तत्काल अनुमान प्रयोग गर्नुहोस्';

  @override
  String get analysisOpenFeedback => 'प्रतिक्रिया हेर्नुहोस्';

  @override
  String get analysisBackground => 'पृष्ठभूमिमा जारी राख्नुहोस्';

  @override
  String get analysisLimitReached =>
      'तपाईंले सर्भरमा आजका विश्लेषणहरू प्रयोग गरिसक्नुभयो, त्यसैले यो जवाफ यही फोनमा जाँचिँदै छ।';

  @override
  String get analysisBackgroundHint =>
      'तपाईं यो स्क्रिन छोडेर अभ्यास जारी राख्न सक्नुहुन्छ। प्रतिक्रिया तयार हुनासाथ हामी तपाईंलाई जानकारी दिनेछौँ।';

  @override
  String get analysisNotFound => 'यो विश्लेषण अब उपलब्ध छैन।';

  @override
  String get analysisStripWaiting => 'विश्लेषण जडानको प्रतीक्षामा';

  @override
  String get analysingShort => 'विश्लेषण हुँदै छ…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जवाफको विश्लेषण हुँदै छ',
      one: 'तपाईंको जवाफको विश्लेषण हुँदै छ',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      'राइटिङ र स्पिकिङका जवाफको विश्लेषण भएपछि तपाईंको समग्र अनुमान देखिन्छ। तपाईं यो स्क्रिन छोड्न सक्नुहुन्छ; हामी जानकारी दिनेछौँ।';

  @override
  String get sectionPendingBody =>
      'तपाईंका जवाफको विश्लेषण भएपछि यो खण्डको स्कोर देखिन्छ। तपाईं यो स्क्रिन छोड्न सक्नुहुन्छ; हामी जानकारी दिनेछौँ।';

  @override
  String get engineBadge => 'शैक्षिक विश्लेषण इन्जिन';

  @override
  String get engineNote =>
      'तपाईंका राइटिङका जवाफ र स्पिकिङका जवाफको लिखित रूप हाम्रो सर्भरमा पठाइन्छ, जहाँ शैक्षिक विश्लेषण इन्जिनले तिनको मूल्याङ्कन गर्छ। तपाईंको आवाज कहिल्यै पठाइँदैन। जडान नभएमा, अफलाइन विश्लेषण प्याक डाउनलोड गरिएको छ भने त्यसले मूल्याङ्कन गर्छ; नत्र तपाईं फेरि अनलाइन नहुँदासम्म विश्लेषण पर्खन्छ।';

  @override
  String get signingIn => 'साइन इन हुँदै छ…';

  @override
  String get micStarting => 'माइक्रोफोन सुरु हुँदै छ…';

  @override
  String get sessionTitle => 'आजको सेसन';

  @override
  String sessionStart(String duration) {
    return '$duration अवधिको सेसन सुरु गर्नुहोस्';
  }

  @override
  String get sessionAgain => 'अर्को सेसन';

  @override
  String get sessionSheetTitle => 'तपाईंसँग कति समय छ?';

  @override
  String get sessionSheetHint =>
      'सेसन तपाईंको समयअनुसार मिल्छ। तपाईंको छनोट अर्को पटकका लागि सुरक्षित रहन्छ।';

  @override
  String get sessionFlash => 'छिटो';

  @override
  String get sessionStandard => 'मानक';

  @override
  String get sessionFull => 'पूर्ण';

  @override
  String get sessionFlashHint => 'तपाईंको कमजोरीमा 2 वा 3 छोटा अभ्यास';

  @override
  String get sessionStandardHint =>
      'आजको सीपको एउटा पूरा मोड्युल, त्यसपछि छिटो दोहोर्याइ';

  @override
  String get sessionFullHint =>
      'परीक्षाको दिनजस्तै समयबद्ध मोड्युल, साथमा एउटा राइटिङ वा स्पिकिङ टास्क';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अभ्यास',
      one: '$count अभ्यास',
    );
    return '$_temp0 • करिब $minutes मिनेट';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'तपाईंको योजनाको दिन $day अनुसार: $skill';
  }

  @override
  String get sessionDoneTitle => 'सेसन पूरा भयो';

  @override
  String get sessionXpPending =>
      'राइटिङ र स्पिकिङ उत्तरहरूको XP प्रतिक्रिया तयार भएपछि थपिन्छ।';

  @override
  String minutesShort(int minutes) {
    return '$minutes मिनेट';
  }

  @override
  String hoursShort(int hours) {
    return '$hours घण्टा';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'परीक्षामा $days दिन बाँकी',
      one: 'परीक्षा भोलि',
      zero: 'परीक्षा आज',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'गहन मोड';

  @override
  String get intensiveNote =>
      'गहन मोड: परीक्षाको दिनजस्तै हरेक अभ्यास समयबद्ध हुन्छ।';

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
    return 'लेभल $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return 'लेभल $level सम्म $xp XP';
  }

  @override
  String xpToTier(int xp, String tier) {
    return '$tier सम्म $xp XP';
  }

  @override
  String get goalTitle => 'आजको लक्ष्य';

  @override
  String get goalReached => 'आजको लक्ष्य पूरा भयो';

  @override
  String goalProgress(int xp, int goal) {
    return 'आज $xp / $goal XP';
  }

  @override
  String get tierFoundations => 'आधार';

  @override
  String get tierIntermediate => 'मध्यम';

  @override
  String get tierAdvanced => 'उन्नत';

  @override
  String get tierExpert => 'विशेषज्ञ';

  @override
  String get tierMastery => 'निपुणता';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier, दक्षता तह $index / 5';
  }

  @override
  String get badgeFirstSteps => 'पहिलो पाइला';

  @override
  String get badgeFirstStepsHint => 'आफ्नो पहिलो अभ्यास पूरा गर्नुहोस्।';

  @override
  String get badgeDiagnostic => 'सुरुवाती बिन्दु';

  @override
  String get badgeDiagnosticHint => 'लेभल टेस्ट पूरा गर्नुहोस्।';

  @override
  String get badgeAllSkills => 'सर्वाङ्गीण';

  @override
  String get badgeAllSkillsHint =>
      'चारवटै सीपमध्ये प्रत्येकको कम्तीमा एक पटक अभ्यास गर्नुहोस्।';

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
          'लगातार $count दिन अभ्यास गर्नुहोस्। हप्तामा एक दिनको विश्रामले सिलसिला टुट्दैन।',
      one:
          'लगातार $count दिन अभ्यास गर्नुहोस्। हप्तामा एक दिनको विश्रामले सिलसिला टुट्दैन।',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'त्रुटिरहित';

  @override
  String get badgeFlawlessHint =>
      'कम्तीमा 5 अङ्कको अभ्यासमा सबै अङ्क पाउनुहोस्।';

  @override
  String get badgeCoached => 'कोचका 10 समीक्षा';

  @override
  String get badgeCoachedHint =>
      'प्रतिक्रियाका लागि राइटिङ वा स्पिकिङका 10 उत्तर पठाउनुहोस्।';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'जम्मा $xp XP कमाउनुहोस्।';
  }

  @override
  String get badgeAdvanced => 'उन्नत तह';

  @override
  String get badgeAdvancedHint => 'कुनै एक सीपमा “उन्नत” तहमा पुग्नुहोस्।';

  @override
  String get badgeMastery => 'पूर्ण निपुणता';

  @override
  String get badgeMasteryHint => 'कुनै एक सीपमा “निपुणता” तहमा पुग्नुहोस्।';

  @override
  String badgeBand(String band) {
    return 'ब्यान्ड $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'समग्र अनुमान $band सम्म पुर्याउनुहोस्।';
  }

  @override
  String get badgeGoal => 'नियमित हप्ता';

  @override
  String get badgeGoalHint => '7 फरक दिनमा आफ्नो दैनिक लक्ष्य पूरा गर्नुहोस्।';

  @override
  String get badgeEarned => 'प्राप्त';

  @override
  String get badgeLocked => 'अझै प्राप्त भएको छैन';

  @override
  String get badgesTitle => 'ब्याज';

  @override
  String badgesCount(int count, int total) {
    return '$count / $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'लेभल $level पुग्नुभयो';
  }

  @override
  String get rewardLevelBody =>
      'नियमित मिहिनेतले फल दिन्छ। कठिन अभ्यासले बढी XP दिन्छ।';

  @override
  String rewardTierTitle(String tier) {
    return '$tier तहमा पुग्नुभयो';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: तपाईं दक्षताको एक तह माथि पुग्नुभयो।';
  }

  @override
  String rewardGoalBody(int xp) {
    return 'आज $xp XP। सिलसिला कायम राख्न भोलि फेरि आउनुहोस्।';
  }

  @override
  String get rewardAlso => 'यो पनि प्राप्त';

  @override
  String get studyHeader => 'अध्ययन';

  @override
  String get examDate => 'परीक्षाको मिति';

  @override
  String get sessionLengthSetting => 'सेसनको सामान्य अवधि';

  @override
  String reminderHint(String time) {
    return 'अझै अध्ययन नगरेका दिनहरूमा $time मा एउटा सूचना।';
  }

  @override
  String get reminderAt => 'रिमाइन्डरको समय';

  @override
  String get soundHeader => 'आवाज';

  @override
  String get soundEffects => 'ध्वनि प्रभाव';

  @override
  String get soundEffectsHint =>
      'सही उत्तर, पूरा भएका मोड्युल र नयाँ लेभलका लागि हल्का आवाज।';

  @override
  String get studyMusic => 'ध्यान केन्द्रित गर्ने सङ्गीत';

  @override
  String get studyMusicHint =>
      'अभ्यासका बेला हल्का लो-फाई सङ्गीत। लिसनिङ अडियो बज्दा र तपाईं बोल्दा यो रोकिन्छ।';

  @override
  String get reminderChannel => 'अध्ययन रिमाइन्डर';

  @override
  String get reminderChannelHint =>
      'तपाईंले रोजेको समयमा दिनको एउटा रिमाइन्डर।';

  @override
  String get reminderTitle => 'तपाईंको TOEFL सेसन तयार छ';

  @override
  String reminderBody(String duration) {
    return 'आज $duration अवधिको सेसन, र तपाईंको प्रगति जारी।';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'लगातार $count दिनको सिलसिला कायम राख्नुहोस्: छोटो सेसन नै पर्याप्त छ।',
      one:
          'लगातार $count दिनको सिलसिला कायम राख्नुहोस्: छोटो सेसन नै पर्याप्त छ।',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'परीक्षामा $days दिन बाँकी: आजको सेसन तयार छ।',
      one: 'परीक्षा भोलि: आजको सेसन तयार छ।',
      zero: 'परीक्षाको दिन: हल्का दोहोर्याइ नै पर्याप्त छ। शुभकामना!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'फेरि स्वागत छ';

  @override
  String get diagnosticResumeBody =>
      'तपाईंको लेभल टेस्ट रोकिएको छ। जवाफहरू सुरक्षित छन्: जहाँ छोड्नुभएको थियो, त्यहीँबाट जारी राख्नुहोस्।';

  @override
  String diagnosticProgress(int done, int total) {
    return 'पूरा भएका अभ्यास: $done / $total';
  }

  @override
  String get diagnosticResume => 'टेस्ट जारी राख्नुहोस्';

  @override
  String get levelTestTitle => 'लेभल टेस्ट';

  @override
  String get levelTestStart => 'टेस्ट सुरु गर्नुहोस्';

  @override
  String minutesAbout(int minutes) {
    return 'करिब $minutes मिनेट';
  }

  @override
  String get welcomeWhyLevel => 'चारै सीपमध्ये हरेकमा तपाईंको लेभल';

  @override
  String get welcomeWhyProgram => 'तपाईंको परीक्षा मितिअनुसार बनेको कार्यक्रम';

  @override
  String get welcomeWhyUnique =>
      'तपाईंका लागि मात्र छानिएको टेस्ट: कुनै दुई टेस्ट उस्तै हुँदैनन्';

  @override
  String get diagnosticPauseTitle => 'टेस्ट रोक्ने हो?';

  @override
  String get diagnosticPauseBody =>
      'तपाईंका जवाफहरू सुरक्षित छन्। यही अभ्यासबाट, उही प्रश्नहरूसँग फेरि सुरु गर्नुहुनेछ।';

  @override
  String get diagnosticPauseStay => 'जारी राख्नुहोस्';

  @override
  String get diagnosticPauseLeave => 'रोक्नुहोस्';

  @override
  String get buildMyProgram => 'मेरो कार्यक्रम तयार गर्नुहोस्';

  @override
  String get programFollowsAnalyses =>
      'तपाईंका राइटिङ र स्पिकिङ जवाफहरूको विश्लेषण अझै भइरहेको छ। तयार हुनेबित्तिकै कार्यक्रमले तिनलाई समेट्नेछ।';

  @override
  String get goalDateTitle => 'तपाईंको परीक्षा कहिले हो?';

  @override
  String get goalDateBody =>
      'तपाईंको कार्यक्रमले त्यो दिनसम्म उल्टो गन्ती गर्छ: पहिले विधि, त्यसपछि अन्तिम हप्ताहरूमा पूर्ण मक टेस्ट।';

  @override
  String get goalDatePick => 'मिति छान्नुहोस्';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months महिनापछि',
      one: '1 महिनापछि',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'अहिलेसम्म मिति छैन';

  @override
  String get goalNoDateHint =>
      'तपाईंको कार्यक्रम हप्ता-हप्ता अघि बढ्छ। दर्ता गरेपछि मिति थप्नुहोस्।';

  @override
  String get goalTargetTitle => 'तपाईंको लक्ष्य कुन स्कोर हो?';

  @override
  String get goalTargetBody =>
      'तपाईंको विश्वविद्यालय वा संस्थाले कति स्कोर माग्छ हेर्नुहोस्, अनि त्यही ब्यान्ड छान्नुहोस्।';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'करिब $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'आज तपाईंको लेभल: $band';
  }

  @override
  String get goalTimeTitle => 'दिनमा कति समय?';

  @override
  String get goalTimeBody =>
      'हरेक दिन निभाउन सक्ने समय छान्नुहोस्। हरेक सेसनअघि यसलाई बदल्न पनि सकिन्छ।';

  @override
  String get programCreate => 'मेरो कार्यक्रम बनाउनुहोस्';

  @override
  String get programUpdate => 'मेरो कार्यक्रम अपडेट गर्नुहोस्';

  @override
  String get programBuildingResults => 'तपाईंको नतिजा हेरिँदै छ…';

  @override
  String get programBuildingWeeks => 'तपाईंका हप्ताहरू मिलाइँदै छन्…';

  @override
  String get programBuildingReady => 'तपाईंको कार्यक्रम तयार छ';

  @override
  String get programTitle => 'मेरो कार्यक्रम';

  @override
  String get programEdit => 'लक्ष्य बदल्नुहोस्';

  @override
  String get programThisWeek => 'यो हप्ता';

  @override
  String programWeekOf(int week, int total) {
    return 'हप्ता $week / $total';
  }

  @override
  String programFocus(String skill) {
    return 'यस हप्ताको फोकस: $skill';
  }

  @override
  String get programUpcoming => 'आउँदा हप्ताहरू';

  @override
  String get programCountdown => 'परीक्षामा बाँकी दिन';

  @override
  String programExamOn(String date) {
    return 'परीक्षा मिति: $date';
  }

  @override
  String get programOpenTitle => 'तपाईंको कार्यक्रम, हप्ता-हप्ता';

  @override
  String get programOpenBody =>
      'परीक्षा मिति थप्नुहोस्, कार्यक्रमले त्यो दिनसम्म उल्टो गन्ती गर्नेछ।';

  @override
  String get programTodayBand => 'आज';

  @override
  String get programGoalBand => 'लक्ष्य';

  @override
  String programPace(String time) {
    return 'दिनमा $time। हरेक सेसन त्यस दिनको योजनाअनुसार चल्छ।';
  }

  @override
  String get programAmbitious =>
      'बाँकी समयका लागि तपाईंको लक्ष्य महत्त्वाकांक्षी छ। नियमित गति कायम राख्नुहोस्, वा सम्भव भए परीक्षा मिति सार्नुहोस्।';

  @override
  String get programReached =>
      'तपाईं पहिल्यै लक्ष्यको लेभलमा पुग्नुभएको छ। कार्यक्रमले त्यसलाई कायम राख्छ र सुरक्षाका लागि थप अन्तर बनाउँछ।';

  @override
  String get phaseFoundations => 'आधार';

  @override
  String get phaseStrengthening => 'सुदृढीकरण';

  @override
  String get phaseSimulation => 'मक टेस्ट';

  @override
  String get phaseFinalStretch => 'अन्तिम चरण';

  @override
  String get phaseFoundationsHint =>
      'सबैभन्दा कमजोर सीपहरूमा छोटा निर्देशित अभ्यास, विधि सिक्नका लागि।';

  @override
  String get phaseStrengtheningHint =>
      'लामा अभ्यास र समयबद्ध खण्डहरू, साथमा गल्तीहरूको समीक्षा।';

  @override
  String get phaseSimulationHint =>
      'परीक्षाजस्तै अवस्था: समयबद्ध खण्ड र हरेक हप्ता एउटा पूर्ण मक टेस्ट।';

  @override
  String get phaseFinalStretchHint =>
      'हल्का र नियमित अभ्यास, ताकि आराम र आत्मविश्वासका साथ परीक्षामा पुग्नुहोस्।';

  @override
  String get homeWeekDone => 'यो हप्ताको योजना पूरा भयो';

  @override
  String get myGoal => 'मेरो लक्ष्य';
}
