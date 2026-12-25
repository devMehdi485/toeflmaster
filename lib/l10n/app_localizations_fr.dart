// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'Accueil';

  @override
  String get navPractice => 'Pratique';

  @override
  String get navCoach => 'Coach IA';

  @override
  String get navStats => 'Stats';

  @override
  String get navSettings => 'Réglages';

  @override
  String get actionContinue => 'Continuer';

  @override
  String get actionNext => 'Suivant';

  @override
  String get actionPrevious => 'Précédent';

  @override
  String get actionSubmit => 'Valider';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionRetry => 'Réessayer';

  @override
  String get actionStart => 'Commencer';

  @override
  String get actionSkip => 'Passer';

  @override
  String get backToDashboard => 'Retour au tableau de bord';

  @override
  String get pedagogicalEstimate => 'Estimation pédagogique';

  @override
  String get notOfficial => 'Estimation pédagogique • Non officielle';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'Env. $score / 120 (échelle 2026)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'CECRL $cefr';
  }

  @override
  String levelN(int level) {
    return 'Niveau $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'Niv. $level/5';
  }

  @override
  String get adaptive => 'Adaptatif';

  @override
  String get quitTitle => 'Quitter l\'exercice ?';

  @override
  String get quitBody => 'Vos réponses ne seront pas enregistrées.';

  @override
  String get quitLeave => 'Quitter';

  @override
  String get quitStay => 'Rester';

  @override
  String get loadError => 'Le contenu n\'a pas pu être chargé.';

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
      'Complétez les lettres manquantes des mots d\'un paragraphe.';

  @override
  String get taskDescReadDailyLife =>
      'Textes courts du quotidien : avis, messages, horaires.';

  @override
  String get taskDescReadAcademicPassage =>
      'Un texte académique d\'environ 200 mots, 5 questions.';

  @override
  String get taskDescListenChooseResponse =>
      'Écoutez une phrase et choisissez la meilleure réponse.';

  @override
  String get taskDescListenConversation =>
      'Une courte conversation, 2 questions.';

  @override
  String get taskDescListenAnnouncement =>
      'Une annonce sur le campus ou en cours, 2 questions.';

  @override
  String get taskDescListenAcademicTalk => 'Un court exposé, 4 questions.';

  @override
  String get taskDescBuildSentence =>
      'Remettez les mots dans l\'ordre pour former une réponse correcte.';

  @override
  String get taskDescWriteEmail => 'Rédigez un e-mail en 7 minutes.';

  @override
  String get taskDescAcademicDiscussion =>
      'Participez à une discussion de cours en 10 minutes.';

  @override
  String get taskDescListenAndRepeat =>
      'Répétez 7 phrases exactement comme vous les entendez.';

  @override
  String get taskDescTakeInterview =>
      'Répondez à 4 questions d\'entretien, 45 secondes chacune.';

  @override
  String get blockerTimeManagement => 'Gestion du temps';

  @override
  String get blockerFluency => 'Fluidité';

  @override
  String get blockerArgumentation => 'Argumentation';

  @override
  String get blockerOrganization => 'Organisation';

  @override
  String get blockerVocabulary => 'Vocabulaire';

  @override
  String get blockerGrammar => 'Grammaire';

  @override
  String get blockerDetailComprehension => 'Compréhension des détails';

  @override
  String get blockerInference => 'Inférence';

  @override
  String get blockerSocialConventions => 'Registre et politesse';

  @override
  String get blockerIntelligibility => 'Intelligibilité';

  @override
  String get blockerTipTimeManagement =>
      'Vous manquez de temps ou bâclez la fin. Entraînez-vous avec le chrono et passez les questions qui vous bloquent.';

  @override
  String get blockerTipFluency =>
      'Les pauses et hésitations raccourcissent vos réponses. Entraînez-vous à parler tout le temps imparti sans vous arrêter.';

  @override
  String get blockerTipArgumentation =>
      'Annoncez une position claire, puis appuyez-la sur une raison et un exemple concret.';

  @override
  String get blockerTipOrganization =>
      'Reliez vos idées avec des connecteurs et gardez une idée principale par phrase.';

  @override
  String get blockerTipVocabulary =>
      'Les mots inconnus bloquent votre compréhension. Apprenez le vocabulaire en contexte et réutilisez des synonymes.';

  @override
  String get blockerTipGrammar =>
      'Les erreurs de grammaire baissent votre précision. Vérifiez les formes verbales, les accords et l\'ordre des mots.';

  @override
  String get blockerTipDetailComprehension =>
      'Vous manquez des détails précis. Repérez la phrase exacte qui répond avant de choisir.';

  @override
  String get blockerTipInference =>
      'Le sens implicite vous piège. Demandez-vous ce que l\'auteur suggère, pas seulement ce qu\'il dit.';

  @override
  String get blockerTipSocialConventions =>
      'Adaptez le ton au destinataire : formule d\'appel, demandes polies et formule de politesse.';

  @override
  String get blockerTipIntelligibility =>
      'Certains mots n\'ont pas été reconnus. Articulez et gardez un rythme régulier.';

  @override
  String get focusTargetedDrill => 'Exercice ciblé';

  @override
  String get focusGuidedPractice => 'Pratique guidée';

  @override
  String get focusCoachTask => 'Tâche corrigée par le coach';

  @override
  String get focusTimedSection => 'Section chronométrée';

  @override
  String get focusReview => 'Bilan de la semaine';

  @override
  String hello(String name) {
    return 'Bonjour, $name';
  }

  @override
  String get helloNoName => 'Bonjour';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série de $count jours',
      one: 'Série de 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'Double score estimé';

  @override
  String get noScoreYet =>
      'Passez le test de niveau pour obtenir votre première estimation.';

  @override
  String get notAssessed => 'Non évalué';

  @override
  String get markDayDone => 'Marquer comme fait';

  @override
  String get practiceTitle => 'Entraînement';

  @override
  String get practiceForYou => 'Recommandé pour vous';

  @override
  String get modeGuided => 'Pratique guidée';

  @override
  String get modeTimed => 'Section chronométrée';

  @override
  String get guidedHelp =>
      'Indices, transcriptions et explication après chaque réponse.';

  @override
  String get timedHelp =>
      'Durées officielles. Reading et Listening s\'adaptent entre le module 1 et le module 2.';

  @override
  String startSection(String skill) {
    return 'Lancer la section $skill';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'Environ $minutes min • $items tâches';
  }

  @override
  String get coachBadge => 'Coach IA';

  @override
  String questionOf(int current, int total) {
    return 'Question $current sur $total';
  }

  @override
  String get showHint => 'Afficher l\'indice';

  @override
  String get hint => 'Indice';

  @override
  String get answerCorrect => 'Correct';

  @override
  String get answerIncorrect => 'Pas tout à fait';

  @override
  String get explanation => 'Explication';

  @override
  String blockerLabel(String blocker) {
    return 'Blocage : $blocker';
  }

  @override
  String get checkAnswer => 'Vérifier';

  @override
  String get seeResults => 'Voir les résultats';

  @override
  String get timeLeft => 'Temps restant';

  @override
  String get completeWordsInstruction =>
      'Complétez les lettres manquantes pour terminer le texte.';

  @override
  String gapSemantics(String start) {
    return 'Lettres manquantes après $start';
  }

  @override
  String get playAudio => 'Écouter';

  @override
  String get pauseAudio => 'Pause';

  @override
  String get replayAudio => 'Réécouter';

  @override
  String get listenOnce => 'Mode chronométré : une seule écoute.';

  @override
  String speedLabel(String value) {
    return 'Vitesse ${value}x';
  }

  @override
  String get viewTranscript => 'Voir la transcription (mode guidé)';

  @override
  String get hideTranscript => 'Masquer la transcription';

  @override
  String get listenFirst => 'Écoutez l\'audio, puis répondez aux questions.';

  @override
  String get nowPlaying => 'Lecture…';

  @override
  String get audioDone => 'Audio terminé';

  @override
  String get ttsUnavailable =>
      'La lecture audio a échoué. Vérifiez le moteur de synthèse vocale dans les réglages du téléphone.';

  @override
  String get buildSentenceInstruction =>
      'Touchez les mots dans l\'ordre pour compléter la réponse. Un mot est en trop.';

  @override
  String get clearAnswer => 'Effacer';

  @override
  String itemOf(int current, int total) {
    return 'Item $current sur $total';
  }

  @override
  String get yourAnswer => 'Votre réponse';

  @override
  String get correctAnswer => 'Bonne réponse';

  @override
  String get noAnswer => 'Pas de réponse';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mots',
      one: '1 mot',
      zero: '0 mot',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words mots';
  }

  @override
  String get draftSaved => 'Brouillon enregistré localement';

  @override
  String get submitToCoach => 'Envoyer au coach IA';

  @override
  String get emailTo => 'À';

  @override
  String get emailSubject => 'Objet';

  @override
  String get inYourEmail => 'Dans votre e-mail :';

  @override
  String get writeHere => 'Commencez à écrire…';

  @override
  String get professorQuestion => 'Question du professeur';

  @override
  String get classmates => 'Camarades';

  @override
  String get submitEmptyTitle => 'Envoyer une réponse courte ?';

  @override
  String get submitEmptyBody =>
      'Votre réponse est sous la longueur conseillée. Les réponses courtes sont moins bien notées.';

  @override
  String get repeatInstruction =>
      'Écoutez chaque phrase, puis répétez-la exactement.';

  @override
  String sentenceOf(int current, int total) {
    return 'Phrase $current sur $total';
  }

  @override
  String get listenNow => 'Écoutez…';

  @override
  String get recordingTapToFinish => 'Enregistrement… Touchez pour terminer';

  @override
  String get sttReady => 'Reconnaissance vocale locale prête';

  @override
  String get sttUnavailable =>
      'La reconnaissance vocale est indisponible. Autorisez le micro et installez le pack vocal anglais hors ligne.';

  @override
  String get weHeard => 'Nous avons entendu';

  @override
  String get missingWords => 'Mots manquants';

  @override
  String get nothingHeard => 'Rien n\'a été reconnu.';

  @override
  String get interviewInstruction =>
      'Répondez à chaque question aussi complètement que possible. Vous avez 45 secondes par question.';

  @override
  String get getReady => 'Préparez-vous…';

  @override
  String repeatScore(String score) {
    return 'Note $score / 5';
  }

  @override
  String get modelAnswer => 'Réponse modèle';

  @override
  String get resultsTitle => 'Résultats';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'Bande estimée';

  @override
  String levelUp(int level) {
    return 'Niveau supérieur : prochains exercices au niveau $level.';
  }

  @override
  String levelDown(int level) {
    return 'Niveau ajusté à $level pour consolider.';
  }

  @override
  String levelSame(int level) {
    return 'Niveau $level conservé.';
  }

  @override
  String get reviewAnswers => 'Revoir vos réponses';

  @override
  String get practiseAgain => 'S\'entraîner encore';

  @override
  String get allCorrect => 'Toutes les réponses sont correctes.';

  @override
  String get feedbackTitle => 'Retour du coach IA';

  @override
  String get onDeviceBadge => 'Pack d\'analyse hors-ligne';

  @override
  String get rulesBadge => 'Grille de règles';

  @override
  String taskScore(String score) {
    return 'Note de la tâche $score / 5';
  }

  @override
  String get whatWentWell => 'Ce que vous avez réussi';

  @override
  String get priorityImprovements => 'Axes prioritaires';

  @override
  String get modelReformulation => 'Reformulation modèle';

  @override
  String get copy => 'Copier';

  @override
  String get copied => 'Copié';

  @override
  String get addToPlan => 'Ajouter à mon programme';

  @override
  String get addedToPlan => 'Votre programme cible maintenant ces priorités.';

  @override
  String get feedbackLanguageNote =>
      'La réponse modèle reste en anglais, la langue du test.';

  @override
  String get coachTitle => 'Coach IA';

  @override
  String get coachIntro =>
      'Corrige votre Writing et votre Speaking selon les critères du TOEFL : points forts, 2 à 3 priorités et une réponse modèle.';

  @override
  String get modelReady => 'Téléchargé et prêt';

  @override
  String get modelNotInstalled => 'Non téléchargé';

  @override
  String modelDownloading(int percent) {
    return 'Téléchargement… $percent %';
  }

  @override
  String get modelErrorWifi =>
      'Connectez-vous au Wi-Fi pour télécharger, ou désactivez « Wi-Fi uniquement ».';

  @override
  String get modelErrorFailed =>
      'Échec du téléchargement. Vérifiez votre connexion et réessayez.';

  @override
  String get modelErrorDevice =>
      'Ce téléphone ne peut pas utiliser le pack d\'analyse hors-ligne. La grille de règles corrigera vos réponses.';

  @override
  String get usingRules =>
      'Tant que le pack n\'est pas prêt, la grille de règles corrige vos réponses.';

  @override
  String get coachedTasks => 'Tâches corrigées';

  @override
  String get recurringBlockers => 'Vos blocages récurrents';

  @override
  String get noBlockers => 'Aucun blocage identifié pour l\'instant.';

  @override
  String get recentFeedback => 'Retours récents';

  @override
  String get noFeedback =>
      'Envoyez une tâche de Writing ou de Speaking pour obtenir un premier retour.';

  @override
  String get downloadModel => 'Télécharger le pack';

  @override
  String get welcomeTitle => 'Découvrez votre niveau TOEFL';

  @override
  String get welcomeBody =>
      'Passez le test de niveau une fois : il mesure les quatre compétences et façonne un programme fait pour vous, jusqu\'au jour de l\'examen.';

  @override
  String get yourName => 'Votre prénom';

  @override
  String get diagnosticCardBody =>
      'Reading, Listening, Writing et Speaking au format TOEFL iBT 2026.';

  @override
  String partOf(int current, int total) {
    return 'Partie $current sur $total';
  }

  @override
  String get diagnosticSaving => 'Calcul de votre niveau de départ…';

  @override
  String get baselineTitle => 'Votre niveau de départ';

  @override
  String get diagnosticComplete => 'Test de niveau terminé';

  @override
  String get priorityBlocker => 'Blocage prioritaire';

  @override
  String get startingLevels =>
      'Les niveaux de départ sont fixés pour la pratique adaptative.';

  @override
  String get statsTitle => 'Progression';

  @override
  String get scoreEvolution => 'Évolution du score';

  @override
  String get last30Days => '30 derniers jours';

  @override
  String get notEnoughData => 'Faites quelques séances pour voir votre courbe.';

  @override
  String get skillMastery => 'Maîtrise des compétences';

  @override
  String get recentSessions => 'Séances récentes';

  @override
  String get showMore => 'Afficher plus';

  @override
  String get noSessions => 'Aucune séance pour l\'instant.';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get yesterday => 'Hier';

  @override
  String targetBand(String band) {
    return 'Objectif $band';
  }

  @override
  String chartSemantics(String band) {
    return 'Bande globale sur 30 jours, dernière valeur $band';
  }

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get offlineCoach => 'Pack d\'analyse hors-ligne';

  @override
  String get packStandardHint =>
      'Meilleurs retours. Pour les téléphones avec 8 Go de RAM ou plus.';

  @override
  String get packCompactHint =>
      'Pack plus léger pour les téléphones avec moins de mémoire.';

  @override
  String modelSize(String size) {
    return '$size Go';
  }

  @override
  String get wifiOnly => 'Télécharger uniquement en Wi-Fi';

  @override
  String get verifyModel => 'Vérifier';

  @override
  String get removeModel => 'Supprimer';

  @override
  String get removeModelConfirm =>
      'Supprimer le pack de ce téléphone ? Vous pourrez le retélécharger plus tard.';

  @override
  String get preferences => 'Préférences';

  @override
  String get language => 'Langue';

  @override
  String get languageSystem => 'Système';

  @override
  String get displayName => 'Prénom';

  @override
  String get reminderTime => 'Rappel d\'étude quotidien';

  @override
  String get explanationsInEnglish => 'Explications en anglais';

  @override
  String get explanationsInEnglishHint =>
      'Affiche les indices, les explications et les retours du coach en anglais plutôt que dans la langue de l\'interface. Les tests sont toujours en anglais.';

  @override
  String get ruleFallback => 'Correction de secours par règles';

  @override
  String get ruleFallbackHint =>
      'Corrige avec la grille quand le modèle est indisponible.';

  @override
  String get about => 'À propos';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get trademark =>
      'TOEFL et TOEFL iBT sont des marques déposées d\'ETS. TOEFL MASTER est une application éducative indépendante, ni approuvée ni validée par ETS.';

  @override
  String get estimateDisclaimer =>
      'Les scores sont des estimations pédagogiques, pas des scores TOEFL officiels.';

  @override
  String get retakeDiagnostic => 'Refaire le test de niveau';

  @override
  String get resetProgress => 'Réinitialiser la progression';

  @override
  String get resetConfirm =>
      'Supprimer toutes les séances, les niveaux et votre programme ?';

  @override
  String get resetAction => 'Réinitialiser';

  @override
  String moduleLabel(int module) {
    return 'Module $module';
  }

  @override
  String get adaptiveEasier => 'Adaptatif : plus facile';

  @override
  String get adaptiveHarder => 'Adaptatif : plus difficile';

  @override
  String get adaptiveSame => 'Adaptatif : même niveau';

  @override
  String moduleComplete(int module) {
    return 'Module $module terminé';
  }

  @override
  String get module2Intro =>
      'Le module 2 s\'adapte à vos résultats du module 1.';

  @override
  String get sectionComplete => 'Section terminée';

  @override
  String sectionBand(String skill) {
    return 'Section $skill';
  }

  @override
  String get showTable => 'Afficher le tableau';

  @override
  String get showChart => 'Afficher le graphique';

  @override
  String get progressHeader => 'Progression';

  @override
  String get modelChoiceLabel => 'Version du pack';

  @override
  String get nameNotSet => 'Non renseigné';

  @override
  String get actionSave => 'Enregistrer';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'Votre coach personnel pour le TOEFL iBT';

  @override
  String get loginTitle => 'Bienvenue';

  @override
  String get loginBody =>
      'Connectez-vous avec votre compte Google pour commencer. Votre progression et votre plan sont sauvegardés et vous suivent sur tous vos téléphones.';

  @override
  String get loginBenefitSync =>
      'Progression sauvegardée et synchronisée entre vos téléphones';

  @override
  String get loginBenefitPlan =>
      'Un programme sur mesure, jusqu\'au jour de votre examen';

  @override
  String get loginBenefitAlerts =>
      'Prévenu dès que de nouveaux exercices et cours arrivent';

  @override
  String get loginOffline =>
      'Pas de connexion internet. La connexion nécessite internet ; ensuite, l\'application fonctionne aussi hors ligne.';

  @override
  String get sessionExpired =>
      'Votre session a expiré. Reconnectez-vous : votre progression sur ce téléphone est conservée.';

  @override
  String get accountHeader => 'Compte et synchronisation';

  @override
  String get signInGoogle => 'Continuer avec Google';

  @override
  String get signInDev => 'Connexion développeur';

  @override
  String signInFailed(String reason) {
    return 'Échec de la connexion : $reason';
  }

  @override
  String get syncNow => 'Synchroniser maintenant';

  @override
  String syncLast(String time) {
    return 'Dernière synchro : $time';
  }

  @override
  String get syncNever => 'Pas encore synchronisé';

  @override
  String get syncRunning => 'Synchronisation…';

  @override
  String get syncOffline =>
      'Hors ligne. Votre travail est enregistré sur ce téléphone et sera synchronisé plus tard.';

  @override
  String get syncFailed =>
      'La synchronisation a échoué. Elle sera relancée automatiquement.';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count résultats n\'ont pas encore été envoyés. Vous déconnecter maintenant les supprime de ce téléphone.',
      one: '1 résultat n\'a pas encore été envoyé. Vous déconnecter maintenant le supprime de ce téléphone.',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'Me déconnecter quand même';

  @override
  String get deleteAccount => 'Supprimer mon compte';

  @override
  String get deleteAccountConfirm =>
      'Supprimer votre compte et toute votre progression sur notre serveur ? C\'est définitif.';

  @override
  String get deleteAccountFailed =>
      'Le compte n\'a pas pu être supprimé. Vérifiez votre connexion et réessayez.';

  @override
  String get resetNeedsNetwork =>
      'Connectez-vous à Internet pour réinitialiser la progression de votre compte.';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty =>
      'Aucune notification pour l\'instant. Les nouveaux cours et exercices apparaîtront ici.';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifications, $count non lues',
      one: 'Notifications, 1 non lue',
      zero: 'Notifications',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'Ouvrir';

  @override
  String get newContentTitle => 'Nouveau contenu disponible';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouveaux éléments vous attendent.',
      one: '1 nouvel élément vous attend.',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'Cours';

  @override
  String get coursesEmpty =>
      'Aucun cours pour l\'instant. Ils se téléchargent automatiquement quand vous êtes en ligne.';

  @override
  String get coursesEntry => 'Cours et méthodes';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cours, lisibles hors ligne',
      one: '1 cours, lisible hors ligne',
      zero: 'Téléchargés dès que vous êtes en ligne',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'Position claire';

  @override
  String get fbClearPositionBody =>
      'Vous donnez votre avis dès le début : votre contribution est facile à suivre.';

  @override
  String get fbJoinDiscussionTitle => 'Vous participez à la discussion';

  @override
  String get fbJoinDiscussionBody =>
      'Vous faites référence au message d\'un camarade : vous contribuez à une vraie conversation.';

  @override
  String get fbConcreteSupportTitle => 'Arguments concrets';

  @override
  String get fbConcreteSupportBody =>
      'Votre exemple ou votre détail rend l\'argument convaincant.';

  @override
  String get fbEveryPointCoveredTitle => 'Tous les points traités';

  @override
  String get fbEveryPointCoveredBody =>
      'Votre e-mail répond à chacune des demandes de la consigne.';

  @override
  String get fbPoliteRequestsTitle => 'Demandes polies';

  @override
  String get fbPoliteRequestsBody =>
      'Des tournures comme « Could you… » gardent un ton adapté au destinataire.';

  @override
  String get fbLinkedIdeasTitle => 'Idées reliées';

  @override
  String get fbLinkedIdeasBody =>
      'Vous utilisez plusieurs connecteurs différents pour enchaîner vos phrases.';

  @override
  String get fbWellDevelopedTitle => 'Bien développé';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words mots',
      one: '1 mot',
    );
    return 'Avec $_temp0, vous dépassez le minimum demandé pour cette tâche.';
  }

  @override
  String get fbCompletedTaskTitle => 'Tâche accomplie';

  @override
  String get fbCompletedTaskBody =>
      'Rédiger une réponse complète en temps limité est la première étape ; rendons-la maintenant plus solide.';

  @override
  String get fbCoverBulletsTitle => 'Traitez chaque point de la consigne';

  @override
  String get fbCoverBulletsBody =>
      'Les correcteurs vérifient que l\'e-mail fait les trois choses demandées. Consacrez au moins une phrase à chacune.';

  @override
  String get fbOpenGreetingTitle => 'Commencez par une salutation';

  @override
  String get fbOpenGreetingBody =>
      'Commencez par « Dear… » ou « Hi… » suivi du nom ou de la fonction du destinataire.';

  @override
  String get fbCloseEmailTitle => 'Terminez correctement l\'e-mail';

  @override
  String get fbCloseEmailBody =>
      'Finissez par une phrase comme « Thank you for your help. Best regards, » suivie de votre nom.';

  @override
  String get fbOpinionFirstTitle => 'Donnez d\'abord votre avis';

  @override
  String get fbOpinionFirstBody =>
      'Commencez par une phrase qui répond à la question du professeur, par exemple « I believe… ».';

  @override
  String get fbAddExampleTitle => 'Ajoutez un exemple précis';

  @override
  String get fbAddExampleBody =>
      'Appuyez votre argument principal sur un cas concret introduit par « For example ».';

  @override
  String get fbRespondClassmateTitle => 'Répondez à un camarade';

  @override
  String fbRespondClassmateBody(String name) {
    return 'Mentionnez l\'idée de $name, puis dites si vous êtes d\'accord ou expliquez pourquoi vous voyez les choses autrement.';
  }

  @override
  String get fbDevelopAnswerTitle => 'Développez votre réponse';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words mots',
      one: '1 mot',
    );
    return 'Visez au moins $_temp0 : ajoutez une raison et expliquez pourquoi elle compte.';
  }

  @override
  String get fbVaryTransitionsTitle => 'Variez vos connecteurs';

  @override
  String fbVaryTransitionsBody(String word) {
    return 'Vous répétez « $word ». Alternez avec « In addition », « Consequently » ou « As a result ».';
  }

  @override
  String get fbCapitalizationTitle => 'Vérifiez les majuscules';

  @override
  String get fbCapitalizationBody =>
      'Commencez chaque phrase par une majuscule et écrivez toujours « I » en majuscule.';

  @override
  String get fbBroadenVocabularyTitle => 'Enrichissez votre vocabulaire';

  @override
  String get fbBroadenVocabularyBody =>
      'Plusieurs mots reviennent souvent. Utilisez des synonymes pour montrer l\'étendue de votre vocabulaire.';

  @override
  String get fbConversationalPaceTitle => 'Débit naturel';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm mots',
      one: '1 mot',
    );
    return 'Environ $_temp0 par minute : naturel et facile à suivre.';
  }

  @override
  String get fbPersonalExamplesTitle => 'Exemples personnels';

  @override
  String get fbPersonalExamplesBody =>
      'Vous appuyez vos réponses sur votre propre expérience, comme l\'entretien vous y invite.';

  @override
  String get fbClearOpinionsTitle => 'Opinions claires';

  @override
  String get fbClearOpinionsBody =>
      'Quand on vous demande votre avis, vous le donnez directement avant de l\'expliquer.';

  @override
  String get fbFewHesitationsTitle => 'Peu d\'hésitations';

  @override
  String get fbFewHesitationsBody =>
      'Les mots de remplissage comme « um » sont rares et ne gênent pas la compréhension.';

  @override
  String get fbAnsweredEveryTitle => 'Vous avez répondu à chaque question';

  @override
  String get fbAnsweredEveryBody =>
      'Faire vivre la conversation en temps limité est la compétence clé. Continuez à vous entraîner à voix haute chaque jour.';

  @override
  String get fbUseFullTimeTitle => 'Utilisez les 45 secondes';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondes',
      one: '1 seconde',
    );
    return 'Vous avez parlé environ $_temp0 par question. Ajoutez une raison et un exemple à chaque réponse.';
  }

  @override
  String get fbBuildFluencyTitle => 'Gagnez en fluidité';

  @override
  String get fbBuildFluencyBody =>
      'Votre débit était lent. Répétez des amorces comme « The main reason is… » jusqu\'à ce qu\'elles viennent toutes seules.';

  @override
  String get fbReduceFillersTitle => 'Limitez les mots de remplissage';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mots de remplissage',
      one: '1 mot de remplissage',
    );
    return 'Nous avons compté $_temp0. Une courte pause silencieuse paraît plus assurée que « um ».';
  }

  @override
  String get fbGiveExamplesTitle => 'Donnez des exemples';

  @override
  String get fbGiveExamplesBody =>
      'Les premières questions portent sur votre expérience : décrivez un moment précis pour chacune.';

  @override
  String get fbLinkIdeasTitle => 'Reliez vos idées';

  @override
  String get fbLinkIdeasBody =>
      'Utilisez des connecteurs comme « because », « for example » et « on the other hand » entre vos phrases.';

  @override
  String get fbFirstAttemptTitle => 'Un premier essai';

  @override
  String get fbFirstAttemptBody =>
      'Il n\'y avait presque rien à évaluer cette fois. Réessayez en écrivant ou en parlant le plus possible.';

  @override
  String get fbFullAnswerTitle => 'Donnez une réponse complète';

  @override
  String get fbFullAnswerBody =>
      'Une réponse vide ou très courte obtient 0. Commencez par une phrase qui répond à la question.';

  @override
  String get fbUseModelTitle => 'Servez-vous de la réponse modèle';

  @override
  String get fbUseModelBody =>
      'Lisez la reformulation ci-dessous à voix haute, puis refaites la tâche avec vos propres mots.';

  @override
  String get fbVaryStructureTitle => 'Variez la structure des phrases';

  @override
  String get fbVaryStructureBody =>
      'Alternez phrases courtes et phrases plus longues avec « although », « which » ou « because ».';

  @override
  String get fbPreciseWordsTitle => 'Choisissez des mots plus précis';

  @override
  String get fbPreciseWordsBody =>
      'Remplacez les mots vagues comme « good » ou « things » par un vocabulaire précis.';

  @override
  String get criterionElaboration => 'Développement';

  @override
  String get criterionLanguageRange => 'Richesse de la langue';

  @override
  String get criterionAccuracy => 'Correction';

  @override
  String get criterionSocialConventions => 'Conventions sociales';

  @override
  String get criterionPaceFluency => 'Débit et fluidité';

  @override
  String get analysisTitle => 'Analyse de la réponse';

  @override
  String get analysisStepPrepare => 'Préparation de votre réponse';

  @override
  String get analysisStepSend => 'Envoi de votre réponse';

  @override
  String get analysisStepAnalyse =>
      'Analyse de la grammaire et de la structure';

  @override
  String get analysisStepAnalyseDevice =>
      'Analyse de la grammaire et de la structure sur ce téléphone';

  @override
  String get analysisStepPlan => 'Mise à jour de votre programme';

  @override
  String get analysisStepSave => 'Enregistrement de votre résultat';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: '$ahead réponses passent avant la vôtre.',
      one: '1 réponse passe avant la vôtre.',
      zero: 'Votre réponse est la prochaine.',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'Pas de connexion. L\'analyse démarrera dès votre retour en ligne.';

  @override
  String get analysisFailedBody =>
      'L\'analyse n\'a pas pu aboutir. Réessayez, ou utilisez l\'estimation instantanée.';

  @override
  String get analysisCancelled =>
      'Analyse annulée. Cette réponse n\'a pas été enregistrée.';

  @override
  String get analysisReadyTitle => 'Le retour du coach est prêt';

  @override
  String analysisReadyBody(String task) {
    return '$task : découvrez votre score et vos corrections.';
  }

  @override
  String get analysisCancelTitle => 'Annuler cette analyse ?';

  @override
  String get analysisCancelBody =>
      'Cette réponse ne sera ni notée ni enregistrée dans votre historique.';

  @override
  String get analysisKeep => 'Continuer l\'analyse';

  @override
  String get analysisCancel => 'Annuler l\'analyse';

  @override
  String get analysisUseEstimate => 'Utiliser l\'estimation instantanée';

  @override
  String get analysisOpenFeedback => 'Voir le retour du coach';

  @override
  String get analysisBackground => 'Continuer en arrière-plan';

  @override
  String get analysisLimitReached =>
      'Vous avez utilisé les analyses du jour sur le serveur. Cette réponse est donc corrigée sur ce téléphone.';

  @override
  String get analysisBackgroundHint =>
      'Vous pouvez quitter cet écran et continuer à vous entraîner. Nous vous préviendrons dès que le retour du coach sera prêt.';

  @override
  String get analysisNotFound => 'Cette analyse n\'est plus disponible.';

  @override
  String get analysisStripWaiting => 'Analyse en attente de connexion';

  @override
  String get analysingShort => 'En cours d\'analyse…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Analyse de $count réponses',
      one: 'Analyse de votre réponse',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent %';
  }

  @override
  String get diagnosticPendingBody =>
      'Votre estimation globale s\'affichera une fois vos réponses de Writing et de Speaking analysées. Vous pouvez quitter cet écran : nous vous préviendrons.';

  @override
  String get sectionPendingBody =>
      'Le score de la section s\'affichera une fois vos réponses analysées. Vous pouvez quitter cet écran : nous vous préviendrons.';

  @override
  String get engineBadge => 'Moteur d\'analyse pédagogique';

  @override
  String get engineNote =>
      'Vos réponses de Writing et les transcriptions de vos réponses de Speaking sont envoyées à notre serveur, où le moteur d\'analyse pédagogique les évalue. Votre voix n\'est jamais envoyée. Sans connexion, le pack d\'analyse hors-ligne prend le relais s\'il est téléchargé ; sinon, l\'analyse attend votre retour en ligne.';

  @override
  String get signingIn => 'Connexion en cours…';

  @override
  String get micStarting => 'Démarrage du micro…';

  @override
  String get sessionTitle => 'Séance du jour';

  @override
  String sessionStart(String duration) {
    return 'Lancer une séance de $duration';
  }

  @override
  String get sessionAgain => 'Nouvelle séance';

  @override
  String get sessionSheetTitle => 'De combien de temps disposez-vous ?';

  @override
  String get sessionSheetHint =>
      'La séance s\'adapte à votre temps. Votre choix est gardé pour la prochaine fois.';

  @override
  String get sessionFlash => 'Flash';

  @override
  String get sessionStandard => 'Standard';

  @override
  String get sessionFull => 'Complète';

  @override
  String get sessionFlashHint =>
      '2 ou 3 exercices courts sur votre point faible';

  @override
  String get sessionStandardHint =>
      'Un module complet sur la compétence du jour, puis une révision rapide';

  @override
  String get sessionFullHint =>
      'Des modules chronométrés comme le jour de l\'examen, avec une tâche de Writing ou de Speaking';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercices',
      one: '1 exercice',
    );
    return '$_temp0 • environ $minutes min';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'Construite d\'après le jour $day de votre plan : $skill';
  }

  @override
  String get sessionDoneTitle => 'Séance terminée';

  @override
  String get sessionXpPending =>
      'L\'XP de vos réponses de Writing et de Speaking s\'ajoute dès que le retour du coach est prêt.';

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
      other: 'Examen dans $days jours',
      one: 'Examen demain',
      zero: 'Examen aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'Mode intensif';

  @override
  String get intensiveNote =>
      'Mode intensif : chaque exercice est chronométré, comme le jour de l\'examen.';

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
    return 'Niveau $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return '$xp XP avant le niveau $level';
  }

  @override
  String xpToTier(int xp, String tier) {
    return '$xp XP avant le palier $tier';
  }

  @override
  String get goalTitle => 'Objectif du jour';

  @override
  String get goalReached => 'Objectif du jour atteint';

  @override
  String goalProgress(int xp, int goal) {
    return '$xp / $goal XP aujourd\'hui';
  }

  @override
  String get tierFoundations => 'Fondamentaux';

  @override
  String get tierIntermediate => 'Intermédiaire';

  @override
  String get tierAdvanced => 'Avancé';

  @override
  String get tierExpert => 'Expert';

  @override
  String get tierMastery => 'Maîtrise';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier, palier de maîtrise $index sur 5';
  }

  @override
  String get badgeFirstSteps => 'Premiers pas';

  @override
  String get badgeFirstStepsHint => 'Terminez votre premier exercice.';

  @override
  String get badgeDiagnostic => 'Point de départ';

  @override
  String get badgeDiagnosticHint => 'Passez le test de niveau.';

  @override
  String get badgeAllSkills => 'Polyvalence';

  @override
  String get badgeAllSkillsHint =>
      'Travaillez au moins une fois chacune des quatre compétences.';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série de $count jours',
      one: 'Série de 1 jour',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Étudiez $count jours d\'affilée. Un jour de repos par semaine ne casse pas la série.',
      one: 'Étudiez 1 jour d\'affilée. Un jour de repos par semaine ne casse pas la série.',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'Sans faute';

  @override
  String get badgeFlawlessHint =>
      'Obtenez tous les points d\'un exercice noté sur 5 points ou plus.';

  @override
  String get badgeCoached => '10 retours du coach';

  @override
  String get badgeCoachedHint =>
      'Envoyez 10 réponses de Writing ou de Speaking pour obtenir un retour.';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'Gagnez $xp XP au total.';
  }

  @override
  String get badgeAdvanced => 'Palier Avancé';

  @override
  String get badgeAdvancedHint =>
      'Atteignez le palier Avancé dans une compétence.';

  @override
  String get badgeMastery => 'Maîtrise complète';

  @override
  String get badgeMasteryHint =>
      'Atteignez le palier Maîtrise dans une compétence.';

  @override
  String badgeBand(String band) {
    return 'Bande $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'Atteignez une estimation globale de $band.';
  }

  @override
  String get badgeGoal => 'Semaine régulière';

  @override
  String get badgeGoalHint =>
      'Atteignez votre objectif du jour sur 7 jours différents.';

  @override
  String get badgeEarned => 'Obtenu';

  @override
  String get badgeLocked => 'Pas encore obtenu';

  @override
  String get badgesTitle => 'Badges';

  @override
  String badgesCount(int count, int total) {
    return '$count sur $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'Niveau $level atteint';
  }

  @override
  String get rewardLevelBody =>
      'La régularité paie. Les exercices plus difficiles rapportent plus d\'XP.';

  @override
  String rewardTierTitle(String tier) {
    return 'Palier $tier atteint';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill : vous passez un palier de maîtrise.';
  }

  @override
  String rewardGoalBody(int xp) {
    return '$xp XP aujourd\'hui. Revenez demain pour prolonger votre série.';
  }

  @override
  String get rewardAlso => 'Également obtenu';

  @override
  String get studyHeader => 'Révisions';

  @override
  String get examDate => 'Date de l\'examen';

  @override
  String get sessionLengthSetting => 'Durée habituelle d\'une séance';

  @override
  String reminderHint(String time) {
    return 'Une notification à $time les jours où vous n\'avez pas encore étudié.';
  }

  @override
  String get reminderAt => 'Heure du rappel';

  @override
  String get soundHeader => 'Son';

  @override
  String get soundEffects => 'Effets sonores';

  @override
  String get soundEffectsHint =>
      'Des sons discrets pour les bonnes réponses, les modules terminés et les nouveaux niveaux.';

  @override
  String get studyMusic => 'Musique de concentration';

  @override
  String get studyMusicHint =>
      'Une musique lo-fi légère pendant les exercices. Elle se met en pause pendant les audios d\'écoute et quand vous parlez.';

  @override
  String get reminderChannel => 'Rappels d\'étude';

  @override
  String get reminderChannelHint =>
      'Un rappel par jour, à l\'heure que vous avez choisie.';

  @override
  String get reminderTitle => 'Votre séance TOEFL vous attend';

  @override
  String reminderBody(String duration) {
    return 'Une séance de $duration aujourd\'hui, et vous continuez à progresser.';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gardez votre série de $count jours : une courte séance suffit.',
      one: 'Gardez votre série de 1 jour : une courte séance suffit.',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Examen dans $days jours : votre séance du jour est prête.',
      one: 'Examen demain : votre séance du jour est prête.',
      zero: 'Jour de l\'examen : une révision légère suffit. Bonne chance !',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'Content de vous revoir';

  @override
  String get diagnosticResumeBody =>
      'Votre test de niveau est en pause. Vos réponses sont enregistrées : reprenez là où vous en étiez.';

  @override
  String diagnosticProgress(int done, int total) {
    return 'Exercices terminés : $done / $total';
  }

  @override
  String get diagnosticResume => 'Reprendre le test';

  @override
  String get levelTestTitle => 'Test de niveau';

  @override
  String get levelTestStart => 'Commencer le test';

  @override
  String minutesAbout(int minutes) {
    return 'Environ $minutes min';
  }

  @override
  String get welcomeWhyLevel =>
      'Votre niveau dans chacune des quatre compétences';

  @override
  String get welcomeWhyProgram =>
      'Un programme construit autour de votre date d\'examen';

  @override
  String get welcomeWhyUnique =>
      'Un test tiré rien que pour vous : il n\'y en a pas deux pareils';

  @override
  String get diagnosticPauseTitle => 'Mettre le test en pause ?';

  @override
  String get diagnosticPauseBody =>
      'Vos réponses sont enregistrées. Vous reprendrez à cet exercice, avec les mêmes questions.';

  @override
  String get diagnosticPauseStay => 'Continuer';

  @override
  String get diagnosticPauseLeave => 'Mettre en pause';

  @override
  String get buildMyProgram => 'Construire mon programme';

  @override
  String get programFollowsAnalyses =>
      'Vos réponses de Writing et de Speaking sont encore en cours d\'analyse. Votre programme en tiendra compte dès qu\'elles seront prêtes.';

  @override
  String get goalDateTitle => 'Quand passez-vous l\'examen ?';

  @override
  String get goalDateBody =>
      'Votre programme fait le compte à rebours jusqu\'à ce jour : d\'abord la méthode, puis des simulations complètes les dernières semaines.';

  @override
  String get goalDatePick => 'Choisir la date';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Dans $months mois',
      one: 'Dans 1 mois',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'Pas encore de date';

  @override
  String get goalNoDateHint =>
      'Votre programme avance semaine après semaine. Ajoutez la date dès votre inscription.';

  @override
  String get goalTargetTitle => 'Quel score visez-vous ?';

  @override
  String get goalTargetBody =>
      'Vérifiez le score demandé par votre université ou votre employeur, puis choisissez cette bande.';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'Env. $total / 120 • CECRL $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'Votre niveau aujourd\'hui : $band';
  }

  @override
  String get goalTimeTitle => 'Combien de temps par jour ?';

  @override
  String get goalTimeBody =>
      'Choisissez un rythme que vous pouvez tenir chaque jour. Vous pourrez toujours le changer avant chaque séance.';

  @override
  String get programCreate => 'Créer mon programme';

  @override
  String get programUpdate => 'Mettre à jour mon programme';

  @override
  String get programBuildingResults => 'Lecture de vos résultats…';

  @override
  String get programBuildingWeeks => 'Organisation de vos semaines…';

  @override
  String get programBuildingReady => 'Votre programme est prêt';

  @override
  String get programTitle => 'Mon programme';

  @override
  String get programEdit => 'Modifier mon objectif';

  @override
  String get programThisWeek => 'Cette semaine';

  @override
  String programWeekOf(int week, int total) {
    return 'Semaine $week sur $total';
  }

  @override
  String programFocus(String skill) {
    return 'Priorité de la semaine : $skill';
  }

  @override
  String get programUpcoming => 'À venir';

  @override
  String get programCountdown => 'Jours avant votre examen';

  @override
  String programExamOn(String date) {
    return 'Examen le $date';
  }

  @override
  String get programOpenTitle => 'Votre programme, semaine après semaine';

  @override
  String get programOpenBody =>
      'Ajoutez votre date d\'examen et le programme lancera le compte à rebours.';

  @override
  String get programTodayBand => 'Aujourd\'hui';

  @override
  String get programGoalBand => 'Objectif';

  @override
  String programPace(String time) {
    return '$time par jour. Chaque séance suit le plan du jour.';
  }

  @override
  String get programAmbitious =>
      'Votre objectif est ambitieux pour le temps qui reste. Gardez un rythme régulier, ou repoussez la date d\'examen si vous le pouvez.';

  @override
  String get programReached =>
      'Vous avez déjà atteint votre niveau cible. Le programme le consolide et vous donne une marge de sécurité.';

  @override
  String get phaseFoundations => 'Fondations';

  @override
  String get phaseStrengthening => 'Renforcement';

  @override
  String get phaseSimulation => 'Simulations d\'examen';

  @override
  String get phaseFinalStretch => 'Dernière ligne droite';

  @override
  String get phaseFoundationsHint =>
      'Des exercices guidés et courts sur vos compétences les plus faibles, pour acquérir la méthode.';

  @override
  String get phaseStrengtheningHint =>
      'Des exercices plus longs et des sections chronométrées, avec la revue de vos erreurs.';

  @override
  String get phaseSimulationHint =>
      'Conditions d\'examen : sections chronométrées et un examen blanc complet chaque semaine.';

  @override
  String get phaseFinalStretchHint =>
      'Un entraînement léger et régulier, pour arriver en forme et en confiance.';

  @override
  String get homeWeekDone => 'Le plan de la semaine est terminé';

  @override
  String get myGoal => 'Mon objectif';
}
