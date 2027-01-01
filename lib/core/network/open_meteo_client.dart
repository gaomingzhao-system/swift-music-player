import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/network/api_failure.dart';
import 'package:tempo_weather_app/core/network/dio_provider.dart';
import 'package:tempo_weather_app/core/network/result.dart';

part 'open_meteo_client.g.dart';

/// Requests JSON from an Open-Meteo API and sorts out how the request ended.
class const OpenMeteoClient(final Dio _dio) {
  /// Requests [url] and reads the body with [decode].
  ///
  /// Whatever goes wrong on the way comes back as a [Failure].
  Future<Result<T>> get<T>(
    String url, {
    required Map<String, Object> query,
    required T Function(Map<String, Object?> json) decode,
    CancelToken? cancelToken,
  }) async {
    final Response<Object?> response;
    try {
      response = await _dio.get<Object?>(
        url,
        queryParameters: query,
        cancelToken: cancelToken,
      );
    } on DioException catch (error) {
      return Failure(_failureOf(error));
    }
    try {
      return switch (response.data) {
        final Map<String, Object?> json => Success(decode(json)),
        final other => Failure(MalformedFailure(other.runtimeType)),
      };
      // A renamed or missing field surfaces as one of several unrelated types,
      // and none of them may take the screen down.
    } on Object catch (error) {
      return Failure(MalformedFailure(error));
    }
  }

  static ApiFailure _failureOf(DioException error) => switch (error.type) {
    .cancel => const CancelledFailure(),
    .badResponse => _failureOfResponse(error.response),
    .connectionTimeout ||
    .sendTimeout ||
    .receiveTimeout ||
    .transformTimeout ||
    .connectionError ||
    .badCertificate => const UnreachableFailure(),
    // The native stacks report a lost connection as an unknown error, and so
    // does a body that is not JSON.
    .unknown => switch (error.error) {
      final FormatException cause => MalformedFailure(cause),
      _ => const UnreachableFailure(),
    },
  };

  static ApiFailure _failureOfResponse(Response<Object?>? response) =>
      switch (response?.statusCode) {
        429 => const RateLimitedFailure(),
        final statusCode => ServerFailure(
          statusCode ?? 0,
          reason: switch (response?.data) {
            {'reason': final String reason} => reason,
            _ => null,
          },
        ),
      };
}

@Riverpod(keepAlive: true)
OpenMeteoClient openMeteoClient(Ref ref) =>
    OpenMeteoClient(ref.watch(dioProvider));
