import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/ui/ambient_clock.dart';

void main() {
  late ValueListenable<double> clock;
  var paints = 0;

  Widget page({
    bool isFast = false,
    bool isCovered = false,
    bool prefersLess = false,
  }) => MediaQuery(
    data: MediaQueryData(disableAnimations: prefersLess),
    child: TickerMode(
      enabled: !isCovered,
      child: Builder(
        builder: (context) => CustomPaint(
          painter: _Painter(
            clock = AmbientClock.of(context, isFast: isFast),
            () => paints++,
          ),
        ),
      ),
    ),
  );

  /// One second on a display with 120 frames a second.
  Future<void> second(WidgetTester tester, {Widget? rebuild}) async {
    paints = 0;
    for (var frame = 0; frame < 120; frame++) {
      if (rebuild != null) await tester.pumpWidget(rebuild);
      await tester.pump(const Duration(microseconds: 8333));
    }
  }

  testWidgets('moves slow things 30 times a second and rain 60 times', (
    tester,
  ) async {
    for (final (isFast, steps) in [(false, 30), (true, 60)]) {
      await tester.pumpWidget(page(isFast: isFast));
      final start = clock.value;
      await second(tester);
      expect(paints, closeTo(steps, 2));
      expect(clock.value - start, closeTo(1, 0.05));
    }
  });

  testWidgets('needs no frames in between', (tester) async {
    await tester.pumpWidget(page());
    expect(tester.binding.hasScheduledFrame, isFalse);
    await tester.pump(const Duration(milliseconds: 25));
    expect(tester.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('keeps time while its painters are replaced', (tester) async {
    await tester.pumpWidget(page());
    final start = clock.value;
    await second(tester, rebuild: page());
    expect(clock.value - start, closeTo(1, 0.05));
  });

  testWidgets('stands still where motion is not seen or not wanted', (
    tester,
  ) async {
    for (final widget in [page(isCovered: true), page(prefersLess: true)]) {
      await tester.pumpWidget(widget);
      final start = clock.value;
      await second(tester);
      expect((clock.value, paints), (start, 0));
    }
    expect(clock.value, 0);
  });

  testWidgets('rests below a sheet and goes on from there', (tester) async {
    final navigator = GlobalKey<NavigatorState>();
    final widget = WidgetsApp(
      navigatorKey: navigator,
      color: const Color(0xFF000000),
      pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
        settings: settings,
        pageBuilder: (context, _, _) => builder(context),
      ),
      home: page(),
    );
    await tester.pumpWidget(widget);
    await second(tester);
    final start = clock.value;
    expect(start, greaterThan(0));

    navigator.currentState!.push(
      RawDialogRoute<void>(pageBuilder: (_, _, _) => const SizedBox()),
    );
    await tester.pump();
    expect(clock.value, start);
    await second(tester);
    await second(tester);
    expect((clock.value, paints), (start, 0));

    navigator.currentState!.pop();
    await tester.pump();
    expect(clock.value, start);
    await second(tester);
    expect(clock.value - start, closeTo(1, 0.05));
  });

  testWidgets('rests while the app is out of sight', (tester) async {
    final binding = tester.binding;
    await tester.pumpWidget(page());
    await second(tester);
    final start = clock.value;
    binding
      ..handleAppLifecycleStateChanged(.inactive)
      ..handleAppLifecycleStateChanged(.hidden);
    await binding.delayed(const Duration(minutes: 5));
    expect(binding.hasScheduledFrame, isFalse);
    binding
      ..handleAppLifecycleStateChanged(.inactive)
      ..handleAppLifecycleStateChanged(.resumed);
    await second(tester);
    expect(clock.value - start, closeTo(1, 0.05));
  });
}

class _Painter(ValueListenable<double> clock, final VoidCallback onPaint)
    extends CustomPainter {
  this : super(repaint: clock);

  @override
  void paint(Canvas canvas, Size size) => onPaint();

  @override
  bool shouldRepaint(_Painter oldDelegate) => false;
}
