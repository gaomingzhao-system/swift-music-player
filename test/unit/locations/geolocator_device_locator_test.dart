import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tempo_weather_app/features/locations/data/geolocator_device_locator.dart';
import 'package:tempo_weather_app/features/locations/domain/device_locator.dart';

void main() {
  DeviceFix? locate(_FakeGeolocator device, {Duration wait = .zero}) =>
      fakeAsync((async) {
        GeolocatorPlatform.instance = device;
        DeviceFix? fix;
        unawaited(
          const GeolocatorDeviceLocator()
              .locate(mayAsk: true)
              .then((value) => fix = value),
        );
        async.elapse(wait);
        return fix;
      });

  test('rounds the position to about a kilometre', () {
    final fix = locate(
      _FakeGeolocator(current: () async => _position(35.68951, 139.69171)),
    );
    expect(
      fix,
      isA<DeviceFound>()
          .having((fix) => fix.latitude, 'latitude', 35.69)
          .having((fix) => fix.longitude, 'longitude', 139.69),
    );
  });

  test('falls back to the last known position', () {
    final device = _FakeGeolocator(last: () async => _position(51.5, -0.13));
    expect(locate(device, wait: const Duration(seconds: 14)), isNull);
    expect(
      locate(device, wait: const Duration(seconds: 16)),
      isA<DeviceFound>().having((fix) => fix.latitude, 'latitude', 51.5),
    );
  });

  test('gives up where the location service never answers', () {
    expect(
      locate(_FakeGeolocator(), wait: const Duration(seconds: 20)),
      _notFound(.unavailable),
    );
  });

  test('says why there is no position', () {
    expect(locate(_FakeGeolocator(isEnabled: false)), _notFound(.turnedOff));
    expect(locate(_FakeGeolocator(permission: .denied)), _notFound(.denied));
    expect(
      locate(_FakeGeolocator(permission: .deniedForever)),
      _notFound(.deniedForever),
    );
    expect(
      locate(_FakeGeolocator(current: () => throw UnimplementedError())),
      _notFound(.unavailable),
    );
  });
}

Matcher _notFound(LocationProblem problem) =>
    isA<DeviceNotFound>().having((fix) => fix.problem, 'problem', problem);

Position _position(double latitude, double longitude) => .new(
  latitude: latitude,
  longitude: longitude,
  timestamp: .utc(2026, 12, 31),
  accuracy: 1000,
  altitude: 0,
  altitudeAccuracy: 0,
  heading: 0,
  headingAccuracy: 0,
  speed: 0,
  speedAccuracy: 0,
);

/// A device whose location service answers nothing it was not given.
class _FakeGeolocator({
  final bool isEnabled = true,
  final LocationPermission permission = .whileInUse,
  final Future<Position> Function()? current,
  final Future<Position?> Function()? last,
}) extends GeolocatorPlatform {
  @override
  Future<bool> isLocationServiceEnabled() async => isEnabled;

  @override
  Future<LocationPermission> checkPermission() async => permission;

  @override
  Future<LocationPermission> requestPermission() async => permission;

  @override
  Future<Position> getCurrentPosition({LocationSettings? locationSettings}) =>
      current?.call() ?? Completer<Position>().future;

  @override
  Future<Position?> getLastKnownPosition({bool forceLocationManager = false}) =>
      last?.call() ?? Completer<Position?>().future;
}
