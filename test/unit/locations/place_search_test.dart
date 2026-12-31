import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/network/api_failure.dart';
import 'package:tempo_weather_app/core/network/open_meteo_client.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/features/locations/data/open_meteo_place_search.dart';
import 'package:tempo_weather_app/features/locations/data/place_queries.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';

import '../../support/fixtures.dart';

/// Answers from recorded responses, keyed by the name that is looked up.
final class _Geocoder(final Map<String, Object?> _answers) extends Interceptor {
  final requests = <Map<String, dynamic>>[];

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    requests.add(options.queryParameters);
    switch (_answers[options.queryParameters['name']]) {
      case final DioExceptionType type:
        handler.reject(DioException(requestOptions: options, type: type));
      case final answer:
        handler.resolve(
          Response(
            requestOptions: options,
            data: answer ?? const {'generationtime_ms': 0.4},
          ),
        );
    }
  }
}

void main() {
  final recorded = fixture('geocoding');
  late _Geocoder geocoder;

  Future<Result<List<Place>>> search(
    String query, {
    Map<String, Object?>? answers,
    String language = 'en',
  }) {
    geocoder = _Geocoder(answers ?? recorded);
    final dio = Dio()..interceptors.add(geocoder);
    return OpenMeteoPlaceSearch(OpenMeteoClient(dio))
        .search(query, language: language, cancelled: Completer<void>().future);
  }

  Future<List<String>> names(String query) async => [
    for (final place in (await search(query)).unwrap()) place.name,
  ];

  test('looks up a city as the user types it', () async {
    final places = (await search('Kyoto')).unwrap();
    expect(
      places.first,
      const Place(
        id: 'geo-1857910',
        name: 'Kyoto',
        latitude: 35.02107,
        longitude: 135.75385,
        region: 'Kyoto',
        country: 'Japan',
        countryCode: 'JP',
      ),
    );
    expect(geocoder.requests.single, {
      'name': 'Kyoto',
      'count': 10,
      'language': 'en',
      'format': 'json',
    });
  });

  test('finds Japanese cities that are listed under a longer name', () async {
    expect((await names('東京')).first, '東京都');
    expect((await names('大阪')).first, '大阪市');
    expect((await names('京都')).first, '京都市');
    expect((await names('大田')).first, '大田区');
  });

  test('searches in Japanese for Japanese names, whatever the app speaks', () {
    expect(placeLanguage('東京', fallback: 'en'), 'ja');
    expect(placeLanguage('ソウル', fallback: 'en'), 'ja');
    expect(placeLanguage('Tokyo', fallback: 'en'), 'en');
    expect(placeLanguage('Tokyo', fallback: 'ja'), 'ja');
  });

  test('keeps the number of requests small', () {
    expect(placeQueries(' Tokyo '), {'Tokyo'});
    expect(placeQueries('東京'), {'東京', '東京市', '東京都'});
    expect(placeQueries('津'), {'津市', '津区', '津町', '津村'});
    expect(placeQueries('静岡県'), contains('静岡市'));
    expect(placeQueries('仙台市'), {'仙台市', '仙台'});
    for (final name in ['津', '大阪', '東京', '仙台市', '神奈川県', 'ニューヨーク']) {
      expect(placeQueries(name).length, inInclusiveRange(1, 5), reason: name);
    }
  });

  test('finds nothing without calling it a failure', () async {
    expect((await search('Xyzzy')).unwrap(), isEmpty);
  });

  test('shows what it found although one spelling failed', () async {
    final result = await search(
      '大阪',
      answers: {...recorded, '大阪': DioExceptionType.connectionError},
    );
    expect(result.unwrap().first.name, '大阪市');
  });

  test('fails only if every spelling failed', () async {
    final result = await search(
      'Kyoto',
      answers: {'Kyoto': DioExceptionType.connectionError},
    );
    expect((result as Failure).failure, isA<UnreachableFailure>());
  });
}
