// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => '홈';

  @override
  String get navPractice => '연습';

  @override
  String get navCoach => 'AI 코치';

  @override
  String get navStats => '진도';

  @override
  String get navSettings => '설정';

  @override
  String get actionContinue => '계속';

  @override
  String get actionNext => '다음';

  @override
  String get actionPrevious => '이전';

  @override
  String get actionSubmit => '제출';

  @override
  String get actionCancel => '취소';

  @override
  String get actionRetry => '다시 시도';

  @override
  String get actionStart => '시작';

  @override
  String get actionSkip => '건너뛰기';

  @override
  String get backToDashboard => '홈으로 돌아가기';

  @override
  String get pedagogicalEstimate => '학습용 예상 점수';

  @override
  String get notOfficial => '학습용 예상 점수 • 공식 점수가 아니에요';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return '약 $score / 120(2026년 기준)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return '레벨 $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'Lv. $level/5';
  }

  @override
  String get adaptive => '적응형';

  @override
  String get quitTitle => '이 연습을 그만둘까요?';

  @override
  String get quitBody => '답안이 저장되지 않아요.';

  @override
  String get quitLeave => '나가기';

  @override
  String get quitStay => '계속하기';

  @override
  String get loadError => '콘텐츠를 불러오지 못했어요.';

  @override
  String get skillReading => '리딩';

  @override
  String get skillListening => '리스닝';

  @override
  String get skillWriting => '라이팅';

  @override
  String get skillSpeaking => '스피킹';

  @override
  String get taskDescCompleteTheWords => '문단 속 단어에서 빠진 글자를 채워요.';

  @override
  String get taskDescReadDailyLife => '일상 속 짧은 글: 공지, 메시지, 시간표.';

  @override
  String get taskDescReadAcademicPassage => '약 200단어 분량의 학술 지문, 5문항.';

  @override
  String get taskDescListenChooseResponse => '한 문장을 듣고 가장 알맞은 응답을 골라요.';

  @override
  String get taskDescListenConversation => '짧은 대화, 2문항.';

  @override
  String get taskDescListenAnnouncement => '캠퍼스나 수업 공지, 2문항.';

  @override
  String get taskDescListenAcademicTalk => '짧은 강의, 4문항.';

  @override
  String get taskDescBuildSentence => '단어를 배열해 올바른 응답을 만들어요.';

  @override
  String get taskDescWriteEmail => '7분 동안 이메일을 써요.';

  @override
  String get taskDescAcademicDiscussion => '10분 동안 수업 토론에 참여해요.';

  @override
  String get taskDescListenAndRepeat => '들은 그대로 문장 7개를 따라 말해요.';

  @override
  String get taskDescTakeInterview => '인터뷰 질문 4개에 각각 45초씩 답해요.';

  @override
  String get blockerTimeManagement => '시간 관리';

  @override
  String get blockerFluency => '유창성';

  @override
  String get blockerArgumentation => '논증';

  @override
  String get blockerOrganization => '구성';

  @override
  String get blockerVocabulary => '어휘';

  @override
  String get blockerGrammar => '문법';

  @override
  String get blockerDetailComprehension => '세부 내용 이해';

  @override
  String get blockerInference => '추론';

  @override
  String get blockerSocialConventions => '어조와 예절';

  @override
  String get blockerIntelligibility => '발음 명료도';

  @override
  String get blockerTipTimeManagement =>
      '시간이 부족하거나 마지막에 서두르고 있어요. 타이머를 켜고 연습하고, 막히는 문제는 넘어가세요.';

  @override
  String get blockerTipFluency =>
      '멈춤과 군말 때문에 답변이 짧아지고 있어요. 제한 시간 동안 멈추지 않고 계속 말하는 연습을 하세요.';

  @override
  String get blockerTipArgumentation => '입장을 분명히 밝히고, 이유와 구체적인 예로 뒷받침하세요.';

  @override
  String get blockerTipOrganization => '연결어로 생각을 이어 주고, 한 문장에는 핵심을 하나만 담으세요.';

  @override
  String get blockerTipVocabulary =>
      '모르는 단어가 이해를 방해하고 있어요. 단어는 문맥 속에서 익히고 동의어도 활용하세요.';

  @override
  String get blockerTipGrammar =>
      '문법 실수가 정확성을 떨어뜨리고 있어요. 동사 형태, 수 일치, 어순을 확인하세요.';

  @override
  String get blockerTipDetailComprehension =>
      '구체적인 세부 내용을 놓치고 있어요. 고르기 전에 답이 나온 문장을 정확히 찾으세요.';

  @override
  String get blockerTipInference =>
      '숨은 의미에서 실수하고 있어요. 말한 내용뿐 아니라 화자가 암시하는 바도 생각해 보세요.';

  @override
  String get blockerTipSocialConventions =>
      '읽는 사람에 맞게 어조를 조절하세요: 인사말, 정중한 요청, 맺음말.';

  @override
  String get blockerTipIntelligibility =>
      '인식되지 않은 단어가 있어요. 또박또박, 일정한 속도로 말하세요.';

  @override
  String get focusTargetedDrill => '집중 훈련';

  @override
  String get focusGuidedPractice => '가이드 연습';

  @override
  String get focusCoachTask => 'AI 코치 첨삭 과제';

  @override
  String get focusTimedSection => '실전 시간 섹션';

  @override
  String get focusReview => '주간 복습';

  @override
  String hello(String name) {
    return '안녕하세요, $name님';
  }

  @override
  String get helloNoName => '안녕하세요';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 연속 학습 중',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => '이중 예상 점수';

  @override
  String get noScoreYet => '레벨 테스트를 보고 첫 예상 점수를 확인하세요.';

  @override
  String get notAssessed => '평가 전';

  @override
  String get markDayDone => '완료로 표시';

  @override
  String get practiceTitle => '영역별 연습';

  @override
  String get practiceForYou => '추천 연습';

  @override
  String get modeGuided => '가이드 연습';

  @override
  String get modeTimed => '실전 시간 섹션';

  @override
  String get guidedHelp => '힌트, 스크립트, 답할 때마다 해설을 제공해요.';

  @override
  String get timedHelp => '공식 제한 시간이에요. 리딩과 리스닝은 모듈 1과 모듈 2 사이에 난이도가 바뀌어요.';

  @override
  String startSection(String skill) {
    return '$skill 섹션 시작';
  }

  @override
  String sectionLength(int items, int minutes) {
    return '약 $minutes분 • 과제 $items개';
  }

  @override
  String get coachBadge => 'AI 코치';

  @override
  String questionOf(int current, int total) {
    return '문항 $current / $total';
  }

  @override
  String get showHint => '힌트 보기';

  @override
  String get hint => '힌트';

  @override
  String get answerCorrect => '정답';

  @override
  String get answerIncorrect => '아쉬워요';

  @override
  String get explanation => '해설';

  @override
  String blockerLabel(String blocker) {
    return '약점: $blocker';
  }

  @override
  String get checkAnswer => '확인';

  @override
  String get seeResults => '결과 보기';

  @override
  String get timeLeft => '남은 시간';

  @override
  String get completeWordsInstruction => '빠진 글자를 채워 글을 완성하세요.';

  @override
  String gapSemantics(String start) {
    return '$start 뒤에 빠진 글자';
  }

  @override
  String get playAudio => '재생';

  @override
  String get pauseAudio => '일시정지';

  @override
  String get replayAudio => '다시 듣기';

  @override
  String get listenOnce => '실전 모드: 오디오는 한 번만 들을 수 있어요.';

  @override
  String speedLabel(String value) {
    return '속도 ${value}x';
  }

  @override
  String get viewTranscript => '스크립트 보기(가이드 모드)';

  @override
  String get hideTranscript => '스크립트 숨기기';

  @override
  String get listenFirst => '오디오를 듣고 나서 질문에 답하세요.';

  @override
  String get nowPlaying => '재생 중…';

  @override
  String get audioDone => '재생이 끝났어요';

  @override
  String get ttsUnavailable => '오디오를 재생하지 못했어요. 휴대폰 설정에서 텍스트 음성 변환 엔진을 확인하세요.';

  @override
  String get buildSentenceInstruction =>
      '단어를 순서대로 눌러 응답을 완성하세요. 단어 하나는 쓰이지 않아요.';

  @override
  String get clearAnswer => '지우기';

  @override
  String itemOf(int current, int total) {
    return '문항 $current / $total';
  }

  @override
  String get yourAnswer => '내 답';

  @override
  String get correctAnswer => '정답';

  @override
  String get noAnswer => '답 없음';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count단어',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words단어';
  }

  @override
  String get draftSaved => '초안이 휴대폰에 저장됐어요';

  @override
  String get submitToCoach => 'AI 코치에게 분석 요청';

  @override
  String get emailTo => '받는 사람';

  @override
  String get emailSubject => '제목';

  @override
  String get inYourEmail => '이메일에 담을 내용:';

  @override
  String get writeHere => '작성을 시작하세요…';

  @override
  String get professorQuestion => '교수의 질문';

  @override
  String get classmates => '같은 수업 학생들';

  @override
  String get submitEmptyTitle => '짧은 답변을 제출할까요?';

  @override
  String get submitEmptyBody => '답변이 권장 길이보다 짧아요. 짧은 답변은 점수가 낮아요.';

  @override
  String get repeatInstruction => '각 문장을 듣고 들은 그대로 따라 말하세요.';

  @override
  String sentenceOf(int current, int total) {
    return '문장 $current / $total';
  }

  @override
  String get listenNow => '들어 보세요…';

  @override
  String get recordingTapToFinish => '녹음 중… 탭하면 끝나요';

  @override
  String get sttReady => '기기 음성 인식이 준비됐어요';

  @override
  String get sttUnavailable =>
      '음성 인식을 사용할 수 없어요. 마이크 접근을 허용하고 영어 오프라인 음성 팩을 설치하세요.';

  @override
  String get weHeard => '인식된 내용';

  @override
  String get missingWords => '빠진 단어';

  @override
  String get nothingHeard => '아무것도 인식되지 않았어요.';

  @override
  String get interviewInstruction => '각 질문에 최대한 자세히 답하세요. 질문마다 45초가 주어져요.';

  @override
  String get getReady => '준비하세요…';

  @override
  String repeatScore(String score) {
    return '점수 $score / 5';
  }

  @override
  String get modelAnswer => '모범 답안';

  @override
  String get resultsTitle => '결과';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => '예상 밴드 점수';

  @override
  String levelUp(int level) {
    return '레벨 업: 다음 연습은 레벨 $level 문제예요.';
  }

  @override
  String levelDown(int level) {
    return '실력을 다지도록 다음 연습을 레벨 $level 문제로 조정했어요.';
  }

  @override
  String levelSame(int level) {
    return '다음 연습도 레벨 $level 문제예요.';
  }

  @override
  String get reviewAnswers => '답안 다시 보기';

  @override
  String get practiseAgain => '다시 연습하기';

  @override
  String get allCorrect => '모두 맞혔어요.';

  @override
  String get feedbackTitle => 'AI 코치 피드백';

  @override
  String get onDeviceBadge => '오프라인 분석 팩';

  @override
  String get rulesBadge => '규칙 기반 채점';

  @override
  String taskScore(String score) {
    return '과제 점수 $score / 5';
  }

  @override
  String get whatWentWell => '잘한 점';

  @override
  String get priorityImprovements => '우선 개선할 점';

  @override
  String get modelReformulation => '모범 고쳐 쓰기';

  @override
  String get copy => '복사';

  @override
  String get copied => '복사했어요';

  @override
  String get addToPlan => '내 프로그램에 추가';

  @override
  String get addedToPlan => '이제 프로그램이 이 우선순위에 집중해요.';

  @override
  String get feedbackLanguageNote => '모범 답안은 시험 언어인 영어로 유지돼요.';

  @override
  String get coachTitle => 'AI 코치';

  @override
  String get coachIntro =>
      '라이팅과 스피킹을 TOEFL 채점 기준으로 첨삭해요: 강점, 우선순위 2–3개, 모범 답안.';

  @override
  String get modelReady => '다운로드 완료, 사용 가능';

  @override
  String get modelNotInstalled => '다운로드 안 됨';

  @override
  String modelDownloading(int percent) {
    return '다운로드 중… $percent%';
  }

  @override
  String get modelErrorWifi => 'Wi-Fi에 연결해 다운로드하거나 \'Wi-Fi에서만\'을 끄세요.';

  @override
  String get modelErrorFailed => '다운로드에 실패했어요. 연결을 확인하고 다시 시도하세요.';

  @override
  String get modelErrorDevice =>
      '이 휴대폰에서는 오프라인 분석 팩을 실행할 수 없어요. 규칙 기반 채점으로 답변을 첨삭해요.';

  @override
  String get usingRules => '팩이 준비될 때까지 규칙 기반 채점으로 답변을 첨삭해요.';

  @override
  String get coachedTasks => '첨삭받은 과제';

  @override
  String get recurringBlockers => '반복되는 약점';

  @override
  String get noBlockers => '아직 발견된 약점이 없어요.';

  @override
  String get recentFeedback => '최근 피드백';

  @override
  String get noFeedback => '라이팅이나 스피킹 과제를 제출하면 첫 피드백을 받을 수 있어요.';

  @override
  String get downloadModel => '팩 다운로드';

  @override
  String get welcomeTitle => '내 TOEFL 실력 알아보기';

  @override
  String get welcomeBody =>
      '레벨 테스트는 한 번만 보면 돼요. 네 영역을 측정하고, 시험 날까지 이어지는 나만의 프로그램을 만들어 줘요.';

  @override
  String get yourName => '이름';

  @override
  String get diagnosticCardBody => '2026년 TOEFL iBT 형식의 리딩, 리스닝, 라이팅, 스피킹.';

  @override
  String partOf(int current, int total) {
    return '파트 $current / $total';
  }

  @override
  String get diagnosticSaving => '시작 점수를 계산하고 있어요…';

  @override
  String get baselineTitle => '나의 시작점';

  @override
  String get diagnosticComplete => '레벨 테스트 완료';

  @override
  String get priorityBlocker => '가장 큰 약점';

  @override
  String get startingLevels => '적응형 연습의 시작 레벨이 설정됐어요.';

  @override
  String get statsTitle => '진도';

  @override
  String get scoreEvolution => '점수 변화';

  @override
  String get last30Days => '최근 30일';

  @override
  String get notEnoughData => '몇 번 학습하면 그래프가 나타나요.';

  @override
  String get skillMastery => '영역별 숙련도';

  @override
  String get recentSessions => '최근 학습';

  @override
  String get showMore => '더 보기';

  @override
  String get noSessions => '아직 학습 기록이 없어요.';

  @override
  String get today => '오늘';

  @override
  String get yesterday => '어제';

  @override
  String targetBand(String band) {
    return '목표 $band';
  }

  @override
  String chartSemantics(String band) {
    return '최근 30일 종합 밴드 점수, 최신 점수 $band';
  }

  @override
  String get settingsTitle => '설정';

  @override
  String get offlineCoach => '오프라인 분석 팩';

  @override
  String get packStandardHint => '가장 좋은 피드백. RAM 8GB 이상인 휴대폰에 맞아요.';

  @override
  String get packCompactHint => '메모리가 적은 휴대폰을 위한 가벼운 팩이에요.';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'Wi-Fi에서만 다운로드';

  @override
  String get verifyModel => '확인';

  @override
  String get removeModel => '삭제';

  @override
  String get removeModelConfirm => '이 휴대폰에서 팩을 삭제할까요? 나중에 다시 다운로드할 수 있어요.';

  @override
  String get preferences => '환경설정';

  @override
  String get language => '언어';

  @override
  String get languageSystem => '시스템 설정';

  @override
  String get displayName => '이름';

  @override
  String get reminderTime => '매일 학습 알림';

  @override
  String get explanationsInEnglish => '해설을 영어로 보기';

  @override
  String get explanationsInEnglishHint =>
      '힌트, 해설, 코치 피드백을 앱 언어 대신 영어로 보여 줘요. 시험 문제는 항상 영어예요.';

  @override
  String get ruleFallback => '규칙 기반 보조 채점';

  @override
  String get ruleFallbackHint => '모델을 쓸 수 없을 때 채점 기준으로 답변을 첨삭해요.';

  @override
  String get about => '앱 정보';

  @override
  String versionLabel(String version) {
    return '버전 $version';
  }

  @override
  String get trademark =>
      'TOEFL과 TOEFL iBT는 ETS의 등록 상표입니다. TOEFL MASTER는 독립적인 교육용 앱이며 ETS의 보증이나 승인을 받지 않았습니다.';

  @override
  String get estimateDisclaimer => '점수는 학습용 예상치이며 TOEFL 공식 점수가 아니에요.';

  @override
  String get retakeDiagnostic => '레벨 테스트 다시 보기';

  @override
  String get resetProgress => '진도 초기화';

  @override
  String get resetConfirm => '모든 학습 기록, 레벨, 프로그램을 삭제할까요?';

  @override
  String get resetAction => '초기화';

  @override
  String moduleLabel(int module) {
    return '모듈 $module';
  }

  @override
  String get adaptiveEasier => '적응형: 더 쉽게';

  @override
  String get adaptiveHarder => '적응형: 더 어렵게';

  @override
  String get adaptiveSame => '적응형: 같은 레벨';

  @override
  String moduleComplete(int module) {
    return '모듈 $module 완료';
  }

  @override
  String get module2Intro => '모듈 2는 모듈 1의 결과에 맞춰 바뀌어요.';

  @override
  String get sectionComplete => '섹션 완료';

  @override
  String sectionBand(String skill) {
    return '$skill 섹션';
  }

  @override
  String get showTable => '데이터 표 보기';

  @override
  String get showChart => '그래프 보기';

  @override
  String get progressHeader => '진도';

  @override
  String get modelChoiceLabel => '팩 버전';

  @override
  String get nameNotSet => '설정 안 됨';

  @override
  String get actionSave => '저장';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'TOEFL iBT를 위한 나만의 코치';

  @override
  String get loginTitle => '환영해요';

  @override
  String get loginBody =>
      'Google 계정으로 로그인하고 시작하세요. 진도와 플랜이 안전하게 저장되고 어느 휴대폰에서나 이어져요.';

  @override
  String get loginBenefitSync => '진도가 저장되고 휴대폰끼리 동기화돼요';

  @override
  String get loginBenefitPlan => '시험 날까지 함께하는 나만의 프로그램';

  @override
  String get loginBenefitAlerts => '새 연습 문제와 강의가 나오면 바로 알려 드려요';

  @override
  String get loginOffline =>
      '인터넷에 연결되어 있지 않아요. 로그인하려면 인터넷이 필요하고, 로그인한 뒤에는 오프라인에서도 쓸 수 있어요.';

  @override
  String get sessionExpired => '세션이 만료됐어요. 다시 로그인하세요. 이 휴대폰의 진도는 그대로 남아 있어요.';

  @override
  String get accountHeader => '계정 및 동기화';

  @override
  String get signInGoogle => 'Google로 계속하기';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return '로그인하지 못했어요: $reason';
  }

  @override
  String get syncNow => '지금 동기화';

  @override
  String syncLast(String time) {
    return '마지막 동기화: $time';
  }

  @override
  String get syncNever => '아직 동기화 안 됨';

  @override
  String get syncRunning => '동기화 중…';

  @override
  String get syncOffline => '오프라인 상태예요. 학습 내용은 이 휴대폰에 저장되고 나중에 동기화돼요.';

  @override
  String get syncFailed => '동기화하지 못했어요. 자동으로 다시 시도할게요.';

  @override
  String get signOut => '로그아웃';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '아직 서버로 보내지 않은 결과가 $count개 있어요. 지금 로그아웃하면 이 휴대폰에서 삭제돼요.',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => '그래도 로그아웃';

  @override
  String get deleteAccount => '내 계정 삭제';

  @override
  String get deleteAccountConfirm => '계정과 서버에 있는 모든 진도를 삭제할까요? 되돌릴 수 없어요.';

  @override
  String get deleteAccountFailed => '계정을 삭제하지 못했어요. 연결을 확인하고 다시 시도하세요.';

  @override
  String get resetNeedsNetwork => '계정의 진도를 초기화하려면 인터넷에 연결하세요.';

  @override
  String get notificationsTitle => '알림';

  @override
  String get notificationsEmpty => '아직 알림이 없어요. 새 강의와 연습 문제가 여기에 표시돼요.';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '알림, 읽지 않음 $count개',
      zero: '알림',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => '열기';

  @override
  String get newContentTitle => '새 콘텐츠가 있어요';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 콘텐츠 $count개가 준비됐어요.',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => '강의';

  @override
  String get coursesEmpty => '아직 강의가 없어요. 온라인일 때 자동으로 다운로드돼요.';

  @override
  String get coursesEntry => '강의와 학습법';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '강의 $count개, 오프라인에서 읽을 수 있어요',
      zero: '온라인일 때 다운로드돼요',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => '분명한 입장';

  @override
  String get fbClearPositionBody => '처음부터 입장을 밝혀서 글의 흐름을 따라가기 쉬워요.';

  @override
  String get fbJoinDiscussionTitle => '토론에 참여했어요';

  @override
  String get fbJoinDiscussionBody => '같은 수업 학생의 글을 언급해서 실제 대화에 참여하고 있다는 게 보여요.';

  @override
  String get fbConcreteSupportTitle => '구체적인 근거';

  @override
  String get fbConcreteSupportBody => '예시나 세부 내용 덕분에 주장에 설득력이 있어요.';

  @override
  String get fbEveryPointCoveredTitle => '모든 항목을 다뤘어요';

  @override
  String get fbEveryPointCoveredBody => '과제에서 요구한 내용에 이메일이 모두 답하고 있어요.';

  @override
  String get fbPoliteRequestsTitle => '정중한 요청';

  @override
  String get fbPoliteRequestsBody =>
      '“Could you…” 같은 표현으로 읽는 사람에게 맞는 어조를 지켰어요.';

  @override
  String get fbLinkedIdeasTitle => '생각이 잘 이어져요';

  @override
  String get fbLinkedIdeasBody => '여러 가지 연결어로 문장을 이어 주었어요.';

  @override
  String get fbWellDevelopedTitle => '충분히 전개했어요';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words단어',
    );
    return '$_temp0로 이 과제의 최소 분량을 넘었어요.';
  }

  @override
  String get fbCompletedTaskTitle => '과제를 끝냈어요';

  @override
  String get fbCompletedTaskBody =>
      '시간 압박 속에서 답을 끝까지 쓰는 게 첫걸음이에요. 이제 더 탄탄하게 만들어 보세요.';

  @override
  String get fbCoverBulletsTitle => '모든 항목에 답하기';

  @override
  String get fbCoverBulletsBody =>
      '채점자는 이메일이 요구된 세 가지를 모두 했는지 확인해요. 항목마다 적어도 한 문장을 쓰세요.';

  @override
  String get fbOpenGreetingTitle => '인사말로 시작하기';

  @override
  String get fbOpenGreetingBody => '“Dear…”나 “Hi…”로 시작하고 받는 사람의 이름이나 직함을 쓰세요.';

  @override
  String get fbCloseEmailTitle => '이메일을 제대로 맺기';

  @override
  String get fbCloseEmailBody =>
      '“Thank you for your help. Best regards,” 같은 문장과 이름으로 끝내세요.';

  @override
  String get fbOpinionFirstTitle => '의견부터 말하기';

  @override
  String get fbOpinionFirstBody => '교수의 질문에 답하는 문장으로 시작하세요. 예: “I believe…”.';

  @override
  String get fbAddExampleTitle => '구체적인 예 추가하기';

  @override
  String get fbAddExampleBody => '“For example”로 시작하는 구체적인 사례로 주된 이유를 뒷받침하세요.';

  @override
  String get fbRespondClassmateTitle => '다른 학생의 의견에 답하기';

  @override
  String fbRespondClassmateBody(String name) {
    return '$name의 의견을 언급한 뒤, 동의하거나 왜 다르게 생각하는지 설명하세요.';
  }

  @override
  String get fbDevelopAnswerTitle => '답변 전개하기';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words단어',
    );
    return '적어도 $_temp0를 목표로 하세요: 이유를 하나 더하고 그게 왜 중요한지 설명하세요.';
  }

  @override
  String get fbVaryTransitionsTitle => '연결어를 다양하게';

  @override
  String fbVaryTransitionsBody(String word) {
    return '“$word” 표현을 반복해서 썼어요. “In addition”, “Consequently”, “As a result”를 번갈아 써 보세요.';
  }

  @override
  String get fbCapitalizationTitle => '대문자 확인하기';

  @override
  String get fbCapitalizationBody => '문장은 대문자로 시작하고 “I”는 항상 대문자로 쓰세요.';

  @override
  String get fbBroadenVocabularyTitle => '어휘 넓히기';

  @override
  String get fbBroadenVocabularyBody =>
      '같은 단어가 여러 번 나와요. 동의어를 써서 어휘의 폭을 보여 주세요.';

  @override
  String get fbConversationalPaceTitle => '대화하는 듯한 속도';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm단어',
    );
    return '분당 약 $_temp0: 자연스럽고 알아듣기 쉬워요.';
  }

  @override
  String get fbPersonalExamplesTitle => '자신의 경험';

  @override
  String get fbPersonalExamplesBody => '인터뷰의 의도대로 자신의 경험으로 답변을 뒷받침했어요.';

  @override
  String get fbClearOpinionsTitle => '분명한 의견';

  @override
  String get fbClearOpinionsBody => '의견을 물었을 때 설명하기 전에 의견부터 분명히 말했어요.';

  @override
  String get fbFewHesitationsTitle => '머뭇거림이 적어요';

  @override
  String get fbFewHesitationsBody => '“um” 같은 군말이 드물고 의미를 방해하지 않아요.';

  @override
  String get fbAnsweredEveryTitle => '모든 질문에 답했어요';

  @override
  String get fbAnsweredEveryBody =>
      '시간 압박 속에서 대화를 이어 가는 게 핵심 능력이에요. 매일 소리 내어 연습하세요.';

  @override
  String get fbUseFullTimeTitle => '45초를 다 쓰기';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds초',
    );
    return '질문마다 약 $_temp0 말했어요. 답변마다 이유와 예를 더하세요.';
  }

  @override
  String get fbBuildFluencyTitle => '유창성 키우기';

  @override
  String get fbBuildFluencyBody =>
      '말하는 속도가 느린 편이었어요. “The main reason is…” 같은 첫마디가 자연스럽게 나올 때까지 연습하세요.';

  @override
  String get fbReduceFillersTitle => '군말 줄이기';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count번',
    );
    return '군말이 $_temp0 나왔어요. “um”보다 짧은 침묵이 더 자신 있게 들려요.';
  }

  @override
  String get fbGiveExamplesTitle => '예 들기';

  @override
  String get fbGiveExamplesBody =>
      '처음 질문들은 여러분의 경험을 물어요: 질문마다 구체적인 순간을 하나씩 설명하세요.';

  @override
  String get fbLinkIdeasTitle => '생각 이어 주기';

  @override
  String get fbLinkIdeasBody =>
      '문장 사이에 “because”, “for example”, “on the other hand” 같은 연결어를 쓰세요.';

  @override
  String get fbFirstAttemptTitle => '첫 시도';

  @override
  String get fbFirstAttemptBody =>
      '이번에는 평가할 내용이 거의 없었어요. 다시 해 보고, 최대한 많이 쓰거나 말해 보세요.';

  @override
  String get fbFullAnswerTitle => '끝까지 답하기';

  @override
  String get fbFullAnswerBody => '빈 답이나 아주 짧은 답은 0점이에요. 질문에 답하는 문장 하나로 시작하세요.';

  @override
  String get fbUseModelTitle => '모범 답안 활용하기';

  @override
  String get fbUseModelBody => '아래 고쳐 쓴 글을 소리 내어 읽고, 자신의 말로 과제를 다시 해 보세요.';

  @override
  String get fbVaryStructureTitle => '문장 구조를 다양하게';

  @override
  String get fbVaryStructureBody =>
      '짧은 문장과 “although”, “which”, “because”를 쓴 긴 문장을 섞어 쓰세요.';

  @override
  String get fbPreciseWordsTitle => '더 정확한 단어 쓰기';

  @override
  String get fbPreciseWordsBody => '“good”이나 “things” 같은 막연한 단어를 정확한 어휘로 바꾸세요.';

  @override
  String get criterionElaboration => '내용 전개';

  @override
  String get criterionLanguageRange => '표현의 다양성';

  @override
  String get criterionAccuracy => '정확성';

  @override
  String get criterionSocialConventions => '사회적 관례';

  @override
  String get criterionPaceFluency => '속도와 유창성';

  @override
  String get analysisTitle => '답변 분석';

  @override
  String get analysisStepPrepare => '답변을 준비하고 있어요';

  @override
  String get analysisStepSend => '답변을 보내고 있어요';

  @override
  String get analysisStepAnalyse => '문법과 구성을 확인하고 있어요';

  @override
  String get analysisStepAnalyseDevice => '이 휴대폰에서 문법과 구성을 확인하고 있어요';

  @override
  String get analysisStepPlan => '프로그램을 업데이트하고 있어요';

  @override
  String get analysisStepSave => '결과를 저장하고 있어요';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: '앞에 답변 $ahead개가 기다리고 있어요.',
      zero: '곧 분석을 시작해요.',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      '인터넷에 연결되어 있지 않아요. 다시 온라인 상태가 되면 바로 분석을 시작해요.';

  @override
  String get analysisFailedBody => '분석을 끝내지 못했어요. 다시 시도하거나 즉시 예상 점수를 사용하세요.';

  @override
  String get analysisCancelled => '분석을 취소했어요. 이 답변은 저장되지 않았어요.';

  @override
  String get analysisReadyTitle => '피드백이 준비됐어요';

  @override
  String analysisReadyBody(String task) {
    return '$task: 점수와 첨삭을 확인하세요.';
  }

  @override
  String get analysisCancelTitle => '이 분석을 취소할까요?';

  @override
  String get analysisCancelBody => '이 답변은 채점되지 않고 기록에도 저장되지 않아요.';

  @override
  String get analysisKeep => '계속 분석';

  @override
  String get analysisCancel => '분석 취소';

  @override
  String get analysisUseEstimate => '즉시 예상 점수 사용';

  @override
  String get analysisOpenFeedback => '피드백 보기';

  @override
  String get analysisBackground => '백그라운드에서 계속';

  @override
  String get analysisLimitReached =>
      '오늘 서버 분석 횟수를 모두 사용했어요. 그래서 이 답변은 이 휴대폰에서 채점해요.';

  @override
  String get analysisBackgroundHint =>
      '이 화면을 나가서 계속 연습해도 돼요. 피드백이 준비되면 바로 알려 드릴게요.';

  @override
  String get analysisNotFound => '이 분석은 더 이상 볼 수 없어요.';

  @override
  String get analysisStripWaiting => '분석이 연결을 기다리고 있어요';

  @override
  String get analysingShort => '분석 중…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '답변 $count개를 분석하고 있어요',
      one: '답변을 분석하고 있어요',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      '라이팅과 스피킹 답변 분석이 끝나면 전체 예상 점수가 나와요. 이 화면을 나가도 돼요. 준비되면 알려 드릴게요.';

  @override
  String get sectionPendingBody =>
      '답변 분석이 끝나면 이 섹션의 점수가 나와요. 이 화면을 나가도 돼요. 준비되면 알려 드릴게요.';

  @override
  String get engineBadge => '학습 분석 엔진';

  @override
  String get engineNote =>
      '라이팅 답변과 스피킹 답변을 글로 옮긴 내용은 저희 서버로 전송되고, 학습 분석 엔진이 채점해요. 음성은 절대 전송되지 않아요. 연결이 없을 때 오프라인 분석 팩을 내려받아 두었다면 팩이 대신 채점하고, 그렇지 않으면 다시 온라인 상태가 될 때까지 분석을 기다려요.';

  @override
  String get signingIn => '로그인하고 있어요…';

  @override
  String get micStarting => '마이크를 준비하고 있어요…';

  @override
  String get sessionTitle => '오늘의 세션';

  @override
  String sessionStart(String duration) {
    return '$duration 세션 시작';
  }

  @override
  String get sessionAgain => '세션 한 번 더';

  @override
  String get sessionSheetTitle => '시간이 얼마나 있나요?';

  @override
  String get sessionSheetHint => '세션이 시간에 맞춰 조정돼요. 선택한 시간은 다음에도 그대로 적용돼요.';

  @override
  String get sessionFlash => '퀵';

  @override
  String get sessionStandard => '기본';

  @override
  String get sessionFull => '풀 코스';

  @override
  String get sessionFlashHint => '약점을 겨냥한 짧은 연습 2~3개';

  @override
  String get sessionStandardHint => '오늘의 영역 모듈 하나를 끝까지, 그다음 짧은 복습';

  @override
  String get sessionFullHint => '실전처럼 시간을 재는 모듈과 라이팅 또는 스피킹 과제 하나';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '연습 $count개',
    );
    return '$_temp0 • 약 $minutes분';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return '플랜 $day일 차 기준: $skill';
  }

  @override
  String get sessionDoneTitle => '세션 완료';

  @override
  String get sessionXpPending => '라이팅·스피킹 답안의 XP는 피드백이 준비되면 더해져요.';

  @override
  String minutesShort(int minutes) {
    return '$minutes분';
  }

  @override
  String hoursShort(int hours) {
    return '$hours시간';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '시험까지 $days일',
      one: '내일 시험',
      zero: '오늘 시험',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => '집중 모드';

  @override
  String get intensiveNote => '집중 모드: 실전처럼 모든 연습에 시간 제한이 있어요.';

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
    return '레벨 $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return '레벨 $level까지 $xp XP';
  }

  @override
  String xpToTier(int xp, String tier) {
    return '$tier 단계까지 $xp XP';
  }

  @override
  String get goalTitle => '오늘의 목표';

  @override
  String get goalReached => '오늘의 목표 달성';

  @override
  String goalProgress(int xp, int goal) {
    return '오늘 $xp / $goal XP';
  }

  @override
  String get tierFoundations => '기초';

  @override
  String get tierIntermediate => '중급';

  @override
  String get tierAdvanced => '고급';

  @override
  String get tierExpert => '전문가';

  @override
  String get tierMastery => '마스터';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier, 숙련 단계 $index / 5';
  }

  @override
  String get badgeFirstSteps => '첫걸음';

  @override
  String get badgeFirstStepsHint => '첫 연습을 마쳐 보세요.';

  @override
  String get badgeDiagnostic => '출발점';

  @override
  String get badgeDiagnosticHint => '레벨 테스트를 완료해 보세요.';

  @override
  String get badgeAllSkills => '올라운더';

  @override
  String get badgeAllSkillsHint => '네 영역을 각각 한 번 이상 연습해 보세요.';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 연속',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 연속으로 공부해 보세요. 일주일에 하루 쉬어도 연속 기록은 이어져요.',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => '만점';

  @override
  String get badgeFlawlessHint => '5점 이상인 연습에서 만점을 받아 보세요.';

  @override
  String get badgeCoached => '코치 피드백 10회';

  @override
  String get badgeCoachedHint => '라이팅이나 스피킹 답안 10개를 제출해 피드백을 받아 보세요.';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return '총 $xp XP를 모아 보세요.';
  }

  @override
  String get badgeAdvanced => '고급 단계';

  @override
  String get badgeAdvancedHint => '한 영역에서 “고급” 단계에 도달해 보세요.';

  @override
  String get badgeMastery => '완전한 마스터';

  @override
  String get badgeMasteryHint => '한 영역에서 “마스터” 단계에 도달해 보세요.';

  @override
  String badgeBand(String band) {
    return '밴드 $band';
  }

  @override
  String badgeBandHint(String band) {
    return '종합 예상 점수 $band에 도달해 보세요.';
  }

  @override
  String get badgeGoal => '꾸준한 한 주';

  @override
  String get badgeGoalHint => '서로 다른 7일 동안 하루 목표를 달성해 보세요.';

  @override
  String get badgeEarned => '획득';

  @override
  String get badgeLocked => '미획득';

  @override
  String get badgesTitle => '배지';

  @override
  String badgesCount(int count, int total) {
    return '$count / $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return '레벨 $level 달성';
  }

  @override
  String get rewardLevelBody => '꾸준함이 결실을 맺고 있어요. 어려운 연습일수록 XP를 더 받아요.';

  @override
  String rewardTierTitle(String tier) {
    return '$tier 단계 달성';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: 숙련 단계가 한 단계 올랐어요.';
  }

  @override
  String rewardGoalBody(int xp) {
    return '오늘 $xp XP. 내일도 이어서 연속 기록을 지켜 보세요.';
  }

  @override
  String get rewardAlso => '함께 획득';

  @override
  String get studyHeader => '학습';

  @override
  String get examDate => '시험 날짜';

  @override
  String get sessionLengthSetting => '평소 세션 길이';

  @override
  String reminderHint(String time) {
    return '아직 공부하지 않은 날 $time에 알림을 보내요.';
  }

  @override
  String get reminderAt => '알림 시간';

  @override
  String get soundHeader => '소리';

  @override
  String get soundEffects => '효과음';

  @override
  String get soundEffectsHint => '정답, 모듈 완료, 레벨 업 때 은은한 소리가 나요.';

  @override
  String get studyMusic => '집중 음악';

  @override
  String get studyMusicHint =>
      '연습하는 동안 잔잔한 로파이 음악이 흘러요. 리스닝 음성이 나올 때와 말하는 동안에는 잠시 멈춰요.';

  @override
  String get reminderChannel => '학습 알림';

  @override
  String get reminderChannelHint => '선택한 시간에 하루 한 번 알려 드려요.';

  @override
  String get reminderTitle => '오늘의 TOEFL 세션이 준비됐어요';

  @override
  String reminderBody(String duration) {
    return '오늘 $duration 세션으로 꾸준히 나아가요.';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 연속 기록을 이어 가세요. 짧은 세션이면 충분해요.',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '시험까지 $days일 남았어요. 오늘의 세션이 준비됐어요.',
      one: '내일이 시험이에요. 오늘의 세션이 준비됐어요.',
      zero: '시험 날이에요. 가볍게 복습하면 충분해요. 응원할게요!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => '다시 오신 걸 환영해요';

  @override
  String get diagnosticResumeBody =>
      '레벨 테스트가 일시 정지되었어요. 답안은 저장되어 있으니 멈춘 곳부터 이어서 하세요.';

  @override
  String diagnosticProgress(int done, int total) {
    return '완료한 연습: $done / $total';
  }

  @override
  String get diagnosticResume => '테스트 이어서 하기';

  @override
  String get levelTestTitle => '레벨 테스트';

  @override
  String get levelTestStart => '테스트 시작';

  @override
  String minutesAbout(int minutes) {
    return '약 $minutes분';
  }

  @override
  String get welcomeWhyLevel => '네 가지 영역별 내 실력';

  @override
  String get welcomeWhyProgram => '시험 날짜에 맞춘 학습 프로그램';

  @override
  String get welcomeWhyUnique => '나만을 위해 출제되는 테스트: 똑같은 테스트는 없어요';

  @override
  String get diagnosticPauseTitle => '테스트를 일시 정지할까요?';

  @override
  String get diagnosticPauseBody => '답안은 저장되어 있어요. 이 연습부터 같은 문제로 다시 시작해요.';

  @override
  String get diagnosticPauseStay => '계속하기';

  @override
  String get diagnosticPauseLeave => '일시 정지';

  @override
  String get buildMyProgram => '내 프로그램 만들기';

  @override
  String get programFollowsAnalyses =>
      '라이팅과 스피킹 답안은 아직 분석 중이에요. 결과가 나오는 대로 프로그램에 반영돼요.';

  @override
  String get goalDateTitle => '시험은 언제인가요?';

  @override
  String get goalDateBody =>
      '프로그램이 그날까지 카운트다운해요. 먼저 푸는 방법을 익히고, 마지막 몇 주에는 실전 모의고사를 봐요.';

  @override
  String get goalDatePick => '날짜 선택';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months개월 후',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => '아직 날짜 없음';

  @override
  String get goalNoDateHint => '프로그램은 한 주씩 진행돼요. 접수하고 나면 날짜를 추가하세요.';

  @override
  String get goalTargetTitle => '목표 점수는 얼마인가요?';

  @override
  String get goalTargetBody => '대학이나 회사에서 요구하는 점수를 확인한 뒤 그 밴드를 고르세요.';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return '약 $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return '현재 레벨: $band';
  }

  @override
  String get goalTimeTitle => '하루에 얼마나 공부할까요?';

  @override
  String get goalTimeBody => '매일 꾸준히 할 수 있는 시간을 고르세요. 세션 전에 언제든 바꿀 수 있어요.';

  @override
  String get programCreate => '프로그램 만들기';

  @override
  String get programUpdate => '프로그램 업데이트';

  @override
  String get programBuildingResults => '결과를 살펴보는 중…';

  @override
  String get programBuildingWeeks => '주차별 계획을 세우는 중…';

  @override
  String get programBuildingReady => '프로그램이 준비됐어요';

  @override
  String get programTitle => '내 프로그램';

  @override
  String get programEdit => '목표 바꾸기';

  @override
  String get programThisWeek => '이번 주';

  @override
  String programWeekOf(int week, int total) {
    return '$week주차 / 총 $total주';
  }

  @override
  String programFocus(String skill) {
    return '이번 주 집중 영역: $skill';
  }

  @override
  String get programUpcoming => '다음 일정';

  @override
  String get programCountdown => '시험까지 남은 날';

  @override
  String programExamOn(String date) {
    return '시험일: $date';
  }

  @override
  String get programOpenTitle => '한 주씩 진행하는 내 프로그램';

  @override
  String get programOpenBody => '시험 날짜를 추가하면 그날까지 카운트다운해요.';

  @override
  String get programTodayBand => '현재';

  @override
  String get programGoalBand => '목표';

  @override
  String programPace(String time) {
    return '하루 $time. 세션마다 그날의 계획을 따라가요.';
  }

  @override
  String get programAmbitious =>
      '남은 시간에 비해 목표가 높아요. 꾸준한 속도를 유지하거나, 가능하다면 시험 날짜를 미뤄 보세요.';

  @override
  String get programReached =>
      '이미 목표 레벨에 도달했어요. 프로그램이 이 실력을 유지하고 여유를 더 만들어 줘요.';

  @override
  String get phaseFoundations => '기초 다지기';

  @override
  String get phaseStrengthening => '실력 강화';

  @override
  String get phaseSimulation => '모의고사';

  @override
  String get phaseFinalStretch => '막판 스퍼트';

  @override
  String get phaseFoundationsHint => '가장 약한 영역 위주로 짧은 가이드 연습을 하며 푸는 방법을 익혀요.';

  @override
  String get phaseStrengtheningHint => '더 긴 연습과 시간 제한 섹션을 풀고, 틀린 부분을 복습해요.';

  @override
  String get phaseSimulationHint => '실전과 같은 조건: 시간 제한 섹션과 매주 한 번의 전체 모의고사.';

  @override
  String get phaseFinalStretchHint => '가볍고 규칙적인 연습으로 컨디션과 자신감을 지켜요.';

  @override
  String get homeWeekDone => '이번 주 계획을 다 끝냈어요';

  @override
  String get myGoal => '내 목표';
}
