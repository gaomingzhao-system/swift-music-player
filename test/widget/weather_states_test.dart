import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/network/api_failure.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/core/ui/sky/sky_backdrop.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/daily_card.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/dashboard_skeleton.dart';

import '../support/fakes.dart';
import '../support/fixtures.dart';
import '../support/test_app.dart';
import '../support/test_scope.dart';

const _onlyTokyo = SavedPlaces(cities: [tokyo]);

void main() {
  testWidgets('the first start: a placeholder, then the weather', (
    tester,
  ) async {
    final app = await TestApp.pump(
      tester,
      places: _onlyTokyo,
      weather: FakeWeatherRepository(
        answer: (_) => Success((data: weatherOf(tokyo), fetchedAt: captured)),
      ),
      settle: false,
    );
    expect(find.byType(DashboardSkeleton), findsOneWidget);
    await app.settle();
    expect(find.byType(DashboardSkeleton), findsNothing);
    expect(find.text('Rain expected from around 6\u202fPM.'), findsNothing);
    expect(find.textContaining('Feels like 2°'), findsWidgets);
    expect(find.text('Updated just now'), findsOneWidget);
    await app.close();
  });

  testWidgets('without a connection, it says so and tries again', (
    tester,
  ) async {
    final weather = FakeWeatherRepository(
      answer: (_) => const Failure(UnreachableFailure()),
    );
    final app = await TestApp.pump(
      tester,
      places: _onlyTokyo,
      weather: weather,
    );
    expect(find.text('Can’t reach the weather service'), findsOneWidget);
    expect(find.text('Check your internet connection.'), findsOneWidget);

    weather.answer = (_) =>
        Success((data: weatherOf(tokyo), fetchedAt: captured));
    await tester.tap(find.text('Try again'));
    await app.settle();
    expect(find.text('Can’t reach the weather service'), findsNothing);
    expect(find.text('Clear'), findsNothing);
    expect(find.text('Updated just now'), findsOneWidget);
    await app.close();
  });

  testWidgets('an old forecast stays when the update fails', (tester) async {
    final weather = FakeWeatherRepository(
      answer: (_) => const Failure(ServerFailure(503)),
      disk: (
        data: weatherOf(tokyo),
        fetchedAt: captured.subtract(const Duration(hours: 3)),
      ),
    );
    final app = await TestApp.pump(
      tester,
      places: _onlyTokyo,
      weather: weather,
    );
    final status = find.textContaining(
      'The weather service has a problem · Updated 3 hours ago · Try again',
    );
    expect(status, findsOneWidget);
    expect(find.text('Tokyo'), findsWidgets);

    weather.answer = (_) =>
        Success((data: weatherOf(tokyo), fetchedAt: captured));
    await tester.tap(status);
    await tester.pump(const Duration(milliseconds: 20));
    expect(find.text('Updating…'), findsOneWidget);
    await app.settle();
    expect(find.text('Updated just now'), findsOneWidget);
    await app.close();
  });

  testWidgets('no air quality is not a failure', (tester) async {
    final app = await TestApp.pump(
      tester,
      size: TestApp.desktop,
      platform: .linux,
      places: _onlyTokyo,
      airQuality: FixtureAirQuality(
        (_) => airQualityOfTokyo().copyWith(
          current: AirQuality(time: captured),
          hourly: [],
        ),
      ),
    );
    expect(find.text('No air quality data for this place'), findsOneWidget);
    await app.close();
  });

  testWidgets('pulling down refreshes, on iOS and on Android', (tester) async {
    for (final platform in [TargetPlatform.iOS, TargetPlatform.android]) {
      final weather = FixtureWeather();
      final app = await TestApp.pump(
        tester,
        platform: platform,
        places: _onlyTokyo,
        weather: weather,
      );
      expect(weather.requested, isEmpty);
      await tester.fling(app.dashboard(tokyo), const Offset(0, 400), 1200);
      await app.settle();
      await app.settle();
      expect(weather.requested, ['Tokyo'], reason: platform.name);
      await app.close();
    }
  });

  testWidgets('a picked hour changes the summary until it is given back', (
    tester,
  ) async {
    final app = await TestApp.pump(tester, places: _onlyTokyo);
    expect(find.text('Back to now'), findsNothing);
    await tester.tap(find.text('1\u202fPM').first);
    await app.settle();
    expect(find.textContaining('1\u202fPM'), findsWidgets);
    await tester.tap(find.text('Back to now'));
    await app.settle();
    expect(find.text('Back to now'), findsNothing);
    await app.close();
  });

  testWidgets('a day opens to show its hours', (tester) async {
    final app = await TestApp.pump(
      tester,
      size: TestApp.tablet,
      places: _onlyTokyo,
    );
    // 1 January 2027 is a Friday. There is another one next week.
    final friday = find
        .descendant(of: find.byType(DailyCard), matching: find.text('Fri'))
        .first;
    expect(find.text('Moon phase'), findsNothing);
    await tester.tap(friday);
    await app.settle();
    expect(find.text('Moon phase'), findsOneWidget);
    await tester.tap(friday);
    await app.settle();
    expect(find.text('Moon phase'), findsNothing);
    await app.close();
  });

  testWidgets('reduced motion: everything is there at once and stands still', (
    tester,
  ) async {
    final app = await TestApp.pump(
      tester,
      places: _onlyTokyo,
      accessibility: const FakeAccessibilityFeatures(disableAnimations: true),
      settle: false,
    );
    await tester.pump();
    expect(find.byType(SkyBackdrop), findsOneWidget);
    expect(
      tester.binding.transientCallbackCount,
      0,
      reason: 'Nothing asks for another frame.',
    );
    await app.close();
  });

  testWidgets('screen readers hear one sentence per thing', (tester) async {
    final app = await TestApp.pump(
      tester,
      size: TestApp.desktop,
      platform: .windows,
      places: _onlyTokyo,
    );
    final handle = tester.ensureSemantics();
    await tester.pump();
    expect(
      find.bySemanticsLabel(
        RegExp('^Tokyo, 5°, Sunny, Feels like 2°, High 9°, low 2°'),
      ),
      findsOneWidget,
    );
    expect(
      find.bySemanticsLabel(
        RegExp('^Today, Rain, High 9°, low 2°, .*% chance of precipitation'),
      ),
      findsOneWidget,
    );
    handle.dispose();
    await app.close();
  });
}
