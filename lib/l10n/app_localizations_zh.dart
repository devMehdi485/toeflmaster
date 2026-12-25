// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => '首页';

  @override
  String get navPractice => '练习';

  @override
  String get navCoach => 'AI 教练';

  @override
  String get navStats => '进度';

  @override
  String get navSettings => '设置';

  @override
  String get actionContinue => '继续';

  @override
  String get actionNext => '下一步';

  @override
  String get actionPrevious => '上一步';

  @override
  String get actionSubmit => '提交';

  @override
  String get actionCancel => '取消';

  @override
  String get actionRetry => '重试';

  @override
  String get actionStart => '开始';

  @override
  String get actionSkip => '跳过';

  @override
  String get backToDashboard => '返回首页';

  @override
  String get pedagogicalEstimate => '学习参考估分';

  @override
  String get notOfficial => '学习参考估分 • 非官方成绩';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return '约 $score / 120（2026 年计分）';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return '第 $level 级';
  }

  @override
  String levelOutOf5(int level) {
    return '$level/5 级';
  }

  @override
  String get adaptive => '自适应';

  @override
  String get quitTitle => '要退出这个练习吗？';

  @override
  String get quitBody => '你的答案不会被保存。';

  @override
  String get quitLeave => '退出';

  @override
  String get quitStay => '留下';

  @override
  String get loadError => '无法加载内容。';

  @override
  String get skillReading => '阅读';

  @override
  String get skillListening => '听力';

  @override
  String get skillWriting => '写作';

  @override
  String get skillSpeaking => '口语';

  @override
  String get taskDescCompleteTheWords => '补全段落中单词缺失的字母。';

  @override
  String get taskDescReadDailyLife => '日常短文：通知、消息、时间表。';

  @override
  String get taskDescReadAcademicPassage => '一篇约 200 词的学术文章，5 道题。';

  @override
  String get taskDescListenChooseResponse => '听一句话，选出最恰当的回应。';

  @override
  String get taskDescListenConversation => '一段简短对话，2 道题。';

  @override
  String get taskDescListenAnnouncement => '一则校园或课堂通知，2 道题。';

  @override
  String get taskDescListenAcademicTalk => '一段简短讲座，4 道题。';

  @override
  String get taskDescBuildSentence => '把单词排成正确的回应。';

  @override
  String get taskDescWriteEmail => '在 7 分钟内写一封邮件。';

  @override
  String get taskDescAcademicDiscussion => '在 10 分钟内参与课堂讨论。';

  @override
  String get taskDescListenAndRepeat => '按听到的原样复述 7 个句子。';

  @override
  String get taskDescTakeInterview => '回答 4 道面试题，每题 45 秒。';

  @override
  String get blockerTimeManagement => '时间管理';

  @override
  String get blockerFluency => '流利度';

  @override
  String get blockerArgumentation => '论证';

  @override
  String get blockerOrganization => '结构组织';

  @override
  String get blockerVocabulary => '词汇';

  @override
  String get blockerGrammar => '语法';

  @override
  String get blockerDetailComprehension => '细节理解';

  @override
  String get blockerInference => '推断';

  @override
  String get blockerSocialConventions => '语气与礼貌规范';

  @override
  String get blockerIntelligibility => '发音清晰度';

  @override
  String get blockerTipTimeManagement => '你常常时间不够，或在最后匆忙作答。用计时器练习，遇到卡住的题先跳过。';

  @override
  String get blockerTipFluency => '停顿和口头禅让你的回答变短。练习在规定时间内不停顿地一直说下去。';

  @override
  String get blockerTipArgumentation => '先亮明立场，再用一个理由和一个具体例子来支撑。';

  @override
  String get blockerTipOrganization => '用连接词串起观点，每句只表达一个中心意思。';

  @override
  String get blockerTipVocabulary => '生词妨碍了你的理解。在语境中学单词，并多用同义词。';

  @override
  String get blockerTipGrammar => '语法错误拉低了准确度。检查动词形式、主谓一致和语序。';

  @override
  String get blockerTipDetailComprehension => '你漏掉了具体细节。选择之前，先找到给出答案的那一句。';

  @override
  String get blockerTipInference => '隐含意思容易让你失误。不仅要看说了什么，还要想说话人暗示了什么。';

  @override
  String get blockerTipSocialConventions => '根据读者调整语气：要有称呼、礼貌的请求和结尾语。';

  @override
  String get blockerTipIntelligibility => '有些单词没有被识别出来。请说清楚，并保持稳定的语速。';

  @override
  String get focusTargetedDrill => '专项训练';

  @override
  String get focusGuidedPractice => '引导练习';

  @override
  String get focusCoachTask => 'AI 教练批改任务';

  @override
  String get focusTimedSection => '计时部分';

  @override
  String get focusReview => '每周复习';

  @override
  String hello(String name) {
    return '你好，$name';
  }

  @override
  String get helloNoName => '你好';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已连续学习 $count 天',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => '双重估分';

  @override
  String get noScoreYet => '完成水平测试，获得你的第一个估分。';

  @override
  String get notAssessed => '未评估';

  @override
  String get markDayDone => '标记为完成';

  @override
  String get practiceTitle => '技能练习';

  @override
  String get practiceForYou => '为你推荐';

  @override
  String get modeGuided => '引导练习';

  @override
  String get modeTimed => '计时部分';

  @override
  String get guidedHelp => '提供提示、听力原文，每题作答后附有解析。';

  @override
  String get timedHelp => '官方计时。阅读和听力会在模块 1 和模块 2 之间调整难度。';

  @override
  String startSection(String skill) {
    return '开始$skill部分';
  }

  @override
  String sectionLength(int items, int minutes) {
    return '约 $minutes 分钟 • $items 个任务';
  }

  @override
  String get coachBadge => 'AI 教练';

  @override
  String questionOf(int current, int total) {
    return '第 $current 题，共 $total 题';
  }

  @override
  String get showHint => '显示提示';

  @override
  String get hint => '提示';

  @override
  String get answerCorrect => '正确';

  @override
  String get answerIncorrect => '不太对';

  @override
  String get explanation => '解析';

  @override
  String blockerLabel(String blocker) {
    return '薄弱点：$blocker';
  }

  @override
  String get checkAnswer => '检查';

  @override
  String get seeResults => '查看结果';

  @override
  String get timeLeft => '剩余时间';

  @override
  String get completeWordsInstruction => '补全缺失的字母，完成这段文字。';

  @override
  String gapSemantics(String start) {
    return '$start 之后缺失的字母';
  }

  @override
  String get playAudio => '播放';

  @override
  String get pauseAudio => '暂停';

  @override
  String get replayAudio => '重听';

  @override
  String get listenOnce => '计时模式：只能听一遍。';

  @override
  String speedLabel(String value) {
    return '语速 ${value}x';
  }

  @override
  String get viewTranscript => '查看听力原文（引导模式）';

  @override
  String get hideTranscript => '隐藏听力原文';

  @override
  String get listenFirst => '先听音频，再回答问题。';

  @override
  String get nowPlaying => '正在播放…';

  @override
  String get audioDone => '音频播放完毕';

  @override
  String get ttsUnavailable => '音频播放失败。请在手机设置中检查文字转语音引擎。';

  @override
  String get buildSentenceInstruction => '按顺序点击单词，补全回应。其中有一个词是多余的。';

  @override
  String get clearAnswer => '清除';

  @override
  String itemOf(int current, int total) {
    return '第 $current 项，共 $total 项';
  }

  @override
  String get yourAnswer => '你的答案';

  @override
  String get correctAnswer => '正确答案';

  @override
  String get noAnswer => '未作答';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 词',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words 词';
  }

  @override
  String get draftSaved => '草稿已保存在手机上';

  @override
  String get submitToCoach => '提交给 AI 教练分析';

  @override
  String get emailTo => '收件人';

  @override
  String get emailSubject => '主题';

  @override
  String get inYourEmail => '你的邮件需要：';

  @override
  String get writeHere => '开始写作…';

  @override
  String get professorQuestion => '教授的问题';

  @override
  String get classmates => '同学';

  @override
  String get submitEmptyTitle => '要提交较短的回答吗？';

  @override
  String get submitEmptyBody => '你的回答少于建议长度。回答过短会得分较低。';

  @override
  String get repeatInstruction => '听每个句子，然后按听到的原样复述。';

  @override
  String sentenceOf(int current, int total) {
    return '第 $current 句，共 $total 句';
  }

  @override
  String get listenNow => '请听…';

  @override
  String get recordingTapToFinish => '正在录音… 点按结束';

  @override
  String get sttReady => '本地语音识别已就绪';

  @override
  String get sttUnavailable => '语音识别不可用。请允许使用麦克风，并安装英语离线语音包。';

  @override
  String get weHeard => '识别结果';

  @override
  String get missingWords => '遗漏的单词';

  @override
  String get nothingHeard => '未识别到任何内容。';

  @override
  String get interviewInstruction => '尽可能完整地回答每个问题。每题有 45 秒。';

  @override
  String get getReady => '准备…';

  @override
  String repeatScore(String score) {
    return '得分 $score / 5';
  }

  @override
  String get modelAnswer => '参考答案';

  @override
  String get resultsTitle => '结果';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => '预估分数';

  @override
  String levelUp(int level) {
    return '升级了：接下来的练习为第 $level 级。';
  }

  @override
  String levelDown(int level) {
    return '已调整到第 $level 级，帮助你巩固。';
  }

  @override
  String levelSame(int level) {
    return '保持在第 $level 级。';
  }

  @override
  String get reviewAnswers => '回顾你的答案';

  @override
  String get practiseAgain => '再练一次';

  @override
  String get allCorrect => '全部回答正确。';

  @override
  String get feedbackTitle => 'AI 教练反馈';

  @override
  String get onDeviceBadge => '离线分析包';

  @override
  String get rulesBadge => '规则评分';

  @override
  String taskScore(String score) {
    return '任务得分 $score / 5';
  }

  @override
  String get whatWentWell => '你做得好的地方';

  @override
  String get priorityImprovements => '优先改进';

  @override
  String get modelReformulation => '参考改写';

  @override
  String get copy => '复制';

  @override
  String get copied => '已复制';

  @override
  String get addToPlan => '加入我的备考计划';

  @override
  String get addedToPlan => '你的备考计划现在会针对这些重点。';

  @override
  String get feedbackLanguageNote => '参考答案保留英文，即考试使用的语言。';

  @override
  String get coachTitle => 'AI 教练';

  @override
  String get coachIntro => '按照 TOEFL 评分标准批改你的写作和口语：优点、2–3 个改进重点和一篇参考答案。';

  @override
  String get modelReady => '已下载，可以使用';

  @override
  String get modelNotInstalled => '未下载';

  @override
  String modelDownloading(int percent) {
    return '正在下载… $percent%';
  }

  @override
  String get modelErrorWifi => '请连接 Wi-Fi 下载，或关闭“仅限 Wi-Fi”。';

  @override
  String get modelErrorFailed => '下载失败。请检查网络连接后重试。';

  @override
  String get modelErrorDevice => '这部手机无法运行离线分析包。将由规则评分批改你的回答。';

  @override
  String get usingRules => '在分析包就绪之前，由规则评分批改你的回答。';

  @override
  String get coachedTasks => '已批改的任务';

  @override
  String get recurringBlockers => '你反复出现的薄弱点';

  @override
  String get noBlockers => '暂未发现薄弱点。';

  @override
  String get recentFeedback => '最近的反馈';

  @override
  String get noFeedback => '提交一项写作或口语任务，获得你的第一条反馈。';

  @override
  String get downloadModel => '下载分析包';

  @override
  String get welcomeTitle => '了解你的 TOEFL 水平';

  @override
  String get welcomeBody => '只需做一次水平测试：它会评估四项技能，并为你量身打造一直用到考试当天的备考计划。';

  @override
  String get yourName => '你的名字';

  @override
  String get diagnosticCardBody => '采用 2026 年 TOEFL iBT 题型的阅读、听力、写作和口语。';

  @override
  String partOf(int current, int total) {
    return '第 $current 部分，共 $total 部分';
  }

  @override
  String get diagnosticSaving => '正在计算你的起点…';

  @override
  String get baselineTitle => '你的起点';

  @override
  String get diagnosticComplete => '水平测试已完成';

  @override
  String get priorityBlocker => '首要薄弱点';

  @override
  String get startingLevels => '自适应练习的起始等级已设定。';

  @override
  String get statsTitle => '进度';

  @override
  String get scoreEvolution => '分数变化';

  @override
  String get last30Days => '最近 30 天';

  @override
  String get notEnoughData => '完成几次练习后即可查看你的曲线。';

  @override
  String get skillMastery => '技能掌握度';

  @override
  String get recentSessions => '最近的练习';

  @override
  String get showMore => '显示更多';

  @override
  String get noSessions => '还没有练习记录。';

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String targetBand(String band) {
    return '目标 $band';
  }

  @override
  String chartSemantics(String band) {
    return '最近 30 天的总分，最新为 $band';
  }

  @override
  String get settingsTitle => '设置';

  @override
  String get offlineCoach => '离线分析包';

  @override
  String get packStandardHint => '反馈质量最佳。适合运行内存 8 GB 及以上的手机。';

  @override
  String get packCompactHint => '更轻量的分析包，适合内存较小的手机。';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => '仅通过 Wi-Fi 下载';

  @override
  String get verifyModel => '校验';

  @override
  String get removeModel => '移除';

  @override
  String get removeModelConfirm => '要从这部手机上移除分析包吗？之后可以重新下载。';

  @override
  String get preferences => '偏好设置';

  @override
  String get language => '语言';

  @override
  String get languageSystem => '跟随系统';

  @override
  String get displayName => '名字';

  @override
  String get reminderTime => '每日学习提醒';

  @override
  String get explanationsInEnglish => '用英文显示解析';

  @override
  String get explanationsInEnglishHint => '提示、解析和教练反馈用英文显示，而不是界面语言。考试内容始终是英文。';

  @override
  String get ruleFallback => '规则备用批改';

  @override
  String get ruleFallbackHint => '当模型不可用时，用评分规则批改答案。';

  @override
  String get about => '关于';

  @override
  String versionLabel(String version) {
    return '版本 $version';
  }

  @override
  String get trademark =>
      'TOEFL 和 TOEFL iBT 是 ETS 的注册商标。TOEFL MASTER 是一款独立的教育应用，未获得 ETS 的认可或批准。';

  @override
  String get estimateDisclaimer => '分数为学习参考估分，并非 TOEFL 官方成绩。';

  @override
  String get retakeDiagnostic => '重新进行水平测试';

  @override
  String get resetProgress => '重置进度';

  @override
  String get resetConfirm => '要删除所有练习记录、等级和备考计划吗？';

  @override
  String get resetAction => '重置';

  @override
  String moduleLabel(int module) {
    return '模块 $module';
  }

  @override
  String get adaptiveEasier => '自适应：更简单';

  @override
  String get adaptiveHarder => '自适应：更难';

  @override
  String get adaptiveSame => '自适应：难度不变';

  @override
  String moduleComplete(int module) {
    return '模块 $module 已完成';
  }

  @override
  String get module2Intro => '模块 2 会根据你在模块 1 的表现调整。';

  @override
  String get sectionComplete => '本部分已完成';

  @override
  String sectionBand(String skill) {
    return '$skill部分';
  }

  @override
  String get showTable => '显示数据表';

  @override
  String get showChart => '显示图表';

  @override
  String get progressHeader => '进度';

  @override
  String get modelChoiceLabel => '分析包版本';

  @override
  String get nameNotSet => '未设置';

  @override
  String get actionSave => '保存';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => '你的 TOEFL iBT 私人教练';

  @override
  String get loginTitle => '欢迎';

  @override
  String get loginBody => '使用 Google 账号登录即可开始。你的进度和计划会被安全保存，在每部手机上都能继续。';

  @override
  String get loginBenefitSync => '进度自动保存，并在你的手机之间同步';

  @override
  String get loginBenefitPlan => '量身定制的备考计划，陪你到考试当天';

  @override
  String get loginBenefitAlerts => '新练习和新课程上线时第一时间通知你';

  @override
  String get loginOffline => '没有网络连接。登录需要联网；登录后应用也可以离线使用。';

  @override
  String get sessionExpired => '你的登录已过期。请重新登录：这部手机上的进度会保留。';

  @override
  String get accountHeader => '账号与同步';

  @override
  String get signInGoogle => '使用 Google 账号继续';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return '登录失败：$reason';
  }

  @override
  String get syncNow => '立即同步';

  @override
  String syncLast(String time) {
    return '上次同步：$time';
  }

  @override
  String get syncNever => '尚未同步';

  @override
  String get syncRunning => '正在同步…';

  @override
  String get syncOffline => '当前离线。你的学习记录已保存在这部手机上，稍后会自动同步。';

  @override
  String get syncFailed => '同步失败。系统会自动重试。';

  @override
  String get signOut => '退出登录';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 条结果尚未上传到服务器。现在退出登录，这些结果将从这部手机上删除。',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => '仍然退出';

  @override
  String get deleteAccount => '删除我的账号';

  @override
  String get deleteAccountConfirm => '要删除你的账号以及服务器上的全部进度吗？此操作无法撤销。';

  @override
  String get deleteAccountFailed => '无法删除账号。请检查网络连接后重试。';

  @override
  String get resetNeedsNetwork => '请连接网络，以重置账号的学习进度。';

  @override
  String get notificationsTitle => '通知';

  @override
  String get notificationsEmpty => '暂无通知。新课程和新练习会显示在这里。';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '通知，$count 条未读',
      zero: '通知',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => '打开';

  @override
  String get newContentTitle => '有新内容';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项新内容已就绪。',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => '课程';

  @override
  String get coursesEmpty => '还没有课程。联网时会自动下载。';

  @override
  String get coursesEntry => '课程与方法';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 节课程，可离线阅读',
      zero: '联网时自动下载',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => '立场清晰';

  @override
  String get fbClearPositionBody => '你一开始就表明了立场，读者很容易跟上你的思路。';

  @override
  String get fbJoinDiscussionTitle => '你参与了讨论';

  @override
  String get fbJoinDiscussionBody => '引用同学的帖子，说明你是在真正地参与对话。';

  @override
  String get fbConcreteSupportTitle => '论据具体';

  @override
  String get fbConcreteSupportBody => '你的例子或细节让论点更有说服力。';

  @override
  String get fbEveryPointCoveredTitle => '要点全部覆盖';

  @override
  String get fbEveryPointCoveredBody => '你的邮件回应了任务要求的每一项内容。';

  @override
  String get fbPoliteRequestsTitle => '请求得体';

  @override
  String get fbPoliteRequestsBody => '“Could you…” 这类表达让语气适合读者。';

  @override
  String get fbLinkedIdeasTitle => '观点衔接自然';

  @override
  String get fbLinkedIdeasBody => '你用了多种不同的过渡词来连接句子。';

  @override
  String get fbWellDevelopedTitle => '展开充分';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words 词',
    );
    return '你写了 $_temp0，超过了这项任务的最低要求。';
  }

  @override
  String get fbCompletedTaskTitle => '你完成了任务';

  @override
  String get fbCompletedTaskBody => '在时间压力下写出完整的回答是第一步，接下来让它更有力。';

  @override
  String get fbCoverBulletsTitle => '回应每个要点';

  @override
  String get fbCoverBulletsBody => '评分员会检查邮件是否完成了三项要求。每一项至少写一句话。';

  @override
  String get fbOpenGreetingTitle => '以称呼开头';

  @override
  String get fbOpenGreetingBody => '用 “Dear…” 或 “Hi…” 开头，后面加上读者的名字或职位。';

  @override
  String get fbCloseEmailTitle => '规范地结束邮件';

  @override
  String get fbCloseEmailBody =>
      '用 “Thank you for your help. Best regards,” 这样的句子和你的名字结尾。';

  @override
  String get fbOpinionFirstTitle => '先表明观点';

  @override
  String get fbOpinionFirstBody => '开头用一句话直接回答教授的问题，例如 “I believe…”。';

  @override
  String get fbAddExampleTitle => '加一个具体例子';

  @override
  String get fbAddExampleBody => '用一个以 “For example” 引出的具体事例来支撑你的主要理由。';

  @override
  String get fbRespondClassmateTitle => '回应一位同学';

  @override
  String fbRespondClassmateBody(String name) {
    return '提到 $name 的观点，然后表示赞同，或解释你为什么有不同看法。';
  }

  @override
  String get fbDevelopAnswerTitle => '展开你的回答';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words 词',
    );
    return '争取至少写 $_temp0：补充一个理由，并解释它为什么重要。';
  }

  @override
  String get fbVaryTransitionsTitle => '变换过渡词';

  @override
  String fbVaryTransitionsBody(String word) {
    return '你重复使用了 “$word”。可以换用 “In addition”、“Consequently” 或 “As a result”。';
  }

  @override
  String get fbCapitalizationTitle => '检查大小写';

  @override
  String get fbCapitalizationBody => '每个句子都以大写字母开头，“I” 一律大写。';

  @override
  String get fbBroadenVocabularyTitle => '扩大词汇量';

  @override
  String get fbBroadenVocabularyBody => '有几个词反复出现。用同义词来展示词汇的丰富度。';

  @override
  String get fbConversationalPaceTitle => '语速自然';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm 词',
    );
    return '每分钟约 $_temp0：自然，容易听懂。';
  }

  @override
  String get fbPersonalExamplesTitle => '个人例子';

  @override
  String get fbPersonalExamplesBody => '你按照面试的要求，用自己的经历来支撑回答。';

  @override
  String get fbClearOpinionsTitle => '观点明确';

  @override
  String get fbClearOpinionsBody => '被问到看法时，你先直接说出观点，再进行解释。';

  @override
  String get fbFewHesitationsTitle => '很少迟疑';

  @override
  String get fbFewHesitationsBody => '“um” 之类的口头禅很少，也不影响表达。';

  @override
  String get fbAnsweredEveryTitle => '你回答了每个问题';

  @override
  String get fbAnsweredEveryBody => '在时间压力下让对话持续进行是核心能力。坚持每天出声练习。';

  @override
  String get fbUseFullTimeTitle => '用满 45 秒';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds 秒',
    );
    return '每道题你大约说了 $_temp0。给每个回答补充一个理由和一个例子。';
  }

  @override
  String get fbBuildFluencyTitle => '提高流利度';

  @override
  String get fbBuildFluencyBody =>
      '你的语速偏慢。反复练习 “The main reason is…” 这类开头句，直到能脱口而出。';

  @override
  String get fbReduceFillersTitle => '减少口头禅';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个口头禅',
    );
    return '我们统计到 $_temp0。短暂的停顿比 “um” 听起来更自信。';
  }

  @override
  String get fbGiveExamplesTitle => '举出例子';

  @override
  String get fbGiveExamplesBody => '前几个问题都是问你的经历：每道题描述一个具体的时刻。';

  @override
  String get fbLinkIdeasTitle => '连接你的观点';

  @override
  String get fbLinkIdeasBody =>
      '在句子之间使用 “because”、“for example” 和 “on the other hand” 等连接词。';

  @override
  String get fbFirstAttemptTitle => '第一次尝试';

  @override
  String get fbFirstAttemptBody => '这次几乎没有可以评估的内容。再试一次，尽量多写或多说。';

  @override
  String get fbFullAnswerTitle => '给出完整回答';

  @override
  String get fbFullAnswerBody => '空白或过短的回答会得 0 分。先用一句话回答问题。';

  @override
  String get fbUseModelTitle => '利用参考答案';

  @override
  String get fbUseModelBody => '大声朗读下面的改写，然后用你自己的话再做一次这个任务。';

  @override
  String get fbVaryStructureTitle => '变换句式';

  @override
  String get fbVaryStructureBody =>
      '把短句和使用 “although”、“which” 或 “because” 的长句结合起来。';

  @override
  String get fbPreciseWordsTitle => '用词更精准';

  @override
  String get fbPreciseWordsBody => '把 “good”、“things” 这类笼统的词换成更精准的词汇。';

  @override
  String get criterionElaboration => '内容展开';

  @override
  String get criterionLanguageRange => '语言多样性';

  @override
  String get criterionAccuracy => '准确性';

  @override
  String get criterionSocialConventions => '社交礼仪';

  @override
  String get criterionPaceFluency => '语速与流利度';

  @override
  String get analysisTitle => '回答分析';

  @override
  String get analysisStepPrepare => '正在准备你的回答';

  @override
  String get analysisStepSend => '正在发送你的回答';

  @override
  String get analysisStepAnalyse => '正在检查语法和结构';

  @override
  String get analysisStepAnalyseDevice => '正在这部手机上检查语法和结构';

  @override
  String get analysisStepPlan => '正在更新你的备考计划';

  @override
  String get analysisStepSave => '正在保存你的结果';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: '你的回答前面还有 $ahead 份回答在排队。',
      zero: '下一个就轮到你的回答。',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork => '没有网络连接。重新联网后，分析会立即开始。';

  @override
  String get analysisFailedBody => '分析未能完成。请重试，或使用即时估分。';

  @override
  String get analysisCancelled => '已取消分析。这份回答没有保存。';

  @override
  String get analysisReadyTitle => '你的反馈已生成';

  @override
  String analysisReadyBody(String task) {
    return '$task：查看你的分数和修改建议。';
  }

  @override
  String get analysisCancelTitle => '要取消这次分析吗？';

  @override
  String get analysisCancelBody => '这份回答不会评分，也不会保存到你的记录中。';

  @override
  String get analysisKeep => '继续分析';

  @override
  String get analysisCancel => '取消分析';

  @override
  String get analysisUseEstimate => '使用即时估分';

  @override
  String get analysisOpenFeedback => '查看反馈';

  @override
  String get analysisBackground => '转到后台继续';

  @override
  String get analysisLimitReached => '今天在服务器上的分析次数已用完，所以这份回答改为在这部手机上评分。';

  @override
  String get analysisBackgroundHint => '你可以离开这个页面继续练习。反馈一生成，我们就会通知你。';

  @override
  String get analysisNotFound => '这次分析已无法查看。';

  @override
  String get analysisStripWaiting => '分析正在等待网络连接';

  @override
  String get analysingShort => '分析中…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在分析 $count 份回答',
      one: '正在分析你的回答',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      '写作和口语回答分析完成后，会显示你的总体估分。你可以离开这个页面，完成后我们会通知你。';

  @override
  String get sectionPendingBody => '回答分析完成后，会显示本部分的分数。你可以离开这个页面，完成后我们会通知你。';

  @override
  String get engineBadge => '教学分析引擎';

  @override
  String get engineNote =>
      '你的写作回答和口语回答的文字转录会发送到我们的服务器，由教学分析引擎评分。你的语音永远不会被发送。没有网络时，如果已下载离线分析包，就由它来评分；否则分析会等到你重新联网。';

  @override
  String get signingIn => '正在登录…';

  @override
  String get micStarting => '正在启动麦克风…';

  @override
  String get sessionTitle => '今日学习';

  @override
  String sessionStart(String duration) {
    return '开始 $duration 学习';
  }

  @override
  String get sessionAgain => '再学一次';

  @override
  String get sessionSheetTitle => '你有多少时间？';

  @override
  String get sessionSheetHint => '学习内容会按你的时间调整。你的选择会保留到下次。';

  @override
  String get sessionFlash => '快速';

  @override
  String get sessionStandard => '标准';

  @override
  String get sessionFull => '完整';

  @override
  String get sessionFlashHint => '针对薄弱点的 2 到 3 道短练习';

  @override
  String get sessionStandardHint => '今日技能的一个完整模块，再加快速复习';

  @override
  String get sessionFullHint => '像考试当天一样计时的模块，外加一项写作或口语任务';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 道练习',
    );
    return '$_temp0 • 约 $minutes 分钟';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return '根据计划第 $day 天安排：$skill';
  }

  @override
  String get sessionDoneTitle => '本次学习完成';

  @override
  String get sessionXpPending => '写作和口语回答的 XP 会在反馈生成后计入。';

  @override
  String minutesShort(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String hoursShort(int hours) {
    return '$hours 小时';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '距考试还有 $days 天',
      one: '明天考试',
      zero: '今天考试',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => '冲刺模式';

  @override
  String get intensiveNote => '冲刺模式：每项练习都计时，和考试当天一样。';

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
    return '等级 $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return '距等级 $level 还差 $xp XP';
  }

  @override
  String xpToTier(int xp, String tier) {
    return '距“$tier”还差 $xp XP';
  }

  @override
  String get goalTitle => '每日目标';

  @override
  String get goalReached => '已完成每日目标';

  @override
  String goalProgress(int xp, int goal) {
    return '今日 $xp / $goal XP';
  }

  @override
  String get tierFoundations => '基础';

  @override
  String get tierIntermediate => '中级';

  @override
  String get tierAdvanced => '高级';

  @override
  String get tierExpert => '专家';

  @override
  String get tierMastery => '精通';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier，掌握阶段 $index/5';
  }

  @override
  String get badgeFirstSteps => '第一步';

  @override
  String get badgeFirstStepsHint => '完成你的第一项练习。';

  @override
  String get badgeDiagnostic => '起点';

  @override
  String get badgeDiagnosticHint => '完成水平测试。';

  @override
  String get badgeAllSkills => '全面发展';

  @override
  String get badgeAllSkillsHint => '四项技能各练习至少一次。';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '连续 $count 天',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '连续学习 $count 天。每周休息一天不会中断连续记录。',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => '满分';

  @override
  String get badgeFlawlessHint => '在一项不少于 5 分的练习中拿到满分。';

  @override
  String get badgeCoached => '10 次教练点评';

  @override
  String get badgeCoachedHint => '提交 10 份写作或口语回答以获得反馈。';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return '累计获得 $xp XP。';
  }

  @override
  String get badgeAdvanced => '高级阶段';

  @override
  String get badgeAdvancedHint => '在任意一项技能中达到“高级”阶段。';

  @override
  String get badgeMastery => '完全精通';

  @override
  String get badgeMasteryHint => '在任意一项技能中达到“精通”阶段。';

  @override
  String badgeBand(String band) {
    return '$band 分';
  }

  @override
  String badgeBandHint(String band) {
    return '整体估分达到 $band。';
  }

  @override
  String get badgeGoal => '稳定一周';

  @override
  String get badgeGoalHint => '在 7 个不同的日子完成每日目标。';

  @override
  String get badgeEarned => '已获得';

  @override
  String get badgeLocked => '尚未获得';

  @override
  String get badgesTitle => '徽章';

  @override
  String badgesCount(int count, int total) {
    return '$count / $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return '达到等级 $level';
  }

  @override
  String get rewardLevelBody => '坚持就有回报。越难的练习，获得的 XP 越多。';

  @override
  String rewardTierTitle(String tier) {
    return '达到“$tier”阶段';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill：你的掌握阶段提升了一级。';
  }

  @override
  String rewardGoalBody(int xp) {
    return '今天获得 $xp XP。明天继续，保持连续记录。';
  }

  @override
  String get rewardAlso => '同时获得';

  @override
  String get studyHeader => '学习';

  @override
  String get examDate => '考试日期';

  @override
  String get sessionLengthSetting => '常用学习时长';

  @override
  String reminderHint(String time) {
    return '当天还没学习时，于 $time 发送通知。';
  }

  @override
  String get reminderAt => '提醒时间';

  @override
  String get soundHeader => '声音';

  @override
  String get soundEffects => '音效';

  @override
  String get soundEffectsHint => '答对、完成模块和升级时播放轻柔的提示音。';

  @override
  String get studyMusic => '专注音乐';

  @override
  String get studyMusicHint => '练习时播放轻柔的 lo-fi 音乐。播放听力音频和你说话时会暂停。';

  @override
  String get reminderChannel => '学习提醒';

  @override
  String get reminderChannelHint => '每天在你选择的时间提醒一次。';

  @override
  String get reminderTitle => '你的 TOEFL 学习已准备好';

  @override
  String reminderBody(String duration) {
    return '今天学习 $duration，保持进步。';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '保持连续 $count 天的记录：短短一次学习就够了。',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '距考试还有 $days 天：今天的学习已准备好。',
      one: '明天考试：今天的学习已准备好。',
      zero: '考试日：轻松复习一下就好。祝你好运！',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => '欢迎回来';

  @override
  String get diagnosticResumeBody => '你的水平测试已暂停。答案都已保存，可以从上次停下的地方继续。';

  @override
  String diagnosticProgress(int done, int total) {
    return '已完成练习：$done / $total';
  }

  @override
  String get diagnosticResume => '继续测试';

  @override
  String get levelTestTitle => '水平测试';

  @override
  String get levelTestStart => '开始测试';

  @override
  String minutesAbout(int minutes) {
    return '约 $minutes 分钟';
  }

  @override
  String get welcomeWhyLevel => '四项技能各自的水平';

  @override
  String get welcomeWhyProgram => '围绕考试日期量身制定的备考计划';

  @override
  String get welcomeWhyUnique => '专门为你抽取的测试：每个人的题目都不一样';

  @override
  String get diagnosticPauseTitle => '暂停测试？';

  @override
  String get diagnosticPauseBody => '你的答案已保存。下次会从这项练习继续，题目不变。';

  @override
  String get diagnosticPauseStay => '继续答题';

  @override
  String get diagnosticPauseLeave => '暂停';

  @override
  String get buildMyProgram => '制定我的备考计划';

  @override
  String get programFollowsAnalyses => '你的写作和口语答案仍在分析中。结果一出来，备考计划就会把它们考虑进去。';

  @override
  String get goalDateTitle => '你什么时候考试？';

  @override
  String get goalDateBody => '备考计划会倒数到那一天：先掌握方法，最后几周做完整的模拟考试。';

  @override
  String get goalDatePick => '选择日期';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months 个月后',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => '还没定日期';

  @override
  String get goalNoDateHint => '备考计划会一周一周推进。报名后再添加日期即可。';

  @override
  String get goalTargetTitle => '你的目标分数是多少？';

  @override
  String get goalTargetBody => '先查一下你的大学或雇主要求的分数，再选择对应的分数。';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return '约 $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return '你现在的水平：$band';
  }

  @override
  String get goalTimeTitle => '每天能学多久？';

  @override
  String get goalTimeBody => '选择你每天都能坚持的时长。每次学习前仍可更改。';

  @override
  String get programCreate => '生成我的备考计划';

  @override
  String get programUpdate => '更新我的备考计划';

  @override
  String get programBuildingResults => '正在读取你的成绩…';

  @override
  String get programBuildingWeeks => '正在安排每一周…';

  @override
  String get programBuildingReady => '你的备考计划已就绪';

  @override
  String get programTitle => '我的备考计划';

  @override
  String get programEdit => '修改我的目标';

  @override
  String get programThisWeek => '本周';

  @override
  String programWeekOf(int week, int total) {
    return '第 $week 周，共 $total 周';
  }

  @override
  String programFocus(String skill) {
    return '本周重点：$skill';
  }

  @override
  String get programUpcoming => '接下来';

  @override
  String get programCountdown => '距考试天数';

  @override
  String programExamOn(String date) {
    return '考试日期：$date';
  }

  @override
  String get programOpenTitle => '你的备考计划，一周一周来';

  @override
  String get programOpenBody => '添加考试日期后，计划会倒数到那一天。';

  @override
  String get programTodayBand => '现在';

  @override
  String get programGoalBand => '目标';

  @override
  String programPace(String time) {
    return '每天 $time。每次学习都按当天的计划进行。';
  }

  @override
  String get programAmbitious => '按剩余时间来看，你的目标很有挑战。请保持稳定的节奏；如果可以，也可以推迟考试日期。';

  @override
  String get programReached => '你已经达到目标水平。计划会帮你保持住，并留出安全余量。';

  @override
  String get phaseFoundations => '打基础';

  @override
  String get phaseStrengthening => '强化';

  @override
  String get phaseSimulation => '模拟考试';

  @override
  String get phaseFinalStretch => '最后冲刺';

  @override
  String get phaseFoundationsHint => '针对最弱技能的简短引导练习，帮你掌握方法。';

  @override
  String get phaseStrengtheningHint => '更长的练习和计时部分，并复盘你的错误。';

  @override
  String get phaseSimulationHint => '真实考试条件：计时部分，每周一次完整模拟考。';

  @override
  String get phaseFinalStretchHint => '轻量而规律的练习，让你休息充分、信心满满地上考场。';

  @override
  String get homeWeekDone => '本周计划已完成';

  @override
  String get myGoal => '我的目标';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => '首頁';

  @override
  String get navPractice => '練習';

  @override
  String get navCoach => 'AI 教練';

  @override
  String get navStats => '進度';

  @override
  String get navSettings => '設定';

  @override
  String get actionContinue => '繼續';

  @override
  String get actionNext => '下一步';

  @override
  String get actionPrevious => '上一步';

  @override
  String get actionSubmit => '提交';

  @override
  String get actionCancel => '取消';

  @override
  String get actionRetry => '再試一次';

  @override
  String get actionStart => '開始';

  @override
  String get actionSkip => '略過';

  @override
  String get backToDashboard => '回到首頁';

  @override
  String get pedagogicalEstimate => '學習參考估分';

  @override
  String get notOfficial => '學習參考估分 • 非官方成績';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return '約 $score / 120（2026 年計分）';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return '第 $level 級';
  }

  @override
  String levelOutOf5(int level) {
    return '$level/5 級';
  }

  @override
  String get adaptive => '自適應';

  @override
  String get quitTitle => '要離開這個練習嗎？';

  @override
  String get quitBody => '你的答案不會被儲存。';

  @override
  String get quitLeave => '離開';

  @override
  String get quitStay => '留下';

  @override
  String get loadError => '無法載入內容。';

  @override
  String get skillReading => '閱讀';

  @override
  String get skillListening => '聽力';

  @override
  String get skillWriting => '寫作';

  @override
  String get skillSpeaking => '口說';

  @override
  String get taskDescCompleteTheWords => '補齊段落中單字缺少的字母。';

  @override
  String get taskDescReadDailyLife => '日常短文：公告、訊息、時刻表。';

  @override
  String get taskDescReadAcademicPassage => '一篇約 200 字的學術文章，5 道題。';

  @override
  String get taskDescListenChooseResponse => '聽一句話，選出最恰當的回應。';

  @override
  String get taskDescListenConversation => '一段簡短對話，2 道題。';

  @override
  String get taskDescListenAnnouncement => '一則校園或課堂公告，2 道題。';

  @override
  String get taskDescListenAcademicTalk => '一段簡短講課，4 道題。';

  @override
  String get taskDescBuildSentence => '把單字排成正確的回應。';

  @override
  String get taskDescWriteEmail => '在 7 分鐘內寫一封電子郵件。';

  @override
  String get taskDescAcademicDiscussion => '在 10 分鐘內參與課堂討論。';

  @override
  String get taskDescListenAndRepeat => '照聽到的內容完整複述 7 個句子。';

  @override
  String get taskDescTakeInterview => '回答 4 道面試題，每題 45 秒。';

  @override
  String get blockerTimeManagement => '時間管理';

  @override
  String get blockerFluency => '流暢度';

  @override
  String get blockerArgumentation => '論證';

  @override
  String get blockerOrganization => '結構組織';

  @override
  String get blockerVocabulary => '字彙';

  @override
  String get blockerGrammar => '文法';

  @override
  String get blockerDetailComprehension => '細節理解';

  @override
  String get blockerInference => '推論';

  @override
  String get blockerSocialConventions => '語氣與禮貌規範';

  @override
  String get blockerIntelligibility => '發音清晰度';

  @override
  String get blockerTipTimeManagement => '你常常時間不夠，或在最後匆忙作答。用計時器練習，遇到卡住的題目先跳過。';

  @override
  String get blockerTipFluency => '停頓和贅詞讓你的回答變短。練習在規定時間內不停頓地一直說下去。';

  @override
  String get blockerTipArgumentation => '先表明立場，再用一個理由和一個具體例子支持。';

  @override
  String get blockerTipOrganization => '用連接詞串起想法，每句只表達一個重點。';

  @override
  String get blockerTipVocabulary => '生字妨礙了你的理解。在語境中學單字，並多用同義字。';

  @override
  String get blockerTipGrammar => '文法錯誤拉低了準確度。檢查動詞形式、主詞動詞一致和字序。';

  @override
  String get blockerTipDetailComprehension => '你漏掉了具體細節。作答前，先找到提供答案的那一句。';

  @override
  String get blockerTipInference => '言外之意容易讓你失誤。不只看說了什麼，也要想說話者暗示了什麼。';

  @override
  String get blockerTipSocialConventions => '依讀者調整語氣：要有稱呼、禮貌的請求和結尾語。';

  @override
  String get blockerTipIntelligibility => '有些單字沒有被辨識出來。請說清楚，並保持穩定的語速。';

  @override
  String get focusTargetedDrill => '專項訓練';

  @override
  String get focusGuidedPractice => '引導練習';

  @override
  String get focusCoachTask => 'AI 教練批改任務';

  @override
  String get focusTimedSection => '計時單元';

  @override
  String get focusReview => '每週複習';

  @override
  String hello(String name) {
    return '你好，$name';
  }

  @override
  String get helloNoName => '你好';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已連續學習 $count 天',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => '雙重估分';

  @override
  String get noScoreYet => '完成程度測驗，取得你的第一個估分。';

  @override
  String get notAssessed => '尚未評估';

  @override
  String get markDayDone => '標示為完成';

  @override
  String get practiceTitle => '技能練習';

  @override
  String get practiceForYou => '為你推薦';

  @override
  String get modeGuided => '引導練習';

  @override
  String get modeTimed => '計時單元';

  @override
  String get guidedHelp => '提供提示、聽力逐字稿，每題作答後附上詳解。';

  @override
  String get timedHelp => '官方計時。閱讀和聽力會在模組 1 和模組 2 之間調整難度。';

  @override
  String startSection(String skill) {
    return '開始$skill單元';
  }

  @override
  String sectionLength(int items, int minutes) {
    return '約 $minutes 分鐘 • $items 個任務';
  }

  @override
  String get coachBadge => 'AI 教練';

  @override
  String questionOf(int current, int total) {
    return '第 $current 題，共 $total 題';
  }

  @override
  String get showHint => '顯示提示';

  @override
  String get hint => '提示';

  @override
  String get answerCorrect => '正確';

  @override
  String get answerIncorrect => '不太對';

  @override
  String get explanation => '詳解';

  @override
  String blockerLabel(String blocker) {
    return '弱點：$blocker';
  }

  @override
  String get checkAnswer => '檢查';

  @override
  String get seeResults => '查看結果';

  @override
  String get timeLeft => '剩餘時間';

  @override
  String get completeWordsInstruction => '補齊缺少的字母，完成這段文字。';

  @override
  String gapSemantics(String start) {
    return '$start 之後缺少的字母';
  }

  @override
  String get playAudio => '播放';

  @override
  String get pauseAudio => '暫停';

  @override
  String get replayAudio => '重聽';

  @override
  String get listenOnce => '計時模式：只能聽一次。';

  @override
  String speedLabel(String value) {
    return '語速 ${value}x';
  }

  @override
  String get viewTranscript => '查看逐字稿（引導模式）';

  @override
  String get hideTranscript => '隱藏逐字稿';

  @override
  String get listenFirst => '先聽音檔，再回答問題。';

  @override
  String get nowPlaying => '播放中…';

  @override
  String get audioDone => '音檔播放完畢';

  @override
  String get ttsUnavailable => '音檔播放失敗。請在手機設定中檢查文字轉語音引擎。';

  @override
  String get buildSentenceInstruction => '依序點選單字，完成回應。其中有一個字是多餘的。';

  @override
  String get clearAnswer => '清除';

  @override
  String itemOf(int current, int total) {
    return '第 $current 項，共 $total 項';
  }

  @override
  String get yourAnswer => '你的答案';

  @override
  String get correctAnswer => '正確答案';

  @override
  String get noAnswer => '未作答';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 字',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words 字';
  }

  @override
  String get draftSaved => '草稿已儲存在手機上';

  @override
  String get submitToCoach => '提交給 AI 教練分析';

  @override
  String get emailTo => '收件者';

  @override
  String get emailSubject => '主旨';

  @override
  String get inYourEmail => '你的郵件需要：';

  @override
  String get writeHere => '開始寫作…';

  @override
  String get professorQuestion => '教授的問題';

  @override
  String get classmates => '同學';

  @override
  String get submitEmptyTitle => '要提交較短的回答嗎？';

  @override
  String get submitEmptyBody => '你的回答少於建議長度。回答太短會得分較低。';

  @override
  String get repeatInstruction => '聽每個句子，然後照聽到的內容完整複述。';

  @override
  String sentenceOf(int current, int total) {
    return '第 $current 句，共 $total 句';
  }

  @override
  String get listenNow => '請聽…';

  @override
  String get recordingTapToFinish => '錄音中… 輕觸即可結束';

  @override
  String get sttReady => '本機語音辨識已就緒';

  @override
  String get sttUnavailable => '無法使用語音辨識。請允許使用麥克風，並安裝英文離線語音套件。';

  @override
  String get weHeard => '辨識結果';

  @override
  String get missingWords => '遺漏的單字';

  @override
  String get nothingHeard => '沒有辨識到任何內容。';

  @override
  String get interviewInstruction => '盡可能完整回答每個問題。每題有 45 秒。';

  @override
  String get getReady => '準備…';

  @override
  String repeatScore(String score) {
    return '得分 $score / 5';
  }

  @override
  String get modelAnswer => '參考答案';

  @override
  String get resultsTitle => '結果';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => '預估分數';

  @override
  String levelUp(int level) {
    return '升級了：接下來的練習為第 $level 級。';
  }

  @override
  String levelDown(int level) {
    return '已調整到第 $level 級，幫助你鞏固。';
  }

  @override
  String levelSame(int level) {
    return '維持在第 $level 級。';
  }

  @override
  String get reviewAnswers => '回顧你的答案';

  @override
  String get practiseAgain => '再練一次';

  @override
  String get allCorrect => '全部答對。';

  @override
  String get feedbackTitle => 'AI 教練回饋';

  @override
  String get onDeviceBadge => '離線分析套件';

  @override
  String get rulesBadge => '規則評分';

  @override
  String taskScore(String score) {
    return '任務得分 $score / 5';
  }

  @override
  String get whatWentWell => '你做得好的地方';

  @override
  String get priorityImprovements => '優先改進';

  @override
  String get modelReformulation => '參考改寫';

  @override
  String get copy => '複製';

  @override
  String get copied => '已複製';

  @override
  String get addToPlan => '加入我的備考計畫';

  @override
  String get addedToPlan => '你的備考計畫現在會針對這些重點。';

  @override
  String get feedbackLanguageNote => '參考答案保留英文，也就是考試使用的語言。';

  @override
  String get coachTitle => 'AI 教練';

  @override
  String get coachIntro => '依照 TOEFL 評分標準批改你的寫作和口說：優點、2–3 個改進重點和一篇參考答案。';

  @override
  String get modelReady => '已下載，可以使用';

  @override
  String get modelNotInstalled => '尚未下載';

  @override
  String modelDownloading(int percent) {
    return '下載中… $percent%';
  }

  @override
  String get modelErrorWifi => '請連上 Wi-Fi 下載，或關閉「僅限 Wi-Fi」。';

  @override
  String get modelErrorFailed => '下載失敗。請檢查網路連線後再試一次。';

  @override
  String get modelErrorDevice => '這支手機無法執行離線分析套件。將由規則評分批改你的回答。';

  @override
  String get usingRules => '在分析套件就緒之前，由規則評分批改你的回答。';

  @override
  String get coachedTasks => '已批改的任務';

  @override
  String get recurringBlockers => '你反覆出現的弱點';

  @override
  String get noBlockers => '目前還沒有發現弱點。';

  @override
  String get recentFeedback => '最近的回饋';

  @override
  String get noFeedback => '提交一項寫作或口說任務，取得你的第一則回饋。';

  @override
  String get downloadModel => '下載分析套件';

  @override
  String get welcomeTitle => '了解你的 TOEFL 程度';

  @override
  String get welcomeBody => '只要做一次程度測驗：它會評估四項技能，並為你量身打造一路用到考試當天的備考計畫。';

  @override
  String get yourName => '你的名字';

  @override
  String get diagnosticCardBody => '採用 2026 年 TOEFL iBT 題型的閱讀、聽力、寫作和口說。';

  @override
  String partOf(int current, int total) {
    return '第 $current 部分，共 $total 部分';
  }

  @override
  String get diagnosticSaving => '正在計算你的起點…';

  @override
  String get baselineTitle => '你的起點';

  @override
  String get diagnosticComplete => '程度測驗已完成';

  @override
  String get priorityBlocker => '首要弱點';

  @override
  String get startingLevels => '自適應練習的起始等級已設定。';

  @override
  String get statsTitle => '進度';

  @override
  String get scoreEvolution => '分數變化';

  @override
  String get last30Days => '最近 30 天';

  @override
  String get notEnoughData => '完成幾次練習後就能看到你的曲線。';

  @override
  String get skillMastery => '技能掌握度';

  @override
  String get recentSessions => '最近的練習';

  @override
  String get showMore => '顯示更多';

  @override
  String get noSessions => '還沒有練習紀錄。';

  @override
  String get today => '今天';

  @override
  String get yesterday => '昨天';

  @override
  String targetBand(String band) {
    return '目標 $band';
  }

  @override
  String chartSemantics(String band) {
    return '最近 30 天的總分，最新為 $band';
  }

  @override
  String get settingsTitle => '設定';

  @override
  String get offlineCoach => '離線分析套件';

  @override
  String get packStandardHint => '回饋品質最好。適合記憶體 8 GB 以上的手機。';

  @override
  String get packCompactHint => '較輕量的分析套件，適合記憶體較小的手機。';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => '僅透過 Wi-Fi 下載';

  @override
  String get verifyModel => '驗證';

  @override
  String get removeModel => '移除';

  @override
  String get removeModelConfirm => '要從這支手機移除分析套件嗎？之後可以再下載。';

  @override
  String get preferences => '偏好設定';

  @override
  String get language => '語言';

  @override
  String get languageSystem => '依系統設定';

  @override
  String get displayName => '名字';

  @override
  String get reminderTime => '每日學習提醒';

  @override
  String get explanationsInEnglish => '用英文顯示詳解';

  @override
  String get explanationsInEnglishHint => '提示、詳解和教練回饋以英文顯示，而不是介面語言。考試內容一律是英文。';

  @override
  String get ruleFallback => '規則備援批改';

  @override
  String get ruleFallbackHint => '模型無法使用時，以評分規則批改答案。';

  @override
  String get about => '關於';

  @override
  String versionLabel(String version) {
    return '版本 $version';
  }

  @override
  String get trademark =>
      'TOEFL 和 TOEFL iBT 是 ETS 的註冊商標。TOEFL MASTER 是一款獨立的教育應用程式，未經 ETS 認可或核准。';

  @override
  String get estimateDisclaimer => '分數為學習參考估分，並非 TOEFL 官方成績。';

  @override
  String get retakeDiagnostic => '重新進行程度測驗';

  @override
  String get resetProgress => '重設進度';

  @override
  String get resetConfirm => '要刪除所有練習紀錄、等級和備考計畫嗎？';

  @override
  String get resetAction => '重設';

  @override
  String moduleLabel(int module) {
    return '模組 $module';
  }

  @override
  String get adaptiveEasier => '自適應：較簡單';

  @override
  String get adaptiveHarder => '自適應：較難';

  @override
  String get adaptiveSame => '自適應：難度不變';

  @override
  String moduleComplete(int module) {
    return '模組 $module 已完成';
  }

  @override
  String get module2Intro => '模組 2 會依你在模組 1 的表現調整。';

  @override
  String get sectionComplete => '本單元已完成';

  @override
  String sectionBand(String skill) {
    return '$skill單元';
  }

  @override
  String get showTable => '顯示資料表';

  @override
  String get showChart => '顯示圖表';

  @override
  String get progressHeader => '進度';

  @override
  String get modelChoiceLabel => '分析套件版本';

  @override
  String get nameNotSet => '未設定';

  @override
  String get actionSave => '儲存';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => '你的 TOEFL iBT 私人教練';

  @override
  String get loginTitle => '歡迎';

  @override
  String get loginBody => '使用 Google 帳戶登入即可開始。你的進度和計畫會安全保存，在每支手機上都能繼續。';

  @override
  String get loginBenefitSync => '進度自動儲存，並在你的手機之間同步';

  @override
  String get loginBenefitPlan => '量身打造的備考計畫，陪你到考試當天';

  @override
  String get loginBenefitAlerts => '新練習和新課程上線時立即通知你';

  @override
  String get loginOffline => '沒有網路連線。登入需要網路；登入後應用程式也能離線使用。';

  @override
  String get sessionExpired => '你的登入已逾時。請重新登入：這支手機上的進度會保留。';

  @override
  String get accountHeader => '帳戶與同步';

  @override
  String get signInGoogle => '使用 Google 帳戶繼續';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return '登入失敗：$reason';
  }

  @override
  String get syncNow => '立即同步';

  @override
  String syncLast(String time) {
    return '上次同步：$time';
  }

  @override
  String get syncNever => '尚未同步';

  @override
  String get syncRunning => '同步中…';

  @override
  String get syncOffline => '目前離線。你的學習紀錄已儲存在這支手機上，稍後會自動同步。';

  @override
  String get syncFailed => '同步失敗。系統會自動重試。';

  @override
  String get signOut => '登出';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 筆結果還沒上傳到伺服器。現在登出的話，這些結果會從這支手機上刪除。',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => '仍要登出';

  @override
  String get deleteAccount => '刪除我的帳戶';

  @override
  String get deleteAccountConfirm => '要刪除你的帳戶，以及伺服器上的所有進度嗎？這項操作無法復原。';

  @override
  String get deleteAccountFailed => '無法刪除帳戶。請檢查網路連線後再試一次。';

  @override
  String get resetNeedsNetwork => '請連上網路，才能重設帳戶的學習進度。';

  @override
  String get notificationsTitle => '通知';

  @override
  String get notificationsEmpty => '目前沒有通知。新課程和新練習會顯示在這裡。';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '通知，$count 則未讀',
      zero: '通知',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => '開啟';

  @override
  String get newContentTitle => '有新內容';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項新內容已準備好。',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => '課程';

  @override
  String get coursesEmpty => '還沒有課程。連上網路時會自動下載。';

  @override
  String get coursesEntry => '課程與方法';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 堂課程，可離線閱讀',
      zero: '連上網路時自動下載',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => '立場清楚';

  @override
  String get fbClearPositionBody => '你一開始就表明立場，讀者很容易跟上你的思路。';

  @override
  String get fbJoinDiscussionTitle => '你參與了討論';

  @override
  String get fbJoinDiscussionBody => '引用同學的貼文，表示你是在真正參與對話。';

  @override
  String get fbConcreteSupportTitle => '論據具體';

  @override
  String get fbConcreteSupportBody => '你的例子或細節讓論點更有說服力。';

  @override
  String get fbEveryPointCoveredTitle => '每個重點都有回應';

  @override
  String get fbEveryPointCoveredBody => '你的郵件回應了任務要求的每一項內容。';

  @override
  String get fbPoliteRequestsTitle => '請求得體';

  @override
  String get fbPoliteRequestsBody => '「Could you…」這類說法讓語氣適合讀者。';

  @override
  String get fbLinkedIdeasTitle => '想法銜接自然';

  @override
  String get fbLinkedIdeasBody => '你用了多種不同的轉折詞來連接句子。';

  @override
  String get fbWellDevelopedTitle => '發展充分';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words 字',
    );
    return '你寫了 $_temp0，超過這項任務的最低要求。';
  }

  @override
  String get fbCompletedTaskTitle => '你完成了任務';

  @override
  String get fbCompletedTaskBody => '在時間壓力下寫出完整的回答是第一步，接下來讓它更有力。';

  @override
  String get fbCoverBulletsTitle => '回應每個要點';

  @override
  String get fbCoverBulletsBody => '評分人員會檢查郵件是否完成三項要求。每一項至少寫一句。';

  @override
  String get fbOpenGreetingTitle => '以稱呼開頭';

  @override
  String get fbOpenGreetingBody => '用「Dear…」或「Hi…」開頭，後面加上讀者的名字或職稱。';

  @override
  String get fbCloseEmailTitle => '好好結束郵件';

  @override
  String get fbCloseEmailBody =>
      '用「Thank you for your help. Best regards,」這樣的句子和你的名字結尾。';

  @override
  String get fbOpinionFirstTitle => '先表明觀點';

  @override
  String get fbOpinionFirstBody => '開頭用一句話直接回答教授的問題，例如「I believe…」。';

  @override
  String get fbAddExampleTitle => '加一個具體例子';

  @override
  String get fbAddExampleBody => '用一個以「For example」引出的具體事例，支持你的主要理由。';

  @override
  String get fbRespondClassmateTitle => '回應一位同學';

  @override
  String fbRespondClassmateBody(String name) {
    return '提到 $name 的想法，然後表示贊同，或說明你為什麼有不同看法。';
  }

  @override
  String get fbDevelopAnswerTitle => '發展你的回答';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words 字',
    );
    return '盡量寫到至少 $_temp0：補充一個理由，並說明它為什麼重要。';
  }

  @override
  String get fbVaryTransitionsTitle => '變換轉折詞';

  @override
  String fbVaryTransitionsBody(String word) {
    return '你重複使用「$word」。可以換成「In addition」、「Consequently」或「As a result」。';
  }

  @override
  String get fbCapitalizationTitle => '檢查大小寫';

  @override
  String get fbCapitalizationBody => '每個句子都以大寫字母開頭，「I」一律大寫。';

  @override
  String get fbBroadenVocabularyTitle => '擴充字彙量';

  @override
  String get fbBroadenVocabularyBody => '有幾個字反覆出現。用同義字展現字彙的豐富度。';

  @override
  String get fbConversationalPaceTitle => '語速自然';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm 字',
    );
    return '每分鐘約 $_temp0：自然又容易聽懂。';
  }

  @override
  String get fbPersonalExamplesTitle => '個人例子';

  @override
  String get fbPersonalExamplesBody => '你照面試的要求，用自己的經驗來支持回答。';

  @override
  String get fbClearOpinionsTitle => '觀點明確';

  @override
  String get fbClearOpinionsBody => '被問到看法時，你先直接說出觀點，再加以說明。';

  @override
  String get fbFewHesitationsTitle => '很少遲疑';

  @override
  String get fbFewHesitationsBody => '「um」之類的贅詞很少，也不影響意思。';

  @override
  String get fbAnsweredEveryTitle => '你回答了每個問題';

  @override
  String get fbAnsweredEveryBody => '在時間壓力下讓對話持續下去是核心能力。每天繼續開口練習。';

  @override
  String get fbUseFullTimeTitle => '用滿 45 秒';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds 秒',
    );
    return '每題你大約說了 $_temp0。在每個回答中補充一個理由和一個例子。';
  }

  @override
  String get fbBuildFluencyTitle => '提升流暢度';

  @override
  String get fbBuildFluencyBody =>
      '你的語速偏慢。反覆練習「The main reason is…」這類開頭句，直到能脫口而出。';

  @override
  String get fbReduceFillersTitle => '減少贅詞';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個贅詞',
    );
    return '我們計算到 $_temp0。短暫的停頓比「um」聽起來更有自信。';
  }

  @override
  String get fbGiveExamplesTitle => '舉出例子';

  @override
  String get fbGiveExamplesBody => '前幾個問題都是問你的經驗：每題描述一個具體的時刻。';

  @override
  String get fbLinkIdeasTitle => '連接你的想法';

  @override
  String get fbLinkIdeasBody =>
      '在句子之間使用「because」、「for example」和「on the other hand」等連接詞。';

  @override
  String get fbFirstAttemptTitle => '第一次嘗試';

  @override
  String get fbFirstAttemptBody => '這次幾乎沒有可以評估的內容。再試一次，盡量多寫或多說。';

  @override
  String get fbFullAnswerTitle => '給出完整回答';

  @override
  String get fbFullAnswerBody => '空白或太短的回答會得 0 分。先用一句話回答問題。';

  @override
  String get fbUseModelTitle => '善用參考答案';

  @override
  String get fbUseModelBody => '大聲朗讀下面的改寫，然後用你自己的話再做一次這個任務。';

  @override
  String get fbVaryStructureTitle => '變換句型';

  @override
  String get fbVaryStructureBody =>
      '把短句和使用「although」、「which」或「because」的長句搭配起來。';

  @override
  String get fbPreciseWordsTitle => '用字更精準';

  @override
  String get fbPreciseWordsBody => '把「good」、「things」這類籠統的字換成更精準的字彙。';

  @override
  String get criterionElaboration => '內容發展';

  @override
  String get criterionLanguageRange => '語言多樣性';

  @override
  String get criterionAccuracy => '準確度';

  @override
  String get criterionSocialConventions => '社交禮儀';

  @override
  String get criterionPaceFluency => '語速與流暢度';

  @override
  String get analysisTitle => '回答分析';

  @override
  String get analysisStepPrepare => '正在準備你的回答';

  @override
  String get analysisStepSend => '正在傳送你的回答';

  @override
  String get analysisStepAnalyse => '正在檢查文法和結構';

  @override
  String get analysisStepAnalyseDevice => '正在這支手機上檢查文法和結構';

  @override
  String get analysisStepPlan => '正在更新你的備考計畫';

  @override
  String get analysisStepSave => '正在儲存你的結果';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: '你的回答前面還有 $ahead 份回答在排隊。',
      zero: '下一個就輪到你的回答。',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork => '沒有網路連線。重新連線後，分析會立即開始。';

  @override
  String get analysisFailedBody => '分析未能完成。請再試一次，或使用即時估分。';

  @override
  String get analysisCancelled => '已取消分析。這份回答沒有儲存。';

  @override
  String get analysisReadyTitle => '你的回饋已完成';

  @override
  String analysisReadyBody(String task) {
    return '$task：查看你的分數和修改建議。';
  }

  @override
  String get analysisCancelTitle => '要取消這次分析嗎？';

  @override
  String get analysisCancelBody => '這份回答不會評分，也不會儲存到你的紀錄中。';

  @override
  String get analysisKeep => '繼續分析';

  @override
  String get analysisCancel => '取消分析';

  @override
  String get analysisUseEstimate => '使用即時估分';

  @override
  String get analysisOpenFeedback => '查看回饋';

  @override
  String get analysisBackground => '在背景繼續';

  @override
  String get analysisLimitReached => '今天在伺服器上的分析次數已用完，所以這份回答改在這支手機上評分。';

  @override
  String get analysisBackgroundHint => '你可以離開這個畫面繼續練習。回饋一完成，我們就會通知你。';

  @override
  String get analysisNotFound => '這次分析已無法查看。';

  @override
  String get analysisStripWaiting => '分析正在等待網路連線';

  @override
  String get analysingShort => '分析中…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在分析 $count 份回答',
      one: '正在分析你的回答',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      '寫作和口說回答分析完成後，會顯示你的整體估分。你可以離開這個畫面，完成後我們會通知你。';

  @override
  String get sectionPendingBody => '回答分析完成後，會顯示本單元的分數。你可以離開這個畫面，完成後我們會通知你。';

  @override
  String get engineBadge => '教學分析引擎';

  @override
  String get engineNote =>
      '你的寫作回答和口說回答的文字轉錄會傳送到我們的伺服器，由教學分析引擎評分。你的語音絕對不會被傳送。沒有網路時，如果已下載離線分析套件，就由它來評分；否則分析會等到你重新連線。';

  @override
  String get signingIn => '正在登入…';

  @override
  String get micStarting => '正在啟動麥克風…';

  @override
  String get sessionTitle => '今日學習';

  @override
  String sessionStart(String duration) {
    return '開始 $duration 學習';
  }

  @override
  String get sessionAgain => '再學一次';

  @override
  String get sessionSheetTitle => '你有多少時間？';

  @override
  String get sessionSheetHint => '學習內容會依你的時間調整。你的選擇會保留到下次。';

  @override
  String get sessionFlash => '快速';

  @override
  String get sessionStandard => '標準';

  @override
  String get sessionFull => '完整';

  @override
  String get sessionFlashHint => '針對弱點的 2 到 3 題短練習';

  @override
  String get sessionStandardHint => '今日技能的一個完整模組，再加上快速複習';

  @override
  String get sessionFullHint => '像考試當天一樣計時的模組，外加一項寫作或口說任務';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 題練習',
    );
    return '$_temp0 • 約 $minutes 分鐘';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return '依照計畫第 $day 天安排：$skill';
  }

  @override
  String get sessionDoneTitle => '本次學習完成';

  @override
  String get sessionXpPending => '寫作和口說回答的 XP 會在回饋產生後計入。';

  @override
  String minutesShort(int minutes) {
    return '$minutes 分鐘';
  }

  @override
  String hoursShort(int hours) {
    return '$hours 小時';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '距離考試還有 $days 天',
      one: '明天考試',
      zero: '今天考試',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => '衝刺模式';

  @override
  String get intensiveNote => '衝刺模式：每項練習都計時，和考試當天一樣。';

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
    return '等級 $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return '距離等級 $level 還差 $xp XP';
  }

  @override
  String xpToTier(int xp, String tier) {
    return '距離「$tier」還差 $xp XP';
  }

  @override
  String get goalTitle => '每日目標';

  @override
  String get goalReached => '已達成每日目標';

  @override
  String goalProgress(int xp, int goal) {
    return '今日 $xp / $goal XP';
  }

  @override
  String get tierFoundations => '基礎';

  @override
  String get tierIntermediate => '中級';

  @override
  String get tierAdvanced => '高級';

  @override
  String get tierExpert => '專家';

  @override
  String get tierMastery => '精通';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier，掌握階段 $index/5';
  }

  @override
  String get badgeFirstSteps => '第一步';

  @override
  String get badgeFirstStepsHint => '完成你的第一項練習。';

  @override
  String get badgeDiagnostic => '起點';

  @override
  String get badgeDiagnosticHint => '完成程度測驗。';

  @override
  String get badgeAllSkills => '全面發展';

  @override
  String get badgeAllSkillsHint => '四項技能各練習至少一次。';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '連續 $count 天',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '連續學習 $count 天。每週休息一天不會中斷連續紀錄。',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => '滿分';

  @override
  String get badgeFlawlessHint => '在一項不少於 5 分的練習中拿到滿分。';

  @override
  String get badgeCoached => '10 次教練講評';

  @override
  String get badgeCoachedHint => '提交 10 份寫作或口說回答以取得回饋。';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return '累計獲得 $xp XP。';
  }

  @override
  String get badgeAdvanced => '高級階段';

  @override
  String get badgeAdvancedHint => '在任一項技能中達到「高級」階段。';

  @override
  String get badgeMastery => '完全精通';

  @override
  String get badgeMasteryHint => '在任一項技能中達到「精通」階段。';

  @override
  String badgeBand(String band) {
    return '$band 分';
  }

  @override
  String badgeBandHint(String band) {
    return '整體估分達到 $band。';
  }

  @override
  String get badgeGoal => '穩定的一週';

  @override
  String get badgeGoalHint => '在 7 個不同的日子達成每日目標。';

  @override
  String get badgeEarned => '已獲得';

  @override
  String get badgeLocked => '尚未獲得';

  @override
  String get badgesTitle => '徽章';

  @override
  String badgesCount(int count, int total) {
    return '$count / $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return '達到等級 $level';
  }

  @override
  String get rewardLevelBody => '持之以恆就有回報。越難的練習，獲得的 XP 越多。';

  @override
  String rewardTierTitle(String tier) {
    return '達到「$tier」階段';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill：你的掌握階段提升了一級。';
  }

  @override
  String rewardGoalBody(int xp) {
    return '今天獲得 $xp XP。明天繼續，保持連續紀錄。';
  }

  @override
  String get rewardAlso => '同時獲得';

  @override
  String get studyHeader => '學習';

  @override
  String get examDate => '考試日期';

  @override
  String get sessionLengthSetting => '常用學習時長';

  @override
  String reminderHint(String time) {
    return '當天還沒學習時，於 $time 傳送通知。';
  }

  @override
  String get reminderAt => '提醒時間';

  @override
  String get soundHeader => '聲音';

  @override
  String get soundEffects => '音效';

  @override
  String get soundEffectsHint => '答對、完成模組和升級時播放輕柔的提示音。';

  @override
  String get studyMusic => '專注音樂';

  @override
  String get studyMusicHint => '練習時播放輕柔的 lo-fi 音樂。播放聽力音訊和你說話時會暫停。';

  @override
  String get reminderChannel => '學習提醒';

  @override
  String get reminderChannelHint => '每天在你選擇的時間提醒一次。';

  @override
  String get reminderTitle => '你的 TOEFL 學習已準備好';

  @override
  String reminderBody(String duration) {
    return '今天學習 $duration，持續進步。';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '保持連續 $count 天的紀錄：短短一次學習就夠了。',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '距離考試還有 $days 天：今天的學習已準備好。',
      one: '明天考試：今天的學習已準備好。',
      zero: '考試日：輕鬆複習一下就好。祝你好運！',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => '歡迎回來';

  @override
  String get diagnosticResumeBody => '你的程度測驗已暫停。答案都已儲存，可以從上次停下的地方繼續。';

  @override
  String diagnosticProgress(int done, int total) {
    return '已完成練習：$done / $total';
  }

  @override
  String get diagnosticResume => '繼續測驗';

  @override
  String get levelTestTitle => '程度測驗';

  @override
  String get levelTestStart => '開始測驗';

  @override
  String minutesAbout(int minutes) {
    return '約 $minutes 分鐘';
  }

  @override
  String get welcomeWhyLevel => '四項技能各自的程度';

  @override
  String get welcomeWhyProgram => '依你的考試日期量身規劃的備考計畫';

  @override
  String get welcomeWhyUnique => '專為你抽選的測驗：每個人的題目都不一樣';

  @override
  String get diagnosticPauseTitle => '暫停測驗？';

  @override
  String get diagnosticPauseBody => '你的答案已儲存。下次會從這項練習繼續，題目不變。';

  @override
  String get diagnosticPauseStay => '繼續作答';

  @override
  String get diagnosticPauseLeave => '暫停';

  @override
  String get buildMyProgram => '規劃我的備考計畫';

  @override
  String get programFollowsAnalyses => '你的寫作和口說答案仍在分析中。結果出來後，備考計畫就會納入考量。';

  @override
  String get goalDateTitle => '你什麼時候考試？';

  @override
  String get goalDateBody => '備考計畫會倒數到那一天：先掌握方法，最後幾週做完整的模擬考。';

  @override
  String get goalDatePick => '選擇日期';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months 個月後',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => '還沒決定日期';

  @override
  String get goalNoDateHint => '備考計畫會一週一週推進。報名後再加入日期即可。';

  @override
  String get goalTargetTitle => '你的目標分數是多少？';

  @override
  String get goalTargetBody => '先查一下你的大學或雇主要求的分數，再選擇對應的分數。';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return '約 $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return '你目前的程度：$band';
  }

  @override
  String get goalTimeTitle => '每天能學多久？';

  @override
  String get goalTimeBody => '選擇你每天都能持續的時間。每次學習前仍可更改。';

  @override
  String get programCreate => '建立我的備考計畫';

  @override
  String get programUpdate => '更新我的備考計畫';

  @override
  String get programBuildingResults => '正在讀取你的成績…';

  @override
  String get programBuildingWeeks => '正在安排每一週…';

  @override
  String get programBuildingReady => '你的備考計畫已準備好';

  @override
  String get programTitle => '我的備考計畫';

  @override
  String get programEdit => '修改我的目標';

  @override
  String get programThisWeek => '本週';

  @override
  String programWeekOf(int week, int total) {
    return '第 $week 週，共 $total 週';
  }

  @override
  String programFocus(String skill) {
    return '本週重點：$skill';
  }

  @override
  String get programUpcoming => '接下來';

  @override
  String get programCountdown => '距離考試天數';

  @override
  String programExamOn(String date) {
    return '考試日期：$date';
  }

  @override
  String get programOpenTitle => '你的備考計畫，一週一週來';

  @override
  String get programOpenBody => '加入考試日期後，計畫會倒數到那一天。';

  @override
  String get programTodayBand => '目前';

  @override
  String get programGoalBand => '目標';

  @override
  String programPace(String time) {
    return '每天 $time。每次學習都依當天的計畫進行。';
  }

  @override
  String get programAmbitious => '以剩餘時間來看，你的目標很有挑戰性。請保持穩定的步調；可以的話，也能延後考試日期。';

  @override
  String get programReached => '你已經達到目標程度。計畫會幫你維持，並留出安全空間。';

  @override
  String get phaseFoundations => '打基礎';

  @override
  String get phaseStrengthening => '強化';

  @override
  String get phaseSimulation => '模擬考';

  @override
  String get phaseFinalStretch => '最後衝刺';

  @override
  String get phaseFoundationsHint => '針對最弱技能的簡短引導練習，幫你掌握方法。';

  @override
  String get phaseStrengtheningHint => '更長的練習和計時單元，並檢討你的錯誤。';

  @override
  String get phaseSimulationHint => '真實考試條件：計時單元，每週一次完整模擬考。';

  @override
  String get phaseFinalStretchHint => '輕量而規律的練習，讓你養足精神、帶著信心上考場。';

  @override
  String get homeWeekDone => '本週計畫已完成';

  @override
  String get myGoal => '我的目標';
}
