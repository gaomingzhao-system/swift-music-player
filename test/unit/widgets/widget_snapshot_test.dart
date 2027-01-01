import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tempo_weather_app/core/formatting/units.dart';
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/widgets/widget_snapshot.dart';
import 'package:tempo_weather_app/l10n/app_localizations_en.dart';
import 'package:tempo_weather_app/l10n/app_localizations_ja.dart';

import '../../support/fixtures.dart';

void main() {
  final english = WeatherFormat(
    units: .metric,
    l10n: AppLocalizationsEn(),
    use24HourClock: false,
  );

  setUpAll(initializeDateFormatting);

  Map<String, Object?> jsonOf({
    Place place = tokyo,
    WeatherFormat? format,
    AirQualityReport? airQuality,
  }) => jsonDecode(
    jsonEncode(
      WeatherWidgetSnapshot.of(
        place: place,
        weather: (
          data: weatherOf(place),
          fetchedAt: captured,
          isElsewhere: false,
        ),
        airQuality: airQuality,
        format: format ?? english,
      ),
    ),
  ) as Map<String, Object?>;

  List<Map<String, Object?>> hoursOf(Map<String, Object?> json) =>
      (json['hours']! as List).cast();

  test('has exactly the shape that the native widgets read', () {
    final json = jsonOf(airQuality: airQualityOfTokyo());
    for (final (i, hour) in hoursOf(json).indexed) {
      // The only text in the time zone of the device. This one is in Tokyo,
      // where midnight is fifteen hours after the one that has begun.
      hour['updatedLabel'] = i < 15
          ? 'Updated 9:50\u202fAM'
          : 'Updated Thu 9:50\u202fAM';
    }
    final file = File('test/fixtures/widget_snapshot.json');
    if (Platform.environment['UPDATE_FIXTURES'] != null) {
      const encoder = JsonEncoder.withIndent('  ');
      file.writeAsStringSync('${encoder.convert(json)}\n');
    }
    expect(json, jsonDecode(file.readAsStringSync()));
  });

  test('starts with the reported weather', () {
    final json = jsonOf(airQuality: airQualityOfTokyo());

    expect(json, containsPair('city', 'Tokyo'));
    expect(
      json,
      containsPair('link', 'tempoweather://app/weather/${tokyo.id}'),
    );
    expect(
      hoursOf(json).first,
      allOf([
        containsPair('time', captured.millisecondsSinceEpoch),
        containsPair('label', 'Now'),
        containsPair('temperature', '5°'),
        containsPair('feelsLike', 'Feels like 2°'),
        containsPair('highLow', 'H:9° L:2°'),
        containsPair('conditionCode', 0),
        containsPair('condition', 'Sunny'),
        containsPair('isDay', true),
        containsPair('airQuality', {'index': 97, 'label': 'Moderate'}),
      ]),
    );
  });

  test('gives every later hour as an instant and in local words', () {
    final hours = hoursOf(jsonOf());

    expect(hours, hasLength(48));
    // 10 AM in Tokyo is 1 AM in Greenwich.
    expect(
      hours[1]['time'],
      DateTime.utc(2026, 12, 31, 1).millisecondsSinceEpoch,
    );
    // The space is a narrow one that never breaks.
    expect(hours[1]['label'], '10\u202fAM');
    for (final (i, hour) in hours.indexed.skip(2)) {
      expect(
        (hour['time']! as int) - (hours[i - 1]['time']! as int),
        Duration.millisecondsPerHour,
      );
    }
  });

  test('looks three hours ahead for precipitation', () {
    final hours = hoursOf(jsonOf());
    int chance(int i) => hours[i]['precipitationProbability']! as int;

    final rising = hours.indexed.firstWhere((h) => chance(h.$1) >= 5).$1;
    expect(chance(rising - 1), lessThan(5));
    expect(
      hours[rising - 1]['precipitationNext3h'],
      [
        chance(rising - 1),
        chance(rising),
        chance(rising + 1),
      ].reduce((a, b) => a > b ? a : b),
    );
  });

  test('names the day of the update once it is over', () {
    final updatedAt = captured.toLocal();
    for (final hour in hoursOf(jsonOf())) {
      final time = DateTime.fromMillisecondsSinceEpoch(hour['time']! as int);
      expect(
        hour['updatedLabel'],
        time.day == updatedAt.day
            ? 'Updated ${english.time(updatedAt)}'
            : 'Updated ${english.weekdayName(updatedAt)} '
                  '${english.time(updatedAt)}',
      );
    }
  });

  test('takes the air quality from the forecast, as far as it goes', () {
    final report = airQualityOfTokyo();
    final hours = hoursOf(jsonOf(airQuality: report));
    final tomorrow = report.hourly.firstWhere(
      (air) => air.time == DateTime.utc(2027, 1, 1, 9),
    );
    expect(hours[24]['airQuality'], containsPair('index', tomorrow.usAqi));
    expect(hours[24]['airQuality'], isNot(hours.first['airQuality']));

    final short = report.copyWith(hourly: report.hourly.sublist(0, 12));
    final known = hoursOf(jsonOf(airQuality: short));
    expect(known.first['airQuality'], isNotNull);
    expect(known.last['airQuality'], isNull);
  });

  test('uses the units and the language of the app', () {
    final json = jsonOf(
      format: WeatherFormat(
        units: UnitSet.imperial,
        l10n: AppLocalizationsJa(),
        use24HourClock: true,
      ),
    );
    final hours = hoursOf(json);

    expect(hours.first['updatedLabel'], endsWith('更新'));
    expect(hours.last['updatedLabel'], contains('曜 '));
    expect(hours.first['label'], '今');
    expect(hours.first['temperature'], '41°');
    expect(hours.first['condition'], '快晴');
    expect(hours[1]['label'], '10時');
  });

  test('copes with a place that has no air quality and no name', () {
    final json = jsonOf(place: tromso.copyWith(name: '', countryCode: null));

    expect(hoursOf(json).first['airQuality'], isNull);
    expect(json['city'], 'Current location');
  });

  test('says everything about an hour in one sentence', () {
    expect(
      hoursOf(jsonOf()).first['spoken'],
      startsWith('Tokyo, Sunny, 5°, Feels like 2°, High 9°, low 2°, '),
    );
  });
}
