import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/features/local_ai/data/deterministic_weather_insight_service.dart';
import 'package:tempo_weather_app/features/local_ai/domain/weather_context_snapshot.dart';
import 'package:tempo_weather_app/features/local_ai/domain/weather_insight.dart';
import 'package:tempo_weather_app/features/local_ai/domain/weather_insight_service.dart';
import 'package:tempo_weather_app/features/local_ai/presentation/weather_insight_provider.dart';

import '../../support/fixtures.dart';
import '../../support/test_scope.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<(WeatherInsight?, DateTime)> insightAt(
    DateTime time, {
    required Duration utcOffset,
    String text = 'Fine.',
  }) async {
    final service = _FakeService(text);
    final scope = testScope(
      clock: () => time,
      weather: FixtureWeather(
        report: (place) => weatherOf(place).copyWith(utcOffset: utcOffset),
      ),
      overrides: [weatherInsightServiceProvider.overrideWithValue(service)],
    );
    addTearDown(scope.dispose);
    scope.listen(weatherInsightProvider(tokyo), (_, _) {});
    final insight = await scope.read(weatherInsightProvider(tokyo).future);
    return (insight, service.asked.single);
  }

  test('asks for the hour it is at the place', () async {
    const india = Duration(hours: 5, minutes: 30);
    final (insight, asked) = await insightAt(
      .utc(2026, 12, 31, 10, 50),
      utcOffset: india,
    );
    expect(insight?.text, 'Fine.');
    expect(asked, DateTime.utc(2026, 12, 31, 16));

    final (_, later) = await insightAt(
      .utc(2026, 12, 31, 11, 5),
      utcOffset: india,
    );
    expect(later, DateTime.utc(2026, 12, 31, 16, 30));
  });

  test('is silent when there is nothing to say', () async {
    final (insight, _) = await insightAt(captured, utcOffset: .zero, text: '');
    expect(insight, isNull);
  });
}

final class _FakeService(final String _text) implements WeatherInsightService {
  /// The times it was asked about.
  final List<DateTime> asked = [];

  @override
  Future<WeatherInsight> summarize(WeatherContextSnapshot snapshot) async {
    asked.add(snapshot.now);
    return WeatherInsight(text: _text);
  }
}
