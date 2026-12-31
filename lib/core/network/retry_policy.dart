import 'package:tempo_weather_app/core/network/api_failure.dart';

/// How long Riverpod waits before it runs a failed provider again.
///
/// Riverpod's default is ten attempts for any exception. Weather needs less:
/// two more tries, and only for failures that tend to heal by themselves.
Duration? retryPolicy(int retryCount, Object error) => switch (error) {
  UnreachableFailure() || ServerFailure(statusCode: >= 500)
      when retryCount < 2 =>
    Duration(seconds: 1 << retryCount),
  _ => null,
};
