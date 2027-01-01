import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/network/snapshot.dart';

void main() {
  final noon = DateTime.utc(2026, 12, 31, 12);
  bool isFreshAfter(Duration time, {bool isElsewhere = false}) => (
    data: 1,
    fetchedAt: noon,
    isElsewhere: isElsewhere,
  ).isFreshAt(noon.add(time), maxAge: const Duration(minutes: 10));

  test('data is fresh until it reaches its age', () {
    expect(isFreshAfter(.zero), isTrue);
    expect(isFreshAfter(const Duration(minutes: 9)), isTrue);
    expect(isFreshAfter(const Duration(minutes: 10)), isFalse);
  });

  test('data for another spot never is', () {
    expect(isFreshAfter(.zero, isElsewhere: true), isFalse);
  });

  test('neither is data from before the clock was corrected', () {
    expect(isFreshAfter(const Duration(seconds: -2)), isTrue);
    expect(isFreshAfter(const Duration(hours: -3)), isFalse);
  });
}
