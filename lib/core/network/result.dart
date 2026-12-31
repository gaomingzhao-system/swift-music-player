import 'package:tempo_weather_app/core/network/api_failure.dart';

/// The outcome of a request: either a value or the reason there is none.
sealed class const Result<T>();

final class const Success<T>(final T value) extends Result<T>;

final class const Failure<T>(final ApiFailure failure) extends Result<T>;

extension ResultX<T> on Result<T> {
  /// The value, or throws the [ApiFailure].
  ///
  /// Bridges to Riverpod, which reports thrown failures as `AsyncError`.
  T unwrap() => switch (this) {
    Success(:final value) => value,
    Failure(:final failure) => throw failure,
  };

  /// Converts the value and leaves a failure untouched.
  Result<R> map<R>(R Function(T value) convert) => switch (this) {
    Success(:final value) => Success(convert(value)),
    Failure(:final failure) => Failure(failure),
  };
}
