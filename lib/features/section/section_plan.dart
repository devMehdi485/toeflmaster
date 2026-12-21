import '../../domain/models.dart';
import '../../ui/labels.dart';

/// The tasks of a timed section. Reading and Listening run in two modules:
/// Module 2 is easier or harder depending on Module 1, as in the 2026 test.
class SectionPlan {
  const SectionPlan({
    required this.skill,
    required this.module1,
    this.module2 = const [],
  });

  final Skill skill;
  final List<TaskType> module1;
  final List<TaskType> module2;

  bool get adaptive => module2.isNotEmpty;
  int get taskCount => module1.length + module2.length;
  int get minutes => skill.sectionMinutes;

  static SectionPlan forSkill(Skill skill) => switch (skill) {
    Skill.reading => const SectionPlan(
      skill: Skill.reading,
      module1: [
        TaskType.completeTheWords,
        TaskType.readDailyLife,
        TaskType.readAcademicPassage,
      ],
      module2: [
        TaskType.completeTheWords,
        TaskType.readDailyLife,
        TaskType.readAcademicPassage,
      ],
    ),
    Skill.listening => const SectionPlan(
      skill: Skill.listening,
      module1: [
        TaskType.listenChooseResponse,
        TaskType.listenConversation,
        TaskType.listenAcademicTalk,
      ],
      module2: [
        TaskType.listenChooseResponse,
        TaskType.listenAnnouncement,
        TaskType.listenAcademicTalk,
      ],
    ),
    Skill.writing => const SectionPlan(
      skill: Skill.writing,
      module1: [
        TaskType.buildSentence,
        TaskType.writeEmail,
        TaskType.academicDiscussion,
      ],
    ),
    Skill.speaking => const SectionPlan(
      skill: Skill.speaking,
      module1: [TaskType.listenAndRepeat, TaskType.takeInterview],
    ),
  };
}
