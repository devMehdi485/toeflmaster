// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'Beranda';

  @override
  String get navPractice => 'Latihan';

  @override
  String get navCoach => 'Pelatih AI';

  @override
  String get navStats => 'Kemajuan';

  @override
  String get navSettings => 'Setelan';

  @override
  String get actionContinue => 'Lanjutkan';

  @override
  String get actionNext => 'Berikutnya';

  @override
  String get actionPrevious => 'Sebelumnya';

  @override
  String get actionSubmit => 'Kirim';

  @override
  String get actionCancel => 'Batal';

  @override
  String get actionRetry => 'Coba lagi';

  @override
  String get actionStart => 'Mulai';

  @override
  String get actionSkip => 'Lewati';

  @override
  String get backToDashboard => 'Kembali ke beranda';

  @override
  String get pedagogicalEstimate => 'Estimasi pedagogis';

  @override
  String get notOfficial => 'Estimasi pedagogis • Tidak resmi';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'Sekitar $score / 120 (skala 2026)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return 'Level $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'Lv. $level/5';
  }

  @override
  String get adaptive => 'Adaptif';

  @override
  String get quitTitle => 'Keluar dari latihan ini?';

  @override
  String get quitBody => 'Jawaban Anda tidak akan disimpan.';

  @override
  String get quitLeave => 'Keluar';

  @override
  String get quitStay => 'Tetap di sini';

  @override
  String get loadError => 'Konten tidak dapat dimuat.';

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
      'Lengkapi huruf yang hilang pada kata-kata dalam sebuah paragraf.';

  @override
  String get taskDescReadDailyLife =>
      'Teks singkat sehari-hari: pengumuman, pesan, jadwal.';

  @override
  String get taskDescReadAcademicPassage =>
      'Teks akademik sekitar 200 kata, 5 soal.';

  @override
  String get taskDescListenChooseResponse =>
      'Dengarkan satu kalimat lalu pilih tanggapan terbaik.';

  @override
  String get taskDescListenConversation => 'Percakapan singkat, 2 soal.';

  @override
  String get taskDescListenAnnouncement =>
      'Pengumuman kampus atau kelas, 2 soal.';

  @override
  String get taskDescListenAcademicTalk => 'Kuliah singkat, 4 soal.';

  @override
  String get taskDescBuildSentence =>
      'Susun kata-kata menjadi tanggapan yang benar.';

  @override
  String get taskDescWriteEmail => 'Tulis email dalam 7 menit.';

  @override
  String get taskDescAcademicDiscussion =>
      'Ikuti diskusi kelas dalam 10 menit.';

  @override
  String get taskDescListenAndRepeat =>
      'Ulangi 7 kalimat persis seperti yang Anda dengar.';

  @override
  String get taskDescTakeInterview =>
      'Jawab 4 pertanyaan wawancara, masing-masing 45 detik.';

  @override
  String get blockerTimeManagement => 'Manajemen waktu';

  @override
  String get blockerFluency => 'Kelancaran';

  @override
  String get blockerArgumentation => 'Argumentasi';

  @override
  String get blockerOrganization => 'Organisasi';

  @override
  String get blockerVocabulary => 'Kosakata';

  @override
  String get blockerGrammar => 'Tata bahasa';

  @override
  String get blockerDetailComprehension => 'Pemahaman detail';

  @override
  String get blockerInference => 'Inferensi';

  @override
  String get blockerSocialConventions => 'Nada dan konvensi';

  @override
  String get blockerIntelligibility => 'Kejelasan ucapan';

  @override
  String get blockerTipTimeManagement =>
      'Waktu Anda sering habis atau Anda terburu-buru di akhir. Berlatihlah dengan timer dan lanjutkan saat sebuah soal menghambat Anda.';

  @override
  String get blockerTipFluency =>
      'Jeda dan kata pengisi membuat jawaban Anda terlalu pendek. Latih diri berbicara sepanjang waktu tanpa berhenti.';

  @override
  String get blockerTipArgumentation =>
      'Nyatakan posisi yang jelas, lalu dukung dengan satu alasan dan satu contoh konkret.';

  @override
  String get blockerTipOrganization =>
      'Hubungkan gagasan dengan kata penghubung dan jaga satu gagasan utama per kalimat.';

  @override
  String get blockerTipVocabulary =>
      'Kata yang tidak dikenal menghambat pemahaman Anda. Pelajari kata dalam konteks dan gunakan sinonim.';

  @override
  String get blockerTipGrammar =>
      'Kesalahan tata bahasa menurunkan akurasi Anda. Periksa bentuk kata kerja, kesesuaian, dan urutan kata.';

  @override
  String get blockerTipDetailComprehension =>
      'Anda melewatkan detail tertentu. Temukan kalimat persis yang menjawab sebelum memilih.';

  @override
  String get blockerTipInference =>
      'Makna tersirat menyulitkan Anda. Tanyakan apa yang disiratkan pembicara, bukan hanya apa yang dikatakan.';

  @override
  String get blockerTipSocialConventions =>
      'Sesuaikan nada dengan pembaca: salam pembuka, permintaan yang sopan, dan penutup.';

  @override
  String get blockerTipIntelligibility =>
      'Beberapa kata tidak dikenali. Bicaralah dengan jelas dan dengan tempo yang stabil.';

  @override
  String get focusTargetedDrill => 'Latihan terarah';

  @override
  String get focusGuidedPractice => 'Latihan terpandu';

  @override
  String get focusCoachTask => 'Tugas yang dinilai pelatih';

  @override
  String get focusTimedSection => 'Bagian berwaktu';

  @override
  String get focusReview => 'Ulasan mingguan';

  @override
  String hello(String name) {
    return 'Halo, $name';
  }

  @override
  String get helloNoName => 'Halo';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Belajar $count hari berturut-turut',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'Skor Ganda Perkiraan';

  @override
  String get noScoreYet =>
      'Ikuti tes level untuk mendapatkan perkiraan pertama Anda.';

  @override
  String get notAssessed => 'Belum dinilai';

  @override
  String get markDayDone => 'Tandai selesai';

  @override
  String get practiceTitle => 'Latihan Keterampilan';

  @override
  String get practiceForYou => 'Rekomendasi untuk Anda';

  @override
  String get modeGuided => 'Latihan Terpandu';

  @override
  String get modeTimed => 'Bagian Berwaktu';

  @override
  String get guidedHelp =>
      'Petunjuk, transkrip, dan penjelasan setelah setiap jawaban.';

  @override
  String get timedHelp =>
      'Waktu resmi. Reading dan Listening menyesuaikan antara Modul 1 dan Modul 2.';

  @override
  String startSection(String skill) {
    return 'Mulai Bagian $skill';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'Sekitar $minutes mnt • $items tugas';
  }

  @override
  String get coachBadge => 'Pelatih AI';

  @override
  String questionOf(int current, int total) {
    return 'Soal $current dari $total';
  }

  @override
  String get showHint => 'Tampilkan Petunjuk';

  @override
  String get hint => 'Petunjuk';

  @override
  String get answerCorrect => 'Benar';

  @override
  String get answerIncorrect => 'Belum tepat';

  @override
  String get explanation => 'Penjelasan';

  @override
  String blockerLabel(String blocker) {
    return 'Titik lemah: $blocker';
  }

  @override
  String get checkAnswer => 'Periksa';

  @override
  String get seeResults => 'Lihat Hasil';

  @override
  String get timeLeft => 'Sisa waktu';

  @override
  String get completeWordsInstruction =>
      'Lengkapi huruf yang hilang untuk menyelesaikan teks.';

  @override
  String gapSemantics(String start) {
    return 'Huruf yang hilang setelah $start';
  }

  @override
  String get playAudio => 'Putar';

  @override
  String get pauseAudio => 'Jeda';

  @override
  String get replayAudio => 'Putar ulang';

  @override
  String get listenOnce =>
      'Mode berwaktu: Anda hanya bisa mendengarkan sekali.';

  @override
  String speedLabel(String value) {
    return 'Kecepatan ${value}x';
  }

  @override
  String get viewTranscript => 'Lihat Transkrip (Mode Terpandu)';

  @override
  String get hideTranscript => 'Sembunyikan transkrip';

  @override
  String get listenFirst => 'Dengarkan audionya, lalu jawab pertanyaannya.';

  @override
  String get nowPlaying => 'Sedang diputar…';

  @override
  String get audioDone => 'Audio selesai';

  @override
  String get ttsUnavailable =>
      'Audio gagal diputar. Periksa mesin teks-ke-ucapan di setelan ponsel.';

  @override
  String get buildSentenceInstruction =>
      'Ketuk kata-kata secara berurutan untuk melengkapi tanggapan. Ada satu kata yang tidak terpakai.';

  @override
  String get clearAnswer => 'Hapus';

  @override
  String itemOf(int current, int total) {
    return 'Item $current dari $total';
  }

  @override
  String get yourAnswer => 'Jawaban Anda';

  @override
  String get correctAnswer => 'Jawaban benar';

  @override
  String get noAnswer => 'Tidak ada jawaban';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kata',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words kata';
  }

  @override
  String get draftSaved => 'Draf disimpan di ponsel';

  @override
  String get submitToCoach => 'Kirim untuk Analisis Pelatih AI';

  @override
  String get emailTo => 'Kepada';

  @override
  String get emailSubject => 'Subjek';

  @override
  String get inYourEmail => 'Dalam email Anda:';

  @override
  String get writeHere => 'Mulai menulis…';

  @override
  String get professorQuestion => 'Pertanyaan dosen';

  @override
  String get classmates => 'Teman sekelas';

  @override
  String get submitEmptyTitle => 'Kirim jawaban yang pendek?';

  @override
  String get submitEmptyBody =>
      'Jawaban Anda lebih pendek dari panjang yang disarankan. Jawaban pendek mendapat skor lebih rendah.';

  @override
  String get repeatInstruction =>
      'Dengarkan setiap kalimat, lalu ulangi persis seperti yang Anda dengar.';

  @override
  String sentenceOf(int current, int total) {
    return 'Kalimat $current dari $total';
  }

  @override
  String get listenNow => 'Dengarkan…';

  @override
  String get recordingTapToFinish => 'Merekam… Ketuk untuk selesai';

  @override
  String get sttReady => 'Pengenalan Suara Lokal Siap';

  @override
  String get sttUnavailable =>
      'Pengenalan suara tidak tersedia. Izinkan akses mikrofon dan pasang paket suara offline bahasa Inggris.';

  @override
  String get weHeard => 'Yang kami dengar';

  @override
  String get missingWords => 'Kata yang terlewat';

  @override
  String get nothingHeard => 'Tidak ada yang dikenali.';

  @override
  String get interviewInstruction =>
      'Jawab setiap pertanyaan selengkap mungkin. Anda punya 45 detik per pertanyaan.';

  @override
  String get getReady => 'Bersiaplah…';

  @override
  String repeatScore(String score) {
    return 'Skor $score / 5';
  }

  @override
  String get modelAnswer => 'Jawaban contoh';

  @override
  String get resultsTitle => 'Hasil';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'Perkiraan Band';

  @override
  String levelUp(int level) {
    return 'Naik level: latihan berikutnya di level $level.';
  }

  @override
  String levelDown(int level) {
    return 'Level disesuaikan ke $level untuk pemantapan.';
  }

  @override
  String levelSame(int level) {
    return 'Tetap di level $level.';
  }

  @override
  String get reviewAnswers => 'Tinjau jawaban Anda';

  @override
  String get practiseAgain => 'Latihan Lagi';

  @override
  String get allCorrect => 'Semua jawaban benar.';

  @override
  String get feedbackTitle => 'Umpan Balik Pelatih AI';

  @override
  String get onDeviceBadge => 'Paket Analisis Offline';

  @override
  String get rulesBadge => 'Rubrik berbasis aturan';

  @override
  String taskScore(String score) {
    return 'Skor tugas $score / 5';
  }

  @override
  String get whatWentWell => 'Yang Sudah Baik';

  @override
  String get priorityImprovements => 'Perbaikan Prioritas';

  @override
  String get modelReformulation => 'Contoh Perbaikan';

  @override
  String get copy => 'Salin';

  @override
  String get copied => 'Disalin';

  @override
  String get addToPlan => 'Tambahkan ke Program Saya';

  @override
  String get addedToPlan => 'Program Anda kini berfokus pada prioritas ini.';

  @override
  String get feedbackLanguageNote =>
      'Jawaban contoh tetap dalam bahasa Inggris, bahasa tesnya.';

  @override
  String get coachTitle => 'Pelatih AI';

  @override
  String get coachIntro =>
      'Mengoreksi Writing dan Speaking Anda dengan kriteria TOEFL: kekuatan, 2–3 prioritas, dan jawaban contoh.';

  @override
  String get modelReady => 'Sudah diunduh & siap';

  @override
  String get modelNotInstalled => 'Belum diunduh';

  @override
  String modelDownloading(int percent) {
    return 'Mengunduh… $percent%';
  }

  @override
  String get modelErrorWifi =>
      'Hubungkan ke Wi-Fi untuk mengunduh, atau nonaktifkan “Hanya Wi-Fi”.';

  @override
  String get modelErrorFailed =>
      'Unduhan gagal. Periksa koneksi Anda lalu coba lagi.';

  @override
  String get modelErrorDevice =>
      'Ponsel ini tidak dapat menjalankan paket analisis offline. Rubrik berbasis aturan akan mengoreksi jawaban Anda.';

  @override
  String get usingRules =>
      'Selama paket belum siap, rubrik berbasis aturan mengoreksi jawaban Anda.';

  @override
  String get coachedTasks => 'Tugas yang dikoreksi';

  @override
  String get recurringBlockers => 'Titik lemah Anda yang berulang';

  @override
  String get noBlockers => 'Belum ada titik lemah yang terdeteksi.';

  @override
  String get recentFeedback => 'Umpan balik terbaru';

  @override
  String get noFeedback =>
      'Kirim tugas Writing atau Speaking untuk mendapatkan umpan balik pertama Anda.';

  @override
  String get downloadModel => 'Unduh Paket';

  @override
  String get welcomeTitle => 'Ketahui level TOEFL Anda';

  @override
  String get welcomeBody =>
      'Ikuti tes level sekali saja: tes ini mengukur keempat keterampilan dan membentuk program khusus untuk Anda, hingga hari ujian.';

  @override
  String get yourName => 'Nama depan Anda';

  @override
  String get diagnosticCardBody =>
      'Reading, Listening, Writing, dan Speaking dalam format TOEFL iBT 2026.';

  @override
  String partOf(int current, int total) {
    return 'Bagian $current dari $total';
  }

  @override
  String get diagnosticSaving => 'Menghitung titik awal Anda…';

  @override
  String get baselineTitle => 'Titik Awal Anda';

  @override
  String get diagnosticComplete => 'Tes Level Selesai';

  @override
  String get priorityBlocker => 'Titik Lemah Utama';

  @override
  String get startingLevels =>
      'Level awal untuk latihan adaptif sudah ditetapkan.';

  @override
  String get statsTitle => 'Kemajuan';

  @override
  String get scoreEvolution => 'Perkembangan Skor';

  @override
  String get last30Days => '30 hari terakhir';

  @override
  String get notEnoughData =>
      'Selesaikan beberapa sesi untuk melihat grafik Anda.';

  @override
  String get skillMastery => 'Penguasaan Keterampilan';

  @override
  String get recentSessions => 'Sesi Terbaru';

  @override
  String get showMore => 'Tampilkan lebih banyak';

  @override
  String get noSessions => 'Belum ada sesi.';

  @override
  String get today => 'Hari ini';

  @override
  String get yesterday => 'Kemarin';

  @override
  String targetBand(String band) {
    return 'Target $band';
  }

  @override
  String chartSemantics(String band) {
    return 'Band keseluruhan selama 30 hari terakhir, terbaru $band';
  }

  @override
  String get settingsTitle => 'Setelan';

  @override
  String get offlineCoach => 'Paket Analisis Offline';

  @override
  String get packStandardHint =>
      'Umpan balik terbaik. Cocok untuk ponsel dengan RAM 8 GB atau lebih.';

  @override
  String get packCompactHint =>
      'Paket lebih ringan untuk ponsel dengan memori lebih kecil.';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'Unduh hanya lewat Wi-Fi';

  @override
  String get verifyModel => 'Verifikasi';

  @override
  String get removeModel => 'Hapus';

  @override
  String get removeModelConfirm =>
      'Hapus paket dari ponsel ini? Anda bisa mengunduhnya lagi nanti.';

  @override
  String get preferences => 'Preferensi';

  @override
  String get language => 'Bahasa';

  @override
  String get languageSystem => 'Sistem';

  @override
  String get displayName => 'Nama depan';

  @override
  String get reminderTime => 'Pengingat belajar harian';

  @override
  String get explanationsInEnglish => 'Penjelasan dalam bahasa Inggris';

  @override
  String get explanationsInEnglishHint =>
      'Tampilkan petunjuk, penjelasan, dan umpan balik pelatih dalam bahasa Inggris, bukan dalam bahasa antarmuka. Tesnya selalu dalam bahasa Inggris.';

  @override
  String get ruleFallback => 'Koreksi cadangan berbasis aturan';

  @override
  String get ruleFallbackHint =>
      'Koreksi jawaban dengan rubrik saat model tidak tersedia.';

  @override
  String get about => 'Tentang';

  @override
  String versionLabel(String version) {
    return 'Versi $version';
  }

  @override
  String get trademark =>
      'TOEFL dan TOEFL iBT adalah merek dagang terdaftar milik ETS. TOEFL MASTER adalah aplikasi pendidikan independen yang tidak didukung atau disetujui oleh ETS.';

  @override
  String get estimateDisclaimer =>
      'Skor adalah estimasi pedagogis, bukan skor TOEFL resmi.';

  @override
  String get retakeDiagnostic => 'Ulangi tes level';

  @override
  String get resetProgress => 'Atur ulang kemajuan';

  @override
  String get resetConfirm => 'Hapus semua sesi, level, dan program Anda?';

  @override
  String get resetAction => 'Atur ulang';

  @override
  String moduleLabel(int module) {
    return 'Modul $module';
  }

  @override
  String get adaptiveEasier => 'Adaptif: Lebih mudah';

  @override
  String get adaptiveHarder => 'Adaptif: Lebih sulit';

  @override
  String get adaptiveSame => 'Adaptif: Level sama';

  @override
  String moduleComplete(int module) {
    return 'Modul $module selesai';
  }

  @override
  String get module2Intro =>
      'Modul 2 menyesuaikan dengan hasil Anda di Modul 1.';

  @override
  String get sectionComplete => 'Bagian selesai';

  @override
  String sectionBand(String skill) {
    return 'Bagian $skill';
  }

  @override
  String get showTable => 'Tampilkan tabel data';

  @override
  String get showChart => 'Tampilkan grafik';

  @override
  String get progressHeader => 'Kemajuan';

  @override
  String get modelChoiceLabel => 'Versi paket';

  @override
  String get nameNotSet => 'Belum diatur';

  @override
  String get actionSave => 'Simpan';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'Pelatih pribadi Anda untuk TOEFL iBT';

  @override
  String get loginTitle => 'Selamat datang';

  @override
  String get loginBody =>
      'Masuk dengan akun Google Anda untuk memulai. Kemajuan dan rencana Anda tetap aman dan mengikuti Anda di setiap ponsel.';

  @override
  String get loginBenefitSync =>
      'Kemajuan tersimpan dan disinkronkan di semua ponsel Anda';

  @override
  String get loginBenefitPlan => 'Program khusus untuk Anda, hingga hari ujian';

  @override
  String get loginBenefitAlerts =>
      'Diberi tahu begitu ada latihan dan pelajaran baru';

  @override
  String get loginOffline =>
      'Tidak ada koneksi internet. Masuk memerlukan internet; setelah itu aplikasi juga berfungsi secara offline.';

  @override
  String get sessionExpired =>
      'Sesi Anda telah berakhir. Silakan masuk lagi: kemajuan Anda di ponsel ini tetap tersimpan.';

  @override
  String get accountHeader => 'Akun & Sinkronisasi';

  @override
  String get signInGoogle => 'Lanjutkan dengan Google';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'Gagal masuk: $reason';
  }

  @override
  String get syncNow => 'Sinkronkan sekarang';

  @override
  String syncLast(String time) {
    return 'Sinkronisasi terakhir: $time';
  }

  @override
  String get syncNever => 'Belum disinkronkan';

  @override
  String get syncRunning => 'Menyinkronkan…';

  @override
  String get syncOffline =>
      'Offline. Pekerjaan Anda tersimpan di ponsel ini dan akan disinkronkan nanti.';

  @override
  String get syncFailed =>
      'Sinkronisasi gagal. Akan dicoba lagi secara otomatis.';

  @override
  String get signOut => 'Keluar';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count hasil belum sampai ke server. Jika Anda keluar sekarang, hasil tersebut akan dihapus dari ponsel ini.',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'Tetap keluar';

  @override
  String get deleteAccount => 'Hapus akun saya';

  @override
  String get deleteAccountConfirm =>
      'Hapus akun Anda dan semua kemajuan Anda dari server kami? Tindakan ini tidak dapat dibatalkan.';

  @override
  String get deleteAccountFailed =>
      'Akun tidak dapat dihapus. Periksa koneksi Anda lalu coba lagi.';

  @override
  String get resetNeedsNetwork =>
      'Hubungkan ke internet untuk mengatur ulang kemajuan akun Anda.';

  @override
  String get notificationsTitle => 'Notifikasi';

  @override
  String get notificationsEmpty =>
      'Belum ada notifikasi. Pelajaran dan latihan baru akan muncul di sini.';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifikasi, $count belum dibaca',
      zero: 'Notifikasi',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'Buka';

  @override
  String get newContentTitle => 'Konten baru tersedia';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item baru sudah siap.',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'Pelajaran';

  @override
  String get coursesEmpty =>
      'Belum ada pelajaran. Pelajaran diunduh otomatis saat Anda online.';

  @override
  String get coursesEntry => 'Pelajaran & Metode';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pelajaran, dapat dibaca offline',
      zero: 'Diunduh saat Anda online',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'Posisi yang jelas';

  @override
  String get fbClearPositionBody =>
      'Anda menyatakan sikap sejak awal, sehingga kontribusi Anda mudah diikuti.';

  @override
  String get fbJoinDiscussionTitle => 'Anda ikut berdiskusi';

  @override
  String get fbJoinDiscussionBody =>
      'Merujuk unggahan teman sekelas menunjukkan bahwa Anda ikut dalam percakapan yang nyata.';

  @override
  String get fbConcreteSupportTitle => 'Dukungan konkret';

  @override
  String get fbConcreteSupportBody =>
      'Contoh atau detail Anda membuat argumennya meyakinkan.';

  @override
  String get fbEveryPointCoveredTitle => 'Semua poin terjawab';

  @override
  String get fbEveryPointCoveredBody =>
      'Email Anda menjawab setiap hal yang diminta tugas.';

  @override
  String get fbPoliteRequestsTitle => 'Permintaan yang sopan';

  @override
  String get fbPoliteRequestsBody =>
      'Ungkapan seperti “Could you…” menjaga nada yang sesuai untuk pembaca.';

  @override
  String get fbLinkedIdeasTitle => 'Gagasan yang terhubung';

  @override
  String get fbLinkedIdeasBody =>
      'Anda memakai beberapa kata transisi yang berbeda untuk menghubungkan kalimat.';

  @override
  String get fbWellDevelopedTitle => 'Dikembangkan dengan baik';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words kata',
    );
    return 'Dengan $_temp0, Anda melampaui batas minimum tugas ini.';
  }

  @override
  String get fbCompletedTaskTitle => 'Anda menyelesaikan tugasnya';

  @override
  String get fbCompletedTaskBody =>
      'Menulis jawaban lengkap di bawah tekanan waktu adalah langkah pertama; sekarang mari kita perkuat.';

  @override
  String get fbCoverBulletsTitle => 'Bahas setiap poin';

  @override
  String get fbCoverBulletsBody =>
      'Penilai memeriksa apakah email melakukan ketiga hal yang diminta. Berikan setidaknya satu kalimat untuk masing-masing.';

  @override
  String get fbOpenGreetingTitle => 'Awali dengan salam';

  @override
  String get fbOpenGreetingBody =>
      'Mulailah dengan “Dear…” atau “Hi…” diikuti nama atau jabatan pembaca.';

  @override
  String get fbCloseEmailTitle => 'Tutup email dengan baik';

  @override
  String get fbCloseEmailBody =>
      'Akhiri dengan kalimat seperti “Thank you for your help. Best regards,” lalu nama Anda.';

  @override
  String get fbOpinionFirstTitle => 'Nyatakan pendapat di awal';

  @override
  String get fbOpinionFirstBody =>
      'Awali dengan satu kalimat yang menjawab pertanyaan dosen, misalnya “I believe…”.';

  @override
  String get fbAddExampleTitle => 'Tambahkan contoh spesifik';

  @override
  String get fbAddExampleBody =>
      'Dukung alasan utama Anda dengan satu kasus konkret yang diawali “For example”.';

  @override
  String get fbRespondClassmateTitle => 'Tanggapi teman sekelas';

  @override
  String fbRespondClassmateBody(String name) {
    return 'Sebutkan gagasan $name, lalu setujui atau jelaskan mengapa Anda melihatnya secara berbeda.';
  }

  @override
  String get fbDevelopAnswerTitle => 'Kembangkan jawaban Anda';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words kata',
    );
    return 'Usahakan minimal $_temp0: tambahkan alasan dan jelaskan mengapa itu penting.';
  }

  @override
  String get fbVaryTransitionsTitle => 'Variasikan kata transisi';

  @override
  String fbVaryTransitionsBody(String word) {
    return 'Anda mengulang “$word”. Selingi dengan “In addition”, “Consequently”, atau “As a result”.';
  }

  @override
  String get fbCapitalizationTitle => 'Periksa huruf kapital';

  @override
  String get fbCapitalizationBody =>
      'Awali setiap kalimat dengan huruf kapital dan selalu tulis “I” dengan huruf kapital.';

  @override
  String get fbBroadenVocabularyTitle => 'Perluas kosakata Anda';

  @override
  String get fbBroadenVocabularyBody =>
      'Beberapa kata sering muncul berulang. Gunakan sinonim untuk menunjukkan keragaman.';

  @override
  String get fbConversationalPaceTitle => 'Tempo percakapan';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm kata',
    );
    return 'Sekitar $_temp0 per menit: alami dan mudah diikuti.';
  }

  @override
  String get fbPersonalExamplesTitle => 'Contoh pribadi';

  @override
  String get fbPersonalExamplesBody =>
      'Anda mendukung jawaban dengan pengalaman sendiri, seperti yang diminta wawancara.';

  @override
  String get fbClearOpinionsTitle => 'Pendapat yang jelas';

  @override
  String get fbClearOpinionsBody =>
      'Saat ditanya pendapat, Anda menyatakannya langsung sebelum menjelaskan.';

  @override
  String get fbFewHesitationsTitle => 'Sedikit keraguan';

  @override
  String get fbFewHesitationsBody =>
      'Kata pengisi seperti “um” jarang muncul dan tidak mengganggu makna.';

  @override
  String get fbAnsweredEveryTitle => 'Anda menjawab semua pertanyaan';

  @override
  String get fbAnsweredEveryBody =>
      'Menjaga percakapan tetap berjalan di bawah tekanan waktu adalah keterampilan inti. Terus berlatih dengan suara keras setiap hari.';

  @override
  String get fbUseFullTimeTitle => 'Gunakan 45 detik penuh';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds detik',
    );
    return 'Anda berbicara sekitar $_temp0 per pertanyaan. Tambahkan alasan dan contoh di setiap jawaban.';
  }

  @override
  String get fbBuildFluencyTitle => 'Tingkatkan kelancaran';

  @override
  String get fbBuildFluencyBody =>
      'Tempo Anda lambat. Latih kalimat pembuka seperti “The main reason is…” sampai keluar dengan sendirinya.';

  @override
  String get fbReduceFillersTitle => 'Kurangi kata pengisi';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kata pengisi',
    );
    return 'Kami menghitung $_temp0. Jeda hening yang singkat terdengar lebih percaya diri daripada “um”.';
  }

  @override
  String get fbGiveExamplesTitle => 'Berikan contoh';

  @override
  String get fbGiveExamplesBody =>
      'Pertanyaan pertama menanyakan pengalaman Anda: ceritakan satu momen spesifik untuk masing-masing.';

  @override
  String get fbLinkIdeasTitle => 'Hubungkan gagasan Anda';

  @override
  String get fbLinkIdeasBody =>
      'Gunakan kata penghubung seperti “because”, “for example”, dan “on the other hand” di antara kalimat.';

  @override
  String get fbFirstAttemptTitle => 'Percobaan pertama';

  @override
  String get fbFirstAttemptBody =>
      'Kali ini hampir tidak ada yang bisa dinilai. Coba lagi dan tulis atau ucapkan sebanyak mungkin.';

  @override
  String get fbFullAnswerTitle => 'Berikan jawaban lengkap';

  @override
  String get fbFullAnswerBody =>
      'Jawaban kosong atau sangat pendek mendapat skor 0. Mulailah dengan satu kalimat yang menjawab pertanyaan.';

  @override
  String get fbUseModelTitle => 'Manfaatkan jawaban contoh';

  @override
  String get fbUseModelBody =>
      'Bacakan perbaikan di bawah dengan suara keras, lalu coba tugasnya lagi dengan kata-kata Anda sendiri.';

  @override
  String get fbVaryStructureTitle => 'Variasikan struktur kalimat';

  @override
  String get fbVaryStructureBody =>
      'Padukan kalimat pendek dengan kalimat yang lebih panjang yang memakai “although”, “which”, atau “because”.';

  @override
  String get fbPreciseWordsTitle => 'Gunakan kata yang lebih tepat';

  @override
  String get fbPreciseWordsBody =>
      'Ganti kata umum seperti “good” atau “things” dengan kosakata yang tepat.';

  @override
  String get criterionElaboration => 'Elaborasi';

  @override
  String get criterionLanguageRange => 'Keragaman bahasa';

  @override
  String get criterionAccuracy => 'Akurasi';

  @override
  String get criterionSocialConventions => 'Konvensi sosial';

  @override
  String get criterionPaceFluency => 'Tempo & kelancaran';

  @override
  String get analysisTitle => 'Analisis jawaban';

  @override
  String get analysisStepPrepare => 'Menyiapkan jawaban Anda';

  @override
  String get analysisStepSend => 'Mengirim jawaban Anda';

  @override
  String get analysisStepAnalyse => 'Memeriksa tata bahasa dan struktur';

  @override
  String get analysisStepAnalyseDevice =>
      'Memeriksa tata bahasa dan struktur di ponsel ini';

  @override
  String get analysisStepPlan => 'Memperbarui program Anda';

  @override
  String get analysisStepSave => 'Menyimpan hasil Anda';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: 'Ada $ahead jawaban dalam antrean sebelum jawaban Anda.',
      zero: 'Jawaban Anda adalah yang berikutnya.',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'Tidak ada koneksi. Analisis dimulai begitu Anda kembali online.';

  @override
  String get analysisFailedBody =>
      'Analisis tidak dapat diselesaikan. Coba lagi, atau gunakan estimasi instan.';

  @override
  String get analysisCancelled =>
      'Analisis dibatalkan. Jawaban ini tidak disimpan.';

  @override
  String get analysisReadyTitle => 'Umpan balik Anda sudah siap';

  @override
  String analysisReadyBody(String task) {
    return '$task: lihat skor dan koreksi Anda.';
  }

  @override
  String get analysisCancelTitle => 'Batalkan analisis ini?';

  @override
  String get analysisCancelBody =>
      'Jawaban ini tidak akan dinilai atau disimpan di riwayat Anda.';

  @override
  String get analysisKeep => 'Lanjutkan analisis';

  @override
  String get analysisCancel => 'Batalkan analisis';

  @override
  String get analysisUseEstimate => 'Gunakan estimasi instan';

  @override
  String get analysisOpenFeedback => 'Lihat umpan balik';

  @override
  String get analysisBackground => 'Lanjutkan di latar belakang';

  @override
  String get analysisLimitReached =>
      'Anda sudah memakai jatah analisis hari ini di server, jadi jawaban ini dinilai di ponsel ini.';

  @override
  String get analysisBackgroundHint =>
      'Anda bisa meninggalkan layar ini dan terus berlatih. Kami akan memberi tahu Anda begitu umpan balik siap.';

  @override
  String get analysisNotFound => 'Analisis ini tidak tersedia lagi.';

  @override
  String get analysisStripWaiting => 'Analisis menunggu koneksi';

  @override
  String get analysingShort => 'Menganalisis…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Menganalisis $count jawaban',
      one: 'Menganalisis jawaban Anda',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      'Estimasi keseluruhan Anda muncul setelah jawaban Writing dan Speaking Anda dianalisis. Anda bisa meninggalkan layar ini; kami akan memberi tahu Anda.';

  @override
  String get sectionPendingBody =>
      'Skor bagian ini muncul setelah jawaban Anda dianalisis. Anda bisa meninggalkan layar ini; kami akan memberi tahu Anda.';

  @override
  String get engineBadge => 'Mesin Analisis Pedagogis';

  @override
  String get engineNote =>
      'Jawaban Writing Anda dan transkrip jawaban Speaking Anda dikirim ke server kami, tempat mesin analisis pedagogis menilainya. Suara Anda tidak pernah dikirim. Tanpa koneksi, Paket Analisis Offline mengambil alih jika sudah diunduh; jika belum, analisis menunggu sampai Anda kembali online.';

  @override
  String get signingIn => 'Sedang masuk…';

  @override
  String get micStarting => 'Menyalakan mikrofon…';

  @override
  String get sessionTitle => 'Sesi Hari Ini';

  @override
  String sessionStart(String duration) {
    return 'Mulai sesi $duration';
  }

  @override
  String get sessionAgain => 'Sesi lagi';

  @override
  String get sessionSheetTitle => 'Berapa banyak waktu Anda?';

  @override
  String get sessionSheetHint =>
      'Sesi menyesuaikan dengan waktu Anda. Pilihan Anda disimpan untuk lain kali.';

  @override
  String get sessionFlash => 'Kilat';

  @override
  String get sessionStandard => 'Standar';

  @override
  String get sessionFull => 'Lengkap';

  @override
  String get sessionFlashHint =>
      '2 atau 3 latihan singkat untuk titik lemah Anda';

  @override
  String get sessionStandardHint =>
      'Satu modul penuh untuk keterampilan hari ini, lalu ulasan singkat';

  @override
  String get sessionFullHint =>
      'Modul berwaktu seperti saat tes, dengan satu tugas Writing atau Speaking';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count latihan',
    );
    return '$_temp0 • sekitar $minutes mnt';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'Disusun dari hari ke-$day rencana Anda: $skill';
  }

  @override
  String get sessionDoneTitle => 'Sesi selesai';

  @override
  String get sessionXpPending =>
      'XP untuk jawaban Writing dan Speaking ditambahkan saat umpan baliknya siap.';

  @override
  String minutesShort(int minutes) {
    return '$minutes mnt';
  }

  @override
  String hoursShort(int hours) {
    return '$hours jam';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ujian $days hari lagi',
      one: 'Ujian besok',
      zero: 'Ujian hari ini',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'Mode intensif';

  @override
  String get intensiveNote =>
      'Mode intensif: setiap latihan berwaktu, seperti saat tes.';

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
    return 'Level $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return '$xp XP lagi menuju level $level';
  }

  @override
  String xpToTier(int xp, String tier) {
    return '$xp XP lagi menuju $tier';
  }

  @override
  String get goalTitle => 'Target harian';

  @override
  String get goalReached => 'Target harian tercapai';

  @override
  String goalProgress(int xp, int goal) {
    return '$xp / $goal XP hari ini';
  }

  @override
  String get tierFoundations => 'Dasar';

  @override
  String get tierIntermediate => 'Menengah';

  @override
  String get tierAdvanced => 'Mahir';

  @override
  String get tierExpert => 'Ahli';

  @override
  String get tierMastery => 'Penguasaan';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier, tingkat penguasaan $index dari 5';
  }

  @override
  String get badgeFirstSteps => 'Langkah Pertama';

  @override
  String get badgeFirstStepsHint => 'Selesaikan latihan pertama Anda.';

  @override
  String get badgeDiagnostic => 'Titik Awal';

  @override
  String get badgeDiagnosticHint => 'Selesaikan tes level.';

  @override
  String get badgeAllSkills => 'Serba Bisa';

  @override
  String get badgeAllSkillsHint =>
      'Latih masing-masing dari keempat keterampilan setidaknya sekali.';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Hari Beruntun',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Belajar $count hari berturut-turut. Satu hari istirahat per minggu tidak memutus rangkaian.',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'Sempurna';

  @override
  String get badgeFlawlessHint =>
      'Raih semua poin di latihan bernilai minimal 5 poin.';

  @override
  String get badgeCoached => '10 Ulasan Pelatih';

  @override
  String get badgeCoachedHint =>
      'Kirim 10 jawaban Writing atau Speaking untuk mendapat umpan balik.';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'Kumpulkan total $xp XP.';
  }

  @override
  String get badgeAdvanced => 'Tingkat Mahir';

  @override
  String get badgeAdvancedHint => 'Capai tingkat Mahir di satu keterampilan.';

  @override
  String get badgeMastery => 'Penguasaan Penuh';

  @override
  String get badgeMasteryHint =>
      'Capai tingkat Penguasaan di satu keterampilan.';

  @override
  String badgeBand(String band) {
    return 'Band $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'Capai perkiraan keseluruhan $band.';
  }

  @override
  String get badgeGoal => 'Pekan Konsisten';

  @override
  String get badgeGoalHint => 'Capai target harian Anda pada 7 hari berbeda.';

  @override
  String get badgeEarned => 'Didapat';

  @override
  String get badgeLocked => 'Belum didapat';

  @override
  String get badgesTitle => 'Lencana';

  @override
  String badgesCount(int count, int total) {
    return '$count dari $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'Level $level tercapai';
  }

  @override
  String get rewardLevelBody =>
      'Belajar rutin membuahkan hasil. Latihan yang lebih sulit memberi lebih banyak XP.';

  @override
  String rewardTierTitle(String tier) {
    return 'Tingkat $tier tercapai';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: Anda naik satu tingkat penguasaan.';
  }

  @override
  String rewardGoalBody(int xp) {
    return '$xp XP hari ini. Kembali besok untuk menjaga rangkaian Anda.';
  }

  @override
  String get rewardAlso => 'Juga didapat';

  @override
  String get studyHeader => 'Belajar';

  @override
  String get examDate => 'Tanggal ujian';

  @override
  String get sessionLengthSetting => 'Durasi sesi biasanya';

  @override
  String reminderHint(String time) {
    return 'Notifikasi pukul $time pada hari Anda belum belajar.';
  }

  @override
  String get reminderAt => 'Jam pengingat';

  @override
  String get soundHeader => 'Suara';

  @override
  String get soundEffects => 'Efek suara';

  @override
  String get soundEffectsHint =>
      'Suara lembut untuk jawaban benar, modul selesai, dan level baru.';

  @override
  String get studyMusic => 'Musik fokus';

  @override
  String get studyMusicHint =>
      'Musik lo-fi ringan selama latihan. Musik berhenti sejenak saat audio Listening dan saat Anda berbicara.';

  @override
  String get reminderChannel => 'Pengingat belajar';

  @override
  String get reminderChannelHint =>
      'Satu pengingat sehari, pada jam yang Anda pilih.';

  @override
  String get reminderTitle => 'Sesi TOEFL Anda sudah siap';

  @override
  String reminderBody(String duration) {
    return 'Sesi $duration hari ini membuat Anda terus maju.';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Jaga rangkaian $count hari Anda: sesi singkat sudah cukup.',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ujian $days hari lagi: sesi hari ini sudah siap.',
      one: 'Ujian besok: sesi hari ini sudah siap.',
      zero: 'Hari ujian: ulasan ringan sudah cukup. Semoga sukses!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'Selamat datang kembali';

  @override
  String get diagnosticResumeBody =>
      'Tes level Anda dijeda. Jawaban Anda sudah tersimpan: lanjutkan dari bagian terakhir.';

  @override
  String diagnosticProgress(int done, int total) {
    return 'Latihan selesai: $done / $total';
  }

  @override
  String get diagnosticResume => 'Lanjutkan Tes';

  @override
  String get levelTestTitle => 'Tes Level';

  @override
  String get levelTestStart => 'Mulai Tes';

  @override
  String minutesAbout(int minutes) {
    return 'Sekitar $minutes mnt';
  }

  @override
  String get welcomeWhyLevel =>
      'Level Anda di masing-masing dari empat keterampilan';

  @override
  String get welcomeWhyProgram =>
      'Program yang disusun sesuai tanggal ujian Anda';

  @override
  String get welcomeWhyUnique =>
      'Tes yang dipilih khusus untuk Anda: tidak ada dua tes yang sama';

  @override
  String get diagnosticPauseTitle => 'Jeda tes?';

  @override
  String get diagnosticPauseBody =>
      'Jawaban Anda sudah tersimpan. Anda akan melanjutkan dari latihan ini, dengan pertanyaan yang sama.';

  @override
  String get diagnosticPauseStay => 'Lanjutkan';

  @override
  String get diagnosticPauseLeave => 'Jeda';

  @override
  String get buildMyProgram => 'Susun Program Saya';

  @override
  String get programFollowsAnalyses =>
      'Jawaban Writing dan Speaking Anda masih dianalisis. Program Anda akan memperhitungkannya begitu hasilnya siap.';

  @override
  String get goalDateTitle => 'Kapan ujian Anda?';

  @override
  String get goalDateBody =>
      'Program Anda menghitung mundur hingga hari itu: metode lebih dulu, lalu simulasi lengkap di minggu-minggu terakhir.';

  @override
  String get goalDatePick => 'Pilih tanggal';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months bulan lagi',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'Belum ada tanggal';

  @override
  String get goalNoDateHint =>
      'Program Anda berjalan minggu demi minggu. Tambahkan tanggal setelah Anda mendaftar.';

  @override
  String get goalTargetTitle => 'Berapa skor target Anda?';

  @override
  String get goalTargetBody =>
      'Cek skor yang diminta universitas atau tempat kerja Anda, lalu pilih band tersebut.';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'Sekitar $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'Level Anda saat ini: $band';
  }

  @override
  String get goalTimeTitle => 'Berapa lama per hari?';

  @override
  String get goalTimeBody =>
      'Pilih durasi yang bisa Anda jalani setiap hari. Anda tetap bisa mengubahnya sebelum setiap sesi.';

  @override
  String get programCreate => 'Buat Program Saya';

  @override
  String get programUpdate => 'Perbarui Program Saya';

  @override
  String get programBuildingResults => 'Membaca hasil Anda…';

  @override
  String get programBuildingWeeks => 'Menyusun minggu-minggu Anda…';

  @override
  String get programBuildingReady => 'Program Anda sudah siap';

  @override
  String get programTitle => 'Program Saya';

  @override
  String get programEdit => 'Ubah target saya';

  @override
  String get programThisWeek => 'Minggu ini';

  @override
  String programWeekOf(int week, int total) {
    return 'Minggu $week dari $total';
  }

  @override
  String programFocus(String skill) {
    return 'Fokus minggu ini: $skill';
  }

  @override
  String get programUpcoming => 'Berikutnya';

  @override
  String get programCountdown => 'Hari menuju ujian Anda';

  @override
  String programExamOn(String date) {
    return 'Ujian pada $date';
  }

  @override
  String get programOpenTitle => 'Program Anda, minggu demi minggu';

  @override
  String get programOpenBody =>
      'Tambahkan tanggal ujian dan program akan menghitung mundur hingga hari itu.';

  @override
  String get programTodayBand => 'Saat ini';

  @override
  String get programGoalBand => 'Target';

  @override
  String programPace(String time) {
    return '$time per hari. Setiap sesi mengikuti rencana hari itu.';
  }

  @override
  String get programAmbitious =>
      'Target Anda cukup ambisius untuk sisa waktu yang ada. Jaga ritme yang stabil, atau undur tanggal ujian jika memungkinkan.';

  @override
  String get programReached =>
      'Anda sudah mencapai level target. Program akan menjaganya tetap stabil dan membangun margin aman.';

  @override
  String get phaseFoundations => 'Dasar';

  @override
  String get phaseStrengthening => 'Penguatan';

  @override
  String get phaseSimulation => 'Simulasi';

  @override
  String get phaseFinalStretch => 'Tahap akhir';

  @override
  String get phaseFoundationsHint =>
      'Latihan terpandu singkat pada keterampilan terlemah Anda, untuk mempelajari metodenya.';

  @override
  String get phaseStrengtheningHint =>
      'Latihan lebih panjang dan bagian berwaktu, disertai ulasan kesalahan Anda.';

  @override
  String get phaseSimulationHint =>
      'Kondisi ujian: bagian berwaktu dan satu tes simulasi lengkap setiap minggu.';

  @override
  String get phaseFinalStretchHint =>
      'Latihan ringan dan rutin agar Anda datang dalam kondisi segar dan percaya diri.';

  @override
  String get homeWeekDone => 'Rencana minggu ini selesai';

  @override
  String get myGoal => 'Target saya';
}
