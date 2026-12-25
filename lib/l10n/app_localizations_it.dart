// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'Home';

  @override
  String get navPractice => 'Pratica';

  @override
  String get navCoach => 'Coach IA';

  @override
  String get navStats => 'Progressi';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get actionContinue => 'Continua';

  @override
  String get actionNext => 'Avanti';

  @override
  String get actionPrevious => 'Indietro';

  @override
  String get actionSubmit => 'Invia';

  @override
  String get actionCancel => 'Annulla';

  @override
  String get actionRetry => 'Riprova';

  @override
  String get actionStart => 'Inizia';

  @override
  String get actionSkip => 'Salta';

  @override
  String get backToDashboard => 'Torna alla home';

  @override
  String get pedagogicalEstimate => 'Stima didattica';

  @override
  String get notOfficial => 'Stima didattica • Non ufficiale';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'Circa $score / 120 (scala 2026)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'QCER $cefr';
  }

  @override
  String levelN(int level) {
    return 'Livello $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'Liv. $level/5';
  }

  @override
  String get adaptive => 'Adattivo';

  @override
  String get quitTitle => 'Uscire da questo esercizio?';

  @override
  String get quitBody => 'Le tue risposte non verranno salvate.';

  @override
  String get quitLeave => 'Esci';

  @override
  String get quitStay => 'Resta';

  @override
  String get loadError => 'Impossibile caricare i contenuti.';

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
      'Completa le lettere mancanti delle parole in un paragrafo.';

  @override
  String get taskDescReadDailyLife =>
      'Brevi testi di vita quotidiana: avvisi, messaggi, orari.';

  @override
  String get taskDescReadAcademicPassage =>
      'Un testo accademico di circa 200 parole, 5 domande.';

  @override
  String get taskDescListenChooseResponse =>
      'Ascolta una frase e scegli la risposta migliore.';

  @override
  String get taskDescListenConversation =>
      'Una breve conversazione, 2 domande.';

  @override
  String get taskDescListenAnnouncement =>
      'Un annuncio del campus o del corso, 2 domande.';

  @override
  String get taskDescListenAcademicTalk => 'Una breve lezione, 4 domande.';

  @override
  String get taskDescBuildSentence =>
      'Metti le parole in ordine per formare una risposta corretta.';

  @override
  String get taskDescWriteEmail => 'Scrivi un\'email in 7 minuti.';

  @override
  String get taskDescAcademicDiscussion =>
      'Partecipa a una discussione di classe in 10 minuti.';

  @override
  String get taskDescListenAndRepeat =>
      'Ripeti 7 frasi esattamente come le senti.';

  @override
  String get taskDescTakeInterview =>
      'Rispondi a 4 domande di un colloquio, 45 secondi ciascuna.';

  @override
  String get blockerTimeManagement => 'Gestione del tempo';

  @override
  String get blockerFluency => 'Scorrevolezza';

  @override
  String get blockerArgumentation => 'Argomentazione';

  @override
  String get blockerOrganization => 'Organizzazione';

  @override
  String get blockerVocabulary => 'Lessico';

  @override
  String get blockerGrammar => 'Grammatica';

  @override
  String get blockerDetailComprehension => 'Comprensione dei dettagli';

  @override
  String get blockerInference => 'Inferenza';

  @override
  String get blockerSocialConventions => 'Tono e convenzioni';

  @override
  String get blockerIntelligibility => 'Intelligibilità';

  @override
  String get blockerTipTimeManagement =>
      'Resti senza tempo o finisci di corsa. Allenati con il timer e vai avanti quando una domanda ti blocca.';

  @override
  String get blockerTipFluency =>
      'Pause e intercalari accorciano le tue risposte. Esercitati a parlare per tutto il tempo senza fermarti.';

  @override
  String get blockerTipArgumentation =>
      'Esprimi una posizione chiara e sostienila con una ragione e un esempio concreto.';

  @override
  String get blockerTipOrganization =>
      'Collega le idee con i connettivi e tieni un\'idea principale per frase.';

  @override
  String get blockerTipVocabulary =>
      'Le parole sconosciute bloccano la comprensione. Impara il lessico nel contesto e riutilizza i sinonimi.';

  @override
  String get blockerTipGrammar =>
      'Gli errori di grammatica abbassano la tua accuratezza. Controlla forme verbali, concordanze e ordine delle parole.';

  @override
  String get blockerTipDetailComprehension =>
      'Ti sfuggono dettagli specifici. Prima di scegliere, trova la frase esatta che risponde.';

  @override
  String get blockerTipInference =>
      'Il significato implicito ti mette in difficoltà. Chiediti cosa suggerisce chi parla, non solo cosa dice.';

  @override
  String get blockerTipSocialConventions =>
      'Adatta il tono a chi legge: un saluto, richieste cortesi e una chiusura.';

  @override
  String get blockerTipIntelligibility =>
      'Alcune parole non sono state riconosciute. Parla in modo chiaro e con un ritmo costante.';

  @override
  String get focusTargetedDrill => 'Esercizio mirato';

  @override
  String get focusGuidedPractice => 'Pratica guidata';

  @override
  String get focusCoachTask => 'Compito corretto dal coach';

  @override
  String get focusTimedSection => 'Sezione a tempo';

  @override
  String get focusReview => 'Ripasso settimanale';

  @override
  String hello(String name) {
    return 'Ciao, $name';
  }

  @override
  String get helloNoName => 'Ciao';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Serie di studio di $count giorni',
      one: 'Serie di studio di 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'Doppio punteggio stimato';

  @override
  String get noScoreYet =>
      'Fai il test di livello per ottenere la tua prima stima.';

  @override
  String get notAssessed => 'Non valutato';

  @override
  String get markDayDone => 'Segna come fatto';

  @override
  String get practiceTitle => 'Pratica per abilità';

  @override
  String get practiceForYou => 'Consigliato per te';

  @override
  String get modeGuided => 'Pratica guidata';

  @override
  String get modeTimed => 'Sezione a tempo';

  @override
  String get guidedHelp =>
      'Suggerimenti, trascrizioni e una spiegazione dopo ogni risposta.';

  @override
  String get timedHelp =>
      'Tempi ufficiali. Reading e Listening si adattano tra il modulo 1 e il modulo 2.';

  @override
  String startSection(String skill) {
    return 'Inizia la sezione $skill';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'Circa $minutes min • $items compiti';
  }

  @override
  String get coachBadge => 'Coach IA';

  @override
  String questionOf(int current, int total) {
    return 'Domanda $current di $total';
  }

  @override
  String get showHint => 'Mostra un suggerimento';

  @override
  String get hint => 'Suggerimento';

  @override
  String get answerCorrect => 'Corretto';

  @override
  String get answerIncorrect => 'Non proprio';

  @override
  String get explanation => 'Spiegazione';

  @override
  String blockerLabel(String blocker) {
    return 'Punto debole: $blocker';
  }

  @override
  String get checkAnswer => 'Verifica';

  @override
  String get seeResults => 'Vedi i risultati';

  @override
  String get timeLeft => 'Tempo rimasto';

  @override
  String get completeWordsInstruction =>
      'Completa le lettere mancanti per finire il testo.';

  @override
  String gapSemantics(String start) {
    return 'Lettere mancanti dopo $start';
  }

  @override
  String get playAudio => 'Riproduci';

  @override
  String get pauseAudio => 'Pausa';

  @override
  String get replayAudio => 'Riascolta';

  @override
  String get listenOnce => 'Modalità a tempo: puoi ascoltare una sola volta.';

  @override
  String speedLabel(String value) {
    return 'Velocità ${value}x';
  }

  @override
  String get viewTranscript => 'Vedi la trascrizione (modalità guidata)';

  @override
  String get hideTranscript => 'Nascondi la trascrizione';

  @override
  String get listenFirst => 'Ascolta l\'audio, poi rispondi alle domande.';

  @override
  String get nowPlaying => 'In riproduzione…';

  @override
  String get audioDone => 'Audio terminato';

  @override
  String get ttsUnavailable =>
      'Riproduzione non riuscita. Controlla il motore di sintesi vocale nelle impostazioni del telefono.';

  @override
  String get buildSentenceInstruction =>
      'Tocca le parole nell\'ordine giusto per completare la risposta. Una parola è in più.';

  @override
  String get clearAnswer => 'Cancella';

  @override
  String itemOf(int current, int total) {
    return 'Elemento $current di $total';
  }

  @override
  String get yourAnswer => 'La tua risposta';

  @override
  String get correctAnswer => 'Risposta corretta';

  @override
  String get noAnswer => 'Nessuna risposta';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parole',
      one: '1 parola',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words parole';
  }

  @override
  String get draftSaved => 'Bozza salvata sul telefono';

  @override
  String get submitToCoach => 'Invia al Coach IA per l\'analisi';

  @override
  String get emailTo => 'A';

  @override
  String get emailSubject => 'Oggetto';

  @override
  String get inYourEmail => 'Nella tua email:';

  @override
  String get writeHere => 'Inizia a scrivere…';

  @override
  String get professorQuestion => 'Domanda del professore';

  @override
  String get classmates => 'Compagni di corso';

  @override
  String get submitEmptyTitle => 'Inviare una risposta breve?';

  @override
  String get submitEmptyBody =>
      'La tua risposta è più breve della lunghezza consigliata. Le risposte brevi ottengono punteggi più bassi.';

  @override
  String get repeatInstruction =>
      'Ascolta ogni frase, poi ripetila esattamente come l\'hai sentita.';

  @override
  String sentenceOf(int current, int total) {
    return 'Frase $current di $total';
  }

  @override
  String get listenNow => 'Ascolta…';

  @override
  String get recordingTapToFinish => 'Registrazione… Tocca per terminare';

  @override
  String get sttReady => 'Riconoscimento vocale locale pronto';

  @override
  String get sttUnavailable =>
      'Il riconoscimento vocale non è disponibile. Consenti l\'accesso al microfono e installa il pacchetto vocale offline in inglese.';

  @override
  String get weHeard => 'Abbiamo sentito';

  @override
  String get missingWords => 'Parole mancanti';

  @override
  String get nothingHeard => 'Non è stato riconosciuto nulla.';

  @override
  String get interviewInstruction =>
      'Rispondi a ogni domanda nel modo più completo possibile. Hai 45 secondi per domanda.';

  @override
  String get getReady => 'Preparati…';

  @override
  String repeatScore(String score) {
    return 'Punteggio $score / 5';
  }

  @override
  String get modelAnswer => 'Risposta modello';

  @override
  String get resultsTitle => 'Risultati';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'Banda stimata';

  @override
  String levelUp(int level) {
    return 'Sali di livello: i prossimi esercizi saranno di livello $level.';
  }

  @override
  String levelDown(int level) {
    return 'Livello portato a $level per consolidare.';
  }

  @override
  String levelSame(int level) {
    return 'Livello $level confermato.';
  }

  @override
  String get reviewAnswers => 'Rivedi le tue risposte';

  @override
  String get practiseAgain => 'Esercitati di nuovo';

  @override
  String get allCorrect => 'Tutte le risposte sono corrette.';

  @override
  String get feedbackTitle => 'Feedback del Coach IA';

  @override
  String get onDeviceBadge => 'Pacchetto di analisi offline';

  @override
  String get rulesBadge => 'Griglia a regole';

  @override
  String taskScore(String score) {
    return 'Punteggio del compito $score / 5';
  }

  @override
  String get whatWentWell => 'Cosa hai fatto bene';

  @override
  String get priorityImprovements => 'Miglioramenti prioritari';

  @override
  String get modelReformulation => 'Riformulazione modello';

  @override
  String get copy => 'Copia';

  @override
  String get copied => 'Copiato';

  @override
  String get addToPlan => 'Aggiungi al mio programma';

  @override
  String get addedToPlan => 'Il tuo programma ora punta su queste priorità.';

  @override
  String get feedbackLanguageNote =>
      'La risposta modello resta in inglese, la lingua del test.';

  @override
  String get coachTitle => 'Coach IA';

  @override
  String get coachIntro =>
      'Corregge il tuo Writing e il tuo Speaking con i criteri del TOEFL: punti di forza, 2–3 priorità e una risposta modello.';

  @override
  String get modelReady => 'Scaricato e pronto';

  @override
  String get modelNotInstalled => 'Non scaricato';

  @override
  String modelDownloading(int percent) {
    return 'Download in corso… $percent%';
  }

  @override
  String get modelErrorWifi =>
      'Connettiti al Wi-Fi per scaricare o disattiva «Solo Wi-Fi».';

  @override
  String get modelErrorFailed =>
      'Download non riuscito. Controlla la connessione e riprova.';

  @override
  String get modelErrorDevice =>
      'Questo telefono non può eseguire il pacchetto di analisi offline. La griglia a regole correggerà le tue risposte.';

  @override
  String get usingRules =>
      'Finché il pacchetto non è pronto, la griglia a regole corregge le tue risposte.';

  @override
  String get coachedTasks => 'Compiti corretti';

  @override
  String get recurringBlockers => 'I tuoi punti deboli ricorrenti';

  @override
  String get noBlockers => 'Nessun punto debole individuato per ora.';

  @override
  String get recentFeedback => 'Feedback recenti';

  @override
  String get noFeedback =>
      'Invia un compito di Writing o Speaking per ricevere il tuo primo feedback.';

  @override
  String get downloadModel => 'Scarica il pacchetto';

  @override
  String get welcomeTitle => 'Scopri il tuo livello TOEFL';

  @override
  String get welcomeBody =>
      'Fai il test di livello una volta: misura le quattro abilità e dà forma a un programma fatto per te, fino al giorno dell\'esame.';

  @override
  String get yourName => 'Il tuo nome';

  @override
  String get diagnosticCardBody =>
      'Reading, Listening, Writing e Speaking nel formato TOEFL iBT 2026.';

  @override
  String partOf(int current, int total) {
    return 'Parte $current di $total';
  }

  @override
  String get diagnosticSaving => 'Calcolo del tuo punto di partenza…';

  @override
  String get baselineTitle => 'Il tuo punto di partenza';

  @override
  String get diagnosticComplete => 'Test di livello completato';

  @override
  String get priorityBlocker => 'Punto debole prioritario';

  @override
  String get startingLevels =>
      'I livelli di partenza per la pratica adattiva sono stati impostati.';

  @override
  String get statsTitle => 'Progressi';

  @override
  String get scoreEvolution => 'Andamento del punteggio';

  @override
  String get last30Days => 'Ultimi 30 giorni';

  @override
  String get notEnoughData =>
      'Completa qualche sessione per vedere la tua curva.';

  @override
  String get skillMastery => 'Padronanza delle abilità';

  @override
  String get recentSessions => 'Sessioni recenti';

  @override
  String get showMore => 'Mostra altro';

  @override
  String get noSessions => 'Ancora nessuna sessione.';

  @override
  String get today => 'Oggi';

  @override
  String get yesterday => 'Ieri';

  @override
  String targetBand(String band) {
    return 'Obiettivo $band';
  }

  @override
  String chartSemantics(String band) {
    return 'Banda complessiva degli ultimi 30 giorni, l\'ultima è $band';
  }

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get offlineCoach => 'Pacchetto di analisi offline';

  @override
  String get packStandardHint =>
      'Il feedback migliore. Adatto ai telefoni con almeno 8 GB di RAM.';

  @override
  String get packCompactHint =>
      'Pacchetto più leggero per telefoni con meno memoria.';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'Scarica solo con Wi-Fi';

  @override
  String get verifyModel => 'Verifica';

  @override
  String get removeModel => 'Rimuovi';

  @override
  String get removeModelConfirm =>
      'Rimuovere il pacchetto da questo telefono? Potrai scaricarlo di nuovo più tardi.';

  @override
  String get preferences => 'Preferenze';

  @override
  String get language => 'Lingua';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get displayName => 'Nome';

  @override
  String get reminderTime => 'Promemoria di studio giornaliero';

  @override
  String get explanationsInEnglish => 'Spiegazioni in inglese';

  @override
  String get explanationsInEnglishHint =>
      'Mostra suggerimenti, spiegazioni e feedback del coach in inglese invece che nella lingua dell\'app. I test sono sempre in inglese.';

  @override
  String get ruleFallback => 'Correzione di riserva a regole';

  @override
  String get ruleFallbackHint =>
      'Corregge le risposte con la griglia quando il modello non è disponibile.';

  @override
  String get about => 'Informazioni';

  @override
  String versionLabel(String version) {
    return 'Versione $version';
  }

  @override
  String get trademark =>
      'TOEFL e TOEFL iBT sono marchi registrati di ETS. TOEFL MASTER è un\'app didattica indipendente, non sostenuta né approvata da ETS.';

  @override
  String get estimateDisclaimer =>
      'I punteggi sono stime didattiche, non punteggi TOEFL ufficiali.';

  @override
  String get retakeDiagnostic => 'Rifai il test di livello';

  @override
  String get resetProgress => 'Azzera i progressi';

  @override
  String get resetConfirm =>
      'Eliminare tutte le sessioni, i livelli e il tuo programma?';

  @override
  String get resetAction => 'Azzera';

  @override
  String moduleLabel(int module) {
    return 'Modulo $module';
  }

  @override
  String get adaptiveEasier => 'Adattivo: più facile';

  @override
  String get adaptiveHarder => 'Adattivo: più difficile';

  @override
  String get adaptiveSame => 'Adattivo: stesso livello';

  @override
  String moduleComplete(int module) {
    return 'Modulo $module completato';
  }

  @override
  String get module2Intro =>
      'Il modulo 2 si adatta a come è andato il modulo 1.';

  @override
  String get sectionComplete => 'Sezione completata';

  @override
  String sectionBand(String skill) {
    return 'Sezione $skill';
  }

  @override
  String get showTable => 'Mostra la tabella dei dati';

  @override
  String get showChart => 'Mostra il grafico';

  @override
  String get progressHeader => 'Progressi';

  @override
  String get modelChoiceLabel => 'Versione del pacchetto';

  @override
  String get nameNotSet => 'Non impostato';

  @override
  String get actionSave => 'Salva';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'Il tuo coach personale per il TOEFL iBT';

  @override
  String get loginTitle => 'Ti diamo il benvenuto';

  @override
  String get loginBody =>
      'Accedi con il tuo account Google per iniziare. I tuoi progressi e il tuo piano restano al sicuro e ti seguono su tutti i tuoi telefoni.';

  @override
  String get loginBenefitSync =>
      'Progressi salvati e sincronizzati tra i tuoi telefoni';

  @override
  String get loginBenefitPlan =>
      'Un programma su misura, fino al giorno dell\'esame';

  @override
  String get loginBenefitAlerts =>
      'Avvisi appena arrivano nuovi esercizi e lezioni';

  @override
  String get loginOffline =>
      'Nessuna connessione a Internet. Per accedere serve Internet; dopo, l\'app funziona anche offline.';

  @override
  String get sessionExpired =>
      'La tua sessione è scaduta. Accedi di nuovo: i tuoi progressi su questo telefono restano salvati.';

  @override
  String get accountHeader => 'Account e sincronizzazione';

  @override
  String get signInGoogle => 'Continua con Google';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'Accesso non riuscito: $reason';
  }

  @override
  String get syncNow => 'Sincronizza ora';

  @override
  String syncLast(String time) {
    return 'Ultima sincronizzazione: $time';
  }

  @override
  String get syncNever => 'Non ancora sincronizzato';

  @override
  String get syncRunning => 'Sincronizzazione in corso…';

  @override
  String get syncOffline =>
      'Offline. Il tuo lavoro è salvato su questo telefono e verrà sincronizzato più tardi.';

  @override
  String get syncFailed =>
      'Sincronizzazione non riuscita. Verrà ritentata automaticamente.';

  @override
  String get signOut => 'Esci';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count risultati non sono ancora arrivati al server. Se esci ora, verranno eliminati da questo telefono.',
      one: '1 risultato non è ancora arrivato al server. Se esci ora, verrà eliminato da questo telefono.',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'Esci comunque';

  @override
  String get deleteAccount => 'Elimina il mio account';

  @override
  String get deleteAccountConfirm =>
      'Eliminare il tuo account e tutti i tuoi progressi dal nostro server? L\'operazione non può essere annullata.';

  @override
  String get deleteAccountFailed =>
      'Impossibile eliminare l\'account. Controlla la connessione e riprova.';

  @override
  String get resetNeedsNetwork =>
      'Connettiti a Internet per azzerare i progressi del tuo account.';

  @override
  String get notificationsTitle => 'Notifiche';

  @override
  String get notificationsEmpty =>
      'Ancora nessuna notifica. Qui compariranno le nuove lezioni e i nuovi esercizi.';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifiche, $count da leggere',
      one: 'Notifiche, 1 da leggere',
      zero: 'Notifiche',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'Apri';

  @override
  String get newContentTitle => 'Nuovi contenuti disponibili';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuovi contenuti sono pronti.',
      one: '1 nuovo contenuto è pronto.',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'Lezioni';

  @override
  String get coursesEmpty =>
      'Ancora nessuna lezione. Vengono scaricate automaticamente quando sei online.';

  @override
  String get coursesEntry => 'Lezioni e metodi';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lezioni, leggibili offline',
      one: '1 lezione, leggibile offline',
      zero: 'Scaricate quando sei online',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'Posizione chiara';

  @override
  String get fbClearPositionBody =>
      'Dichiari subito come la pensi, quindi il tuo intervento è facile da seguire.';

  @override
  String get fbJoinDiscussionTitle => 'Partecipi alla discussione';

  @override
  String get fbJoinDiscussionBody =>
      'Riprendere il post di un compagno mostra che stai contribuendo a una vera conversazione.';

  @override
  String get fbConcreteSupportTitle => 'Supporto concreto';

  @override
  String get fbConcreteSupportBody =>
      'Il tuo esempio o dettaglio rende l\'argomentazione convincente.';

  @override
  String get fbEveryPointCoveredTitle => 'Tutti i punti trattati';

  @override
  String get fbEveryPointCoveredBody =>
      'La tua email risponde a ogni richiesta del compito.';

  @override
  String get fbPoliteRequestsTitle => 'Richieste cortesi';

  @override
  String get fbPoliteRequestsBody =>
      'Espressioni come “Could you…” mantengono il tono adatto a chi legge.';

  @override
  String get fbLinkedIdeasTitle => 'Idee collegate';

  @override
  String get fbLinkedIdeasBody =>
      'Usi diverse transizioni per collegare le tue frasi.';

  @override
  String get fbWellDevelopedTitle => 'Ben sviluppato';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words parole',
      one: '1 parola',
    );
    return 'Con $_temp0 superi il minimo richiesto per questo compito.';
  }

  @override
  String get fbCompletedTaskTitle => 'Hai completato il compito';

  @override
  String get fbCompletedTaskBody =>
      'Scrivere una risposta completa sotto pressione è il primo passo; ora rendiamola più solida.';

  @override
  String get fbCoverBulletsTitle => 'Tratta ogni punto';

  @override
  String get fbCoverBulletsBody =>
      'I valutatori controllano che l\'email faccia tutte e tre le cose richieste. Dedica almeno una frase a ciascuna.';

  @override
  String get fbOpenGreetingTitle => 'Inizia con un saluto';

  @override
  String get fbOpenGreetingBody =>
      'Inizia con “Dear…” o “Hi…” seguito dal nome o dal ruolo di chi legge.';

  @override
  String get fbCloseEmailTitle => 'Chiudi bene l\'email';

  @override
  String get fbCloseEmailBody =>
      'Termina con una riga come “Thank you for your help. Best regards,” e il tuo nome.';

  @override
  String get fbOpinionFirstTitle => 'Esprimi prima la tua opinione';

  @override
  String get fbOpinionFirstBody =>
      'Inizia con una frase che risponda alla domanda del professore, per esempio “I believe…”.';

  @override
  String get fbAddExampleTitle => 'Aggiungi un esempio specifico';

  @override
  String get fbAddExampleBody =>
      'Sostieni la tua ragione principale con un caso concreto introdotto da “For example”.';

  @override
  String get fbRespondClassmateTitle => 'Rispondi a un compagno';

  @override
  String fbRespondClassmateBody(String name) {
    return 'Riprendi l\'idea di $name, poi dichiarati d\'accordo o spiega perché la vedi diversamente.';
  }

  @override
  String get fbDevelopAnswerTitle => 'Sviluppa la tua risposta';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words parole',
      one: '1 parola',
    );
    return 'Punta ad almeno $_temp0: aggiungi una ragione e spiega perché è importante.';
  }

  @override
  String get fbVaryTransitionsTitle => 'Varia le transizioni';

  @override
  String fbVaryTransitionsBody(String word) {
    return 'Ripeti “$word”. Alternalo con “In addition”, “Consequently” o “As a result”.';
  }

  @override
  String get fbCapitalizationTitle => 'Controlla le maiuscole';

  @override
  String get fbCapitalizationBody =>
      'Inizia ogni frase con la maiuscola e scrivi sempre “I” maiuscolo.';

  @override
  String get fbBroadenVocabularyTitle => 'Amplia il tuo lessico';

  @override
  String get fbBroadenVocabularyBody =>
      'Diverse parole tornano spesso. Usa sinonimi per mostrare varietà.';

  @override
  String get fbConversationalPaceTitle => 'Ritmo da conversazione';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm parole',
      one: '1 parola',
    );
    return 'Circa $_temp0 al minuto: naturale e facile da seguire.';
  }

  @override
  String get fbPersonalExamplesTitle => 'Esempi personali';

  @override
  String get fbPersonalExamplesBody =>
      'Sostieni le risposte con la tua esperienza, come invita a fare il colloquio.';

  @override
  String get fbClearOpinionsTitle => 'Opinioni chiare';

  @override
  String get fbClearOpinionsBody =>
      'Quando ti chiedono un\'opinione, la dici subito prima di spiegarla.';

  @override
  String get fbFewHesitationsTitle => 'Poche esitazioni';

  @override
  String get fbFewHesitationsBody =>
      'Intercalari come “um” sono rari e non ostacolano il significato.';

  @override
  String get fbAnsweredEveryTitle => 'Hai risposto a tutte le domande';

  @override
  String get fbAnsweredEveryBody =>
      'Mandare avanti la conversazione sotto pressione è l\'abilità chiave. Continua a esercitarti ad alta voce ogni giorno.';

  @override
  String get fbUseFullTimeTitle => 'Usa tutti i 45 secondi';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondi',
      one: '1 secondo',
    );
    return 'Hai parlato circa $_temp0 per domanda. Aggiungi una ragione e un esempio a ogni risposta.';
  }

  @override
  String get fbBuildFluencyTitle => 'Migliora la scorrevolezza';

  @override
  String get fbBuildFluencyBody =>
      'Il tuo ritmo era lento. Prova le frasi d\'apertura come “The main reason is…” finché non ti vengono in automatico.';

  @override
  String get fbReduceFillersTitle => 'Riduci gli intercalari';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count intercalari',
      one: '1 intercalare',
    );
    return 'Abbiamo contato $_temp0. Una breve pausa silenziosa suona più sicura di “um”.';
  }

  @override
  String get fbGiveExamplesTitle => 'Fai degli esempi';

  @override
  String get fbGiveExamplesBody =>
      'Le prime domande riguardano la tua esperienza: descrivi un momento specifico per ciascuna.';

  @override
  String get fbLinkIdeasTitle => 'Collega le idee';

  @override
  String get fbLinkIdeasBody =>
      'Usa connettivi come “because”, “for example” e “on the other hand” tra una frase e l\'altra.';

  @override
  String get fbFirstAttemptTitle => 'Un primo tentativo';

  @override
  String get fbFirstAttemptBody =>
      'Questa volta non c\'era quasi nulla da valutare. Riprova e scrivi o parla il più possibile.';

  @override
  String get fbFullAnswerTitle => 'Dai una risposta completa';

  @override
  String get fbFullAnswerBody =>
      'Una risposta vuota o molto breve vale 0. Inizia con una frase che risponda alla domanda.';

  @override
  String get fbUseModelTitle => 'Usa la risposta modello';

  @override
  String get fbUseModelBody =>
      'Leggi ad alta voce la riformulazione qui sotto, poi rifai il compito con parole tue.';

  @override
  String get fbVaryStructureTitle => 'Varia la struttura delle frasi';

  @override
  String get fbVaryStructureBody =>
      'Alterna frasi brevi e frasi più lunghe con “although”, “which” o “because”.';

  @override
  String get fbPreciseWordsTitle => 'Usa parole più precise';

  @override
  String get fbPreciseWordsBody =>
      'Sostituisci parole generiche come “good” o “things” con un lessico preciso.';

  @override
  String get criterionElaboration => 'Sviluppo';

  @override
  String get criterionLanguageRange => 'Varietà linguistica';

  @override
  String get criterionAccuracy => 'Accuratezza';

  @override
  String get criterionSocialConventions => 'Convenzioni sociali';

  @override
  String get criterionPaceFluency => 'Ritmo e scorrevolezza';

  @override
  String get analysisTitle => 'Analisi della risposta';

  @override
  String get analysisStepPrepare => 'Preparazione della risposta';

  @override
  String get analysisStepSend => 'Invio della risposta';

  @override
  String get analysisStepAnalyse => 'Verifica di grammatica e struttura';

  @override
  String get analysisStepAnalyseDevice =>
      'Verifica di grammatica e struttura su questo telefono';

  @override
  String get analysisStepPlan => 'Aggiornamento del tuo programma';

  @override
  String get analysisStepSave => 'Salvataggio del risultato';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: 'Ci sono $ahead risposte prima della tua.',
      one: 'C\'è 1 risposta prima della tua.',
      zero: 'La tua risposta è la prossima.',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'Nessuna connessione. L\'analisi partirà appena tornerai online.';

  @override
  String get analysisFailedBody =>
      'Non è stato possibile completare l\'analisi. Riprova o usa la stima immediata.';

  @override
  String get analysisCancelled =>
      'Analisi annullata. Questa risposta non è stata salvata.';

  @override
  String get analysisReadyTitle => 'Il tuo feedback è pronto';

  @override
  String analysisReadyBody(String task) {
    return '$task: guarda il punteggio e le correzioni.';
  }

  @override
  String get analysisCancelTitle => 'Annullare questa analisi?';

  @override
  String get analysisCancelBody =>
      'Questa risposta non verrà valutata né salvata nella tua cronologia.';

  @override
  String get analysisKeep => 'Continua l\'analisi';

  @override
  String get analysisCancel => 'Annulla l\'analisi';

  @override
  String get analysisUseEstimate => 'Usa la stima immediata';

  @override
  String get analysisOpenFeedback => 'Vedi il feedback';

  @override
  String get analysisBackground => 'Continua in background';

  @override
  String get analysisLimitReached =>
      'Hai usato le analisi di oggi sul server. Questa risposta viene quindi valutata su questo telefono.';

  @override
  String get analysisBackgroundHint =>
      'Puoi lasciare questa schermata e continuare ad allenarti. Ti avviseremo appena il feedback sarà pronto.';

  @override
  String get analysisNotFound => 'Questa analisi non è più disponibile.';

  @override
  String get analysisStripWaiting => 'Analisi in attesa di connessione';

  @override
  String get analysingShort => 'Analisi in corso…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Analisi di $count risposte',
      one: 'Analisi della tua risposta',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      'La stima complessiva comparirà quando le tue risposte di Writing e Speaking saranno analizzate. Puoi lasciare questa schermata: ti avviseremo.';

  @override
  String get sectionPendingBody =>
      'Il punteggio della sezione comparirà quando le tue risposte saranno analizzate. Puoi lasciare questa schermata: ti avviseremo.';

  @override
  String get engineBadge => 'Motore di analisi didattica';

  @override
  String get engineNote =>
      'Le tue risposte di Writing e le trascrizioni delle tue risposte di Speaking vengono inviate al nostro server, dove il motore di analisi didattica le valuta. La tua voce non viene mai inviata. Senza connessione subentra il pacchetto di analisi offline, se lo hai scaricato; altrimenti l\'analisi aspetta che tu torni online.';

  @override
  String get signingIn => 'Accesso in corso…';

  @override
  String get micStarting => 'Avvio del microfono…';

  @override
  String get sessionTitle => 'Sessione di oggi';

  @override
  String sessionStart(String duration) {
    return 'Inizia sessione da $duration';
  }

  @override
  String get sessionAgain => 'Un\'altra sessione';

  @override
  String get sessionSheetTitle => 'Quanto tempo hai?';

  @override
  String get sessionSheetHint =>
      'La sessione si adatta al tuo tempo. La tua scelta resta salvata per la prossima volta.';

  @override
  String get sessionFlash => 'Lampo';

  @override
  String get sessionStandard => 'Standard';

  @override
  String get sessionFull => 'Completa';

  @override
  String get sessionFlashHint => '2 o 3 esercizi brevi sul tuo punto debole';

  @override
  String get sessionStandardHint =>
      'Un modulo completo sull\'abilità del giorno, poi un ripasso veloce';

  @override
  String get sessionFullHint =>
      'Moduli a tempo come il giorno dell\'esame, con un compito di Writing o Speaking';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count esercizi',
      one: '1 esercizio',
    );
    return '$_temp0 • circa $minutes min';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'Creata dal giorno $day del tuo piano: $skill';
  }

  @override
  String get sessionDoneTitle => 'Sessione completata';

  @override
  String get sessionXpPending =>
      'Gli XP delle risposte di Writing e Speaking si aggiungono quando il feedback è pronto.';

  @override
  String minutesShort(int minutes) {
    return '$minutes min';
  }

  @override
  String hoursShort(int hours) {
    return '$hours h';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Esame tra $days giorni',
      one: 'Esame domani',
      zero: 'Esame oggi',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'Modalità intensiva';

  @override
  String get intensiveNote =>
      'Modalità intensiva: ogni esercizio è a tempo, come il giorno dell\'esame.';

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
    return 'Livello $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return '$xp XP al livello $level';
  }

  @override
  String xpToTier(int xp, String tier) {
    return '$xp XP a $tier';
  }

  @override
  String get goalTitle => 'Obiettivo del giorno';

  @override
  String get goalReached => 'Obiettivo del giorno raggiunto';

  @override
  String goalProgress(int xp, int goal) {
    return '$xp / $goal XP oggi';
  }

  @override
  String get tierFoundations => 'Fondamenti';

  @override
  String get tierIntermediate => 'Intermedio';

  @override
  String get tierAdvanced => 'Avanzato';

  @override
  String get tierExpert => 'Esperto';

  @override
  String get tierMastery => 'Padronanza';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier, grado di padronanza $index su 5';
  }

  @override
  String get badgeFirstSteps => 'Primi passi';

  @override
  String get badgeFirstStepsHint => 'Completa il tuo primo esercizio.';

  @override
  String get badgeDiagnostic => 'Punto di partenza';

  @override
  String get badgeDiagnosticHint => 'Completa il test di livello.';

  @override
  String get badgeAllSkills => 'Versatilità';

  @override
  String get badgeAllSkillsHint =>
      'Esercitati almeno una volta in ciascuna delle quattro abilità.';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Serie di $count giorni',
      one: 'Serie di 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Studia $count giorni di fila. Un giorno di riposo a settimana non interrompe la serie.',
      one: 'Studia 1 giorno di fila. Un giorno di riposo a settimana non interrompe la serie.',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'Senza errori';

  @override
  String get badgeFlawlessHint =>
      'Ottieni tutti i punti in un esercizio da almeno 5 punti.';

  @override
  String get badgeCoached => '10 feedback del coach';

  @override
  String get badgeCoachedHint =>
      'Invia 10 risposte di Writing o Speaking per ricevere un feedback.';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'Guadagna $xp XP in totale.';
  }

  @override
  String get badgeAdvanced => 'Grado Avanzato';

  @override
  String get badgeAdvancedHint => 'Raggiungi il grado Avanzato in un\'abilità.';

  @override
  String get badgeMastery => 'Padronanza totale';

  @override
  String get badgeMasteryHint =>
      'Raggiungi il grado Padronanza in un\'abilità.';

  @override
  String badgeBand(String band) {
    return 'Banda $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'Raggiungi una stima complessiva di $band.';
  }

  @override
  String get badgeGoal => 'Settimana costante';

  @override
  String get badgeGoalHint =>
      'Raggiungi l\'obiettivo del giorno in 7 giorni diversi.';

  @override
  String get badgeEarned => 'Ottenuto';

  @override
  String get badgeLocked => 'Non ancora ottenuto';

  @override
  String get badgesTitle => 'Badge';

  @override
  String badgesCount(int count, int total) {
    return '$count su $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'Livello $level raggiunto';
  }

  @override
  String get rewardLevelBody =>
      'La costanza ripaga. Gli esercizi più difficili danno più XP.';

  @override
  String rewardTierTitle(String tier) {
    return 'Grado $tier raggiunto';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: sei salito di un grado di padronanza.';
  }

  @override
  String rewardGoalBody(int xp) {
    return '$xp XP oggi. Torna domani per continuare la serie.';
  }

  @override
  String get rewardAlso => 'Hai ottenuto anche';

  @override
  String get studyHeader => 'Studio';

  @override
  String get examDate => 'Data dell\'esame';

  @override
  String get sessionLengthSetting => 'Durata abituale della sessione';

  @override
  String reminderHint(String time) {
    return 'Una notifica alle $time nei giorni in cui non hai ancora studiato.';
  }

  @override
  String get reminderAt => 'Ora del promemoria';

  @override
  String get soundHeader => 'Audio';

  @override
  String get soundEffects => 'Effetti sonori';

  @override
  String get soundEffectsHint =>
      'Suoni discreti per risposte corrette, moduli completati e nuovi livelli.';

  @override
  String get studyMusic => 'Musica per la concentrazione';

  @override
  String get studyMusicHint =>
      'Musica lo-fi leggera durante gli esercizi. Si mette in pausa con gli audio di Listening e mentre parli.';

  @override
  String get reminderChannel => 'Promemoria di studio';

  @override
  String get reminderChannelHint =>
      'Un promemoria al giorno, all\'ora che hai scelto.';

  @override
  String get reminderTitle => 'La tua sessione TOEFL ti aspetta';

  @override
  String reminderBody(String duration) {
    return 'Una sessione da $duration oggi e continui a fare progressi.';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Mantieni la tua serie di $count giorni: basta una sessione breve.',
      one: 'Mantieni la tua serie di 1 giorno: basta una sessione breve.',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Esame tra $days giorni: la sessione di oggi è pronta.',
      one: 'Esame domani: la sessione di oggi è pronta.',
      zero: 'Giorno dell\'esame: basta un ripasso leggero. In bocca al lupo!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'Eccoti di nuovo';

  @override
  String get diagnosticResumeBody =>
      'Il tuo test di livello è in pausa. Le risposte sono salvate: riprendi da dove avevi lasciato.';

  @override
  String diagnosticProgress(int done, int total) {
    return 'Esercizi completati: $done / $total';
  }

  @override
  String get diagnosticResume => 'Riprendi il test';

  @override
  String get levelTestTitle => 'Test di livello';

  @override
  String get levelTestStart => 'Inizia il test';

  @override
  String minutesAbout(int minutes) {
    return 'Circa $minutes min';
  }

  @override
  String get welcomeWhyLevel =>
      'Il tuo livello in ciascuna delle quattro abilità';

  @override
  String get welcomeWhyProgram =>
      'Un programma costruito intorno alla data del tuo esame';

  @override
  String get welcomeWhyUnique =>
      'Un test estratto solo per te: non ce ne sono due uguali';

  @override
  String get diagnosticPauseTitle => 'Mettere in pausa il test?';

  @override
  String get diagnosticPauseBody =>
      'Le tue risposte sono salvate. Riprenderai da questo esercizio, con le stesse domande.';

  @override
  String get diagnosticPauseStay => 'Continua';

  @override
  String get diagnosticPauseLeave => 'Metti in pausa';

  @override
  String get buildMyProgram => 'Prepara il mio programma';

  @override
  String get programFollowsAnalyses =>
      'Le tue risposte di Writing e Speaking sono ancora in analisi. Il programma ne terrà conto appena saranno pronte.';

  @override
  String get goalDateTitle => 'Quando hai l\'esame?';

  @override
  String get goalDateBody =>
      'Il tuo programma fa il conto alla rovescia fino a quel giorno: prima il metodo, poi simulazioni complete nelle ultime settimane.';

  @override
  String get goalDatePick => 'Scegli la data';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Tra $months mesi',
      one: 'Tra 1 mese',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'Nessuna data per ora';

  @override
  String get goalNoDateHint =>
      'Il tuo programma procede settimana per settimana. Aggiungi la data quando ti iscrivi.';

  @override
  String get goalTargetTitle => 'A quale punteggio punti?';

  @override
  String get goalTargetBody =>
      'Controlla cosa chiede la tua università o il tuo datore di lavoro, poi scegli quella banda.';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'Circa $total / 120 • QCER $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'Il tuo livello oggi: $band';
  }

  @override
  String get goalTimeTitle => 'Quanto tempo al giorno?';

  @override
  String get goalTimeBody =>
      'Scegli un ritmo che puoi mantenere ogni giorno. Potrai cambiarlo prima di ogni sessione.';

  @override
  String get programCreate => 'Crea il mio programma';

  @override
  String get programUpdate => 'Aggiorna il mio programma';

  @override
  String get programBuildingResults => 'Lettura dei tuoi risultati…';

  @override
  String get programBuildingWeeks => 'Organizzazione delle tue settimane…';

  @override
  String get programBuildingReady => 'Il tuo programma è pronto';

  @override
  String get programTitle => 'Il mio programma';

  @override
  String get programEdit => 'Cambia il mio obiettivo';

  @override
  String get programThisWeek => 'Questa settimana';

  @override
  String programWeekOf(int week, int total) {
    return 'Settimana $week di $total';
  }

  @override
  String programFocus(String skill) {
    return 'Focus della settimana: $skill';
  }

  @override
  String get programUpcoming => 'Prossime settimane';

  @override
  String get programCountdown => 'Giorni al tuo esame';

  @override
  String programExamOn(String date) {
    return 'Esame il $date';
  }

  @override
  String get programOpenTitle => 'Il tuo programma, settimana per settimana';

  @override
  String get programOpenBody =>
      'Aggiungi la data dell\'esame e il programma farà il conto alla rovescia.';

  @override
  String get programTodayBand => 'Oggi';

  @override
  String get programGoalBand => 'Obiettivo';

  @override
  String programPace(String time) {
    return '$time al giorno. Ogni sessione segue il piano del giorno.';
  }

  @override
  String get programAmbitious =>
      'Il tuo obiettivo è ambizioso per il tempo che resta. Mantieni un ritmo costante o, se puoi, sposta la data dell\'esame.';

  @override
  String get programReached =>
      'Sei già al tuo livello obiettivo. Il programma lo mantiene e costruisce un margine di sicurezza.';

  @override
  String get phaseFoundations => 'Basi';

  @override
  String get phaseStrengthening => 'Consolidamento';

  @override
  String get phaseSimulation => 'Simulazioni';

  @override
  String get phaseFinalStretch => 'Rettilineo finale';

  @override
  String get phaseFoundationsHint =>
      'Esercizi guidati e brevi sulle tue abilità più deboli, per imparare il metodo.';

  @override
  String get phaseStrengtheningHint =>
      'Esercizi più lunghi e sezioni a tempo, con la revisione dei tuoi errori.';

  @override
  String get phaseSimulationHint =>
      'Condizioni d\'esame: sezioni a tempo e una simulazione completa ogni settimana.';

  @override
  String get phaseFinalStretchHint =>
      'Pratica leggera e regolare, per arrivare in forma e con fiducia.';

  @override
  String get homeWeekDone => 'Piano della settimana completato';

  @override
  String get myGoal => 'Il mio obiettivo';
}
