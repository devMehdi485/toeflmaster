// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'Start';

  @override
  String get navPractice => 'Üben';

  @override
  String get navCoach => 'KI-Coach';

  @override
  String get navStats => 'Fortschritt';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get actionContinue => 'Weiter';

  @override
  String get actionNext => 'Weiter';

  @override
  String get actionPrevious => 'Zurück';

  @override
  String get actionSubmit => 'Abgeben';

  @override
  String get actionCancel => 'Abbrechen';

  @override
  String get actionRetry => 'Erneut versuchen';

  @override
  String get actionStart => 'Starten';

  @override
  String get actionSkip => 'Überspringen';

  @override
  String get backToDashboard => 'Zurück zur Startseite';

  @override
  String get pedagogicalEstimate => 'Pädagogische Schätzung';

  @override
  String get notOfficial => 'Pädagogische Schätzung • Nicht offiziell';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'Ca. $score / 120 (Skala 2026)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'GER $cefr';
  }

  @override
  String levelN(int level) {
    return 'Stufe $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'Stufe $level/5';
  }

  @override
  String get adaptive => 'Adaptiv';

  @override
  String get quitTitle => 'Übung verlassen?';

  @override
  String get quitBody => 'Deine Antworten werden nicht gespeichert.';

  @override
  String get quitLeave => 'Verlassen';

  @override
  String get quitStay => 'Bleiben';

  @override
  String get loadError => 'Die Inhalte konnten nicht geladen werden.';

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
      'Ergänze die fehlenden Buchstaben von Wörtern in einem Absatz.';

  @override
  String get taskDescReadDailyLife =>
      'Kurze Alltagstexte: Aushänge, Nachrichten, Fahrpläne.';

  @override
  String get taskDescReadAcademicPassage =>
      'Ein wissenschaftlicher Text mit etwa 200 Wörtern, 5 Fragen.';

  @override
  String get taskDescListenChooseResponse =>
      'Hör einen Satz und wähle die beste Antwort.';

  @override
  String get taskDescListenConversation => 'Ein kurzes Gespräch, 2 Fragen.';

  @override
  String get taskDescListenAnnouncement =>
      'Eine Durchsage auf dem Campus oder im Kurs, 2 Fragen.';

  @override
  String get taskDescListenAcademicTalk => 'Eine kurze Vorlesung, 4 Fragen.';

  @override
  String get taskDescBuildSentence =>
      'Bring die Wörter in die richtige Reihenfolge, um eine korrekte Antwort zu bilden.';

  @override
  String get taskDescWriteEmail => 'Schreib eine E-Mail in 7 Minuten.';

  @override
  String get taskDescAcademicDiscussion =>
      'Beteilige dich in 10 Minuten an einer Kursdiskussion.';

  @override
  String get taskDescListenAndRepeat =>
      'Wiederhole 7 Sätze genau so, wie du sie hörst.';

  @override
  String get taskDescTakeInterview =>
      'Beantworte 4 Interviewfragen mit je 45 Sekunden.';

  @override
  String get blockerTimeManagement => 'Zeitmanagement';

  @override
  String get blockerFluency => 'Sprechfluss';

  @override
  String get blockerArgumentation => 'Argumentation';

  @override
  String get blockerOrganization => 'Aufbau';

  @override
  String get blockerVocabulary => 'Wortschatz';

  @override
  String get blockerGrammar => 'Grammatik';

  @override
  String get blockerDetailComprehension => 'Detailverständnis';

  @override
  String get blockerInference => 'Schlussfolgern';

  @override
  String get blockerSocialConventions => 'Ton und Konventionen';

  @override
  String get blockerIntelligibility => 'Verständlichkeit';

  @override
  String get blockerTipTimeManagement =>
      'Dir läuft die Zeit davon oder du hetzt am Ende. Trainiere mit dem Timer und geh weiter, wenn eine Aufgabe dich blockiert.';

  @override
  String get blockerTipFluency =>
      'Pausen und Füllwörter machen deine Antworten zu kurz. Übe, die ganze Zeit ohne Unterbrechung zu sprechen.';

  @override
  String get blockerTipArgumentation =>
      'Bezieh klar Stellung und stütze sie mit einem Grund und einem konkreten Beispiel.';

  @override
  String get blockerTipOrganization =>
      'Verbinde deine Gedanken mit Konnektoren und bleib bei einem Hauptgedanken pro Satz.';

  @override
  String get blockerTipVocabulary =>
      'Unbekannte Wörter blockieren dein Verständnis. Lerne Wörter im Kontext und verwende Synonyme.';

  @override
  String get blockerTipGrammar =>
      'Grammatikfehler senken deine Genauigkeit. Prüfe Verbformen, Kongruenz und Wortstellung.';

  @override
  String get blockerTipDetailComprehension =>
      'Dir entgehen bestimmte Details. Such vor der Wahl den genauen Satz, der die Antwort enthält.';

  @override
  String get blockerTipInference =>
      'Das Unausgesprochene bringt dich ins Stolpern. Frag dich, was gemeint ist, nicht nur, was gesagt wird.';

  @override
  String get blockerTipSocialConventions =>
      'Pass den Ton an die lesende Person an: eine Anrede, höfliche Bitten und ein Gruß zum Schluss.';

  @override
  String get blockerTipIntelligibility =>
      'Einige Wörter wurden nicht erkannt. Sprich deutlich und in gleichmäßigem Tempo.';

  @override
  String get focusTargetedDrill => 'Gezieltes Training';

  @override
  String get focusGuidedPractice => 'Geführtes Üben';

  @override
  String get focusCoachTask => 'Vom Coach korrigierte Aufgabe';

  @override
  String get focusTimedSection => 'Abschnitt auf Zeit';

  @override
  String get focusReview => 'Wochenrückblick';

  @override
  String hello(String name) {
    return 'Hallo, $name';
  }

  @override
  String get helloNoName => 'Hallo';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lerntage in Folge',
      one: '1 Lerntag in Folge',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'Doppelte Punkteschätzung';

  @override
  String get noScoreYet =>
      'Mach den Einstufungstest, um deine erste Schätzung zu erhalten.';

  @override
  String get notAssessed => 'Nicht bewertet';

  @override
  String get markDayDone => 'Als erledigt markieren';

  @override
  String get practiceTitle => 'Fertigkeiten üben';

  @override
  String get practiceForYou => 'Für dich empfohlen';

  @override
  String get modeGuided => 'Geführtes Üben';

  @override
  String get modeTimed => 'Abschnitt auf Zeit';

  @override
  String get guidedHelp =>
      'Hinweise, Transkripte und eine Erklärung nach jeder Antwort.';

  @override
  String get timedHelp =>
      'Offizielle Zeitvorgaben. Reading und Listening passen sich zwischen Modul 1 und Modul 2 an.';

  @override
  String startSection(String skill) {
    return 'Abschnitt $skill starten';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'Ca. $minutes Min. • $items Aufgaben';
  }

  @override
  String get coachBadge => 'KI-Coach';

  @override
  String questionOf(int current, int total) {
    return 'Frage $current von $total';
  }

  @override
  String get showHint => 'Hinweis anzeigen';

  @override
  String get hint => 'Hinweis';

  @override
  String get answerCorrect => 'Richtig';

  @override
  String get answerIncorrect => 'Nicht ganz';

  @override
  String get explanation => 'Erklärung';

  @override
  String blockerLabel(String blocker) {
    return 'Schwachpunkt: $blocker';
  }

  @override
  String get checkAnswer => 'Prüfen';

  @override
  String get seeResults => 'Ergebnisse ansehen';

  @override
  String get timeLeft => 'Verbleibende Zeit';

  @override
  String get completeWordsInstruction =>
      'Ergänze die fehlenden Buchstaben, um den Text zu vervollständigen.';

  @override
  String gapSemantics(String start) {
    return 'Fehlende Buchstaben nach $start';
  }

  @override
  String get playAudio => 'Abspielen';

  @override
  String get pauseAudio => 'Pause';

  @override
  String get replayAudio => 'Erneut abspielen';

  @override
  String get listenOnce => 'Modus auf Zeit: Du kannst nur einmal zuhören.';

  @override
  String speedLabel(String value) {
    return 'Tempo ${value}x';
  }

  @override
  String get viewTranscript => 'Transkript anzeigen (geführter Modus)';

  @override
  String get hideTranscript => 'Transkript ausblenden';

  @override
  String get listenFirst =>
      'Hör dir die Aufnahme an und beantworte dann die Fragen.';

  @override
  String get nowPlaying => 'Wird abgespielt…';

  @override
  String get audioDone => 'Aufnahme beendet';

  @override
  String get ttsUnavailable =>
      'Die Wiedergabe ist fehlgeschlagen. Prüfe die Sprachausgabe in den Einstellungen deines Handys.';

  @override
  String get buildSentenceInstruction =>
      'Tippe die Wörter der Reihe nach an, um die Antwort zu vervollständigen. Ein Wort passt nicht.';

  @override
  String get clearAnswer => 'Löschen';

  @override
  String itemOf(int current, int total) {
    return 'Aufgabe $current von $total';
  }

  @override
  String get yourAnswer => 'Deine Antwort';

  @override
  String get correctAnswer => 'Richtige Antwort';

  @override
  String get noAnswer => 'Keine Antwort';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wörter',
      one: '1 Wort',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words Wörter';
  }

  @override
  String get draftSaved => 'Entwurf auf dem Handy gespeichert';

  @override
  String get submitToCoach => 'Zur Analyse an den KI-Coach senden';

  @override
  String get emailTo => 'An';

  @override
  String get emailSubject => 'Betreff';

  @override
  String get inYourEmail => 'In deiner E-Mail:';

  @override
  String get writeHere => 'Schreib los…';

  @override
  String get professorQuestion => 'Frage der Lehrkraft';

  @override
  String get classmates => 'Kommiliton:innen';

  @override
  String get submitEmptyTitle => 'Kurze Antwort abgeben?';

  @override
  String get submitEmptyBody =>
      'Deine Antwort ist kürzer als empfohlen. Kurze Antworten erhalten weniger Punkte.';

  @override
  String get repeatInstruction =>
      'Hör dir jeden Satz an und wiederhole ihn genau so, wie du ihn gehört hast.';

  @override
  String sentenceOf(int current, int total) {
    return 'Satz $current von $total';
  }

  @override
  String get listenNow => 'Hör zu…';

  @override
  String get recordingTapToFinish => 'Aufnahme läuft… Zum Beenden tippen';

  @override
  String get sttReady => 'Lokale Spracherkennung bereit';

  @override
  String get sttUnavailable =>
      'Die Spracherkennung ist nicht verfügbar. Erlaube den Zugriff auf das Mikrofon und installiere das englische Offline-Sprachpaket.';

  @override
  String get weHeard => 'Erkannt wurde';

  @override
  String get missingWords => 'Fehlende Wörter';

  @override
  String get nothingHeard => 'Es wurde nichts erkannt.';

  @override
  String get interviewInstruction =>
      'Beantworte jede Frage so ausführlich wie möglich. Du hast 45 Sekunden pro Frage.';

  @override
  String get getReady => 'Mach dich bereit…';

  @override
  String repeatScore(String score) {
    return 'Punktzahl $score / 5';
  }

  @override
  String get modelAnswer => 'Musterantwort';

  @override
  String get resultsTitle => 'Ergebnisse';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'Geschätzter Bandwert';

  @override
  String levelUp(int level) {
    return 'Aufgestiegen: Die nächsten Übungen sind auf Stufe $level.';
  }

  @override
  String levelDown(int level) {
    return 'Zur Festigung auf Stufe $level angepasst.';
  }

  @override
  String levelSame(int level) {
    return 'Stufe $level beibehalten.';
  }

  @override
  String get reviewAnswers => 'Deine Antworten im Überblick';

  @override
  String get practiseAgain => 'Noch einmal üben';

  @override
  String get allCorrect => 'Alle Antworten sind richtig.';

  @override
  String get feedbackTitle => 'Feedback vom KI-Coach';

  @override
  String get onDeviceBadge => 'Offline-Analysepaket';

  @override
  String get rulesBadge => 'Regelbasiertes Raster';

  @override
  String taskScore(String score) {
    return 'Aufgabenwertung $score / 5';
  }

  @override
  String get whatWentWell => 'Das hast du gut gemacht';

  @override
  String get priorityImprovements => 'Wichtigste Verbesserungen';

  @override
  String get modelReformulation => 'Musterformulierung';

  @override
  String get copy => 'Kopieren';

  @override
  String get copied => 'Kopiert';

  @override
  String get addToPlan => 'Zum Trainingsplan hinzufügen';

  @override
  String get addedToPlan =>
      'Dein Trainingsplan konzentriert sich jetzt auf diese Punkte.';

  @override
  String get feedbackLanguageNote =>
      'Die Musterantwort bleibt auf Englisch, der Sprache des Tests.';

  @override
  String get coachTitle => 'KI-Coach';

  @override
  String get coachIntro =>
      'Korrigiert dein Writing und Speaking nach den TOEFL-Kriterien: Stärken, 2–3 Schwerpunkte und eine Musterantwort.';

  @override
  String get modelReady => 'Heruntergeladen und bereit';

  @override
  String get modelNotInstalled => 'Nicht heruntergeladen';

  @override
  String modelDownloading(int percent) {
    return 'Wird heruntergeladen… $percent %';
  }

  @override
  String get modelErrorWifi =>
      'Verbinde dich zum Herunterladen mit WLAN oder schalte „Nur über WLAN“ aus.';

  @override
  String get modelErrorFailed =>
      'Download fehlgeschlagen. Prüfe deine Verbindung und versuch es erneut.';

  @override
  String get modelErrorDevice =>
      'Dieses Handy kann das Offline-Analysepaket nicht ausführen. Das regelbasierte Raster korrigiert deine Antworten.';

  @override
  String get usingRules =>
      'Bis das Paket bereit ist, korrigiert das regelbasierte Raster deine Antworten.';

  @override
  String get coachedTasks => 'Korrigierte Aufgaben';

  @override
  String get recurringBlockers => 'Deine wiederkehrenden Schwachpunkte';

  @override
  String get noBlockers => 'Noch kein Schwachpunkt erkannt.';

  @override
  String get recentFeedback => 'Neuestes Feedback';

  @override
  String get noFeedback =>
      'Gib eine Writing- oder Speaking-Aufgabe ab, um dein erstes Feedback zu erhalten.';

  @override
  String get downloadModel => 'Paket herunterladen';

  @override
  String get welcomeTitle => 'Finde dein TOEFL-Niveau';

  @override
  String get welcomeBody =>
      'Mach einmal den Einstufungstest: Er misst die vier Fertigkeiten und formt einen Trainingsplan nur für dich, bis zum Prüfungstag.';

  @override
  String get yourName => 'Dein Vorname';

  @override
  String get diagnosticCardBody =>
      'Reading, Listening, Writing und Speaking im Format des TOEFL iBT 2026.';

  @override
  String partOf(int current, int total) {
    return 'Teil $current von $total';
  }

  @override
  String get diagnosticSaving => 'Dein Startwert wird berechnet…';

  @override
  String get baselineTitle => 'Dein Startwert';

  @override
  String get diagnosticComplete => 'Einstufungstest abgeschlossen';

  @override
  String get priorityBlocker => 'Wichtigster Schwachpunkt';

  @override
  String get startingLevels =>
      'Die Startstufen für das adaptive Üben sind festgelegt.';

  @override
  String get statsTitle => 'Fortschritt';

  @override
  String get scoreEvolution => 'Punkteverlauf';

  @override
  String get last30Days => 'Letzte 30 Tage';

  @override
  String get notEnoughData =>
      'Schließ ein paar Einheiten ab, um deine Kurve zu sehen.';

  @override
  String get skillMastery => 'Beherrschung der Fertigkeiten';

  @override
  String get recentSessions => 'Letzte Einheiten';

  @override
  String get showMore => 'Mehr anzeigen';

  @override
  String get noSessions => 'Noch keine Einheiten.';

  @override
  String get today => 'Heute';

  @override
  String get yesterday => 'Gestern';

  @override
  String targetBand(String band) {
    return 'Ziel $band';
  }

  @override
  String chartSemantics(String band) {
    return 'Gesamtbandwert der letzten 30 Tage, zuletzt $band';
  }

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get offlineCoach => 'Offline-Analysepaket';

  @override
  String get packStandardHint =>
      'Bestes Feedback. Für Handys mit mindestens 8 GB RAM.';

  @override
  String get packCompactHint =>
      'Leichteres Paket für Handys mit weniger Speicher.';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'Nur über WLAN herunterladen';

  @override
  String get verifyModel => 'Prüfen';

  @override
  String get removeModel => 'Entfernen';

  @override
  String get removeModelConfirm =>
      'Paket von diesem Handy entfernen? Du kannst es später erneut herunterladen.';

  @override
  String get preferences => 'Präferenzen';

  @override
  String get language => 'Sprache';

  @override
  String get languageSystem => 'System';

  @override
  String get displayName => 'Vorname';

  @override
  String get reminderTime => 'Tägliche Lernerinnerung';

  @override
  String get explanationsInEnglish => 'Erklärungen auf Englisch';

  @override
  String get explanationsInEnglishHint =>
      'Zeigt Hinweise, Erklärungen und das Feedback des Coachs auf Englisch statt in der Sprache der App. Die Tests sind immer auf Englisch.';

  @override
  String get ruleFallback => 'Regelbasierte Ersatzkorrektur';

  @override
  String get ruleFallbackHint =>
      'Korrigiert Antworten mit dem Raster, wenn das Modell nicht verfügbar ist.';

  @override
  String get about => 'Über die App';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get trademark =>
      'TOEFL und TOEFL iBT sind eingetragene Marken von ETS. TOEFL MASTER ist eine unabhängige Lern-App, die von ETS weder unterstützt noch genehmigt wurde.';

  @override
  String get estimateDisclaimer =>
      'Die Punktzahlen sind pädagogische Schätzungen, keine offiziellen TOEFL-Ergebnisse.';

  @override
  String get retakeDiagnostic => 'Einstufungstest wiederholen';

  @override
  String get resetProgress => 'Fortschritt zurücksetzen';

  @override
  String get resetConfirm =>
      'Alle Einheiten, Stufen und deinen Trainingsplan löschen?';

  @override
  String get resetAction => 'Zurücksetzen';

  @override
  String moduleLabel(int module) {
    return 'Modul $module';
  }

  @override
  String get adaptiveEasier => 'Adaptiv: leichter';

  @override
  String get adaptiveHarder => 'Adaptiv: schwerer';

  @override
  String get adaptiveSame => 'Adaptiv: gleiche Stufe';

  @override
  String moduleComplete(int module) {
    return 'Modul $module abgeschlossen';
  }

  @override
  String get module2Intro =>
      'Modul 2 richtet sich danach, wie du in Modul 1 abgeschnitten hast.';

  @override
  String get sectionComplete => 'Abschnitt abgeschlossen';

  @override
  String sectionBand(String skill) {
    return 'Abschnitt $skill';
  }

  @override
  String get showTable => 'Datentabelle anzeigen';

  @override
  String get showChart => 'Diagramm anzeigen';

  @override
  String get progressHeader => 'Fortschritt';

  @override
  String get modelChoiceLabel => 'Paketversion';

  @override
  String get nameNotSet => 'Nicht festgelegt';

  @override
  String get actionSave => 'Speichern';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'Dein persönlicher Coach für den TOEFL iBT';

  @override
  String get loginTitle => 'Willkommen';

  @override
  String get loginBody =>
      'Melde dich mit deinem Google-Konto an, um loszulegen. Dein Fortschritt und dein Plan bleiben sicher und begleiten dich auf jedem Handy.';

  @override
  String get loginBenefitSync =>
      'Fortschritt gespeichert und zwischen deinen Handys synchronisiert';

  @override
  String get loginBenefitPlan =>
      'Ein Trainingsplan nach Maß, bis zum Prüfungstag';

  @override
  String get loginBenefitAlerts =>
      'Benachrichtigt, sobald neue Übungen und Lektionen da sind';

  @override
  String get loginOffline =>
      'Keine Internetverbindung. Zum Anmelden brauchst du Internet, danach funktioniert die App auch offline.';

  @override
  String get sessionExpired =>
      'Deine Sitzung ist abgelaufen. Bitte melde dich erneut an: Dein Fortschritt auf diesem Handy bleibt erhalten.';

  @override
  String get accountHeader => 'Konto und Synchronisierung';

  @override
  String get signInGoogle => 'Weiter mit Google';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'Anmeldung fehlgeschlagen: $reason';
  }

  @override
  String get syncNow => 'Jetzt synchronisieren';

  @override
  String syncLast(String time) {
    return 'Letzte Synchronisierung: $time';
  }

  @override
  String get syncNever => 'Noch nicht synchronisiert';

  @override
  String get syncRunning => 'Wird synchronisiert…';

  @override
  String get syncOffline =>
      'Offline. Deine Arbeit ist auf diesem Handy gespeichert und wird später synchronisiert.';

  @override
  String get syncFailed =>
      'Synchronisierung fehlgeschlagen. Sie wird automatisch wiederholt.';

  @override
  String get signOut => 'Abmelden';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Ergebnisse sind noch nicht auf dem Server angekommen. Wenn du dich jetzt abmeldest, werden sie von diesem Handy gelöscht.',
      one: '1 Ergebnis ist noch nicht auf dem Server angekommen. Wenn du dich jetzt abmeldest, wird es von diesem Handy gelöscht.',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'Trotzdem abmelden';

  @override
  String get deleteAccount => 'Mein Konto löschen';

  @override
  String get deleteAccountConfirm =>
      'Dein Konto und deinen gesamten Fortschritt auf unserem Server löschen? Das kann nicht rückgängig gemacht werden.';

  @override
  String get deleteAccountFailed =>
      'Das Konto konnte nicht gelöscht werden. Prüfe deine Verbindung und versuch es erneut.';

  @override
  String get resetNeedsNetwork =>
      'Stell eine Internetverbindung her, um den Fortschritt deines Kontos zurückzusetzen.';

  @override
  String get notificationsTitle => 'Benachrichtigungen';

  @override
  String get notificationsEmpty =>
      'Noch keine Benachrichtigungen. Neue Lektionen und Übungen erscheinen hier.';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Benachrichtigungen, $count ungelesen',
      one: 'Benachrichtigungen, 1 ungelesen',
      zero: 'Benachrichtigungen',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'Öffnen';

  @override
  String get newContentTitle => 'Neue Inhalte verfügbar';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Inhalte sind bereit.',
      one: '1 neuer Inhalt ist bereit.',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'Lektionen';

  @override
  String get coursesEmpty =>
      'Noch keine Lektionen. Sie werden automatisch heruntergeladen, wenn du online bist.';

  @override
  String get coursesEntry => 'Lektionen und Methoden';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lektionen, offline lesbar',
      one: '1 Lektion, offline lesbar',
      zero: 'Wird heruntergeladen, wenn du online bist',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'Klare Position';

  @override
  String get fbClearPositionBody =>
      'Du sagst früh, wo du stehst, daher ist dein Beitrag leicht nachzuvollziehen.';

  @override
  String get fbJoinDiscussionTitle => 'Du beteiligst dich an der Diskussion';

  @override
  String get fbJoinDiscussionBody =>
      'Der Bezug auf den Beitrag einer anderen Person zeigt, dass du an einem echten Gespräch teilnimmst.';

  @override
  String get fbConcreteSupportTitle => 'Konkrete Belege';

  @override
  String get fbConcreteSupportBody =>
      'Dein Beispiel oder Detail macht das Argument überzeugend.';

  @override
  String get fbEveryPointCoveredTitle => 'Alle Punkte abgedeckt';

  @override
  String get fbEveryPointCoveredBody =>
      'Deine E-Mail geht auf alles ein, was die Aufgabe verlangt.';

  @override
  String get fbPoliteRequestsTitle => 'Höfliche Bitten';

  @override
  String get fbPoliteRequestsBody =>
      'Formulierungen wie „Could you…“ halten den Ton passend für die lesende Person.';

  @override
  String get fbLinkedIdeasTitle => 'Verknüpfte Gedanken';

  @override
  String get fbLinkedIdeasBody =>
      'Du verwendest mehrere verschiedene Übergänge, um deine Sätze zu verbinden.';

  @override
  String get fbWellDevelopedTitle => 'Gut ausgearbeitet';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words Wörtern',
      one: '1 Wort',
    );
    return 'Mit $_temp0 gehst du über das Minimum für diese Aufgabe hinaus.';
  }

  @override
  String get fbCompletedTaskTitle => 'Du hast die Aufgabe erledigt';

  @override
  String get fbCompletedTaskBody =>
      'Unter Zeitdruck eine vollständige Antwort zu schreiben, ist der erste Schritt. Jetzt machen wir sie stärker.';

  @override
  String get fbCoverBulletsTitle => 'Geh auf jeden Punkt ein';

  @override
  String get fbCoverBulletsBody =>
      'Die Bewertenden prüfen, ob die E-Mail alle drei verlangten Punkte erfüllt. Widme jedem mindestens einen Satz.';

  @override
  String get fbOpenGreetingTitle => 'Beginne mit einer Anrede';

  @override
  String get fbOpenGreetingBody =>
      'Beginne mit „Dear…“ oder „Hi…“ und dem Namen oder der Funktion der lesenden Person.';

  @override
  String get fbCloseEmailTitle => 'Schließ die E-Mail richtig ab';

  @override
  String get fbCloseEmailBody =>
      'Ende mit einer Zeile wie „Thank you for your help. Best regards,“ und deinem Namen.';

  @override
  String get fbOpinionFirstTitle => 'Nenne zuerst deine Meinung';

  @override
  String get fbOpinionFirstBody =>
      'Beginne mit einem Satz, der die Frage der Lehrkraft beantwortet, zum Beispiel „I believe…“.';

  @override
  String get fbAddExampleTitle => 'Füge ein konkretes Beispiel hinzu';

  @override
  String get fbAddExampleBody =>
      'Stütze deinen Hauptgrund mit einem konkreten Fall, eingeleitet mit „For example“.';

  @override
  String get fbRespondClassmateTitle => 'Geh auf einen Beitrag ein';

  @override
  String fbRespondClassmateBody(String name) {
    return 'Nenne die Idee von $name und stimm dann zu oder erkläre, warum du es anders siehst.';
  }

  @override
  String get fbDevelopAnswerTitle => 'Bau deine Antwort aus';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words Wörter',
      one: '1 Wort',
    );
    return 'Peile mindestens $_temp0 an: Füge einen Grund hinzu und erkläre, warum er wichtig ist.';
  }

  @override
  String get fbVaryTransitionsTitle => 'Variiere deine Übergänge';

  @override
  String fbVaryTransitionsBody(String word) {
    return 'Du wiederholst „$word“. Wechsle ab mit „In addition“, „Consequently“ oder „As a result“.';
  }

  @override
  String get fbCapitalizationTitle => 'Achte auf Großschreibung';

  @override
  String get fbCapitalizationBody =>
      'Beginne jeden Satz mit einem Großbuchstaben und schreib „I“ immer groß.';

  @override
  String get fbBroadenVocabularyTitle => 'Erweitere deinen Wortschatz';

  @override
  String get fbBroadenVocabularyBody =>
      'Mehrere Wörter kommen oft vor. Verwende Synonyme, um Vielfalt zu zeigen.';

  @override
  String get fbConversationalPaceTitle => 'Natürliches Sprechtempo';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm Wörter',
      one: '1 Wort',
    );
    return 'Etwa $_temp0 pro Minute: natürlich und leicht zu verstehen.';
  }

  @override
  String get fbPersonalExamplesTitle => 'Persönliche Beispiele';

  @override
  String get fbPersonalExamplesBody =>
      'Du stützt deine Antworten auf eigene Erfahrungen, wie es das Interview nahelegt.';

  @override
  String get fbClearOpinionsTitle => 'Klare Meinungen';

  @override
  String get fbClearOpinionsBody =>
      'Wenn nach deiner Meinung gefragt wird, nennst du sie direkt, bevor du sie erklärst.';

  @override
  String get fbFewHesitationsTitle => 'Wenig Zögern';

  @override
  String get fbFewHesitationsBody =>
      'Füllwörter wie „um“ sind selten und stören das Verständnis nicht.';

  @override
  String get fbAnsweredEveryTitle => 'Du hast jede Frage beantwortet';

  @override
  String get fbAnsweredEveryBody =>
      'Das Gespräch unter Zeitdruck in Gang zu halten, ist die wichtigste Fähigkeit. Übe weiter jeden Tag laut.';

  @override
  String get fbUseFullTimeTitle => 'Nutze die vollen 45 Sekunden';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds Sekunden',
      one: '1 Sekunde',
    );
    return 'Du hast pro Frage etwa $_temp0 gesprochen. Ergänze jede Antwort um einen Grund und ein Beispiel.';
  }

  @override
  String get fbBuildFluencyTitle => 'Mehr Sprechfluss';

  @override
  String get fbBuildFluencyBody =>
      'Dein Tempo war langsam. Übe Satzanfänge wie „The main reason is…“, bis sie von selbst kommen.';

  @override
  String get fbReduceFillersTitle => 'Weniger Füllwörter';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Füllwörter',
      one: '1 Füllwort',
    );
    return 'Wir haben $_temp0 gezählt. Eine kurze stille Pause wirkt sicherer als „um“.';
  }

  @override
  String get fbGiveExamplesTitle => 'Nenne Beispiele';

  @override
  String get fbGiveExamplesBody =>
      'Die ersten Fragen beziehen sich auf deine Erfahrungen: Beschreib zu jeder einen bestimmten Moment.';

  @override
  String get fbLinkIdeasTitle => 'Verknüpfe deine Gedanken';

  @override
  String get fbLinkIdeasBody =>
      'Verwende zwischen den Sätzen Konnektoren wie „because“, „for example“ und „on the other hand“.';

  @override
  String get fbFirstAttemptTitle => 'Ein erster Versuch';

  @override
  String get fbFirstAttemptBody =>
      'Diesmal gab es kaum etwas zu bewerten. Versuch es noch einmal und schreib oder sprich so viel du kannst.';

  @override
  String get fbFullAnswerTitle => 'Gib eine vollständige Antwort';

  @override
  String get fbFullAnswerBody =>
      'Eine leere oder sehr kurze Antwort erhält 0 Punkte. Beginne mit einem Satz, der die Frage beantwortet.';

  @override
  String get fbUseModelTitle => 'Nutze die Musterantwort';

  @override
  String get fbUseModelBody =>
      'Lies die Umformulierung unten laut vor und versuch die Aufgabe dann noch einmal mit eigenen Worten.';

  @override
  String get fbVaryStructureTitle => 'Variiere den Satzbau';

  @override
  String get fbVaryStructureBody =>
      'Mische kurze Sätze mit längeren, die „although“, „which“ oder „because“ verwenden.';

  @override
  String get fbPreciseWordsTitle => 'Verwende genauere Wörter';

  @override
  String get fbPreciseWordsBody =>
      'Ersetze allgemeine Wörter wie „good“ oder „things“ durch präzisen Wortschatz.';

  @override
  String get criterionElaboration => 'Ausarbeitung';

  @override
  String get criterionLanguageRange => 'Sprachliche Bandbreite';

  @override
  String get criterionAccuracy => 'Korrektheit';

  @override
  String get criterionSocialConventions => 'Soziale Konventionen';

  @override
  String get criterionPaceFluency => 'Tempo und Sprechfluss';

  @override
  String get analysisTitle => 'Analyse der Antwort';

  @override
  String get analysisStepPrepare => 'Deine Antwort wird vorbereitet';

  @override
  String get analysisStepSend => 'Deine Antwort wird gesendet';

  @override
  String get analysisStepAnalyse => 'Grammatik und Aufbau werden geprüft';

  @override
  String get analysisStepAnalyseDevice =>
      'Grammatik und Aufbau werden auf diesem Handy geprüft';

  @override
  String get analysisStepPlan => 'Dein Trainingsplan wird aktualisiert';

  @override
  String get analysisStepSave => 'Dein Ergebnis wird gespeichert';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: 'Vor deiner Antwort sind noch $ahead weitere.',
      one: 'Vor deiner Antwort ist noch 1 weitere.',
      zero: 'Deine Antwort ist als Nächste dran.',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'Keine Verbindung. Die Analyse startet, sobald du wieder online bist.';

  @override
  String get analysisFailedBody =>
      'Die Analyse konnte nicht abgeschlossen werden. Versuch es erneut oder nutze die Sofortschätzung.';

  @override
  String get analysisCancelled =>
      'Analyse abgebrochen. Diese Antwort wurde nicht gespeichert.';

  @override
  String get analysisReadyTitle => 'Dein Feedback ist da';

  @override
  String analysisReadyBody(String task) {
    return '$task: Sieh dir deine Punktzahl und die Korrekturen an.';
  }

  @override
  String get analysisCancelTitle => 'Analyse abbrechen?';

  @override
  String get analysisCancelBody =>
      'Diese Antwort wird weder bewertet noch in deinem Verlauf gespeichert.';

  @override
  String get analysisKeep => 'Weiter analysieren';

  @override
  String get analysisCancel => 'Analyse abbrechen';

  @override
  String get analysisUseEstimate => 'Sofortschätzung nutzen';

  @override
  String get analysisOpenFeedback => 'Feedback ansehen';

  @override
  String get analysisBackground => 'Im Hintergrund fortsetzen';

  @override
  String get analysisLimitReached =>
      'Du hast die heutigen Analysen auf dem Server aufgebraucht. Diese Antwort wird deshalb auf diesem Handy bewertet.';

  @override
  String get analysisBackgroundHint =>
      'Du kannst diesen Bildschirm verlassen und weiterüben. Wir sagen dir Bescheid, sobald dein Feedback da ist.';

  @override
  String get analysisNotFound => 'Diese Analyse ist nicht mehr verfügbar.';

  @override
  String get analysisStripWaiting => 'Analyse wartet auf Verbindung';

  @override
  String get analysingShort => 'Wird analysiert…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Antworten werden analysiert',
      one: 'Deine Antwort wird analysiert',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent %';
  }

  @override
  String get diagnosticPendingBody =>
      'Deine Gesamtschätzung erscheint, sobald deine Writing- und Speaking-Antworten analysiert sind. Du kannst diesen Bildschirm verlassen: Wir sagen dir Bescheid.';

  @override
  String get sectionPendingBody =>
      'Das Ergebnis des Abschnitts erscheint, sobald deine Antworten analysiert sind. Du kannst diesen Bildschirm verlassen: Wir sagen dir Bescheid.';

  @override
  String get engineBadge => 'Pädagogische Analyse-Engine';

  @override
  String get engineNote =>
      'Deine Writing-Antworten und die Transkripte deiner Speaking-Antworten werden an unseren Server gesendet, wo die pädagogische Analyse-Engine sie bewertet. Deine Stimme wird nie gesendet. Ohne Verbindung übernimmt das Offline-Analysepaket, wenn es heruntergeladen ist; sonst wartet die Analyse, bis du wieder online bist.';

  @override
  String get signingIn => 'Anmeldung läuft…';

  @override
  String get micStarting => 'Mikrofon wird gestartet…';

  @override
  String get sessionTitle => 'Heutige Einheit';

  @override
  String sessionStart(String duration) {
    return 'Einheit mit $duration starten';
  }

  @override
  String get sessionAgain => 'Noch eine Einheit';

  @override
  String get sessionSheetTitle => 'Wie viel Zeit hast du?';

  @override
  String get sessionSheetHint =>
      'Die Einheit passt sich deiner Zeit an. Deine Wahl wird fürs nächste Mal gespeichert.';

  @override
  String get sessionFlash => 'Express';

  @override
  String get sessionStandard => 'Standard';

  @override
  String get sessionFull => 'Komplett';

  @override
  String get sessionFlashHint =>
      '2 oder 3 kurze Übungen zu deiner Schwachstelle';

  @override
  String get sessionStandardHint =>
      'Ein ganzes Modul zur Fertigkeit des Tages, dann eine kurze Wiederholung';

  @override
  String get sessionFullHint =>
      'Module auf Zeit wie am Prüfungstag, mit einer Writing- oder Speaking-Aufgabe';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Übungen',
      one: '1 Übung',
    );
    return '$_temp0 • ca. $minutes Min.';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'Aus Tag $day deines Plans erstellt: $skill';
  }

  @override
  String get sessionDoneTitle => 'Einheit abgeschlossen';

  @override
  String get sessionXpPending =>
      'Die XP für deine Writing- und Speaking-Antworten kommen hinzu, sobald das Feedback bereit ist.';

  @override
  String minutesShort(int minutes) {
    return '$minutes Min.';
  }

  @override
  String hoursShort(int hours) {
    return '$hours Std.';
  }

  @override
  String examIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Prüfung in $days Tagen',
      one: 'Prüfung morgen',
      zero: 'Prüfung heute',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'Intensivmodus';

  @override
  String get intensiveNote =>
      'Intensivmodus: Jede Übung läuft auf Zeit, wie am Prüfungstag.';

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
    return 'Noch $xp XP bis Level $level';
  }

  @override
  String xpToTier(int xp, String tier) {
    return 'Noch $xp XP bis $tier';
  }

  @override
  String get goalTitle => 'Tagesziel';

  @override
  String get goalReached => 'Tagesziel erreicht';

  @override
  String goalProgress(int xp, int goal) {
    return '$xp / $goal XP heute';
  }

  @override
  String get tierFoundations => 'Grundlagen';

  @override
  String get tierIntermediate => 'Mittelstufe';

  @override
  String get tierAdvanced => 'Fortgeschritten';

  @override
  String get tierExpert => 'Experte';

  @override
  String get tierMastery => 'Meisterschaft';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier, Beherrschungsstufe $index von 5';
  }

  @override
  String get badgeFirstSteps => 'Erste Schritte';

  @override
  String get badgeFirstStepsHint => 'Schließe deine erste Übung ab.';

  @override
  String get badgeDiagnostic => 'Startpunkt';

  @override
  String get badgeDiagnosticHint => 'Mach den Einstufungstest.';

  @override
  String get badgeAllSkills => 'Vielseitig';

  @override
  String get badgeAllSkillsHint =>
      'Übe jede der vier Fertigkeiten mindestens einmal.';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage in Folge',
      one: '1 Tag in Folge',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Lerne $count Tage in Folge. Ein Ruhetag pro Woche unterbricht die Serie nicht.',
      one: 'Lerne 1 Tag in Folge. Ein Ruhetag pro Woche unterbricht die Serie nicht.',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'Fehlerfrei';

  @override
  String get badgeFlawlessHint =>
      'Hol alle Punkte in einer Übung mit mindestens 5 Punkten.';

  @override
  String get badgeCoached => '10 Coach-Feedbacks';

  @override
  String get badgeCoachedHint =>
      'Reiche 10 Writing- oder Speaking-Antworten für Feedback ein.';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'Sammle insgesamt $xp XP.';
  }

  @override
  String get badgeAdvanced => 'Stufe Fortgeschritten';

  @override
  String get badgeAdvancedHint =>
      'Erreiche in einer Fertigkeit die Stufe Fortgeschritten.';

  @override
  String get badgeMastery => 'Volle Meisterschaft';

  @override
  String get badgeMasteryHint =>
      'Erreiche in einer Fertigkeit die Stufe Meisterschaft.';

  @override
  String badgeBand(String band) {
    return 'Bandwert $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'Erreiche eine Gesamtschätzung von $band.';
  }

  @override
  String get badgeGoal => 'Konstante Woche';

  @override
  String get badgeGoalHint =>
      'Erreiche dein Tagesziel an 7 verschiedenen Tagen.';

  @override
  String get badgeEarned => 'Erhalten';

  @override
  String get badgeLocked => 'Noch nicht erhalten';

  @override
  String get badgesTitle => 'Abzeichen';

  @override
  String badgesCount(int count, int total) {
    return '$count von $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'Level $level erreicht';
  }

  @override
  String get rewardLevelBody =>
      'Regelmäßigkeit zahlt sich aus. Schwierigere Übungen bringen mehr XP.';

  @override
  String rewardTierTitle(String tier) {
    return 'Stufe $tier erreicht';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: Du bist eine Beherrschungsstufe aufgestiegen.';
  }

  @override
  String rewardGoalBody(int xp) {
    return 'Heute $xp XP. Komm morgen wieder, um deine Serie fortzusetzen.';
  }

  @override
  String get rewardAlso => 'Außerdem erhalten';

  @override
  String get studyHeader => 'Lernen';

  @override
  String get examDate => 'Prüfungsdatum';

  @override
  String get sessionLengthSetting => 'Übliche Dauer einer Einheit';

  @override
  String reminderHint(String time) {
    return 'Eine Benachrichtigung um $time an Tagen, an denen du noch nicht gelernt hast.';
  }

  @override
  String get reminderAt => 'Uhrzeit der Erinnerung';

  @override
  String get soundHeader => 'Ton';

  @override
  String get soundEffects => 'Soundeffekte';

  @override
  String get soundEffectsHint =>
      'Dezente Töne für richtige Antworten, abgeschlossene Module und neue Level.';

  @override
  String get studyMusic => 'Konzentrationsmusik';

  @override
  String get studyMusicHint =>
      'Leichte Lo-Fi-Musik während der Übungen. Sie pausiert bei Hörtexten und wenn du sprichst.';

  @override
  String get reminderChannel => 'Lernerinnerungen';

  @override
  String get reminderChannelHint =>
      'Eine Erinnerung pro Tag, zu der von dir gewählten Uhrzeit.';

  @override
  String get reminderTitle => 'Deine TOEFL-Einheit wartet';

  @override
  String reminderBody(String duration) {
    return 'Eine Einheit von $duration heute, und du kommst weiter voran.';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Halte deine Serie von $count Tagen: Eine kurze Einheit genügt.',
      one: 'Halte deine Serie von 1 Tag: Eine kurze Einheit genügt.',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Prüfung in $days Tagen: Deine heutige Einheit ist bereit.',
      one: 'Prüfung morgen: Deine heutige Einheit ist bereit.',
      zero: 'Prüfungstag: Eine leichte Wiederholung genügt. Viel Erfolg!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'Willkommen zurück';

  @override
  String get diagnosticResumeBody =>
      'Dein Einstufungstest ist pausiert. Deine Antworten sind gespeichert: Mach dort weiter, wo du aufgehört hast.';

  @override
  String diagnosticProgress(int done, int total) {
    return 'Erledigte Übungen: $done / $total';
  }

  @override
  String get diagnosticResume => 'Test fortsetzen';

  @override
  String get levelTestTitle => 'Einstufungstest';

  @override
  String get levelTestStart => 'Test starten';

  @override
  String minutesAbout(int minutes) {
    return 'Etwa $minutes Min.';
  }

  @override
  String get welcomeWhyLevel => 'Dein Niveau in jeder der vier Fertigkeiten';

  @override
  String get welcomeWhyProgram =>
      'Ein Trainingsplan rund um deinen Prüfungstermin';

  @override
  String get welcomeWhyUnique =>
      'Ein Test, nur für dich zusammengestellt: Keiner gleicht dem anderen';

  @override
  String get diagnosticPauseTitle => 'Test pausieren?';

  @override
  String get diagnosticPauseBody =>
      'Deine Antworten sind gespeichert. Du machst bei dieser Übung weiter, mit denselben Fragen.';

  @override
  String get diagnosticPauseStay => 'Weitermachen';

  @override
  String get diagnosticPauseLeave => 'Pausieren';

  @override
  String get buildMyProgram => 'Trainingsplan erstellen';

  @override
  String get programFollowsAnalyses =>
      'Deine Writing- und Speaking-Antworten werden noch analysiert. Dein Trainingsplan berücksichtigt sie, sobald sie fertig sind.';

  @override
  String get goalDateTitle => 'Wann ist deine Prüfung?';

  @override
  String get goalDateBody =>
      'Dein Trainingsplan zählt bis zu diesem Tag herunter: zuerst die Methode, in den letzten Wochen komplette Simulationen.';

  @override
  String get goalDatePick => 'Datum wählen';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'In $months Monaten',
      one: 'In 1 Monat',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'Noch kein Termin';

  @override
  String get goalNoDateHint =>
      'Dein Trainingsplan läuft Woche für Woche. Trag den Termin ein, sobald du angemeldet bist.';

  @override
  String get goalTargetTitle => 'Welche Punktzahl strebst du an?';

  @override
  String get goalTargetBody =>
      'Prüfe, was deine Hochschule oder dein Arbeitgeber verlangt, und wähle diesen Bandwert.';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'Ca. $total / 120 • GER $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'Dein Niveau heute: $band';
  }

  @override
  String get goalTimeTitle => 'Wie viel Zeit pro Tag?';

  @override
  String get goalTimeBody =>
      'Wähle, was du jeden Tag durchhalten kannst. Vor jeder Einheit kannst du es noch ändern.';

  @override
  String get programCreate => 'Plan erstellen';

  @override
  String get programUpdate => 'Plan aktualisieren';

  @override
  String get programBuildingResults => 'Deine Ergebnisse werden ausgewertet…';

  @override
  String get programBuildingWeeks => 'Deine Wochen werden geplant…';

  @override
  String get programBuildingReady => 'Dein Trainingsplan ist fertig';

  @override
  String get programTitle => 'Mein Trainingsplan';

  @override
  String get programEdit => 'Ziel ändern';

  @override
  String get programThisWeek => 'Diese Woche';

  @override
  String programWeekOf(int week, int total) {
    return 'Woche $week von $total';
  }

  @override
  String programFocus(String skill) {
    return 'Schwerpunkt der Woche: $skill';
  }

  @override
  String get programUpcoming => 'Die nächsten Wochen';

  @override
  String get programCountdown => 'Tage bis zu deiner Prüfung';

  @override
  String programExamOn(String date) {
    return 'Prüfung am $date';
  }

  @override
  String get programOpenTitle => 'Dein Trainingsplan, Woche für Woche';

  @override
  String get programOpenBody =>
      'Trag deinen Prüfungstermin ein, dann zählt der Plan bis dahin herunter.';

  @override
  String get programTodayBand => 'Heute';

  @override
  String get programGoalBand => 'Ziel';

  @override
  String programPace(String time) {
    return '$time pro Tag. Jede Einheit folgt dem Plan des Tages.';
  }

  @override
  String get programAmbitious =>
      'Dein Ziel ist ehrgeizig für die verbleibende Zeit. Bleib in einem gleichmäßigen Rhythmus oder verschiebe die Prüfung, wenn du kannst.';

  @override
  String get programReached =>
      'Du hast dein Zielniveau schon erreicht. Der Plan hält es stabil und baut einen Sicherheitspuffer auf.';

  @override
  String get phaseFoundations => 'Grundlagen';

  @override
  String get phaseStrengthening => 'Vertiefung';

  @override
  String get phaseSimulation => 'Simulationen';

  @override
  String get phaseFinalStretch => 'Endspurt';

  @override
  String get phaseFoundationsHint =>
      'Kurze geführte Übungen zu deinen schwächsten Fertigkeiten, um die Methode zu lernen.';

  @override
  String get phaseStrengtheningHint =>
      'Längere Übungen und Abschnitte auf Zeit, mit einem Rückblick auf deine Fehler.';

  @override
  String get phaseSimulationHint =>
      'Prüfungsbedingungen: Abschnitte auf Zeit und jede Woche ein kompletter Probetest.';

  @override
  String get phaseFinalStretchHint =>
      'Leichtes, regelmäßiges Üben, damit du ausgeruht und sicher ankommst.';

  @override
  String get homeWeekDone => 'Der Wochenplan ist geschafft';

  @override
  String get myGoal => 'Mein Ziel';
}
