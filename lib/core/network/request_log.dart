import 'dart:developer' as developer;

import 'package:dio/dio.dart';

/// Logs how each request went.
///
/// Queries are left out, because they contain the coordinates of the user.
final class RequestLog extends Interceptor {
  static const _startedAt = 'started_at';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra[_startedAt] = DateTime.now();
    handler.next(options);
  }

  @override
  void onResponse(
    Response<Object?> response,
    ResponseInterceptorHandler handler,
  ) {
    _log(response.requestOptions, '${response.statusCode}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _log(err.requestOptions, '${err.response?.statusCode ?? err.type.name}');
    handler.next(err);
  }

  static void _log(RequestOptions options, String outcome) {
    final took = switch (options.extra[_startedAt]) {
      final DateTime startedAt => DateTime.now().difference(startedAt),
      _ => Duration.zero,
    };
    developer.log(
      '$outcome ${options.uri.host}${options.uri.path} '
      '${took.inMilliseconds} ms',
      name: 'http',
    );
  }
}
