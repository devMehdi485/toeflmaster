// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'ホーム';

  @override
  String get navPractice => '練習';

  @override
  String get navCoach => 'AIコーチ';

  @override
  String get navStats => '進捗';

  @override
  String get navSettings => '設定';

  @override
  String get actionContinue => '続ける';

  @override
  String get actionNext => '次へ';

  @override
  String get actionPrevious => '前へ';

  @override
  String get actionSubmit => '提出';

  @override
  String get actionCancel => 'キャンセル';

  @override
  String get actionRetry => 'もう一度';

  @override
  String get actionStart => '開始';

  @override
  String get actionSkip => 'スキップ';

  @override
  String get backToDashboard => 'ホームに戻る';

  @override
  String get pedagogicalEstimate => '学習用の推定スコア';

  @override
  String get notOfficial => '学習用の推定スコア • 公式スコアではありません';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return '約 $score / 120（2026年スケール）';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return 'レベル $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'Lv. $level/5';
  }

  @override
  String get adaptive => 'アダプティブ';

  @override
  String get quitTitle => 'この練習を終了しますか？';

  @override
  String get quitBody => '解答は保存されません。';

  @override
  String get quitLeave => '終了する';

  @override
  String get quitStay => '続ける';

  @override
  String get loadError => 'コンテンツを読み込めませんでした。';

  @override
  String get skillReading => 'リーディング';

  @override
  String get skillListening => 'リスニング';

  @override
  String get skillWriting => 'ライティング';

  @override
  String get skillSpeaking => 'スピーキング';

  @override
  String get taskDescCompleteTheWords => '段落中の単語の欠けている文字を補います。';

  @override
  String get taskDescReadDailyLife => '日常の短い文章：お知らせ、メッセージ、時刻表など。';

  @override
  String get taskDescReadAcademicPassage => '約200語のアカデミックな文章、5問。';

  @override
  String get taskDescListenChooseResponse => '1文を聞いて、最も適切な応答を選びます。';

  @override
  String get taskDescListenConversation => '短い会話、2問。';

  @override
  String get taskDescListenAnnouncement => 'キャンパスや授業のお知らせ、2問。';

  @override
  String get taskDescListenAcademicTalk => '短い講義、4問。';

  @override
  String get taskDescBuildSentence => '単語を並べ替えて、正しい応答を作ります。';

  @override
  String get taskDescWriteEmail => '7分でメールを書きます。';

  @override
  String get taskDescAcademicDiscussion => '10分で授業のディスカッションに参加します。';

  @override
  String get taskDescListenAndRepeat => '聞こえたとおりに7つの文を繰り返します。';

  @override
  String get taskDescTakeInterview => '面接の質問4つに、各45秒で答えます。';

  @override
  String get blockerTimeManagement => '時間配分';

  @override
  String get blockerFluency => '流暢さ';

  @override
  String get blockerArgumentation => '論証';

  @override
  String get blockerOrganization => '構成';

  @override
  String get blockerVocabulary => '語彙';

  @override
  String get blockerGrammar => '文法';

  @override
  String get blockerDetailComprehension => '詳細の理解';

  @override
  String get blockerInference => '推論';

  @override
  String get blockerSocialConventions => 'トーンとマナー';

  @override
  String get blockerIntelligibility => '聞き取りやすさ';

  @override
  String get blockerTipTimeManagement =>
      '時間が足りなくなったり、最後に急いだりしています。タイマーを使って練習し、詰まった問題は先に進みましょう。';

  @override
  String get blockerTipFluency =>
      '間や言いよどみで解答が短くなっています。制限時間いっぱい止まらずに話す練習をしましょう。';

  @override
  String get blockerTipArgumentation => '立場をはっきり示し、理由と具体例で裏づけましょう。';

  @override
  String get blockerTipOrganization => 'つなぎの言葉で考えを結び、1文につき1つの要点にしましょう。';

  @override
  String get blockerTipVocabulary => '知らない単語が理解を妨げています。単語は文脈の中で覚え、類義語も使いましょう。';

  @override
  String get blockerTipGrammar => '文法のミスが正確さを下げています。動詞の形、一致、語順を確認しましょう。';

  @override
  String get blockerTipDetailComprehension =>
      '具体的な詳細を見落としています。選ぶ前に、答えにあたる文を正確に見つけましょう。';

  @override
  String get blockerTipInference =>
      '言外の意味でつまずいています。言われたことだけでなく、話し手が何をほのめかしているかを考えましょう。';

  @override
  String get blockerTipSocialConventions =>
      '読み手に合わせてトーンを調整しましょう：あいさつ、丁寧な依頼、結びの言葉。';

  @override
  String get blockerTipIntelligibility =>
      '認識されなかった単語があります。はっきりと、一定のペースで話しましょう。';

  @override
  String get focusTargetedDrill => '重点トレーニング';

  @override
  String get focusGuidedPractice => 'ガイド付き練習';

  @override
  String get focusCoachTask => 'AIコーチ添削タスク';

  @override
  String get focusTimedSection => '時間制限セクション';

  @override
  String get focusReview => '週の復習';

  @override
  String hello(String name) {
    return 'こんにちは、$nameさん';
  }

  @override
  String get helloNoName => 'こんにちは';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日連続で学習中',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'デュアル推定スコア';

  @override
  String get noScoreYet => 'レベルテストを受けて、最初の推定スコアを確認しましょう。';

  @override
  String get notAssessed => '未評価';

  @override
  String get markDayDone => '完了にする';

  @override
  String get practiceTitle => '技能別練習';

  @override
  String get practiceForYou => 'あなたへのおすすめ';

  @override
  String get modeGuided => 'ガイド付き練習';

  @override
  String get modeTimed => '時間制限セクション';

  @override
  String get guidedHelp => 'ヒント、スクリプト、毎回の解答後の解説付き。';

  @override
  String get timedHelp => '公式の制限時間です。リーディングとリスニングはモジュール1とモジュール2の間で難易度が変わります。';

  @override
  String startSection(String skill) {
    return '$skillセクションを始める';
  }

  @override
  String sectionLength(int items, int minutes) {
    return '約$minutes分 • $itemsタスク';
  }

  @override
  String get coachBadge => 'AIコーチ';

  @override
  String questionOf(int current, int total) {
    return '問題 $current / $total';
  }

  @override
  String get showHint => 'ヒントを表示';

  @override
  String get hint => 'ヒント';

  @override
  String get answerCorrect => '正解';

  @override
  String get answerIncorrect => 'おしい';

  @override
  String get explanation => '解説';

  @override
  String blockerLabel(String blocker) {
    return '弱点：$blocker';
  }

  @override
  String get checkAnswer => '答え合わせ';

  @override
  String get seeResults => '結果を見る';

  @override
  String get timeLeft => '残り時間';

  @override
  String get completeWordsInstruction => '欠けている文字を補って、文章を完成させましょう。';

  @override
  String gapSemantics(String start) {
    return '$start の後に欠けている文字';
  }

  @override
  String get playAudio => '再生';

  @override
  String get pauseAudio => '一時停止';

  @override
  String get replayAudio => 'もう一度聞く';

  @override
  String get listenOnce => '時間制限モード：音声は1回しか聞けません。';

  @override
  String speedLabel(String value) {
    return '速度 ${value}x';
  }

  @override
  String get viewTranscript => 'スクリプトを表示（ガイドモード）';

  @override
  String get hideTranscript => 'スクリプトを隠す';

  @override
  String get listenFirst => '音声を聞いてから、質問に答えましょう。';

  @override
  String get nowPlaying => '再生中…';

  @override
  String get audioDone => '再生が終わりました';

  @override
  String get ttsUnavailable => '音声を再生できませんでした。端末の設定で音声読み上げエンジンを確認してください。';

  @override
  String get buildSentenceInstruction => '単語を順にタップして応答を完成させましょう。1つは使わない単語です。';

  @override
  String get clearAnswer => 'クリア';

  @override
  String itemOf(int current, int total) {
    return '問題 $current / $total';
  }

  @override
  String get yourAnswer => 'あなたの解答';

  @override
  String get correctAnswer => '正解';

  @override
  String get noAnswer => '未解答';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count語',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words語';
  }

  @override
  String get draftSaved => '下書きを端末に保存しました';

  @override
  String get submitToCoach => 'AIコーチに分析を依頼';

  @override
  String get emailTo => '宛先';

  @override
  String get emailSubject => '件名';

  @override
  String get inYourEmail => 'メールに含める内容：';

  @override
  String get writeHere => '書き始めましょう…';

  @override
  String get professorQuestion => '教授の質問';

  @override
  String get classmates => 'クラスメート';

  @override
  String get submitEmptyTitle => '短い解答を提出しますか？';

  @override
  String get submitEmptyBody => '解答が推奨の長さに足りていません。短い解答はスコアが低くなります。';

  @override
  String get repeatInstruction => '各文を聞いて、聞こえたとおりに繰り返しましょう。';

  @override
  String sentenceOf(int current, int total) {
    return '文 $current / $total';
  }

  @override
  String get listenNow => '聞いてください…';

  @override
  String get recordingTapToFinish => '録音中… タップして終了';

  @override
  String get sttReady => '端末上の音声認識の準備ができました';

  @override
  String get sttUnavailable =>
      '音声認識を使用できません。マイクへのアクセスを許可し、英語のオフライン音声パックをインストールしてください。';

  @override
  String get weHeard => '認識された内容';

  @override
  String get missingWords => '抜けていた単語';

  @override
  String get nothingHeard => '何も認識されませんでした。';

  @override
  String get interviewInstruction => '各質問にできるだけ詳しく答えましょう。1問につき45秒です。';

  @override
  String get getReady => '準備してください…';

  @override
  String repeatScore(String score) {
    return 'スコア $score / 5';
  }

  @override
  String get modelAnswer => '模範解答';

  @override
  String get resultsTitle => '結果';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => '推定バンドスコア';

  @override
  String levelUp(int level) {
    return 'レベルアップ：次の練習はレベル$levelです。';
  }

  @override
  String levelDown(int level) {
    return '定着のためにレベル$levelに調整しました。';
  }

  @override
  String levelSame(int level) {
    return 'レベル$levelを維持します。';
  }

  @override
  String get reviewAnswers => '解答を振り返る';

  @override
  String get practiseAgain => 'もう一度練習する';

  @override
  String get allCorrect => 'すべて正解です。';

  @override
  String get feedbackTitle => 'AIコーチのフィードバック';

  @override
  String get onDeviceBadge => 'オフライン分析パック';

  @override
  String get rulesBadge => 'ルールベース採点';

  @override
  String taskScore(String score) {
    return 'タスクスコア $score / 5';
  }

  @override
  String get whatWentWell => 'よくできた点';

  @override
  String get priorityImprovements => '優先的に改善する点';

  @override
  String get modelReformulation => '模範的な書き直し';

  @override
  String get copy => 'コピー';

  @override
  String get copied => 'コピーしました';

  @override
  String get addToPlan => 'マイプログラムに追加';

  @override
  String get addedToPlan => 'マイプログラムがこれらの優先事項を重点にするようになりました。';

  @override
  String get feedbackLanguageNote => '模範解答は試験の言語である英語のままです。';

  @override
  String get coachTitle => 'AIコーチ';

  @override
  String get coachIntro => 'ライティングとスピーキングをTOEFLの評価基準で添削します：強み、2〜3つの優先課題、模範解答。';

  @override
  String get modelReady => 'ダウンロード済み・使用可能';

  @override
  String get modelNotInstalled => '未ダウンロード';

  @override
  String modelDownloading(int percent) {
    return 'ダウンロード中… $percent%';
  }

  @override
  String get modelErrorWifi => 'Wi-Fiに接続してダウンロードするか、「Wi-Fiのみ」をオフにしてください。';

  @override
  String get modelErrorFailed => 'ダウンロードに失敗しました。接続を確認して、もう一度お試しください。';

  @override
  String get modelErrorDevice => 'この端末ではオフライン分析パックを実行できません。ルールベース採点で解答を添削します。';

  @override
  String get usingRules => 'パックの準備ができるまでは、ルールベース採点で解答を添削します。';

  @override
  String get coachedTasks => '添削済みタスク';

  @override
  String get recurringBlockers => '繰り返し見られる弱点';

  @override
  String get noBlockers => 'まだ弱点は見つかっていません。';

  @override
  String get recentFeedback => '最近のフィードバック';

  @override
  String get noFeedback => 'ライティングかスピーキングのタスクを提出すると、最初のフィードバックが届きます。';

  @override
  String get downloadModel => 'パックをダウンロード';

  @override
  String get welcomeTitle => 'あなたのTOEFLレベルを知ろう';

  @override
  String get welcomeBody => 'レベルテストは1回だけ。4技能を測定し、試験日まで使えるあなた専用のプログラムを作ります。';

  @override
  String get yourName => '名前（ファーストネーム）';

  @override
  String get diagnosticCardBody =>
      '2026年版TOEFL iBTの形式で、リーディング、リスニング、ライティング、スピーキング。';

  @override
  String partOf(int current, int total) {
    return 'パート $current / $total';
  }

  @override
  String get diagnosticSaving => 'スタート時のレベルを計算しています…';

  @override
  String get baselineTitle => 'スタート時のレベル';

  @override
  String get diagnosticComplete => 'レベルテスト完了';

  @override
  String get priorityBlocker => '最優先の弱点';

  @override
  String get startingLevels => 'アダプティブ練習の開始レベルを設定しました。';

  @override
  String get statsTitle => '進捗';

  @override
  String get scoreEvolution => 'スコアの推移';

  @override
  String get last30Days => '過去30日間';

  @override
  String get notEnoughData => '何回か学習すると、グラフが表示されます。';

  @override
  String get skillMastery => '技能の習熟度';

  @override
  String get recentSessions => '最近の学習';

  @override
  String get showMore => 'もっと見る';

  @override
  String get noSessions => 'まだ学習記録がありません。';

  @override
  String get today => '今日';

  @override
  String get yesterday => '昨日';

  @override
  String targetBand(String band) {
    return '目標 $band';
  }

  @override
  String chartSemantics(String band) {
    return '過去30日間の総合バンドスコア、最新は$band';
  }

  @override
  String get settingsTitle => '設定';

  @override
  String get offlineCoach => 'オフライン分析パック';

  @override
  String get packStandardHint => '最も詳しいフィードバック。RAM 8 GB以上の端末向けです。';

  @override
  String get packCompactHint => 'メモリが少ない端末向けの軽量パックです。';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'Wi-Fi接続時のみダウンロード';

  @override
  String get verifyModel => '確認';

  @override
  String get removeModel => '削除';

  @override
  String get removeModelConfirm => 'この端末からパックを削除しますか？後でもう一度ダウンロードできます。';

  @override
  String get preferences => '環境設定';

  @override
  String get language => '言語';

  @override
  String get languageSystem => 'システムの設定';

  @override
  String get displayName => '名前';

  @override
  String get reminderTime => '毎日の学習リマインダー';

  @override
  String get explanationsInEnglish => '解説を英語で表示';

  @override
  String get explanationsInEnglishHint =>
      'ヒント、解説、コーチのフィードバックを、表示言語ではなく英語で表示します。試験問題は常に英語です。';

  @override
  String get ruleFallback => 'ルールによる予備採点';

  @override
  String get ruleFallbackHint => 'モデルを使用できないとき、評価基準で解答を添削します。';

  @override
  String get about => 'このアプリについて';

  @override
  String versionLabel(String version) {
    return 'バージョン $version';
  }

  @override
  String get trademark =>
      'TOEFLおよびTOEFL iBTはETSの登録商標です。TOEFL MASTERは独立した教育アプリであり、ETSによる推奨や承認を受けたものではありません。';

  @override
  String get estimateDisclaimer => 'スコアは学習用の推定値であり、TOEFLの公式スコアではありません。';

  @override
  String get retakeDiagnostic => 'レベルテストを受け直す';

  @override
  String get resetProgress => '進捗をリセット';

  @override
  String get resetConfirm => 'すべての学習記録、レベル、プログラムを削除しますか？';

  @override
  String get resetAction => 'リセット';

  @override
  String moduleLabel(int module) {
    return 'モジュール $module';
  }

  @override
  String get adaptiveEasier => 'アダプティブ：易しめ';

  @override
  String get adaptiveHarder => 'アダプティブ：難しめ';

  @override
  String get adaptiveSame => 'アダプティブ：同じレベル';

  @override
  String moduleComplete(int module) {
    return 'モジュール $module 完了';
  }

  @override
  String get module2Intro => 'モジュール2は、モジュール1の結果に合わせて難易度が変わります。';

  @override
  String get sectionComplete => 'セクション完了';

  @override
  String sectionBand(String skill) {
    return '$skillセクション';
  }

  @override
  String get showTable => 'データ表を表示';

  @override
  String get showChart => 'グラフを表示';

  @override
  String get progressHeader => '進捗';

  @override
  String get modelChoiceLabel => 'パックのバージョン';

  @override
  String get nameNotSet => '未設定';

  @override
  String get actionSave => '保存';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'TOEFL iBTのためのあなた専用コーチ';

  @override
  String get loginTitle => 'ようこそ';

  @override
  String get loginBody =>
      'Googleアカウントでログインして始めましょう。進捗とプランは安全に保存され、どの端末でも引き継がれます。';

  @override
  String get loginBenefitSync => '進捗を保存し、端末間で同期';

  @override
  String get loginBenefitPlan => '試験日まで、あなた専用のプログラム';

  @override
  String get loginBenefitAlerts => '新しい練習問題やレッスンが届いたらすぐにお知らせ';

  @override
  String get loginOffline =>
      'インターネットに接続されていません。ログインにはインターネットが必要です。ログイン後はオフラインでも使えます。';

  @override
  String get sessionExpired =>
      'セッションの有効期限が切れました。もう一度ログインしてください。この端末の進捗は保持されます。';

  @override
  String get accountHeader => 'アカウントと同期';

  @override
  String get signInGoogle => 'Googleで続ける';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'ログインできませんでした：$reason';
  }

  @override
  String get syncNow => '今すぐ同期';

  @override
  String syncLast(String time) {
    return '前回の同期：$time';
  }

  @override
  String get syncNever => 'まだ同期されていません';

  @override
  String get syncRunning => '同期中…';

  @override
  String get syncOffline => 'オフラインです。学習内容はこの端末に保存され、後で同期されます。';

  @override
  String get syncFailed => '同期できませんでした。自動的に再試行します。';

  @override
  String get signOut => 'ログアウト';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の結果がまだサーバーに送信されていません。今ログアウトすると、この端末から削除されます。',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'ログアウトする';

  @override
  String get deleteAccount => 'アカウントを削除';

  @override
  String get deleteAccountConfirm => 'アカウントと、サーバー上のすべての進捗を削除しますか？この操作は取り消せません。';

  @override
  String get deleteAccountFailed => 'アカウントを削除できませんでした。接続を確認して、もう一度お試しください。';

  @override
  String get resetNeedsNetwork => 'アカウントの進捗をリセットするには、インターネットに接続してください。';

  @override
  String get notificationsTitle => 'お知らせ';

  @override
  String get notificationsEmpty => 'お知らせはまだありません。新しいレッスンや練習問題はここに表示されます。';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'お知らせ、未読$count件',
      zero: 'お知らせ',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => '開く';

  @override
  String get newContentTitle => '新しいコンテンツがあります';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新しいコンテンツが$count件届きました。',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'レッスン';

  @override
  String get coursesEmpty => 'レッスンはまだありません。オンラインのときに自動でダウンロードされます。';

  @override
  String get coursesEntry => 'レッスンと学習法';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のレッスン、オフラインで読めます',
      zero: 'オンライン時にダウンロード',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => '明確な立場';

  @override
  String get fbClearPositionBody => '早い段階で立場を示しているので、投稿の流れがわかりやすくなっています。';

  @override
  String get fbJoinDiscussionTitle => '議論に参加できています';

  @override
  String get fbJoinDiscussionBody => 'クラスメートの投稿に触れることで、本当の対話に参加していることが伝わります。';

  @override
  String get fbConcreteSupportTitle => '具体的な裏づけ';

  @override
  String get fbConcreteSupportBody => '例や詳細のおかげで、主張に説得力があります。';

  @override
  String get fbEveryPointCoveredTitle => 'すべての項目に対応';

  @override
  String get fbEveryPointCoveredBody => 'タスクで求められていることに、メールですべて答えています。';

  @override
  String get fbPoliteRequestsTitle => '丁寧な依頼';

  @override
  String get fbPoliteRequestsBody => '「Could you…」のような表現で、読み手にふさわしいトーンを保てています。';

  @override
  String get fbLinkedIdeasTitle => 'つながりのある構成';

  @override
  String get fbLinkedIdeasBody => 'さまざまなつなぎの言葉を使って文をつないでいます。';

  @override
  String get fbWellDevelopedTitle => 'しっかり展開できています';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words語',
    );
    return '$_temp0で、このタスクの最低語数を超えています。';
  }

  @override
  String get fbCompletedTaskTitle => 'タスクを完了しました';

  @override
  String get fbCompletedTaskBody =>
      '時間のプレッシャーの中で最後まで書き切ることが第一歩です。次はもっと力強くしましょう。';

  @override
  String get fbCoverBulletsTitle => 'すべての項目に触れる';

  @override
  String get fbCoverBulletsBody =>
      '採点者は、メールが求められた3つのことをすべて行っているかを確認します。それぞれに少なくとも1文を割きましょう。';

  @override
  String get fbOpenGreetingTitle => 'あいさつで始める';

  @override
  String get fbOpenGreetingBody => '「Dear…」や「Hi…」で始め、読み手の名前か役職を続けましょう。';

  @override
  String get fbCloseEmailTitle => 'メールをきちんと締めくくる';

  @override
  String get fbCloseEmailBody =>
      '「Thank you for your help. Best regards,」のような一文と、自分の名前で終えましょう。';

  @override
  String get fbOpinionFirstTitle => 'まず意見を述べる';

  @override
  String get fbOpinionFirstBody => '教授の質問に答える1文から始めましょう。例：「I believe…」。';

  @override
  String get fbAddExampleTitle => '具体例を加える';

  @override
  String get fbAddExampleBody => '「For example」で始まる具体的な例で、主な理由を裏づけましょう。';

  @override
  String get fbRespondClassmateTitle => 'クラスメートに応答する';

  @override
  String fbRespondClassmateBody(String name) {
    return '$nameさんの意見に触れてから、賛成するか、なぜ違う見方をするのかを説明しましょう。';
  }

  @override
  String get fbDevelopAnswerTitle => '解答を展開する';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words語',
    );
    return '少なくとも$_temp0を目指しましょう：理由を加え、それがなぜ大切かを説明します。';
  }

  @override
  String get fbVaryTransitionsTitle => 'つなぎの言葉に変化をつける';

  @override
  String fbVaryTransitionsBody(String word) {
    return '「$word」を繰り返しています。「In addition」「Consequently」「As a result」と使い分けましょう。';
  }

  @override
  String get fbCapitalizationTitle => '大文字を確認する';

  @override
  String get fbCapitalizationBody => '文の最初は大文字にし、「I」は常に大文字で書きましょう。';

  @override
  String get fbBroadenVocabularyTitle => '語彙を広げる';

  @override
  String get fbBroadenVocabularyBody => '同じ単語が何度も出てきます。類義語を使って語彙の幅を示しましょう。';

  @override
  String get fbConversationalPaceTitle => '会話らしいペース';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm語',
    );
    return '1分あたり約$_temp0：自然で聞き取りやすいペースです。';
  }

  @override
  String get fbPersonalExamplesTitle => '自分の例';

  @override
  String get fbPersonalExamplesBody => '面接の意図どおり、自分の経験で解答を裏づけています。';

  @override
  String get fbClearOpinionsTitle => '明確な意見';

  @override
  String get fbClearOpinionsBody => '意見を求められたとき、説明の前にまずはっきり述べています。';

  @override
  String get fbFewHesitationsTitle => '言いよどみが少ない';

  @override
  String get fbFewHesitationsBody => '「um」のような言葉はまれで、意味の妨げになっていません。';

  @override
  String get fbAnsweredEveryTitle => 'すべての質問に答えました';

  @override
  String get fbAnsweredEveryBody =>
      '時間のプレッシャーの中で会話を続けることが核となる力です。毎日、声に出して練習を続けましょう。';

  @override
  String get fbUseFullTimeTitle => '45秒をフルに使う';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds秒',
    );
    return '1問あたり約$_temp0話しました。各解答に理由と例を加えましょう。';
  }

  @override
  String get fbBuildFluencyTitle => '流暢さを高める';

  @override
  String get fbBuildFluencyBody =>
      '話すペースが遅めでした。「The main reason is…」のような話し出しを、自然に口から出るまで練習しましょう。';

  @override
  String get fbReduceFillersTitle => 'つなぎ言葉を減らす';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回',
    );
    return 'つなぎ言葉が$_temp0ありました。「um」よりも短い沈黙のほうが自信があるように聞こえます。';
  }

  @override
  String get fbGiveExamplesTitle => '例を挙げる';

  @override
  String get fbGiveExamplesBody => '最初の質問はあなたの経験についてです：それぞれ具体的な場面を1つ説明しましょう。';

  @override
  String get fbLinkIdeasTitle => '考えをつなげる';

  @override
  String get fbLinkIdeasBody =>
      '文と文の間に「because」「for example」「on the other hand」などのつなぎの言葉を使いましょう。';

  @override
  String get fbFirstAttemptTitle => '最初の挑戦';

  @override
  String get fbFirstAttemptBody =>
      '今回は評価できる内容がほとんどありませんでした。もう一度、できるだけたくさん書くか話してみましょう。';

  @override
  String get fbFullAnswerTitle => '最後まで答える';

  @override
  String get fbFullAnswerBody => '空欄やとても短い解答は0点になります。まず質問に答える1文から始めましょう。';

  @override
  String get fbUseModelTitle => '模範解答を活用する';

  @override
  String get fbUseModelBody => '下の書き直しを声に出して読み、自分の言葉でもう一度タスクに取り組みましょう。';

  @override
  String get fbVaryStructureTitle => '文の構造に変化をつける';

  @override
  String get fbVaryStructureBody =>
      '短い文と、「although」「which」「because」を使った長めの文を組み合わせましょう。';

  @override
  String get fbPreciseWordsTitle => 'より的確な言葉を使う';

  @override
  String get fbPreciseWordsBody =>
      '「good」や「things」のような漠然とした言葉を、的確な語彙に置き換えましょう。';

  @override
  String get criterionElaboration => '内容の展開';

  @override
  String get criterionLanguageRange => '表現の幅';

  @override
  String get criterionAccuracy => '正確さ';

  @override
  String get criterionSocialConventions => '社会的慣習';

  @override
  String get criterionPaceFluency => 'ペースと流暢さ';

  @override
  String get analysisTitle => '解答の分析';

  @override
  String get analysisStepPrepare => '解答を準備しています';

  @override
  String get analysisStepSend => '解答を送信しています';

  @override
  String get analysisStepAnalyse => '文法と構成を確認しています';

  @override
  String get analysisStepAnalyseDevice => 'この端末で文法と構成を確認しています';

  @override
  String get analysisStepPlan => 'プログラムを更新しています';

  @override
  String get analysisStepSave => '結果を保存しています';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: 'あなたの前に$ahead件の解答が待っています。',
      zero: '次はあなたの解答の番です。',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork => '接続されていません。オンラインに戻るとすぐに分析が始まります。';

  @override
  String get analysisFailedBody => '分析を完了できませんでした。もう一度試すか、即時の推定スコアを使ってください。';

  @override
  String get analysisCancelled => '分析を中止しました。この解答は保存されていません。';

  @override
  String get analysisReadyTitle => 'フィードバックが届きました';

  @override
  String analysisReadyBody(String task) {
    return '$task：スコアと添削を確認しましょう。';
  }

  @override
  String get analysisCancelTitle => 'この分析を中止しますか？';

  @override
  String get analysisCancelBody => 'この解答は採点されず、履歴にも保存されません。';

  @override
  String get analysisKeep => '分析を続ける';

  @override
  String get analysisCancel => '分析を中止';

  @override
  String get analysisUseEstimate => '即時の推定スコアを使う';

  @override
  String get analysisOpenFeedback => 'フィードバックを見る';

  @override
  String get analysisBackground => 'バックグラウンドで続ける';

  @override
  String get analysisLimitReached =>
      '本日のサーバーでの分析回数を使い切りました。そのため、この解答はこの端末で採点されます。';

  @override
  String get analysisBackgroundHint =>
      'この画面を離れて練習を続けられます。フィードバックが届いたらすぐにお知らせします。';

  @override
  String get analysisNotFound => 'この分析はもう表示できません。';

  @override
  String get analysisStripWaiting => '分析は接続待ちです';

  @override
  String get analysingShort => '分析中…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の解答を分析しています',
      one: '解答を分析しています',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      'ライティングとスピーキングの解答の分析が終わると、総合推定スコアが表示されます。この画面を離れても大丈夫です。完了したらお知らせします。';

  @override
  String get sectionPendingBody =>
      '解答の分析が終わると、このセクションのスコアが表示されます。この画面を離れても大丈夫です。完了したらお知らせします。';

  @override
  String get engineBadge => '学習分析エンジン';

  @override
  String get engineNote =>
      'ライティングの解答とスピーキングの解答の文字起こしは当社のサーバーに送信され、学習分析エンジンが採点します。音声が送信されることはありません。接続がないときは、オフライン分析パックをダウンロード済みならパックが代わりに採点し、そうでなければオンラインに戻るまで分析を待ちます。';

  @override
  String get signingIn => 'ログインしています…';

  @override
  String get micStarting => 'マイクを準備しています…';

  @override
  String get sessionTitle => '今日のセッション';

  @override
  String sessionStart(String duration) {
    return '$durationのセッションを始める';
  }

  @override
  String get sessionAgain => 'もう1セッション';

  @override
  String get sessionSheetTitle => '使える時間はどれくらいですか？';

  @override
  String get sessionSheetHint => 'セッションは時間に合わせて調整されます。選んだ時間は次回も使われます。';

  @override
  String get sessionFlash => 'クイック';

  @override
  String get sessionStandard => 'スタンダード';

  @override
  String get sessionFull => 'フル';

  @override
  String get sessionFlashHint => '苦手分野の短い練習を2〜3問';

  @override
  String get sessionStandardHint => '今日の技能を1モジュールしっかり、そのあと手短に復習';

  @override
  String get sessionFullHint => '本番と同じ時間制限のモジュールと、ライティングかスピーキングの課題';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count問',
    );
    return '$_temp0 • 約$minutes分';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'プランの$day日目に基づく内容：$skill';
  }

  @override
  String get sessionDoneTitle => 'セッション完了';

  @override
  String get sessionXpPending => 'ライティングとスピーキングの解答のXPは、フィードバックの準備ができ次第加算されます。';

  @override
  String minutesShort(int minutes) {
    return '$minutes分';
  }

  @override
  String hoursShort(int hours) {
    return '$hours時間';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '試験まであと$days日',
      one: '試験は明日',
      zero: '今日が試験日',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => '集中モード';

  @override
  String get intensiveNote => '集中モード：本番と同じく、すべての練習に時間制限があります。';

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
    return 'レベル $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return 'レベル $levelまであと$xp XP';
  }

  @override
  String xpToTier(int xp, String tier) {
    return '$tierまであと$xp XP';
  }

  @override
  String get goalTitle => '今日の目標';

  @override
  String get goalReached => '今日の目標を達成';

  @override
  String goalProgress(int xp, int goal) {
    return '今日 $xp / $goal XP';
  }

  @override
  String get tierFoundations => '基礎';

  @override
  String get tierIntermediate => '中級';

  @override
  String get tierAdvanced => '上級';

  @override
  String get tierExpert => 'エキスパート';

  @override
  String get tierMastery => 'マスター';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier、習熟度 $index / 5';
  }

  @override
  String get badgeFirstSteps => 'はじめの一歩';

  @override
  String get badgeFirstStepsHint => '最初の練習を終えましょう。';

  @override
  String get badgeDiagnostic => 'スタート地点';

  @override
  String get badgeDiagnosticHint => 'レベルテストを受けましょう。';

  @override
  String get badgeAllSkills => 'オールラウンダー';

  @override
  String get badgeAllSkillsHint => '4技能それぞれを少なくとも1回練習しましょう。';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日連続',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日続けて学習しましょう。週に1日休んでも連続記録は途切れません。',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'パーフェクト';

  @override
  String get badgeFlawlessHint => '5点以上の練習で満点を取りましょう。';

  @override
  String get badgeCoached => 'コーチの講評10回';

  @override
  String get badgeCoachedHint => 'ライティングかスピーキングの解答を10回提出して、フィードバックを受けましょう。';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return '合計$xp XPを獲得しましょう。';
  }

  @override
  String get badgeAdvanced => '上級に到達';

  @override
  String get badgeAdvancedHint => 'いずれかの技能で「上級」に到達しましょう。';

  @override
  String get badgeMastery => '完全マスター';

  @override
  String get badgeMasteryHint => 'いずれかの技能で「マスター」に到達しましょう。';

  @override
  String badgeBand(String band) {
    return 'バンド $band';
  }

  @override
  String badgeBandHint(String band) {
    return '総合推定スコア $band に到達しましょう。';
  }

  @override
  String get badgeGoal => '安定した1週間';

  @override
  String get badgeGoalHint => '1日の目標を合計7日達成しましょう。';

  @override
  String get badgeEarned => '獲得済み';

  @override
  String get badgeLocked => '未獲得';

  @override
  String get badgesTitle => 'バッジ';

  @override
  String badgesCount(int count, int total) {
    return '$count / $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'レベル $level に到達';
  }

  @override
  String get rewardLevelBody => 'コツコツ続けた成果です。難しい練習ほど多くのXPがもらえます。';

  @override
  String rewardTierTitle(String tier) {
    return '$tierに到達';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill：習熟度が1段階上がりました。';
  }

  @override
  String rewardGoalBody(int xp) {
    return '今日は$xp XP。明日も続けて、連続記録をのばしましょう。';
  }

  @override
  String get rewardAlso => '同時に獲得';

  @override
  String get studyHeader => '学習';

  @override
  String get examDate => '試験日';

  @override
  String get sessionLengthSetting => '通常のセッションの長さ';

  @override
  String reminderHint(String time) {
    return 'まだ学習していない日の$timeに通知します。';
  }

  @override
  String get reminderAt => 'リマインダーの時刻';

  @override
  String get soundHeader => 'サウンド';

  @override
  String get soundEffects => '効果音';

  @override
  String get soundEffectsHint => '正解、モジュール完了、レベルアップのときに控えめな音が鳴ります。';

  @override
  String get studyMusic => '集中用BGM';

  @override
  String get studyMusicHint =>
      '練習中に軽いローファイ音楽を流します。リスニング音声の再生中と、話している間は一時停止します。';

  @override
  String get reminderChannel => '学習リマインダー';

  @override
  String get reminderChannelHint => '選んだ時刻に1日1回お知らせします。';

  @override
  String get reminderTitle => '今日のTOEFLセッションの準備ができました';

  @override
  String reminderBody(String duration) {
    return '今日$durationのセッションで、着実に前進しましょう。';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日連続の記録を続けましょう。短いセッションで十分です。',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '試験まであと$days日。今日のセッションの準備ができています。',
      one: '試験は明日です。今日のセッションの準備ができています。',
      zero: '今日は試験日です。軽い復習で十分です。がんばってください！',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'おかえりなさい';

  @override
  String get diagnosticResumeBody =>
      'レベルテストは一時停止中です。回答は保存されているので、中断したところから再開できます。';

  @override
  String diagnosticProgress(int done, int total) {
    return '完了した練習：$done / $total';
  }

  @override
  String get diagnosticResume => 'テストを再開';

  @override
  String get levelTestTitle => 'レベルテスト';

  @override
  String get levelTestStart => 'テストを始める';

  @override
  String minutesAbout(int minutes) {
    return '約$minutes分';
  }

  @override
  String get welcomeWhyLevel => '4技能それぞれのレベル';

  @override
  String get welcomeWhyProgram => '試験日に合わせて組まれる学習プログラム';

  @override
  String get welcomeWhyUnique => 'あなたのためだけに出題されるテスト：同じものは2つとありません';

  @override
  String get diagnosticPauseTitle => 'テストを一時停止しますか？';

  @override
  String get diagnosticPauseBody => '回答は保存されています。この練習から、同じ問題で再開します。';

  @override
  String get diagnosticPauseStay => '続ける';

  @override
  String get diagnosticPauseLeave => '一時停止';

  @override
  String get buildMyProgram => 'プログラムを作成';

  @override
  String get programFollowsAnalyses =>
      'ライティングとスピーキングの回答はまだ分析中です。結果が出しだい、プログラムに反映されます。';

  @override
  String get goalDateTitle => '試験日はいつですか？';

  @override
  String get goalDateBody =>
      'プログラムはその日までカウントダウンします。まずは解き方を身につけ、最後の数週間は本番形式の模試を行います。';

  @override
  String get goalDatePick => '日付を選ぶ';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$monthsか月後',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'まだ決まっていない';

  @override
  String get goalNoDateHint => 'プログラムは1週間ずつ進みます。申し込みが済んだら日付を追加してください。';

  @override
  String get goalTargetTitle => '目標スコアは？';

  @override
  String get goalTargetBody => '大学や勤務先が求めるスコアを確認して、そのバンドを選んでください。';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return '約 $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return '現在のレベル：$band';
  }

  @override
  String get goalTimeTitle => '1日にどれくらい学習しますか？';

  @override
  String get goalTimeBody => '毎日続けられる時間を選んでください。セッションの前にいつでも変更できます。';

  @override
  String get programCreate => 'この内容で作成';

  @override
  String get programUpdate => 'プログラムを更新';

  @override
  String get programBuildingResults => '結果を読み込んでいます…';

  @override
  String get programBuildingWeeks => '各週の計画を立てています…';

  @override
  String get programBuildingReady => 'プログラムが完成しました';

  @override
  String get programTitle => 'マイプログラム';

  @override
  String get programEdit => '目標を変更';

  @override
  String get programThisWeek => '今週';

  @override
  String programWeekOf(int week, int total) {
    return '第$week週 / 全$total週';
  }

  @override
  String programFocus(String skill) {
    return '今週の重点：$skill';
  }

  @override
  String get programUpcoming => '今後の予定';

  @override
  String get programCountdown => '試験までの日数';

  @override
  String programExamOn(String date) {
    return '試験日：$date';
  }

  @override
  String get programOpenTitle => '1週間ずつ進むプログラム';

  @override
  String get programOpenBody => '試験日を追加すると、その日までカウントダウンします。';

  @override
  String get programTodayBand => '現在';

  @override
  String get programGoalBand => '目標';

  @override
  String programPace(String time) {
    return '1日$time。毎回のセッションはその日の計画に沿って進みます。';
  }

  @override
  String get programAmbitious =>
      '残り時間を考えると、意欲的な目標です。安定したペースを保つか、可能なら試験日を延ばしましょう。';

  @override
  String get programReached => 'すでに目標レベルに達しています。プログラムでそのレベルを保ちつつ、余裕を作っていきます。';

  @override
  String get phaseFoundations => '基礎固め';

  @override
  String get phaseStrengthening => '実力強化';

  @override
  String get phaseSimulation => '模試';

  @override
  String get phaseFinalStretch => '直前期';

  @override
  String get phaseFoundationsHint => '苦手な技能を中心に、短いガイド付き練習で解き方を身につけます。';

  @override
  String get phaseStrengtheningHint => 'より長い練習と時間制限セクションで、間違いを振り返ります。';

  @override
  String get phaseSimulationHint => '本番と同じ条件：時間制限セクションと、毎週1回のフル模試。';

  @override
  String get phaseFinalStretchHint => '軽めの練習を規則正しく続けて、万全の状態で本番に臨みます。';

  @override
  String get homeWeekDone => '今週の計画を達成しました';

  @override
  String get myGoal => '目標';
}
