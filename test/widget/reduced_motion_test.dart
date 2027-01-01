import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/app/theme/motion.dart';
import 'package:tempo_weather_app/core/ui/charts/compass_dial.dart';
import 'package:tempo_weather_app/features/weather/presentation/place_bar.dart';

import '../support/fixtures.dart';
import '../support/test_app.dart';

const _channel = BasicMessageChannel<Object?>(
  'tempo/reduced-motion',
  StandardMessageCodec(),
);

void main() {
  for (final platform in [TargetPlatform.macOS, TargetPlatform.windows]) {
    testWidgets('less motion is known on ${platform.name}', (tester) async {
      final messenger = tester.binding.defaultBinaryMessenger
        ..setMockDecodedMessageHandler(_channel, (_) async => true);
      addTearDown(() => messenger.setMockDecodedMessageHandler(_channel, null));
      final app = await TestApp.pump(
        tester,
        size: TestApp.desktop,
        platform: platform,
      );
      bool reduces() =>
          prefersReducedMotion(tester.element(app.dashboard(tokyo)));
      expect(reduces(), isTrue, reason: 'The runner says so at the start.');

      await messenger.handlePlatformMessage(
        _channel.name,
        _channel.codec.encodeMessage(false),
        null,
      );
      await app.settle();
      expect(reduces(), isFalse, reason: 'The setting has changed.');
      await app.close();
    });
  }

  testWidgets('the compass and the dots do not move if nothing should', (
    tester,
  ) async {
    for (final (platform, accessibility) in [
      // How iOS says it, and how all others do.
      (TargetPlatform.iOS, const FakeAccessibilityFeatures(reduceMotion: true)),
      (
        TargetPlatform.android,
        const FakeAccessibilityFeatures(disableAnimations: true),
      ),
    ]) {
      final app = await TestApp.pump(
        tester,
        platform: platform,
        size: const Size(390, 3000),
        accessibility: accessibility,
      );
      final compass = tester.widget<ImplicitlyAnimatedWidget>(
        find.ancestor(
          of: find.byType(CompassDial),
          matching: find.byType(TweenAnimationBuilder<double>),
        ),
      );
      expect(compass.duration, Duration.zero, reason: platform.name);
      final dots = tester.widgetList<AnimatedContainer>(
        find.descendant(
          of: find.byType(PlaceBar),
          matching: find.byType(AnimatedContainer),
        ),
      );
      expect(dots, hasLength(2));
      expect(
        dots.map((dot) => dot.duration),
        everyElement(Duration.zero),
        reason: platform.name,
      );
      await app.close();
    }
  });
}
