import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoSlidingSegmentedControl;
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/features/settings/domain/app_settings.dart';
import 'package:tempo_weather_app/features/settings/presentation/settings_notifier.dart';

import '../support/fixtures.dart';
import '../support/real_text.dart';
import '../support/test_app.dart';

void main() {
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    for (final language in [AppLanguage.english, AppLanguage.japanese]) {
      for (final textScale in [1.0, 1.95, 2.5, 3.1]) {
        testWidgets('${platform.name}, ${language.name}: everything can be '
            'read at text size $textScale', (tester) async {
          await loadRoboto(tester);
          for (final location in [
            '/weather/${tokyo.id}',
            '/weather/${tokyo.id}/air-quality',
            '/weather/${tokyo.id}/precipitation',
            '/weather/${tokyo.id}/humidity',
            '/weather/${tokyo.id}/sun-and-moon',
            '/settings',
            '/places',
            '/search',
          ]) {
            final app = await TestApp.pump(
              tester,
              platform: platform,
              // So high that lists build everything in them.
              size: const Size(360, 5000),
              textScale: textScale,
              settings: AppSettings(language: language),
              location: location,
            );
            expect(unreadableTexts(tester), isEmpty, reason: location);
            await app.close();
          }
        });
      }
    }
  }

  testWidgets('the sidebar can be read at any text size', (tester) async {
    await loadRoboto(tester);
    for (final textScale in [1.0, 1.95, 3.1]) {
      final app = await TestApp.pump(
        tester,
        platform: .windows,
        size: const Size(1100, 5000),
        textScale: textScale,
      );
      expect(unreadableTexts(tester), isEmpty, reason: '$textScale');
      await app.close();
    }
  });

  testWidgets('segments become a list once their names do not fit', (
    tester,
  ) async {
    await loadRoboto(tester);
    for (final (platform, segments) in [
      (TargetPlatform.android, find.bySubtype<SegmentedButton<Object>>()),
      (
        TargetPlatform.iOS,
        find.bySubtype<CupertinoSlidingSegmentedControl<Object>>(),
      ),
    ]) {
      for (final (textScale, fits) in [(1.0, true), (2.0, false)]) {
        final app = await TestApp.pump(
          tester,
          platform: platform,
          size: const Size(360, 3000),
          textScale: textScale,
          location: '/settings',
        );
        expect(segments, findsNWidgets(fits ? 3 : 0));
        await tester.tap(find.text('Imperial'));
        await app.settle();
        expect(
          app.scope.read(settingsProvider).unitSystem,
          UnitSystem.imperial,
        );
        await app.close();
      }
    }
  });
}
