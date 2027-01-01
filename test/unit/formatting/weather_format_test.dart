import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tempo_weather_app/core/formatting/units.dart';
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

WeatherFormat _format({
  UnitSet units = .metric,
  String language = 'en',
  bool use24HourClock = false,
}) => WeatherFormat(
  units: units,
  l10n: lookupAppLocalizations(Locale(language)),
  use24HourClock: use24HourClock,
);

void main() {
  setUpAll(initializeDateFormatting);

  final metric = _format();
  final imperial = _format(units: .imperial);

  test('temperatures', () {
    expect(metric.temperature(21.4), '21°');
    expect(metric.temperature(-5.6), '−6°');
    expect(metric.temperature(-0.4), '0°', reason: 'there is no minus zero');
    expect(imperial.temperature(-17.8), '0°');
    expect(imperial.temperature(21), '70°');
    expect(imperial.temperatureWithScale(-40), '−40°F');
    // A difference has no offset: 5 °C more are 9 °F more, not 41 °F.
    expect(metric.temperatureDifference(-5), '5°');
    expect(imperial.temperatureDifference(5), '9°');
  });

  test('wind', () {
    String wind(WindSpeedUnit unit, double kmh) =>
        _format(units: UnitSet(windSpeed: unit)).windSpeed(kmh).text;
    expect(wind(.kmh, 36.4), '36\u00a0km/h');
    expect(wind(.mph, 100), '62\u00a0mph');
    expect(wind(.kn, 100), '54\u00a0kn');
    expect(wind(.ms, 9), '2.5\u00a0m/s');
    expect(wind(.ms, 35.9), '10\u00a0m/s', reason: 'never 10.0');
    expect(wind(.ms, 72), '20\u00a0m/s');
  });

  test('precipitation and snow', () {
    expect(metric.precipitation(0).text, '0.0\u00a0mm');
    expect(metric.precipitation(6.44).text, '6.4\u00a0mm');
    expect(metric.precipitation(9.97).text, '10\u00a0mm');
    expect(imperial.precipitation(6.4).text, '0.25\u00a0in');
    expect(metric.snowfall(3.21).text, '3.2\u00a0cm');
    expect(imperial.snowfall(25.4).text, '10\u00a0in');
  });

  test('pressure, visibility and percentages', () {
    expect(metric.pressure(1019.5).text, '1020\u00a0hPa');
    expect(imperial.pressure(1013.25).text, '29.92\u00a0inHg');
    expect(metric.distance(400).text, '0.4\u00a0km');
    expect(metric.distance(44720).text, '45\u00a0km');
    expect(imperial.distance(16093.44).text, '10\u00a0mi');
    expect(metric.percent(61.7), '62%');
  });

  test('compass points', () {
    expect(metric.compassPoint(0), 'N');
    expect(metric.compassPoint(348), 'NNW');
    expect(metric.compassPoint(349), 'N');
    expect(metric.compassPoint(360), 'N');
    expect(metric.compassPoint(202.5), 'SSW');
    expect(_format(language: 'ja').compassPoint(22.5), '北北東');
  });

  test('times follow the clock of the user', () {
    final time = DateTime.utc(2026, 12, 30, 15, 5);
    final english24 = _format(use24HourClock: true);
    final japanese = _format(language: 'ja', use24HourClock: true);
    // intl puts a narrow no-break space before AM and PM.
    String plain(String text) => text.replaceAll(RegExp(r'\s'), ' ');

    expect(plain(metric.hour(time)), '3 PM');
    expect(plain(metric.time(time)), '3:05 PM');
    expect(english24.hour(.utc(2026, 12, 30, 15)), '15:00');
    expect(english24.time(time), '15:05');
    expect(japanese.hour(time), '15時');
    expect(japanese.time(time), '15:05');
  });

  test('dates', () {
    final date = DateTime.utc(2026, 12, 30);
    final japanese = _format(language: 'ja');
    expect(metric.weekday(date, now: date), 'Today');
    expect(metric.weekday(date, now: .utc(2026, 12, 29, 23)), 'Wed');
    expect(japanese.weekday(date, now: date), '今日');
    expect(metric.fullDate(date), 'Wednesday, December 30');
    expect(japanese.fullDate(date), '12月30日水曜日');
  });

  test('durations and ages', () {
    expect(
      metric.duration(const Duration(hours: 9, minutes: 46)),
      '9 h 46 min',
    );
    expect(metric.duration(const Duration(minutes: 46)), '46 min');
    expect(metric.updated(const Duration(seconds: 59)), 'Updated just now');
    expect(metric.updated(const Duration(minutes: 1)), 'Updated 1 minute ago');
    expect(metric.updated(const Duration(minutes: 59)), contains('59 minutes'));
    expect(metric.updated(const Duration(hours: 5)), 'Updated 5 hours ago');
    expect(metric.updated(const Duration(days: 2)), 'Updated 2 days ago');
  });
}
