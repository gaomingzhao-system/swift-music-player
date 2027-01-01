import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:geolocator/geolocator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/features/locations/domain/device_locator.dart';

part 'geolocator_device_locator.g.dart';

final class const GeolocatorDeviceLocator(final Clock _clock)
    implements DeviceLocator {
  static const _timeLimit = Duration(seconds: 15);

  /// The limit if there is an older position to fall back on.
  static const _shortTimeLimit = Duration(seconds: 5);

  /// How long ago the last known position may be to pass for the present one.
  static const _recent = Duration(minutes: 5);

  @override
  Future<DeviceFix> locate({required bool mayAsk}) async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return const DeviceNotFound(.turnedOff);
      }
      var permission = await Geolocator.checkPermission();
      if (permission == .denied && mayAsk) {
        permission = await _requestPermission();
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

  /// Shows the system's prompt and waits for the answer.
  ///
  /// Android can call the prompt off without one, for example when the screen
  /// is turned. The plugin then stays silent, but the app becomes active again.
  static Future<LocationPermission> _requestPermission() async {
    final isBack = Completer<void>();
    final lifecycle = AppLifecycleListener(
      onResume: () {
        if (!isBack.isCompleted) isBack.complete();
      },
    );
    try {
      return await Future.any([
        Geolocator.requestPermission(),
        if (defaultTargetPlatform == .android)
          isBack.future
              // A real answer arrives first.
              .then((_) => Future<void>.delayed(const Duration(seconds: 1)))
              .then((_) => Geolocator.checkPermission()),
      ]);
    } finally {
      lifecycle.dispose();
    }
  }

  /// Where the device is, or else where it was last seen.
  ///
  /// The last known position comes first. It costs nothing, and where the user
  /// grants an approximate location only, iOS does not offer a newer one for
  /// minutes.
  Future<Position> _position() async {
    final last = await _lastKnownPosition();
    if (last != null && _clock().difference(last.timestamp).abs() < _recent) {
      return last;
    }
    final timeLimit = last == null ? _timeLimit : _shortTimeLimit;
    try {
      return await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: .low,
          timeLimit: timeLimit,
        ),
      ).timeout(timeLimit);
    } on TimeoutException {
      // Yesterday's position still makes a better forecast than none.
      return last ?? (throw const _NoFix());
    }
  }

  static Future<Position?> _lastKnownPosition() async {
    try {
      // A Linux system without a location service never answers.
      return await Geolocator.getLastKnownPosition().timeout(
        const Duration(seconds: 3),
      );
    } on Object {
      // Whatever is wrong, asking for the present position tells more.
      return null;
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
DeviceLocator deviceLocator(Ref ref) =>
    GeolocatorDeviceLocator(ref.watch(clockProvider));
