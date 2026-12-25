// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'Главная';

  @override
  String get navPractice => 'Практика';

  @override
  String get navCoach => 'ИИ-коуч';

  @override
  String get navStats => 'Прогресс';

  @override
  String get navSettings => 'Настройки';

  @override
  String get actionContinue => 'Продолжить';

  @override
  String get actionNext => 'Далее';

  @override
  String get actionPrevious => 'Назад';

  @override
  String get actionSubmit => 'Отправить';

  @override
  String get actionCancel => 'Отмена';

  @override
  String get actionRetry => 'Повторить';

  @override
  String get actionStart => 'Начать';

  @override
  String get actionSkip => 'Пропустить';

  @override
  String get backToDashboard => 'На главную';

  @override
  String get pedagogicalEstimate => 'Ориентировочная оценка';

  @override
  String get notOfficial => 'Ориентировочная оценка • Неофициально';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'Около $score / 120 (шкала 2026)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return 'Уровень $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'Ур. $level/5';
  }

  @override
  String get adaptive => 'Адаптивно';

  @override
  String get quitTitle => 'Выйти из упражнения?';

  @override
  String get quitBody => 'Ваши ответы не сохранятся.';

  @override
  String get quitLeave => 'Выйти';

  @override
  String get quitStay => 'Остаться';

  @override
  String get loadError => 'Не удалось загрузить материалы.';

  @override
  String get skillReading => 'Чтение';

  @override
  String get skillListening => 'Аудирование';

  @override
  String get skillWriting => 'Письмо';

  @override
  String get skillSpeaking => 'Говорение';

  @override
  String get taskDescCompleteTheWords =>
      'Допишите недостающие буквы в словах абзаца.';

  @override
  String get taskDescReadDailyLife =>
      'Короткие тексты из повседневной жизни: объявления, сообщения, расписания.';

  @override
  String get taskDescReadAcademicPassage =>
      'Академический текст примерно из 200 слов, 5 вопросов.';

  @override
  String get taskDescListenChooseResponse =>
      'Прослушайте фразу и выберите лучший ответ.';

  @override
  String get taskDescListenConversation => 'Короткий диалог, 2 вопроса.';

  @override
  String get taskDescListenAnnouncement =>
      'Объявление в кампусе или на занятии, 2 вопроса.';

  @override
  String get taskDescListenAcademicTalk => 'Короткая лекция, 4 вопроса.';

  @override
  String get taskDescBuildSentence =>
      'Расставьте слова по порядку, чтобы получился правильный ответ.';

  @override
  String get taskDescWriteEmail => 'Напишите письмо за 7 минут.';

  @override
  String get taskDescAcademicDiscussion =>
      'Примите участие в обсуждении на занятии за 10 минут.';

  @override
  String get taskDescListenAndRepeat =>
      'Повторите 7 предложений точно так, как вы их слышите.';

  @override
  String get taskDescTakeInterview =>
      'Ответьте на 4 вопроса интервью, по 45 секунд на каждый.';

  @override
  String get blockerTimeManagement => 'Распределение времени';

  @override
  String get blockerFluency => 'Беглость';

  @override
  String get blockerArgumentation => 'Аргументация';

  @override
  String get blockerOrganization => 'Структура';

  @override
  String get blockerVocabulary => 'Лексика';

  @override
  String get blockerGrammar => 'Грамматика';

  @override
  String get blockerDetailComprehension => 'Понимание деталей';

  @override
  String get blockerInference => 'Выводы из текста';

  @override
  String get blockerSocialConventions => 'Тон и нормы общения';

  @override
  String get blockerIntelligibility => 'Разборчивость речи';

  @override
  String get blockerTipTimeManagement =>
      'Вам не хватает времени или вы спешите в конце. Тренируйтесь с таймером и переходите дальше, если задание вас застопорило.';

  @override
  String get blockerTipFluency =>
      'Паузы и слова-паразиты сокращают ваши ответы. Тренируйтесь говорить всё отведённое время без остановок.';

  @override
  String get blockerTipArgumentation =>
      'Чётко обозначьте позицию, затем подкрепите её причиной и конкретным примером.';

  @override
  String get blockerTipOrganization =>
      'Связывайте мысли связующими словами и держите одну главную мысль в предложении.';

  @override
  String get blockerTipVocabulary =>
      'Незнакомые слова мешают пониманию. Учите слова в контексте и используйте синонимы.';

  @override
  String get blockerTipGrammar =>
      'Грамматические ошибки снижают точность. Проверяйте формы глаголов, согласование и порядок слов.';

  @override
  String get blockerTipDetailComprehension =>
      'Вы упускаете конкретные детали. Прежде чем выбрать, найдите предложение, в котором есть ответ.';

  @override
  String get blockerTipInference =>
      'Вас сбивает скрытый смысл. Спрашивайте себя, что говорящий имеет в виду, а не только что он говорит.';

  @override
  String get blockerTipSocialConventions =>
      'Подбирайте тон под адресата: приветствие, вежливые просьбы и завершение.';

  @override
  String get blockerTipIntelligibility =>
      'Некоторые слова не распознаны. Говорите чётко и в ровном темпе.';

  @override
  String get focusTargetedDrill => 'Точечная тренировка';

  @override
  String get focusGuidedPractice => 'Практика с подсказками';

  @override
  String get focusCoachTask => 'Задание с проверкой коуча';

  @override
  String get focusTimedSection => 'Раздел на время';

  @override
  String get focusReview => 'Повторение за неделю';

  @override
  String hello(String name) {
    return 'Здравствуйте, $name';
  }

  @override
  String get helloNoName => 'Здравствуйте';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count дней',
      few: '$count дня',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Учитесь $count дня подряд',
      many: 'Учитесь $count дней подряд',
      few: 'Учитесь $count дня подряд',
      one: 'Учитесь $count день подряд',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'Двойная оценка балла';

  @override
  String get noScoreYet =>
      'Пройдите тест уровня, чтобы получить первую оценку.';

  @override
  String get notAssessed => 'Не оценено';

  @override
  String get markDayDone => 'Отметить выполненным';

  @override
  String get practiceTitle => 'Тренировка навыков';

  @override
  String get practiceForYou => 'Рекомендуем вам';

  @override
  String get modeGuided => 'С подсказками';

  @override
  String get modeTimed => 'Раздел на время';

  @override
  String get guidedHelp =>
      'Подсказки, расшифровки и объяснение после каждого ответа.';

  @override
  String get timedHelp =>
      'Официальное время. Чтение и аудирование адаптируются между модулем 1 и модулем 2.';

  @override
  String startSection(String skill) {
    return 'Начать раздел «$skill»';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'Около $minutes мин • заданий: $items';
  }

  @override
  String get coachBadge => 'ИИ-коуч';

  @override
  String questionOf(int current, int total) {
    return 'Вопрос $current из $total';
  }

  @override
  String get showHint => 'Показать подсказку';

  @override
  String get hint => 'Подсказка';

  @override
  String get answerCorrect => 'Верно';

  @override
  String get answerIncorrect => 'Не совсем';

  @override
  String get explanation => 'Объяснение';

  @override
  String blockerLabel(String blocker) {
    return 'Слабое место: $blocker';
  }

  @override
  String get checkAnswer => 'Проверить';

  @override
  String get seeResults => 'Смотреть результаты';

  @override
  String get timeLeft => 'Осталось времени';

  @override
  String get completeWordsInstruction =>
      'Допишите недостающие буквы, чтобы восстановить текст.';

  @override
  String gapSemantics(String start) {
    return 'Пропущенные буквы после $start';
  }

  @override
  String get playAudio => 'Воспроизвести';

  @override
  String get pauseAudio => 'Пауза';

  @override
  String get replayAudio => 'Прослушать снова';

  @override
  String get listenOnce => 'Режим на время: прослушать можно только один раз.';

  @override
  String speedLabel(String value) {
    return 'Скорость ${value}x';
  }

  @override
  String get viewTranscript => 'Показать расшифровку (режим с подсказками)';

  @override
  String get hideTranscript => 'Скрыть расшифровку';

  @override
  String get listenFirst => 'Прослушайте запись, затем ответьте на вопросы.';

  @override
  String get nowPlaying => 'Воспроизведение…';

  @override
  String get audioDone => 'Запись закончилась';

  @override
  String get ttsUnavailable =>
      'Не удалось воспроизвести звук. Проверьте синтезатор речи в настройках телефона.';

  @override
  String get buildSentenceInstruction =>
      'Нажимайте на слова по порядку, чтобы составить ответ. Одно слово лишнее.';

  @override
  String get clearAnswer => 'Очистить';

  @override
  String itemOf(int current, int total) {
    return 'Задание $current из $total';
  }

  @override
  String get yourAnswer => 'Ваш ответ';

  @override
  String get correctAnswer => 'Правильный ответ';

  @override
  String get noAnswer => 'Нет ответа';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count слова',
      many: '$count слов',
      few: '$count слова',
      one: '$count слово',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words слов';
  }

  @override
  String get draftSaved => 'Черновик сохранён на телефоне';

  @override
  String get submitToCoach => 'Отправить ИИ-коучу на анализ';

  @override
  String get emailTo => 'Кому';

  @override
  String get emailSubject => 'Тема';

  @override
  String get inYourEmail => 'В вашем письме:';

  @override
  String get writeHere => 'Начните писать…';

  @override
  String get professorQuestion => 'Вопрос преподавателя';

  @override
  String get classmates => 'Однокурсники';

  @override
  String get submitEmptyTitle => 'Отправить короткий ответ?';

  @override
  String get submitEmptyBody =>
      'Ваш ответ короче рекомендуемого. Короткие ответы получают меньше баллов.';

  @override
  String get repeatInstruction =>
      'Прослушайте каждое предложение и повторите его точно так, как услышали.';

  @override
  String sentenceOf(int current, int total) {
    return 'Предложение $current из $total';
  }

  @override
  String get listenNow => 'Слушайте…';

  @override
  String get recordingTapToFinish => 'Идёт запись… Нажмите, чтобы закончить';

  @override
  String get sttReady => 'Локальное распознавание речи готово';

  @override
  String get sttUnavailable =>
      'Распознавание речи недоступно. Разрешите доступ к микрофону и установите английский офлайн-пакет распознавания речи.';

  @override
  String get weHeard => 'Мы услышали';

  @override
  String get missingWords => 'Пропущенные слова';

  @override
  String get nothingHeard => 'Ничего не распознано.';

  @override
  String get interviewInstruction =>
      'Отвечайте на каждый вопрос как можно полнее. На каждый вопрос — 45 секунд.';

  @override
  String get getReady => 'Приготовьтесь…';

  @override
  String repeatScore(String score) {
    return 'Балл $score / 5';
  }

  @override
  String get modelAnswer => 'Образец ответа';

  @override
  String get resultsTitle => 'Результаты';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'Оценочный балл';

  @override
  String levelUp(int level) {
    return 'Новый уровень: следующие упражнения — уровня $level.';
  }

  @override
  String levelDown(int level) {
    return 'Уровень изменён на $level для закрепления.';
  }

  @override
  String levelSame(int level) {
    return 'Уровень $level сохранён.';
  }

  @override
  String get reviewAnswers => 'Разбор ваших ответов';

  @override
  String get practiseAgain => 'Потренироваться ещё';

  @override
  String get allCorrect => 'Все ответы верны.';

  @override
  String get feedbackTitle => 'Отзыв ИИ-коуча';

  @override
  String get onDeviceBadge => 'Пакет офлайн-анализа';

  @override
  String get rulesBadge => 'Оценка по правилам';

  @override
  String taskScore(String score) {
    return 'Оценка задания $score / 5';
  }

  @override
  String get whatWentWell => 'Что получилось хорошо';

  @override
  String get priorityImprovements => 'Что улучшить в первую очередь';

  @override
  String get modelReformulation => 'Образец переформулировки';

  @override
  String get copy => 'Копировать';

  @override
  String get copied => 'Скопировано';

  @override
  String get addToPlan => 'Добавить в мою программу';

  @override
  String get addedToPlan => 'Теперь ваша программа нацелена на эти приоритеты.';

  @override
  String get feedbackLanguageNote =>
      'Образец ответа остаётся на английском — языке экзамена.';

  @override
  String get coachTitle => 'ИИ-коуч';

  @override
  String get coachIntro =>
      'Проверяет письмо и говорение по критериям TOEFL: сильные стороны, 2–3 приоритета и образец ответа.';

  @override
  String get modelReady => 'Скачан и готов';

  @override
  String get modelNotInstalled => 'Не скачан';

  @override
  String modelDownloading(int percent) {
    return 'Скачивание… $percent%';
  }

  @override
  String get modelErrorWifi =>
      'Подключитесь к Wi-Fi, чтобы скачать, или отключите «Только по Wi-Fi».';

  @override
  String get modelErrorFailed =>
      'Не удалось скачать. Проверьте подключение и повторите попытку.';

  @override
  String get modelErrorDevice =>
      'Этот телефон не может запустить пакет офлайн-анализа. Ваши ответы будут проверяться по правилам.';

  @override
  String get usingRules =>
      'Пока пакет не готов, ответы проверяются по правилам.';

  @override
  String get coachedTasks => 'Проверенные задания';

  @override
  String get recurringBlockers => 'Ваши повторяющиеся слабые места';

  @override
  String get noBlockers => 'Слабых мест пока не выявлено.';

  @override
  String get recentFeedback => 'Последние отзывы';

  @override
  String get noFeedback =>
      'Отправьте задание по письму или говорению, чтобы получить первый отзыв.';

  @override
  String get downloadModel => 'Скачать пакет';

  @override
  String get welcomeTitle => 'Узнайте свой уровень TOEFL';

  @override
  String get welcomeBody =>
      'Пройдите тест уровня один раз: он оценит четыре навыка и поможет составить программу для вас — до самого дня экзамена.';

  @override
  String get yourName => 'Ваше имя';

  @override
  String get diagnosticCardBody =>
      'Чтение, аудирование, письмо и говорение в формате TOEFL iBT 2026.';

  @override
  String partOf(int current, int total) {
    return 'Часть $current из $total';
  }

  @override
  String get diagnosticSaving => 'Определяем ваш стартовый уровень…';

  @override
  String get baselineTitle => 'Ваш стартовый уровень';

  @override
  String get diagnosticComplete => 'Тест уровня пройден';

  @override
  String get priorityBlocker => 'Главное слабое место';

  @override
  String get startingLevels =>
      'Стартовые уровни для адаптивной практики заданы.';

  @override
  String get statsTitle => 'Прогресс';

  @override
  String get scoreEvolution => 'Динамика балла';

  @override
  String get last30Days => 'Последние 30 дней';

  @override
  String get notEnoughData =>
      'Пройдите несколько занятий, чтобы увидеть график.';

  @override
  String get skillMastery => 'Владение навыками';

  @override
  String get recentSessions => 'Последние занятия';

  @override
  String get showMore => 'Показать ещё';

  @override
  String get noSessions => 'Занятий пока нет.';

  @override
  String get today => 'Сегодня';

  @override
  String get yesterday => 'Вчера';

  @override
  String targetBand(String band) {
    return 'Цель $band';
  }

  @override
  String chartSemantics(String band) {
    return 'Общий балл за последние 30 дней, последний — $band';
  }

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get offlineCoach => 'Пакет офлайн-анализа';

  @override
  String get packStandardHint =>
      'Самые подробные отзывы. Для телефонов с 8 ГБ ОЗУ и больше.';

  @override
  String get packCompactHint =>
      'Облегчённый пакет для телефонов с меньшим объёмом памяти.';

  @override
  String modelSize(String size) {
    return '$size ГБ';
  }

  @override
  String get wifiOnly => 'Скачивать только по Wi-Fi';

  @override
  String get verifyModel => 'Проверить';

  @override
  String get removeModel => 'Удалить';

  @override
  String get removeModelConfirm =>
      'Удалить пакет с этого телефона? Вы сможете скачать его снова позже.';

  @override
  String get preferences => 'Параметры';

  @override
  String get language => 'Язык';

  @override
  String get languageSystem => 'Как в системе';

  @override
  String get displayName => 'Имя';

  @override
  String get reminderTime => 'Ежедневное напоминание о занятиях';

  @override
  String get explanationsInEnglish => 'Объяснения на английском';

  @override
  String get explanationsInEnglishHint =>
      'Показывать подсказки, объяснения и отзывы коуча на английском, а не на языке интерфейса. Тесты всегда на английском.';

  @override
  String get ruleFallback => 'Резервная проверка по правилам';

  @override
  String get ruleFallbackHint =>
      'Проверять ответы по критериям, когда модель недоступна.';

  @override
  String get about => 'О приложении';

  @override
  String versionLabel(String version) {
    return 'Версия $version';
  }

  @override
  String get trademark =>
      'TOEFL и TOEFL iBT — зарегистрированные товарные знаки ETS. TOEFL MASTER — независимое образовательное приложение, не одобренное и не утверждённое ETS.';

  @override
  String get estimateDisclaimer =>
      'Баллы — ориентировочные оценки для обучения, а не официальные результаты TOEFL.';

  @override
  String get retakeDiagnostic => 'Пройти тест уровня заново';

  @override
  String get resetProgress => 'Сбросить прогресс';

  @override
  String get resetConfirm => 'Удалить все занятия, уровни и вашу программу?';

  @override
  String get resetAction => 'Сбросить';

  @override
  String moduleLabel(int module) {
    return 'Модуль $module';
  }

  @override
  String get adaptiveEasier => 'Адаптивно: легче';

  @override
  String get adaptiveHarder => 'Адаптивно: сложнее';

  @override
  String get adaptiveSame => 'Адаптивно: тот же уровень';

  @override
  String moduleComplete(int module) {
    return 'Модуль $module завершён';
  }

  @override
  String get module2Intro =>
      'Модуль 2 подстраивается под ваши результаты в модуле 1.';

  @override
  String get sectionComplete => 'Раздел завершён';

  @override
  String sectionBand(String skill) {
    return 'Раздел «$skill»';
  }

  @override
  String get showTable => 'Показать таблицу данных';

  @override
  String get showChart => 'Показать график';

  @override
  String get progressHeader => 'Прогресс';

  @override
  String get modelChoiceLabel => 'Версия пакета';

  @override
  String get nameNotSet => 'Не указано';

  @override
  String get actionSave => 'Сохранить';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'Ваш личный коуч для подготовки к TOEFL iBT';

  @override
  String get loginTitle => 'Добро пожаловать';

  @override
  String get loginBody =>
      'Войдите с аккаунтом Google, чтобы начать. Ваш прогресс и план надёжно сохраняются и доступны на всех ваших телефонах.';

  @override
  String get loginBenefitSync =>
      'Прогресс сохраняется и синхронизируется между телефонами';

  @override
  String get loginBenefitPlan => 'Программа под вас — до самого дня экзамена';

  @override
  String get loginBenefitAlerts => 'Уведомления о новых упражнениях и уроках';

  @override
  String get loginOffline =>
      'Нет подключения к интернету. Для входа нужен интернет, после этого приложение работает и офлайн.';

  @override
  String get sessionExpired =>
      'Срок сеанса истёк. Войдите снова: ваш прогресс на этом телефоне сохранён.';

  @override
  String get accountHeader => 'Аккаунт и синхронизация';

  @override
  String get signInGoogle => 'Продолжить с Google';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'Не удалось войти: $reason';
  }

  @override
  String get syncNow => 'Синхронизировать';

  @override
  String syncLast(String time) {
    return 'Последняя синхронизация: $time';
  }

  @override
  String get syncNever => 'Ещё не синхронизировано';

  @override
  String get syncRunning => 'Синхронизация…';

  @override
  String get syncOffline =>
      'Нет сети. Ваша работа сохранена на этом телефоне и синхронизируется позже.';

  @override
  String get syncFailed =>
      'Синхронизация не удалась. Попытка будет повторена автоматически.';

  @override
  String get signOut => 'Выйти';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count результата ещё не дошли до сервера. Если выйти сейчас, они будут удалены с этого телефона.',
      many:
          '$count результатов ещё не дошли до сервера. Если выйти сейчас, они будут удалены с этого телефона.',
      few:
          '$count результата ещё не дошли до сервера. Если выйти сейчас, они будут удалены с этого телефона.',
      one:
          '$count результат ещё не дошёл до сервера. Если выйти сейчас, он будет удалён с этого телефона.',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'Всё равно выйти';

  @override
  String get deleteAccount => 'Удалить мой аккаунт';

  @override
  String get deleteAccountConfirm =>
      'Удалить ваш аккаунт и весь прогресс на нашем сервере? Это действие нельзя отменить.';

  @override
  String get deleteAccountFailed =>
      'Не удалось удалить аккаунт. Проверьте подключение и повторите попытку.';

  @override
  String get resetNeedsNetwork =>
      'Подключитесь к интернету, чтобы сбросить прогресс аккаунта.';

  @override
  String get notificationsTitle => 'Уведомления';

  @override
  String get notificationsEmpty =>
      'Уведомлений пока нет. Здесь появятся новые уроки и упражнения.';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Уведомления, $count непрочитанного',
      many: 'Уведомления, $count непрочитанных',
      few: 'Уведомления, $count непрочитанных',
      one: 'Уведомления, $count непрочитанное',
      zero: 'Уведомления',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'Открыть';

  @override
  String get newContentTitle => 'Доступны новые материалы';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Готово $count нового материала.',
      many: 'Готово $count новых материалов.',
      few: 'Готово $count новых материала.',
      one: 'Готов $count новый материал.',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'Уроки';

  @override
  String get coursesEmpty =>
      'Уроков пока нет. Они загружаются автоматически, когда вы в сети.';

  @override
  String get coursesEntry => 'Уроки и методы';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count урока, доступны офлайн',
      many: '$count уроков, доступны офлайн',
      few: '$count урока, доступны офлайн',
      one: '$count урок, доступен офлайн',
      zero: 'Загружаются, когда вы в сети',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'Чёткая позиция';

  @override
  String get fbClearPositionBody =>
      'Вы сразу обозначаете свою позицию, поэтому за вашей мыслью легко следить.';

  @override
  String get fbJoinDiscussionTitle => 'Вы участвуете в обсуждении';

  @override
  String get fbJoinDiscussionBody =>
      'Ссылка на сообщение однокурсника показывает, что вы ведёте настоящий диалог.';

  @override
  String get fbConcreteSupportTitle => 'Конкретные доводы';

  @override
  String get fbConcreteSupportBody =>
      'Ваш пример или деталь делает аргумент убедительным.';

  @override
  String get fbEveryPointCoveredTitle => 'Все пункты раскрыты';

  @override
  String get fbEveryPointCoveredBody =>
      'Ваше письмо отвечает на всё, что требует задание.';

  @override
  String get fbPoliteRequestsTitle => 'Вежливые просьбы';

  @override
  String get fbPoliteRequestsBody =>
      'Фразы вроде «Could you…» сохраняют тон, уместный для адресата.';

  @override
  String get fbLinkedIdeasTitle => 'Связанные мысли';

  @override
  String get fbLinkedIdeasBody =>
      'Вы используете разные связующие слова, чтобы соединять предложения.';

  @override
  String get fbWellDevelopedTitle => 'Хорошо раскрыто';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words слова',
      many: '$words слов',
      few: '$words слова',
      one: '$words слово',
    );
    return '$_temp0 — это больше минимума для этого задания.';
  }

  @override
  String get fbCompletedTaskTitle => 'Вы выполнили задание';

  @override
  String get fbCompletedTaskBody =>
      'Написать полный ответ в условиях нехватки времени — первый шаг. Теперь сделаем его сильнее.';

  @override
  String get fbCoverBulletsTitle => 'Раскройте каждый пункт';

  @override
  String get fbCoverBulletsBody =>
      'Экзаменаторы проверяют, выполняет ли письмо все три требования. Посвятите каждому хотя бы одно предложение.';

  @override
  String get fbOpenGreetingTitle => 'Начните с приветствия';

  @override
  String get fbOpenGreetingBody =>
      'Начните с «Dear…» или «Hi…», затем укажите имя или должность адресата.';

  @override
  String get fbCloseEmailTitle => 'Правильно завершите письмо';

  @override
  String get fbCloseEmailBody =>
      'Закончите строкой вроде «Thank you for your help. Best regards,» и своим именем.';

  @override
  String get fbOpinionFirstTitle => 'Сначала выскажите мнение';

  @override
  String get fbOpinionFirstBody =>
      'Начните с одного предложения, которое отвечает на вопрос преподавателя, например «I believe…».';

  @override
  String get fbAddExampleTitle => 'Добавьте конкретный пример';

  @override
  String get fbAddExampleBody =>
      'Подкрепите главную причину конкретным случаем, введённым словами «For example».';

  @override
  String get fbRespondClassmateTitle => 'Ответьте однокурснику';

  @override
  String fbRespondClassmateBody(String name) {
    return 'Упомяните идею, которую высказал(а) $name, затем согласитесь или объясните, почему видите это иначе.';
  }

  @override
  String get fbDevelopAnswerTitle => 'Разверните ответ';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words слова',
      many: '$words слов',
      few: '$words слова',
      one: '$words слово',
    );
    return 'Стремитесь написать хотя бы $_temp0: добавьте причину и объясните, почему она важна.';
  }

  @override
  String get fbVaryTransitionsTitle => 'Разнообразьте связки';

  @override
  String fbVaryTransitionsBody(String word) {
    return 'Вы повторяете «$word». Чередуйте с «In addition», «Consequently» или «As a result».';
  }

  @override
  String get fbCapitalizationTitle => 'Проверьте заглавные буквы';

  @override
  String get fbCapitalizationBody =>
      'Начинайте каждое предложение с заглавной буквы и всегда пишите «I» с большой буквы.';

  @override
  String get fbBroadenVocabularyTitle => 'Расширьте словарный запас';

  @override
  String get fbBroadenVocabularyBody =>
      'Некоторые слова часто повторяются. Используйте синонимы, чтобы показать разнообразие.';

  @override
  String get fbConversationalPaceTitle => 'Разговорный темп';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm слова',
      many: '$wpm слов',
      few: '$wpm слов',
      one: '$wpm слова',
    );
    return 'Около $_temp0 в минуту: естественно и легко воспринимается.';
  }

  @override
  String get fbPersonalExamplesTitle => 'Личные примеры';

  @override
  String get fbPersonalExamplesBody =>
      'Вы подкрепляете ответы собственным опытом, как и предлагает интервью.';

  @override
  String get fbClearOpinionsTitle => 'Чёткие мнения';

  @override
  String get fbClearOpinionsBody =>
      'Когда вас спрашивают о мнении, вы сначала прямо его называете, а затем объясняете.';

  @override
  String get fbFewHesitationsTitle => 'Мало заминок';

  @override
  String get fbFewHesitationsBody =>
      'Слова-паразиты вроде «um» встречаются редко и не мешают смыслу.';

  @override
  String get fbAnsweredEveryTitle => 'Вы ответили на все вопросы';

  @override
  String get fbAnsweredEveryBody =>
      'Поддерживать разговор в условиях нехватки времени — ключевой навык. Продолжайте тренироваться вслух каждый день.';

  @override
  String get fbUseFullTimeTitle => 'Используйте все 45 секунд';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунды',
      many: '$seconds секунд',
      few: '$seconds секунд',
      one: '$seconds секунды',
    );
    return 'Вы говорили около $_temp0 на вопрос. Добавляйте к каждому ответу причину и пример.';
  }

  @override
  String get fbBuildFluencyTitle => 'Развивайте беглость';

  @override
  String get fbBuildFluencyBody =>
      'Ваш темп был медленным. Отрепетируйте вступительные фразы вроде «The main reason is…», пока они не станут автоматическими.';

  @override
  String get fbReduceFillersTitle => 'Меньше слов-паразитов';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count слова-паразита',
      many: '$count слов-паразитов',
      few: '$count слова-паразита',
      one: '$count слово-паразит',
    );
    return 'Мы насчитали $_temp0. Короткая пауза звучит увереннее, чем «um».';
  }

  @override
  String get fbGiveExamplesTitle => 'Приводите примеры';

  @override
  String get fbGiveExamplesBody =>
      'Первые вопросы касаются вашего опыта: опишите в каждом ответе один конкретный момент.';

  @override
  String get fbLinkIdeasTitle => 'Связывайте мысли';

  @override
  String get fbLinkIdeasBody =>
      'Используйте между предложениями связки вроде «because», «for example» и «on the other hand».';

  @override
  String get fbFirstAttemptTitle => 'Первая попытка';

  @override
  String get fbFirstAttemptBody =>
      'В этот раз оценивать было почти нечего. Попробуйте ещё раз и напишите или скажите как можно больше.';

  @override
  String get fbFullAnswerTitle => 'Дайте полный ответ';

  @override
  String get fbFullAnswerBody =>
      'Пустой или очень короткий ответ получает 0. Начните с одного предложения, которое отвечает на вопрос.';

  @override
  String get fbUseModelTitle => 'Используйте образец ответа';

  @override
  String get fbUseModelBody =>
      'Прочитайте вслух переформулировку ниже, а затем выполните задание ещё раз своими словами.';

  @override
  String get fbVaryStructureTitle => 'Разнообразьте структуру предложений';

  @override
  String get fbVaryStructureBody =>
      'Сочетайте короткие предложения с более длинными, где есть «although», «which» или «because».';

  @override
  String get fbPreciseWordsTitle => 'Используйте более точные слова';

  @override
  String get fbPreciseWordsBody =>
      'Заменяйте общие слова вроде «good» или «things» точной лексикой.';

  @override
  String get criterionElaboration => 'Развёрнутость';

  @override
  String get criterionLanguageRange => 'Языковое разнообразие';

  @override
  String get criterionAccuracy => 'Точность';

  @override
  String get criterionSocialConventions => 'Нормы общения';

  @override
  String get criterionPaceFluency => 'Темп и беглость';

  @override
  String get analysisTitle => 'Анализ ответа';

  @override
  String get analysisStepPrepare => 'Подготавливаем ваш ответ';

  @override
  String get analysisStepSend => 'Отправляем ваш ответ';

  @override
  String get analysisStepAnalyse => 'Проверяем грамматику и структуру';

  @override
  String get analysisStepAnalyseDevice =>
      'Проверяем грамматику и структуру на этом телефоне';

  @override
  String get analysisStepPlan => 'Обновляем вашу программу';

  @override
  String get analysisStepSave => 'Сохраняем ваш результат';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: 'Перед вашим ответом в очереди $ahead ответа.',
      many: 'Перед вашим ответом в очереди $ahead ответов.',
      few: 'Перед вашим ответом в очереди $ahead ответа.',
      one: 'Перед вашим ответом в очереди $ahead ответ.',
      zero: 'Ваш ответ следующий в очереди.',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'Нет подключения. Анализ начнётся, как только вы снова будете онлайн.';

  @override
  String get analysisFailedBody =>
      'Не удалось завершить анализ. Повторите попытку или используйте мгновенную оценку.';

  @override
  String get analysisCancelled => 'Анализ отменён. Этот ответ не сохранён.';

  @override
  String get analysisReadyTitle => 'Отзыв коуча готов';

  @override
  String analysisReadyBody(String task) {
    return '$task: посмотрите оценку и исправления.';
  }

  @override
  String get analysisCancelTitle => 'Отменить анализ?';

  @override
  String get analysisCancelBody =>
      'Этот ответ не будет оценён и не сохранится в истории.';

  @override
  String get analysisKeep => 'Продолжить анализ';

  @override
  String get analysisCancel => 'Отменить анализ';

  @override
  String get analysisUseEstimate => 'Использовать мгновенную оценку';

  @override
  String get analysisOpenFeedback => 'Посмотреть отзыв';

  @override
  String get analysisBackground => 'Продолжить в фоне';

  @override
  String get analysisLimitReached =>
      'Вы использовали все анализы на сервере на сегодня. Поэтому этот ответ оценивается на этом телефоне.';

  @override
  String get analysisBackgroundHint =>
      'Можно уйти с этого экрана и продолжать заниматься. Мы сообщим, как только отзыв будет готов.';

  @override
  String get analysisNotFound => 'Этот анализ больше недоступен.';

  @override
  String get analysisStripWaiting => 'Анализ ждёт подключения';

  @override
  String get analysingShort => 'Анализ…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Анализируем $count ответа',
      many: 'Анализируем $count ответов',
      few: 'Анализируем $count ответа',
      one: 'Анализируем $count ответ',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      'Общая оценка появится, когда ваши ответы по письму и говорению будут проанализированы. Можно уйти с этого экрана: мы сообщим.';

  @override
  String get sectionPendingBody =>
      'Результат раздела появится, когда ваши ответы будут проанализированы. Можно уйти с этого экрана: мы сообщим.';

  @override
  String get engineBadge => 'Система педагогического анализа';

  @override
  String get engineNote =>
      'Ваши письменные ответы и расшифровки устных ответов отправляются на наш сервер, где их оценивает система педагогического анализа. Ваш голос никогда не отправляется. Без подключения ответ проверяет пакет офлайн-анализа, если он скачан; иначе анализ подождёт, пока вы снова будете онлайн.';

  @override
  String get signingIn => 'Выполняем вход…';

  @override
  String get micStarting => 'Включаем микрофон…';

  @override
  String get sessionTitle => 'Занятие на сегодня';

  @override
  String sessionStart(String duration) {
    return 'Начать занятие на $duration';
  }

  @override
  String get sessionAgain => 'Ещё одно занятие';

  @override
  String get sessionSheetTitle => 'Сколько у вас времени?';

  @override
  String get sessionSheetHint =>
      'Занятие подстроится под ваше время. Выбор сохранится до следующего раза.';

  @override
  String get sessionFlash => 'Экспресс';

  @override
  String get sessionStandard => 'Стандарт';

  @override
  String get sessionFull => 'Полное';

  @override
  String get sessionFlashHint => '2–3 коротких упражнения на ваше слабое место';

  @override
  String get sessionStandardHint =>
      'Полный модуль по навыку дня, затем быстрое повторение';

  @override
  String get sessionFullHint =>
      'Модули на время, как в день экзамена, и задание по письму или говорению';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count упражнения',
      many: '$count упражнений',
      few: '$count упражнения',
      one: '$count упражнение',
    );
    return '$_temp0 • около $minutes мин';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'По плану, день $day: $skill';
  }

  @override
  String get sessionDoneTitle => 'Занятие завершено';

  @override
  String get sessionXpPending =>
      'XP за ответы по письму и говорению начислятся, когда будет готов разбор.';

  @override
  String minutesShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String hoursShort(int hours) {
    return '$hours ч';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'До экзамена $days дня',
      many: 'До экзамена $days дней',
      few: 'До экзамена $days дня',
      one: 'До экзамена $days день',
      zero: 'Экзамен сегодня',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'Интенсивный режим';

  @override
  String get intensiveNote =>
      'Интенсивный режим: все упражнения на время, как в день экзамена.';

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
    return 'Уровень $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return 'До уровня $level: $xp XP';
  }

  @override
  String xpToTier(int xp, String tier) {
    return 'До ступени «$tier»: $xp XP';
  }

  @override
  String get goalTitle => 'Цель дня';

  @override
  String get goalReached => 'Цель дня достигнута';

  @override
  String goalProgress(int xp, int goal) {
    return '$xp / $goal XP сегодня';
  }

  @override
  String get tierFoundations => 'Основы';

  @override
  String get tierIntermediate => 'Средний';

  @override
  String get tierAdvanced => 'Продвинутый';

  @override
  String get tierExpert => 'Эксперт';

  @override
  String get tierMastery => 'Мастерство';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier, ступень мастерства $index из 5';
  }

  @override
  String get badgeFirstSteps => 'Первые шаги';

  @override
  String get badgeFirstStepsHint => 'Выполните первое упражнение.';

  @override
  String get badgeDiagnostic => 'Отправная точка';

  @override
  String get badgeDiagnosticHint => 'Пройдите тест уровня.';

  @override
  String get badgeAllSkills => 'Все навыки';

  @override
  String get badgeAllSkillsHint =>
      'Позанимайтесь каждым из четырёх навыков хотя бы раз.';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня подряд',
      many: '$count дней подряд',
      few: '$count дня подряд',
      one: '$count день подряд',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Занимайтесь $count дня подряд. Один день отдыха в неделю не прерывает серию.',
      many:
          'Занимайтесь $count дней подряд. Один день отдыха в неделю не прерывает серию.',
      few:
          'Занимайтесь $count дня подряд. Один день отдыха в неделю не прерывает серию.',
      one:
          'Занимайтесь $count день подряд. Один день отдыха в неделю не прерывает серию.',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'Без ошибок';

  @override
  String get badgeFlawlessHint =>
      'Наберите все баллы в упражнении на 5 баллов или больше.';

  @override
  String get badgeCoached => '10 разборов коуча';

  @override
  String get badgeCoachedHint =>
      'Отправьте на разбор 10 ответов по письму или говорению.';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'Наберите всего $xp XP.';
  }

  @override
  String get badgeAdvanced => 'Ступень «Продвинутый»';

  @override
  String get badgeAdvancedHint =>
      'Достигните ступени «Продвинутый» в одном навыке.';

  @override
  String get badgeMastery => 'Полное мастерство';

  @override
  String get badgeMasteryHint =>
      'Достигните ступени «Мастерство» в одном навыке.';

  @override
  String badgeBand(String band) {
    return 'Балл $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'Достигните общей оценки $band.';
  }

  @override
  String get badgeGoal => 'Стабильная неделя';

  @override
  String get badgeGoalHint => 'Выполните цель дня в 7 разных дней.';

  @override
  String get badgeEarned => 'Получен';

  @override
  String get badgeLocked => 'Ещё не получен';

  @override
  String get badgesTitle => 'Значки';

  @override
  String badgesCount(int count, int total) {
    return '$count из $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'Достигнут уровень $level';
  }

  @override
  String get rewardLevelBody =>
      'Регулярность приносит плоды. Сложные упражнения дают больше XP.';

  @override
  String rewardTierTitle(String tier) {
    return 'Новая ступень: «$tier»';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: вы поднялись на ступень мастерства.';
  }

  @override
  String rewardGoalBody(int xp) {
    return 'Сегодня $xp XP. Возвращайтесь завтра, чтобы продолжить серию.';
  }

  @override
  String get rewardAlso => 'Также получено';

  @override
  String get studyHeader => 'Занятия';

  @override
  String get examDate => 'Дата экзамена';

  @override
  String get sessionLengthSetting => 'Обычная длительность занятия';

  @override
  String reminderHint(String time) {
    return 'Уведомление в $time в дни, когда вы ещё не занимались.';
  }

  @override
  String get reminderAt => 'Время напоминания';

  @override
  String get soundHeader => 'Звук';

  @override
  String get soundEffects => 'Звуковые эффекты';

  @override
  String get soundEffectsHint =>
      'Негромкие звуки за верные ответы, пройденные модули и новые уровни.';

  @override
  String get studyMusic => 'Музыка для концентрации';

  @override
  String get studyMusicHint =>
      'Лёгкая музыка в стиле лоу-фай во время упражнений. Она ставится на паузу во время аудиозаписей и когда вы говорите.';

  @override
  String get reminderChannel => 'Напоминания о занятиях';

  @override
  String get reminderChannelHint =>
      'Одно напоминание в день, в выбранное вами время.';

  @override
  String get reminderTitle => 'Ваше занятие TOEFL готово';

  @override
  String reminderBody(String duration) {
    return 'Занятие на $duration сегодня, и вы продолжаете двигаться вперёд.';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сохраните серию в $count дня: хватит короткого занятия.',
      many: 'Сохраните серию в $count дней: хватит короткого занятия.',
      few: 'Сохраните серию в $count дня: хватит короткого занятия.',
      one: 'Сохраните серию в $count день: хватит короткого занятия.',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'До экзамена $days дня: занятие на сегодня готово.',
      many: 'До экзамена $days дней: занятие на сегодня готово.',
      few: 'До экзамена $days дня: занятие на сегодня готово.',
      one: 'До экзамена $days день: занятие на сегодня готово.',
      zero: 'День экзамена: хватит лёгкого повторения. Удачи!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'С возвращением';

  @override
  String get diagnosticResumeBody =>
      'Тест уровня на паузе. Ваши ответы сохранены: продолжите с того места, где остановились.';

  @override
  String diagnosticProgress(int done, int total) {
    return 'Выполнено упражнений: $done / $total';
  }

  @override
  String get diagnosticResume => 'Продолжить тест';

  @override
  String get levelTestTitle => 'Тест уровня';

  @override
  String get levelTestStart => 'Начать тест';

  @override
  String minutesAbout(int minutes) {
    return 'Около $minutes мин';
  }

  @override
  String get welcomeWhyLevel => 'Ваш уровень по каждому из четырёх навыков';

  @override
  String get welcomeWhyProgram =>
      'Программа, построенная вокруг даты вашего экзамена';

  @override
  String get welcomeWhyUnique =>
      'Тест, собранный только для вас: двух одинаковых нет';

  @override
  String get diagnosticPauseTitle => 'Поставить тест на паузу?';

  @override
  String get diagnosticPauseBody =>
      'Ваши ответы сохранены. Вы продолжите с этого упражнения, с теми же вопросами.';

  @override
  String get diagnosticPauseStay => 'Продолжить';

  @override
  String get diagnosticPauseLeave => 'Пауза';

  @override
  String get buildMyProgram => 'Составить мою программу';

  @override
  String get programFollowsAnalyses =>
      'Ваши ответы по письму и говорению ещё анализируются. Программа учтёт их, как только они будут готовы.';

  @override
  String get goalDateTitle => 'Когда ваш экзамен?';

  @override
  String get goalDateBody =>
      'Программа ведёт обратный отсчёт до этого дня: сначала методика, а в последние недели — полные пробные экзамены.';

  @override
  String get goalDatePick => 'Выбрать дату';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Через $months месяца',
      many: 'Через $months месяцев',
      few: 'Через $months месяца',
      one: 'Через $months месяц',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'Даты пока нет';

  @override
  String get goalNoDateHint =>
      'Программа идёт неделя за неделей. Добавьте дату, когда запишетесь на экзамен.';

  @override
  String get goalTargetTitle => 'Какой балл вам нужен?';

  @override
  String get goalTargetBody =>
      'Узнайте, какой балл требует ваш университет или работодатель, и выберите его.';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'Около $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'Ваш уровень сегодня: $band';
  }

  @override
  String get goalTimeTitle => 'Сколько времени в день?';

  @override
  String get goalTimeBody =>
      'Выберите нагрузку, которую сможете держать каждый день. Её можно изменить перед каждым занятием.';

  @override
  String get programCreate => 'Создать программу';

  @override
  String get programUpdate => 'Обновить программу';

  @override
  String get programBuildingResults => 'Изучаем ваши результаты…';

  @override
  String get programBuildingWeeks => 'Планируем ваши недели…';

  @override
  String get programBuildingReady => 'Ваша программа готова';

  @override
  String get programTitle => 'Моя программа';

  @override
  String get programEdit => 'Изменить цель';

  @override
  String get programThisWeek => 'Эта неделя';

  @override
  String programWeekOf(int week, int total) {
    return 'Неделя $week из $total';
  }

  @override
  String programFocus(String skill) {
    return 'Фокус недели: $skill';
  }

  @override
  String get programUpcoming => 'Что дальше';

  @override
  String get programCountdown => 'Дней до экзамена';

  @override
  String programExamOn(String date) {
    return 'Экзамен: $date';
  }

  @override
  String get programOpenTitle => 'Ваша программа, неделя за неделей';

  @override
  String get programOpenBody =>
      'Добавьте дату экзамена, и программа начнёт обратный отсчёт.';

  @override
  String get programTodayBand => 'Сейчас';

  @override
  String get programGoalBand => 'Цель';

  @override
  String programPace(String time) {
    return '$time в день. Каждое занятие идёт по плану дня.';
  }

  @override
  String get programAmbitious =>
      'Цель амбициозная для оставшегося времени. Занимайтесь в ровном темпе или, если можно, перенесите экзамен.';

  @override
  String get programReached =>
      'Вы уже на целевом уровне. Программа поможет удержать его и создать запас.';

  @override
  String get phaseFoundations => 'Основы';

  @override
  String get phaseStrengthening => 'Закрепление';

  @override
  String get phaseSimulation => 'Пробные экзамены';

  @override
  String get phaseFinalStretch => 'Финишная прямая';

  @override
  String get phaseFoundationsHint =>
      'Короткие упражнения с подсказками по самым слабым навыкам, чтобы освоить методику.';

  @override
  String get phaseStrengtheningHint =>
      'Более длинные упражнения и разделы на время, с разбором ваших ошибок.';

  @override
  String get phaseSimulationHint =>
      'Условия экзамена: разделы на время и полный пробный тест каждую неделю.';

  @override
  String get phaseFinalStretchHint =>
      'Лёгкая регулярная практика, чтобы прийти на экзамен отдохнувшими и уверенными.';

  @override
  String get homeWeekDone => 'План на неделю выполнен';

  @override
  String get myGoal => 'Моя цель';
}
