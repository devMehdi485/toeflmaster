// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'TOEFL MASTER';

  @override
  String get navHome => 'Início';

  @override
  String get navPractice => 'Prática';

  @override
  String get navCoach => 'Coach IA';

  @override
  String get navStats => 'Progresso';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get actionContinue => 'Continuar';

  @override
  String get actionNext => 'Próximo';

  @override
  String get actionPrevious => 'Anterior';

  @override
  String get actionSubmit => 'Enviar';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionRetry => 'Tentar de novo';

  @override
  String get actionStart => 'Começar';

  @override
  String get actionSkip => 'Pular';

  @override
  String get backToDashboard => 'Voltar ao início';

  @override
  String get pedagogicalEstimate => 'Estimativa pedagógica';

  @override
  String get notOfficial => 'Estimativa pedagógica • Não oficial';

  @override
  String get bandScale => '/ 6.0';

  @override
  String approxTotal(String score) {
    return 'Aprox. $score / 120 (escala 2026)';
  }

  @override
  String cefrLevel(String cefr) {
    return 'QECR $cefr';
  }

  @override
  String levelN(int level) {
    return 'Nível $level';
  }

  @override
  String levelOutOf5(int level) {
    return 'Nív. $level/5';
  }

  @override
  String get adaptive => 'Adaptativo';

  @override
  String get quitTitle => 'Sair deste exercício?';

  @override
  String get quitBody => 'Suas respostas não serão salvas.';

  @override
  String get quitLeave => 'Sair';

  @override
  String get quitStay => 'Ficar';

  @override
  String get loadError => 'Não foi possível carregar o conteúdo.';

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
      'Complete as letras que faltam nas palavras de um parágrafo.';

  @override
  String get taskDescReadDailyLife =>
      'Textos curtos do dia a dia: avisos, mensagens, horários.';

  @override
  String get taskDescReadAcademicPassage =>
      'Um texto acadêmico de cerca de 200 palavras, 5 perguntas.';

  @override
  String get taskDescListenChooseResponse =>
      'Ouça uma frase e escolha a melhor resposta.';

  @override
  String get taskDescListenConversation => 'Uma conversa curta, 2 perguntas.';

  @override
  String get taskDescListenAnnouncement =>
      'Um aviso do campus ou da turma, 2 perguntas.';

  @override
  String get taskDescListenAcademicTalk => 'Uma aula curta, 4 perguntas.';

  @override
  String get taskDescBuildSentence =>
      'Coloque as palavras em ordem para formar uma resposta correta.';

  @override
  String get taskDescWriteEmail => 'Escreva um e-mail em 7 minutos.';

  @override
  String get taskDescAcademicDiscussion =>
      'Participe de uma discussão em aula em 10 minutos.';

  @override
  String get taskDescListenAndRepeat =>
      'Repita 7 frases exatamente como você as ouve.';

  @override
  String get taskDescTakeInterview =>
      'Responda a 4 perguntas de entrevista, 45 segundos cada.';

  @override
  String get blockerTimeManagement => 'Gestão do tempo';

  @override
  String get blockerFluency => 'Fluência';

  @override
  String get blockerArgumentation => 'Argumentação';

  @override
  String get blockerOrganization => 'Organização';

  @override
  String get blockerVocabulary => 'Vocabulário';

  @override
  String get blockerGrammar => 'Gramática';

  @override
  String get blockerDetailComprehension => 'Compreensão de detalhes';

  @override
  String get blockerInference => 'Inferência';

  @override
  String get blockerSocialConventions => 'Tom e convenções';

  @override
  String get blockerIntelligibility => 'Inteligibilidade';

  @override
  String get blockerTipTimeManagement =>
      'Seu tempo acaba ou você corre no final. Treine com o cronômetro e siga em frente quando uma questão travar você.';

  @override
  String get blockerTipFluency =>
      'Pausas e vícios de linguagem encurtam suas respostas. Pratique falar durante todo o tempo sem parar.';

  @override
  String get blockerTipArgumentation =>
      'Apresente uma posição clara e sustente-a com um motivo e um exemplo concreto.';

  @override
  String get blockerTipOrganization =>
      'Ligue suas ideias com conectivos e mantenha uma ideia principal por frase.';

  @override
  String get blockerTipVocabulary =>
      'Palavras desconhecidas bloqueiam sua compreensão. Aprenda vocabulário em contexto e reutilize sinônimos.';

  @override
  String get blockerTipGrammar =>
      'Erros de gramática reduzem sua precisão. Confira as formas verbais, a concordância e a ordem das palavras.';

  @override
  String get blockerTipDetailComprehension =>
      'Você deixa passar detalhes específicos. Encontre a frase exata que responde antes de escolher.';

  @override
  String get blockerTipInference =>
      'O sentido implícito confunde você. Pergunte-se o que a pessoa sugere, não só o que ela diz.';

  @override
  String get blockerTipSocialConventions =>
      'Ajuste o tom a quem vai ler: uma saudação, pedidos educados e um encerramento.';

  @override
  String get blockerTipIntelligibility =>
      'Algumas palavras não foram reconhecidas. Fale com clareza e em ritmo constante.';

  @override
  String get focusTargetedDrill => 'Exercício direcionado';

  @override
  String get focusGuidedPractice => 'Prática guiada';

  @override
  String get focusCoachTask => 'Tarefa corrigida pelo coach';

  @override
  String get focusTimedSection => 'Seção cronometrada';

  @override
  String get focusReview => 'Revisão semanal';

  @override
  String hello(String name) {
    return 'Olá, $name';
  }

  @override
  String get helloNoName => 'Olá';

  @override
  String streakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String streakSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sequência de estudo de $count dias',
      one: 'Sequência de estudo de 1 dia',
    );
    return '$_temp0';
  }

  @override
  String get dualScore => 'Pontuação dupla estimada';

  @override
  String get noScoreYet =>
      'Faça o teste de nível para receber sua primeira estimativa.';

  @override
  String get notAssessed => 'Não avaliado';

  @override
  String get markDayDone => 'Marcar como feito';

  @override
  String get practiceTitle => 'Prática por habilidade';

  @override
  String get practiceForYou => 'Recomendado para você';

  @override
  String get modeGuided => 'Prática guiada';

  @override
  String get modeTimed => 'Seção cronometrada';

  @override
  String get guidedHelp =>
      'Dicas, transcrições e uma explicação após cada resposta.';

  @override
  String get timedHelp =>
      'Tempo oficial. Reading e Listening se adaptam entre o módulo 1 e o módulo 2.';

  @override
  String startSection(String skill) {
    return 'Começar a seção $skill';
  }

  @override
  String sectionLength(int items, int minutes) {
    return 'Cerca de $minutes min • $items tarefas';
  }

  @override
  String get coachBadge => 'Coach IA';

  @override
  String questionOf(int current, int total) {
    return 'Pergunta $current de $total';
  }

  @override
  String get showHint => 'Mostrar uma dica';

  @override
  String get hint => 'Dica';

  @override
  String get answerCorrect => 'Correto';

  @override
  String get answerIncorrect => 'Não exatamente';

  @override
  String get explanation => 'Explicação';

  @override
  String blockerLabel(String blocker) {
    return 'Ponto fraco: $blocker';
  }

  @override
  String get checkAnswer => 'Verificar';

  @override
  String get seeResults => 'Ver resultados';

  @override
  String get timeLeft => 'Tempo restante';

  @override
  String get completeWordsInstruction =>
      'Complete as letras que faltam para terminar o texto.';

  @override
  String gapSemantics(String start) {
    return 'Letras que faltam depois de $start';
  }

  @override
  String get playAudio => 'Reproduzir';

  @override
  String get pauseAudio => 'Pausar';

  @override
  String get replayAudio => 'Ouvir de novo';

  @override
  String get listenOnce => 'Modo cronometrado: você só pode ouvir uma vez.';

  @override
  String speedLabel(String value) {
    return 'Velocidade ${value}x';
  }

  @override
  String get viewTranscript => 'Ver a transcrição (modo guiado)';

  @override
  String get hideTranscript => 'Ocultar a transcrição';

  @override
  String get listenFirst => 'Ouça o áudio e depois responda às perguntas.';

  @override
  String get nowPlaying => 'Reproduzindo…';

  @override
  String get audioDone => 'Áudio concluído';

  @override
  String get ttsUnavailable =>
      'Não foi possível reproduzir o áudio. Verifique o mecanismo de conversão de texto em voz nas configurações do celular.';

  @override
  String get buildSentenceInstruction =>
      'Toque nas palavras na ordem certa para completar a resposta. Uma palavra sobra.';

  @override
  String get clearAnswer => 'Limpar';

  @override
  String itemOf(int current, int total) {
    return 'Item $current de $total';
  }

  @override
  String get yourAnswer => 'Sua resposta';

  @override
  String get correctAnswer => 'Resposta correta';

  @override
  String get noAnswer => 'Sem resposta';

  @override
  String wordCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count palavras',
      one: '1 palavra',
    );
    return '$_temp0';
  }

  @override
  String wordTarget(int count, int words) {
    return '$count / $words palavras';
  }

  @override
  String get draftSaved => 'Rascunho salvo no celular';

  @override
  String get submitToCoach => 'Enviar para análise do Coach IA';

  @override
  String get emailTo => 'Para';

  @override
  String get emailSubject => 'Assunto';

  @override
  String get inYourEmail => 'No seu e-mail:';

  @override
  String get writeHere => 'Comece a escrever…';

  @override
  String get professorQuestion => 'Pergunta do professor';

  @override
  String get classmates => 'Colegas de turma';

  @override
  String get submitEmptyTitle => 'Enviar uma resposta curta?';

  @override
  String get submitEmptyBody =>
      'Sua resposta está abaixo do tamanho sugerido. Respostas curtas recebem notas menores.';

  @override
  String get repeatInstruction =>
      'Ouça cada frase e repita-a exatamente como ouviu.';

  @override
  String sentenceOf(int current, int total) {
    return 'Frase $current de $total';
  }

  @override
  String get listenNow => 'Ouça…';

  @override
  String get recordingTapToFinish => 'Gravando… Toque para terminar';

  @override
  String get sttReady => 'Reconhecimento de voz local pronto';

  @override
  String get sttUnavailable =>
      'O reconhecimento de voz não está disponível. Permita o acesso ao microfone e instale o pacote de voz off-line em inglês.';

  @override
  String get weHeard => 'Ouvimos';

  @override
  String get missingWords => 'Palavras que faltaram';

  @override
  String get nothingHeard => 'Nada foi reconhecido.';

  @override
  String get interviewInstruction =>
      'Responda a cada pergunta da forma mais completa possível. Você tem 45 segundos por pergunta.';

  @override
  String get getReady => 'Prepare-se…';

  @override
  String repeatScore(String score) {
    return 'Pontuação $score / 5';
  }

  @override
  String get modelAnswer => 'Resposta modelo';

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
    return 'Você subiu de nível: os próximos exercícios serão de nível $level.';
  }

  @override
  String levelDown(int level) {
    return 'Nível ajustado para $level para consolidar.';
  }

  @override
  String levelSame(int level) {
    return 'Nível $level mantido.';
  }

  @override
  String get reviewAnswers => 'Revise suas respostas';

  @override
  String get practiseAgain => 'Praticar de novo';

  @override
  String get allCorrect => 'Todas as respostas estão corretas.';

  @override
  String get feedbackTitle => 'Feedback do Coach IA';

  @override
  String get onDeviceBadge => 'Pacote de análise off-line';

  @override
  String get rulesBadge => 'Rubrica por regras';

  @override
  String taskScore(String score) {
    return 'Nota da tarefa $score / 5';
  }

  @override
  String get whatWentWell => 'O que você fez bem';

  @override
  String get priorityImprovements => 'Melhorias prioritárias';

  @override
  String get modelReformulation => 'Reformulação modelo';

  @override
  String get copy => 'Copiar';

  @override
  String get copied => 'Copiado';

  @override
  String get addToPlan => 'Adicionar ao meu programa';

  @override
  String get addedToPlan => 'Seu programa agora foca nessas prioridades.';

  @override
  String get feedbackLanguageNote =>
      'A resposta modelo continua em inglês, o idioma do exame.';

  @override
  String get coachTitle => 'Coach IA';

  @override
  String get coachIntro =>
      'Corrige seu Writing e seu Speaking com os critérios do TOEFL: pontos fortes, 2 ou 3 prioridades e uma resposta modelo.';

  @override
  String get modelReady => 'Baixado e pronto';

  @override
  String get modelNotInstalled => 'Não baixado';

  @override
  String modelDownloading(int percent) {
    return 'Baixando… $percent%';
  }

  @override
  String get modelErrorWifi =>
      'Conecte-se a uma rede Wi-Fi para baixar ou desative “Somente com Wi-Fi”.';

  @override
  String get modelErrorFailed =>
      'O download falhou. Verifique sua conexão e tente de novo.';

  @override
  String get modelErrorDevice =>
      'Este celular não consegue executar o pacote de análise off-line. A rubrica por regras vai corrigir suas respostas.';

  @override
  String get usingRules =>
      'Enquanto o pacote não estiver pronto, a rubrica por regras corrige suas respostas.';

  @override
  String get coachedTasks => 'Tarefas corrigidas';

  @override
  String get recurringBlockers => 'Seus pontos fracos recorrentes';

  @override
  String get noBlockers => 'Nenhum ponto fraco identificado ainda.';

  @override
  String get recentFeedback => 'Feedback recente';

  @override
  String get noFeedback =>
      'Envie uma tarefa de Writing ou Speaking para receber seu primeiro feedback.';

  @override
  String get downloadModel => 'Baixar o pacote';

  @override
  String get welcomeTitle => 'Descubra seu nível no TOEFL';

  @override
  String get welcomeBody =>
      'Faça o teste de nível uma vez: ele mede as quatro habilidades e monta um programa feito para você, até o dia da prova.';

  @override
  String get yourName => 'Seu primeiro nome';

  @override
  String get diagnosticCardBody =>
      'Reading, Listening, Writing e Speaking no formato TOEFL iBT 2026.';

  @override
  String partOf(int current, int total) {
    return 'Parte $current de $total';
  }

  @override
  String get diagnosticSaving => 'Calculando seu ponto de partida…';

  @override
  String get baselineTitle => 'Seu ponto de partida';

  @override
  String get diagnosticComplete => 'Teste de nível concluído';

  @override
  String get priorityBlocker => 'Ponto fraco prioritário';

  @override
  String get startingLevels =>
      'Os níveis iniciais da prática adaptativa foram definidos.';

  @override
  String get statsTitle => 'Progresso';

  @override
  String get scoreEvolution => 'Evolução da pontuação';

  @override
  String get last30Days => 'Últimos 30 dias';

  @override
  String get notEnoughData => 'Conclua algumas sessões para ver sua curva.';

  @override
  String get skillMastery => 'Domínio por habilidade';

  @override
  String get recentSessions => 'Sessões recentes';

  @override
  String get showMore => 'Ver mais';

  @override
  String get noSessions => 'Nenhuma sessão ainda.';

  @override
  String get today => 'Hoje';

  @override
  String get yesterday => 'Ontem';

  @override
  String targetBand(String band) {
    return 'Meta $band';
  }

  @override
  String chartSemantics(String band) {
    return 'Banda geral nos últimos 30 dias; a mais recente é $band';
  }

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get offlineCoach => 'Pacote de análise off-line';

  @override
  String get packStandardHint =>
      'O melhor feedback. Para celulares com 8 GB de RAM ou mais.';

  @override
  String get packCompactHint =>
      'Pacote mais leve para celulares com menos memória.';

  @override
  String modelSize(String size) {
    return '$size GB';
  }

  @override
  String get wifiOnly => 'Baixar somente com Wi-Fi';

  @override
  String get verifyModel => 'Verificar';

  @override
  String get removeModel => 'Remover';

  @override
  String get removeModelConfirm =>
      'Remover o pacote deste celular? Você pode baixá-lo de novo depois.';

  @override
  String get preferences => 'Preferências';

  @override
  String get language => 'Idioma';

  @override
  String get languageSystem => 'Sistema';

  @override
  String get displayName => 'Primeiro nome';

  @override
  String get reminderTime => 'Lembrete diário de estudo';

  @override
  String get explanationsInEnglish => 'Explicações em inglês';

  @override
  String get explanationsInEnglishHint =>
      'Mostra as dicas, as explicações e o feedback do coach em inglês em vez do idioma da interface. Os testes são sempre em inglês.';

  @override
  String get ruleFallback => 'Correção de reserva por regras';

  @override
  String get ruleFallbackHint =>
      'Corrige as respostas com a rubrica quando o modelo não está disponível.';

  @override
  String get about => 'Sobre';

  @override
  String versionLabel(String version) {
    return 'Versão $version';
  }

  @override
  String get trademark =>
      'TOEFL e TOEFL iBT são marcas registradas da ETS. O TOEFL MASTER é um aplicativo educacional independente, não endossado nem aprovado pela ETS.';

  @override
  String get estimateDisclaimer =>
      'As pontuações são estimativas pedagógicas, não pontuações oficiais do TOEFL.';

  @override
  String get retakeDiagnostic => 'Refazer o teste de nível';

  @override
  String get resetProgress => 'Redefinir o progresso';

  @override
  String get resetConfirm =>
      'Apagar todas as sessões, os níveis e seu programa?';

  @override
  String get resetAction => 'Redefinir';

  @override
  String moduleLabel(int module) {
    return 'Módulo $module';
  }

  @override
  String get adaptiveEasier => 'Adaptativo: mais fácil';

  @override
  String get adaptiveHarder => 'Adaptativo: mais difícil';

  @override
  String get adaptiveSame => 'Adaptativo: mesmo nível';

  @override
  String moduleComplete(int module) {
    return 'Módulo $module concluído';
  }

  @override
  String get module2Intro =>
      'O módulo 2 se adapta ao seu desempenho no módulo 1.';

  @override
  String get sectionComplete => 'Seção concluída';

  @override
  String sectionBand(String skill) {
    return 'Seção $skill';
  }

  @override
  String get showTable => 'Mostrar tabela de dados';

  @override
  String get showChart => 'Mostrar gráfico';

  @override
  String get progressHeader => 'Progresso';

  @override
  String get modelChoiceLabel => 'Versão do pacote';

  @override
  String get nameNotSet => 'Não definido';

  @override
  String get actionSave => 'Salvar';

  @override
  String get packStandard => 'Coach Mehdi';

  @override
  String get packCompact => 'Coach Aaron';

  @override
  String get loginTagline => 'Seu coach pessoal para o TOEFL iBT';

  @override
  String get loginTitle => 'Boas-vindas';

  @override
  String get loginBody =>
      'Entre com sua conta do Google para começar. Seu progresso e seu plano ficam seguros e acompanham você em todos os seus celulares.';

  @override
  String get loginBenefitSync =>
      'Progresso salvo e sincronizado entre seus celulares';

  @override
  String get loginBenefitPlan =>
      'Um programa sob medida, até o dia da sua prova';

  @override
  String get loginBenefitAlerts =>
      'Avisos assim que chegam novos exercícios e aulas';

  @override
  String get loginOffline =>
      'Sem conexão com a internet. Para entrar, é preciso internet; depois, o app também funciona off-line.';

  @override
  String get sessionExpired =>
      'Sua sessão expirou. Entre novamente: seu progresso neste celular foi mantido.';

  @override
  String get accountHeader => 'Conta e sincronização';

  @override
  String get signInGoogle => 'Continuar com o Google';

  @override
  String get signInDev => 'Developer sign-in';

  @override
  String signInFailed(String reason) {
    return 'Não foi possível entrar: $reason';
  }

  @override
  String get syncNow => 'Sincronizar agora';

  @override
  String syncLast(String time) {
    return 'Última sincronização: $time';
  }

  @override
  String get syncNever => 'Ainda não sincronizado';

  @override
  String get syncRunning => 'Sincronizando…';

  @override
  String get syncOffline =>
      'Off-line. Seu trabalho fica salvo neste celular e será sincronizado depois.';

  @override
  String get syncFailed =>
      'A sincronização falhou. Ela será tentada de novo automaticamente.';

  @override
  String get signOut => 'Sair';

  @override
  String signOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count resultados ainda não chegaram ao servidor. Se você sair agora, eles serão apagados deste celular.',
      one: '1 resultado ainda não chegou ao servidor. Se você sair agora, ele será apagado deste celular.',
    );
    return '$_temp0';
  }

  @override
  String get signOutAnyway => 'Sair mesmo assim';

  @override
  String get deleteAccount => 'Excluir minha conta';

  @override
  String get deleteAccountConfirm =>
      'Excluir sua conta e todo o seu progresso do nosso servidor? Não é possível desfazer.';

  @override
  String get deleteAccountFailed =>
      'Não foi possível excluir a conta. Verifique sua conexão e tente de novo.';

  @override
  String get resetNeedsNetwork =>
      'Conecte-se à internet para redefinir o progresso da sua conta.';

  @override
  String get notificationsTitle => 'Notificações';

  @override
  String get notificationsEmpty =>
      'Nenhuma notificação ainda. Novas aulas e exercícios vão aparecer aqui.';

  @override
  String notificationsSemantics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notificações, $count não lidas',
      one: 'Notificações, 1 não lida',
      zero: 'Notificações',
    );
    return '$_temp0';
  }

  @override
  String get bannerOpen => 'Abrir';

  @override
  String get newContentTitle => 'Novo conteúdo disponível';

  @override
  String newContentBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count novos itens estão prontos.',
      one: '1 novo item está pronto.',
    );
    return '$_temp0';
  }

  @override
  String get coursesTitle => 'Aulas';

  @override
  String get coursesEmpty =>
      'Nenhuma aula ainda. Elas são baixadas automaticamente quando você está on-line.';

  @override
  String get coursesEntry => 'Aulas e métodos';

  @override
  String coursesEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aulas, disponíveis off-line',
      one: '1 aula, disponível off-line',
      zero: 'Baixadas quando você está on-line',
    );
    return '$_temp0';
  }

  @override
  String get fbClearPositionTitle => 'Posição clara';

  @override
  String get fbClearPositionBody =>
      'Você deixa sua posição clara logo no início, então sua contribuição é fácil de acompanhar.';

  @override
  String get fbJoinDiscussionTitle => 'Você participa da discussão';

  @override
  String get fbJoinDiscussionBody =>
      'Citar a postagem de um colega mostra que você está participando de uma conversa de verdade.';

  @override
  String get fbConcreteSupportTitle => 'Apoio concreto';

  @override
  String get fbConcreteSupportBody =>
      'Seu exemplo ou detalhe torna o argumento convincente.';

  @override
  String get fbEveryPointCoveredTitle => 'Todos os pontos cobertos';

  @override
  String get fbEveryPointCoveredBody =>
      'Seu e-mail atende a cada coisa que a tarefa pede.';

  @override
  String get fbPoliteRequestsTitle => 'Pedidos educados';

  @override
  String get fbPoliteRequestsBody =>
      'Expressões como “Could you…” mantêm o tom adequado para quem lê.';

  @override
  String get fbLinkedIdeasTitle => 'Ideias conectadas';

  @override
  String get fbLinkedIdeasBody =>
      'Você usa várias transições diferentes para ligar suas frases.';

  @override
  String get fbWellDevelopedTitle => 'Bem desenvolvido';

  @override
  String fbWellDevelopedBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words palavras',
      one: '1 palavra',
    );
    return 'Com $_temp0, você passa do mínimo desta tarefa.';
  }

  @override
  String get fbCompletedTaskTitle => 'Você concluiu a tarefa';

  @override
  String get fbCompletedTaskBody =>
      'Escrever uma resposta completa com pouco tempo é o primeiro passo; agora vamos deixá-la mais forte.';

  @override
  String get fbCoverBulletsTitle => 'Cubra cada tópico';

  @override
  String get fbCoverBulletsBody =>
      'Os avaliadores verificam se o e-mail faz as três coisas pedidas. Dedique pelo menos uma frase a cada uma.';

  @override
  String get fbOpenGreetingTitle => 'Comece com uma saudação';

  @override
  String get fbOpenGreetingBody =>
      'Comece com “Dear…” ou “Hi…” seguido do nome ou do cargo de quem vai ler.';

  @override
  String get fbCloseEmailTitle => 'Encerre bem o e-mail';

  @override
  String get fbCloseEmailBody =>
      'Termine com uma linha como “Thank you for your help. Best regards,” e seu nome.';

  @override
  String get fbOpinionFirstTitle => 'Dê sua opinião primeiro';

  @override
  String get fbOpinionFirstBody =>
      'Comece com uma frase que responda à pergunta do professor, por exemplo “I believe…”.';

  @override
  String get fbAddExampleTitle => 'Acrescente um exemplo concreto';

  @override
  String get fbAddExampleBody =>
      'Sustente seu motivo principal com um caso concreto introduzido por “For example”.';

  @override
  String get fbRespondClassmateTitle => 'Responda a um colega';

  @override
  String fbRespondClassmateBody(String name) {
    return 'Mencione a ideia de $name e depois concorde ou explique por que você vê de outro jeito.';
  }

  @override
  String get fbDevelopAnswerTitle => 'Desenvolva sua resposta';

  @override
  String fbDevelopAnswerBody(int words) {
    String _temp0 = intl.Intl.pluralLogic(
      words,
      locale: localeName,
      other: '$words palavras',
      one: '1 palavra',
    );
    return 'Procure chegar a pelo menos $_temp0: acrescente um motivo e explique por que ele importa.';
  }

  @override
  String get fbVaryTransitionsTitle => 'Varie suas transições';

  @override
  String fbVaryTransitionsBody(String word) {
    return 'Você repete “$word”. Alterne com “In addition”, “Consequently” ou “As a result”.';
  }

  @override
  String get fbCapitalizationTitle => 'Confira as maiúsculas';

  @override
  String get fbCapitalizationBody =>
      'Comece cada frase com letra maiúscula e sempre escreva “I” em maiúscula.';

  @override
  String get fbBroadenVocabularyTitle => 'Amplie seu vocabulário';

  @override
  String get fbBroadenVocabularyBody =>
      'Várias palavras se repetem com frequência. Use sinônimos para mostrar variedade.';

  @override
  String get fbConversationalPaceTitle => 'Ritmo de conversa';

  @override
  String fbConversationalPaceBody(int wpm) {
    String _temp0 = intl.Intl.pluralLogic(
      wpm,
      locale: localeName,
      other: '$wpm palavras',
      one: '1 palavra',
    );
    return 'Cerca de $_temp0 por minuto: natural e fácil de acompanhar.';
  }

  @override
  String get fbPersonalExamplesTitle => 'Exemplos pessoais';

  @override
  String get fbPersonalExamplesBody =>
      'Você apoia suas respostas na sua própria experiência, como a entrevista pede.';

  @override
  String get fbClearOpinionsTitle => 'Opiniões claras';

  @override
  String get fbClearOpinionsBody =>
      'Quando pedem sua opinião, você a dá diretamente antes de explicar.';

  @override
  String get fbFewHesitationsTitle => 'Poucas hesitações';

  @override
  String get fbFewHesitationsBody =>
      'Vícios como “um” são raros e não atrapalham o sentido.';

  @override
  String get fbAnsweredEveryTitle => 'Você respondeu a todas as perguntas';

  @override
  String get fbAnsweredEveryBody =>
      'Manter a conversa com pouco tempo é a habilidade principal. Continue praticando em voz alta todos os dias.';

  @override
  String get fbUseFullTimeTitle => 'Use os 45 segundos';

  @override
  String fbUseFullTimeBody(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds segundos',
      one: '1 segundo',
    );
    return 'Você falou cerca de $_temp0 por pergunta. Acrescente um motivo e um exemplo a cada resposta.';
  }

  @override
  String get fbBuildFluencyTitle => 'Ganhe fluência';

  @override
  String get fbBuildFluencyBody =>
      'Seu ritmo foi lento. Ensaie aberturas como “The main reason is…” até elas saírem naturalmente.';

  @override
  String get fbReduceFillersTitle => 'Reduza os vícios de linguagem';

  @override
  String fbReduceFillersBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vícios de linguagem',
      one: '1 vício de linguagem',
    );
    return 'Contamos $_temp0. Uma pausa curta em silêncio soa mais confiante do que “um”.';
  }

  @override
  String get fbGiveExamplesTitle => 'Dê exemplos';

  @override
  String get fbGiveExamplesBody =>
      'As primeiras perguntas tratam da sua experiência: descreva um momento específico em cada uma.';

  @override
  String get fbLinkIdeasTitle => 'Ligue suas ideias';

  @override
  String get fbLinkIdeasBody =>
      'Use conectivos como “because”, “for example” e “on the other hand” entre as frases.';

  @override
  String get fbFirstAttemptTitle => 'Uma primeira tentativa';

  @override
  String get fbFirstAttemptBody =>
      'Desta vez quase não havia o que avaliar. Tente de novo e escreva ou fale o máximo que puder.';

  @override
  String get fbFullAnswerTitle => 'Dê uma resposta completa';

  @override
  String get fbFullAnswerBody =>
      'Uma resposta em branco ou muito curta recebe 0. Comece com uma frase que responda à pergunta.';

  @override
  String get fbUseModelTitle => 'Use a resposta modelo';

  @override
  String get fbUseModelBody =>
      'Leia em voz alta a reformulação abaixo e depois faça a tarefa de novo com suas próprias palavras.';

  @override
  String get fbVaryStructureTitle => 'Varie a estrutura das frases';

  @override
  String get fbVaryStructureBody =>
      'Misture frases curtas com outras mais longas que usem “although”, “which” ou “because”.';

  @override
  String get fbPreciseWordsTitle => 'Use palavras mais precisas';

  @override
  String get fbPreciseWordsBody =>
      'Substitua palavras genéricas como “good” ou “things” por um vocabulário preciso.';

  @override
  String get criterionElaboration => 'Desenvolvimento';

  @override
  String get criterionLanguageRange => 'Variedade linguística';

  @override
  String get criterionAccuracy => 'Precisão';

  @override
  String get criterionSocialConventions => 'Convenções sociais';

  @override
  String get criterionPaceFluency => 'Ritmo e fluência';

  @override
  String get analysisTitle => 'Análise da resposta';

  @override
  String get analysisStepPrepare => 'Preparando sua resposta';

  @override
  String get analysisStepSend => 'Enviando sua resposta';

  @override
  String get analysisStepAnalyse => 'Verificando gramática e estrutura';

  @override
  String get analysisStepAnalyseDevice =>
      'Verificando gramática e estrutura neste celular';

  @override
  String get analysisStepPlan => 'Atualizando seu programa';

  @override
  String get analysisStepSave => 'Salvando seu resultado';

  @override
  String analysisQueued(int ahead) {
    String _temp0 = intl.Intl.pluralLogic(
      ahead,
      locale: localeName,
      other: 'Há $ahead respostas antes da sua.',
      one: 'Há 1 resposta antes da sua.',
      zero: 'Sua resposta é a próxima.',
    );
    return '$_temp0';
  }

  @override
  String get analysisWaitingNetwork =>
      'Sem conexão. A análise começa assim que você voltar a ficar on-line.';

  @override
  String get analysisFailedBody =>
      'Não foi possível concluir a análise. Tente de novo ou use a estimativa instantânea.';

  @override
  String get analysisCancelled =>
      'Análise cancelada. Esta resposta não foi salva.';

  @override
  String get analysisReadyTitle => 'Seu feedback está pronto';

  @override
  String analysisReadyBody(String task) {
    return '$task: veja sua pontuação e suas correções.';
  }

  @override
  String get analysisCancelTitle => 'Cancelar esta análise?';

  @override
  String get analysisCancelBody =>
      'Esta resposta não será avaliada nem salva no seu histórico.';

  @override
  String get analysisKeep => 'Continuar a análise';

  @override
  String get analysisCancel => 'Cancelar análise';

  @override
  String get analysisUseEstimate => 'Usar a estimativa instantânea';

  @override
  String get analysisOpenFeedback => 'Ver o feedback';

  @override
  String get analysisBackground => 'Continuar em segundo plano';

  @override
  String get analysisLimitReached =>
      'Você já usou as análises de hoje no servidor. Por isso, esta resposta é avaliada neste celular.';

  @override
  String get analysisBackgroundHint =>
      'Você pode sair desta tela e continuar praticando. Avisaremos assim que seu feedback estiver pronto.';

  @override
  String get analysisNotFound => 'Esta análise não está mais disponível.';

  @override
  String get analysisStripWaiting => 'Análise aguardando conexão';

  @override
  String get analysingShort => 'Analisando…';

  @override
  String analysingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Analisando $count respostas',
      one: 'Analisando sua resposta',
    );
    return '$_temp0';
  }

  @override
  String percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get diagnosticPendingBody =>
      'Sua estimativa geral aparece quando suas respostas de Writing e Speaking forem analisadas. Você pode sair desta tela: avisaremos você.';

  @override
  String get sectionPendingBody =>
      'A pontuação da seção aparece quando suas respostas forem analisadas. Você pode sair desta tela: avisaremos você.';

  @override
  String get engineBadge => 'Mecanismo de análise pedagógica';

  @override
  String get engineNote =>
      'Suas respostas de Writing e as transcrições das suas respostas de Speaking são enviadas ao nosso servidor, onde o mecanismo de análise pedagógica as avalia. Sua voz nunca é enviada. Sem conexão, o pacote de análise off-line assume, se estiver baixado; caso contrário, a análise espera você voltar a ficar on-line.';

  @override
  String get signingIn => 'Entrando…';

  @override
  String get micStarting => 'Ativando o microfone…';

  @override
  String get sessionTitle => 'Sessão de hoje';

  @override
  String sessionStart(String duration) {
    return 'Começar sessão de $duration';
  }

  @override
  String get sessionAgain => 'Outra sessão';

  @override
  String get sessionSheetTitle => 'Quanto tempo você tem?';

  @override
  String get sessionSheetHint =>
      'A sessão se adapta ao seu tempo. Sua escolha fica salva para a próxima vez.';

  @override
  String get sessionFlash => 'Relâmpago';

  @override
  String get sessionStandard => 'Padrão';

  @override
  String get sessionFull => 'Completa';

  @override
  String get sessionFlashHint => '2 ou 3 exercícios curtos no seu ponto fraco';

  @override
  String get sessionStandardHint =>
      'Um módulo completo da habilidade do dia e uma revisão rápida';

  @override
  String get sessionFullHint =>
      'Módulos cronometrados como no dia da prova, com uma tarefa de Writing ou Speaking';

  @override
  String sessionLength(int count, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count exercícios',
      one: '1 exercício',
    );
    return '$_temp0 • cerca de $minutes min';
  }

  @override
  String sessionFromPlan(int day, String skill) {
    return 'Montada a partir do dia $day do seu plano: $skill';
  }

  @override
  String get sessionDoneTitle => 'Sessão concluída';

  @override
  String get sessionXpPending =>
      'Os XP das suas respostas de Writing e Speaking entram quando a correção estiver pronta.';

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
      other: 'Prova em $days dias',
      one: 'Prova amanhã',
      zero: 'Prova hoje',
    );
    return '$_temp0';
  }

  @override
  String get intensiveMode => 'Modo intensivo';

  @override
  String get intensiveNote =>
      'Modo intensivo: todos os exercícios são cronometrados, como no dia da prova.';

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
    return 'Nível $level';
  }

  @override
  String xpToNext(int xp, int level) {
    return '$xp XP para o nível $level';
  }

  @override
  String xpToTier(int xp, String tier) {
    return '$xp XP para $tier';
  }

  @override
  String get goalTitle => 'Meta do dia';

  @override
  String get goalReached => 'Meta do dia alcançada';

  @override
  String goalProgress(int xp, int goal) {
    return '$xp / $goal XP hoje';
  }

  @override
  String get tierFoundations => 'Fundamentos';

  @override
  String get tierIntermediate => 'Intermediário';

  @override
  String get tierAdvanced => 'Avançado';

  @override
  String get tierExpert => 'Especialista';

  @override
  String get tierMastery => 'Maestria';

  @override
  String tierSemantics(String tier, int index) {
    return '$tier, patamar de domínio $index de 5';
  }

  @override
  String get badgeFirstSteps => 'Primeiros passos';

  @override
  String get badgeFirstStepsHint => 'Conclua seu primeiro exercício.';

  @override
  String get badgeDiagnostic => 'Ponto de partida';

  @override
  String get badgeDiagnosticHint => 'Faça o teste de nível.';

  @override
  String get badgeAllSkills => 'Versatilidade';

  @override
  String get badgeAllSkillsHint =>
      'Pratique pelo menos uma vez cada uma das quatro habilidades.';

  @override
  String badgeStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sequência de $count dias',
      one: 'Sequência de 1 dia',
    );
    return '$_temp0';
  }

  @override
  String badgeStreakHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Estude $count dias seguidos. Um dia de descanso por semana não quebra a sequência.',
      one: 'Estude 1 dia seguido. Um dia de descanso por semana não quebra a sequência.',
    );
    return '$_temp0';
  }

  @override
  String get badgeFlawless => 'Sem erros';

  @override
  String get badgeFlawlessHint =>
      'Faça todos os pontos em um exercício de 5 pontos ou mais.';

  @override
  String get badgeCoached => '10 correções do coach';

  @override
  String get badgeCoachedHint =>
      'Envie 10 respostas de Writing ou Speaking para receber correção.';

  @override
  String badgeXp(int xp) {
    return '$xp XP';
  }

  @override
  String badgeXpHint(int xp) {
    return 'Ganhe $xp XP no total.';
  }

  @override
  String get badgeAdvanced => 'Patamar Avançado';

  @override
  String get badgeAdvancedHint =>
      'Alcance o patamar Avançado em uma habilidade.';

  @override
  String get badgeMastery => 'Maestria total';

  @override
  String get badgeMasteryHint =>
      'Alcance o patamar Maestria em uma habilidade.';

  @override
  String badgeBand(String band) {
    return 'Banda $band';
  }

  @override
  String badgeBandHint(String band) {
    return 'Alcance uma estimativa geral de $band.';
  }

  @override
  String get badgeGoal => 'Semana constante';

  @override
  String get badgeGoalHint => 'Alcance a meta do dia em 7 dias diferentes.';

  @override
  String get badgeEarned => 'Conquistada';

  @override
  String get badgeLocked => 'Ainda não conquistada';

  @override
  String get badgesTitle => 'Conquistas';

  @override
  String badgesCount(int count, int total) {
    return '$count de $total';
  }

  @override
  String rewardLevelTitle(int level) {
    return 'Nível $level alcançado';
  }

  @override
  String get rewardLevelBody =>
      'A constância compensa. Exercícios mais difíceis rendem mais XP.';

  @override
  String rewardTierTitle(String tier) {
    return 'Patamar $tier alcançado';
  }

  @override
  String rewardTierBody(String skill) {
    return '$skill: você subiu um patamar de domínio.';
  }

  @override
  String rewardGoalBody(int xp) {
    return '$xp XP hoje. Volte amanhã para manter sua sequência.';
  }

  @override
  String get rewardAlso => 'Você também conquistou';

  @override
  String get studyHeader => 'Estudos';

  @override
  String get examDate => 'Data da prova';

  @override
  String get sessionLengthSetting => 'Duração habitual da sessão';

  @override
  String reminderHint(String time) {
    return 'Uma notificação às $time nos dias em que você ainda não estudou.';
  }

  @override
  String get reminderAt => 'Horário do lembrete';

  @override
  String get soundHeader => 'Som';

  @override
  String get soundEffects => 'Efeitos sonoros';

  @override
  String get soundEffectsHint =>
      'Sons discretos para respostas certas, módulos concluídos e novos níveis.';

  @override
  String get studyMusic => 'Música para concentração';

  @override
  String get studyMusicHint =>
      'Música lo-fi leve durante os exercícios. Ela pausa nos áudios de Listening e enquanto você fala.';

  @override
  String get reminderChannel => 'Lembretes de estudo';

  @override
  String get reminderChannelHint =>
      'Um lembrete por dia, no horário que você escolheu.';

  @override
  String get reminderTitle => 'Sua sessão de TOEFL está pronta';

  @override
  String reminderBody(String duration) {
    return 'Uma sessão de $duration hoje e você continua avançando.';
  }

  @override
  String reminderBodyStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mantenha sua sequência de $count dias: uma sessão curta basta.',
      one: 'Mantenha sua sequência de 1 dia: uma sessão curta basta.',
    );
    return '$_temp0';
  }

  @override
  String reminderBodyExam(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Prova em $days dias: sua sessão de hoje está pronta.',
      one: 'Prova amanhã: sua sessão de hoje está pronta.',
      zero: 'Dia da prova: uma revisão leve basta. Boa sorte!',
    );
    return '$_temp0';
  }

  @override
  String get welcomeBackTitle => 'Olá de novo';

  @override
  String get diagnosticResumeBody =>
      'Seu teste de nível está pausado. Suas respostas foram salvas: continue de onde parou.';

  @override
  String diagnosticProgress(int done, int total) {
    return 'Exercícios feitos: $done / $total';
  }

  @override
  String get diagnosticResume => 'Retomar o teste';

  @override
  String get levelTestTitle => 'Teste de nível';

  @override
  String get levelTestStart => 'Começar o teste';

  @override
  String minutesAbout(int minutes) {
    return 'Cerca de $minutes min';
  }

  @override
  String get welcomeWhyLevel => 'Seu nível em cada uma das quatro habilidades';

  @override
  String get welcomeWhyProgram =>
      'Um programa montado em torno da data da sua prova';

  @override
  String get welcomeWhyUnique =>
      'Um teste sorteado só para você: nenhum é igual ao outro';

  @override
  String get diagnosticPauseTitle => 'Pausar o teste?';

  @override
  String get diagnosticPauseBody =>
      'Suas respostas foram salvas. Você vai continuar neste exercício, com as mesmas perguntas.';

  @override
  String get diagnosticPauseStay => 'Continuar';

  @override
  String get diagnosticPauseLeave => 'Pausar';

  @override
  String get buildMyProgram => 'Montar meu programa';

  @override
  String get programFollowsAnalyses =>
      'Suas respostas de Writing e Speaking ainda estão sendo analisadas. Seu programa vai considerá-las assim que estiverem prontas.';

  @override
  String get goalDateTitle => 'Quando é a sua prova?';

  @override
  String get goalDateBody =>
      'Seu programa faz a contagem regressiva até esse dia: primeiro o método, depois simulados completos nas últimas semanas.';

  @override
  String get goalDatePick => 'Escolher a data';

  @override
  String goalInMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Em $months meses',
      one: 'Em 1 mês',
    );
    return '$_temp0';
  }

  @override
  String get goalNoDate => 'Ainda sem data';

  @override
  String get goalNoDateHint =>
      'Seu programa avança semana a semana. Adicione a data quando fizer a inscrição.';

  @override
  String get goalTargetTitle => 'Que pontuação você quer alcançar?';

  @override
  String get goalTargetBody =>
      'Veja o que sua universidade ou empresa exige e escolha essa banda.';

  @override
  String goalTargetEquivalent(String total, String cefr) {
    return 'Aprox. $total / 120 • QECR $cefr';
  }

  @override
  String goalTargetToday(String band) {
    return 'Seu nível hoje: $band';
  }

  @override
  String get goalTimeTitle => 'Quanto tempo por dia?';

  @override
  String get goalTimeBody =>
      'Escolha o que você consegue manter todos os dias. Dá para mudar antes de cada sessão.';

  @override
  String get programCreate => 'Criar meu programa';

  @override
  String get programUpdate => 'Atualizar meu programa';

  @override
  String get programBuildingResults => 'Lendo seus resultados…';

  @override
  String get programBuildingWeeks => 'Organizando suas semanas…';

  @override
  String get programBuildingReady => 'Seu programa está pronto';

  @override
  String get programTitle => 'Meu programa';

  @override
  String get programEdit => 'Mudar meu objetivo';

  @override
  String get programThisWeek => 'Esta semana';

  @override
  String programWeekOf(int week, int total) {
    return 'Semana $week de $total';
  }

  @override
  String programFocus(String skill) {
    return 'Foco da semana: $skill';
  }

  @override
  String get programUpcoming => 'Próximas semanas';

  @override
  String get programCountdown => 'Dias até a sua prova';

  @override
  String programExamOn(String date) {
    return 'Prova em $date';
  }

  @override
  String get programOpenTitle => 'Seu programa, semana a semana';

  @override
  String get programOpenBody =>
      'Adicione a data da prova e o programa fará a contagem regressiva.';

  @override
  String get programTodayBand => 'Hoje';

  @override
  String get programGoalBand => 'Objetivo';

  @override
  String programPace(String time) {
    return '$time por dia. Cada sessão segue o plano do dia.';
  }

  @override
  String get programAmbitious =>
      'Seu objetivo é ambicioso para o tempo que resta. Mantenha um ritmo constante ou, se puder, adie a data da prova.';

  @override
  String get programReached =>
      'Você já está no nível que quer. O programa mantém esse nível e cria uma margem de segurança.';

  @override
  String get phaseFoundations => 'Bases';

  @override
  String get phaseStrengthening => 'Reforço';

  @override
  String get phaseSimulation => 'Simulados';

  @override
  String get phaseFinalStretch => 'Reta final';

  @override
  String get phaseFoundationsHint =>
      'Exercícios guiados e curtos nas suas habilidades mais fracas, para aprender o método.';

  @override
  String get phaseStrengtheningHint =>
      'Exercícios mais longos e seções cronometradas, com revisão dos seus erros.';

  @override
  String get phaseSimulationHint =>
      'Condições de prova: seções cronometradas e um simulado completo por semana.';

  @override
  String get phaseFinalStretchHint =>
      'Prática leve e regular para chegar com energia e confiança.';

  @override
  String get homeWeekDone => 'Plano da semana concluído';

  @override
  String get myGoal => 'Meu objetivo';
}
