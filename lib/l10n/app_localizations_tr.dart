// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'Ana sayfa';

  @override
  String get navPractice => 'Pratik';

  @override
  String get navCoach => 'YZ Koçu';

  @override
  String get navStats => 'İlerleme';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get actionContinue => 'Devam et';

  @override
  String get actionNext => 'İleri';

  @override
  String get actionPrevious => 'Geri';

  @override
  String get actionSubmit => 'Gönder';

  @override
  String get actionCancel => 'İptal';

  @override
  String get actionRetry => 'Tekrar dene';

  @override
  String get actionStart => 'Başla';

  @override
  String get actionSkip => 'Atla';

  @override
  String get backToDashboard => 'Ana sayfaya dön';

  @override
  String get pedagogicalEstimate => 'Eğitsel tahmin';

  @override
  String get notOfficial => 'Eğitsel tahmin • Resmî değil';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'Yaklaşık $score / 120 (2026 ölçeği)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return 'Seviye $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'Sev. $level/5';
  }

  @override
  String get adaptive => 'Uyarlanabilir';

  @override
  String get quitTitle => 'Bu alıştırmadan çıkılsın mı?';

  @override
  String get quitBody => 'Cevaplarınız kaydedilmeyecek.';

  @override
  String get quitLeave => 'Çık';

  @override
  String get quitStay => 'Kal';

  @override
  String get loadError => 'İçerik yüklenemedi.';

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
      'Bir paragraftaki kelimelerin eksik harflerini tamamlayın.';

  @override
  String get taskDescReadDailyLife =>
      'Günlük hayattan kısa metinler: duyurular, mesajlar, programlar.';

  @override
  String get taskDescReadAcademicPassage =>
      'Yaklaşık 200 kelimelik akademik bir metin, 5 soru.';

  @override
  String get taskDescListenChooseResponse =>
      'Bir cümle dinleyin ve en uygun cevabı seçin.';

  @override
  String get taskDescListenConversation => 'Kısa bir konuşma, 2 soru.';

  @override
  String get taskDescListenAnnouncement =>
      'Kampüs ya da ders duyurusu, 2 soru.';

  @override
  String get taskDescListenAcademicTalk => 'Kısa bir ders anlatımı, 4 soru.';

  @override
  String get taskDescBuildSentence =>
      'Doğru bir cevap kurmak için kelimeleri sıraya koyun.';

  @override
  String get taskDescWriteEmail => '7 dakikada bir e-posta yazın.';

  @override
  String get taskDescAcademicDiscussion =>
      '10 dakikada bir sınıf tartışmasına katılın.';

  @override
  String get taskDescListenAndRepeat =>
      '7 cümleyi duyduğunuz gibi aynen tekrarlayın.';

  @override
  String get taskDescTakeInterview =>
      'Her biri 45 saniyelik 4 mülakat sorusunu cevaplayın.';

  @override
  String get blockerTimeManagement => 'Zaman yönetimi';

  @override
  String get blockerFluency => 'Akıcılık';

  @override
  String get blockerArgumentation => 'Argüman kurma';

  @override
  String get blockerOrganization => 'Düzen';

  @override
  String get blockerVocabulary => 'Kelime bilgisi';

  @override
  String get blockerGrammar => 'Dil bilgisi';

  @override
  String get blockerDetailComprehension => 'Ayrıntıyı anlama';

  @override
  String get blockerInference => 'Çıkarım';

  @override
  String get blockerSocialConventions => 'Üslup ve kurallar';

  @override
  String get blockerIntelligibility => 'Anlaşılırlık';

  @override
  String get blockerTipTimeManagement =>
      'Süreniz yetmiyor ya da sona doğru acele ediyorsunuz. Zamanlayıcıyla çalışın ve sizi takan sorularda ilerleyin.';

  @override
  String get blockerTipFluency =>
      'Duraksamalar ve dolgu sözcükleri cevaplarınızı kısaltıyor. Sürenin tamamında durmadan konuşma alıştırması yapın.';

  @override
  String get blockerTipArgumentation =>
      'Net bir görüş belirtin, sonra bunu bir gerekçe ve somut bir örnekle destekleyin.';

  @override
  String get blockerTipOrganization =>
      'Fikirlerinizi bağlaçlarla bağlayın ve her cümlede tek bir ana fikir tutun.';

  @override
  String get blockerTipVocabulary =>
      'Bilmediğiniz kelimeler anlamanızı engelliyor. Kelimeleri bağlam içinde öğrenin ve eş anlamlıları kullanın.';

  @override
  String get blockerTipGrammar =>
      'Dil bilgisi hataları doğruluğunuzu düşürüyor. Fiil biçimlerini, uyumu ve kelime sırasını kontrol edin.';

  @override
  String get blockerTipDetailComprehension =>
      'Belirli ayrıntıları kaçırıyorsunuz. Seçmeden önce cevabı veren cümleyi tam olarak bulun.';

  @override
  String get blockerTipInference =>
      'Örtük anlam sizi yanıltıyor. Sadece söyleneni değil, konuşanın ne ima ettiğini de düşünün.';

  @override
  String get blockerTipSocialConventions =>
      'Üslubu okuyana göre ayarlayın: bir selamlama, kibar ricalar ve bir kapanış.';

  @override
  String get blockerTipIntelligibility =>
      'Bazı kelimeler tanınmadı. Net konuşun ve sabit bir hız koruyun.';

  @override
  String get focusTargetedDrill => 'Hedefli alıştırma';

  @override
  String get focusGuidedPractice => 'Rehberli pratik';

  @override
  String get focusCoachTask => 'Koçun düzelttiği görev';

  @override
  String get focusTimedSection => 'Süreli bölüm';

  @override
  String get focusReview => 'Haftalık tekrar';

  @override
  String hello(String name) {
    return 'Merhaba $name';
  }

  @override
  String get helloNoName => 'Merhaba';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
      one: '1 gün',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count günlük çalışma serisi',
      one: '1 günlük çalışma serisi',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'Çift tahmini puan';

  @override
  String get noScoreYet => 'İlk tahmininizi almak için seviye testini çözün.';

  @override
  String get notAssessed => 'Değerlendirilmedi';

  @override
  String get markDayDone => 'Tamamlandı olarak işaretle';

  @override
  String get practiceTitle => 'Beceri pratiği';

  @override
  String get practiceForYou => 'Size önerilen';

  @override
  String get modeGuided => 'Rehberli pratik';

  @override
  String get modeTimed => 'Süreli bölüm';

  @override
  String get guidedHelp =>
      'İpuçları, metin dökümleri ve her cevaptan sonra bir açıklama.';

  @override
  String get timedHelp =>
      'Resmî süreler. Reading ve Listening, 1. modül ile 2. modül arasında uyarlanır.';

  @override
  String startSection(String skill) {
    return '$skill bölümünü başlat';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'Yaklaşık $minutes dk • $items görev';
  }

  @override
  String get coachBadge => 'YZ Koçu';

  @override
  String questionOf(int current, int total) {
    return 'Soru $current / $total';
  }

  @override
  String get showHint => 'İpucunu göster';

  @override
  String get hint => 'İpucu';

  @override
  String get answerCorrect => 'Doğru';

  @override
  String get answerIncorrect => 'Tam değil';

  @override
  String get explanation => 'Açıklama';

  @override
  String blockerLabel(String blocker) {
    return 'Zayıf nokta: $blocker';
  }

  @override
  String get checkAnswer => 'Kontrol et';

  @override
  String get seeResults => 'Sonuçları gör';

  @override
  String get timeLeft => 'Kalan süre';

  @override
  String get completeWordsInstruction =>
      'Metni tamamlamak için eksik harfleri yazın.';

  @override
  String gapSemantics(String start) {
    return '$start sonrasındaki eksik harfler';
  }

  @override
  String get playAudio => 'Oynat';

  @override
  String get pauseAudio => 'Duraklat';

  @override
  String get replayAudio => 'Tekrar dinle';

  @override
  String get listenOnce => 'Süreli mod: yalnızca bir kez dinleyebilirsiniz.';

  @override
  String speedLabel(String value) {
    return 'Hız ${value}x';
  }

  @override
  String get viewTranscript => 'Metin dökümünü göster (rehberli mod)';

  @override
  String get hideTranscript => 'Metin dökümünü gizle';

  @override
  String get listenFirst => 'Sesi dinleyin, sonra soruları cevaplayın.';

  @override
  String get nowPlaying => 'Oynatılıyor…';

  @override
  String get audioDone => 'Ses bitti';

  @override
  String get ttsUnavailable =>
      'Ses oynatılamadı. Telefon ayarlarındaki metin okuma motorunu kontrol edin.';

  @override
  String get buildSentenceInstruction =>
      'Cevabı tamamlamak için kelimelere sırayla dokunun. Bir kelime fazladır.';

  @override
  String get clearAnswer => 'Temizle';

  @override
  String itemOf(int current, int total) {
    return 'Madde $current / $total';
  }

  @override
  String get yourAnswer => 'Cevabınız';

  @override
  String get correctAnswer => 'Doğru cevap';

  @override
  String get noAnswer => 'Cevap yok';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kelime',
      one: '1 kelime',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words kelime';
  }

  @override
  String get draftSaved => 'Taslak telefona kaydedildi';

  @override
  String get submitToCoach => 'YZ Koçuna analiz için gönder';

  @override
  String get emailTo => 'Alıcı';

  @override
  String get emailSubject => 'Konu';

  @override
  String get inYourEmail => 'E-postanızda:';

  @override
  String get writeHere => 'Yazmaya başlayın…';

  @override
  String get professorQuestion => 'Öğretim üyesinin sorusu';

  @override
  String get classmates => 'Sınıf arkadaşları';

  @override
  String get submitEmptyTitle => 'Kısa bir cevap gönderilsin mi?';

  @override
  String get submitEmptyBody =>
      'Cevabınız önerilen uzunluğun altında. Kısa cevaplar daha düşük puan alır.';

  @override
  String get repeatInstruction =>
      'Her cümleyi dinleyin, sonra duyduğunuz gibi aynen tekrarlayın.';

  @override
  String sentenceOf(int current, int total) {
    return 'Cümle $current / $total';
  }

  @override
  String get listenNow => 'Dinleyin…';

  @override
  String get recordingTapToFinish => 'Kaydediliyor… Bitirmek için dokunun';

  @override
  String get sttReady => 'Yerel konuşma tanıma hazır';

  @override
  String get sttUnavailable =>
      'Konuşma tanıma kullanılamıyor. Mikrofona izin verin ve İngilizce çevrimdışı konuşma paketini yükleyin.';

  @override
  String get weHeard => 'Duyduğumuz';

  @override
  String get missingWords => 'Eksik kelimeler';

  @override
  String get nothingHeard => 'Hiçbir şey tanınmadı.';

  @override
  String get interviewInstruction =>
      'Her soruyu olabildiğince eksiksiz cevaplayın. Soru başına 45 saniyeniz var.';

  @override
  String get getReady => 'Hazırlanın…';

  @override
  String repeatScore(String score) {
    return 'Puan $score / 5';
  }

  @override
  String get modelAnswer => 'Örnek cevap';

  @override
  String get resultsTitle => 'Sonuçlar';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'Tahmini bant puanı';

  @override
  String levelUp(int level) {
    return 'Seviye atladınız: sıradaki alıştırmalar $level. seviyede.';
  }

  @override
  String levelDown(int level) {
    return 'Pekiştirmek için seviye $level olarak ayarlandı.';
  }

  @override
  String levelSame(int level) {
    return 'Seviye $level korundu.';
  }

  @override
  String get reviewAnswers => 'Cevaplarınızı gözden geçirin';

  @override
  String get practiseAgain => 'Yeniden pratik yap';

  @override
  String get allCorrect => 'Tüm cevaplar doğru.';

  @override
  String get feedbackTitle => 'YZ Koçu geri bildirimi';

  @override
  String get onDeviceBadge => 'Çevrimdışı analiz paketi';

  @override
  String get rulesBadge => 'Kural tabanlı değerlendirme';

  @override
  String taskScore(String score) {
    return 'Görev puanı $score / 5';
  }

  @override
  String get whatWentWell => 'İyi yaptıklarınız';

  @override
  String get priorityImprovements => 'Öncelikli gelişim alanları';

  @override
  String get modelReformulation => 'Örnek yeniden yazım';

  @override
  String get copy => 'Kopyala';

  @override
  String get copied => 'Kopyalandı';

  @override
  String get addToPlan => 'Programıma ekle';

  @override
  String get addedToPlan => 'Programınız artık bu önceliklere odaklanıyor.';

  @override
  String get feedbackLanguageNote =>
      'Örnek cevap, sınavın dili olan İngilizce kalır.';

  @override
  String get coachTitle => 'YZ Koçu';

  @override
  String get coachIntro =>
      'Writing ve Speaking cevaplarınızı TOEFL ölçütlerine göre düzeltir: güçlü yönler, 2–3 öncelik ve bir örnek cevap.';

  @override
  String get modelReady => 'İndirildi ve hazır';

  @override
  String get modelNotInstalled => 'İndirilmedi';

  @override
  String modelDownloading(int percent) {
    return 'İndiriliyor… %$percent';
  }

  @override
  String get modelErrorWifi =>
      'İndirmek için Wi-Fi\'ye bağlanın ya da “Yalnızca Wi-Fi” seçeneğini kapatın.';

  @override
  String get modelErrorFailed =>
      'İndirme başarısız oldu. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get modelErrorDevice =>
      'Bu telefon çevrimdışı analiz paketini çalıştıramıyor. Cevaplarınızı kural tabanlı değerlendirme düzeltecek.';

  @override
  String get usingRules =>
      'Paket hazır olana kadar cevaplarınızı kural tabanlı değerlendirme düzeltir.';

  @override
  String get coachedTasks => 'Düzeltilen görevler';

  @override
  String get recurringBlockers => 'Tekrarlayan zayıf noktalarınız';

  @override
  String get noBlockers => 'Henüz zayıf nokta tespit edilmedi.';

  @override
  String get recentFeedback => 'Son geri bildirimler';

  @override
  String get noFeedback =>
      'İlk geri bildiriminizi almak için bir Writing ya da Speaking görevi gönderin.';

  @override
  String get downloadModel => 'Paketi indir';

  @override
  String get welcomeTitle => 'TOEFL seviyenizi öğrenin';

  @override
  String get welcomeBody =>
      'Seviye testini bir kez çözün: dört beceriyi ölçer ve sınav gününe kadar size özel bir program oluşturur.';

  @override
  String get yourName => 'Adınız';

  @override
  String get diagnosticCardBody =>
      '2026 TOEFL iBT formatında Reading, Listening, Writing ve Speaking.';

  @override
  String partOf(int current, int total) {
    return 'Bölüm $current / $total';
  }

  @override
  String get diagnosticSaving => 'Başlangıç seviyeniz hesaplanıyor…';

  @override
  String get baselineTitle => 'Başlangıç seviyeniz';

  @override
  String get diagnosticComplete => 'Seviye testi tamamlandı';

  @override
  String get priorityBlocker => 'Öncelikli zayıf nokta';

  @override
  String get startingLevels =>
      'Uyarlanabilir pratik için başlangıç seviyeleri belirlendi.';

  @override
  String get statsTitle => 'İlerleme';

  @override
  String get scoreEvolution => 'Puan gelişimi';

  @override
  String get last30Days => 'Son 30 gün';

  @override
  String get notEnoughData => 'Eğrinizi görmek için birkaç oturum tamamlayın.';

  @override
  String get skillMastery => 'Beceri hâkimiyeti';

  @override
  String get recentSessions => 'Son oturumlar';

  @override
  String get showMore => 'Daha fazla göster';

  @override
  String get noSessions => 'Henüz oturum yok.';

  @override
  String get today => 'Bugün';

  @override
  String get yesterday => 'Dün';

  @override
  String targetBand(String band) {
    return 'Hedef $band';
  }

  @override
  String chartSemantics(String band) {
    return 'Son 30 gündeki genel bant puanı, en son $band';
  }

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get offlineCoach => 'Çevrimdışı analiz paketi';

  @override
  String get packStandardHint =>
      'En iyi geri bildirim. 8 GB veya daha fazla RAM\'i olan telefonlar için.';

  @override
  String get packCompactHint =>
      'Daha az belleği olan telefonlar için daha hafif paket.';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'Yalnızca Wi-Fi ile indir';

  @override
  String get verifyModel => 'Doğrula';

  @override
  String get removeModel => 'Kaldır';

  @override
  String get removeModelConfirm =>
      'Paket bu telefondan kaldırılsın mı? Daha sonra yeniden indirebilirsiniz.';

  @override
  String get preferences => 'Tercihler';

  @override
  String get language => 'Dil';

  @override
  String get languageSystem => 'Sistem';

  @override
  String get displayName => 'Ad';

  @override
  String get reminderTime => 'Günlük çalışma hatırlatıcısı';

  @override
  String get explanationsInEnglish => 'Açıklamalar İngilizce';

  @override
  String get explanationsInEnglishHint =>
      'İpuçlarını, açıklamaları ve koç geri bildirimlerini arayüz dili yerine İngilizce gösterir. Sınavlar her zaman İngilizcedir.';

  @override
  String get ruleFallback => 'Kural tabanlı yedek düzeltme';

  @override
  String get ruleFallbackHint =>
      'Model kullanılamadığında cevapları değerlendirme ölçütüyle düzeltir.';

  @override
  String get about => 'Hakkında';

  @override
  String versionLabel(String version) {
    return 'Sürüm $version';
  }

  @override
  String get trademark =>
      'TOEFL ve TOEFL iBT, ETS\'nin tescilli ticari markalarıdır. TOEFL MASTER bağımsız bir eğitim uygulamasıdır; ETS tarafından desteklenmez veya onaylanmaz.';

  @override
  String get estimateDisclaimer =>
      'Puanlar eğitsel tahminlerdir, resmî TOEFL puanları değildir.';

  @override
  String get retakeDiagnostic => 'Seviye testini yeniden çöz';

  @override
  String get resetProgress => 'İlerlemeyi sıfırla';

  @override
  String get resetConfirm =>
      'Tüm oturumlar, seviyeler ve programınız silinsin mi?';

  @override
  String get resetAction => 'Sıfırla';

  @override
  String moduleLabel(int module) {
    return 'Modül $module';
  }

  @override
  String get adaptiveEasier => 'Uyarlanabilir: daha kolay';

  @override
  String get adaptiveHarder => 'Uyarlanabilir: daha zor';

  @override
  String get adaptiveSame => 'Uyarlanabilir: aynı seviye';

  @override
  String moduleComplete(int module) {
    return 'Modül $module tamamlandı';
  }

  @override
  String get module2Intro =>
      '2. modül, 1. modüldeki performansınıza göre uyarlanır.';

  @override
  String get sectionComplete => 'Bölüm tamamlandı';

  @override
  String sectionBand(String skill) {
    return '$skill bölümü';
  }

  @override
  String get showTable => 'Veri tablosunu göster';

  @override
  String get showChart => 'Grafiği göster';

  @override
  String get progressHeader => 'İlerleme';

  @override
  String get modelChoiceLabel => 'Paket sürümü';

  @override
  String get nameNotSet => 'Belirlenmedi';

  @override
  String get actionSave => 'Kaydet';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'TOEFL iBT için kişisel koçunuz';

  @override
  String get loginTitle => 'Hoş geldiniz';

  @override
  String get loginBody =>
      'Başlamak için Google hesabınızla giriş yapın. İlerlemeniz ve planınız güvende kalır ve tüm telefonlarınızda sizinle olur.';

  @override
  String get loginBenefitSync =>
      'İlerleme kaydedilir ve telefonlarınız arasında eşitlenir';

  @override
  String get loginBenefitPlan => 'Size özel bir program, sınav gününe kadar';

  @override
  String get loginBenefitAlerts =>
      'Yeni alıştırmalar ve dersler gelir gelmez bildirim';

  @override
  String get loginOffline =>
      'İnternet bağlantısı yok. Giriş için internet gerekir; sonrasında uygulama çevrimdışı da çalışır.';

  @override
  String get sessionExpired =>
      'Oturumunuzun süresi doldu. Lütfen yeniden giriş yapın: bu telefondaki ilerlemeniz korunur.';

  @override
  String get accountHeader => 'Hesap ve eşitleme';

  @override
  String get signInGoogle => 'Google ile devam et';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'Giriş başarısız: $reason';
  }

  @override
  String get syncNow => 'Şimdi eşitle';

  @override
  String syncLast(String time) {
    return 'Son eşitleme: $time';
  }

  @override
  String get syncNever => 'Henüz eşitlenmedi';

  @override
  String get syncRunning => 'Eşitleniyor…';

  @override
  String get syncOffline =>
      'Çevrimdışı. Çalışmanız bu telefona kaydedildi ve daha sonra eşitlenecek.';

  @override
  String get syncFailed =>
      'Eşitleme başarısız oldu. Otomatik olarak yeniden denenecek.';

  @override
  String get signOut => 'Çıkış yap';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count sonuç henüz sunucuya ulaşmadı. Şimdi çıkış yaparsanız bu telefondan silinir.',
      one: '1 sonuç henüz sunucuya ulaşmadı. Şimdi çıkış yaparsanız bu telefondan silinir.',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'Yine de çıkış yap';

  @override
  String get deleteAccount => 'Hesabımı sil';

  @override
  String get deleteAccountConfirm =>
      'Hesabınız ve sunucumuzdaki tüm ilerlemeniz silinsin mi? Bu işlem geri alınamaz.';

  @override
  String get deleteAccountFailed =>
      'Hesap silinemedi. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get resetNeedsNetwork =>
      'Hesabınızın ilerlemesini sıfırlamak için internete bağlanın.';

  @override
  String get notificationsTitle => 'Bildirimler';

  @override
  String get notificationsEmpty =>
      'Henüz bildirim yok. Yeni dersler ve alıştırmalar burada görünecek.';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bildirimler, $count okunmamış',
      one: 'Bildirimler, 1 okunmamış',
      zero: 'Bildirimler',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'Aç';

  @override
  String get newContentTitle => 'Yeni içerik var';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yeni içerik hazır.',
      one: '1 yeni içerik hazır.',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'Dersler';

  @override
  String get coursesEmpty =>
      'Henüz ders yok. İnternete bağlandığınızda otomatik olarak indirilirler.';

  @override
  String get coursesEntry => 'Dersler ve yöntemler';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ders, çevrimdışı okunabilir',
      one: '1 ders, çevrimdışı okunabilir',
      zero: 'İnternete bağlanınca indirilir',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'Net bir görüş';

  @override
  String get fbClearPositionBody =>
      'Görüşünüzü en başta belirtiyorsunuz, bu yüzden katkınızı takip etmek kolay.';

  @override
  String get fbJoinDiscussionTitle => 'Tartışmaya katılıyorsunuz';

  @override
  String get fbJoinDiscussionBody =>
      'Bir sınıf arkadaşınızın gönderisine değinmek, gerçek bir konuşmaya katkıda bulunduğunuzu gösterir.';

  @override
  String get fbConcreteSupportTitle => 'Somut destek';

  @override
  String get fbConcreteSupportBody =>
      'Örneğiniz ya da verdiğiniz ayrıntı argümanı ikna edici kılıyor.';

  @override
  String get fbEveryPointCoveredTitle => 'Her madde ele alınmış';

  @override
  String get fbEveryPointCoveredBody =>
      'E-postanız görevin istediği her şeye değiniyor.';

  @override
  String get fbPoliteRequestsTitle => 'Kibar ricalar';

  @override
  String get fbPoliteRequestsBody =>
      '“Could you…” gibi ifadeler, üslubu okuyana uygun tutuyor.';

  @override
  String get fbLinkedIdeasTitle => 'Bağlantılı fikirler';

  @override
  String get fbLinkedIdeasBody =>
      'Cümlelerinizi bağlamak için birçok farklı geçiş ifadesi kullanıyorsunuz.';

  @override
  String get fbWellDevelopedTitle => 'İyi geliştirilmiş';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words kelimeyle',
      one: '1 kelimeyle',
    );
    return '$_temp0 bu görevin alt sınırını aşıyorsunuz.';
  }

  @override
  String get fbCompletedTaskTitle => 'Görevi tamamladınız';

  @override
  String get fbCompletedTaskBody =>
      'Süre baskısı altında eksiksiz bir cevap yazmak ilk adımdır; şimdi onu güçlendirelim.';

  @override
  String get fbCoverBulletsTitle => 'Her maddeye değinin';

  @override
  String get fbCoverBulletsBody =>
      'Değerlendiriciler e-postanın istenen üç şeyi de yapıp yapmadığına bakar. Her birine en az bir cümle ayırın.';

  @override
  String get fbOpenGreetingTitle => 'Bir selamlamayla başlayın';

  @override
  String get fbOpenGreetingBody =>
      '“Dear…” ya da “Hi…” ile başlayıp okuyanın adını veya unvanını yazın.';

  @override
  String get fbCloseEmailTitle => 'E-postayı düzgün kapatın';

  @override
  String get fbCloseEmailBody =>
      '“Thank you for your help. Best regards,” gibi bir satır ve adınızla bitirin.';

  @override
  String get fbOpinionFirstTitle => 'Önce görüşünüzü belirtin';

  @override
  String get fbOpinionFirstBody =>
      'Öğretim üyesinin sorusunu cevaplayan bir cümleyle başlayın, örneğin “I believe…”.';

  @override
  String get fbAddExampleTitle => 'Belirli bir örnek ekleyin';

  @override
  String get fbAddExampleBody =>
      'Ana gerekçenizi “For example” ile başlayan somut bir örnekle destekleyin.';

  @override
  String get fbRespondClassmateTitle => 'Bir sınıf arkadaşınıza cevap verin';

  @override
  String fbRespondClassmateBody(String name) {
    return '$name adlı kişinin fikrine değinin, sonra katıldığınızı söyleyin ya da neden farklı düşündüğünüzü açıklayın.';
  }

  @override
  String get fbDevelopAnswerTitle => 'Cevabınızı geliştirin';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words kelime',
      one: '1 kelime',
    );
    return 'En az $_temp0 hedefleyin: bir gerekçe ekleyin ve neden önemli olduğunu açıklayın.';
  }

  @override
  String get fbVaryTransitionsTitle => 'Geçiş ifadelerini çeşitlendirin';

  @override
  String fbVaryTransitionsBody(String word) {
    return '“$word” ifadesini tekrar ediyorsunuz. “In addition”, “Consequently” ya da “As a result” ile dönüşümlü kullanın.';
  }

  @override
  String get fbCapitalizationTitle => 'Büyük harfleri kontrol edin';

  @override
  String get fbCapitalizationBody =>
      'Her cümleye büyük harfle başlayın ve “I” zamirini her zaman büyük yazın.';

  @override
  String get fbBroadenVocabularyTitle => 'Kelime dağarcığınızı genişletin';

  @override
  String get fbBroadenVocabularyBody =>
      'Bazı kelimeler sık sık tekrarlanıyor. Çeşitlilik göstermek için eş anlamlılar kullanın.';

  @override
  String get fbConversationalPaceTitle => 'Sohbet hızında';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm kelime',
      one: '1 kelime',
    );
    return 'Dakikada yaklaşık $_temp0: doğal ve takip etmesi kolay.';
  }

  @override
  String get fbPersonalExamplesTitle => 'Kişisel örnekler';

  @override
  String get fbPersonalExamplesBody =>
      'Mülakatın istediği gibi cevaplarınızı kendi deneyimlerinizle destekliyorsunuz.';

  @override
  String get fbClearOpinionsTitle => 'Net görüşler';

  @override
  String get fbClearOpinionsBody =>
      'Görüşünüz sorulduğunda, açıklamadan önce onu doğrudan söylüyorsunuz.';

  @override
  String get fbFewHesitationsTitle => 'Az duraksama';

  @override
  String get fbFewHesitationsBody =>
      '“um” gibi dolgu sözcükleri seyrek ve anlamı engellemiyor.';

  @override
  String get fbAnsweredEveryTitle => 'Her soruyu cevapladınız';

  @override
  String get fbAnsweredEveryBody =>
      'Süre baskısı altında konuşmayı sürdürmek temel beceridir. Her gün sesli pratik yapmaya devam edin.';

  @override
  String get fbUseFullTimeTitle => '45 saniyenin tamamını kullanın';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds saniye',
      one: '1 saniye',
    );
    return 'Soru başına yaklaşık $_temp0 konuştunuz. Her cevaba bir gerekçe ve bir örnek ekleyin.';
  }

  @override
  String get fbBuildFluencyTitle => 'Akıcılığınızı geliştirin';

  @override
  String get fbBuildFluencyBody =>
      'Hızınız yavaştı. “The main reason is…” gibi giriş kalıplarını kendiliğinden gelene kadar çalışın.';

  @override
  String get fbReduceFillersTitle => 'Dolgu sözcüklerini azaltın';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dolgu sözcüğü',
      one: '1 dolgu sözcüğü',
    );
    return '$_temp0 saydık. Kısa, sessiz bir duraklama “um”dan daha özgüvenli duyulur.';
  }

  @override
  String get fbGiveExamplesTitle => 'Örnek verin';

  @override
  String get fbGiveExamplesBody =>
      'İlk sorular deneyiminizle ilgili: her biri için belirli bir anı anlatın.';

  @override
  String get fbLinkIdeasTitle => 'Fikirlerinizi bağlayın';

  @override
  String get fbLinkIdeasBody =>
      'Cümleler arasında “because”, “for example” ve “on the other hand” gibi bağlaçlar kullanın.';

  @override
  String get fbFirstAttemptTitle => 'İlk deneme';

  @override
  String get fbFirstAttemptBody =>
      'Bu sefer değerlendirilecek neredeyse hiçbir şey yoktu. Tekrar deneyin ve olabildiğince çok yazın ya da konuşun.';

  @override
  String get fbFullAnswerTitle => 'Eksiksiz bir cevap verin';

  @override
  String get fbFullAnswerBody =>
      'Boş ya da çok kısa bir cevap 0 alır. Soruyu cevaplayan bir cümleyle başlayın.';

  @override
  String get fbUseModelTitle => 'Örnek cevaptan yararlanın';

  @override
  String get fbUseModelBody =>
      'Aşağıdaki yeniden yazımı sesli okuyun, sonra görevi kendi cümlelerinizle yeniden deneyin.';

  @override
  String get fbVaryStructureTitle => 'Cümle yapısını çeşitlendirin';

  @override
  String get fbVaryStructureBody =>
      'Kısa cümleleri “although”, “which” ya da “because” içeren daha uzun cümlelerle karıştırın.';

  @override
  String get fbPreciseWordsTitle => 'Daha net kelimeler kullanın';

  @override
  String get fbPreciseWordsBody =>
      '“good” ya da “things” gibi genel kelimeleri daha kesin kelimelerle değiştirin.';

  @override
  String get criterionElaboration => 'Geliştirme';

  @override
  String get criterionLanguageRange => 'Dil çeşitliliği';

  @override
  String get criterionAccuracy => 'Doğruluk';

  @override
  String get criterionSocialConventions => 'Sosyal kurallar';

  @override
  String get criterionPaceFluency => 'Hız ve akıcılık';

  @override
  String get analysisTitle => 'Cevap analizi';

  @override
  String get analysisStepPrepare => 'Cevabınız hazırlanıyor';

  @override
  String get analysisStepSend => 'Cevabınız gönderiliyor';

  @override
  String get analysisStepAnalyse => 'Dil bilgisi ve yapı kontrol ediliyor';

  @override
  String get analysisStepAnalyseDevice =>
      'Dil bilgisi ve yapı bu telefonda kontrol ediliyor';

  @override
  String get analysisStepPlan => 'Programınız güncelleniyor';

  @override
  String get analysisStepSave => 'Sonucunuz kaydediliyor';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: 'Sizden önce sırada $ahead cevap var.',
      one: 'Sizden önce sırada 1 cevap var.',
      zero: 'Sıradaki cevap sizinki.',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'Bağlantı yok. Tekrar çevrimiçi olduğunuzda analiz hemen başlayacak.';

  @override
  String get analysisFailedBody =>
      'Analiz tamamlanamadı. Tekrar deneyin ya da anlık tahmini kullanın.';

  @override
  String get analysisCancelled => 'Analiz iptal edildi. Bu cevap kaydedilmedi.';

  @override
  String get analysisReadyTitle => 'Geri bildiriminiz hazır';

  @override
  String analysisReadyBody(String task) {
    return '$task: puanınızı ve düzeltmeleri görün.';
  }

  @override
  String get analysisCancelTitle => 'Bu analiz iptal edilsin mi?';

  @override
  String get analysisCancelBody =>
      'Bu cevap puanlanmayacak ve geçmişinize kaydedilmeyecek.';

  @override
  String get analysisKeep => 'Analize devam et';

  @override
  String get analysisCancel => 'Analizi iptal et';

  @override
  String get analysisUseEstimate => 'Anlık tahmini kullan';

  @override
  String get analysisOpenFeedback => 'Geri bildirimi gör';

  @override
  String get analysisBackground => 'Arka planda devam et';

  @override
  String get analysisLimitReached =>
      'Sunucudaki bugünkü analiz hakkınızı kullandınız. Bu nedenle bu cevap bu telefonda değerlendiriliyor.';

  @override
  String get analysisBackgroundHint =>
      'Bu ekrandan çıkıp çalışmaya devam edebilirsiniz. Geri bildiriminiz hazır olur olmaz size haber vereceğiz.';

  @override
  String get analysisNotFound => 'Bu analiz artık mevcut değil.';

  @override
  String get analysisStripWaiting => 'Analiz bağlantı bekliyor';

  @override
  String get analysingShort => 'Analiz ediliyor…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cevap analiz ediliyor',
      one: 'Cevabınız analiz ediliyor',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '%$percent';
  }

  @override
  String get diagnosticPendingBody =>
      'Writing ve Speaking cevaplarınız analiz edildiğinde genel tahmininiz görünecek. Bu ekrandan çıkabilirsiniz: size haber vereceğiz.';

  @override
  String get sectionPendingBody =>
      'Cevaplarınız analiz edildiğinde bölüm puanınız görünecek. Bu ekrandan çıkabilirsiniz: size haber vereceğiz.';

  @override
  String get engineBadge => 'Eğitsel analiz motoru';

  @override
  String get engineNote =>
      'Writing cevaplarınız ve Speaking cevaplarınızın yazılı dökümleri sunucumuza gönderilir; orada eğitsel analiz motoru bunları değerlendirir. Sesiniz asla gönderilmez. Bağlantı yokken, indirilmişse çevrimdışı analiz paketi devreye girer; aksi hâlde analiz, tekrar çevrimiçi olmanızı bekler.';

  @override
  String get signingIn => 'Giriş yapılıyor…';

  @override
  String get micStarting => 'Mikrofon başlatılıyor…';

  @override
  String get sessionTitle => 'Günün çalışması';

  @override
  String sessionStart(String duration) {
    return '$duration çalışma başlat';
  }

  @override
  String get sessionAgain => 'Bir çalışma daha';

  @override
  String get sessionSheetTitle => 'Ne kadar vaktiniz var?';

  @override
  String get sessionSheetHint =>
      'Çalışma, vaktinize göre ayarlanır. Seçiminiz bir sonraki sefer için saklanır.';

  @override
  String get sessionFlash => 'Hızlı';

  @override
  String get sessionStandard => 'Standart';

  @override
  String get sessionFull => 'Tam';

  @override
  String get sessionFlashHint =>
      'Zayıf noktanız üzerine 2 veya 3 kısa alıştırma';

  @override
  String get sessionStandardHint =>
      'Günün becerisinde tam bir modül, ardından kısa bir tekrar';

  @override
  String get sessionFullHint =>
      'Sınav günündeki gibi süreli modüller ve bir Writing ya da Speaking görevi';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alıştırma',
      one: '1 alıştırma',
    );
    return '$_temp0 • yaklaşık $minutes dk';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'Planınızın $day. gününe göre hazırlandı: $skill';
  }

  @override
  String get sessionDoneTitle => 'Çalışma tamamlandı';

  @override
  String get sessionXpPending =>
      'Writing ve Speaking cevaplarınızın XP\'si, geri bildirimleri hazır olunca eklenir.';

  @override
  String minutesShort(int minutes) {
    return '$minutes dk';
  }

  @override
  String hoursShort(int hours) {
    return '$hours sa';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Sınava $days gün kaldı',
      one: 'Sınav yarın',
      zero: 'Sınav bugün',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'Yoğun mod';

  @override
  String get intensiveNote =>
      'Yoğun mod: Sınav günündeki gibi her alıştırma süreli.';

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
    return 'Seviye $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return 'Seviye $level için $xp XP kaldı';
  }

  @override
  String xpToTier(int xp, String tier) {
    return 'Sıradaki kademe ($tier) için $xp XP';
  }

  @override
  String get goalTitle => 'Günlük hedef';

  @override
  String get goalReached => 'Günlük hedefe ulaşıldı';

  @override
  String goalProgress(int xp, int goal) {
    return 'Bugün $xp / $goal XP';
  }

  @override
  String get tierFoundations => 'Temel';

  @override
  String get tierIntermediate => 'Orta';

  @override
  String get tierAdvanced => 'İleri';

  @override
  String get tierExpert => 'Uzman';

  @override
  String get tierMastery => 'Ustalık';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier, hâkimiyet kademesi: $index/5';
  }

  @override
  String get badgeFirstSteps => 'İlk adımlar';

  @override
  String get badgeFirstStepsHint => 'İlk alıştırmanızı bitirin.';

  @override
  String get badgeDiagnostic => 'Başlangıç noktası';

  @override
  String get badgeDiagnosticHint => 'Seviye testini tamamlayın.';

  @override
  String get badgeAllSkills => 'Çok yönlü';

  @override
  String get badgeAllSkillsHint =>
      'Dört becerinin her birini en az bir kez çalışın.';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count günlük seri',
      one: '1 günlük seri',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Arka arkaya $count gün çalışın. Haftada bir dinlenme günü seriyi bozmaz.',
      one:
          'Arka arkaya 1 gün çalışın. Haftada bir dinlenme günü seriyi bozmaz.',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'Kusursuz';

  @override
  String get badgeFlawlessHint =>
      'En az 5 puanlık bir alıştırmada tüm puanları alın.';

  @override
  String get badgeCoached => '10 koç değerlendirmesi';

  @override
  String get badgeCoachedHint =>
      'Geri bildirim için 10 Writing veya Speaking cevabı gönderin.';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'Toplamda $xp XP kazanın.';
  }

  @override
  String get badgeAdvanced => 'İleri kademe';

  @override
  String get badgeAdvancedHint => 'Bir beceride İleri kademeye ulaşın.';

  @override
  String get badgeMastery => 'Tam ustalık';

  @override
  String get badgeMasteryHint => 'Bir beceride Ustalık kademesine ulaşın.';

  @override
  String badgeBand(String band) {
    return 'Bant $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'Genel tahmininizi $band seviyesine çıkarın.';
  }

  @override
  String get badgeGoal => 'İstikrarlı hafta';

  @override
  String get badgeGoalHint => 'Günlük hedefinize 7 farklı günde ulaşın.';

  @override
  String get badgeEarned => 'Kazanıldı';

  @override
  String get badgeLocked => 'Henüz kazanılmadı';

  @override
  String get badgesTitle => 'Rozetler';

  @override
  String badgesCount(int count, int total) {
    return '$count/$total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'Yeni seviye: $level';
  }

  @override
  String get rewardLevelBody =>
      'Düzenli çalışmak karşılığını veriyor. Zor alıştırmalar daha çok XP kazandırır.';

  @override
  String rewardTierTitle(String tier) {
    return 'Yeni kademe: $tier';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: Bir hâkimiyet kademesi atladınız.';
  }

  @override
  String rewardGoalBody(int xp) {
    return 'Bugün $xp XP. Serinizi sürdürmek için yarın yine bekleriz.';
  }

  @override
  String get rewardAlso => 'Ayrıca kazandıklarınız';

  @override
  String get studyHeader => 'Çalışma';

  @override
  String get examDate => 'Sınav tarihi';

  @override
  String get sessionLengthSetting => 'Her zamanki çalışma süresi';

  @override
  String reminderHint(String time) {
    return 'Henüz çalışmadığınız günlerde saat $time için bir bildirim.';
  }

  @override
  String get reminderAt => 'Hatırlatma saati';

  @override
  String get soundHeader => 'Ses';

  @override
  String get soundEffects => 'Ses efektleri';

  @override
  String get soundEffectsHint =>
      'Doğru cevaplar, biten modüller ve yeni seviyeler için hafif sesler.';

  @override
  String get studyMusic => 'Odaklanma müziği';

  @override
  String get studyMusicHint =>
      'Alıştırmalar sırasında hafif lo-fi müzik. Dinleme kayıtlarında ve siz konuşurken durur.';

  @override
  String get reminderChannel => 'Çalışma hatırlatmaları';

  @override
  String get reminderChannelHint => 'Seçtiğiniz saatte, günde bir hatırlatma.';

  @override
  String get reminderTitle => 'TOEFL çalışmanız hazır';

  @override
  String reminderBody(String duration) {
    return 'Bugün $duration çalışarak ilerlemeye devam edin.';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count günlük serinizi sürdürün: Kısa bir çalışma yeterli.',
      one: '1 günlük serinizi sürdürün: Kısa bir çalışma yeterli.',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Sınava $days gün kaldı: Bugünün çalışması hazır.',
      one: 'Sınav yarın: Bugünün çalışması hazır.',
      zero: 'Sınav günü: Hafif bir tekrar yeterli. Başarılar!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'Tekrar hoş geldiniz';

  @override
  String get diagnosticResumeBody =>
      'Seviye testiniz duraklatıldı. Cevaplarınız kaydedildi: kaldığınız yerden devam edin.';

  @override
  String diagnosticProgress(int done, int total) {
    return 'Tamamlanan alıştırma: $done / $total';
  }

  @override
  String get diagnosticResume => 'Teste devam et';

  @override
  String get levelTestTitle => 'Seviye testi';

  @override
  String get levelTestStart => 'Testi başlat';

  @override
  String minutesAbout(int minutes) {
    return 'Yaklaşık $minutes dk';
  }

  @override
  String get welcomeWhyLevel => 'Dört becerinin her birindeki seviyeniz';

  @override
  String get welcomeWhyProgram => 'Sınav tarihinize göre kurulan bir program';

  @override
  String get welcomeWhyUnique =>
      'Yalnızca sizin için seçilen bir test: hiçbiri diğerine benzemez';

  @override
  String get diagnosticPauseTitle => 'Test duraklatılsın mı?';

  @override
  String get diagnosticPauseBody =>
      'Cevaplarınız kaydedildi. Bu alıştırmadan, aynı sorularla devam edeceksiniz.';

  @override
  String get diagnosticPauseStay => 'Devam et';

  @override
  String get diagnosticPauseLeave => 'Duraklat';

  @override
  String get buildMyProgram => 'Programımı hazırla';

  @override
  String get programFollowsAnalyses =>
      'Writing ve Speaking cevaplarınız hâlâ analiz ediliyor. Hazır olur olmaz programınız bunları hesaba katacak.';

  @override
  String get goalDateTitle => 'Sınavınız ne zaman?';

  @override
  String get goalDateBody =>
      'Programınız o güne kadar geri sayar: önce yöntem, son haftalarda ise tam simülasyonlar.';

  @override
  String get goalDatePick => 'Tarih seçin';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months ay sonra',
      one: '1 ay sonra',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'Henüz tarih yok';

  @override
  String get goalNoDateHint =>
      'Programınız hafta hafta ilerler. Kayıt olunca tarihi ekleyin.';

  @override
  String get goalTargetTitle => 'Hangi puanı hedefliyorsunuz?';

  @override
  String get goalTargetBody =>
      'Üniversitenizin veya işvereninizin istediği puana bakın, sonra o bandı seçin.';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'Yaklaşık $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'Bugünkü seviyeniz: $band';
  }

  @override
  String get goalTimeTitle => 'Günde ne kadar zaman?';

  @override
  String get goalTimeBody =>
      'Her gün sürdürebileceğiniz süreyi seçin. Her oturumdan önce yine değiştirebilirsiniz.';

  @override
  String get programCreate => 'Programımı oluştur';

  @override
  String get programUpdate => 'Programımı güncelle';

  @override
  String get programBuildingResults => 'Sonuçlarınız okunuyor…';

  @override
  String get programBuildingWeeks => 'Haftalarınız planlanıyor…';

  @override
  String get programBuildingReady => 'Programınız hazır';

  @override
  String get programTitle => 'Programım';

  @override
  String get programEdit => 'Hedefimi değiştir';

  @override
  String get programThisWeek => 'Bu hafta';

  @override
  String programWeekOf(int week, int total) {
    return 'Hafta $week / $total';
  }

  @override
  String programFocus(String skill) {
    return 'Haftanın odağı: $skill';
  }

  @override
  String get programUpcoming => 'Sıradaki haftalar';

  @override
  String get programCountdown => 'Sınavınıza kalan gün';

  @override
  String programExamOn(String date) {
    return 'Sınav tarihi: $date';
  }

  @override
  String get programOpenTitle => 'Programınız, hafta hafta';

  @override
  String get programOpenBody =>
      'Sınav tarihinizi ekleyin, program o güne kadar geri saysın.';

  @override
  String get programTodayBand => 'Bugün';

  @override
  String get programGoalBand => 'Hedef';

  @override
  String programPace(String time) {
    return 'Günde $time. Her oturum günün planını izler.';
  }

  @override
  String get programAmbitious =>
      'Kalan süreye göre hedefiniz iddialı. Düzenli bir tempoyla ilerleyin veya mümkünse sınav tarihinizi erteleyin.';

  @override
  String get programReached =>
      'Hedef seviyenize zaten ulaştınız. Program bu seviyeyi korur ve size bir güvenlik payı kazandırır.';

  @override
  String get phaseFoundations => 'Temeller';

  @override
  String get phaseStrengthening => 'Pekiştirme';

  @override
  String get phaseSimulation => 'Simülasyonlar';

  @override
  String get phaseFinalStretch => 'Son düzlük';

  @override
  String get phaseFoundationsHint =>
      'En zayıf becerilerinizde kısa, rehberli alıştırmalarla yöntemi öğrenin.';

  @override
  String get phaseStrengtheningHint =>
      'Daha uzun alıştırmalar ve süreli bölümler, hatalarınızın gözden geçirilmesiyle birlikte.';

  @override
  String get phaseSimulationHint =>
      'Sınav koşulları: süreli bölümler ve her hafta tam bir deneme sınavı.';

  @override
  String get phaseFinalStretchHint =>
      'Hafif ve düzenli pratikle sınava dinlenmiş ve kendinizden emin gelin.';

  @override
  String get homeWeekDone => 'Bu haftanın planı tamamlandı';

  @override
  String get myGoal => 'Hedefim';
}
