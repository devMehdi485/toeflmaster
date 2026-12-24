import '../../domain/models.dart';

/// Where an analysis stands, in the order the learner sees the steps.
enum AnalysisStage {
  /// Saving the answer on the phone and compressing it (0–20 %).
  preparing,

  /// Uploading it (20–40 %).
  sending,

  /// No connection and no offline pack: the answer waits, saved.
  waitingNetwork,

  /// On the server, behind other answers (40 %).
  queued,

  /// The engine is writing the feedback (40–85 %, or 20–85 % on the phone).
  analysing,

  /// Storing the result and updating the 7-day plan (85–100 %).
  planning,
  done,
  failed,
  cancelled;

  bool get finished => this == done || this == failed || this == cancelled;
}

/// Which engine produces the feedback. Internal: the interface names them
/// "Moteur d'analyse pédagogique", "Pack d'analyse hors-ligne" and the
/// rubric, never a model.
enum AnalysisEngine { server, device, rules }

/// What the result is recorded as.
enum AnalysisPurpose { practice, diagnostic, section }

/// One Writing or Speaking answer on its way to feedback.
class AnalysisJob {
  const AnalysisJob({
    required this.id,
    required this.type,
    required this.purpose,
    required this.stage,
    required this.progress,
    required this.engine,
    required this.createdAt,
    this.groupId,
    this.queuePosition,
    this.error,
    this.sessionId,
    this.opened = false,
    this.limitReached = false,
  });

  final String id;
  final TaskType type;
  final AnalysisPurpose purpose;
  final String? groupId;
  final AnalysisStage stage;

  /// The whole job, 0 to 100.
  final int progress;
  final AnalysisEngine engine;

  /// Answers ahead of this one on the server while [stage] is queued.
  final int? queuePosition;

  /// A short code: engine_unavailable, timeout, bad_output, device_failed,
  /// rejected, unavailable.
  final String? error;

  /// The history row holding the feedback, once recorded.
  final int? sessionId;

  /// The learner has seen the result (no banner needed).
  final bool opened;

  /// The server's daily limit sent this answer to another engine.
  final bool limitReached;
  final DateTime createdAt;

  bool get active => !stage.finished;

  AnalysisJob copyWith({
    AnalysisStage? stage,
    int? progress,
    AnalysisEngine? engine,
    int? queuePosition,
    bool clearQueuePosition = false,
    String? error,
    bool clearError = false,
    int? sessionId,
    bool? opened,
    bool? limitReached,
  }) => AnalysisJob(
    id: id,
    type: type,
    purpose: purpose,
    groupId: groupId,
    stage: stage ?? this.stage,
    progress: progress ?? this.progress,
    engine: engine ?? this.engine,
    queuePosition: clearQueuePosition
        ? null
        : queuePosition ?? this.queuePosition,
    error: clearError ? null : error ?? this.error,
    sessionId: sessionId ?? this.sessionId,
    opened: opened ?? this.opened,
    limitReached: limitReached ?? this.limitReached,
    createdAt: createdAt,
  );
}

/// The share of the whole bar each step ends at.
abstract final class AnalysisProgress {
  static const prepared = 20;
  static const sent = 40;
  static const analysed = 85;
  static const finished = 100;

  /// The server reports its own share (0–100); it fills 40–85 here.
  static int fromServer(int server) =>
      sent + ((analysed - sent) * server.clamp(0, 100) / 100).round();

  /// On the phone there is nothing to send: analysis fills 20–85.
  static int fromDevice(double share) =>
      prepared + ((analysed - prepared) * share.clamp(0, 1)).round();
}

/// The answer and everything needed to finish its analysis later, even
/// after the app restarts: the request for the server, the prompt for the
/// offline pack and the rubric's feedback as the last resort.
class AnalysisRequest {
  const AnalysisRequest({
    required this.type,
    required this.title,
    required this.level,
    required this.contentIds,
    required this.server,
    required this.devicePrompt,
    required this.defaultReformulation,
    required this.fallback,
  });

  final TaskType type;
  final String title;
  final int level;
  final List<String> contentIds;

  /// The body of POST /analyses, without its id.
  final Map<String, dynamic> server;
  final String devicePrompt;
  final String defaultReformulation;

  /// The rubric's feedback, computed when the answer is submitted.
  final CoachFeedback fallback;

  /// A blank answer has nothing to analyse: the rubric's 0 stands.
  bool get blank => fallback.taskScore == 0;
}
