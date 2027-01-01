import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/features/locations/data/geolocator_device_locator.dart';
import 'package:tempo_weather_app/features/locations/data/system_place_namer.dart';
import 'package:tempo_weather_app/features/locations/domain/device_locator.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/presentation/saved_places_notifier.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';

part 'device_location_notifier.g.dart';

/// How the search for the device is going.
sealed class const DeviceLocation();

/// Nothing is wrong and nothing is running.
final class const DeviceLocationIdle() extends DeviceLocation;

final class const DeviceLocationSearching() extends DeviceLocation;

final class const DeviceLocationFailed(final LocationProblem problem)
    extends DeviceLocation;

/// Keeps the place that follows the device up to date.
@Riverpod(keepAlive: true)
class DeviceLocationNotifier extends _$DeviceLocationNotifier {
  @override
  DeviceLocation build() => const DeviceLocationIdle();

  /// Locates the device because the user asked for it.
  ///
  /// Returns the place, or null after a failure, which is then in the state.
  Future<Place?> locate() => _locate(mayAsk: true);

  /// Looks whether the device has moved, without bothering the user.
  Future<void> follow() async {
    if (!ref.read(savedPlacesProvider).followsDevice) return;
    await _locate(mayAsk: false);
  }

  Future<Place?> _locate({required bool mayAsk}) async {
    if (state is DeviceLocationSearching) return null;
    state = const DeviceLocationSearching();
    final fix = await ref.read(deviceLocatorProvider).locate(mayAsk: mayAsk);
    if (!ref.mounted) return null;
    switch (fix) {
      case DeviceNotFound(:final problem):
        state = DeviceLocationFailed(problem);
        return null;
      case DeviceFound(:final latitude, :final longitude):
        final place = await _placeAt(latitude, longitude);
        if (!ref.mounted) return null;
        state = const DeviceLocationIdle();
        // The user may have removed the place while this was running.
        final isWanted = mayAsk || ref.read(savedPlacesProvider).followsDevice;
        if (!isWanted) return null;
        ref.read(savedPlacesProvider.notifier).setDevice(place);
        return place;
    }
  }

  Future<Place> _placeAt(double latitude, double longitude) async {
    final known = ref.read(savedPlacesProvider).device;
    final name = await ref
        .read(placeNamerProvider)
        .nameOf(
          latitude: latitude,
          longitude: longitude,
          language: ref.read(appLocaleProvider).languageCode,
        );
    // Offline nobody knows the name. The old one is right if nothing moved.
    if (name == null &&
        known?.latitude == latitude &&
        known?.longitude == longitude) {
      return known!;
    }
    return Place(
      id: Place.deviceId,
      name: name?.name ?? '',
      latitude: latitude,
      longitude: longitude,
      region: name?.region,
      country: name?.country,
      countryCode: name?.countryCode,
    );
  }
}
