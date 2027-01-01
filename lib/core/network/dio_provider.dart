import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/network/http_client_adapter.dart';
import 'package:tempo_weather_app/core/network/request_log.dart';

part 'dio_provider.g.dart';

/// The HTTP client all APIs share.
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 8),
      receiveTimeout: const Duration(seconds: 12),
    ),
  )..httpClientAdapter = createHttpClientAdapter();
  if (kDebugMode) dio.interceptors.add(RequestLog());
  ref.onDispose(() => dio.close(force: true));
  return dio;
}
