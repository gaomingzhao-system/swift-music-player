import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoActivityIndicator;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/core/network/api_failure.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/core/network/snapshot.dart';
import 'package:tempo_weather_app/core/ui/sky/sky_backdrop.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_report.dart';
import 'package:tempo_weather_app/features/air_quality/domain/air_quality_repository.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/domain/saved_places.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/briefing_card.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/dashboard_skeleton.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/data_status.dart';
import 'package:tempo_weather_app/features/weather/presentation/details/metric_page.dart';

import '../support/fakes.dart';
import '../support/fixtures.dart';
import '../support/test_app.dart';
import '../support/test_scope.dart';

const _onlyTokyo = SavedPlaces(cities: [tokyo]);

/// Answers the latest request when the test says so.
final class _LateAirQuality([final Snapshot<AirQualityReport>? _disk])
    implements AirQualityRepository {
  Completer<Result<Snapshot<AirQualityReport>>>? _request;

  void answer(Result<Snapshot<AirQualityReport>> result) =>
      _request!.complete(result);

  @override
  Snapshot<AirQualityReport>? peek(Place place) => _disk;

  @override
  Future<Snapshot<AirQualityReport>?> cached(Place place) async => _disk;

  @override
  Future<Result<Snapshot<AirQualityReport>>> fetch(Place place) =>
      (_request = .new()).future;
}

void main() {
  testWidgets('the first start: a placeholder, then the weather', (
    tester,
  ) async {
    final app = await TestApp.pump(
      tester,
      places: _onlyTokyo,
      weather: FakeWeatherRepository(
        answer: (_) => Success((
          data: weatherOf(tokyo),
          fetchedAt: captured,
          isElsewhere: false,
        )),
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

    weather.answer = (_) => Success((
      data: weatherOf(tokyo),
      fetchedAt: captured,
      isElsewhere: false,
    ));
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
        isElsewhere: false,
      ),
    );
    final app = await TestApp.pump(
      tester,
      places: _onlyTokyo,
      weather: weather,
    );
    final status = find.text('Try again');
    expect(find.text('The weather service has a problem ·'), findsOneWidget);
    expect(find.text('Updated 3 hours ago ·'), findsOneWidget);
    expect(status, findsOneWidget);
    expect(find.text('Tokyo'), findsWidgets);

    weather.answer = (_) => Success((
      data: weatherOf(tokyo),
      fetchedAt: captured,
      isElsewhere: false,
    ));
    await tester.tap(status);
    await tester.pump(const Duration(milliseconds: 20));
    expect(find.text('Updating…'), findsOneWidget);
    await app.settle();
    expect(find.text('Updated just now'), findsOneWidget);
    await app.close();
  });

  for (final textScale in [1.0, 3.1]) {
    testWidgets('a failed update stays readable at text size $textScale', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      final app = await TestApp.pump(
        tester,
        size: const Size(360, 1600),
        places: _onlyTokyo,
        textScale: textScale,
        weather: FakeWeatherRepository(
          answer: (_) => const Failure(UnreachableFailure()),
          disk: (
            data: weatherOf(tokyo),
            fetchedAt: captured.subtract(const Duration(minutes: 35)),
            isElsewhere: false,
          ),
        ),
      );
      final parts = find.descendant(
        of: find.byType(DataStatus),
        matching: find.byType(Text),
      );
      expect(parts, findsNWidgets(3));
      final status = tester.getRect(find.byType(DataStatus));
      for (final element in parts.evaluate()) {
        final part = tester.getRect(find.byWidget(element.widget));
        expect(status.expandToInclude(part), status);
      }
      expect(status.right, lessThanOrEqualTo(360));
      expect(status.height, greaterThanOrEqualTo(48));
      final card = tester.getRect(find.byType(BriefingCard));
      expect(status.bottom, lessThan(card.top));
      expect(
        tester.getSemantics(find.text('Try again')),
        isSemantics(
          label:
              'Can’t reach the weather service\n'
              'Updated 35 minutes ago\n'
              'Try again',
          isButton: true,
          isLiveRegion: true,
          hasTapAction: true,
        ),
      );
      handle.dispose();
      await app.close();
    });
  }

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

  testWidgets('air quality that is not there yet is not missing', (
    tester,
  ) async {
    final missing = find.text('No air quality data for this place');
    final failure = find.text('Can’t reach the weather service');
    final air = _LateAirQuality();
    final app = await TestApp.pump(
      tester,
      size: TestApp.desktop,
      platform: .linux,
      places: _onlyTokyo,
      airQuality: air,
    );
    expect(missing, findsNothing);
    expect(failure, findsNothing);

    air.answer(const Failure(UnreachableFailure()));
    await app.settle();
    expect(missing, findsNothing);
    expect(failure, findsOneWidget);

    // The page of the tile offers to try again.
    await tester.tap(failure);
    await app.settle();
    expect(app.location, '/weather/${tokyo.id}/air-quality');
    await tester.tap(find.text('Try again'));
    await app.settle();
    air.answer(
      Success((
        data: airQualityOfTokyo(),
        fetchedAt: captured,
        isElsewhere: false,
      )),
    );
    await app.settle();
    expect(failure, findsNothing);
    expect(missing, findsNothing);
    expect(find.text('Pollutants'), findsOneWidget);
    await app.close();
  });

  testWidgets('air quality from last week is not the present one', (
    tester,
  ) async {
    final failure = find.text('Can’t reach the weather service');
    final air = _LateAirQuality((
      data: airQualityOfTokyo(),
      fetchedAt: captured,
      isElsewhere: false,
    ));
    final app = await TestApp.pump(
      tester,
      size: TestApp.desktop,
      platform: .linux,
      places: _onlyTokyo,
      clock: () => captured.add(const Duration(days: 6)),
      airQuality: air,
    );
    expect(find.text('Air quality'), findsOneWidget);
    expect(find.text('97'), findsNothing);
    expect(failure, findsNothing);

    air.answer(const Failure(UnreachableFailure()));
    await app.settle();
    expect(find.text('97'), findsNothing);
    await tester.tap(failure);
    await app.settle();
    expect(app.location, '/weather/${tokyo.id}/air-quality');
    expect(find.text('Try again'), findsOneWidget);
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

  testWidgets('the spinner appears below the status bar', (tester) async {
    for (final (platform, spinner) in [
      (TargetPlatform.iOS, find.byType(CupertinoActivityIndicator)),
      (TargetPlatform.android, find.byType(RefreshProgressIndicator)),
    ]) {
      final app = await TestApp.pump(
        tester,
        platform: platform,
        places: _onlyTokyo,
      );
      tester.view
        ..padding = const FakeViewPadding(top: 59, bottom: 34)
        ..viewPadding = const FakeViewPadding(top: 59, bottom: 34);
      await app.settle();
      final finger = await tester.startGesture(const Offset(200, 300));
      for (var i = 0; i < 20; i++) {
        await finger.moveBy(const Offset(0, 20));
        await tester.pump(const Duration(milliseconds: 16));
      }
      final title = tester.getRect(app.on(tokyo, find.text('Tokyo')).first);
      final wheel = tester.getRect(spinner);
      expect(wheel.top, greaterThan(59), reason: platform.name);
      if (platform == .iOS) expect(wheel.bottom, lessThan(title.top));
      await finger.up();
      await app.settle();
      await app.settle();
      await app.close();
    }
  });

  testWidgets('after a wet night, nothing speaks of more rain', (tester) async {
    WeatherReport wetNight(Place place) {
      final report = weatherOf(place);
      return report.copyWith(
        daily: [
          for (final day in report.daily)
            day.copyWith(condition: .rain, precipitation: 12),
        ],
        hourly: [
          for (final hour in report.hourly)
            // The rain of the running hour has stopped early.
            if (hour.time.isBefore(DateTime.utc(2026, 12, 31, 10)))
              hour.copyWith(condition: .rain, precipitationProbability: 96)
            else
              hour.copyWith(condition: .clear, precipitationProbability: 0),
        ],
      );
    }

    final app = await TestApp.pump(
      tester,
      size: TestApp.desktop,
      platform: .windows,
      places: _onlyTokyo,
      weather: FixtureWeather(report: wetNight),
    );
    final handle = tester.ensureSemantics();
    await tester.pump();
    expect(find.text('None expected in the next 24 hours'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('^Now: .* 0% chance')), findsWidgets);
    expect(
      find.bySemanticsLabel(RegExp('^Today, Sunny, .* 0% chance')),
      findsOneWidget,
    );
    handle.dispose();

    // The amount is the one of the whole day, and says so.
    final tile = find.text('None expected in the next 24 hours');
    await tester.ensureVisible(tile);
    await app.settle();
    await tester.tap(tile);
    await app.settle();
    final page = find.byType(MetricPage);
    for (final text in ['12 mm', 'Total for today']) {
      expect(
        find.descendant(of: page, matching: find.text(text)),
        findsOneWidget,
      );
    }
    await app.close();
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
    // The one after it is called Fri 8.
    final friday = find.text('Fri 1');
    expect(find.text('Moon phase'), findsNothing);
    await tester.tap(friday);
    await app.settle();
    expect(find.text('Moon phase'), findsOneWidget);
    await tester.tap(friday);
    await app.settle();
    expect(find.text('Moon phase'), findsNothing);
    await app.close();
  });

  testWidgets('an opened day says what it feels like', (tester) async {
    final app = await TestApp.pump(
      tester,
      size: TestApp.tablet,
      places: _onlyTokyo,
    );
    await tester.tap(find.text('Fri 1'));
    await app.settle();
    for (final (label, value) in [
      ('Feels-like high', '10°'),
      ('Feels-like low', '−2°'),
    ]) {
      final fact = find.ancestor(
        of: find.text(label),
        matching: find.byType(MergeSemantics),
      );
      expect(
        find.descendant(of: fact.first, matching: find.text(value)),
        findsOneWidget,
      );
    }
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
