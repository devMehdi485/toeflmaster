import 'package:material_ui/material_ui.dart';

import '../data/settings_repository.dart';
import '../domain/models.dart';
import '../domain/revision_plan.dart';
import '../l10n/app_localizations.dart';

extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Names shown for the offline analysis packs.
extension PackLabel on CoachModel {
  String label(AppLocalizations l) => switch (this) {
    CoachModel.standard => l.packStandard,
    CoachModel.compact => l.packCompact,
  };

  String hint(AppLocalizations l) => switch (this) {
    CoachModel.standard => l.packStandardHint,
    CoachModel.compact => l.packCompactHint,
  };
}

extension SkillLabel on Skill {
  String label(AppLocalizations l) => switch (this) {
    Skill.reading => l.skillReading,
    Skill.listening => l.skillListening,
    Skill.writing => l.skillWriting,
    Skill.speaking => l.skillSpeaking,
  };

  IconData get icon => switch (this) {
    Skill.reading => Icons.menu_book_outlined,
    Skill.listening => Icons.headphones_outlined,
    Skill.writing => Icons.edit_note_outlined,
    Skill.speaking => Icons.mic_none_outlined,
  };

  /// Official section length in minutes (2026 format).
  int get sectionMinutes => switch (this) {
    Skill.reading => 30,
    Skill.listening => 29,
    Skill.writing => 23,
    Skill.speaking => 8,
  };
}

extension TaskTypeLabel on TaskType {
  /// The official task name, kept in English in both languages because it
  /// is what the learner sees on test day.
  String get officialName => switch (this) {
    TaskType.completeTheWords => 'Complete the Words',
    TaskType.readDailyLife => 'Read in Daily Life',
    TaskType.readAcademicPassage => 'Read an Academic Passage',
    TaskType.listenChooseResponse => 'Listen and Choose a Response',
    TaskType.listenConversation => 'Listen to a Conversation',
    TaskType.listenAnnouncement => 'Listen to an Announcement',
    TaskType.listenAcademicTalk => 'Listen to an Academic Talk',
    TaskType.buildSentence => 'Build a Sentence',
    TaskType.writeEmail => 'Write an Email',
    TaskType.academicDiscussion => 'Write for an Academic Discussion',
    TaskType.listenAndRepeat => 'Listen and Repeat',
    TaskType.takeInterview => 'Take an Interview',
  };

  String description(AppLocalizations l) => switch (this) {
    TaskType.completeTheWords => l.taskDescCompleteTheWords,
    TaskType.readDailyLife => l.taskDescReadDailyLife,
    TaskType.readAcademicPassage => l.taskDescReadAcademicPassage,
    TaskType.listenChooseResponse => l.taskDescListenChooseResponse,
    TaskType.listenConversation => l.taskDescListenConversation,
    TaskType.listenAnnouncement => l.taskDescListenAnnouncement,
    TaskType.listenAcademicTalk => l.taskDescListenAcademicTalk,
    TaskType.buildSentence => l.taskDescBuildSentence,
    TaskType.writeEmail => l.taskDescWriteEmail,
    TaskType.academicDiscussion => l.taskDescAcademicDiscussion,
    TaskType.listenAndRepeat => l.taskDescListenAndRepeat,
    TaskType.takeInterview => l.taskDescTakeInterview,
  };
}

extension BlockerLabel on Blocker {
  String label(AppLocalizations l) => switch (this) {
    Blocker.timeManagement => l.blockerTimeManagement,
    Blocker.fluency => l.blockerFluency,
    Blocker.argumentation => l.blockerArgumentation,
    Blocker.organization => l.blockerOrganization,
    Blocker.vocabulary => l.blockerVocabulary,
    Blocker.grammar => l.blockerGrammar,
    Blocker.detailComprehension => l.blockerDetailComprehension,
    Blocker.inference => l.blockerInference,
    Blocker.socialConventions => l.blockerSocialConventions,
    Blocker.intelligibility => l.blockerIntelligibility,
  };

  String tip(AppLocalizations l) => switch (this) {
    Blocker.timeManagement => l.blockerTipTimeManagement,
    Blocker.fluency => l.blockerTipFluency,
    Blocker.argumentation => l.blockerTipArgumentation,
    Blocker.organization => l.blockerTipOrganization,
    Blocker.vocabulary => l.blockerTipVocabulary,
    Blocker.grammar => l.blockerTipGrammar,
    Blocker.detailComprehension => l.blockerTipDetailComprehension,
    Blocker.inference => l.blockerTipInference,
    Blocker.socialConventions => l.blockerTipSocialConventions,
    Blocker.intelligibility => l.blockerTipIntelligibility,
  };
}

String focusLabel(AppLocalizations l, String focus) => switch (focus) {
  RevisionFocus.targetedDrill => l.focusTargetedDrill,
  RevisionFocus.guidedPractice => l.focusGuidedPractice,
  RevisionFocus.coachTask => l.focusCoachTask,
  RevisionFocus.timedSection => l.focusTimedSection,
  _ => l.focusReview,
};

/// "4.5" in English, "4,5" in French.
String bandText(BuildContext context, double band) {
  final s = band.toStringAsFixed(1);
  return Localizations.localeOf(context).languageCode == 'fr'
      ? s.replaceAll('.', ',')
      : s;
}

String clock(int seconds) {
  final s = seconds < 0 ? 0 : seconds;
  return '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';
}
