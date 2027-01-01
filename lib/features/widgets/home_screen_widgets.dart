import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/platform/macos_bridge.dart';

part 'home_screen_widgets.g.dart';

/// The widgets outside of the app, wherever the system puts them.
abstract interface class HomeScreenWidgets {
  /// Makes all of them show [snapshot], or nothing if it is null.
  Future<void> show(String? snapshot);
}

/// Stores the snapshot where the native widgets look for it.
final class const NativeHomeScreenWidgets() implements HomeScreenWidgets {
  /// Shared by the app and its widgets on iOS and macOS.
  static const appGroup = 'group.com.example.tempoweather';

  static const _key = 'weather';

  @override
  Future<void> show(String? snapshot) async {
    // `home_widget` covers iOS and Android only.
    if (defaultTargetPlatform == .macOS) {
      return await const MacosBridge().saveWidget(snapshot);
    }
    await HomeWidget.saveWidgetData(_key, snapshot, appGroupId: appGroup);
    await HomeWidget.updateWidget(
      iOSName: 'TempoWeatherWidget',
      qualifiedAndroidName:
          'com.example.tempoweather.widget.WeatherWidgetReceiver',
    );
  }
}

@Riverpod(keepAlive: true)
HomeScreenWidgets homeScreenWidgets(Ref ref) => const NativeHomeScreenWidgets();
