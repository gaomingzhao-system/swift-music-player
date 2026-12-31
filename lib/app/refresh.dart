import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/features/locations/presentation/device_location_notifier.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_refresher.dart';

extension RefreshWeather on WidgetRef {
  /// Requests new data for the selected place and waits until it is there.
  Future<void> refreshWeather() =>
      read(weatherRefresherProvider)
          .refresh([?read(savedPlacesProvider).selected]);
}

/// Keeps the forecast on screen up to date while the app is open, and looks
/// where the device is whenever the user comes back.
class const AutoRefresh({required final Widget child, super.key})
    extends ConsumerStatefulWidget {
  @override
  ConsumerState<AutoRefresh> createState() => _AutoRefreshState();
}

class _AutoRefreshState extends ConsumerState<AutoRefresh> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _onResume);
    WidgetsBinding.instance.addPostFrameCallback((_) => _followDevice());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _onResume() {
    // The minute timer stood still while the app was in the background.
    ref.invalidate(currentMinuteProvider);
    _followDevice();
  }

  void _followDevice() {
    if (!mounted) return;
    unawaited(ref.read(deviceLocationProvider.notifier).follow());
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(currentMinuteProvider, (_, now) {
      ref.read(weatherRefresherProvider).refreshOld([
        ?ref.read(savedPlacesProvider).selected,
      ], now: now);
    });
    return widget.child;
  }
}
