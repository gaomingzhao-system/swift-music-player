import 'dart:convert';
import 'dart:io';

import 'package:tempo_weather_app/features/air_quality/data/air_quality_dto.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/weather/data/forecast_dto.dart';
import 'package:tempo_weather_app/features/weather/data/forecast_mapper.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';

/// Reads a real Open-Meteo response. All were captured on 31 December 2026,
/// shortly before [captured].
Map<String, Object?> fixture(String name) =>
    jsonDecode(File('test/fixtures/$name.json').readAsStringSync())
        as Map<String, Object?>;

/// The moment the fixtures were captured, 09:50 in Tokyo.
final captured = DateTime.utc(2026, 12, 31, 0, 50);

const tokyo = Place(
  id: 'geo-1850147',
  name: 'Tokyo',
  latitude: 35.6895,
  longitude: 139.69171,
  region: 'Tokyo',
  country: 'Japan',
  countryCode: 'JP',
);

const tromso = Place(
  id: 'geo-3133895',
  name: 'Tromsø',
  latitude: 69.6489,
  longitude: 18.95508,
  region: 'Troms',
  country: 'Norway',
  countryCode: 'NO',
);

WeatherReport weatherOf(Place place) => ForecastDto.fromJson(
  fixture(place == tromso ? 'forecast_tromso' : 'forecast_tokyo'),
).toReport();

AirQualityReport airQualityOfTokyo() =>
    AirQualityDto.fromJson(fixture('air_quality_tokyo')).toReport();
