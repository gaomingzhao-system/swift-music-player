import 'dart:async';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/network/open_meteo_client.dart';
import 'package:tempo_weather_app/core/network/open_meteo_endpoints.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/features/locations/data/geocoding_dto.dart';
import 'package:tempo_weather_app/features/locations/data/place_queries.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/domain/place_search.dart';

part 'open_meteo_place_search.g.dart';

final class const OpenMeteoPlaceSearch(final OpenMeteoClient _client)
    implements PlaceSearch {
  static const _count = 10;

  @override
  Future<Result<List<Place>>> search(
    String query, {
    required String language,
    required Future<void> cancelled,
  }) async {
    final token = CancelToken();
    unawaited(cancelled.then((_) => token.cancel()));
    final results = await [
      for (final name in placeQueries(query))
        _client.get(
          OpenMeteoEndpoints.geocoding,
          query: {
            'name': name,
            'count': _count,
            'language': placeLanguage(query, fallback: language),
            'format': 'json',
          },
          decode: (json) => GeocodingDto.fromJson(json).results,
          cancelToken: token,
        ),
    ].wait;

    // One spelling that could not be looked up is no reason to withhold what
    // the others found.
    final pages = [
      for (final result in results)
        if (result case Success(:final value)) value,
    ];
    if (pages.isEmpty) {
      if (results.first case Failure(:final failure)) return Failure(failure);
    }
    return Success([
      for (final place in mergePlaces(pages).take(_count)) place.toPlace(),
    ]);
  }
}

@Riverpod(keepAlive: true)
PlaceSearch placeSearch(Ref ref) =>
    OpenMeteoPlaceSearch(ref.watch(openMeteoClientProvider));
