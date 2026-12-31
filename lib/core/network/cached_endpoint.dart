import 'package:tempo_weather_app/core/network/open_meteo_client.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/core/storage/json_cache.dart';

/// Where a request is made for, and the name its response is stored under.
typedef Spot = ({String id, double latitude, double longitude});

/// One API address whose last response per spot is kept for offline use.
///
/// The raw response is what gets stored. An update that reads more of it, or
/// reads it differently, therefore still understands an older cache.
class const CachedEndpoint<T>({
  required final OpenMeteoClient _client,
  required final JsonCache _cache,
  required final Clock _clock,
  required final String _url,

  /// Keeps the entries of different endpoints apart.
  required final String _namespace,

  /// The parameters next to the coordinates.
  required final Map<String, Object> _query,
  required final T Function(Map<String, Object?> json) _decode,
}) {
  /// How far apart, in degrees, a response and a spot may be. Responses quote
  /// the middle of a grid cell instead of the coordinates that were asked for.
  static const _tolerance = 0.5;

  String _keyOf(Spot spot) => '$_namespace/${spot.id}';

  /// The last response for [spot], if it is already in memory.
  Snapshot<T>? peek(Spot spot) => _read(_cache.peek(_keyOf(spot)), spot);

  /// The last response for [spot], from memory or from disk.
  Future<Snapshot<T>?> cached(Spot spot) async =>
      _read(await _cache.read(_keyOf(spot)), spot);

  /// Sends a request and keeps the response.
  Future<Result<Snapshot<T>>> fetch(Spot spot) async {
    final result = await _client.get(
      _url,
      query: {
        'latitude': spot.latitude,
        'longitude': spot.longitude,
        ..._query,
      },
      // Decoded before it is stored, so the cache only ever holds responses
      // that can be read.
      decode: (json) => (json: json, data: _decode(json)),
    );
    switch (result) {
      case Failure(:final failure):
        return Failure(failure);
      case Success(value: (:final json, :final data)):
        final now = _clock();
        await _cache.write(_keyOf(spot), json, now);
        return Success((data: data, fetchedAt: now));
    }
  }

  Snapshot<T>? _read(Snapshot<Map<String, Object?>>? entry, Spot spot) {
    if (entry == null || !_isNear(entry.data, spot)) return null;
    try {
      return entry.map(_decode);
    } on Object {
      // Whatever is wrong with an old entry, the answer is a new request.
      return null;
    }
  }

  /// The device keeps its id when it moves, so the id alone does not tell
  /// whether a response is about the right place.
  static bool _isNear(Map<String, Object?> json, Spot spot) => switch (json) {
    {'latitude': final num latitude, 'longitude': final num longitude} =>
      (latitude - spot.latitude).abs() <= _tolerance &&
          ((longitude - spot.longitude + 540) % 360 - 180).abs() <= _tolerance,
    _ => false,
  };
}
