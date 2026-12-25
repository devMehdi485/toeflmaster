// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'Inicio';

  @override
  String get navPractice => 'Práctica';

  @override
  String get navCoach => 'Coach IA';

  @override
  String get navStats => 'Progreso';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get actionContinue => 'Continuar';

  @override
  String get actionNext => 'Siguiente';

  @override
  String get actionPrevious => 'Anterior';

  @override
  String get actionSubmit => 'Enviar';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionRetry => 'Reintentar';

  @override
  String get actionStart => 'Empezar';

  @override
  String get actionSkip => 'Omitir';

  @override
  String get backToDashboard => 'Volver al inicio';

  @override
  String get pedagogicalEstimate => 'Estimación pedagógica';

  @override
  String get notOfficial => 'Estimación pedagógica • No oficial';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'Aprox. $score / 120 (escala 2026)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'MCER $cefr';
  }

  @override
  String levelN(int level) {
    return 'Nivel $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'Niv. $level/5';
  }

  @override
  String get adaptive => 'Adaptativo';

  @override
  String get quitTitle => '¿Salir de este ejercicio?';

  @override
  String get quitBody => 'Tus respuestas no se guardarán.';

  @override
  String get quitLeave => 'Salir';

  @override
  String get quitStay => 'Quedarme';

  @override
  String get loadError => 'No se pudo cargar el contenido.';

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
      'Completa las letras que faltan en las palabras de un párrafo.';

  @override
  String get taskDescReadDailyLife =>
      'Textos breves de la vida diaria: avisos, mensajes, horarios.';

  @override
  String get taskDescReadAcademicPassage =>
      'Un texto académico de unas 200 palabras, 5 preguntas.';

  @override
  String get taskDescListenChooseResponse =>
      'Escucha una frase y elige la mejor respuesta.';

  @override
  String get taskDescListenConversation =>
      'Una conversación breve, 2 preguntas.';

  @override
  String get taskDescListenAnnouncement =>
      'Un anuncio del campus o de una clase, 2 preguntas.';

  @override
  String get taskDescListenAcademicTalk => 'Una clase breve, 4 preguntas.';

  @override
  String get taskDescBuildSentence =>
      'Ordena las palabras para formar una respuesta correcta.';

  @override
  String get taskDescWriteEmail => 'Escribe un correo en 7 minutos.';

  @override
  String get taskDescAcademicDiscussion =>
      'Participa en un debate de clase en 10 minutos.';

  @override
  String get taskDescListenAndRepeat => 'Repite 7 frases tal como las oyes.';

  @override
  String get taskDescTakeInterview =>
      'Responde 4 preguntas de entrevista, 45 segundos cada una.';

  @override
  String get blockerTimeManagement => 'Gestión del tiempo';

  @override
  String get blockerFluency => 'Fluidez';

  @override
  String get blockerArgumentation => 'Argumentación';

  @override
  String get blockerOrganization => 'Organización';

  @override
  String get blockerVocabulary => 'Vocabulario';

  @override
  String get blockerGrammar => 'Gramática';

  @override
  String get blockerDetailComprehension => 'Comprensión de detalles';

  @override
  String get blockerInference => 'Inferencia';

  @override
  String get blockerSocialConventions => 'Tono y convenciones';

  @override
  String get blockerIntelligibility => 'Inteligibilidad';

  @override
  String get blockerTipTimeManagement =>
      'Te quedas sin tiempo o terminas con prisa. Entrena con el temporizador y pasa a la siguiente cuando una pregunta te bloquee.';

  @override
  String get blockerTipFluency =>
      'Las pausas y las muletillas acortan tus respuestas. Practica hablando todo el tiempo sin detenerte.';

  @override
  String get blockerTipArgumentation =>
      'Expón una postura clara y apóyala con una razón y un ejemplo concreto.';

  @override
  String get blockerTipOrganization =>
      'Enlaza tus ideas con conectores y mantén una idea principal por frase.';

  @override
  String get blockerTipVocabulary =>
      'Las palabras desconocidas bloquean tu comprensión. Aprende vocabulario en contexto y reutiliza sinónimos.';

  @override
  String get blockerTipGrammar =>
      'Los errores gramaticales bajan tu precisión. Revisa las formas verbales, la concordancia y el orden de las palabras.';

  @override
  String get blockerTipDetailComprehension =>
      'Se te escapan detalles concretos. Busca la frase exacta que responde antes de elegir.';

  @override
  String get blockerTipInference =>
      'Lo implícito te confunde. Pregúntate qué sugiere quien habla, no solo lo que dice.';

  @override
  String get blockerTipSocialConventions =>
      'Adapta el tono a quien lee: un saludo, peticiones amables y una despedida.';

  @override
  String get blockerTipIntelligibility =>
      'Algunas palabras no se reconocieron. Habla con claridad y a un ritmo constante.';

  @override
  String get focusTargetedDrill => 'Ejercicio específico';

  @override
  String get focusGuidedPractice => 'Práctica guiada';

  @override
  String get focusCoachTask => 'Tarea corregida por el coach';

  @override
  String get focusTimedSection => 'Sección cronometrada';

  @override
  String get focusReview => 'Repaso semanal';

  @override
  String hello(String name) {
    return 'Hola, $name';
  }

  @override
  String get helloNoName => 'Hola';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Racha de estudio de $count días',
      one: 'Racha de estudio de 1 día',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'Doble puntuación estimada';

  @override
  String get noScoreYet =>
      'Haz la prueba de nivel para obtener tu primera estimación.';

  @override
  String get notAssessed => 'Sin evaluar';

  @override
  String get markDayDone => 'Marcar como hecho';

  @override
  String get practiceTitle => 'Práctica por habilidad';

  @override
  String get practiceForYou => 'Recomendado para ti';

  @override
  String get modeGuided => 'Práctica guiada';

  @override
  String get modeTimed => 'Sección cronometrada';

  @override
  String get guidedHelp =>
      'Pistas, transcripciones y una explicación después de cada respuesta.';

  @override
  String get timedHelp =>
      'Tiempo oficial. Reading y Listening se adaptan entre el módulo 1 y el módulo 2.';

  @override
  String startSection(String skill) {
    return 'Empezar la sección $skill';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'Unos $minutes min • $items tareas';
  }

  @override
  String get coachBadge => 'Coach IA';

  @override
  String questionOf(int current, int total) {
    return 'Pregunta $current de $total';
  }

  @override
  String get showHint => 'Mostrar una pista';

  @override
  String get hint => 'Pista';

  @override
  String get answerCorrect => 'Correcto';

  @override
  String get answerIncorrect => 'No exactamente';

  @override
  String get explanation => 'Explicación';

  @override
  String blockerLabel(String blocker) {
    return 'Punto débil: $blocker';
  }

  @override
  String get checkAnswer => 'Comprobar';

  @override
  String get seeResults => 'Ver resultados';

  @override
  String get timeLeft => 'Tiempo restante';

  @override
  String get completeWordsInstruction =>
      'Completa las letras que faltan para terminar el texto.';

  @override
  String gapSemantics(String start) {
    return 'Letras que faltan después de $start';
  }

  @override
  String get playAudio => 'Reproducir';

  @override
  String get pauseAudio => 'Pausa';

  @override
  String get replayAudio => 'Volver a escuchar';

  @override
  String get listenOnce => 'Modo cronometrado: solo puedes escuchar una vez.';

  @override
  String speedLabel(String value) {
    return 'Velocidad ${value}x';
  }

  @override
  String get viewTranscript => 'Ver la transcripción (modo guiado)';

  @override
  String get hideTranscript => 'Ocultar la transcripción';

  @override
  String get listenFirst => 'Escucha el audio y luego responde las preguntas.';

  @override
  String get nowPlaying => 'Reproduciendo…';

  @override
  String get audioDone => 'Audio terminado';

  @override
  String get ttsUnavailable =>
      'No se pudo reproducir el audio. Revisa el motor de texto a voz en los ajustes del teléfono.';

  @override
  String get buildSentenceInstruction =>
      'Toca las palabras en orden para completar la respuesta. Una palabra sobra.';

  @override
  String get clearAnswer => 'Borrar';

  @override
  String itemOf(int current, int total) {
    return 'Ítem $current de $total';
  }

  @override
  String get yourAnswer => 'Tu respuesta';

  @override
  String get correctAnswer => 'Respuesta correcta';

  @override
  String get noAnswer => 'Sin respuesta';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count palabras',
      one: '1 palabra',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words palabras';
  }

  @override
  String get draftSaved => 'Borrador guardado en el teléfono';

  @override
  String get submitToCoach => 'Enviar al Coach IA para analizar';

  @override
  String get emailTo => 'Para';

  @override
  String get emailSubject => 'Asunto';

  @override
  String get inYourEmail => 'En tu correo:';

  @override
  String get writeHere => 'Empieza a escribir…';

  @override
  String get professorQuestion => 'Pregunta del profesor';

  @override
  String get classmates => 'Compañeros de clase';

  @override
  String get submitEmptyTitle => '¿Enviar una respuesta corta?';

  @override
  String get submitEmptyBody =>
      'Tu respuesta es más corta de lo recomendado. Las respuestas cortas obtienen menos puntos.';

  @override
  String get repeatInstruction =>
      'Escucha cada frase y repítela exactamente como la oíste.';

  @override
  String sentenceOf(int current, int total) {
    return 'Frase $current de $total';
  }

  @override
  String get listenNow => 'Escucha…';

  @override
  String get recordingTapToFinish => 'Grabando… Toca para terminar';

  @override
  String get sttReady => 'Reconocimiento de voz local listo';

  @override
  String get sttUnavailable =>
      'El reconocimiento de voz no está disponible. Permite el acceso al micrófono e instala el paquete de voz sin conexión en inglés.';

  @override
  String get weHeard => 'Escuchamos';

  @override
  String get missingWords => 'Palabras que faltan';

  @override
  String get nothingHeard => 'No se reconoció nada.';

  @override
  String get interviewInstruction =>
      'Responde cada pregunta lo más completo que puedas. Tienes 45 segundos por pregunta.';

  @override
  String get getReady => 'Prepárate…';

  @override
  String repeatScore(String score) {
    return 'Puntuación $score / 5';
  }

  @override
  String get modelAnswer => 'Respuesta modelo';

  @override
  String get resultsTitle => 'Resultados';

  @override
  String pointsOutOf(String max, String points) {
    return '$points / $max';
  }

  @override
  String get estimatedBand => 'Banda estimada';

  @override
  String levelUp(int level) {
    return 'Subes de nivel: los próximos ejercicios serán de nivel $level.';
  }

  @override
  String levelDown(int level) {
    return 'Nivel ajustado a $level para consolidar.';
  }

  @override
  String levelSame(int level) {
    return 'Te mantienes en el nivel $level.';
  }

  @override
  String get reviewAnswers => 'Revisa tus respuestas';

  @override
  String get practiseAgain => 'Practicar de nuevo';

  @override
  String get allCorrect => 'Todas las respuestas son correctas.';

  @override
  String get feedbackTitle => 'Comentarios del Coach IA';

  @override
  String get onDeviceBadge => 'Paquete de análisis sin conexión';

  @override
  String get rulesBadge => 'Rúbrica por reglas';

  @override
  String taskScore(String score) {
    return 'Puntuación de la tarea $score / 5';
  }

  @override
  String get whatWentWell => 'Lo que hiciste bien';

  @override
  String get priorityImprovements => 'Mejoras prioritarias';

  @override
  String get modelReformulation => 'Reformulación modelo';

  @override
  String get copy => 'Copiar';

  @override
  String get copied => 'Copiado';

  @override
  String get addToPlan => 'Añadir a mi programa';

  @override
  String get addedToPlan => 'Tu programa ahora se centra en estas prioridades.';

  @override
  String get feedbackLanguageNote =>
      'La respuesta modelo se queda en inglés, el idioma del examen.';

  @override
  String get coachTitle => 'Coach IA';

  @override
  String get coachIntro =>
      'Corrige tu Writing y tu Speaking con los criterios del TOEFL: puntos fuertes, 2 o 3 prioridades y una respuesta modelo.';

  @override
  String get modelReady => 'Descargado y listo';

  @override
  String get modelNotInstalled => 'Sin descargar';

  @override
  String modelDownloading(int percent) {
    return 'Descargando… $percent %';
  }

  @override
  String get modelErrorWifi =>
      'Conéctate a una red Wi-Fi para descargar o desactiva «Solo con Wi-Fi».';

  @override
  String get modelErrorFailed =>
      'La descarga falló. Revisa tu conexión y vuelve a intentarlo.';

  @override
  String get modelErrorDevice =>
      'Este teléfono no puede ejecutar el paquete de análisis sin conexión. La rúbrica por reglas corregirá tus respuestas.';

  @override
  String get usingRules =>
      'Mientras el paquete no esté listo, la rúbrica por reglas corrige tus respuestas.';

  @override
  String get coachedTasks => 'Tareas corregidas';

  @override
  String get recurringBlockers => 'Tus puntos débiles recurrentes';

  @override
  String get noBlockers => 'Todavía no se ha detectado ningún punto débil.';

  @override
  String get recentFeedback => 'Comentarios recientes';

  @override
  String get noFeedback =>
      'Envía una tarea de Writing o Speaking para recibir tus primeros comentarios.';

  @override
  String get downloadModel => 'Descargar el paquete';

  @override
  String get welcomeTitle => 'Descubre tu nivel de TOEFL';

  @override
  String get welcomeBody =>
      'Haz la prueba de nivel una vez: mide las cuatro habilidades y da forma a un programa hecho para ti, hasta el día del examen.';

  @override
  String get yourName => 'Tu nombre';

  @override
  String get diagnosticCardBody =>
      'Reading, Listening, Writing y Speaking en el formato TOEFL iBT 2026.';

  @override
  String partOf(int current, int total) {
    return 'Parte $current de $total';
  }

  @override
  String get diagnosticSaving => 'Calculando tu punto de partida…';

  @override
  String get baselineTitle => 'Tu punto de partida';

  @override
  String get diagnosticComplete => 'Prueba de nivel completada';

  @override
  String get priorityBlocker => 'Punto débil prioritario';

  @override
  String get startingLevels =>
      'Los niveles iniciales de la práctica adaptativa ya están definidos.';

  @override
  String get statsTitle => 'Progreso';

  @override
  String get scoreEvolution => 'Evolución de la puntuación';

  @override
  String get last30Days => 'Últimos 30 días';

  @override
  String get notEnoughData => 'Completa algunas sesiones para ver tu curva.';

  @override
  String get skillMastery => 'Dominio por habilidad';

  @override
  String get recentSessions => 'Sesiones recientes';

  @override
  String get showMore => 'Ver más';

  @override
  String get noSessions => 'Todavía no hay sesiones.';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String targetBand(String band) {
    return 'Objetivo $band';
  }

  @override
  String chartSemantics(String band) {
    return 'Banda global de los últimos 30 días; la más reciente es $band';
  }

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get offlineCoach => 'Paquete de análisis sin conexión';

  @override
  String get packStandardHint =>
      'Los mejores comentarios. Para teléfonos con 8 GB de RAM o más.';

  @override
  String get packCompactHint =>
      'Paquete más ligero para teléfonos con menos memoria.';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'Descargar solo con Wi-Fi';

  @override
  String get verifyModel => 'Verificar';

  @override
  String get removeModel => 'Eliminar';

  @override
  String get removeModelConfirm =>
      '¿Eliminar el paquete de este teléfono? Podrás volver a descargarlo más tarde.';

  @override
  String get preferences => 'Preferencias';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get displayName => 'Nombre';

  @override
  String get reminderTime => 'Recordatorio diario de estudio';

  @override
  String get explanationsInEnglish => 'Explicaciones en inglés';

  @override
  String get explanationsInEnglishHint =>
      'Muestra las pistas, las explicaciones y los comentarios del coach en inglés en lugar del idioma de la interfaz. Los exámenes siempre están en inglés.';

  @override
  String get ruleFallback => 'Corrección de respaldo por reglas';

  @override
  String get ruleFallbackHint =>
      'Corrige las respuestas con la rúbrica cuando el modelo no está disponible.';

  @override
  String get about => 'Acerca de';

  @override
  String versionLabel(String version) {
    return 'Versión $version';
  }

  @override
  String get trademark =>
      'TOEFL y TOEFL iBT son marcas registradas de ETS. TOEFL MASTER es una aplicación educativa independiente, no respaldada ni aprobada por ETS.';

  @override
  String get estimateDisclaimer =>
      'Las puntuaciones son estimaciones pedagógicas, no puntuaciones oficiales del TOEFL.';

  @override
  String get retakeDiagnostic => 'Repetir la prueba de nivel';

  @override
  String get resetProgress => 'Restablecer el progreso';

  @override
  String get resetConfirm =>
      '¿Borrar todas las sesiones, los niveles y tu programa?';

  @override
  String get resetAction => 'Restablecer';

  @override
  String moduleLabel(int module) {
    return 'Módulo $module';
  }

  @override
  String get adaptiveEasier => 'Adaptativo: más fácil';

  @override
  String get adaptiveHarder => 'Adaptativo: más difícil';

  @override
  String get adaptiveSame => 'Adaptativo: mismo nivel';

  @override
  String moduleComplete(int module) {
    return 'Módulo $module completado';
  }

  @override
  String get module2Intro =>
      'El módulo 2 se adapta a cómo te fue en el módulo 1.';

  @override
  String get sectionComplete => 'Sección completada';

  @override
  String sectionBand(String skill) {
    return 'Sección $skill';
  }

  @override
  String get showTable => 'Ver tabla de datos';

  @override
  String get showChart => 'Ver gráfico';

  @override
  String get progressHeader => 'Progreso';

  @override
  String get modelChoiceLabel => 'Versión del paquete';

  @override
  String get nameNotSet => 'Sin definir';

  @override
  String get actionSave => 'Guardar';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'Tu coach personal para el TOEFL iBT';

  @override
  String get loginTitle => 'Te damos la bienvenida';

  @override
  String get loginBody =>
      'Inicia sesión con tu cuenta de Google para empezar. Tu progreso y tu plan quedan a salvo y te acompañan en todos tus teléfonos.';

  @override
  String get loginBenefitSync =>
      'Progreso guardado y sincronizado entre tus teléfonos';

  @override
  String get loginBenefitPlan =>
      'Un programa a tu medida, hasta el día del examen';

  @override
  String get loginBenefitAlerts =>
      'Avisos en cuanto llegan nuevos ejercicios y lecciones';

  @override
  String get loginOffline =>
      'Sin conexión a internet. Para iniciar sesión necesitas internet; después, la app también funciona sin conexión.';

  @override
  String get sessionExpired =>
      'Tu sesión ha caducado. Vuelve a iniciar sesión: tu progreso en este teléfono se conserva.';

  @override
  String get accountHeader => 'Cuenta y sincronización';

  @override
  String get signInGoogle => 'Continuar con Google';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'No se pudo iniciar sesión: $reason';
  }

  @override
  String get syncNow => 'Sincronizar ahora';

  @override
  String syncLast(String time) {
    return 'Última sincronización: $time';
  }

  @override
  String get syncNever => 'Aún sin sincronizar';

  @override
  String get syncRunning => 'Sincronizando…';

  @override
  String get syncOffline =>
      'Sin conexión. Tu trabajo se guarda en este teléfono y se sincronizará más tarde.';

  @override
  String get syncFailed =>
      'La sincronización falló. Se volverá a intentar automáticamente.';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count resultados aún no han llegado al servidor. Si cierras sesión ahora, se borrarán de este teléfono.',
      one: '1 resultado aún no ha llegado al servidor. Si cierras sesión ahora, se borrará de este teléfono.',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'Cerrar sesión de todos modos';

  @override
  String get deleteAccount => 'Eliminar mi cuenta';

  @override
  String get deleteAccountConfirm =>
      '¿Eliminar tu cuenta y todo tu progreso de nuestro servidor? Esta acción no se puede deshacer.';

  @override
  String get deleteAccountFailed =>
      'No se pudo eliminar la cuenta. Revisa tu conexión y vuelve a intentarlo.';

  @override
  String get resetNeedsNetwork =>
      'Conéctate a internet para restablecer el progreso de tu cuenta.';

  @override
  String get notificationsTitle => 'Notificaciones';

  @override
  String get notificationsEmpty =>
      'Aún no hay notificaciones. Las nuevas lecciones y ejercicios aparecerán aquí.';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notificaciones, $count sin leer',
      one: 'Notificaciones, 1 sin leer',
      zero: 'Notificaciones',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'Abrir';

  @override
  String get newContentTitle => 'Nuevo contenido disponible';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos nuevos están listos.',
      one: '1 elemento nuevo está listo.',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'Lecciones';

  @override
  String get coursesEmpty =>
      'Aún no hay lecciones. Se descargan automáticamente cuando tienes conexión.';

  @override
  String get coursesEntry => 'Lecciones y métodos';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lecciones, disponibles sin conexión',
      one: '1 lección, disponible sin conexión',
      zero: 'Se descargan cuando tienes conexión',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'Postura clara';

  @override
  String get fbClearPositionBody =>
      'Dejas clara tu postura desde el principio, así tu aportación es fácil de seguir.';

  @override
  String get fbJoinDiscussionTitle => 'Participas en el debate';

  @override
  String get fbJoinDiscussionBody =>
      'Mencionar la publicación de un compañero muestra que participas en una conversación real.';

  @override
  String get fbConcreteSupportTitle => 'Apoyo concreto';

  @override
  String get fbConcreteSupportBody =>
      'Tu ejemplo o tu detalle hace que el argumento sea convincente.';

  @override
  String get fbEveryPointCoveredTitle => 'Todos los puntos cubiertos';

  @override
  String get fbEveryPointCoveredBody =>
      'Tu correo responde a cada cosa que pide la tarea.';

  @override
  String get fbPoliteRequestsTitle => 'Peticiones amables';

  @override
  String get fbPoliteRequestsBody =>
      'Expresiones como “Could you…” mantienen un tono adecuado para quien lee.';

  @override
  String get fbLinkedIdeasTitle => 'Ideas enlazadas';

  @override
  String get fbLinkedIdeasBody =>
      'Usas varias transiciones distintas para conectar tus frases.';

  @override
  String get fbWellDevelopedTitle => 'Bien desarrollado';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words palabras',
      one: '1 palabra',
    );
    return 'Con $_temp0, superas el mínimo de esta tarea.';
  }

  @override
  String get fbCompletedTaskTitle => 'Completaste la tarea';

  @override
  String get fbCompletedTaskBody =>
      'Escribir una respuesta completa con poco tiempo es el primer paso; ahora vamos a hacerla más sólida.';

  @override
  String get fbCoverBulletsTitle => 'Cubre cada punto';

  @override
  String get fbCoverBulletsBody =>
      'Los evaluadores comprueban que el correo haga las tres cosas pedidas. Dedica al menos una frase a cada una.';

  @override
  String get fbOpenGreetingTitle => 'Empieza con un saludo';

  @override
  String get fbOpenGreetingBody =>
      'Empieza con “Dear…” o “Hi…” seguido del nombre o el cargo de quien lee.';

  @override
  String get fbCloseEmailTitle => 'Cierra bien el correo';

  @override
  String get fbCloseEmailBody =>
      'Termina con una línea como “Thank you for your help. Best regards,” y tu nombre.';

  @override
  String get fbOpinionFirstTitle => 'Da tu opinión primero';

  @override
  String get fbOpinionFirstBody =>
      'Empieza con una frase que responda a la pregunta del profesor, por ejemplo “I believe…”.';

  @override
  String get fbAddExampleTitle => 'Añade un ejemplo concreto';

  @override
  String get fbAddExampleBody =>
      'Apoya tu razón principal con un caso concreto introducido por “For example”.';

  @override
  String get fbRespondClassmateTitle => 'Responde a un compañero';

  @override
  String fbRespondClassmateBody(String name) {
    return 'Menciona la idea de $name y luego muestra tu acuerdo o explica por qué lo ves de otra forma.';
  }

  @override
  String get fbDevelopAnswerTitle => 'Desarrolla tu respuesta';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words palabras',
      one: '1 palabra',
    );
    return 'Intenta llegar al menos a $_temp0: añade una razón y explica por qué importa.';
  }

  @override
  String get fbVaryTransitionsTitle => 'Varía tus transiciones';

  @override
  String fbVaryTransitionsBody(String word) {
    return 'Repites “$word”. Altérnalo con “In addition”, “Consequently” o “As a result”.';
  }

  @override
  String get fbCapitalizationTitle => 'Revisa las mayúsculas';

  @override
  String get fbCapitalizationBody =>
      'Empieza cada frase con mayúscula y escribe siempre “I” en mayúscula.';

  @override
  String get fbBroadenVocabularyTitle => 'Amplía tu vocabulario';

  @override
  String get fbBroadenVocabularyBody =>
      'Varias palabras se repiten a menudo. Usa sinónimos para mostrar variedad.';

  @override
  String get fbConversationalPaceTitle => 'Ritmo conversacional';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm palabras',
      one: '1 palabra',
    );
    return 'Unas $_temp0 por minuto: natural y fácil de seguir.';
  }

  @override
  String get fbPersonalExamplesTitle => 'Ejemplos personales';

  @override
  String get fbPersonalExamplesBody =>
      'Apoyas tus respuestas en tu propia experiencia, como invita a hacer la entrevista.';

  @override
  String get fbClearOpinionsTitle => 'Opiniones claras';

  @override
  String get fbClearOpinionsBody =>
      'Cuando te piden tu opinión, la das directamente antes de explicarla.';

  @override
  String get fbFewHesitationsTitle => 'Pocas vacilaciones';

  @override
  String get fbFewHesitationsBody =>
      'Las muletillas como “um” son poco frecuentes y no estorban el sentido.';

  @override
  String get fbAnsweredEveryTitle => 'Respondiste a todas las preguntas';

  @override
  String get fbAnsweredEveryBody =>
      'Mantener la conversación con poco tiempo es la habilidad clave. Sigue practicando en voz alta cada día.';

  @override
  String get fbUseFullTimeTitle => 'Usa los 45 segundos';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds segundos',
      one: '1 segundo',
    );
    return 'Hablaste unos $_temp0 por pregunta. Añade una razón y un ejemplo a cada respuesta.';
  }

  @override
  String get fbBuildFluencyTitle => 'Gana fluidez';

  @override
  String get fbBuildFluencyBody =>
      'Tu ritmo fue lento. Ensaya frases de inicio como “The main reason is…” hasta que te salgan solas.';

  @override
  String get fbReduceFillersTitle => 'Reduce las muletillas';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count muletillas',
      one: '1 muletilla',
    );
    return 'Contamos $_temp0. Una breve pausa en silencio suena más segura que “um”.';
  }

  @override
  String get fbGiveExamplesTitle => 'Da ejemplos';

  @override
  String get fbGiveExamplesBody =>
      'Las primeras preguntas tratan de tu experiencia: describe un momento concreto en cada una.';

  @override
  String get fbLinkIdeasTitle => 'Enlaza tus ideas';

  @override
  String get fbLinkIdeasBody =>
      'Usa conectores como “because”, “for example” y “on the other hand” entre las frases.';

  @override
  String get fbFirstAttemptTitle => 'Un primer intento';

  @override
  String get fbFirstAttemptBody =>
      'Esta vez casi no había nada que evaluar. Vuelve a intentarlo y escribe o habla todo lo que puedas.';

  @override
  String get fbFullAnswerTitle => 'Da una respuesta completa';

  @override
  String get fbFullAnswerBody =>
      'Una respuesta en blanco o muy corta obtiene 0. Empieza con una frase que responda a la pregunta.';

  @override
  String get fbUseModelTitle => 'Aprovecha la respuesta modelo';

  @override
  String get fbUseModelBody =>
      'Lee en voz alta la reformulación de abajo y luego vuelve a hacer la tarea con tus propias palabras.';

  @override
  String get fbVaryStructureTitle => 'Varía la estructura de las frases';

  @override
  String get fbVaryStructureBody =>
      'Combina frases cortas con otras más largas que usen “although”, “which” o “because”.';

  @override
  String get fbPreciseWordsTitle => 'Usa palabras más precisas';

  @override
  String get fbPreciseWordsBody =>
      'Sustituye palabras generales como “good” o “things” por vocabulario preciso.';

  @override
  String get criterionElaboration => 'Desarrollo';

  @override
  String get criterionLanguageRange => 'Variedad lingüística';

  @override
  String get criterionAccuracy => 'Precisión';

  @override
  String get criterionSocialConventions => 'Convenciones sociales';

  @override
  String get criterionPaceFluency => 'Ritmo y fluidez';

  @override
  String get analysisTitle => 'Análisis de la respuesta';

  @override
  String get analysisStepPrepare => 'Preparando tu respuesta';

  @override
  String get analysisStepSend => 'Enviando tu respuesta';

  @override
  String get analysisStepAnalyse => 'Revisando la gramática y la estructura';

  @override
  String get analysisStepAnalyseDevice =>
      'Revisando la gramática y la estructura en este teléfono';

  @override
  String get analysisStepPlan => 'Actualizando tu programa';

  @override
  String get analysisStepSave => 'Guardando tu resultado';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: 'Hay $ahead respuestas antes que la tuya.',
      one: 'Hay 1 respuesta antes que la tuya.',
      zero: 'Tu respuesta es la siguiente.',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'Sin conexión. El análisis empezará en cuanto vuelvas a estar en línea.';

  @override
  String get analysisFailedBody =>
      'No se pudo completar el análisis. Inténtalo de nuevo o usa la estimación instantánea.';

  @override
  String get analysisCancelled =>
      'Análisis cancelado. Esta respuesta no se ha guardado.';

  @override
  String get analysisReadyTitle => 'Tus comentarios están listos';

  @override
  String analysisReadyBody(String task) {
    return '$task: consulta tu puntuación y tus correcciones.';
  }

  @override
  String get analysisCancelTitle => '¿Cancelar este análisis?';

  @override
  String get analysisCancelBody =>
      'Esta respuesta no se puntuará ni se guardará en tu historial.';

  @override
  String get analysisKeep => 'Seguir analizando';

  @override
  String get analysisCancel => 'Cancelar análisis';

  @override
  String get analysisUseEstimate => 'Usar la estimación instantánea';

  @override
  String get analysisOpenFeedback => 'Ver mis comentarios';

  @override
  String get analysisBackground => 'Seguir en segundo plano';

  @override
  String get analysisLimitReached =>
      'Ya has usado los análisis de hoy en el servidor. Por eso, esta respuesta se evalúa en este teléfono.';

  @override
  String get analysisBackgroundHint =>
      'Puedes salir de esta pantalla y seguir practicando. Te avisaremos en cuanto tus comentarios estén listos.';

  @override
  String get analysisNotFound => 'Este análisis ya no está disponible.';

  @override
  String get analysisStripWaiting => 'Análisis en espera de conexión';

  @override
  String get analysingShort => 'Analizando…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Analizando $count respuestas',
      one: 'Analizando tu respuesta',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent %';
  }

  @override
  String get diagnosticPendingBody =>
      'Tu estimación global aparecerá cuando se analicen tus respuestas de Writing y Speaking. Puedes salir de esta pantalla: te avisaremos.';

  @override
  String get sectionPendingBody =>
      'La puntuación de la sección aparecerá cuando se analicen tus respuestas. Puedes salir de esta pantalla: te avisaremos.';

  @override
  String get engineBadge => 'Motor de análisis pedagógico';

  @override
  String get engineNote =>
      'Tus respuestas de Writing y las transcripciones de tus respuestas de Speaking se envían a nuestro servidor, donde el motor de análisis pedagógico las evalúa. Tu voz nunca se envía. Si no tienes conexión y has descargado el paquete de análisis sin conexión, este se encarga del análisis; si no, el análisis espera a que vuelvas a estar en línea.';

  @override
  String get signingIn => 'Iniciando sesión…';

  @override
  String get micStarting => 'Activando el micrófono…';

  @override
  String get sessionTitle => 'Sesión de hoy';

  @override
  String sessionStart(String duration) {
    return 'Empezar sesión de $duration';
  }

  @override
  String get sessionAgain => 'Otra sesión';

  @override
  String get sessionSheetTitle => '¿Cuánto tiempo tienes?';

  @override
  String get sessionSheetHint =>
      'La sesión se adapta a tu tiempo. Guardamos tu elección para la próxima vez.';

  @override
  String get sessionFlash => 'Exprés';

  @override
  String get sessionStandard => 'Estándar';

  @override
  String get sessionFull => 'Completa';

  @override
  String get sessionFlashHint => '2 o 3 ejercicios cortos sobre tu punto débil';

  @override
  String get sessionStandardHint =>
      'Un módulo completo de la habilidad del día y un repaso rápido';

  @override
  String get sessionFullHint =>
      'Módulos cronometrados como el día del examen, con una tarea de Writing o Speaking';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ejercicios',
      one: '1 ejercicio',
    );
    return '$_temp0 • unos $minutes min';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'Basada en el día $day de tu plan: $skill';
  }

  @override
  String get sessionDoneTitle => 'Sesión completada';

  @override
  String get sessionXpPending =>
      'Los XP de tus respuestas de Writing y Speaking se suman cuando su corrección esté lista.';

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
      other: 'Examen en $days días',
      one: 'Examen mañana',
      zero: 'Examen hoy',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'Modo intensivo';

  @override
  String get intensiveNote =>
      'Modo intensivo: todos los ejercicios son cronometrados, como el día del examen.';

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
    return 'Nivel $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return '$xp XP para el nivel $level';
  }

  @override
  String xpToTier(int xp, String tier) {
    return '$xp XP para $tier';
  }

  @override
  String get goalTitle => 'Meta diaria';

  @override
  String get goalReached => 'Meta diaria alcanzada';

  @override
  String goalProgress(int xp, int goal) {
    return '$xp / $goal XP hoy';
  }

  @override
  String get tierFoundations => 'Fundamentos';

  @override
  String get tierIntermediate => 'Intermedio';

  @override
  String get tierAdvanced => 'Avanzado';

  @override
  String get tierExpert => 'Experto';

  @override
  String get tierMastery => 'Maestría';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier, rango de dominio $index de 5';
  }

  @override
  String get badgeFirstSteps => 'Primeros pasos';

  @override
  String get badgeFirstStepsHint => 'Termina tu primer ejercicio.';

  @override
  String get badgeDiagnostic => 'Punto de partida';

  @override
  String get badgeDiagnosticHint => 'Completa la prueba de nivel.';

  @override
  String get badgeAllSkills => 'Versatilidad';

  @override
  String get badgeAllSkillsHint =>
      'Practica al menos una vez cada una de las cuatro habilidades.';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Racha de $count días',
      one: 'Racha de 1 día',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Estudia $count días seguidos. Un día de descanso por semana no rompe la racha.',
      one: 'Estudia 1 día seguido. Un día de descanso por semana no rompe la racha.',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'Sin errores';

  @override
  String get badgeFlawlessHint =>
      'Consigue todos los puntos en un ejercicio de 5 puntos o más.';

  @override
  String get badgeCoached => '10 correcciones del coach';

  @override
  String get badgeCoachedHint =>
      'Envía 10 respuestas de Writing o Speaking para recibir corrección.';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'Gana $xp XP en total.';
  }

  @override
  String get badgeAdvanced => 'Rango Avanzado';

  @override
  String get badgeAdvancedHint => 'Alcanza el rango Avanzado en una habilidad.';

  @override
  String get badgeMastery => 'Maestría total';

  @override
  String get badgeMasteryHint => 'Alcanza el rango Maestría en una habilidad.';

  @override
  String badgeBand(String band) {
    return 'Banda $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'Alcanza una estimación global de $band.';
  }

  @override
  String get badgeGoal => 'Semana constante';

  @override
  String get badgeGoalHint => 'Alcanza tu meta diaria en 7 días distintos.';

  @override
  String get badgeEarned => 'Conseguida';

  @override
  String get badgeLocked => 'Aún no conseguida';

  @override
  String get badgesTitle => 'Insignias';

  @override
  String badgesCount(int count, int total) {
    return '$count de $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'Nivel $level alcanzado';
  }

  @override
  String get rewardLevelBody =>
      'La constancia da frutos. Los ejercicios más difíciles dan más XP.';

  @override
  String rewardTierTitle(String tier) {
    return 'Rango $tier alcanzado';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: has subido un rango de dominio.';
  }

  @override
  String rewardGoalBody(int xp) {
    return '$xp XP hoy. Vuelve mañana para mantener tu racha.';
  }

  @override
  String get rewardAlso => 'También conseguiste';

  @override
  String get studyHeader => 'Estudio';

  @override
  String get examDate => 'Fecha del examen';

  @override
  String get sessionLengthSetting => 'Duración habitual de la sesión';

  @override
  String reminderHint(String time) {
    return 'Una notificación a las $time los días en que aún no hayas estudiado.';
  }

  @override
  String get reminderAt => 'Hora del recordatorio';

  @override
  String get soundHeader => 'Sonido';

  @override
  String get soundEffects => 'Efectos de sonido';

  @override
  String get soundEffectsHint =>
      'Sonidos discretos para respuestas correctas, módulos terminados y nuevos niveles.';

  @override
  String get studyMusic => 'Música para concentrarse';

  @override
  String get studyMusicHint =>
      'Música lo-fi suave durante los ejercicios. Se pausa con los audios de Listening y mientras hablas.';

  @override
  String get reminderChannel => 'Recordatorios de estudio';

  @override
  String get reminderChannelHint =>
      'Un recordatorio al día, a la hora que elegiste.';

  @override
  String get reminderTitle => 'Tu sesión de TOEFL te espera';

  @override
  String reminderBody(String duration) {
    return 'Una sesión de $duration hoy y sigues avanzando.';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mantén tu racha de $count días: basta con una sesión corta.',
      one: 'Mantén tu racha de 1 día: basta con una sesión corta.',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Examen en $days días: tu sesión de hoy está lista.',
      one: 'Examen mañana: tu sesión de hoy está lista.',
      zero: 'Día del examen: basta con un repaso ligero. ¡Mucha suerte!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'Hola de nuevo';

  @override
  String get diagnosticResumeBody =>
      'Tu prueba de nivel está en pausa. Tus respuestas están guardadas: sigue donde lo dejaste.';

  @override
  String diagnosticProgress(int done, int total) {
    return 'Ejercicios hechos: $done / $total';
  }

  @override
  String get diagnosticResume => 'Reanudar la prueba';

  @override
  String get levelTestTitle => 'Prueba de nivel';

  @override
  String get levelTestStart => 'Empezar la prueba';

  @override
  String minutesAbout(int minutes) {
    return 'Unos $minutes min';
  }

  @override
  String get welcomeWhyLevel =>
      'Tu nivel en cada una de las cuatro habilidades';

  @override
  String get welcomeWhyProgram =>
      'Un programa pensado en torno a la fecha de tu examen';

  @override
  String get welcomeWhyUnique =>
      'Una prueba elegida solo para ti: no hay dos iguales';

  @override
  String get diagnosticPauseTitle => '¿Pausar la prueba?';

  @override
  String get diagnosticPauseBody =>
      'Tus respuestas están guardadas. Seguirás en este ejercicio, con las mismas preguntas.';

  @override
  String get diagnosticPauseStay => 'Seguir';

  @override
  String get diagnosticPauseLeave => 'Pausar';

  @override
  String get buildMyProgram => 'Preparar mi programa';

  @override
  String get programFollowsAnalyses =>
      'Tus respuestas de Writing y Speaking aún se están analizando. Tu programa las tendrá en cuenta en cuanto estén listas.';

  @override
  String get goalDateTitle => '¿Cuándo es tu examen?';

  @override
  String get goalDateBody =>
      'Tu programa hace la cuenta atrás hasta ese día: primero el método y, en las últimas semanas, simulacros completos.';

  @override
  String get goalDatePick => 'Elegir la fecha';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'En $months meses',
      one: 'En 1 mes',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'Aún sin fecha';

  @override
  String get goalNoDateHint =>
      'Tu programa avanza semana a semana. Añade la fecha cuando te inscribas.';

  @override
  String get goalTargetTitle => '¿Qué puntuación buscas?';

  @override
  String get goalTargetBody =>
      'Consulta lo que pide tu universidad o tu empresa y elige esa banda.';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'Aprox. $total / 120 • MCER $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'Tu nivel hoy: $band';
  }

  @override
  String get goalTimeTitle => '¿Cuánto tiempo al día?';

  @override
  String get goalTimeBody =>
      'Elige lo que puedas mantener cada día. Podrás cambiarlo antes de cada sesión.';

  @override
  String get programCreate => 'Crear mi programa';

  @override
  String get programUpdate => 'Actualizar mi programa';

  @override
  String get programBuildingResults => 'Leyendo tus resultados…';

  @override
  String get programBuildingWeeks => 'Organizando tus semanas…';

  @override
  String get programBuildingReady => 'Tu programa está listo';

  @override
  String get programTitle => 'Mi programa';

  @override
  String get programEdit => 'Cambiar mi objetivo';

  @override
  String get programThisWeek => 'Esta semana';

  @override
  String programWeekOf(int week, int total) {
    return 'Semana $week de $total';
  }

  @override
  String programFocus(String skill) {
    return 'Prioridad de la semana: $skill';
  }

  @override
  String get programUpcoming => 'Próximas semanas';

  @override
  String get programCountdown => 'Días hasta tu examen';

  @override
  String programExamOn(String date) {
    return 'Examen el $date';
  }

  @override
  String get programOpenTitle => 'Tu programa, semana a semana';

  @override
  String get programOpenBody =>
      'Añade la fecha de tu examen y el programa hará la cuenta atrás.';

  @override
  String get programTodayBand => 'Hoy';

  @override
  String get programGoalBand => 'Objetivo';

  @override
  String programPace(String time) {
    return '$time al día. Cada sesión sigue el plan del día.';
  }

  @override
  String get programAmbitious =>
      'Tu objetivo es ambicioso para el tiempo que queda. Mantén un ritmo constante o, si puedes, aplaza la fecha del examen.';

  @override
  String get programReached =>
      'Ya estás en tu nivel objetivo. El programa lo mantiene y te da un margen de seguridad.';

  @override
  String get phaseFoundations => 'Bases';

  @override
  String get phaseStrengthening => 'Refuerzo';

  @override
  String get phaseSimulation => 'Simulacros';

  @override
  String get phaseFinalStretch => 'Recta final';

  @override
  String get phaseFoundationsHint =>
      'Ejercicios guiados y cortos sobre tus habilidades más débiles, para aprender el método.';

  @override
  String get phaseStrengtheningHint =>
      'Ejercicios más largos y secciones cronometradas, con un repaso de tus errores.';

  @override
  String get phaseSimulationHint =>
      'Condiciones de examen: secciones cronometradas y un simulacro completo cada semana.';

  @override
  String get phaseFinalStretchHint =>
      'Práctica ligera y regular para llegar con energía y confianza.';

  @override
  String get homeWeekDone => 'Plan de la semana completado';

  @override
  String get myGoal => 'Mi objetivo';
}
