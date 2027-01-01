import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/network/wall_clock.dart';

void main() {
  test('takes the clock at its word, wherever the device is', () {
    const converter = WallClockConverter();
    expect(
      converter.fromJson('2026-12-30T06:50'),
      DateTime.utc(2026, 12, 30, 6, 50),
    );
    expect(converter.fromJson('2026-12-30'), DateTime.utc(2026, 12, 30));
    // In New York the clock skips this hour, so that `DateTime.parse` alone
    // would move it. CI runs the tests in that time zone.
    for (final hour in ['01', '02', '03']) {
      expect(
        converter.fromJson('2027-03-14T$hour:00').toIso8601String(),
        '2027-03-14T$hour:00:00.000Z',
      );
    }
  });

  test('knows that some days have no moonrise', () {
    const converter = OptionalWallClockConverter();
    expect(converter.fromJson(null), isNull);
    expect(converter.fromJson(''), isNull);
    expect(converter.fromJson('2026-12-30'), DateTime.utc(2026, 12, 30));
  });
}
