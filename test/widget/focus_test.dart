import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/features/locations/presentation/places_sidebar.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/attribution_footer.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/collapsed_summary.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/daily_card.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/hour_strip.dart';
import 'package:tempo_weather_app/features/weather/presentation/place_bar.dart';
import 'package:tempo_weather_app/features/weather/presentation/tiles/metric_tiles.dart';

import '../support/fixtures.dart';
import '../support/test_app.dart';

/// The widgets that tell where the focus is, from the inside to the outside.
String _focusedPart() {
  var part = 'nothing';
  primaryFocus!.context!.visitAncestorElements((element) {
    final name = switch (element.widget) {
      HourStrip() => 'hours',
      DailyCard() => 'days',
      MetricTiles(:final metrics) => 'tiles ${metrics.length}',
      AttributionFooter() => 'footer',
      PlaceBar() => 'bar',
      PlacesSidebar() => 'sidebar',
      _ => null,
    };
    if (name != null) part = name;
    return name == null;
  });
  return part;
}

Rect _focusedRect() {
  final box = primaryFocus!.context!.findRenderObject()! as RenderBox;
  return box.localToGlobal(.zero) & box.size;
}

Future<void> _tab(WidgetTester tester, {bool back = false}) async {
  if (back) await tester.sendKeyDownEvent(.shiftLeft);
  await tester.sendKeyEvent(.tab);
  if (back) await tester.sendKeyUpEvent(.shiftLeft);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

void main() {
  for (final (platform, size) in [
    (TargetPlatform.iOS, TestApp.phone),
    (TargetPlatform.android, const Size(360, 640)),
    (TargetPlatform.windows, const Size(480, 700)),
  ]) {
    testWidgets('Tab walks down the page and then to the bar, '
        'on ${platform.name}', (tester) async {
      final app = await TestApp.pump(tester, platform: platform, size: size);
      final location = app.location;
      final bar = tester.getRect(find.byType(PlaceBar));

      // Until the bar had its turn, and then the same way back.
      for (final back in [false, true]) {
        final parts = <String>[];
        final covers = <String>[];
        for (var i = 0; i < 60; i++) {
          await _tab(tester, back: back);
          final part = _focusedPart();
          if (parts.lastOrNull != part) parts.add(part);
          if (part == 'bar') {
            if (parts.length > 1) break;
            continue;
          }
          final rect = _focusedRect();
          final top = CollapsedSummary.heightOf(primaryFocus!.context!);
          final scroll = Scrollable.of(
            app.on(tokyo, find.byType(DailyCard)).evaluate().firstOrNull ??
                app.on(tokyo, find.byType(MetricTiles)).evaluate().first,
          );
          if (rect.bottom > bar.top ||
              (rect.top < top - 0.5 && scroll.position.pixels > 0)) {
            covers.add('$part $rect');
          }
          expect(rect.left, inInclusiveRange(0, size.width));
        }
        expect(parts, [
          if (back) ...[
            'footer',
            'tiles 9',
            'days',
            'hours',
          ] else ...[
            'hours',
            'days',
            'tiles 9',
            'footer',
          ],
          'bar',
        ]);
        expect(covers, isEmpty);
      }
      expect(app.location, location);
      await app.close();
    });
  }

  testWidgets('screen readers only see the place that is shown', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    final app = await TestApp.pump(tester, platform: .iOS);
    final elsewhere = find.bySemanticsLabel(RegExp('^Tromsø, '));
    expect(app.dashboard(tromso, skipOffstage: false), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('^Tokyo, ')), findsOneWidget);
    expect(elsewhere, findsNothing);

    await tester.fling(app.dashboard(tokyo), const Offset(-300, 0), 1000);
    await app.settle();
    expect(elsewhere, findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('^Tokyo, ')), findsNothing);
    handle.dispose();
    await app.close();
  });

  testWidgets('Tab finishes one column before the next', (tester) async {
    final app = await TestApp.pump(
      tester,
      platform: .windows,
      size: TestApp.desktop,
    );
    final parts = <String>[];
    for (var i = 0; i < 50; i++) {
      await _tab(tester);
      final part = _focusedPart();
      if (parts.lastOrNull != part) parts.add(part);
      if (parts.length > 1 && part == parts.first) break;
    }
    expect(parts, [
      'sidebar',
      'hours',
      'days',
      'tiles 1',
      'tiles 8',
      'footer',
      'sidebar',
    ]);
    await app.close();
  });

  testWidgets('arrow keys bring the hours back into view', (tester) async {
    final app = await TestApp.pump(
      tester,
      platform: .windows,
      size: const Size(480, 700),
    );
    await _tab(tester);
    expect(_focusedPart(), 'hours');
    await tester.drag(app.dashboard(tokyo), const Offset(0, -450));
    await app.settle();
    expect(_focusedRect().top, lessThan(70));
    await tester.sendKeyEvent(.arrowRight);
    await app.settle();
    expect(_focusedRect().top, greaterThanOrEqualTo(70));
    await app.close();
  });
}
