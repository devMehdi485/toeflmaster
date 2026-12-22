import 'package:dio/dio.dart';

import 'api_config.dart';
import 'token_store.dart';

/// HTTP client for the TOEFL MASTER API.
///
/// Adds the access token to each request. On a 401 it swaps the refresh
/// token for a new pair once and replays the request; if that fails the
/// session is over and [onSessionExpired] runs.
class ApiClient {
  ApiClient({required this.tokens, Dio? dio, String? baseUrl})
    : _baseUrl = baseUrl ?? ApiConfig.baseUrl,
      dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: baseUrl ?? ApiConfig.baseUrl,
              connectTimeout: const Duration(seconds: 8),
              receiveTimeout: const Duration(seconds: 30),
            ),
          ) {
    this.dio.interceptors.add(
      QueuedInterceptorsWrapper(onRequest: _onRequest, onError: _onError),
    );
  }

  final TokenStore tokens;
  final Dio dio;
  final String _baseUrl;
  void Function()? onSessionExpired;

  static const _public = 'public';
  static const _retried = 'retried';

  /// Options for routes that need no account (content, plans).
  static Options get public => Options(extra: {_public: true});

  Future<void> _onRequest(RequestOptions o, RequestInterceptorHandler h) async {
    if (o.extra[_public] != true) {
      final token = await tokens.accessToken();
      if (token != null) o.headers['Authorization'] = 'Bearer $token';
    }
    h.next(o);
  }

  Future<void> _onError(DioException e, ErrorInterceptorHandler h) async {
    final o = e.requestOptions;
    if (e.response?.statusCode != 401 ||
        o.extra[_public] == true ||
        o.extra[_retried] == true) {
      return h.next(e);
    }
    if (!await _refresh()) {
      onSessionExpired?.call();
      return h.next(e);
    }
    o.extra[_retried] = true;
    o.headers['Authorization'] = 'Bearer ${await tokens.accessToken()}';
    try {
      h.resolve(await dio.fetch(o));
    } on DioException catch (again) {
      h.next(again);
    }
  }

  Future<bool> _refresh() async {
    final refresh = await tokens.refreshToken();
    if (refresh == null) return false;
    try {
      // A bare client: the interceptor queue is busy with this request.
      final r = await Dio(BaseOptions(baseUrl: _baseUrl))
          .post<Map<String, dynamic>>(
            '/auth/refresh',
            data: {'refreshToken': refresh},
          );
      await tokens.saveTokenPair(r.data!);
      return true;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) await tokens.clear();
      return false;
    }
  }

  Future<Map<String, dynamic>> getJson(
    String path, {
    Map<String, dynamic>? query,
    Options? options,
  }) async => (await dio.get<Map<String, dynamic>>(
    path,
    queryParameters: query,
    options: options,
  )).data!;

  Future<Map<String, dynamic>?> postJson(
    String path, [
    Object? body,
    Options? options,
  ]) async => (await dio.post<Map<String, dynamic>>(
    path,
    data: body,
    options: options,
  )).data;
}

/// True when the error means "no network or server down", as opposed to a
/// refusal by the server.
bool isOffline(Object e) =>
    e is DioException &&
    (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout);
