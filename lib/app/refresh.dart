import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/features/locations/presentation/device_location_notifier.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_refresher.dart';

extension RefreshWeather on WidgetRef {
  /// Requests new data for everything on the screen and waits until it is
  /// there.
  Future<void> refreshWeather() =>
      read(weatherRefresherProvider).refresh(read(savedPlacesProvider).all);
}

/// Keeps what is on the screen up to date while the app is open, and looks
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
    _lifecycle = AppLifecycleListener(onShow: _refreshOld, onResume: _onResume);
    WidgetsBinding.instance.addPostFrameCallback((_) => _followDevice());
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _onResume() {
    _refreshOld();
    _followDevice();
  }

  void _refreshOld() {
    // The minute timer stood still while the app was in the background.
    ref.invalidate(currentMinuteProvider);
    ref
        .read(weatherRefresherProvider)
        .refreshOld(
          ref.read(savedPlacesProvider).all,
          now: ref.read(clockProvider)(),
          hasReturned: true,
        );
  }

  /// Whether somebody can see the data. On a Mac that includes the widgets,
  /// which live on what the running app stores for them.
  bool get _isSeen =>
      defaultTargetPlatform == .macOS ||
      switch (WidgetsBinding.instance.lifecycleState) {
        null || .resumed || .inactive => true,
        .hidden || .paused || .detached => false,
      };

  void _followDevice() {
    if (!mounted) return;
    unawaited(ref.read(deviceLocationProvider.notifier).follow());
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(currentMinuteProvider, (_, now) {
      if (!_isSeen) return;
      ref
          .read(weatherRefresherProvider)
          .refreshOld(ref.read(savedPlacesProvider).all, now: now);
    });
    return widget.child;
  }
}
