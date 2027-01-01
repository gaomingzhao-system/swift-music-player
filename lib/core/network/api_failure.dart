/// Why a request did not deliver data.
///
/// An [Exception] rather than an [Error], so Riverpod may retry it.
sealed class const ApiFailure() implements Exception;

/// No connection, no name server, no trusted certificate or no answer in time.
final class const UnreachableFailure() extends ApiFailure;

/// The free tier's request limit is used up.
final class const RateLimitedFailure() extends ApiFailure;

/// The server answered with an error of its own.
final class const ServerFailure(
  final int statusCode, {

  /// The explanation Open-Meteo sends along, in English. For logs only.
  final String? reason,
}) extends ApiFailure;

/// The answer is not what this app expects, for example the login page of a
/// public Wi-Fi.
final class const MalformedFailure(final Object cause) extends ApiFailure;

/// The request was called off, for example because the user kept typing.
final class const CancelledFailure() extends ApiFailure;
