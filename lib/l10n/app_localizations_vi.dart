// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'Trang chủ';

  @override
  String get navPractice => 'Luyện tập';

  @override
  String get navCoach => 'Gia sư AI';

  @override
  String get navStats => 'Tiến độ';

  @override
  String get navSettings => 'Cài đặt';

  @override
  String get actionContinue => 'Tiếp tục';

  @override
  String get actionNext => 'Tiếp';

  @override
  String get actionPrevious => 'Trước';

  @override
  String get actionSubmit => 'Nộp bài';

  @override
  String get actionCancel => 'Hủy';

  @override
  String get actionRetry => 'Thử lại';

  @override
  String get actionStart => 'Bắt đầu';

  @override
  String get actionSkip => 'Bỏ qua';

  @override
  String get backToDashboard => 'Về trang chủ';

  @override
  String get pedagogicalEstimate => 'Ước tính tham khảo';

  @override
  String get notOfficial => 'Ước tính tham khảo • Không chính thức';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'Khoảng $score / 120 (thang 2026)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return 'Cấp độ $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'Cấp $level/5';
  }

  @override
  String get adaptive => 'Thích ứng';

  @override
  String get quitTitle => 'Thoát bài tập này?';

  @override
  String get quitBody => 'Câu trả lời của bạn sẽ không được lưu.';

  @override
  String get quitLeave => 'Thoát';

  @override
  String get quitStay => 'Ở lại';

  @override
  String get loadError => 'Không thể tải nội dung.';

  @override
  String get skillReading => 'Reading';

  @override
  String get skillListening => 'Listening';

  @override
  String get skillWriting => 'Writing';

  @override
  String get skillSpeaking => 'Speaking';

  @override
  String get taskDescCompleteTheWords =>
      'Điền các chữ cái còn thiếu của từ trong một đoạn văn.';

  @override
  String get taskDescReadDailyLife =>
      'Văn bản ngắn thường ngày: thông báo, tin nhắn, lịch trình.';

  @override
  String get taskDescReadAcademicPassage =>
      'Một bài đọc học thuật khoảng 200 từ, 5 câu hỏi.';

  @override
  String get taskDescListenChooseResponse =>
      'Nghe một câu và chọn câu đáp phù hợp nhất.';

  @override
  String get taskDescListenConversation =>
      'Một đoạn hội thoại ngắn, 2 câu hỏi.';

  @override
  String get taskDescListenAnnouncement =>
      'Một thông báo trong trường hoặc lớp học, 2 câu hỏi.';

  @override
  String get taskDescListenAcademicTalk => 'Một bài giảng ngắn, 4 câu hỏi.';

  @override
  String get taskDescBuildSentence =>
      'Sắp xếp các từ để tạo thành câu đáp đúng.';

  @override
  String get taskDescWriteEmail => 'Viết một email trong 7 phút.';

  @override
  String get taskDescAcademicDiscussion =>
      'Tham gia thảo luận trên lớp trong 10 phút.';

  @override
  String get taskDescListenAndRepeat => 'Lặp lại 7 câu đúng như bạn nghe.';

  @override
  String get taskDescTakeInterview =>
      'Trả lời 4 câu hỏi phỏng vấn, mỗi câu 45 giây.';

  @override
  String get blockerTimeManagement => 'Quản lý thời gian';

  @override
  String get blockerFluency => 'Độ trôi chảy';

  @override
  String get blockerArgumentation => 'Lập luận';

  @override
  String get blockerOrganization => 'Bố cục';

  @override
  String get blockerVocabulary => 'Từ vựng';

  @override
  String get blockerGrammar => 'Ngữ pháp';

  @override
  String get blockerDetailComprehension => 'Hiểu chi tiết';

  @override
  String get blockerInference => 'Suy luận';

  @override
  String get blockerSocialConventions => 'Giọng điệu và quy ước';

  @override
  String get blockerIntelligibility => 'Độ rõ ràng khi nói';

  @override
  String get blockerTipTimeManagement =>
      'Bạn thường hết giờ hoặc làm vội ở cuối. Hãy luyện với đồng hồ bấm giờ và bỏ qua câu đang làm bạn bị kẹt.';

  @override
  String get blockerTipFluency =>
      'Ngập ngừng và từ đệm khiến câu trả lời của bạn bị ngắn. Hãy luyện nói liên tục trong suốt thời gian cho phép.';

  @override
  String get blockerTipArgumentation =>
      'Nêu rõ quan điểm, rồi củng cố bằng một lý do và một ví dụ cụ thể.';

  @override
  String get blockerTipOrganization =>
      'Nối các ý bằng từ nối và giữ một ý chính trong mỗi câu.';

  @override
  String get blockerTipVocabulary =>
      'Từ lạ cản trở việc hiểu bài. Hãy học từ trong ngữ cảnh và dùng lại từ đồng nghĩa.';

  @override
  String get blockerTipGrammar =>
      'Lỗi ngữ pháp làm giảm độ chính xác. Kiểm tra dạng động từ, sự hòa hợp và trật tự từ.';

  @override
  String get blockerTipDetailComprehension =>
      'Bạn bỏ sót các chi tiết cụ thể. Hãy tìm đúng câu chứa đáp án trước khi chọn.';

  @override
  String get blockerTipInference =>
      'Ý ngầm khiến bạn bối rối. Hãy tự hỏi người nói đang gợi ý điều gì, không chỉ điều họ nói ra.';

  @override
  String get blockerTipSocialConventions =>
      'Điều chỉnh giọng điệu theo người đọc: lời chào, lời đề nghị lịch sự và lời kết.';

  @override
  String get blockerTipIntelligibility =>
      'Một số từ không được nhận diện. Hãy nói rõ ràng và giữ nhịp độ đều.';

  @override
  String get focusTargetedDrill => 'Luyện tập trọng tâm';

  @override
  String get focusGuidedPractice => 'Luyện tập có hướng dẫn';

  @override
  String get focusCoachTask => 'Bài được gia sư chấm';

  @override
  String get focusTimedSection => 'Phần thi tính giờ';

  @override
  String get focusReview => 'Ôn tập hằng tuần';

  @override
  String hello(String name) {
    return 'Xin chào, $name';
  }

  @override
  String get helloNoName => 'Xin chào';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Học liên tục $count ngày',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'Điểm kép ước tính';

  @override
  String get noScoreYet => 'Làm bài kiểm tra trình độ để có ước tính đầu tiên.';

  @override
  String get notAssessed => 'Chưa đánh giá';

  @override
  String get markDayDone => 'Đánh dấu đã xong';

  @override
  String get practiceTitle => 'Luyện kỹ năng';

  @override
  String get practiceForYou => 'Gợi ý cho bạn';

  @override
  String get modeGuided => 'Luyện có hướng dẫn';

  @override
  String get modeTimed => 'Phần thi tính giờ';

  @override
  String get guidedHelp =>
      'Gợi ý, lời thoại và giải thích sau mỗi câu trả lời.';

  @override
  String get timedHelp =>
      'Thời gian chính thức. Reading và Listening thay đổi độ khó giữa Module 1 và Module 2.';

  @override
  String startSection(String skill) {
    return 'Bắt đầu phần $skill';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'Khoảng $minutes phút • $items bài';
  }

  @override
  String get coachBadge => 'Gia sư AI';

  @override
  String questionOf(int current, int total) {
    return 'Câu $current/$total';
  }

  @override
  String get showHint => 'Xem gợi ý';

  @override
  String get hint => 'Gợi ý';

  @override
  String get answerCorrect => 'Chính xác';

  @override
  String get answerIncorrect => 'Chưa đúng';

  @override
  String get explanation => 'Giải thích';

  @override
  String blockerLabel(String blocker) {
    return 'Điểm yếu: $blocker';
  }

  @override
  String get checkAnswer => 'Kiểm tra';

  @override
  String get seeResults => 'Xem kết quả';

  @override
  String get timeLeft => 'Thời gian còn lại';

  @override
  String get completeWordsInstruction =>
      'Điền các chữ cái còn thiếu để hoàn thành đoạn văn.';

  @override
  String gapSemantics(String start) {
    return 'Chữ cái còn thiếu sau $start';
  }

  @override
  String get playAudio => 'Phát';

  @override
  String get pauseAudio => 'Tạm dừng';

  @override
  String get replayAudio => 'Nghe lại';

  @override
  String get listenOnce => 'Chế độ tính giờ: bạn chỉ được nghe một lần.';

  @override
  String speedLabel(String value) {
    return 'Tốc độ ${value}x';
  }

  @override
  String get viewTranscript => 'Xem lời thoại (chế độ hướng dẫn)';

  @override
  String get hideTranscript => 'Ẩn lời thoại';

  @override
  String get listenFirst => 'Hãy nghe đoạn âm thanh rồi trả lời các câu hỏi.';

  @override
  String get nowPlaying => 'Đang phát…';

  @override
  String get audioDone => 'Đã phát xong';

  @override
  String get ttsUnavailable =>
      'Không phát được âm thanh. Hãy kiểm tra công cụ chuyển văn bản thành giọng nói trong phần cài đặt điện thoại.';

  @override
  String get buildSentenceInstruction =>
      'Chạm vào các từ theo thứ tự để hoàn thành câu đáp. Có một từ bị thừa.';

  @override
  String get clearAnswer => 'Xóa';

  @override
  String itemOf(int current, int total) {
    return 'Câu $current/$total';
  }

  @override
  String get yourAnswer => 'Câu trả lời của bạn';

  @override
  String get correctAnswer => 'Đáp án đúng';

  @override
  String get noAnswer => 'Chưa trả lời';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count từ',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words từ';
  }

  @override
  String get draftSaved => 'Đã lưu bản nháp trên điện thoại';

  @override
  String get submitToCoach => 'Gửi cho Gia sư AI chấm';

  @override
  String get emailTo => 'Đến';

  @override
  String get emailSubject => 'Tiêu đề';

  @override
  String get inYourEmail => 'Trong email, bạn cần:';

  @override
  String get writeHere => 'Bắt đầu viết…';

  @override
  String get professorQuestion => 'Câu hỏi của giảng viên';

  @override
  String get classmates => 'Bạn cùng lớp';

  @override
  String get submitEmptyTitle => 'Nộp câu trả lời ngắn?';

  @override
  String get submitEmptyBody =>
      'Câu trả lời của bạn ngắn hơn độ dài gợi ý. Câu trả lời ngắn sẽ bị điểm thấp hơn.';

  @override
  String get repeatInstruction =>
      'Nghe từng câu, rồi lặp lại đúng như bạn đã nghe.';

  @override
  String sentenceOf(int current, int total) {
    return 'Câu $current/$total';
  }

  @override
  String get listenNow => 'Hãy nghe…';

  @override
  String get recordingTapToFinish => 'Đang ghi âm… Chạm để kết thúc';

  @override
  String get sttReady => 'Nhận dạng giọng nói ngoại tuyến đã sẵn sàng';

  @override
  String get sttUnavailable =>
      'Không dùng được nhận dạng giọng nói. Hãy cho phép dùng micrô và cài gói giọng nói tiếng Anh ngoại tuyến.';

  @override
  String get weHeard => 'Chúng tôi nghe được';

  @override
  String get missingWords => 'Từ bị thiếu';

  @override
  String get nothingHeard => 'Không nhận dạng được gì.';

  @override
  String get interviewInstruction =>
      'Trả lời mỗi câu hỏi đầy đủ nhất có thể. Bạn có 45 giây cho mỗi câu.';

  @override
  String get getReady => 'Chuẩn bị…';

  @override
  String repeatScore(String score) {
    return 'Điểm $score / 5';
  }

  @override
  String get modelAnswer => 'Bài trả lời mẫu';

  @override
  String get resultsTitle => 'Kết quả';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'Band ước tính';

  @override
  String levelUp(int level) {
    return 'Lên cấp: các bài tiếp theo ở cấp độ $level.';
  }

  @override
  String levelDown(int level) {
    return 'Điều chỉnh về cấp độ $level để củng cố.';
  }

  @override
  String levelSame(int level) {
    return 'Giữ nguyên cấp độ $level.';
  }

  @override
  String get reviewAnswers => 'Xem lại câu trả lời';

  @override
  String get practiseAgain => 'Luyện lại';

  @override
  String get allCorrect => 'Tất cả câu trả lời đều đúng.';

  @override
  String get feedbackTitle => 'Nhận xét của Gia sư AI';

  @override
  String get onDeviceBadge => 'Gói phân tích ngoại tuyến';

  @override
  String get rulesBadge => 'Thang chấm theo quy tắc';

  @override
  String taskScore(String score) {
    return 'Điểm bài $score / 5';
  }

  @override
  String get whatWentWell => 'Điểm bạn làm tốt';

  @override
  String get priorityImprovements => 'Cần cải thiện trước tiên';

  @override
  String get modelReformulation => 'Bài viết lại mẫu';

  @override
  String get copy => 'Sao chép';

  @override
  String get copied => 'Đã sao chép';

  @override
  String get addToPlan => 'Thêm vào lộ trình của tôi';

  @override
  String get addedToPlan =>
      'Lộ trình của bạn giờ tập trung vào các ưu tiên này.';

  @override
  String get feedbackLanguageNote =>
      'Bài trả lời mẫu vẫn bằng tiếng Anh, ngôn ngữ của bài thi.';

  @override
  String get coachTitle => 'Gia sư AI';

  @override
  String get coachIntro =>
      'Chấm Writing và Speaking theo tiêu chí TOEFL: điểm mạnh, 2–3 ưu tiên và một bài trả lời mẫu.';

  @override
  String get modelReady => 'Đã tải về và sẵn sàng';

  @override
  String get modelNotInstalled => 'Chưa tải về';

  @override
  String modelDownloading(int percent) {
    return 'Đang tải… $percent%';
  }

  @override
  String get modelErrorWifi =>
      'Hãy kết nối Wi-Fi để tải về, hoặc tắt “Chỉ dùng Wi-Fi”.';

  @override
  String get modelErrorFailed =>
      'Tải về thất bại. Hãy kiểm tra kết nối rồi thử lại.';

  @override
  String get modelErrorDevice =>
      'Điện thoại này không chạy được gói phân tích ngoại tuyến. Thang chấm theo quy tắc sẽ chấm câu trả lời của bạn.';

  @override
  String get usingRules =>
      'Trong khi gói chưa sẵn sàng, thang chấm theo quy tắc sẽ chấm câu trả lời của bạn.';

  @override
  String get coachedTasks => 'Bài đã được chấm';

  @override
  String get recurringBlockers => 'Điểm yếu lặp lại của bạn';

  @override
  String get noBlockers => 'Chưa phát hiện điểm yếu nào.';

  @override
  String get recentFeedback => 'Nhận xét gần đây';

  @override
  String get noFeedback =>
      'Nộp một bài Writing hoặc Speaking để nhận nhận xét đầu tiên.';

  @override
  String get downloadModel => 'Tải gói về';

  @override
  String get welcomeTitle => 'Xác định trình độ TOEFL của bạn';

  @override
  String get welcomeBody =>
      'Chỉ cần làm bài kiểm tra trình độ một lần: bài này đo cả bốn kỹ năng và tạo lộ trình dành riêng cho bạn, đến tận ngày thi.';

  @override
  String get yourName => 'Tên của bạn';

  @override
  String get diagnosticCardBody =>
      'Reading, Listening, Writing và Speaking theo định dạng TOEFL iBT 2026.';

  @override
  String partOf(int current, int total) {
    return 'Phần $current/$total';
  }

  @override
  String get diagnosticSaving => 'Đang tính điểm khởi đầu của bạn…';

  @override
  String get baselineTitle => 'Điểm khởi đầu của bạn';

  @override
  String get diagnosticComplete => 'Đã hoàn thành bài kiểm tra trình độ';

  @override
  String get priorityBlocker => 'Điểm yếu cần ưu tiên';

  @override
  String get startingLevels =>
      'Đã thiết lập cấp độ khởi đầu cho phần luyện thích ứng.';

  @override
  String get statsTitle => 'Tiến độ';

  @override
  String get scoreEvolution => 'Diễn biến điểm số';

  @override
  String get last30Days => '30 ngày qua';

  @override
  String get notEnoughData => 'Hãy hoàn thành vài buổi học để xem biểu đồ.';

  @override
  String get skillMastery => 'Mức độ thành thạo';

  @override
  String get recentSessions => 'Buổi học gần đây';

  @override
  String get showMore => 'Xem thêm';

  @override
  String get noSessions => 'Chưa có buổi học nào.';

  @override
  String get today => 'Hôm nay';

  @override
  String get yesterday => 'Hôm qua';

  @override
  String targetBand(String band) {
    return 'Mục tiêu $band';
  }

  @override
  String chartSemantics(String band) {
    return 'Band tổng trong 30 ngày qua, gần nhất là $band';
  }

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get offlineCoach => 'Gói phân tích ngoại tuyến';

  @override
  String get packStandardHint =>
      'Nhận xét tốt nhất. Phù hợp với điện thoại có RAM từ 8 GB trở lên.';

  @override
  String get packCompactHint => 'Gói nhẹ hơn cho điện thoại ít bộ nhớ.';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'Chỉ tải qua Wi-Fi';

  @override
  String get verifyModel => 'Kiểm tra';

  @override
  String get removeModel => 'Gỡ bỏ';

  @override
  String get removeModelConfirm =>
      'Gỡ gói khỏi điện thoại này? Bạn có thể tải lại sau.';

  @override
  String get preferences => 'Tùy chọn';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get languageSystem => 'Theo hệ thống';

  @override
  String get displayName => 'Tên';

  @override
  String get reminderTime => 'Nhắc học hằng ngày';

  @override
  String get explanationsInEnglish => 'Giải thích bằng tiếng Anh';

  @override
  String get explanationsInEnglishHint =>
      'Hiển thị gợi ý, giải thích và nhận xét của gia sư bằng tiếng Anh thay vì ngôn ngữ giao diện. Bài thi luôn bằng tiếng Anh.';

  @override
  String get ruleFallback => 'Chấm dự phòng theo quy tắc';

  @override
  String get ruleFallbackHint =>
      'Chấm câu trả lời bằng thang chấm khi mô hình không khả dụng.';

  @override
  String get about => 'Giới thiệu';

  @override
  String versionLabel(String version) {
    return 'Phiên bản $version';
  }

  @override
  String get trademark =>
      'TOEFL và TOEFL iBT là nhãn hiệu đã đăng ký của ETS. TOEFL MASTER là ứng dụng giáo dục độc lập, không được ETS bảo trợ hay phê duyệt.';

  @override
  String get estimateDisclaimer =>
      'Điểm số là ước tính để tham khảo trong học tập, không phải điểm TOEFL chính thức.';

  @override
  String get retakeDiagnostic => 'Làm lại bài kiểm tra trình độ';

  @override
  String get resetProgress => 'Đặt lại tiến độ';

  @override
  String get resetConfirm => 'Xóa tất cả buổi học, cấp độ và lộ trình của bạn?';

  @override
  String get resetAction => 'Đặt lại';

  @override
  String moduleLabel(int module) {
    return 'Module $module';
  }

  @override
  String get adaptiveEasier => 'Thích ứng: Dễ hơn';

  @override
  String get adaptiveHarder => 'Thích ứng: Khó hơn';

  @override
  String get adaptiveSame => 'Thích ứng: Giữ cấp độ';

  @override
  String moduleComplete(int module) {
    return 'Đã xong Module $module';
  }

  @override
  String get module2Intro =>
      'Module 2 thay đổi theo kết quả của bạn ở Module 1.';

  @override
  String get sectionComplete => 'Đã hoàn thành phần thi';

  @override
  String sectionBand(String skill) {
    return 'Phần $skill';
  }

  @override
  String get showTable => 'Hiện bảng dữ liệu';

  @override
  String get showChart => 'Hiện biểu đồ';

  @override
  String get progressHeader => 'Tiến độ';

  @override
  String get modelChoiceLabel => 'Phiên bản gói';

  @override
  String get nameNotSet => 'Chưa đặt';

  @override
  String get actionSave => 'Lưu';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'Gia sư riêng của bạn cho kỳ thi TOEFL iBT';

  @override
  String get loginTitle => 'Chào mừng bạn';

  @override
  String get loginBody =>
      'Đăng nhập bằng tài khoản Google để bắt đầu. Tiến độ và kế hoạch của bạn luôn an toàn và đi cùng bạn trên mọi điện thoại.';

  @override
  String get loginBenefitSync =>
      'Tiến độ được lưu và đồng bộ giữa các điện thoại';

  @override
  String get loginBenefitPlan =>
      'Lộ trình dành riêng cho bạn, đến tận ngày thi';

  @override
  String get loginBenefitAlerts =>
      'Được báo ngay khi có bài tập và bài học mới';

  @override
  String get loginOffline =>
      'Không có kết nối Internet. Cần Internet để đăng nhập; sau đó ứng dụng vẫn hoạt động ngoại tuyến.';

  @override
  String get sessionExpired =>
      'Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại: tiến độ trên điện thoại này vẫn được giữ.';

  @override
  String get accountHeader => 'Tài khoản & Đồng bộ';

  @override
  String get signInGoogle => 'Tiếp tục với Google';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'Đăng nhập thất bại: $reason';
  }

  @override
  String get syncNow => 'Đồng bộ ngay';

  @override
  String syncLast(String time) {
    return 'Lần đồng bộ gần nhất: $time';
  }

  @override
  String get syncNever => 'Chưa đồng bộ';

  @override
  String get syncRunning => 'Đang đồng bộ…';

  @override
  String get syncOffline =>
      'Đang ngoại tuyến. Bài làm được lưu trên điện thoại này và sẽ đồng bộ sau.';

  @override
  String get syncFailed => 'Đồng bộ thất bại. Hệ thống sẽ tự thử lại.';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kết quả chưa được gửi lên máy chủ. Nếu đăng xuất bây giờ, chúng sẽ bị xóa khỏi điện thoại này.',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'Vẫn đăng xuất';

  @override
  String get deleteAccount => 'Xóa tài khoản của tôi';

  @override
  String get deleteAccountConfirm =>
      'Xóa tài khoản và toàn bộ tiến độ của bạn trên máy chủ? Không thể hoàn tác thao tác này.';

  @override
  String get deleteAccountFailed =>
      'Không thể xóa tài khoản. Hãy kiểm tra kết nối rồi thử lại.';

  @override
  String get resetNeedsNetwork =>
      'Hãy kết nối Internet để đặt lại tiến độ của tài khoản.';

  @override
  String get notificationsTitle => 'Thông báo';

  @override
  String get notificationsEmpty =>
      'Chưa có thông báo. Bài học và bài tập mới sẽ hiện ở đây.';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Thông báo, $count chưa đọc',
      zero: 'Thông báo',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'Mở';

  @override
  String get newContentTitle => 'Có nội dung mới';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nội dung mới đã sẵn sàng.',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'Bài học';

  @override
  String get coursesEmpty =>
      'Chưa có bài học. Bài học sẽ tự tải về khi bạn trực tuyến.';

  @override
  String get coursesEntry => 'Bài học & Phương pháp';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bài học, đọc được ngoại tuyến',
      zero: 'Tải về khi bạn trực tuyến',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'Quan điểm rõ ràng';

  @override
  String get fbClearPositionBody =>
      'Bạn nêu quan điểm ngay từ đầu nên bài đóng góp của bạn dễ theo dõi.';

  @override
  String get fbJoinDiscussionTitle => 'Bạn tham gia thảo luận';

  @override
  String get fbJoinDiscussionBody =>
      'Nhắc đến bài đăng của một bạn cùng lớp cho thấy bạn đang góp vào một cuộc trao đổi thực sự.';

  @override
  String get fbConcreteSupportTitle => 'Dẫn chứng cụ thể';

  @override
  String get fbConcreteSupportBody =>
      'Ví dụ hoặc chi tiết của bạn làm lập luận thêm thuyết phục.';

  @override
  String get fbEveryPointCoveredTitle => 'Đủ mọi ý';

  @override
  String get fbEveryPointCoveredBody =>
      'Email của bạn đáp ứng từng yêu cầu của đề bài.';

  @override
  String get fbPoliteRequestsTitle => 'Lời đề nghị lịch sự';

  @override
  String get fbPoliteRequestsBody =>
      'Các cụm như “Could you…” giữ giọng điệu phù hợp với người đọc.';

  @override
  String get fbLinkedIdeasTitle => 'Các ý được liên kết';

  @override
  String get fbLinkedIdeasBody =>
      'Bạn dùng nhiều từ chuyển ý khác nhau để nối các câu.';

  @override
  String get fbWellDevelopedTitle => 'Phát triển ý tốt';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words từ',
    );
    return 'Với $_temp0, bạn đã vượt mức tối thiểu của bài này.';
  }

  @override
  String get fbCompletedTaskTitle => 'Bạn đã hoàn thành bài';

  @override
  String get fbCompletedTaskBody =>
      'Viết được một câu trả lời đầy đủ khi bị áp lực thời gian là bước đầu tiên; giờ hãy làm nó vững hơn.';

  @override
  String get fbCoverBulletsTitle => 'Trả lời đủ từng ý';

  @override
  String get fbCoverBulletsBody =>
      'Giám khảo kiểm tra xem email có làm đủ ba việc được yêu cầu không. Hãy viết ít nhất một câu cho mỗi việc.';

  @override
  String get fbOpenGreetingTitle => 'Mở đầu bằng lời chào';

  @override
  String get fbOpenGreetingBody =>
      'Bắt đầu bằng “Dear…” hoặc “Hi…” kèm tên hoặc chức danh của người đọc.';

  @override
  String get fbCloseEmailTitle => 'Kết thúc email đúng cách';

  @override
  String get fbCloseEmailBody =>
      'Kết thúc bằng một dòng như “Thank you for your help. Best regards,” và tên của bạn.';

  @override
  String get fbOpinionFirstTitle => 'Nêu quan điểm trước';

  @override
  String get fbOpinionFirstBody =>
      'Mở đầu bằng một câu trả lời thẳng câu hỏi của giảng viên, ví dụ “I believe…”.';

  @override
  String get fbAddExampleTitle => 'Thêm một ví dụ cụ thể';

  @override
  String get fbAddExampleBody =>
      'Củng cố lý do chính bằng một trường hợp cụ thể mở đầu bằng “For example”.';

  @override
  String get fbRespondClassmateTitle => 'Phản hồi bạn cùng lớp';

  @override
  String fbRespondClassmateBody(String name) {
    return 'Nhắc đến ý kiến của $name, rồi đồng tình hoặc giải thích vì sao bạn nghĩ khác.';
  }

  @override
  String get fbDevelopAnswerTitle => 'Phát triển câu trả lời';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words từ',
    );
    return 'Hãy viết ít nhất $_temp0: thêm một lý do và giải thích vì sao nó quan trọng.';
  }

  @override
  String get fbVaryTransitionsTitle => 'Đa dạng từ chuyển ý';

  @override
  String fbVaryTransitionsBody(String word) {
    return 'Bạn lặp lại “$word”. Hãy xen kẽ với “In addition”, “Consequently” hoặc “As a result”.';
  }

  @override
  String get fbCapitalizationTitle => 'Kiểm tra chữ viết hoa';

  @override
  String get fbCapitalizationBody =>
      'Viết hoa chữ đầu mỗi câu và luôn viết hoa “I”.';

  @override
  String get fbBroadenVocabularyTitle => 'Mở rộng vốn từ';

  @override
  String get fbBroadenVocabularyBody =>
      'Một số từ lặp lại nhiều lần. Hãy dùng từ đồng nghĩa để thể hiện vốn từ phong phú.';

  @override
  String get fbConversationalPaceTitle => 'Nhịp độ trò chuyện';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm từ',
    );
    return 'Khoảng $_temp0 mỗi phút: tự nhiên và dễ nghe.';
  }

  @override
  String get fbPersonalExamplesTitle => 'Ví dụ cá nhân';

  @override
  String get fbPersonalExamplesBody =>
      'Bạn dùng trải nghiệm của chính mình để củng cố câu trả lời, đúng như phần phỏng vấn mong đợi.';

  @override
  String get fbClearOpinionsTitle => 'Ý kiến rõ ràng';

  @override
  String get fbClearOpinionsBody =>
      'Khi được hỏi ý kiến, bạn nói thẳng trước rồi mới giải thích.';

  @override
  String get fbFewHesitationsTitle => 'Ít ngập ngừng';

  @override
  String get fbFewHesitationsBody =>
      'Từ đệm như “um” hiếm khi xuất hiện và không làm ảnh hưởng đến ý nghĩa.';

  @override
  String get fbAnsweredEveryTitle => 'Bạn đã trả lời mọi câu hỏi';

  @override
  String get fbAnsweredEveryBody =>
      'Duy trì cuộc trò chuyện dưới áp lực thời gian là kỹ năng cốt lõi. Hãy tiếp tục luyện nói thành tiếng mỗi ngày.';

  @override
  String get fbUseFullTimeTitle => 'Dùng hết 45 giây';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds giây',
    );
    return 'Bạn nói khoảng $_temp0 cho mỗi câu. Hãy thêm một lý do và một ví dụ vào mỗi câu trả lời.';
  }

  @override
  String get fbBuildFluencyTitle => 'Tăng độ trôi chảy';

  @override
  String get fbBuildFluencyBody =>
      'Nhịp nói của bạn còn chậm. Hãy luyện các câu mở đầu như “The main reason is…” cho đến khi bật ra tự nhiên.';

  @override
  String get fbReduceFillersTitle => 'Bớt từ đệm';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count từ đệm',
    );
    return 'Chúng tôi đếm được $_temp0. Một khoảng lặng ngắn nghe tự tin hơn “um”.';
  }

  @override
  String get fbGiveExamplesTitle => 'Đưa ra ví dụ';

  @override
  String get fbGiveExamplesBody =>
      'Các câu hỏi đầu hỏi về trải nghiệm của bạn: hãy kể một khoảnh khắc cụ thể cho mỗi câu.';

  @override
  String get fbLinkIdeasTitle => 'Liên kết các ý';

  @override
  String get fbLinkIdeasBody =>
      'Dùng các từ nối như “because”, “for example” và “on the other hand” giữa các câu.';

  @override
  String get fbFirstAttemptTitle => 'Lần thử đầu tiên';

  @override
  String get fbFirstAttemptBody =>
      'Lần này gần như không có gì để chấm. Hãy thử lại và viết hoặc nói nhiều nhất có thể.';

  @override
  String get fbFullAnswerTitle => 'Trả lời đầy đủ';

  @override
  String get fbFullAnswerBody =>
      'Câu trả lời bỏ trống hoặc quá ngắn sẽ bị 0 điểm. Hãy bắt đầu bằng một câu trả lời thẳng câu hỏi.';

  @override
  String get fbUseModelTitle => 'Tận dụng bài trả lời mẫu';

  @override
  String get fbUseModelBody =>
      'Đọc to bài viết lại bên dưới, rồi làm lại bài bằng lời của chính bạn.';

  @override
  String get fbVaryStructureTitle => 'Đa dạng cấu trúc câu';

  @override
  String get fbVaryStructureBody =>
      'Kết hợp câu ngắn với câu dài hơn có dùng “although”, “which” hoặc “because”.';

  @override
  String get fbPreciseWordsTitle => 'Dùng từ chính xác hơn';

  @override
  String get fbPreciseWordsBody =>
      'Thay các từ chung chung như “good” hoặc “things” bằng từ vựng chính xác.';

  @override
  String get criterionElaboration => 'Phát triển ý';

  @override
  String get criterionLanguageRange => 'Độ đa dạng ngôn ngữ';

  @override
  String get criterionAccuracy => 'Độ chính xác';

  @override
  String get criterionSocialConventions => 'Quy ước giao tiếp';

  @override
  String get criterionPaceFluency => 'Nhịp độ & độ trôi chảy';

  @override
  String get analysisTitle => 'Phân tích câu trả lời';

  @override
  String get analysisStepPrepare => 'Đang chuẩn bị câu trả lời';

  @override
  String get analysisStepSend => 'Đang gửi câu trả lời';

  @override
  String get analysisStepAnalyse => 'Đang kiểm tra ngữ pháp và cấu trúc';

  @override
  String get analysisStepAnalyseDevice =>
      'Đang kiểm tra ngữ pháp và cấu trúc trên điện thoại này';

  @override
  String get analysisStepPlan => 'Đang cập nhật lộ trình của bạn';

  @override
  String get analysisStepSave => 'Đang lưu kết quả của bạn';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: 'Còn $ahead câu trả lời đang chờ trước bạn.',
      zero: 'Câu trả lời của bạn là lượt tiếp theo.',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'Không có kết nối. Phân tích sẽ bắt đầu ngay khi bạn trực tuyến trở lại.';

  @override
  String get analysisFailedBody =>
      'Không thể hoàn tất phân tích. Hãy thử lại hoặc dùng ước tính tức thì.';

  @override
  String get analysisCancelled =>
      'Đã hủy phân tích. Câu trả lời này chưa được lưu.';

  @override
  String get analysisReadyTitle => 'Đã có nhận xét cho bạn';

  @override
  String analysisReadyBody(String task) {
    return '$task: xem điểm và các lỗi đã được sửa.';
  }

  @override
  String get analysisCancelTitle => 'Hủy phân tích này?';

  @override
  String get analysisCancelBody =>
      'Câu trả lời này sẽ không được chấm điểm và không được lưu vào lịch sử.';

  @override
  String get analysisKeep => 'Tiếp tục phân tích';

  @override
  String get analysisCancel => 'Hủy phân tích';

  @override
  String get analysisUseEstimate => 'Dùng ước tính tức thì';

  @override
  String get analysisOpenFeedback => 'Xem nhận xét';

  @override
  String get analysisBackground => 'Tiếp tục chạy nền';

  @override
  String get analysisLimitReached =>
      'Bạn đã dùng hết lượt phân tích hôm nay trên máy chủ, nên câu trả lời này được chấm ngay trên điện thoại.';

  @override
  String get analysisBackgroundHint =>
      'Bạn có thể rời màn hình này và tiếp tục luyện tập. Chúng tôi sẽ báo ngay khi có nhận xét.';

  @override
  String get analysisNotFound => 'Phân tích này không còn khả dụng.';

  @override
  String get analysisStripWaiting => 'Phân tích đang chờ kết nối';

  @override
  String get analysingShort => 'Đang phân tích…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đang phân tích $count câu trả lời',
      one: 'Đang phân tích câu trả lời của bạn',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      'Ước tính tổng thể sẽ hiện ra khi các câu trả lời Writing và Speaking của bạn được phân tích xong. Bạn có thể rời màn hình này, chúng tôi sẽ báo cho bạn.';

  @override
  String get sectionPendingBody =>
      'Điểm của phần này sẽ hiện ra khi các câu trả lời của bạn được phân tích xong. Bạn có thể rời màn hình này, chúng tôi sẽ báo cho bạn.';

  @override
  String get engineBadge => 'Công cụ phân tích sư phạm';

  @override
  String get engineNote =>
      'Bài Writing và bản chép lời các câu trả lời Speaking của bạn được gửi đến máy chủ của chúng tôi, nơi công cụ phân tích sư phạm chấm điểm. Giọng nói của bạn không bao giờ được gửi đi. Khi không có kết nối, Gói phân tích ngoại tuyến sẽ đảm nhận nếu bạn đã tải về; nếu không, phân tích sẽ chờ đến khi bạn trực tuyến trở lại.';

  @override
  String get signingIn => 'Đang đăng nhập…';

  @override
  String get micStarting => 'Đang bật micrô…';

  @override
  String get sessionTitle => 'Buổi học hôm nay';

  @override
  String sessionStart(String duration) {
    return 'Bắt đầu buổi $duration';
  }

  @override
  String get sessionAgain => 'Thêm một buổi';

  @override
  String get sessionSheetTitle => 'Bạn có bao nhiêu thời gian?';

  @override
  String get sessionSheetHint =>
      'Buổi học điều chỉnh theo thời gian của bạn. Lựa chọn được lưu cho lần sau.';

  @override
  String get sessionFlash => 'Cấp tốc';

  @override
  String get sessionStandard => 'Tiêu chuẩn';

  @override
  String get sessionFull => 'Đầy đủ';

  @override
  String get sessionFlashHint => '2 hoặc 3 bài ngắn vào điểm yếu của bạn';

  @override
  String get sessionStandardHint =>
      'Một học phần trọn vẹn về kỹ năng hôm nay, rồi ôn nhanh';

  @override
  String get sessionFullHint =>
      'Các học phần tính giờ như ngày thi, kèm một bài Writing hoặc Speaking';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bài',
    );
    return '$_temp0 • khoảng $minutes phút';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'Dựa trên ngày $day trong kế hoạch: $skill';
  }

  @override
  String get sessionDoneTitle => 'Đã xong buổi học';

  @override
  String get sessionXpPending =>
      'XP cho các câu trả lời Writing và Speaking sẽ được cộng khi có nhận xét.';

  @override
  String minutesShort(int minutes) {
    return '$minutes phút';
  }

  @override
  String hoursShort(int hours) {
    return '$hours giờ';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Còn $days ngày đến kỳ thi',
      one: 'Thi ngày mai',
      zero: 'Thi hôm nay',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'Chế độ tăng tốc';

  @override
  String get intensiveNote =>
      'Chế độ tăng tốc: mọi bài đều tính giờ, như ngày thi.';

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
    return 'Cấp $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return 'Còn $xp XP để lên cấp $level';
  }

  @override
  String xpToTier(int xp, String tier) {
    return 'Còn $xp XP để đạt $tier';
  }

  @override
  String get goalTitle => 'Mục tiêu hôm nay';

  @override
  String get goalReached => 'Đã đạt mục tiêu hôm nay';

  @override
  String goalProgress(int xp, int goal) {
    return '$xp / $goal XP hôm nay';
  }

  @override
  String get tierFoundations => 'Nền tảng';

  @override
  String get tierIntermediate => 'Trung cấp';

  @override
  String get tierAdvanced => 'Nâng cao';

  @override
  String get tierExpert => 'Chuyên sâu';

  @override
  String get tierMastery => 'Thành thạo';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier, bậc thành thạo $index/5';
  }

  @override
  String get badgeFirstSteps => 'Bước đầu tiên';

  @override
  String get badgeFirstStepsHint => 'Hoàn thành bài tập đầu tiên.';

  @override
  String get badgeDiagnostic => 'Điểm xuất phát';

  @override
  String get badgeDiagnosticHint => 'Hoàn thành bài kiểm tra trình độ.';

  @override
  String get badgeAllSkills => 'Toàn diện';

  @override
  String get badgeAllSkillsHint =>
      'Luyện mỗi kỹ năng trong bốn kỹ năng ít nhất một lần.';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chuỗi $count ngày',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Học $count ngày liên tiếp. Một ngày nghỉ mỗi tuần không làm đứt chuỗi.',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'Không sai câu nào';

  @override
  String get badgeFlawlessHint => 'Đạt trọn điểm một bài có từ 5 điểm trở lên.';

  @override
  String get badgeCoached => '10 lần gia sư nhận xét';

  @override
  String get badgeCoachedHint =>
      'Gửi 10 câu trả lời Writing hoặc Speaking để nhận nhận xét.';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'Đạt tổng cộng $xp XP.';
  }

  @override
  String get badgeAdvanced => 'Bậc Nâng cao';

  @override
  String get badgeAdvancedHint => 'Đạt bậc Nâng cao ở một kỹ năng.';

  @override
  String get badgeMastery => 'Thành thạo trọn vẹn';

  @override
  String get badgeMasteryHint => 'Đạt bậc Thành thạo ở một kỹ năng.';

  @override
  String badgeBand(String band) {
    return 'Band $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'Đạt điểm ước tính tổng $band.';
  }

  @override
  String get badgeGoal => 'Tuần đều đặn';

  @override
  String get badgeGoalHint => 'Đạt mục tiêu hằng ngày trong 7 ngày khác nhau.';

  @override
  String get badgeEarned => 'Đã đạt';

  @override
  String get badgeLocked => 'Chưa đạt';

  @override
  String get badgesTitle => 'Huy hiệu';

  @override
  String badgesCount(int count, int total) {
    return '$count/$total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'Đã lên cấp $level';
  }

  @override
  String get rewardLevelBody =>
      'Học đều đặn đã có kết quả. Bài khó hơn cho nhiều XP hơn.';

  @override
  String rewardTierTitle(String tier) {
    return 'Đã đạt bậc $tier';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: bạn đã lên một bậc thành thạo.';
  }

  @override
  String rewardGoalBody(int xp) {
    return '$xp XP hôm nay. Mai quay lại để giữ chuỗi nhé.';
  }

  @override
  String get rewardAlso => 'Bạn cũng đạt được';

  @override
  String get studyHeader => 'Học tập';

  @override
  String get examDate => 'Ngày thi';

  @override
  String get sessionLengthSetting => 'Thời lượng buổi học thường dùng';

  @override
  String reminderHint(String time) {
    return 'Một thông báo lúc $time vào những ngày bạn chưa học.';
  }

  @override
  String get reminderAt => 'Giờ nhắc';

  @override
  String get soundHeader => 'Âm thanh';

  @override
  String get soundEffects => 'Hiệu ứng âm thanh';

  @override
  String get soundEffectsHint =>
      'Âm thanh nhẹ cho câu trả lời đúng, học phần hoàn thành và cấp mới.';

  @override
  String get studyMusic => 'Nhạc tập trung';

  @override
  String get studyMusicHint =>
      'Nhạc lo-fi nhẹ trong khi làm bài. Nhạc tạm dừng khi phát audio Listening và khi bạn nói.';

  @override
  String get reminderChannel => 'Nhắc học';

  @override
  String get reminderChannelHint =>
      'Mỗi ngày một lời nhắc, vào giờ bạn đã chọn.';

  @override
  String get reminderTitle => 'Buổi học TOEFL của bạn đã sẵn sàng';

  @override
  String reminderBody(String duration) {
    return 'Học $duration hôm nay để tiếp tục tiến bộ.';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Giữ chuỗi $count ngày của bạn: chỉ cần một buổi ngắn.',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Còn $days ngày đến kỳ thi: buổi học hôm nay đã sẵn sàng.',
      one: 'Thi ngày mai: buổi học hôm nay đã sẵn sàng.',
      zero: 'Ngày thi: ôn nhẹ là đủ. Chúc bạn thành công!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'Chào mừng bạn trở lại';

  @override
  String get diagnosticResumeBody =>
      'Bài kiểm tra trình độ của bạn đang tạm dừng. Câu trả lời đã được lưu: hãy tiếp tục từ chỗ bạn dừng lại.';

  @override
  String diagnosticProgress(int done, int total) {
    return 'Bài đã làm: $done / $total';
  }

  @override
  String get diagnosticResume => 'Tiếp tục bài kiểm tra';

  @override
  String get levelTestTitle => 'Kiểm tra trình độ';

  @override
  String get levelTestStart => 'Bắt đầu kiểm tra';

  @override
  String minutesAbout(int minutes) {
    return 'Khoảng $minutes phút';
  }

  @override
  String get welcomeWhyLevel =>
      'Trình độ của bạn ở từng kỹ năng trong bốn kỹ năng';

  @override
  String get welcomeWhyProgram =>
      'Lộ trình được xây dựng quanh ngày thi của bạn';

  @override
  String get welcomeWhyUnique =>
      'Bài kiểm tra được chọn riêng cho bạn: không bài nào giống bài nào';

  @override
  String get diagnosticPauseTitle => 'Tạm dừng bài kiểm tra?';

  @override
  String get diagnosticPauseBody =>
      'Câu trả lời của bạn đã được lưu. Bạn sẽ tiếp tục từ bài này, với đúng những câu hỏi này.';

  @override
  String get diagnosticPauseStay => 'Làm tiếp';

  @override
  String get diagnosticPauseLeave => 'Tạm dừng';

  @override
  String get buildMyProgram => 'Xây dựng lộ trình của tôi';

  @override
  String get programFollowsAnalyses =>
      'Câu trả lời Writing và Speaking của bạn vẫn đang được phân tích. Lộ trình sẽ tính đến chúng ngay khi có kết quả.';

  @override
  String get goalDateTitle => 'Khi nào bạn thi?';

  @override
  String get goalDateBody =>
      'Lộ trình đếm ngược đến ngày đó: trước tiên là phương pháp, những tuần cuối là các bài thi thử đầy đủ.';

  @override
  String get goalDatePick => 'Chọn ngày';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Sau $months tháng',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'Chưa có ngày thi';

  @override
  String get goalNoDateHint =>
      'Lộ trình của bạn đi từng tuần một. Hãy thêm ngày thi khi bạn đã đăng ký.';

  @override
  String get goalTargetTitle => 'Bạn nhắm đến điểm bao nhiêu?';

  @override
  String get goalTargetBody =>
      'Hãy xem trường đại học hoặc nơi làm việc yêu cầu bao nhiêu điểm, rồi chọn band đó.';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'Khoảng $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'Trình độ hiện tại: $band';
  }

  @override
  String get goalTimeTitle => 'Mỗi ngày bao nhiêu thời gian?';

  @override
  String get goalTimeBody =>
      'Hãy chọn mức bạn duy trì được mỗi ngày. Bạn vẫn có thể đổi trước mỗi buổi học.';

  @override
  String get programCreate => 'Tạo lộ trình của tôi';

  @override
  String get programUpdate => 'Cập nhật lộ trình';

  @override
  String get programBuildingResults => 'Đang đọc kết quả của bạn…';

  @override
  String get programBuildingWeeks => 'Đang sắp xếp các tuần học…';

  @override
  String get programBuildingReady => 'Lộ trình của bạn đã sẵn sàng';

  @override
  String get programTitle => 'Lộ trình của tôi';

  @override
  String get programEdit => 'Đổi mục tiêu';

  @override
  String get programThisWeek => 'Tuần này';

  @override
  String programWeekOf(int week, int total) {
    return 'Tuần $week/$total';
  }

  @override
  String programFocus(String skill) {
    return 'Trọng tâm tuần này: $skill';
  }

  @override
  String get programUpcoming => 'Sắp tới';

  @override
  String get programCountdown => 'Số ngày đến kỳ thi';

  @override
  String programExamOn(String date) {
    return 'Ngày thi: $date';
  }

  @override
  String get programOpenTitle => 'Lộ trình của bạn, từng tuần một';

  @override
  String get programOpenBody =>
      'Thêm ngày thi để lộ trình đếm ngược đến ngày đó.';

  @override
  String get programTodayBand => 'Hiện tại';

  @override
  String get programGoalBand => 'Mục tiêu';

  @override
  String programPace(String time) {
    return '$time mỗi ngày. Mỗi buổi học theo kế hoạch của ngày hôm đó.';
  }

  @override
  String get programAmbitious =>
      'Mục tiêu của bạn khá cao so với thời gian còn lại. Hãy giữ nhịp học đều đặn, hoặc dời ngày thi nếu có thể.';

  @override
  String get programReached =>
      'Bạn đã đạt trình độ mục tiêu. Lộ trình giúp bạn giữ vững và tạo thêm khoảng an toàn.';

  @override
  String get phaseFoundations => 'Nền tảng';

  @override
  String get phaseStrengthening => 'Củng cố';

  @override
  String get phaseSimulation => 'Thi thử';

  @override
  String get phaseFinalStretch => 'Nước rút';

  @override
  String get phaseFoundationsHint =>
      'Bài tập ngắn có hướng dẫn cho các kỹ năng yếu nhất, để nắm phương pháp.';

  @override
  String get phaseStrengtheningHint =>
      'Bài tập dài hơn và các phần thi tính giờ, kèm ôn lại lỗi sai.';

  @override
  String get phaseSimulationHint =>
      'Điều kiện như thi thật: các phần thi tính giờ và một bài thi thử đầy đủ mỗi tuần.';

  @override
  String get phaseFinalStretchHint =>
      'Luyện tập nhẹ nhàng, đều đặn để bước vào phòng thi thoải mái và tự tin.';

  @override
  String get homeWeekDone => 'Đã hoàn thành kế hoạch tuần này';

  @override
  String get myGoal => 'Mục tiêu của tôi';
}
