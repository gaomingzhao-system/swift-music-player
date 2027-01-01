import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/ui/breakpoints.dart';
import 'package:tempo_weather_app/features/locations/presentation/places_sidebar.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/briefing_card.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/daily_card.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/dashboard.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/hourly_card.dart';
import 'package:tempo_weather_app/features/weather/presentation/place_bar.dart';
import 'package:tempo_weather_app/features/weather/presentation/tiles/metric_tiles.dart';

import '../support/fixtures.dart';
import '../support/test_app.dart';

void main() {
  test('window sizes meet at 600 and 1024', () {
    expect(
      [320.0, 599.9, 600.0, 1024.0, 1024.1].map(WindowSize.forWidth),
      <WindowSize>[.compact, .compact, .medium, .medium, .expanded],
    );
  });

  testWidgets('phone: one column, places in a bar', (tester) async {
    final app = await TestApp.pump(tester);
    expect(find.byType(PlacesSidebar), findsNothing);
    expect(find.byType(PlaceBar), findsOneWidget);
    expect(app.dashboard(tokyo), findsOneWidget);
    expect(app.dashboard(tromso), findsNothing);
    expect(
      app.on(tromso, find.byType(HourlyCard, skipOffstage: false)),
      findsOneWidget,
      reason: 'The neighbour is ready for a swipe.',
    );

    final briefing = tester.getRect(app.on(tokyo, find.byType(BriefingCard)));
    final hourly = tester.getRect(app.on(tokyo, find.byType(HourlyCard)));
    expect(briefing.width, 390 - 2 * 16);
    expect(hourly.left, briefing.left);
    expect(hourly.top, greaterThan(briefing.bottom));
    await app.close();
  });

  testWidgets('tablet: places beside one column', (tester) async {
    final app = await TestApp.pump(tester, size: TestApp.tablet);
    expect(find.byType(PlaceBar), findsNothing);
    expect(tester.getSize(find.byType(PlacesSidebar)).width, 264);
    expect(tester.getRect(find.byType(Dashboard)).left, 264);

    await tester.drag(find.byType(Dashboard), const Offset(0, -600));
    await app.settle();
    final daily = tester.getRect(find.byType(DailyCard));
    final tiles = tester.getRect(find.byType(MetricTiles));
    expect(tiles.top, greaterThan(daily.bottom));
    expect(tiles.width, daily.width);
    await app.close();
  });

  testWidgets('desktop: a wide canvas', (tester) async {
    final app = await TestApp.pump(
      tester,
      size: TestApp.desktop,
      platform: .windows,
    );
    expect(tester.getSize(find.byType(PlacesSidebar)).width, 304);
    final daily = tester.getRect(find.byType(DailyCard));
    final tiles = find.byType(MetricTiles);
    final (below, beside) = (
      tester.getRect(tiles.first),
      tester.getRect(tiles.last),
    );
    expect(below.top, greaterThan(daily.bottom));
    expect(below.width, daily.width);
    expect(beside.top, daily.top);
    expect(beside.left, greaterThan(daily.right));
    await app.close();
  });

  testWidgets('a huge window does not stretch the cards', (tester) async {
    final app = await TestApp.pump(
      tester,
      size: const Size(3000, 1500),
      platform: .linux,
    );
    final hourly = tester.getRect(find.byType(HourlyCard));
    expect(hourly.width, 1180);
    // In the middle of the room beside the sidebar.
    expect(hourly.center.dx, 304 + (3000 - 304) / 2);
    await app.close();
  });

  testWidgets('resizing keeps the place', (tester) async {
    final app = await TestApp.pump(
      tester,
      size: TestApp.desktop,
      platform: .macOS,
      location: '/weather/${tromso.id}',
    );
    for (final width in [1100.0, 900.0, 599.0, 360.0, 700.0, 1300.0]) {
      await app.resize(Size(width, 800));
      expect(app.location, '/weather/${tromso.id}', reason: '$width');
      expect(
        tester.getTopLeft(app.dashboard(tromso)).dx,
        find.byType(PlacesSidebar).evaluate().isEmpty
            ? 0
            : tester.getSize(find.byType(PlacesSidebar)).width,
        reason: '$width',
      );
    }
    await app.close();
  });

  // An overflow fails a test on its own.
  for (final (name, size, textScale, platform)
      in <(String, Size, double, TargetPlatform)>[
        ('the smallest phone', const Size(320, 568), 1, .iOS),
        ('large text on a phone', TestApp.phone, 2, .android),
        ('the largest text on a small phone', const Size(320, 568), 3.1, .iOS),
        ('large text on a tablet', TestApp.tablet, 2, .iOS),
        ('large text on a desktop', TestApp.desktop, 2, .linux),
        ('a phone on its side', const Size(844, 390), 1, .android),
        ('a narrow and low window', const Size(360, 420), 1, .windows),
      ]) {
    testWidgets('$name has room for everything', (tester) async {
      final app = await TestApp.pump(
        tester,
        size: size,
        platform: platform,
        textScale: textScale,
      );
      final end = app.on(tokyo, find.text('Weather data by Open-Meteo.com'));
      for (var i = 0; i < 80 && end.evaluate().isEmpty; i++) {
        await tester.drag(
          app.dashboard(tokyo),
          const Offset(0, -300),
          warnIfMissed: false,
        );
        await tester.pump(const Duration(milliseconds: 100));
      }
      await app.settle();
      expect(end, findsOneWidget);
      await app.close();
    });
  }

  testWidgets('starts without a window, as it does in a car', (tester) async {
    final app = await TestApp.pump(tester, size: .zero);
    await app.resize(TestApp.phone);
    expect(app.on(tokyo, find.text('Tokyo')), findsWidgets);
    await app.close();
  });
}
