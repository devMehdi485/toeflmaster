import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_edge_ai/flutter_edge_ai.dart' as edge;
import 'package:flutter_edge_ai_litertlm/flutter_edge_ai_litertlm.dart';

import '../data/settings_repository.dart';
import '../domain/models.dart';
import '../domain/rule_based_coach.dart';

/// Download and readiness of the on-device model.
sealed class CoachModelState {
  const CoachModelState();
}

class ModelNotInstalled extends CoachModelState {
  const ModelNotInstalled();
}

class ModelDownloading extends CoachModelState {
  const ModelDownloading(this.percent);
  final int percent;
}

class ModelReady extends CoachModelState {
  const ModelReady();
}

class ModelError extends CoachModelState {
  const ModelError(this.reason);
  final ModelErrorReason reason;
}

enum ModelErrorReason { wifiRequired, downloadFailed, unsupportedDevice }

/// The engine behind each offline pack, from the LiteRT-LM catalog. Users
/// only ever see the pack names ("Standard", "Compact"): keep engine names
/// out of the interface.
extension CoachModelVariant on CoachModel {
  LiteRtLmVariant get variant => switch (this) {
    CoachModel.standard => LiteRtLmModels.gemma4E4bIt.generic,
    CoachModel.compact => LiteRtLmModels.gemma4E2bIt.generic,
  };

  int get sizeBytes => variant.file.sizeBytes;
}

/// Installs, activates and removes the Gemma model.
class CoachModelManager {
  CoachModelManager({Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;
  static bool _initialized = false;

  /// Registers the LiteRT-LM engine once. Safe to call repeatedly.
  static Future<void> initialize() async {
    if (_initialized) return;
    await edge.FlutterEdgeAi.initialize(
      inferenceEngines: const [LiteRtLmEngine()],
    );
    _initialized = true;
  }

  Future<CoachModelState> status(CoachModel model) async {
    try {
      await initialize();
      final file = model.variant.file.installFilename;
      if (!await edge.FlutterEdgeAi.isModelInstalled(file)) {
        return const ModelNotInstalled();
      }
      await _activate(model);
      return const ModelReady();
    } catch (_) {
      return const ModelNotInstalled();
    }
  }

  Future<void> _activate(CoachModel model) async {
    final active = edge.FlutterEdgeAi.activeModelSpec;
    if (active != null &&
        edge.FlutterEdgeAi.hasActiveModel() &&
        active.name.contains(
          model.variant.file.installFilename.split('.').first,
        )) {
      return;
    }
    final installs = await edge.FlutterEdgeAi.listInstallations();
    for (final i in installs) {
      if (i.catalogVariant == model.variant.id) {
        await edge.FlutterEdgeAi.activateModel(i.installationId);
        return;
      }
    }
  }

  /// Downloads the model. Progress goes to [onProgress] in percent.
  Future<CoachModelState> download(
    CoachModel model, {
    required bool wifiOnly,
    required void Function(int percent) onProgress,
  }) async {
    if (wifiOnly) {
      final links = await _connectivity.checkConnectivity();
      final onWifi =
          links.contains(ConnectivityResult.wifi) ||
          links.contains(ConnectivityResult.ethernet);
      if (!onWifi) return const ModelError(ModelErrorReason.wifiRequired);
    }
    try {
      await initialize();
      await edge.FlutterEdgeAi.installModelFromCatalog(model.variant)
          .withProgress(onProgress)
          .install();
      return const ModelReady();
    } on UnsupportedError {
      return const ModelError(ModelErrorReason.unsupportedDevice);
    } catch (_) {
      return const ModelError(ModelErrorReason.downloadFailed);
    }
  }

  Future<void> remove(CoachModel model) async {
    await initialize();
    await edge.FlutterEdgeAi.uninstallModel(model.variant.file.installFilename);
  }
}

/// Evaluates Writing and Speaking answers.
///
/// Uses the on-device model when it is installed; otherwise, or when the
/// model fails, falls back to [RuleBasedCoach] if the learner allowed it.
class CoachService {
  CoachService({
    required this.modelManager,
    required this.settings,
    this.feedbackLanguage = _english,
    this.rules = const RuleBasedCoach(),
    this.timeout = const Duration(seconds: 90),
  });

  final CoachModelManager modelManager;
  final AppSettings Function() settings;

  /// English name of the language strengths and improvements are written
  /// in (the reformulation stays English).
  final String Function() feedbackLanguage;
  static String _english() => 'English';
  final RuleBasedCoach rules;
  final Duration timeout;

  Future<CoachFeedback> evaluateWriting(WritingTask task, String text) async {
    final fallback = rules.evaluateWriting(task, text);
    if (fallback.taskScore == 0) return fallback; // Blank: nothing to send.
    return _withModel(
      fallback,
      () => GemmaPrompts.writing(task, text, language: feedbackLanguage()),
      task.type,
      task.modelAnswer,
    );
  }

  Future<CoachFeedback> evaluateInterview(
    InterviewSet set,
    List<String> answers,
    List<int> seconds,
  ) async {
    final fallback = rules.evaluateInterview(set, answers, seconds);
    if (fallback.taskScore == 0) return fallback;
    return _withModel(
      fallback,
      () => GemmaPrompts.interview(
        set,
        answers,
        seconds,
        language: feedbackLanguage(),
      ),
      TaskType.takeInterview,
      set.modelAnswers.join('\n\n'),
    );
  }

  Future<CoachFeedback> _withModel(
    CoachFeedback fallback,
    String Function() prompt,
    TaskType type,
    String defaultReformulation,
  ) async {
    final s = settings();
    final state = await modelManager.status(s.coachModel);
    if (state is! ModelReady) {
      if (s.ruleFallback) return fallback;
      throw const CoachUnavailableException();
    }
    try {
      final raw = await _generate(prompt()).timeout(timeout);
      return GemmaPrompts.parse(raw, type, defaultReformulation);
    } catch (_) {
      if (s.ruleFallback) return fallback;
      rethrow;
    }
  }

  /// True when the offline pack is installed and ready on this phone.
  Future<bool> deviceReady() async =>
      await modelManager.status(settings().coachModel) is ModelReady;

  /// Runs a stored prompt on the offline pack (background analyses).
  /// [onProgress] gets the share of the expected reply written so far.
  Future<CoachFeedback> evaluatePrompt(
    String prompt,
    TaskType type,
    String defaultReformulation, {
    void Function(double share)? onProgress,
  }) async {
    if (!await deviceReady()) throw const CoachUnavailableException();
    final expected = 1100 + defaultReformulation.length;
    final raw = await _generate(
      prompt,
      onChars: onProgress == null
          ? null
          : (n) => onProgress((n / expected).clamp(0, 1).toDouble()),
    ).timeout(timeout * 3);
    return GemmaPrompts.parse(raw, type, defaultReformulation);
  }

  Future<String> _generate(
    String prompt, {
    void Function(int chars)? onChars,
  }) async {
    final model = await edge.FlutterEdgeAi.getActiveModel(maxTokens: 4096);
    final format = edge.ResponseFormat.jsonSchema(GemmaPrompts.schema);
    final chat = model.refusalFor(format) == null
        ? await model.openChat(
            systemInstruction: GemmaPrompts.system,
            responseFormat: format,
            maxOutputTokens: 1200,
            temperature: 0.2,
          )
        : await model.openChat(
            systemInstruction: GemmaPrompts.system,
            maxOutputTokens: 1200,
            temperature: 0.2,
          );
    try {
      await chat.addQueryChunk(edge.Message.text(text: prompt, isUser: true));
      final buffer = StringBuffer();
      await for (final r in chat.generateChatResponseAsync()) {
        if (r is edge.TextResponse) {
          buffer.write(r.token);
          onChars?.call(buffer.length);
        }
      }
      return buffer.toString();
    } finally {
      await chat.close();
    }
  }
}

class CoachUnavailableException implements Exception {
  const CoachUnavailableException();
}

/// Prompts and output parsing for the on-device model.
///
/// The scoring criteria below paraphrase the public TOEFL scoring guides in
/// this app's own words.
abstract final class GemmaPrompts {
  static const system =
      'You are an experienced TOEFL iBT writing and speaking rater and a kind, '
      'precise coach. You score one answer on the 0-5 task scale and explain '
      'the score to the learner in plain, simple words, in the language the '
      'request names. Be honest: do not inflate scores. Never invent facts '
      'about the learner. Reply with JSON only.';

  /// Strengths and improvements in the learner's language; the model answer
  /// and quoted English stay in English, since the test is in English.
  static String _language(String language) =>
      'Language: write every strength and improvement (titles and details) '
      'in $language. Keep in English the reformulation, the rubric criterion '
      'names, the blocker values, and any English word or phrase you quote '
      'or recommend.';

  static const _writingCriteria =
      'Scale: 5 fully successful (well elaborated, varied structures, precise '
      'word choice, almost no errors); 4 generally successful (adequate '
      'elaboration, some variety, few errors); 3 partially successful (some '
      'elaboration missing or unclear, noticeable errors); 2 mostly '
      'unsuccessful (poorly elaborated, limited language, many errors); 1 '
      'unsuccessful (few coherent ideas, mostly copied from the prompt); 0 '
      'blank, off topic or not English.';

  static const _emailCriteria =
      ' For an email also judge whether it does every task asked and uses '
      'appropriate social conventions: greeting, polite requests, register, '
      'closing.';

  static const _interviewCriteria =
      'Scale: 5 fully answers each question, well elaborated, natural pace, '
      'range of accurate grammar and vocabulary; 4 answers with some '
      'elaboration, minor pauses or missing connectors; 3 limited '
      'elaboration, choppy pace, frequent fillers, limited range; 2 little '
      'relevant elaboration, mostly repeats the question; 1 isolated words; '
      '0 no answer. The text is a speech-recognition transcript: ignore '
      'punctuation and judge pronunciation only from what the words show.';

  static const blockers =
      'timeManagement, fluency, argumentation, organization, vocabulary, '
      'grammar, socialConventions';

  static const schema = <String, Object>{
    'type': 'object',
    'properties': {
      'taskScore': {'type': 'integer', 'minimum': 0, 'maximum': 5},
      'rubric': {
        'type': 'array',
        'items': {
          'type': 'object',
          'properties': {
            'criterion': {'type': 'string'},
            'score': {'type': 'number', 'minimum': 0, 'maximum': 5},
          },
          'required': ['criterion', 'score'],
        },
      },
      'strengths': {
        'type': 'array',
        'items': {
          'type': 'object',
          'properties': {
            'title': {'type': 'string'},
            'detail': {'type': 'string'},
          },
          'required': ['title', 'detail'],
        },
      },
      'improvements': {
        'type': 'array',
        'items': {
          'type': 'object',
          'properties': {
            'title': {'type': 'string'},
            'detail': {'type': 'string'},
            'blocker': {'type': 'string'},
          },
          'required': ['title', 'detail', 'blocker'],
        },
      },
      'reformulation': {'type': 'string'},
    },
    'required': [
      'taskScore',
      'rubric',
      'strengths',
      'improvements',
      'reformulation',
    ],
  };

  static const _outputRules =
      'Return JSON with: taskScore (integer 0-5); rubric (3 or 4 criteria, '
      'each scored 0-5); strengths (1 to 3 items, each a short title and one '
      'sentence quoting or pointing to what the learner did well); '
      'improvements (exactly 2 or 3 priority items, most important first, each '
      'with a short title, one concrete sentence of advice, and a blocker '
      'chosen from: $blockers); reformulation (a model version of the '
      "learner's answer that keeps their ideas but fixes and improves the "
      'language, at the same length or slightly longer).';

  static String writing(
    WritingTask task,
    String text, {
    String language = 'English',
  }) {
    final isEmail = task.type == TaskType.writeEmail;
    return [
      'Task: ${isEmail ? 'Write an Email (7 minutes)' : 'Write for an Academic Discussion (10 minutes)'}.',
      'Prompt:\n${task.promptText}',
      if (isEmail) 'The email must: ${task.bullets.join(' / ')}',
      'Criteria: Elaboration, Language range, Accuracy${isEmail ? ', Social conventions' : ''}.',
      _writingCriteria + (isEmail ? _emailCriteria : ''),
      "Learner's answer:\n\"\"\"\n$text\n\"\"\"",
      _outputRules,
      _language(language),
    ].join('\n\n');
  }

  static String interview(
    InterviewSet set,
    List<String> answers,
    List<int> seconds, {
    String language = 'English',
  }) {
    final qa = [
      for (var i = 0; i < set.questions.length; i++)
        'Q${i + 1}: ${set.questions[i]}\n'
            'A${i + 1} (${i < seconds.length ? seconds[i] : set.answerSeconds} s of ${set.answerSeconds} s): '
            '"${i < answers.length ? answers[i] : ''}"',
    ].join('\n\n');
    return [
      'Task: Take an Interview (four questions, 45 seconds each).',
      'Situation: ${set.scenario}',
      qa,
      'Criteria: Elaboration, Pace & fluency, Language range.',
      _interviewCriteria,
      _outputRules,
      _language(language),
    ].join('\n\n');
  }

  /// Parses the model reply, tolerating text around the JSON object.
  static CoachFeedback parse(
    String raw,
    TaskType type,
    String defaultReformulation,
  ) {
    final start = raw.indexOf('{');
    final end = raw.lastIndexOf('}');
    if (start < 0 || end <= start) {
      throw const FormatException('No JSON object');
    }
    final j = jsonDecode(raw.substring(start, end + 1)) as Map<String, dynamic>;

    List<Map<String, dynamic>> list(String key) =>
        ((j[key] as List?) ?? const [])
            .whereType<Map<String, dynamic>>()
            .toList();

    final improvements = [
      for (final p in list('improvements'))
        FeedbackPoint(
          '${p['title'] ?? ''}',
          '${p['detail'] ?? ''}',
          blocker: Blocker.values.asNameMap()['${p['blocker']}'],
        ),
    ].where((p) => p.title.isNotEmpty).take(3).toList();
    final strengths = [
      for (final p in list('strengths'))
        FeedbackPoint('${p['title'] ?? ''}', '${p['detail'] ?? ''}'),
    ].where((p) => p.title.isNotEmpty).take(3).toList();

    if (improvements.length < 2 || strengths.isEmpty) {
      throw const FormatException('Incomplete feedback');
    }
    final reformulation = '${j['reformulation'] ?? ''}'.trim();
    return CoachFeedback(
      type: type,
      taskScore: ((j['taskScore'] as num?) ?? 0).clamp(0, 5).roundToDouble(),
      rubric: [
        for (final r in list('rubric'))
          RubricScore(
            '${r['criterion']}',
            ((r['score'] as num?) ?? 0).clamp(0, 5).toDouble(),
          ),
      ],
      strengths: strengths,
      improvements: improvements,
      reformulation: reformulation.isEmpty
          ? defaultReformulation
          : reformulation,
      source: FeedbackSource.onDeviceModel,
    );
  }
}
