import '../../domain/models.dart';
import '../../domain/rule_based_coach.dart';
import '../coach_service.dart';
import 'analysis_models.dart';

/// Builds the analysis requests for the two kinds of coached answers.
///
/// [language] is the English name of the language the feedback is written
/// in (the reformulation and quoted English stay English).
abstract final class AnalysisRequests {
  static const _rules = RuleBasedCoach();

  static AnalysisRequest writing(
    WritingTask task,
    String text, {
    required String language,
  }) {
    final email = task.type == TaskType.writeEmail;
    return AnalysisRequest(
      type: task.type,
      title: task.title,
      level: task.level,
      contentIds: [task.id],
      server: {
        'taskType': task.type.name,
        'language': language,
        'prompt': task.promptText,
        'bullets': email ? task.bullets : const <String>[],
        'text': text,
        'modelAnswer': task.modelAnswer,
      },
      devicePrompt: GemmaPrompts.writing(task, text, language: language),
      defaultReformulation: task.modelAnswer,
      fallback: _rules.evaluateWriting(task, text),
    );
  }

  static AnalysisRequest interview(
    InterviewSet set,
    List<String> answers,
    List<int> seconds, {
    required String language,
  }) {
    final model = set.modelAnswers.join('\n\n');
    return AnalysisRequest(
      type: TaskType.takeInterview,
      title: set.title,
      level: set.level,
      contentIds: [set.id],
      server: {
        'taskType': TaskType.takeInterview.name,
        'language': language,
        'scenario': set.scenario,
        'questions': set.questions,
        'answers': answers,
        'seconds': seconds,
        'answerSeconds': set.answerSeconds,
        'modelAnswer': model,
      },
      devicePrompt: GemmaPrompts.interview(
        set,
        answers,
        seconds,
        language: language,
      ),
      defaultReformulation: model,
      fallback: _rules.evaluateInterview(set, answers, seconds),
    );
  }
}
