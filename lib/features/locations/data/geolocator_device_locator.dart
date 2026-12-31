import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/features/locations/domain/device_locator.dart';

part 'geolocator_device_locator.g.dart';

final class const GeolocatorDeviceLocator() implements DeviceLocator {
  static const _timeLimit = Duration(seconds: 15);
  static const _lastKnownTimeLimit = Duration(seconds: 3);

  @override
  Future<DeviceFix> locate({required bool mayAsk}) async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return const DeviceNotFound(.turnedOff);
      }
      var permission = await Geolocator.checkPermission();
      if (permission == .denied && mayAsk) {
        permission = await Geolocator.requestPermission();
      }
      switch (permission) {
        case .denied:
          return const DeviceNotFound(.denied);
        case .deniedForever:
          return const DeviceNotFound(.deniedForever);
        // Linux has no permission to check. The desktop asks by itself once
        // the position is read.
        case .whileInUse || .always || .unableToDetermine:
          final position = await _position();
          return DeviceFound(
            latitude: _rounded(position.latitude),
            longitude: _rounded(position.longitude),
          );
      }
    } on LocationServiceDisabledException {
      return const DeviceNotFound(.turnedOff);
    } on PermissionDeniedException {
      return const DeviceNotFound(.denied);
    } on Object {
      // Among others: a timeout, no location service on this Linux system and
      // methods a platform does not implement.
      return const DeviceNotFound(.unavailable);
    }
  }

  static Future<Position> _position() async {
    try {
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: .low,
          timeLimit: _timeLimit,
        ),
      ).timeout(_timeLimit);
    } on TimeoutException {
      // Yesterday's position still makes a better forecast than none. A Linux
      // system without a location service never answers this question either.
      final last = await Geolocator.getLastKnownPosition().timeout(
        _lastKnownTimeLimit,
      );
      return last ?? (throw const _NoFix());
    }
  }

  /// About one kilometre: finer than any forecast, coarser than an address.
  static double _rounded(double degrees) => (degrees * 100).round() / 100;

  @override
  Future<void> openSettings(LocationProblem problem) async {
    try {
      switch (problem) {
        case .turnedOff:
          await Geolocator.openLocationSettings();
        case .denied || .deniedForever || .unavailable:
          await Geolocator.openAppSettings();
      }
    } on Object {
      // Not every desktop has such a page. The prompt already says where to
      // look, so there is nothing to add.
    }
  }
}

final class const _NoFix() implements Exception;

@Riverpod(keepAlive: true)
DeviceLocator deviceLocator(Ref ref) => const GeolocatorDeviceLocator();
