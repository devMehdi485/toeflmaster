// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'หน้าหลัก';

  @override
  String get navPractice => 'ฝึกฝน';

  @override
  String get navCoach => 'โค้ช AI';

  @override
  String get navStats => 'สถิติ';

  @override
  String get navSettings => 'ตั้งค่า';

  @override
  String get actionContinue => 'ดำเนินการต่อ';

  @override
  String get actionNext => 'ถัดไป';

  @override
  String get actionPrevious => 'ก่อนหน้า';

  @override
  String get actionSubmit => 'ส่ง';

  @override
  String get actionCancel => 'ยกเลิก';

  @override
  String get actionRetry => 'ลองอีกครั้ง';

  @override
  String get actionStart => 'เริ่ม';

  @override
  String get actionSkip => 'ข้าม';

  @override
  String get backToDashboard => 'กลับไปหน้าหลัก';

  @override
  String get pedagogicalEstimate => 'คะแนนประเมินเพื่อการเรียนรู้';

  @override
  String get notOfficial => 'คะแนนประเมินเพื่อการเรียนรู้ • ไม่ใช่คะแนนทางการ';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'ประมาณ $score / 120 (เกณฑ์ปี 2026)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return 'ระดับ $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'ระดับ $level/5';
  }

  @override
  String get adaptive => 'ปรับตามระดับ';

  @override
  String get quitTitle => 'ออกจากแบบฝึกหัดนี้ไหม';

  @override
  String get quitBody => 'ระบบจะไม่บันทึกคำตอบของคุณ';

  @override
  String get quitLeave => 'ออก';

  @override
  String get quitStay => 'อยู่ต่อ';

  @override
  String get loadError => 'โหลดเนื้อหาไม่สำเร็จ';

  @override
  String get skillReading => 'การอ่าน';

  @override
  String get skillListening => 'การฟัง';

  @override
  String get skillWriting => 'การเขียน';

  @override
  String get skillSpeaking => 'การพูด';

  @override
  String get taskDescCompleteTheWords => 'เติมตัวอักษรที่หายไปของคำในย่อหน้า';

  @override
  String get taskDescReadDailyLife =>
      'ข้อความสั้น ๆ ในชีวิตประจำวัน เช่น ประกาศ ข้อความ ตารางเวลา';

  @override
  String get taskDescReadAcademicPassage =>
      'บทความวิชาการยาวประมาณ 200 คำ 5 คำถาม';

  @override
  String get taskDescListenChooseResponse =>
      'ฟังหนึ่งประโยค แล้วเลือกคำตอบที่เหมาะสมที่สุด';

  @override
  String get taskDescListenConversation => 'บทสนทนาสั้น ๆ 2 คำถาม';

  @override
  String get taskDescListenAnnouncement =>
      'ประกาศในมหาวิทยาลัยหรือในชั้นเรียน 2 คำถาม';

  @override
  String get taskDescListenAcademicTalk => 'การบรรยายสั้น ๆ 4 คำถาม';

  @override
  String get taskDescBuildSentence => 'เรียงคำให้เป็นคำตอบที่ถูกต้อง';

  @override
  String get taskDescWriteEmail => 'เขียนอีเมลภายใน 7 นาที';

  @override
  String get taskDescAcademicDiscussion =>
      'ร่วมอภิปรายในชั้นเรียนภายใน 10 นาที';

  @override
  String get taskDescListenAndRepeat => 'พูดตาม 7 ประโยคให้ตรงกับที่ได้ยิน';

  @override
  String get taskDescTakeInterview => 'ตอบคำถามสัมภาษณ์ 4 ข้อ ข้อละ 45 วินาที';

  @override
  String get blockerTimeManagement => 'การบริหารเวลา';

  @override
  String get blockerFluency => 'ความคล่องแคล่ว';

  @override
  String get blockerArgumentation => 'การให้เหตุผล';

  @override
  String get blockerOrganization => 'การเรียบเรียง';

  @override
  String get blockerVocabulary => 'คำศัพท์';

  @override
  String get blockerGrammar => 'ไวยากรณ์';

  @override
  String get blockerDetailComprehension => 'ความเข้าใจรายละเอียด';

  @override
  String get blockerInference => 'การอนุมาน';

  @override
  String get blockerSocialConventions => 'น้ำเสียงและมารยาท';

  @override
  String get blockerIntelligibility => 'ความชัดเจนในการออกเสียง';

  @override
  String get blockerTipTimeManagement =>
      'คุณมักมีเวลาไม่พอหรือต้องรีบในช่วงท้าย ฝึกโดยจับเวลา และข้ามข้อที่ติดไปก่อน';

  @override
  String get blockerTipFluency =>
      'การหยุดและคำเติมทำให้คำตอบสั้นลง ฝึกพูดต่อเนื่องจนหมดเวลาโดยไม่หยุด';

  @override
  String get blockerTipArgumentation =>
      'บอกจุดยืนให้ชัดเจน แล้วสนับสนุนด้วยเหตุผลและตัวอย่างที่เป็นรูปธรรม';

  @override
  String get blockerTipOrganization =>
      'เชื่อมความคิดด้วยคำเชื่อม และให้แต่ละประโยคมีใจความหลักเพียงเรื่องเดียว';

  @override
  String get blockerTipVocabulary =>
      'คำที่ไม่รู้จักทำให้เข้าใจได้ยาก เรียนคำศัพท์จากบริบทและใช้คำพ้องความหมาย';

  @override
  String get blockerTipGrammar =>
      'ข้อผิดพลาดทางไวยากรณ์ทำให้ความแม่นยำลดลง ตรวจรูปกริยา ความสอดคล้องของประธานกับกริยา และลำดับคำ';

  @override
  String get blockerTipDetailComprehension =>
      'คุณพลาดรายละเอียดเฉพาะ ก่อนเลือกคำตอบ ให้หาประโยคที่ตอบคำถามได้ตรงที่สุด';

  @override
  String get blockerTipInference =>
      'ความหมายแฝงทำให้คุณตอบผิด ลองคิดว่าผู้พูดต้องการสื่ออะไร ไม่ใช่แค่สิ่งที่พูดออกมา';

  @override
  String get blockerTipSocialConventions =>
      'ปรับน้ำเสียงให้เหมาะกับผู้อ่าน ได้แก่ คำทักทาย คำขอที่สุภาพ และคำลงท้าย';

  @override
  String get blockerTipIntelligibility =>
      'ระบบจำบางคำไม่ได้ พูดให้ชัดเจนและรักษาจังหวะให้สม่ำเสมอ';

  @override
  String get focusTargetedDrill => 'แบบฝึกเฉพาะจุด';

  @override
  String get focusGuidedPractice => 'ฝึกแบบมีคำแนะนำ';

  @override
  String get focusCoachTask => 'งานที่โค้ช AI ตรวจ';

  @override
  String get focusTimedSection => 'ส่วนจับเวลา';

  @override
  String get focusReview => 'ทบทวนประจำสัปดาห์';

  @override
  String hello(String name) {
    return 'สวัสดี $name';
  }

  @override
  String get helloNoName => 'สวัสดี';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วัน',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ฝึกต่อเนื่อง $count วัน',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'คะแนนประเมินสองแบบ';

  @override
  String get noScoreYet => 'ทำแบบทดสอบวัดระดับเพื่อรับคะแนนประเมินครั้งแรก';

  @override
  String get notAssessed => 'ยังไม่ได้ประเมิน';

  @override
  String get markDayDone => 'ทำเครื่องหมายว่าเสร็จแล้ว';

  @override
  String get practiceTitle => 'ฝึกทักษะ';

  @override
  String get practiceForYou => 'แนะนำสำหรับคุณ';

  @override
  String get modeGuided => 'ฝึกแบบมีคำแนะนำ';

  @override
  String get modeTimed => 'ส่วนจับเวลา';

  @override
  String get guidedHelp => 'มีคำใบ้ บทถอดเสียง และคำอธิบายหลังทุกคำตอบ';

  @override
  String get timedHelp =>
      'จับเวลาตามข้อสอบจริง การอ่านและการฟังจะปรับระดับระหว่างโมดูล 1 กับโมดูล 2';

  @override
  String startSection(String skill) {
    return 'เริ่มส่วน$skill';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'ประมาณ $minutes นาที • $items งาน';
  }

  @override
  String get coachBadge => 'โค้ช AI';

  @override
  String questionOf(int current, int total) {
    return 'คำถามที่ $current จาก $total';
  }

  @override
  String get showHint => 'แสดงคำใบ้';

  @override
  String get hint => 'คำใบ้';

  @override
  String get answerCorrect => 'ถูกต้อง';

  @override
  String get answerIncorrect => 'ยังไม่ถูก';

  @override
  String get explanation => 'คำอธิบาย';

  @override
  String blockerLabel(String blocker) {
    return 'จุดอ่อน: $blocker';
  }

  @override
  String get checkAnswer => 'ตรวจคำตอบ';

  @override
  String get seeResults => 'ดูผลลัพธ์';

  @override
  String get timeLeft => 'เวลาที่เหลือ';

  @override
  String get completeWordsInstruction =>
      'เติมตัวอักษรที่หายไปเพื่อให้ข้อความสมบูรณ์';

  @override
  String gapSemantics(String start) {
    return 'ตัวอักษรที่หายไปหลัง $start';
  }

  @override
  String get playAudio => 'เล่น';

  @override
  String get pauseAudio => 'หยุดชั่วคราว';

  @override
  String get replayAudio => 'เล่นซ้ำ';

  @override
  String get listenOnce => 'โหมดจับเวลา: ฟังได้เพียงครั้งเดียว';

  @override
  String speedLabel(String value) {
    return 'ความเร็ว ${value}x';
  }

  @override
  String get viewTranscript => 'ดูบทถอดเสียง (โหมดมีคำแนะนำ)';

  @override
  String get hideTranscript => 'ซ่อนบทถอดเสียง';

  @override
  String get listenFirst => 'ฟังเสียงก่อน แล้วจึงตอบคำถาม';

  @override
  String get nowPlaying => 'กำลังเล่น…';

  @override
  String get audioDone => 'เล่นเสียงจบแล้ว';

  @override
  String get ttsUnavailable =>
      'เล่นเสียงไม่สำเร็จ ตรวจสอบเอนจินแปลงข้อความเป็นเสียงในการตั้งค่าโทรศัพท์';

  @override
  String get buildSentenceInstruction =>
      'แตะคำตามลำดับเพื่อเติมคำตอบให้สมบูรณ์ มีหนึ่งคำที่ไม่ได้ใช้';

  @override
  String get clearAnswer => 'ล้าง';

  @override
  String itemOf(int current, int total) {
    return 'ข้อที่ $current จาก $total';
  }

  @override
  String get yourAnswer => 'คำตอบของคุณ';

  @override
  String get correctAnswer => 'คำตอบที่ถูกต้อง';

  @override
  String get noAnswer => 'ไม่มีคำตอบ';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คำ',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words คำ';
  }

  @override
  String get draftSaved => 'บันทึกฉบับร่างไว้ในเครื่องแล้ว';

  @override
  String get submitToCoach => 'ส่งให้โค้ช AI วิเคราะห์';

  @override
  String get emailTo => 'ถึง';

  @override
  String get emailSubject => 'เรื่อง';

  @override
  String get inYourEmail => 'ในอีเมลของคุณ:';

  @override
  String get writeHere => 'เริ่มเขียน…';

  @override
  String get professorQuestion => 'คำถามของอาจารย์';

  @override
  String get classmates => 'เพื่อนร่วมชั้น';

  @override
  String get submitEmptyTitle => 'ส่งคำตอบที่สั้นไหม';

  @override
  String get submitEmptyBody =>
      'คำตอบของคุณสั้นกว่าความยาวที่แนะนำ คำตอบที่สั้นจะได้คะแนนน้อยกว่า';

  @override
  String get repeatInstruction => 'ฟังแต่ละประโยค แล้วพูดตามให้ตรงกับที่ได้ยิน';

  @override
  String sentenceOf(int current, int total) {
    return 'ประโยคที่ $current จาก $total';
  }

  @override
  String get listenNow => 'ฟัง…';

  @override
  String get recordingTapToFinish => 'กำลังบันทึกเสียง… แตะเพื่อจบ';

  @override
  String get sttReady => 'ระบบรู้จำเสียงในเครื่องพร้อมใช้งาน';

  @override
  String get sttUnavailable =>
      'ใช้การรู้จำเสียงไม่ได้ โปรดอนุญาตให้ใช้ไมโครโฟน และติดตั้งชุดเสียงภาษาอังกฤษแบบออฟไลน์';

  @override
  String get weHeard => 'สิ่งที่ระบบได้ยิน';

  @override
  String get missingWords => 'คำที่ขาดไป';

  @override
  String get nothingHeard => 'ระบบจับเสียงพูดไม่ได้เลย';

  @override
  String get interviewInstruction =>
      'ตอบแต่ละคำถามให้ละเอียดที่สุดเท่าที่ทำได้ คุณมีเวลาข้อละ 45 วินาที';

  @override
  String get getReady => 'เตรียมตัว…';

  @override
  String repeatScore(String score) {
    return 'คะแนน $score / 5';
  }

  @override
  String get modelAnswer => 'คำตอบตัวอย่าง';

  @override
  String get resultsTitle => 'ผลลัพธ์';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'คะแนนประเมิน';

  @override
  String levelUp(int level) {
    return 'เลื่อนระดับ: แบบฝึกหัดถัดไปอยู่ที่ระดับ $level';
  }

  @override
  String levelDown(int level) {
    return 'ปรับเป็นระดับ $level เพื่อปูพื้นฐานให้แน่น';
  }

  @override
  String levelSame(int level) {
    return 'คงไว้ที่ระดับ $level';
  }

  @override
  String get reviewAnswers => 'ทบทวนคำตอบ';

  @override
  String get practiseAgain => 'ฝึกอีกครั้ง';

  @override
  String get allCorrect => 'ตอบถูกทุกข้อ';

  @override
  String get feedbackTitle => 'ความคิดเห็นจากโค้ช AI';

  @override
  String get onDeviceBadge => 'ชุดวิเคราะห์ออฟไลน์';

  @override
  String get rulesBadge => 'เกณฑ์ตรวจแบบอิงกฎ';

  @override
  String taskScore(String score) {
    return 'คะแนนงาน $score / 5';
  }

  @override
  String get whatWentWell => 'สิ่งที่คุณทำได้ดี';

  @override
  String get priorityImprovements => 'สิ่งที่ควรปรับปรุงก่อน';

  @override
  String get modelReformulation => 'ตัวอย่างการเรียบเรียงใหม่';

  @override
  String get copy => 'คัดลอก';

  @override
  String get copied => 'คัดลอกแล้ว';

  @override
  String get addToPlan => 'เพิ่มในโปรแกรมของฉัน';

  @override
  String get addedToPlan => 'โปรแกรมของคุณจะเน้นเรื่องเหล่านี้แล้ว';

  @override
  String get feedbackLanguageNote =>
      'คำตอบตัวอย่างยังคงเป็นภาษาอังกฤษ ซึ่งเป็นภาษาของข้อสอบ';

  @override
  String get coachTitle => 'โค้ช AI';

  @override
  String get coachIntro =>
      'ตรวจการเขียนและการพูดของคุณตามเกณฑ์ TOEFL ได้แก่ จุดแข็ง สิ่งที่ควรปรับปรุง 2–3 ข้อ และคำตอบตัวอย่าง';

  @override
  String get modelReady => 'ดาวน์โหลดแล้ว พร้อมใช้งาน';

  @override
  String get modelNotInstalled => 'ยังไม่ได้ดาวน์โหลด';

  @override
  String modelDownloading(int percent) {
    return 'กำลังดาวน์โหลด… $percent%';
  }

  @override
  String get modelErrorWifi =>
      'เชื่อมต่อ Wi-Fi เพื่อดาวน์โหลด หรือปิด “ดาวน์โหลดผ่าน Wi-Fi เท่านั้น”';

  @override
  String get modelErrorFailed =>
      'ดาวน์โหลดไม่สำเร็จ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get modelErrorDevice =>
      'โทรศัพท์เครื่องนี้ใช้ชุดวิเคราะห์ออฟไลน์ไม่ได้ เกณฑ์ตรวจแบบอิงกฎจะตรวจคำตอบของคุณแทน';

  @override
  String get usingRules =>
      'ระหว่างที่ชุดวิเคราะห์ยังไม่พร้อม เกณฑ์ตรวจแบบอิงกฎจะตรวจคำตอบของคุณ';

  @override
  String get coachedTasks => 'งานที่ตรวจแล้ว';

  @override
  String get recurringBlockers => 'จุดอ่อนที่พบบ่อยของคุณ';

  @override
  String get noBlockers => 'ยังไม่พบจุดอ่อน';

  @override
  String get recentFeedback => 'ความคิดเห็นล่าสุด';

  @override
  String get noFeedback =>
      'ส่งงานการเขียนหรือการพูดเพื่อรับความคิดเห็นครั้งแรก';

  @override
  String get downloadModel => 'ดาวน์โหลดชุดวิเคราะห์';

  @override
  String get welcomeTitle => 'ค้นหาระดับ TOEFL ของคุณ';

  @override
  String get welcomeBody =>
      'ทำแบบทดสอบวัดระดับเพียงครั้งเดียว ระบบจะวัดทั้ง 4 ทักษะและจัดโปรแกรมสำหรับคุณโดยเฉพาะไปจนถึงวันสอบ';

  @override
  String get yourName => 'ชื่อของคุณ';

  @override
  String get diagnosticCardBody =>
      'การอ่าน การฟัง การเขียน และการพูด ตามรูปแบบ TOEFL iBT ปี 2026';

  @override
  String partOf(int current, int total) {
    return 'ส่วนที่ $current จาก $total';
  }

  @override
  String get diagnosticSaving => 'กำลังคำนวณจุดเริ่มต้นของคุณ…';

  @override
  String get baselineTitle => 'จุดเริ่มต้นของคุณ';

  @override
  String get diagnosticComplete => 'ทำแบบทดสอบวัดระดับเสร็จแล้ว';

  @override
  String get priorityBlocker => 'จุดอ่อนที่ควรแก้ก่อน';

  @override
  String get startingLevels => 'กำหนดระดับเริ่มต้นสำหรับการฝึกแบบปรับระดับแล้ว';

  @override
  String get statsTitle => 'ความคืบหน้า';

  @override
  String get scoreEvolution => 'พัฒนาการของคะแนน';

  @override
  String get last30Days => '30 วันที่ผ่านมา';

  @override
  String get notEnoughData => 'ฝึกอีกสักสองสามครั้งเพื่อดูกราฟของคุณ';

  @override
  String get skillMastery => 'ความเชี่ยวชาญแต่ละทักษะ';

  @override
  String get recentSessions => 'การฝึกล่าสุด';

  @override
  String get showMore => 'ดูเพิ่มเติม';

  @override
  String get noSessions => 'ยังไม่มีการฝึก';

  @override
  String get today => 'วันนี้';

  @override
  String get yesterday => 'เมื่อวาน';

  @override
  String targetBand(String band) {
    return 'เป้าหมาย $band';
  }

  @override
  String chartSemantics(String band) {
    return 'คะแนนรวมใน 30 วันที่ผ่านมา ล่าสุด $band';
  }

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String get offlineCoach => 'ชุดวิเคราะห์ออฟไลน์';

  @override
  String get packStandardHint =>
      'ความคิดเห็นคุณภาพดีที่สุด เหมาะกับโทรศัพท์ที่มี RAM 8 GB ขึ้นไป';

  @override
  String get packCompactHint =>
      'ชุดที่เบากว่า สำหรับโทรศัพท์ที่มีหน่วยความจำน้อยกว่า';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'ดาวน์โหลดผ่าน Wi-Fi เท่านั้น';

  @override
  String get verifyModel => 'ตรวจสอบ';

  @override
  String get removeModel => 'ลบ';

  @override
  String get removeModelConfirm =>
      'ลบชุดวิเคราะห์ออกจากโทรศัพท์เครื่องนี้ไหม คุณดาวน์โหลดใหม่ได้ภายหลัง';

  @override
  String get preferences => 'ค่ากำหนด';

  @override
  String get language => 'ภาษา';

  @override
  String get languageSystem => 'ตามระบบ';

  @override
  String get displayName => 'ชื่อ';

  @override
  String get reminderTime => 'การแจ้งเตือนให้ฝึกทุกวัน';

  @override
  String get explanationsInEnglish => 'แสดงคำอธิบายเป็นภาษาอังกฤษ';

  @override
  String get explanationsInEnglishHint =>
      'แสดงคำใบ้ คำอธิบาย และความคิดเห็นจากโค้ชเป็นภาษาอังกฤษแทนภาษาของแอป ข้อสอบเป็นภาษาอังกฤษเสมอ';

  @override
  String get ruleFallback => 'การตรวจสำรองแบบอิงกฎ';

  @override
  String get ruleFallbackHint => 'ตรวจคำตอบตามเกณฑ์เมื่อโมเดลใช้งานไม่ได้';

  @override
  String get about => 'เกี่ยวกับ';

  @override
  String versionLabel(String version) {
    return 'เวอร์ชัน $version';
  }

  @override
  String get trademark =>
      'TOEFL และ TOEFL iBT เป็นเครื่องหมายการค้าจดทะเบียนของ ETS ส่วน TOEFL MASTER เป็นแอปการศึกษาอิสระ ไม่ได้รับการรับรองหรืออนุมัติจาก ETS';

  @override
  String get estimateDisclaimer =>
      'คะแนนทั้งหมดเป็นการประเมินเพื่อการเรียนรู้ ไม่ใช่คะแนน TOEFL อย่างเป็นทางการ';

  @override
  String get retakeDiagnostic => 'ทำแบบทดสอบวัดระดับอีกครั้ง';

  @override
  String get resetProgress => 'รีเซ็ตความคืบหน้า';

  @override
  String get resetConfirm => 'ลบการฝึกทั้งหมด ระดับ และโปรแกรมของคุณไหม';

  @override
  String get resetAction => 'รีเซ็ต';

  @override
  String moduleLabel(int module) {
    return 'โมดูล $module';
  }

  @override
  String get adaptiveEasier => 'ปรับระดับ: ง่ายขึ้น';

  @override
  String get adaptiveHarder => 'ปรับระดับ: ยากขึ้น';

  @override
  String get adaptiveSame => 'ปรับระดับ: ระดับเดิม';

  @override
  String moduleComplete(int module) {
    return 'โมดูล $module เสร็จสิ้น';
  }

  @override
  String get module2Intro => 'โมดูล 2 จะปรับตามผลของคุณในโมดูล 1';

  @override
  String get sectionComplete => 'จบส่วนนี้แล้ว';

  @override
  String sectionBand(String skill) {
    return 'ส่วน$skill';
  }

  @override
  String get showTable => 'แสดงตารางข้อมูล';

  @override
  String get showChart => 'แสดงกราฟ';

  @override
  String get progressHeader => 'ความคืบหน้า';

  @override
  String get modelChoiceLabel => 'เวอร์ชันของชุดวิเคราะห์';

  @override
  String get nameNotSet => 'ยังไม่ได้ตั้ง';

  @override
  String get actionSave => 'บันทึก';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'โค้ชส่วนตัวของคุณสำหรับ TOEFL iBT';

  @override
  String get loginTitle => 'ยินดีต้อนรับ';

  @override
  String get loginBody =>
      'ลงชื่อเข้าใช้ด้วยบัญชี Google เพื่อเริ่มต้น ความคืบหน้าและแผนของคุณจะปลอดภัย และใช้ต่อได้บนโทรศัพท์ทุกเครื่อง';

  @override
  String get loginBenefitSync =>
      'บันทึกความคืบหน้าและซิงค์ระหว่างโทรศัพท์ของคุณ';

  @override
  String get loginBenefitPlan => 'โปรแกรมสำหรับคุณโดยเฉพาะ จนถึงวันสอบ';

  @override
  String get loginBenefitAlerts =>
      'รับการแจ้งเตือนทันทีเมื่อมีแบบฝึกหัดและบทเรียนใหม่';

  @override
  String get loginOffline =>
      'ไม่มีการเชื่อมต่ออินเทอร์เน็ต การลงชื่อเข้าใช้ต้องใช้อินเทอร์เน็ต หลังจากนั้นแอปจะใช้งานแบบออฟไลน์ได้ด้วย';

  @override
  String get sessionExpired =>
      'เซสชันของคุณหมดอายุแล้ว โปรดลงชื่อเข้าใช้อีกครั้ง ความคืบหน้าบนโทรศัพท์เครื่องนี้ยังอยู่ครบ';

  @override
  String get accountHeader => 'บัญชีและการซิงค์';

  @override
  String get signInGoogle => 'ดำเนินการต่อด้วย Google';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'ลงชื่อเข้าใช้ไม่สำเร็จ: $reason';
  }

  @override
  String get syncNow => 'ซิงค์ตอนนี้';

  @override
  String syncLast(String time) {
    return 'ซิงค์ล่าสุด: $time';
  }

  @override
  String get syncNever => 'ยังไม่ได้ซิงค์';

  @override
  String get syncRunning => 'กำลังซิงค์…';

  @override
  String get syncOffline =>
      'ออฟไลน์อยู่ งานของคุณบันทึกไว้ในโทรศัพท์เครื่องนี้และจะซิงค์ภายหลัง';

  @override
  String get syncFailed => 'ซิงค์ไม่สำเร็จ ระบบจะลองอีกครั้งโดยอัตโนมัติ';

  @override
  String get signOut => 'ออกจากระบบ';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'มีผลลัพธ์ $count รายการที่ยังไม่ถึงเซิร์ฟเวอร์ หากออกจากระบบตอนนี้ ผลลัพธ์เหล่านี้จะถูกลบออกจากโทรศัพท์เครื่องนี้',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'ออกจากระบบต่อไป';

  @override
  String get deleteAccount => 'ลบบัญชีของฉัน';

  @override
  String get deleteAccountConfirm =>
      'ลบบัญชีและความคืบหน้าทั้งหมดของคุณบนเซิร์ฟเวอร์ของเราไหม การดำเนินการนี้ย้อนกลับไม่ได้';

  @override
  String get deleteAccountFailed =>
      'ลบบัญชีไม่สำเร็จ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get resetNeedsNetwork =>
      'เชื่อมต่ออินเทอร์เน็ตเพื่อรีเซ็ตความคืบหน้าของบัญชี';

  @override
  String get notificationsTitle => 'การแจ้งเตือน';

  @override
  String get notificationsEmpty =>
      'ยังไม่มีการแจ้งเตือน บทเรียนและแบบฝึกหัดใหม่จะแสดงที่นี่';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'การแจ้งเตือน ยังไม่ได้อ่าน $count รายการ',
      zero: 'การแจ้งเตือน',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'เปิด';

  @override
  String get newContentTitle => 'มีเนื้อหาใหม่';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มีรายการใหม่พร้อมแล้ว $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'บทเรียน';

  @override
  String get coursesEmpty =>
      'ยังไม่มีบทเรียน บทเรียนจะดาวน์โหลดอัตโนมัติเมื่อคุณออนไลน์';

  @override
  String get coursesEntry => 'บทเรียนและเทคนิค';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count บทเรียน อ่านแบบออฟไลน์ได้',
      zero: 'ดาวน์โหลดเมื่อคุณออนไลน์',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'จุดยืนชัดเจน';

  @override
  String get fbClearPositionBody =>
      'คุณบอกจุดยืนตั้งแต่ต้น ทำให้ติดตามความคิดเห็นของคุณได้ง่าย';

  @override
  String get fbJoinDiscussionTitle => 'คุณมีส่วนร่วมในการอภิปราย';

  @override
  String get fbJoinDiscussionBody =>
      'การอ้างถึงโพสต์ของเพื่อนร่วมชั้นแสดงว่าคุณมีส่วนร่วมในบทสนทนาจริง';

  @override
  String get fbConcreteSupportTitle => 'การสนับสนุนที่เป็นรูปธรรม';

  @override
  String get fbConcreteSupportBody =>
      'ตัวอย่างหรือรายละเอียดของคุณทำให้ข้อโต้แย้งน่าเชื่อถือ';

  @override
  String get fbEveryPointCoveredTitle => 'ครบทุกประเด็น';

  @override
  String get fbEveryPointCoveredBody => 'อีเมลของคุณตอบทุกสิ่งที่โจทย์ขอ';

  @override
  String get fbPoliteRequestsTitle => 'คำขอที่สุภาพ';

  @override
  String get fbPoliteRequestsBody =>
      'วลีอย่าง “Could you…” ทำให้น้ำเสียงเหมาะกับผู้อ่าน';

  @override
  String get fbLinkedIdeasTitle => 'ความคิดที่เชื่อมโยงกัน';

  @override
  String get fbLinkedIdeasBody =>
      'คุณใช้คำเชื่อมหลายแบบเพื่อเชื่อมประโยคเข้าด้วยกัน';

  @override
  String get fbWellDevelopedTitle => 'ขยายความได้ดี';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words คำ',
    );
    return 'ด้วยความยาว $_temp0 คุณเขียนได้เกินขั้นต่ำของงานนี้';
  }

  @override
  String get fbCompletedTaskTitle => 'คุณทำงานเสร็จแล้ว';

  @override
  String get fbCompletedTaskBody =>
      'การเขียนคำตอบให้ครบภายใต้ความกดดันด้านเวลาคือก้าวแรก ต่อไปมาทำให้คำตอบหนักแน่นขึ้นกัน';

  @override
  String get fbCoverBulletsTitle => 'ตอบให้ครบทุกข้อย่อย';

  @override
  String get fbCoverBulletsBody =>
      'ผู้ตรวจจะดูว่าอีเมลทำครบทั้งสามอย่างที่โจทย์ขอหรือไม่ เขียนอย่างน้อยหนึ่งประโยคต่อข้อ';

  @override
  String get fbOpenGreetingTitle => 'เริ่มด้วยคำทักทาย';

  @override
  String get fbOpenGreetingBody =>
      'เริ่มด้วย “Dear…” หรือ “Hi…” ตามด้วยชื่อหรือตำแหน่งของผู้อ่าน';

  @override
  String get fbCloseEmailTitle => 'ปิดท้ายอีเมลให้เหมาะสม';

  @override
  String get fbCloseEmailBody =>
      'ปิดท้ายด้วยประโยคอย่าง “Thank you for your help. Best regards,” แล้วตามด้วยชื่อของคุณ';

  @override
  String get fbOpinionFirstTitle => 'บอกความคิดเห็นก่อน';

  @override
  String get fbOpinionFirstBody =>
      'เริ่มด้วยประโยคเดียวที่ตอบคำถามของอาจารย์ เช่น “I believe…”';

  @override
  String get fbAddExampleTitle => 'เพิ่มตัวอย่างที่เจาะจง';

  @override
  String get fbAddExampleBody =>
      'สนับสนุนเหตุผลหลักด้วยกรณีที่เป็นรูปธรรมหนึ่งกรณี โดยขึ้นต้นด้วย “For example”';

  @override
  String get fbRespondClassmateTitle => 'ตอบเพื่อนร่วมชั้น';

  @override
  String fbRespondClassmateBody(String name) {
    return 'กล่าวถึงความคิดของ $name แล้วแสดงว่าเห็นด้วย หรืออธิบายว่าทำไมคุณจึงมองต่างออกไป';
  }

  @override
  String get fbDevelopAnswerTitle => 'ขยายคำตอบของคุณ';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words คำ',
    );
    return 'ตั้งเป้าอย่างน้อย $_temp0 เพิ่มเหตุผลและอธิบายว่าทำไมจึงสำคัญ';
  }

  @override
  String get fbVaryTransitionsTitle => 'ใช้คำเชื่อมให้หลากหลาย';

  @override
  String fbVaryTransitionsBody(String word) {
    return 'คุณใช้ “$word” ซ้ำ ลองสลับกับ “In addition” “Consequently” หรือ “As a result”';
  }

  @override
  String get fbCapitalizationTitle => 'ตรวจตัวพิมพ์ใหญ่';

  @override
  String get fbCapitalizationBody =>
      'ขึ้นต้นทุกประโยคด้วยตัวพิมพ์ใหญ่ และเขียน “I” เป็นตัวพิมพ์ใหญ่เสมอ';

  @override
  String get fbBroadenVocabularyTitle => 'เพิ่มความหลากหลายของคำศัพท์';

  @override
  String get fbBroadenVocabularyBody =>
      'มีหลายคำที่ใช้ซ้ำบ่อย ใช้คำพ้องความหมายเพื่อแสดงคลังคำศัพท์ที่กว้างขึ้น';

  @override
  String get fbConversationalPaceTitle => 'จังหวะการพูดแบบสนทนา';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm คำต่อนาที',
    );
    return 'ประมาณ $_temp0 เป็นธรรมชาติและฟังง่าย';
  }

  @override
  String get fbPersonalExamplesTitle => 'ตัวอย่างจากประสบการณ์ของคุณ';

  @override
  String get fbPersonalExamplesBody =>
      'คุณสนับสนุนคำตอบด้วยประสบการณ์ของตัวเอง ตามที่การสัมภาษณ์ต้องการ';

  @override
  String get fbClearOpinionsTitle => 'ความคิดเห็นชัดเจน';

  @override
  String get fbClearOpinionsBody =>
      'เมื่อถูกถามความคิดเห็น คุณบอกความคิดเห็นตรง ๆ ก่อนอธิบาย';

  @override
  String get fbFewHesitationsTitle => 'ลังเลน้อย';

  @override
  String get fbFewHesitationsBody =>
      'คำเติมอย่าง “um” มีน้อย และไม่รบกวนความหมาย';

  @override
  String get fbAnsweredEveryTitle => 'คุณตอบครบทุกคำถาม';

  @override
  String get fbAnsweredEveryBody =>
      'การพูดต่อเนื่องภายใต้ความกดดันด้านเวลาคือทักษะหลัก ฝึกพูดออกเสียงทุกวันต่อไป';

  @override
  String get fbUseFullTimeTitle => 'ใช้เวลาให้ครบ 45 วินาที';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds วินาทีต่อคำถาม',
    );
    return 'คุณพูดประมาณ $_temp0 เพิ่มเหตุผลและตัวอย่างในแต่ละคำตอบ';
  }

  @override
  String get fbBuildFluencyTitle => 'เสริมความคล่องแคล่ว';

  @override
  String get fbBuildFluencyBody =>
      'คุณพูดค่อนข้างช้า ฝึกประโยคเปิดอย่าง “The main reason is…” จนพูดได้โดยอัตโนมัติ';

  @override
  String get fbReduceFillersTitle => 'ลดคำเติม';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คำ',
    );
    return 'เรานับคำเติมได้ $_temp0 การหยุดเงียบสั้น ๆ ฟังดูมั่นใจกว่า “um”';
  }

  @override
  String get fbGiveExamplesTitle => 'ยกตัวอย่าง';

  @override
  String get fbGiveExamplesBody =>
      'คำถามแรก ๆ ถามถึงประสบการณ์ของคุณ เล่าถึงช่วงเวลาที่เจาะจงหนึ่งช่วงในแต่ละคำถาม';

  @override
  String get fbLinkIdeasTitle => 'เชื่อมโยงความคิด';

  @override
  String get fbLinkIdeasBody =>
      'ใช้คำเชื่อมอย่าง “because” “for example” และ “on the other hand” ระหว่างประโยค';

  @override
  String get fbFirstAttemptTitle => 'ความพยายามครั้งแรก';

  @override
  String get fbFirstAttemptBody =>
      'ครั้งนี้แทบไม่มีอะไรให้ประเมิน ลองอีกครั้ง แล้วเขียนหรือพูดให้มากที่สุดเท่าที่ทำได้';

  @override
  String get fbFullAnswerTitle => 'ตอบให้ครบถ้วน';

  @override
  String get fbFullAnswerBody =>
      'คำตอบที่ว่างหรือสั้นมากจะได้ 0 คะแนน เริ่มด้วยประโยคเดียวที่ตอบคำถาม';

  @override
  String get fbUseModelTitle => 'ใช้คำตอบตัวอย่าง';

  @override
  String get fbUseModelBody =>
      'อ่านการเรียบเรียงใหม่ด้านล่างออกเสียง แล้วลองทำงานนี้อีกครั้งด้วยคำพูดของคุณเอง';

  @override
  String get fbVaryStructureTitle => 'ใช้โครงสร้างประโยคให้หลากหลาย';

  @override
  String get fbVaryStructureBody =>
      'ผสมประโยคสั้นกับประโยคยาวที่ใช้ “although” “which” หรือ “because”';

  @override
  String get fbPreciseWordsTitle => 'ใช้คำที่แม่นยำขึ้น';

  @override
  String get fbPreciseWordsBody =>
      'แทนคำกว้าง ๆ อย่าง “good” หรือ “things” ด้วยคำศัพท์ที่แม่นยำ';

  @override
  String get criterionElaboration => 'การขยายความ';

  @override
  String get criterionLanguageRange => 'ความหลากหลายทางภาษา';

  @override
  String get criterionAccuracy => 'ความแม่นยำ';

  @override
  String get criterionSocialConventions => 'ธรรมเนียมทางสังคม';

  @override
  String get criterionPaceFluency => 'จังหวะและความคล่องแคล่ว';

  @override
  String get analysisTitle => 'วิเคราะห์คำตอบ';

  @override
  String get analysisStepPrepare => 'กำลังเตรียมคำตอบของคุณ';

  @override
  String get analysisStepSend => 'กำลังส่งคำตอบของคุณ';

  @override
  String get analysisStepAnalyse => 'กำลังตรวจไวยากรณ์และโครงสร้าง';

  @override
  String get analysisStepAnalyseDevice =>
      'กำลังตรวจไวยากรณ์และโครงสร้างในโทรศัพท์เครื่องนี้';

  @override
  String get analysisStepPlan => 'กำลังอัปเดตโปรแกรมของคุณ';

  @override
  String get analysisStepSave => 'กำลังบันทึกผลของคุณ';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: 'มีคำตอบอีก $ahead รายการในคิวก่อนของคุณ',
      zero: 'คำตอบของคุณเป็นคิวถัดไป',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'ไม่มีการเชื่อมต่อ การวิเคราะห์จะเริ่มทันทีที่คุณกลับมาออนไลน์';

  @override
  String get analysisFailedBody =>
      'วิเคราะห์ไม่สำเร็จ ลองอีกครั้งหรือใช้ผลประเมินทันที';

  @override
  String get analysisCancelled =>
      'ยกเลิกการวิเคราะห์แล้ว คำตอบนี้ไม่ได้ถูกบันทึก';

  @override
  String get analysisReadyTitle => 'ความคิดเห็นจากโค้ชพร้อมแล้ว';

  @override
  String analysisReadyBody(String task) {
    return '$task: ดูคะแนนและจุดที่ควรแก้ไขของคุณ';
  }

  @override
  String get analysisCancelTitle => 'ยกเลิกการวิเคราะห์นี้ไหม';

  @override
  String get analysisCancelBody =>
      'คำตอบนี้จะไม่ได้รับคะแนนและจะไม่ถูกบันทึกในประวัติของคุณ';

  @override
  String get analysisKeep => 'วิเคราะห์ต่อ';

  @override
  String get analysisCancel => 'ยกเลิกการวิเคราะห์';

  @override
  String get analysisUseEstimate => 'ใช้ผลประเมินทันที';

  @override
  String get analysisOpenFeedback => 'ดูความคิดเห็น';

  @override
  String get analysisBackground => 'ทำงานต่อเบื้องหลัง';

  @override
  String get analysisLimitReached =>
      'คุณใช้การวิเคราะห์บนเซิร์ฟเวอร์ของวันนี้ครบแล้ว คำตอบนี้จึงได้รับการตรวจในโทรศัพท์เครื่องนี้แทน';

  @override
  String get analysisBackgroundHint =>
      'คุณออกจากหน้านี้แล้วฝึกต่อได้ เราจะแจ้งให้ทราบทันทีที่ความคิดเห็นพร้อม';

  @override
  String get analysisNotFound => 'การวิเคราะห์นี้ไม่มีให้ดูแล้ว';

  @override
  String get analysisStripWaiting => 'การวิเคราะห์กำลังรอการเชื่อมต่อ';

  @override
  String get analysingShort => 'กำลังวิเคราะห์…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'กำลังวิเคราะห์ $count คำตอบ',
      one: 'กำลังวิเคราะห์คำตอบของคุณ',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      'คะแนนประเมินรวมจะแสดงเมื่อวิเคราะห์คำตอบการเขียนและการพูดของคุณเสร็จแล้ว คุณออกจากหน้านี้ได้ เราจะแจ้งให้ทราบ';

  @override
  String get sectionPendingBody =>
      'คะแนนของส่วนนี้จะแสดงเมื่อวิเคราะห์คำตอบของคุณเสร็จแล้ว คุณออกจากหน้านี้ได้ เราจะแจ้งให้ทราบ';

  @override
  String get engineBadge => 'ระบบวิเคราะห์เพื่อการเรียนรู้';

  @override
  String get engineNote =>
      'คำตอบการเขียนและข้อความถอดเสียงของคำตอบการพูดของคุณจะถูกส่งไปยังเซิร์ฟเวอร์ของเรา เพื่อให้ระบบวิเคราะห์เพื่อการเรียนรู้ให้คะแนน เราไม่ส่งเสียงของคุณเลย หากไม่มีการเชื่อมต่อ ชุดวิเคราะห์ออฟไลน์จะทำงานแทนหากดาวน์โหลดไว้แล้ว มิฉะนั้นการวิเคราะห์จะรอจนกว่าคุณจะกลับมาออนไลน์';

  @override
  String get signingIn => 'กำลังลงชื่อเข้าใช้…';

  @override
  String get micStarting => 'กำลังเปิดไมโครโฟน…';

  @override
  String get sessionTitle => 'เซสชันวันนี้';

  @override
  String sessionStart(String duration) {
    return 'เริ่มเซสชัน $duration';
  }

  @override
  String get sessionAgain => 'อีกหนึ่งเซสชัน';

  @override
  String get sessionSheetTitle => 'คุณมีเวลาเท่าไร';

  @override
  String get sessionSheetHint =>
      'เซสชันจะปรับตามเวลาของคุณ และระบบจะจำตัวเลือกไว้ใช้ครั้งหน้า';

  @override
  String get sessionFlash => 'แบบเร็ว';

  @override
  String get sessionStandard => 'มาตรฐาน';

  @override
  String get sessionFull => 'แบบเต็ม';

  @override
  String get sessionFlashHint => 'แบบฝึกสั้นๆ 2 หรือ 3 ข้อ ตรงจุดอ่อนของคุณ';

  @override
  String get sessionStandardHint =>
      'หนึ่งโมดูลเต็มของทักษะวันนี้ แล้วทบทวนสั้นๆ';

  @override
  String get sessionFullHint =>
      'โมดูลจับเวลาเหมือนวันสอบจริง พร้อมงานการเขียนหรือการพูดหนึ่งงาน';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count แบบฝึก',
    );
    return '$_temp0 • ประมาณ $minutes นาที';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'สร้างจากวันที่ $day ในแผนของคุณ: $skill';
  }

  @override
  String get sessionDoneTitle => 'จบเซสชันแล้ว';

  @override
  String get sessionXpPending =>
      'XP ของคำตอบการเขียนและการพูดจะเพิ่มเมื่อผลประเมินพร้อม';

  @override
  String minutesShort(int minutes) {
    return '$minutes นาที';
  }

  @override
  String hoursShort(int hours) {
    return '$hours ชม.';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'อีก $days วันถึงวันสอบ',
      one: 'สอบพรุ่งนี้',
      zero: 'สอบวันนี้',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'โหมดเข้มข้น';

  @override
  String get intensiveNote => 'โหมดเข้มข้น: ทุกแบบฝึกจับเวลาเหมือนวันสอบจริง';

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
    return 'ระดับ $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return 'อีก $xp XP ถึงระดับ $level';
  }

  @override
  String xpToTier(int xp, String tier) {
    return 'อีก $xp XP ถึงขั้น $tier';
  }

  @override
  String get goalTitle => 'เป้าหมายวันนี้';

  @override
  String get goalReached => 'ถึงเป้าหมายวันนี้แล้ว';

  @override
  String goalProgress(int xp, int goal) {
    return 'วันนี้ $xp / $goal XP';
  }

  @override
  String get tierFoundations => 'พื้นฐาน';

  @override
  String get tierIntermediate => 'ระดับกลาง';

  @override
  String get tierAdvanced => 'ขั้นสูง';

  @override
  String get tierExpert => 'ผู้เชี่ยวชาญ';

  @override
  String get tierMastery => 'เชี่ยวชาญเต็มขั้น';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier ขั้นความเชี่ยวชาญ $index จาก 5';
  }

  @override
  String get badgeFirstSteps => 'ก้าวแรก';

  @override
  String get badgeFirstStepsHint => 'ทำแบบฝึกแรกให้จบ';

  @override
  String get badgeDiagnostic => 'จุดเริ่มต้น';

  @override
  String get badgeDiagnosticHint => 'ทำแบบทดสอบวัดระดับให้เสร็จ';

  @override
  String get badgeAllSkills => 'รอบด้าน';

  @override
  String get badgeAllSkillsHint =>
      'ฝึกครบทั้งสี่ทักษะ อย่างน้อยทักษะละหนึ่งครั้ง';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ต่อเนื่อง $count วัน',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ฝึกติดต่อกัน $count วัน การพักหนึ่งวันต่อสัปดาห์ไม่ทำให้สถิติขาด',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'ไร้ที่ติ';

  @override
  String get badgeFlawlessHint =>
      'ได้คะแนนเต็มในแบบฝึกที่มีตั้งแต่ 5 คะแนนขึ้นไป';

  @override
  String get badgeCoached => 'รีวิวจากโค้ช 10 ครั้ง';

  @override
  String get badgeCoachedHint =>
      'ส่งคำตอบการเขียนหรือการพูด 10 ข้อเพื่อรับผลประเมิน';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'สะสม XP รวมให้ได้ $xp';
  }

  @override
  String get badgeAdvanced => 'ถึงขั้นสูง';

  @override
  String get badgeAdvancedHint => 'ไปให้ถึงขั้นสูงในทักษะใดทักษะหนึ่ง';

  @override
  String get badgeMastery => 'ความเชี่ยวชาญสูงสุด';

  @override
  String get badgeMasteryHint =>
      'ไปให้ถึงขั้นเชี่ยวชาญเต็มขั้นในทักษะใดทักษะหนึ่ง';

  @override
  String badgeBand(String band) {
    return 'คะแนน $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'ทำคะแนนประเมินรวมให้ถึง $band';
  }

  @override
  String get badgeGoal => 'สัปดาห์สม่ำเสมอ';

  @override
  String get badgeGoalHint => 'ทำเป้าหมายรายวันให้ได้ใน 7 วันที่ต่างกัน';

  @override
  String get badgeEarned => 'ได้รับแล้ว';

  @override
  String get badgeLocked => 'ยังไม่ได้รับ';

  @override
  String get badgesTitle => 'เหรียญตรา';

  @override
  String badgesCount(int count, int total) {
    return '$count จาก $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'ถึงระดับ $level แล้ว';
  }

  @override
  String get rewardLevelBody =>
      'ความสม่ำเสมอให้ผลเสมอ แบบฝึกที่ยากขึ้นให้ XP มากขึ้น';

  @override
  String rewardTierTitle(String tier) {
    return 'ถึงขั้น $tier แล้ว';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: คุณเลื่อนขึ้นหนึ่งขั้นความเชี่ยวชาญ';
  }

  @override
  String rewardGoalBody(int xp) {
    return 'วันนี้ $xp XP พรุ่งนี้กลับมาฝึกต่อเพื่อรักษาสถิติ';
  }

  @override
  String get rewardAlso => 'ได้รับเพิ่มเติม';

  @override
  String get studyHeader => 'การเรียน';

  @override
  String get examDate => 'วันสอบ';

  @override
  String get sessionLengthSetting => 'ความยาวเซสชันตามปกติ';

  @override
  String reminderHint(String time) {
    return 'แจ้งเตือนเวลา $time ในวันที่คุณยังไม่ได้ฝึก';
  }

  @override
  String get reminderAt => 'เวลาแจ้งเตือน';

  @override
  String get soundHeader => 'เสียง';

  @override
  String get soundEffects => 'เอฟเฟกต์เสียง';

  @override
  String get soundEffectsHint =>
      'เสียงเบาๆ เมื่อตอบถูก จบโมดูล และขึ้นระดับใหม่';

  @override
  String get studyMusic => 'เพลงช่วยโฟกัส';

  @override
  String get studyMusicHint =>
      'เพลงโลไฟเบาๆ ระหว่างทำแบบฝึก และจะหยุดชั่วคราวเมื่อเล่นเสียงของการฟังและขณะคุณพูด';

  @override
  String get reminderChannel => 'การแจ้งเตือนให้ฝึก';

  @override
  String get reminderChannelHint => 'แจ้งเตือนวันละครั้ง ตามเวลาที่คุณเลือก';

  @override
  String get reminderTitle => 'เซสชัน TOEFL ของคุณพร้อมแล้ว';

  @override
  String reminderBody(String duration) {
    return 'ฝึก $duration วันนี้ เพื่อก้าวหน้าต่อไป';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รักษาสถิติต่อเนื่อง $count วันไว้ เซสชันสั้นๆ ก็พอ',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'อีก $days วันถึงวันสอบ เซสชันของวันนี้พร้อมแล้ว',
      one: 'สอบพรุ่งนี้ เซสชันของวันนี้พร้อมแล้ว',
      zero: 'วันสอบแล้ว ทบทวนเบาๆ ก็พอ ขอให้โชคดี',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'ยินดีต้อนรับกลับมา';

  @override
  String get diagnosticResumeBody =>
      'แบบทดสอบวัดระดับของคุณหยุดไว้ชั่วคราว คำตอบถูกบันทึกไว้แล้ว ทำต่อจากจุดที่ค้างไว้ได้เลย';

  @override
  String diagnosticProgress(int done, int total) {
    return 'แบบฝึกที่ทำแล้ว: $done / $total';
  }

  @override
  String get diagnosticResume => 'ทำแบบทดสอบต่อ';

  @override
  String get levelTestTitle => 'แบบทดสอบวัดระดับ';

  @override
  String get levelTestStart => 'เริ่มแบบทดสอบ';

  @override
  String minutesAbout(int minutes) {
    return 'ประมาณ $minutes นาที';
  }

  @override
  String get welcomeWhyLevel => 'ระดับของคุณในแต่ละทักษะทั้ง 4 ด้าน';

  @override
  String get welcomeWhyProgram => 'โปรแกรมที่วางตามวันสอบของคุณ';

  @override
  String get welcomeWhyUnique =>
      'แบบทดสอบที่สุ่มมาเพื่อคุณโดยเฉพาะ ไม่มีชุดไหนซ้ำกัน';

  @override
  String get diagnosticPauseTitle => 'หยุดแบบทดสอบชั่วคราวไหม';

  @override
  String get diagnosticPauseBody =>
      'คำตอบของคุณถูกบันทึกไว้แล้ว คุณจะได้ทำต่อจากแบบฝึกนี้ด้วยคำถามชุดเดิม';

  @override
  String get diagnosticPauseStay => 'ทำต่อ';

  @override
  String get diagnosticPauseLeave => 'หยุดชั่วคราว';

  @override
  String get buildMyProgram => 'สร้างโปรแกรมของฉัน';

  @override
  String get programFollowsAnalyses =>
      'คำตอบการเขียนและการพูดของคุณยังอยู่ระหว่างการวิเคราะห์ โปรแกรมจะนำผลมาใช้ทันทีที่พร้อม';

  @override
  String get goalDateTitle => 'คุณจะสอบเมื่อไร';

  @override
  String get goalDateBody =>
      'โปรแกรมจะนับถอยหลังไปถึงวันนั้น เริ่มจากวิธีทำข้อสอบ แล้วจึงทำข้อสอบจำลองเต็มรูปแบบในช่วงสัปดาห์ท้าย ๆ';

  @override
  String get goalDatePick => 'เลือกวันที่';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'อีก $months เดือน',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'ยังไม่มีวันสอบ';

  @override
  String get goalNoDateHint =>
      'โปรแกรมจะดำเนินไปทีละสัปดาห์ เพิ่มวันสอบได้เมื่อสมัครสอบแล้ว';

  @override
  String get goalTargetTitle => 'คุณตั้งเป้าคะแนนไว้เท่าไร';

  @override
  String get goalTargetBody =>
      'ตรวจดูคะแนนที่มหาวิทยาลัยหรือที่ทำงานกำหนด แล้วเลือกระดับคะแนนนั้น';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'ประมาณ $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'ระดับของคุณตอนนี้: $band';
  }

  @override
  String get goalTimeTitle => 'มีเวลาวันละเท่าไร';

  @override
  String get goalTimeBody =>
      'เลือกเวลาที่คุณทำได้ต่อเนื่องทุกวัน และยังเปลี่ยนได้ก่อนเริ่มแต่ละเซสชัน';

  @override
  String get programCreate => 'สร้างโปรแกรม';

  @override
  String get programUpdate => 'อัปเดตโปรแกรม';

  @override
  String get programBuildingResults => 'กำลังอ่านผลของคุณ…';

  @override
  String get programBuildingWeeks => 'กำลังวางแผนแต่ละสัปดาห์…';

  @override
  String get programBuildingReady => 'โปรแกรมของคุณพร้อมแล้ว';

  @override
  String get programTitle => 'โปรแกรมของฉัน';

  @override
  String get programEdit => 'เปลี่ยนเป้าหมาย';

  @override
  String get programThisWeek => 'สัปดาห์นี้';

  @override
  String programWeekOf(int week, int total) {
    return 'สัปดาห์ที่ $week จาก $total';
  }

  @override
  String programFocus(String skill) {
    return 'ทักษะที่เน้นสัปดาห์นี้: $skill';
  }

  @override
  String get programUpcoming => 'ถัดไป';

  @override
  String get programCountdown => 'จำนวนวันก่อนสอบ';

  @override
  String programExamOn(String date) {
    return 'วันสอบ: $date';
  }

  @override
  String get programOpenTitle => 'โปรแกรมของคุณ ทีละสัปดาห์';

  @override
  String get programOpenBody =>
      'เพิ่มวันสอบแล้วโปรแกรมจะนับถอยหลังไปถึงวันนั้น';

  @override
  String get programTodayBand => 'ตอนนี้';

  @override
  String get programGoalBand => 'เป้าหมาย';

  @override
  String programPace(String time) {
    return 'วันละ $time แต่ละเซสชันจะเป็นไปตามแผนของวันนั้น';
  }

  @override
  String get programAmbitious =>
      'เป้าหมายของคุณค่อนข้างสูงเมื่อเทียบกับเวลาที่เหลือ รักษาจังหวะให้สม่ำเสมอ หรือเลื่อนวันสอบถ้าทำได้';

  @override
  String get programReached =>
      'คุณถึงระดับเป้าหมายแล้ว โปรแกรมจะช่วยรักษาระดับนี้และเพิ่มส่วนเผื่อให้ปลอดภัย';

  @override
  String get phaseFoundations => 'ปูพื้นฐาน';

  @override
  String get phaseStrengthening => 'เสริมความแกร่ง';

  @override
  String get phaseSimulation => 'ข้อสอบจำลอง';

  @override
  String get phaseFinalStretch => 'โค้งสุดท้าย';

  @override
  String get phaseFoundationsHint =>
      'แบบฝึกสั้น ๆ มีคำแนะนำในทักษะที่อ่อนที่สุด เพื่อเรียนรู้วิธีทำ';

  @override
  String get phaseStrengtheningHint =>
      'แบบฝึกที่ยาวขึ้นและส่วนจับเวลา พร้อมทบทวนข้อผิดพลาด';

  @override
  String get phaseSimulationHint =>
      'สภาพเหมือนสอบจริง: ส่วนจับเวลาและข้อสอบจำลองเต็มชุดทุกสัปดาห์';

  @override
  String get phaseFinalStretchHint =>
      'ฝึกเบา ๆ อย่างสม่ำเสมอ เพื่อไปสอบอย่างสดชื่นและมั่นใจ';

  @override
  String get homeWeekDone => 'ทำแผนสัปดาห์นี้ครบแล้ว';

  @override
  String get myGoal => 'เป้าหมายของฉัน';
}
