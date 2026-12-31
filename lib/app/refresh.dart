import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/features/air_quality/presentation/air_quality_notifier.dart';
import 'package:tempo_weather_app/features/locations/presentation/device_location_notifier.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/settings/presentation/settings_notifier.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_notifier.dart';

extension RefreshWeather on WidgetRef {
  /// Requests new data for the selected place and waits until it is there.
  Future<void> refreshWeather() async {
    final place = read(savedPlacesProvider).selected;
    if (place == null) return;
    await [
      read(weatherProvider(place).notifier).refresh(),
      read(airQualityProvider(place).notifier).refresh(),
    ].wait;
  }
}

/// Keeps the forecast on screen up to date while the app is open, and looks
/// where the device is whenever the user comes back.
class const AutoRefresh({required final Widget child, super.key})
    extends ConsumerStatefulWidget {
  @override
  ConsumerState<AutoRefresh> createState() => _AutoRefreshState();
}

class _AutoRefreshState extends ConsumerState<AutoRefresh> {
  /// The pause after a refresh that failed.
  static const _patience = Duration(minutes: 5);

  late final AppLifecycleListener _lifecycle;
  DateTime? _lastAttempt;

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

  void _refreshIfOld(DateTime now) {
    final maxAge = ref.read(settingsProvider).refreshInterval.duration;
    final place = ref.read(savedPlacesProvider).selected;
    if (maxAge == null || place == null) return;
    final fetchedAt = ref.read(weatherProvider(place)).value?.fetchedAt;
    if (fetchedAt == null || now.difference(fetchedAt) < maxAge) return;
    if (_lastAttempt case final last? when now.difference(last) < _patience) {
      return;
    }
    _lastAttempt = now;
    unawaited(ref.refreshWeather());
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(currentMinuteProvider, (_, now) => _refreshIfOld(now));
    return widget.child;
  }
}
