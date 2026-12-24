import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/models.dart';
import '../l10n/app_localizations.dart';
import '../state/providers.dart';

/// The strings coach feedback is shown with: English when the learner
/// chose explanations in English, else the interface language.
AppLocalizations feedbackL10n(BuildContext context) =>
    ProviderScope.containerOf(
      context,
      listen: false,
    ).read(settingsProvider).explanationsInEnglish
    ? lookupAppLocalizations(const Locale('en'))
    : AppLocalizations.of(context);

// Generated from the fb*Title / fb*Body keys of app_en.arb; add a case here
// when the rubric coach gets a new feedback point.

/// Feedback in the learner's language. Points from the analysis engine
/// (no code) are already written in that language.
extension FeedbackPointText on FeedbackPoint {
  String titleIn(AppLocalizations l) => switch (code) {
    'clearPosition' => l.fbClearPositionTitle,
    'joinDiscussion' => l.fbJoinDiscussionTitle,
    'concreteSupport' => l.fbConcreteSupportTitle,
    'everyPointCovered' => l.fbEveryPointCoveredTitle,
    'politeRequests' => l.fbPoliteRequestsTitle,
    'linkedIdeas' => l.fbLinkedIdeasTitle,
    'wellDeveloped' => l.fbWellDevelopedTitle,
    'completedTask' => l.fbCompletedTaskTitle,
    'coverBullets' => l.fbCoverBulletsTitle,
    'openGreeting' => l.fbOpenGreetingTitle,
    'closeEmail' => l.fbCloseEmailTitle,
    'opinionFirst' => l.fbOpinionFirstTitle,
    'addExample' => l.fbAddExampleTitle,
    'respondClassmate' => l.fbRespondClassmateTitle,
    'developAnswer' => l.fbDevelopAnswerTitle,
    'varyTransitions' => l.fbVaryTransitionsTitle,
    'capitalization' => l.fbCapitalizationTitle,
    'broadenVocabulary' => l.fbBroadenVocabularyTitle,
    'conversationalPace' => l.fbConversationalPaceTitle,
    'personalExamples' => l.fbPersonalExamplesTitle,
    'clearOpinions' => l.fbClearOpinionsTitle,
    'fewHesitations' => l.fbFewHesitationsTitle,
    'answeredEvery' => l.fbAnsweredEveryTitle,
    'useFullTime' => l.fbUseFullTimeTitle,
    'buildFluency' => l.fbBuildFluencyTitle,
    'reduceFillers' => l.fbReduceFillersTitle,
    'giveExamples' => l.fbGiveExamplesTitle,
    'linkIdeas' => l.fbLinkIdeasTitle,
    'firstAttempt' => l.fbFirstAttemptTitle,
    'fullAnswer' => l.fbFullAnswerTitle,
    'useModel' => l.fbUseModelTitle,
    'varyStructure' => l.fbVaryStructureTitle,
    'preciseWords' => l.fbPreciseWordsTitle,
    _ => title,
  };

  String detailIn(AppLocalizations l) => switch (code) {
    'clearPosition' => l.fbClearPositionBody,
    'joinDiscussion' => l.fbJoinDiscussionBody,
    'concreteSupport' => l.fbConcreteSupportBody,
    'everyPointCovered' => l.fbEveryPointCoveredBody,
    'politeRequests' => l.fbPoliteRequestsBody,
    'linkedIdeas' => l.fbLinkedIdeasBody,
    'wellDeveloped' => l.fbWellDevelopedBody(args['words']! as int),
    'completedTask' => l.fbCompletedTaskBody,
    'coverBullets' => l.fbCoverBulletsBody,
    'openGreeting' => l.fbOpenGreetingBody,
    'closeEmail' => l.fbCloseEmailBody,
    'opinionFirst' => l.fbOpinionFirstBody,
    'addExample' => l.fbAddExampleBody,
    'respondClassmate' => l.fbRespondClassmateBody(args['name']! as String),
    'developAnswer' => l.fbDevelopAnswerBody(args['words']! as int),
    'varyTransitions' => l.fbVaryTransitionsBody(args['word']! as String),
    'capitalization' => l.fbCapitalizationBody,
    'broadenVocabulary' => l.fbBroadenVocabularyBody,
    'conversationalPace' => l.fbConversationalPaceBody(args['wpm']! as int),
    'personalExamples' => l.fbPersonalExamplesBody,
    'clearOpinions' => l.fbClearOpinionsBody,
    'fewHesitations' => l.fbFewHesitationsBody,
    'answeredEvery' => l.fbAnsweredEveryBody,
    'useFullTime' => l.fbUseFullTimeBody(args['seconds']! as int),
    'buildFluency' => l.fbBuildFluencyBody,
    'reduceFillers' => l.fbReduceFillersBody(args['count']! as int),
    'giveExamples' => l.fbGiveExamplesBody,
    'linkIdeas' => l.fbLinkIdeasBody,
    'firstAttempt' => l.fbFirstAttemptBody,
    'fullAnswer' => l.fbFullAnswerBody,
    'useModel' => l.fbUseModelBody,
    'varyStructure' => l.fbVaryStructureBody,
    'preciseWords' => l.fbPreciseWordsBody,
    _ => detail,
  };
}

/// Scoring criteria from the rubric coach (English names, stable) in the
/// learner's language; other names, from the analysis engine, as written.
String criterionIn(AppLocalizations l, String criterion) =>
    switch (criterion.toLowerCase()) {
      'elaboration' => l.criterionElaboration,
      'language range' => l.criterionLanguageRange,
      'accuracy' => l.criterionAccuracy,
      'social conventions' => l.criterionSocialConventions,
      'pace & fluency' || 'pace and fluency' => l.criterionPaceFluency,
      _ => criterion,
    };
