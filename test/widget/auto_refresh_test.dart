import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fixtures.dart';
import '../support/test_app.dart';
import '../support/test_scope.dart';

void main() {
  /// The requests for Tokyo before, during and after three hours in which the
  /// window is not seen.
  Future<(int, int, int)> hide(
    WidgetTester tester,
    TargetPlatform platform,
  ) async {
    final start = tester.binding.clock.now();
    DateTime now() =>
        captured.add(tester.binding.clock.now().difference(start));
    final weather = FixtureWeather(clock: now);
    int requests() => weather.requested.where((name) => name == 'Tokyo').length;
    void change(List<AppLifecycleState> states) =>
        states.forEach(tester.binding.handleAppLifecycleStateChanged);
    Future<void> wait(Duration time) async {
      for (var i = 0; i < time.inMinutes; i++) {
        await tester.pump(const Duration(minutes: 1));
      }
    }

    final app = await TestApp.pump(
      tester,
      size: TestApp.desktop,
      platform: platform,
      weather: weather,
      clock: now,
    );
    await wait(const Duration(minutes: 31));
    final before = requests();

    change([.inactive, .hidden]);
    await wait(const Duration(hours: 3));
    final during = requests() - before;

    // Another window has the focus.
    change([.inactive]);
    await tester.pump();
    final after = requests() - during - before;
    change([.resumed]);
    await app.close();
    return (before, during, after);
  }

  testWidgets('a minimised window needs no new data until it is back', (
    tester,
  ) async {
    expect(await hide(tester, .windows), (1, 0, 1));
  });

  testWidgets('a Mac goes on, for the widgets', (tester) async {
    final (before, during, _) = await hide(tester, .macOS);
    expect(before, 1);
    expect(during, 6);
  });
}
