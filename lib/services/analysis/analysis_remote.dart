import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../data/remote/api_client.dart';

/// The server's view of a job (GET /analyses).
class RemoteAnalysis {
  const RemoteAnalysis({
    required this.id,
    required this.status,
    required this.progress,
    this.queuePosition,
    this.result,
    this.error,
  });

  factory RemoteAnalysis.fromJson(Map<String, dynamic> j) => RemoteAnalysis(
    id: j['id'] as String,
    status: j['status'] as String,
    progress: (j['progress'] as num?)?.toInt() ?? 0,
    queuePosition: (j['queuePosition'] as num?)?.toInt(),
    result: j['result'] as Map<String, dynamic>?,
    error: j['error'] as String?,
  );

  final String id;

  /// queued, running, succeeded, failed or cancelled.
  final String status;

  /// The server's share of the work, 0 to 100.
  final int progress;
  final int? queuePosition;
  final Map<String, dynamic>? result;
  final String? error;
}

/// The learner used today's server analyses (free plan).
class DailyLimitException implements Exception {
  const DailyLimitException(this.limit);
  final int limit;
}

/// The server refused the request itself (too long, malformed): sending it
/// again will not help.
class AnalysisRejectedException implements Exception {
  const AnalysisRejectedException(this.status);
  final int? status;
}

abstract class AnalysisRemote {
  /// Uploads an answer, as gzip-compressed JSON; [onSent] reports the bytes
  /// sent so far. The server inflates the body (app/gzip_request.py).
  Future<RemoteAnalysis> submit(
    Uint8List gzippedJson, {
    void Function(int sent, int total)? onSent,
  });

  Future<List<RemoteAnalysis>> fetch(List<String> ids);

  Future<void> cancel(String id);
}

class ApiAnalysisRemote implements AnalysisRemote {
  ApiAnalysisRemote(this.api);
  final ApiClient api;

  @override
  Future<RemoteAnalysis> submit(
    Uint8List gzippedJson, {
    void Function(int sent, int total)? onSent,
  }) async {
    try {
      final r = await api.dio.post<Map<String, dynamic>>(
        '/analyses',
        data: gzippedJson,
        options: Options(
          headers: {
            Headers.contentTypeHeader: Headers.jsonContentType,
            'Content-Encoding': 'gzip',
          },
          sendTimeout: const Duration(seconds: 30),
        ),
        onSendProgress: onSent,
      );
      return RemoteAnalysis.fromJson(r.data!);
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      if (status == 429) {
        final detail = e.response?.data is Map
            ? (e.response!.data as Map)['detail']
            : null;
        final limit = detail is Map ? detail['limit'] : null;
        throw DailyLimitException(limit is int ? limit : 0);
      }
      if (status != null && status >= 400 && status < 500 && status != 401) {
        throw AnalysisRejectedException(status);
      }
      rethrow;
    }
  }

  @override
  Future<List<RemoteAnalysis>> fetch(List<String> ids) async {
    if (ids.isEmpty) return const [];
    final out = await api.getJson(
      '/analyses',
      query: {'ids': ids, 'limit': ids.length.clamp(1, 50)},
    );
    return [
      for (final j in (out['items'] as List).cast<Map<String, dynamic>>())
        RemoteAnalysis.fromJson(j),
    ];
  }

  @override
  Future<void> cancel(String id) async {
    await api.postJson('/analyses/$id/cancel');
  }
}
