// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'Головна';

  @override
  String get navPractice => 'Практика';

  @override
  String get navCoach => 'ШІ-коуч';

  @override
  String get navStats => 'Прогрес';

  @override
  String get navSettings => 'Налаштування';

  @override
  String get actionContinue => 'Продовжити';

  @override
  String get actionNext => 'Далі';

  @override
  String get actionPrevious => 'Назад';

  @override
  String get actionSubmit => 'Надіслати';

  @override
  String get actionCancel => 'Скасувати';

  @override
  String get actionRetry => 'Повторити';

  @override
  String get actionStart => 'Почати';

  @override
  String get actionSkip => 'Пропустити';

  @override
  String get backToDashboard => 'На головну';

  @override
  String get pedagogicalEstimate => 'Орієнтовна оцінка';

  @override
  String get notOfficial => 'Орієнтовна оцінка • Неофіційно';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'Близько $score / 120 (шкала 2026)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CEFR $cefr';
  }

  @override
  String levelN(int level) {
    return 'Рівень $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'Рів. $level/5';
  }

  @override
  String get adaptive => 'Адаптивно';

  @override
  String get quitTitle => 'Вийти з вправи?';

  @override
  String get quitBody => 'Ваші відповіді не збережуться.';

  @override
  String get quitLeave => 'Вийти';

  @override
  String get quitStay => 'Залишитися';

  @override
  String get loadError => 'Не вдалося завантажити матеріали.';

  @override
  String get skillReading => 'Читання';

  @override
  String get skillListening => 'Аудіювання';

  @override
  String get skillWriting => 'Письмо';

  @override
  String get skillSpeaking => 'Говоріння';

  @override
  String get taskDescCompleteTheWords =>
      'Допишіть пропущені літери в словах абзацу.';

  @override
  String get taskDescReadDailyLife =>
      'Короткі тексти з повсякдення: оголошення, повідомлення, розклади.';

  @override
  String get taskDescReadAcademicPassage =>
      'Академічний текст приблизно на 200 слів, 5 запитань.';

  @override
  String get taskDescListenChooseResponse =>
      'Прослухайте фразу й виберіть найкращу відповідь.';

  @override
  String get taskDescListenConversation => 'Коротка розмова, 2 запитання.';

  @override
  String get taskDescListenAnnouncement =>
      'Оголошення в кампусі чи на занятті, 2 запитання.';

  @override
  String get taskDescListenAcademicTalk => 'Коротка лекція, 4 запитання.';

  @override
  String get taskDescBuildSentence =>
      'Розставте слова в правильному порядку, щоб вийшла правильна відповідь.';

  @override
  String get taskDescWriteEmail => 'Напишіть лист за 7 хвилин.';

  @override
  String get taskDescAcademicDiscussion =>
      'Долучіться до обговорення на занятті за 10 хвилин.';

  @override
  String get taskDescListenAndRepeat =>
      'Повторіть 7 речень точно так, як ви їх чуєте.';

  @override
  String get taskDescTakeInterview =>
      'Дайте відповідь на 4 запитання співбесіди, по 45 секунд на кожне.';

  @override
  String get blockerTimeManagement => 'Розподіл часу';

  @override
  String get blockerFluency => 'Плавність мовлення';

  @override
  String get blockerArgumentation => 'Аргументація';

  @override
  String get blockerOrganization => 'Структура';

  @override
  String get blockerVocabulary => 'Лексика';

  @override
  String get blockerGrammar => 'Граматика';

  @override
  String get blockerDetailComprehension => 'Розуміння деталей';

  @override
  String get blockerInference => 'Висновки з тексту';

  @override
  String get blockerSocialConventions => 'Тон і норми спілкування';

  @override
  String get blockerIntelligibility => 'Розбірливість мовлення';

  @override
  String get blockerTipTimeManagement =>
      'Вам бракує часу або ви поспішаєте наприкінці. Тренуйтеся з таймером і переходьте далі, якщо завдання вас загальмувало.';

  @override
  String get blockerTipFluency =>
      'Паузи й слова-паразити скорочують ваші відповіді. Тренуйтеся говорити весь відведений час без зупинок.';

  @override
  String get blockerTipArgumentation =>
      'Чітко висловіть позицію, а потім підкріпіть її причиною та конкретним прикладом.';

  @override
  String get blockerTipOrganization =>
      'Поєднуйте думки сполучними словами й тримайте одну головну думку в реченні.';

  @override
  String get blockerTipVocabulary =>
      'Незнайомі слова заважають розуміти. Вивчайте слова в контексті й використовуйте синоніми.';

  @override
  String get blockerTipGrammar =>
      'Граматичні помилки знижують точність. Перевіряйте форми дієслів, узгодження та порядок слів.';

  @override
  String get blockerTipDetailComprehension =>
      'Ви пропускаєте конкретні деталі. Перш ніж вибрати, знайдіть речення, у якому є відповідь.';

  @override
  String get blockerTipInference =>
      'Вас збиває прихований зміст. Питайте себе, що мовець має на увазі, а не лише що він каже.';

  @override
  String get blockerTipSocialConventions =>
      'Добирайте тон відповідно до адресата: привітання, ввічливі прохання й завершення.';

  @override
  String get blockerTipIntelligibility =>
      'Деякі слова не розпізнано. Говоріть чітко й у рівному темпі.';

  @override
  String get focusTargetedDrill => 'Точкове тренування';

  @override
  String get focusGuidedPractice => 'Практика з підказками';

  @override
  String get focusCoachTask => 'Завдання з перевіркою коуча';

  @override
  String get focusTimedSection => 'Розділ на час';

  @override
  String get focusReview => 'Повторення за тиждень';

  @override
  String hello(String name) {
    return 'Вітаємо, $name';
  }

  @override
  String get helloNoName => 'Вітаємо';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count днів',
      few: '$count дні',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Навчаєтеся $count дня поспіль',
      many: 'Навчаєтеся $count днів поспіль',
      few: 'Навчаєтеся $count дні поспіль',
      one: 'Навчаєтеся $count день поспіль',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'Подвійна оцінка балу';

  @override
  String get noScoreYet => 'Пройдіть тест рівня, щоб отримати першу оцінку.';

  @override
  String get notAssessed => 'Не оцінено';

  @override
  String get markDayDone => 'Позначити виконаним';

  @override
  String get practiceTitle => 'Тренування навичок';

  @override
  String get practiceForYou => 'Рекомендуємо вам';

  @override
  String get modeGuided => 'З підказками';

  @override
  String get modeTimed => 'Розділ на час';

  @override
  String get guidedHelp =>
      'Підказки, розшифровки та пояснення після кожної відповіді.';

  @override
  String get timedHelp =>
      'Офіційний час. Читання й аудіювання адаптуються між модулем 1 і модулем 2.';

  @override
  String startSection(String skill) {
    return 'Почати розділ «$skill»';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'Близько $minutes хв • завдань: $items';
  }

  @override
  String get coachBadge => 'ШІ-коуч';

  @override
  String questionOf(int current, int total) {
    return 'Запитання $current з $total';
  }

  @override
  String get showHint => 'Показати підказку';

  @override
  String get hint => 'Підказка';

  @override
  String get answerCorrect => 'Правильно';

  @override
  String get answerIncorrect => 'Не зовсім';

  @override
  String get explanation => 'Пояснення';

  @override
  String blockerLabel(String blocker) {
    return 'Слабке місце: $blocker';
  }

  @override
  String get checkAnswer => 'Перевірити';

  @override
  String get seeResults => 'Переглянути результати';

  @override
  String get timeLeft => 'Залишилося часу';

  @override
  String get completeWordsInstruction =>
      'Допишіть пропущені літери, щоб відновити текст.';

  @override
  String gapSemantics(String start) {
    return 'Пропущені літери після $start';
  }

  @override
  String get playAudio => 'Відтворити';

  @override
  String get pauseAudio => 'Пауза';

  @override
  String get replayAudio => 'Прослухати ще раз';

  @override
  String get listenOnce => 'Режим на час: прослухати можна лише один раз.';

  @override
  String speedLabel(String value) {
    return 'Швидкість ${value}x';
  }

  @override
  String get viewTranscript => 'Показати розшифровку (режим з підказками)';

  @override
  String get hideTranscript => 'Сховати розшифровку';

  @override
  String get listenFirst =>
      'Прослухайте запис, а потім дайте відповіді на запитання.';

  @override
  String get nowPlaying => 'Відтворення…';

  @override
  String get audioDone => 'Запис завершився';

  @override
  String get ttsUnavailable =>
      'Не вдалося відтворити звук. Перевірте синтезатор мовлення в налаштуваннях телефона.';

  @override
  String get buildSentenceInstruction =>
      'Натискайте на слова по черзі, щоб скласти відповідь. Одне слово зайве.';

  @override
  String get clearAnswer => 'Очистити';

  @override
  String itemOf(int current, int total) {
    return 'Завдання $current з $total';
  }

  @override
  String get yourAnswer => 'Ваша відповідь';

  @override
  String get correctAnswer => 'Правильна відповідь';

  @override
  String get noAnswer => 'Немає відповіді';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count слова',
      many: '$count слів',
      few: '$count слова',
      one: '$count слово',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words слів';
  }

  @override
  String get draftSaved => 'Чернетку збережено на телефоні';

  @override
  String get submitToCoach => 'Надіслати ШІ-коучу на аналіз';

  @override
  String get emailTo => 'Кому';

  @override
  String get emailSubject => 'Тема';

  @override
  String get inYourEmail => 'У вашому листі:';

  @override
  String get writeHere => 'Почніть писати…';

  @override
  String get professorQuestion => 'Запитання викладача';

  @override
  String get classmates => 'Одногрупники';

  @override
  String get submitEmptyTitle => 'Надіслати коротку відповідь?';

  @override
  String get submitEmptyBody =>
      'Ваша відповідь коротша за рекомендовану. Короткі відповіді отримують менше балів.';

  @override
  String get repeatInstruction =>
      'Прослухайте кожне речення й повторіть його точно так, як почули.';

  @override
  String sentenceOf(int current, int total) {
    return 'Речення $current з $total';
  }

  @override
  String get listenNow => 'Слухайте…';

  @override
  String get recordingTapToFinish => 'Іде запис… Натисніть, щоб завершити';

  @override
  String get sttReady => 'Локальне розпізнавання мовлення готове';

  @override
  String get sttUnavailable =>
      'Розпізнавання мовлення недоступне. Дозвольте доступ до мікрофона й установіть англійський офлайн-пакет розпізнавання мовлення.';

  @override
  String get weHeard => 'Ми почули';

  @override
  String get missingWords => 'Пропущені слова';

  @override
  String get nothingHeard => 'Нічого не розпізнано.';

  @override
  String get interviewInstruction =>
      'Відповідайте на кожне запитання якомога повніше. На кожне запитання — 45 секунд.';

  @override
  String get getReady => 'Приготуйтеся…';

  @override
  String repeatScore(String score) {
    return 'Бал $score / 5';
  }

  @override
  String get modelAnswer => 'Зразок відповіді';

  @override
  String get resultsTitle => 'Результати';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'Орієнтовний бал';

  @override
  String levelUp(int level) {
    return 'Новий рівень: наступні вправи — рівня $level.';
  }

  @override
  String levelDown(int level) {
    return 'Рівень змінено на $level для закріплення.';
  }

  @override
  String levelSame(int level) {
    return 'Рівень $level збережено.';
  }

  @override
  String get reviewAnswers => 'Розбір ваших відповідей';

  @override
  String get practiseAgain => 'Потренуватися ще';

  @override
  String get allCorrect => 'Усі відповіді правильні.';

  @override
  String get feedbackTitle => 'Відгук ШІ-коуча';

  @override
  String get onDeviceBadge => 'Пакет офлайн-аналізу';

  @override
  String get rulesBadge => 'Оцінювання за правилами';

  @override
  String taskScore(String score) {
    return 'Оцінка завдання $score / 5';
  }

  @override
  String get whatWentWell => 'Що вдалося добре';

  @override
  String get priorityImprovements => 'Що покращити насамперед';

  @override
  String get modelReformulation => 'Зразок переформулювання';

  @override
  String get copy => 'Копіювати';

  @override
  String get copied => 'Скопійовано';

  @override
  String get addToPlan => 'Додати до моєї програми';

  @override
  String get addedToPlan =>
      'Тепер ваша програма зосереджена на цих пріоритетах.';

  @override
  String get feedbackLanguageNote =>
      'Зразок відповіді залишається англійською — мовою іспиту.';

  @override
  String get coachTitle => 'ШІ-коуч';

  @override
  String get coachIntro =>
      'Перевіряє письмо й говоріння за критеріями TOEFL: сильні сторони, 2–3 пріоритети та зразок відповіді.';

  @override
  String get modelReady => 'Завантажено й готово';

  @override
  String get modelNotInstalled => 'Не завантажено';

  @override
  String modelDownloading(int percent) {
    return 'Завантаження… $percent%';
  }

  @override
  String get modelErrorWifi =>
      'Під’єднайтеся до Wi-Fi, щоб завантажити, або вимкніть «Лише через Wi-Fi».';

  @override
  String get modelErrorFailed =>
      'Не вдалося завантажити. Перевірте з’єднання й повторіть спробу.';

  @override
  String get modelErrorDevice =>
      'Цей телефон не може запустити пакет офлайн-аналізу. Ваші відповіді перевірятимуться за правилами.';

  @override
  String get usingRules =>
      'Поки пакет не готовий, відповіді перевіряються за правилами.';

  @override
  String get coachedTasks => 'Перевірені завдання';

  @override
  String get recurringBlockers => 'Ваші повторювані слабкі місця';

  @override
  String get noBlockers => 'Слабких місць поки не виявлено.';

  @override
  String get recentFeedback => 'Останні відгуки';

  @override
  String get noFeedback =>
      'Надішліть завдання з письма чи говоріння, щоб отримати перший відгук.';

  @override
  String get downloadModel => 'Завантажити пакет';

  @override
  String get welcomeTitle => 'Дізнайтеся свій рівень TOEFL';

  @override
  String get welcomeBody =>
      'Пройдіть тест рівня один раз: він оцінить чотири навички й допоможе скласти програму для вас — аж до дня іспиту.';

  @override
  String get yourName => 'Ваше ім’я';

  @override
  String get diagnosticCardBody =>
      'Читання, аудіювання, письмо й говоріння у форматі TOEFL iBT 2026.';

  @override
  String partOf(int current, int total) {
    return 'Частина $current з $total';
  }

  @override
  String get diagnosticSaving => 'Визначаємо ваш стартовий рівень…';

  @override
  String get baselineTitle => 'Ваш стартовий рівень';

  @override
  String get diagnosticComplete => 'Тест рівня пройдено';

  @override
  String get priorityBlocker => 'Головне слабке місце';

  @override
  String get startingLevels =>
      'Стартові рівні для адаптивної практики встановлено.';

  @override
  String get statsTitle => 'Прогрес';

  @override
  String get scoreEvolution => 'Динаміка балу';

  @override
  String get last30Days => 'Останні 30 днів';

  @override
  String get notEnoughData => 'Пройдіть кілька занять, щоб побачити графік.';

  @override
  String get skillMastery => 'Володіння навичками';

  @override
  String get recentSessions => 'Останні заняття';

  @override
  String get showMore => 'Показати більше';

  @override
  String get noSessions => 'Занять поки немає.';

  @override
  String get today => 'Сьогодні';

  @override
  String get yesterday => 'Учора';

  @override
  String targetBand(String band) {
    return 'Мета $band';
  }

  @override
  String chartSemantics(String band) {
    return 'Загальний бал за останні 30 днів, останній — $band';
  }

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get offlineCoach => 'Пакет офлайн-аналізу';

  @override
  String get packStandardHint =>
      'Найдокладніші відгуки. Для телефонів з 8 ГБ ОЗП і більше.';

  @override
  String get packCompactHint =>
      'Полегшений пакет для телефонів з меншим обсягом пам’яті.';

  @override
  String modelSize(String size) {
    return '$size ГБ';
  }

  @override
  String get wifiOnly => 'Завантажувати лише через Wi-Fi';

  @override
  String get verifyModel => 'Перевірити';

  @override
  String get removeModel => 'Видалити';

  @override
  String get removeModelConfirm =>
      'Видалити пакет із цього телефона? Ви зможете завантажити його знову пізніше.';

  @override
  String get preferences => 'Параметри';

  @override
  String get language => 'Мова';

  @override
  String get languageSystem => 'Як у системі';

  @override
  String get displayName => 'Ім’я';

  @override
  String get reminderTime => 'Щоденне нагадування про заняття';

  @override
  String get explanationsInEnglish => 'Пояснення англійською';

  @override
  String get explanationsInEnglishHint =>
      'Показувати підказки, пояснення й відгуки коуча англійською, а не мовою інтерфейсу. Тести завжди англійською.';

  @override
  String get ruleFallback => 'Резервна перевірка за правилами';

  @override
  String get ruleFallbackHint =>
      'Перевіряти відповіді за критеріями, коли модель недоступна.';

  @override
  String get about => 'Про застосунок';

  @override
  String versionLabel(String version) {
    return 'Версія $version';
  }

  @override
  String get trademark =>
      'TOEFL і TOEFL iBT — зареєстровані торговельні марки ETS. TOEFL MASTER — незалежний освітній застосунок, не схвалений і не затверджений ETS.';

  @override
  String get estimateDisclaimer =>
      'Бали — орієнтовні оцінки для навчання, а не офіційні результати TOEFL.';

  @override
  String get retakeDiagnostic => 'Пройти тест рівня знову';

  @override
  String get resetProgress => 'Скинути прогрес';

  @override
  String get resetConfirm => 'Видалити всі заняття, рівні й вашу програму?';

  @override
  String get resetAction => 'Скинути';

  @override
  String moduleLabel(int module) {
    return 'Модуль $module';
  }

  @override
  String get adaptiveEasier => 'Адаптивно: легше';

  @override
  String get adaptiveHarder => 'Адаптивно: складніше';

  @override
  String get adaptiveSame => 'Адаптивно: той самий рівень';

  @override
  String moduleComplete(int module) {
    return 'Модуль $module завершено';
  }

  @override
  String get module2Intro =>
      'Модуль 2 підлаштовується під ваші результати в модулі 1.';

  @override
  String get sectionComplete => 'Розділ завершено';

  @override
  String sectionBand(String skill) {
    return 'Розділ «$skill»';
  }

  @override
  String get showTable => 'Показати таблицю даних';

  @override
  String get showChart => 'Показати графік';

  @override
  String get progressHeader => 'Прогрес';

  @override
  String get modelChoiceLabel => 'Версія пакета';

  @override
  String get nameNotSet => 'Не вказано';

  @override
  String get actionSave => 'Зберегти';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'Ваш особистий коуч для підготовки до TOEFL iBT';

  @override
  String get loginTitle => 'Вітаємо';

  @override
  String get loginBody =>
      'Увійдіть з акаунтом Google, щоб почати. Ваш прогрес і план надійно зберігаються й доступні на всіх ваших телефонах.';

  @override
  String get loginBenefitSync =>
      'Прогрес зберігається й синхронізується між телефонами';

  @override
  String get loginBenefitPlan => 'Програма під вас — аж до дня іспиту';

  @override
  String get loginBenefitAlerts => 'Сповіщення про нові вправи та уроки';

  @override
  String get loginOffline =>
      'Немає підключення до інтернету. Для входу потрібен інтернет, після цього застосунок працює й офлайн.';

  @override
  String get sessionExpired =>
      'Термін сеансу минув. Увійдіть знову: ваш прогрес на цьому телефоні збережено.';

  @override
  String get accountHeader => 'Акаунт і синхронізація';

  @override
  String get signInGoogle => 'Продовжити з Google';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'Не вдалося ввійти: $reason';
  }

  @override
  String get syncNow => 'Синхронізувати';

  @override
  String syncLast(String time) {
    return 'Остання синхронізація: $time';
  }

  @override
  String get syncNever => 'Ще не синхронізовано';

  @override
  String get syncRunning => 'Синхронізація…';

  @override
  String get syncOffline =>
      'Немає мережі. Вашу роботу збережено на цьому телефоні, її буде синхронізовано пізніше.';

  @override
  String get syncFailed =>
      'Синхронізація не вдалася. Спробу буде повторено автоматично.';

  @override
  String get signOut => 'Вийти';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count результату ще не дійшли до сервера. Якщо вийти зараз, їх буде видалено з цього телефона.',
      many:
          '$count результатів ще не дійшли до сервера. Якщо вийти зараз, їх буде видалено з цього телефона.',
      few:
          '$count результати ще не дійшли до сервера. Якщо вийти зараз, їх буде видалено з цього телефона.',
      one:
          '$count результат ще не дійшов до сервера. Якщо вийти зараз, його буде видалено з цього телефона.',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'Однаково вийти';

  @override
  String get deleteAccount => 'Видалити мій акаунт';

  @override
  String get deleteAccountConfirm =>
      'Видалити ваш акаунт і весь прогрес на нашому сервері? Цю дію не можна скасувати.';

  @override
  String get deleteAccountFailed =>
      'Не вдалося видалити акаунт. Перевірте з’єднання й повторіть спробу.';

  @override
  String get resetNeedsNetwork =>
      'Під’єднайтеся до інтернету, щоб скинути прогрес акаунта.';

  @override
  String get notificationsTitle => 'Сповіщення';

  @override
  String get notificationsEmpty =>
      'Сповіщень поки немає. Тут з’являться нові уроки й вправи.';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сповіщення, $count непрочитаного',
      many: 'Сповіщення, $count непрочитаних',
      few: 'Сповіщення, $count непрочитані',
      one: 'Сповіщення, $count непрочитане',
      zero: 'Сповіщення',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'Відкрити';

  @override
  String get newContentTitle => 'Доступні нові матеріали';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Готово $count нового матеріалу.',
      many: 'Готово $count нових матеріалів.',
      few: 'Готово $count нові матеріали.',
      one: 'Готовий $count новий матеріал.',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'Уроки';

  @override
  String get coursesEmpty =>
      'Уроків поки немає. Вони завантажуються автоматично, коли ви в мережі.';

  @override
  String get coursesEntry => 'Уроки й методи';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count уроку, доступні офлайн',
      many: '$count уроків, доступні офлайн',
      few: '$count уроки, доступні офлайн',
      one: '$count урок, доступний офлайн',
      zero: 'Завантажуються, коли ви в мережі',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'Чітка позиція';

  @override
  String get fbClearPositionBody =>
      'Ви одразу окреслюєте свою позицію, тож за вашою думкою легко стежити.';

  @override
  String get fbJoinDiscussionTitle => 'Ви долучаєтеся до обговорення';

  @override
  String get fbJoinDiscussionBody =>
      'Посилання на допис одногрупника показує, що ви ведете справжній діалог.';

  @override
  String get fbConcreteSupportTitle => 'Конкретні аргументи';

  @override
  String get fbConcreteSupportBody =>
      'Ваш приклад чи деталь робить аргумент переконливим.';

  @override
  String get fbEveryPointCoveredTitle => 'Усі пункти розкрито';

  @override
  String get fbEveryPointCoveredBody =>
      'Ваш лист відповідає на все, чого вимагає завдання.';

  @override
  String get fbPoliteRequestsTitle => 'Ввічливі прохання';

  @override
  String get fbPoliteRequestsBody =>
      'Фрази на кшталт «Could you…» зберігають тон, доречний для адресата.';

  @override
  String get fbLinkedIdeasTitle => 'Пов’язані думки';

  @override
  String get fbLinkedIdeasBody =>
      'Ви використовуєте різні сполучні слова, щоб поєднувати речення.';

  @override
  String get fbWellDevelopedTitle => 'Добре розкрито';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words слова',
      many: '$words слів',
      few: '$words слова',
      one: '$words слово',
    );
    return '$_temp0 — це більше за мінімум для цього завдання.';
  }

  @override
  String get fbCompletedTaskTitle => 'Ви виконали завдання';

  @override
  String get fbCompletedTaskBody =>
      'Написати повну відповідь в умовах браку часу — перший крок. Тепер зробімо її сильнішою.';

  @override
  String get fbCoverBulletsTitle => 'Розкрийте кожен пункт';

  @override
  String get fbCoverBulletsBody =>
      'Екзаменатори перевіряють, чи виконує лист усі три вимоги. Присвятіть кожній хоча б одне речення.';

  @override
  String get fbOpenGreetingTitle => 'Почніть із привітання';

  @override
  String get fbOpenGreetingBody =>
      'Почніть із «Dear…» або «Hi…», а потім укажіть ім’я чи посаду адресата.';

  @override
  String get fbCloseEmailTitle => 'Правильно завершіть лист';

  @override
  String get fbCloseEmailBody =>
      'Закінчіть рядком на кшталт «Thank you for your help. Best regards,» і своїм ім’ям.';

  @override
  String get fbOpinionFirstTitle => 'Спершу висловіть думку';

  @override
  String get fbOpinionFirstBody =>
      'Почніть з одного речення, що відповідає на запитання викладача, наприклад «I believe…».';

  @override
  String get fbAddExampleTitle => 'Додайте конкретний приклад';

  @override
  String get fbAddExampleBody =>
      'Підкріпіть головну причину конкретним випадком, уведеним словами «For example».';

  @override
  String get fbRespondClassmateTitle => 'Дайте відповідь одногрупнику';

  @override
  String fbRespondClassmateBody(String name) {
    return 'Згадайте ідею, яку висловив(-ла) $name, а потім погодьтеся або поясніть, чому бачите це інакше.';
  }

  @override
  String get fbDevelopAnswerTitle => 'Розгорніть відповідь';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words слова',
      many: '$words слів',
      few: '$words слова',
      one: '$words слово',
    );
    return 'Намагайтеся написати хоча б $_temp0: додайте причину й поясніть, чому вона важлива.';
  }

  @override
  String get fbVaryTransitionsTitle => 'Урізноманітніть зв’язки';

  @override
  String fbVaryTransitionsBody(String word) {
    return 'Ви повторюєте «$word». Чергуйте з «In addition», «Consequently» або «As a result».';
  }

  @override
  String get fbCapitalizationTitle => 'Перевірте великі літери';

  @override
  String get fbCapitalizationBody =>
      'Починайте кожне речення з великої літери й завжди пишіть «I» з великої.';

  @override
  String get fbBroadenVocabularyTitle => 'Розширте словниковий запас';

  @override
  String get fbBroadenVocabularyBody =>
      'Деякі слова часто повторюються. Використовуйте синоніми, щоб показати різноманітність.';

  @override
  String get fbConversationalPaceTitle => 'Розмовний темп';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm слова',
      many: '$wpm слів',
      few: '$wpm слів',
      one: '$wpm слова',
    );
    return 'Близько $_temp0 за хвилину: природно й легко сприймається.';
  }

  @override
  String get fbPersonalExamplesTitle => 'Особисті приклади';

  @override
  String get fbPersonalExamplesBody =>
      'Ви підкріплюєте відповіді власним досвідом, як і пропонує співбесіда.';

  @override
  String get fbClearOpinionsTitle => 'Чіткі думки';

  @override
  String get fbClearOpinionsBody =>
      'Коли вас питають про думку, ви спершу прямо її називаєте, а потім пояснюєте.';

  @override
  String get fbFewHesitationsTitle => 'Мало затинань';

  @override
  String get fbFewHesitationsBody =>
      'Слова-паразити на кшталт «um» трапляються рідко й не заважають змісту.';

  @override
  String get fbAnsweredEveryTitle => 'Ви відповіли на всі запитання';

  @override
  String get fbAnsweredEveryBody =>
      'Підтримувати розмову в умовах браку часу — ключова навичка. Тренуйтеся вголос щодня.';

  @override
  String get fbUseFullTimeTitle => 'Використайте всі 45 секунд';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунди',
      many: '$seconds секунд',
      few: '$seconds секунд',
      one: '$seconds секунди',
    );
    return 'Ви говорили близько $_temp0 на запитання. Додавайте до кожної відповіді причину й приклад.';
  }

  @override
  String get fbBuildFluencyTitle => 'Розвивайте плавність';

  @override
  String get fbBuildFluencyBody =>
      'Ваш темп був повільним. Відрепетируйте вступні фрази на кшталт «The main reason is…», доки вони не стануть автоматичними.';

  @override
  String get fbReduceFillersTitle => 'Менше слів-паразитів';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count слова-паразита',
      many: '$count слів-паразитів',
      few: '$count слова-паразити',
      one: '$count слово-паразит',
    );
    return 'Ми нарахували $_temp0. Коротка пауза звучить упевненіше, ніж «um».';
  }

  @override
  String get fbGiveExamplesTitle => 'Наводьте приклади';

  @override
  String get fbGiveExamplesBody =>
      'Перші запитання стосуються вашого досвіду: опишіть у кожній відповіді один конкретний момент.';

  @override
  String get fbLinkIdeasTitle => 'Пов’язуйте думки';

  @override
  String get fbLinkIdeasBody =>
      'Використовуйте між реченнями зв’язки на кшталт «because», «for example» та «on the other hand».';

  @override
  String get fbFirstAttemptTitle => 'Перша спроба';

  @override
  String get fbFirstAttemptBody =>
      'Цього разу майже не було чого оцінювати. Спробуйте ще раз і напишіть чи скажіть якомога більше.';

  @override
  String get fbFullAnswerTitle => 'Дайте повну відповідь';

  @override
  String get fbFullAnswerBody =>
      'Порожня або дуже коротка відповідь отримує 0. Почніть з одного речення, що відповідає на запитання.';

  @override
  String get fbUseModelTitle => 'Скористайтеся зразком відповіді';

  @override
  String get fbUseModelBody =>
      'Прочитайте вголос переформулювання нижче, а потім виконайте завдання ще раз своїми словами.';

  @override
  String get fbVaryStructureTitle => 'Урізноманітніть будову речень';

  @override
  String get fbVaryStructureBody =>
      'Поєднуйте короткі речення з довшими, де є «although», «which» або «because».';

  @override
  String get fbPreciseWordsTitle => 'Використовуйте точніші слова';

  @override
  String get fbPreciseWordsBody =>
      'Замінюйте загальні слова на кшталт «good» або «things» точною лексикою.';

  @override
  String get criterionElaboration => 'Розгорнутість';

  @override
  String get criterionLanguageRange => 'Мовне розмаїття';

  @override
  String get criterionAccuracy => 'Точність';

  @override
  String get criterionSocialConventions => 'Норми спілкування';

  @override
  String get criterionPaceFluency => 'Темп і плавність';

  @override
  String get analysisTitle => 'Аналіз відповіді';

  @override
  String get analysisStepPrepare => 'Готуємо вашу відповідь';

  @override
  String get analysisStepSend => 'Надсилаємо вашу відповідь';

  @override
  String get analysisStepAnalyse => 'Перевіряємо граматику і структуру';

  @override
  String get analysisStepAnalyseDevice =>
      'Перевіряємо граматику і структуру на цьому телефоні';

  @override
  String get analysisStepPlan => 'Оновлюємо вашу програму';

  @override
  String get analysisStepSave => 'Зберігаємо ваш результат';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: 'Перед вашою відповіддю в черзі $ahead відповіді.',
      many: 'Перед вашою відповіддю в черзі $ahead відповідей.',
      few: 'Перед вашою відповіддю в черзі $ahead відповіді.',
      one: 'Перед вашою відповіддю в черзі $ahead відповідь.',
      zero: 'Ваша відповідь наступна в черзі.',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'Немає підключення. Аналіз почнеться, щойно ви знову будете онлайн.';

  @override
  String get analysisFailedBody =>
      'Не вдалося завершити аналіз. Спробуйте ще раз або скористайтеся миттєвою оцінкою.';

  @override
  String get analysisCancelled =>
      'Аналіз скасовано. Цю відповідь не збережено.';

  @override
  String get analysisReadyTitle => 'Відгук коуча готовий';

  @override
  String analysisReadyBody(String task) {
    return '$task: перегляньте оцінку та виправлення.';
  }

  @override
  String get analysisCancelTitle => 'Скасувати аналіз?';

  @override
  String get analysisCancelBody =>
      'Цю відповідь не буде оцінено і збережено в історії.';

  @override
  String get analysisKeep => 'Продовжити аналіз';

  @override
  String get analysisCancel => 'Скасувати аналіз';

  @override
  String get analysisUseEstimate => 'Використати миттєву оцінку';

  @override
  String get analysisOpenFeedback => 'Переглянути відгук';

  @override
  String get analysisBackground => 'Продовжити у фоні';

  @override
  String get analysisLimitReached =>
      'Ви використали всі аналізи на сервері на сьогодні. Тому цю відповідь буде оцінено на цьому телефоні.';

  @override
  String get analysisBackgroundHint =>
      'Можна залишити цей екран і далі займатися. Ми повідомимо, щойно відгук буде готовий.';

  @override
  String get analysisNotFound => 'Цей аналіз більше недоступний.';

  @override
  String get analysisStripWaiting => 'Аналіз чекає на підключення';

  @override
  String get analysingShort => 'Аналіз…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Аналізуємо $count відповіді',
      many: 'Аналізуємо $count відповідей',
      few: 'Аналізуємо $count відповіді',
      one: 'Аналізуємо $count відповідь',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      'Загальна оцінка з’явиться, коли ваші відповіді з письма та говоріння буде проаналізовано. Можна залишити цей екран: ми повідомимо.';

  @override
  String get sectionPendingBody =>
      'Результат розділу з’явиться, коли ваші відповіді буде проаналізовано. Можна залишити цей екран: ми повідомимо.';

  @override
  String get engineBadge => 'Система педагогічного аналізу';

  @override
  String get engineNote =>
      'Ваші письмові відповіді та розшифровки усних відповідей надсилаються на наш сервер, де їх оцінює система педагогічного аналізу. Ваш голос ніколи не надсилається. Без підключення відповідь перевіряє пакет офлайн-аналізу, якщо його завантажено; інакше аналіз чекатиме, доки ви знову будете онлайн.';

  @override
  String get signingIn => 'Виконуємо вхід…';

  @override
  String get micStarting => 'Вмикаємо мікрофон…';

  @override
  String get sessionTitle => 'Заняття на сьогодні';

  @override
  String sessionStart(String duration) {
    return 'Почати заняття на $duration';
  }

  @override
  String get sessionAgain => 'Ще одне заняття';

  @override
  String get sessionSheetTitle => 'Скільки у вас часу?';

  @override
  String get sessionSheetHint =>
      'Заняття підлаштується під ваш час. Вибір збережеться до наступного разу.';

  @override
  String get sessionFlash => 'Експрес';

  @override
  String get sessionStandard => 'Стандарт';

  @override
  String get sessionFull => 'Повне';

  @override
  String get sessionFlashHint => '2–3 короткі вправи на ваше слабке місце';

  @override
  String get sessionStandardHint =>
      'Повний модуль з навички дня, потім швидке повторення';

  @override
  String get sessionFullHint =>
      'Модулі на час, як у день іспиту, і завдання з письма або говоріння';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count вправи',
      many: '$count вправ',
      few: '$count вправи',
      one: '$count вправа',
    );
    return '$_temp0 • близько $minutes хв';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'За планом, день $day: $skill';
  }

  @override
  String get sessionDoneTitle => 'Заняття завершено';

  @override
  String get sessionXpPending =>
      'XP за відповіді з письма та говоріння нарахуються, коли буде готовий розбір.';

  @override
  String minutesShort(int minutes) {
    return '$minutes хв';
  }

  @override
  String hoursShort(int hours) {
    return '$hours год';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'До іспиту $days дня',
      many: 'До іспиту $days днів',
      few: 'До іспиту $days дні',
      one: 'До іспиту $days день',
      zero: 'Іспит сьогодні',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'Інтенсивний режим';

  @override
  String get intensiveNote =>
      'Інтенсивний режим: усі вправи на час, як у день іспиту.';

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
    return 'Рівень $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return 'До рівня $level: $xp XP';
  }

  @override
  String xpToTier(int xp, String tier) {
    return 'До ступеня «$tier»: $xp XP';
  }

  @override
  String get goalTitle => 'Мета дня';

  @override
  String get goalReached => 'Мету дня досягнуто';

  @override
  String goalProgress(int xp, int goal) {
    return '$xp / $goal XP сьогодні';
  }

  @override
  String get tierFoundations => 'Основи';

  @override
  String get tierIntermediate => 'Середній';

  @override
  String get tierAdvanced => 'Просунутий';

  @override
  String get tierExpert => 'Експерт';

  @override
  String get tierMastery => 'Майстерність';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier, ступінь майстерності $index з 5';
  }

  @override
  String get badgeFirstSteps => 'Перші кроки';

  @override
  String get badgeFirstStepsHint => 'Виконайте першу вправу.';

  @override
  String get badgeDiagnostic => 'Точка відліку';

  @override
  String get badgeDiagnosticHint => 'Пройдіть тест рівня.';

  @override
  String get badgeAllSkills => 'Усі навички';

  @override
  String get badgeAllSkillsHint =>
      'Попрактикуйте кожну з чотирьох навичок хоча б раз.';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня поспіль',
      many: '$count днів поспіль',
      few: '$count дні поспіль',
      one: '$count день поспіль',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Займайтеся $count дня поспіль. Один день відпочинку на тиждень не перериває серію.',
      many:
          'Займайтеся $count днів поспіль. Один день відпочинку на тиждень не перериває серію.',
      few:
          'Займайтеся $count дні поспіль. Один день відпочинку на тиждень не перериває серію.',
      one:
          'Займайтеся $count день поспіль. Один день відпочинку на тиждень не перериває серію.',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'Без помилок';

  @override
  String get badgeFlawlessHint =>
      'Наберіть усі бали у вправі на 5 балів або більше.';

  @override
  String get badgeCoached => '10 розборів коуча';

  @override
  String get badgeCoachedHint =>
      'Надішліть на розбір 10 відповідей з письма або говоріння.';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'Наберіть загалом $xp XP.';
  }

  @override
  String get badgeAdvanced => 'Ступінь «Просунутий»';

  @override
  String get badgeAdvancedHint =>
      'Досягніть ступеня «Просунутий» в одній навичці.';

  @override
  String get badgeMastery => 'Повна майстерність';

  @override
  String get badgeMasteryHint =>
      'Досягніть ступеня «Майстерність» в одній навичці.';

  @override
  String badgeBand(String band) {
    return 'Бал $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'Досягніть загальної оцінки $band.';
  }

  @override
  String get badgeGoal => 'Стабільний тиждень';

  @override
  String get badgeGoalHint => 'Досягніть мети дня в 7 різних днів.';

  @override
  String get badgeEarned => 'Отримано';

  @override
  String get badgeLocked => 'Ще не отримано';

  @override
  String get badgesTitle => 'Значки';

  @override
  String badgesCount(int count, int total) {
    return '$count з $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'Досягнуто рівня $level';
  }

  @override
  String get rewardLevelBody =>
      'Регулярність дає результат. Складніші вправи дають більше XP.';

  @override
  String rewardTierTitle(String tier) {
    return 'Новий ступінь: «$tier»';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: ви піднялися на ступінь майстерності.';
  }

  @override
  String rewardGoalBody(int xp) {
    return 'Сьогодні $xp XP. Повертайтеся завтра, щоб продовжити серію.';
  }

  @override
  String get rewardAlso => 'Також отримано';

  @override
  String get studyHeader => 'Заняття';

  @override
  String get examDate => 'Дата іспиту';

  @override
  String get sessionLengthSetting => 'Звичайна тривалість заняття';

  @override
  String reminderHint(String time) {
    return 'Сповіщення о $time у дні, коли ви ще не займалися.';
  }

  @override
  String get reminderAt => 'Час нагадування';

  @override
  String get soundHeader => 'Звук';

  @override
  String get soundEffects => 'Звукові ефекти';

  @override
  String get soundEffectsHint =>
      'Неголосні звуки за правильні відповіді, пройдені модулі та нові рівні.';

  @override
  String get studyMusic => 'Музика для концентрації';

  @override
  String get studyMusicHint =>
      'Легка музика в стилі лоу-фай під час вправ. Вона ставиться на паузу під час аудіозаписів і коли ви говорите.';

  @override
  String get reminderChannel => 'Нагадування про заняття';

  @override
  String get reminderChannelHint =>
      'Одне нагадування на день, у вибраний вами час.';

  @override
  String get reminderTitle => 'Ваше заняття TOEFL готове';

  @override
  String reminderBody(String duration) {
    return 'Заняття на $duration сьогодні, і ви рухаєтеся далі.';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Збережіть серію в $count дня: вистачить короткого заняття.',
      many: 'Збережіть серію в $count днів: вистачить короткого заняття.',
      few: 'Збережіть серію в $count дні: вистачить короткого заняття.',
      one: 'Збережіть серію в $count день: вистачить короткого заняття.',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'До іспиту $days дня: заняття на сьогодні готове.',
      many: 'До іспиту $days днів: заняття на сьогодні готове.',
      few: 'До іспиту $days дні: заняття на сьогодні готове.',
      one: 'До іспиту $days день: заняття на сьогодні готове.',
      zero: 'День іспиту: вистачить легкого повторення. Успіхів!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'З поверненням';

  @override
  String get diagnosticResumeBody =>
      'Тест рівня на паузі. Ваші відповіді збережено: продовжте з того місця, де зупинилися.';

  @override
  String diagnosticProgress(int done, int total) {
    return 'Виконано вправ: $done / $total';
  }

  @override
  String get diagnosticResume => 'Продовжити тест';

  @override
  String get levelTestTitle => 'Тест рівня';

  @override
  String get levelTestStart => 'Почати тест';

  @override
  String minutesAbout(int minutes) {
    return 'Близько $minutes хв';
  }

  @override
  String get welcomeWhyLevel => 'Ваш рівень з кожної з чотирьох навичок';

  @override
  String get welcomeWhyProgram =>
      'Програма, побудована довкола дати вашого іспиту';

  @override
  String get welcomeWhyUnique =>
      'Тест, зібраний саме для вас: двох однакових немає';

  @override
  String get diagnosticPauseTitle => 'Поставити тест на паузу?';

  @override
  String get diagnosticPauseBody =>
      'Ваші відповіді збережено. Ви продовжите з цієї вправи, з тими самими запитаннями.';

  @override
  String get diagnosticPauseStay => 'Продовжити';

  @override
  String get diagnosticPauseLeave => 'Пауза';

  @override
  String get buildMyProgram => 'Скласти мою програму';

  @override
  String get programFollowsAnalyses =>
      'Ваші відповіді з письма й говоріння ще аналізуються. Програма врахує їх, щойно вони будуть готові.';

  @override
  String get goalDateTitle => 'Коли ваш іспит?';

  @override
  String get goalDateBody =>
      'Програма веде зворотний відлік до цього дня: спочатку методика, а в останні тижні — повні пробні іспити.';

  @override
  String get goalDatePick => 'Вибрати дату';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Через $months місяця',
      many: 'Через $months місяців',
      few: 'Через $months місяці',
      one: 'Через $months місяць',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'Дати ще немає';

  @override
  String get goalNoDateHint =>
      'Програма йде тиждень за тижнем. Додайте дату, коли запишетеся на іспит.';

  @override
  String get goalTargetTitle => 'Який бал вам потрібен?';

  @override
  String get goalTargetBody =>
      'Дізнайтеся, який бал вимагає ваш університет чи роботодавець, і виберіть його.';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'Близько $total / 120 • CEFR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'Ваш рівень сьогодні: $band';
  }

  @override
  String get goalTimeTitle => 'Скільки часу на день?';

  @override
  String get goalTimeBody =>
      'Виберіть навантаження, яке зможете тримати щодня. Його можна змінити перед кожним заняттям.';

  @override
  String get programCreate => 'Створити програму';

  @override
  String get programUpdate => 'Оновити програму';

  @override
  String get programBuildingResults => 'Вивчаємо ваші результати…';

  @override
  String get programBuildingWeeks => 'Плануємо ваші тижні…';

  @override
  String get programBuildingReady => 'Ваша програма готова';

  @override
  String get programTitle => 'Моя програма';

  @override
  String get programEdit => 'Змінити ціль';

  @override
  String get programThisWeek => 'Цей тиждень';

  @override
  String programWeekOf(int week, int total) {
    return 'Тиждень $week з $total';
  }

  @override
  String programFocus(String skill) {
    return 'Фокус тижня: $skill';
  }

  @override
  String get programUpcoming => 'Що далі';

  @override
  String get programCountdown => 'Днів до іспиту';

  @override
  String programExamOn(String date) {
    return 'Іспит: $date';
  }

  @override
  String get programOpenTitle => 'Ваша програма, тиждень за тижнем';

  @override
  String get programOpenBody =>
      'Додайте дату іспиту, і програма почне зворотний відлік.';

  @override
  String get programTodayBand => 'Зараз';

  @override
  String get programGoalBand => 'Ціль';

  @override
  String programPace(String time) {
    return '$time на день. Кожне заняття йде за планом дня.';
  }

  @override
  String get programAmbitious =>
      'Ціль амбітна для часу, що залишився. Займайтеся в рівному темпі або, якщо можна, перенесіть іспит.';

  @override
  String get programReached =>
      'Ви вже на цільовому рівні. Програма допоможе втримати його й створити запас.';

  @override
  String get phaseFoundations => 'Основи';

  @override
  String get phaseStrengthening => 'Закріплення';

  @override
  String get phaseSimulation => 'Пробні іспити';

  @override
  String get phaseFinalStretch => 'Фінішна пряма';

  @override
  String get phaseFoundationsHint =>
      'Короткі вправи з підказками з найслабших навичок, щоб опанувати методику.';

  @override
  String get phaseStrengtheningHint =>
      'Довші вправи й розділи на час, із розбором ваших помилок.';

  @override
  String get phaseSimulationHint =>
      'Умови іспиту: розділи на час і повний пробний тест щотижня.';

  @override
  String get phaseFinalStretchHint =>
      'Легка регулярна практика, щоб прийти на іспит відпочилими й упевненими.';

  @override
  String get homeWeekDone => 'План на тиждень виконано';

  @override
  String get myGoal => 'Моя ціль';
}
