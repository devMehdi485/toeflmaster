// Fakes for the background analysis pipeline: the server's analysis
// engine, scripted by each test, and the offline pack.
import 'dart:convert';
import 'dart:io' show gzip;
import 'dart:typed_data';

import 'package:toefl_master/data/settings_repository.dart';
import 'package:toefl_master/domain/models.dart';
import 'package:toefl_master/services/analysis/analysis_models.dart';
import 'package:toefl_master/services/analysis/analysis_remote.dart';
import 'package:toefl_master/services/analysis/analysis_requests.dart';
import 'package:toefl_master/services/coach_service.dart';

/// The server, scripted by each test.
class FakeRemote implements AnalysisRemote {
  final bodies = <Map<String, dynamic>>[];
  final cancelled = <String>[];
  Object? submitError;

  /// What GET /analyses answers next, by job id.
  final status = <String, RemoteAnalysis>{};
  int fetches = 0;

  @override
  Future<RemoteAnalysis> submit(
    Uint8List gzippedJson, {
    void Function(int sent, int total)? onSent,
  }) async {
    final body = jsonDecode(
      utf8.decode(gzip.decode(gzippedJson)),
    ) as Map<String, dynamic>;
    bodies.add(body);
    if (submitError != null) throw submitError!;
    final total = gzippedJson.length;
    onSent?.call(total ~/ 2, total);
    onSent?.call(total, total);
    final id = body['id'] as String;
    return status[id] ??= RemoteAnalysis(
      id: id,
      status: 'queued',
      progress: 0,
      queuePosition: 2,
    );
  }

  @override
  Future<List<RemoteAnalysis>> fetch(List<String> ids) async {
    fetches++;
    return [
      for (final id in ids)
        if (status[id] != null) status[id]!,
    ];
  }

  @override
  Future<void> cancel(String id) async => cancelled.add(id);

  void run(String id, int progress) => status[id] = RemoteAnalysis(
    id: id,
    status: 'running',
    progress: progress,
  );

  void succeed(String id, {double score = 4}) => status[id] = RemoteAnalysis(
    id: id,
    status: 'succeeded',
    progress: 100,
    result: {
      'type': 'academicDiscussion',
      'taskScore': score,
      'rubric': [
        {'criterion': 'Relevance', 'score': score},
      ],
      'strengths': [
        {'title': 'Clear opinion', 'detail': 'You answer the question first.'},
      ],
      'improvements': [
        {
          'title': 'Add an example',
          'detail': 'Support the reason with a fact.',
          'blocker': 'argumentation',
        },
        {'title': 'Link ideas', 'detail': 'Use connectors.'},
      ],
      'reformulation': 'I agree with Maya because flexible work helps.',
    },
  );
}

/// The offline pack, present or not.
class FakeCoach extends CoachService {
  FakeCoach()
    : super(modelManager: CoachModelManager(), settings: AppSettings.new);
  bool ready = false;

  @override
  Future<bool> deviceReady() async => ready;

  @override
  Future<CoachFeedback> evaluatePrompt(
    String prompt,
    TaskType type,
    String defaultReformulation, {
    void Function(double share)? onProgress,
  }) async {
    onProgress?.call(0.5);
    return CoachFeedback(
      type: type,
      taskScore: 3,
      rubric: const [],
      strengths: const [FeedbackPoint('Pack', 'On the phone.')],
      improvements: const [
        FeedbackPoint('One', 'a'),
        FeedbackPoint('Two', 'b'),
      ],
      reformulation: defaultReformulation,
      source: FeedbackSource.onDeviceModel,
    );
  }
}

final sampleTask = WritingTask.fromJson(const {
  'id': 'wd-l3-remote',
  'type': 'academicDiscussion',
  'level': 3,
  'title': 'Remote work',
  'scenario': 'Your professor is teaching a class on business.',
  'modelAnswer':
      'I agree with Maya because flexible work keeps teams productive.',
  'professor': {
    'author': 'Dr. Diaz',
    'text': 'Is remote work good for companies?',
  },
  'students': [
    {'author': 'Maya', 'text': 'Yes, it saves time.'},
    {'author': 'Leo', 'text': 'No, people feel isolated.'},
  ],
});

AnalysisRequest sampleAnswer([String text = '']) => AnalysisRequests.writing(
  sampleTask,
  text.isEmpty
      ? 'I agree with Maya. For example, my cousin works at home and saves '
            'two hours a day, so she has more energy for her job.'
      : text,
  language: 'English',
);
