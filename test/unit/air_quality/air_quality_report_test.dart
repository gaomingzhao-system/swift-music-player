import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/features/air_quality/data/open_meteo_air_quality_repository.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';

import '../../support/fixtures.dart';

void main() {
  final report = airQualityOfTokyo();
  final now = report.localTime(captured);

  test('keeps every value of a real response', () {
    expect(
      report.current,
      AirQuality(
        time: .utc(2026, 12, 31, 9),
        europeanAqi: 56,
        usAqi: 97,
        pm25: 42.4,
        pm10: 44.5,
        ozone: 15,
        nitrogenDioxide: 49.5,
        sulphurDioxide: 62.4,
        carbonMonoxide: 434,
        dust: 0,
        uvIndex: 0.95,
      ),
    );
    // Five days, but the model had nothing for the very last hour.
    expect(report.hourly, hasLength(5 * 24 - 1));
  });

  test('uses the report while it is recent, then the forecast', () {
    expect(report.at(now), report.current);
    final evening = report.at(.utc(2026, 12, 31, 20, 15));
    expect(evening?.time, DateTime.utc(2026, 12, 31, 20));
    expect(report.at(.utc(2027, 1, 4, 22, 59)), isNotNull);
    expect(report.at(.utc(2027, 1, 4, 23)), isNull);
  });

  test('starts the next hours with the running one', () {
    final hours = report.hoursFrom(now);
    expect(hours.first.time, DateTime.utc(2026, 12, 31, 9));
    expect(hours.last.time, DateTime.utc(2027, 1, 4, 22));
  });

  test('every variable that is requested is also received', () {
    final json = fixture('air_quality_tokyo');
    for (final section in ['current', 'hourly']) {
      final requested = '${OpenMeteoAirQualityRepository.query[section]}';
      final received = (json[section]! as Map<String, Object?>).keys.toSet()
        ..removeAll({'time', 'interval'});
      expect(requested.split(',').toSet(), received, reason: section);
    }
  });
}
