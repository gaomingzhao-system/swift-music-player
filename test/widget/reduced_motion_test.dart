import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/app/theme/motion.dart';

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
}
