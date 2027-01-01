import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tempo_weather_app/features/locations/data/geolocator_device_locator.dart';
import 'package:tempo_weather_app/features/locations/domain/device_locator.dart';

final _now = DateTime.utc(2026, 12, 31, 12);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  DeviceFix? locate(
    _FakeGeolocator device, {
    Duration wait = .zero,

    /// Happens while the prompt is open.
    VoidCallback? meanwhile,
  }) => fakeAsync((async) {
    GeolocatorPlatform.instance = device;
    DeviceFix? fix;
    unawaited(
      GeolocatorDeviceLocator(() => _now)
          .locate(mayAsk: true)
          .then((value) => fix = value),
    );
    async.flushMicrotasks();
    meanwhile?.call();
    async.elapse(wait);
    return fix;
  });

  test('rounds the position to about a kilometre', () {
    final fix = locate(
      _FakeGeolocator(
        current: () async => _position(35.68951, 139.69171),
        last: () async => null,
      ),
    );
    expect(
      fix,
      isA<DeviceFound>()
          .having((fix) => fix.latitude, 'latitude', 35.69)
          .having((fix) => fix.longitude, 'longitude', 139.69),
    );
  });

  test('takes the last known position at once if it is recent', () {
    final device = _FakeGeolocator(
      last: () async => _position(51.5, -0.13, minutesAgo: 4),
    );
    expect(locate(device), _foundAt(51.5));
  });

  test('prefers the present position to an old one', () {
    final device = _FakeGeolocator(
      last: () async => _position(51.5, -0.13, minutesAgo: 6),
      current: () => Future.delayed(
        const Duration(seconds: 4),
        () => _position(48.85, 2.35),
      ),
    );
    expect(locate(device, wait: const Duration(seconds: 3)), isNull);
    expect(locate(device, wait: const Duration(seconds: 4)), _foundAt(48.85));
  });

  test('falls back to the old one after a few seconds', () {
    final device = _FakeGeolocator(
      last: () async => _position(51.5, -0.13, minutesAgo: 6),
    );
    expect(locate(device, wait: const Duration(seconds: 4)), isNull);
    expect(locate(device, wait: const Duration(seconds: 5)), _foundAt(51.5));
  });

  test('gives up where the location service never answers', () {
    expect(
      locate(_FakeGeolocator(), wait: const Duration(seconds: 20)),
      _notFound(.unavailable),
    );
  });

  group('a prompt that Android calls off', () {
    _FakeGeolocator prompting({required LocationPermission granted}) {
      var hasAsked = false;
      return _FakeGeolocator(
        check: () => hasAsked ? granted : .denied,
        // The plugin never answers.
        request: () {
          hasAsked = true;
          return Completer<LocationPermission>().future;
        },
        last: () async => _position(51.5, -0.13),
      );
    }

    void leaveAndComeBack() =>
        [AppLifecycleState.inactive, AppLifecycleState.resumed].forEach(
          TestWidgetsFlutterBinding.instance.handleAppLifecycleStateChanged,
        );

    setUp(() => debugDefaultTargetPlatformOverride = .android);
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('ends the search when the app is back', () {
      const moment = Duration(seconds: 1);
      expect(
        locate(
          prompting(granted: .denied),
          meanwhile: leaveAndComeBack,
          wait: moment,
        ),
        _notFound(.denied),
      );
      expect(
        locate(
          prompting(granted: .whileInUse),
          meanwhile: leaveAndComeBack,
          wait: moment,
        ),
        _foundAt(51.5),
      );
    });

    test('is waited for while it may still be open', () {
      expect(
        locate(prompting(granted: .denied), wait: const Duration(minutes: 10)),
        isNull,
      );
    });
  });

  test('says why there is no position', () {
    expect(locate(_FakeGeolocator(isEnabled: false)), _notFound(.turnedOff));
    expect(locate(_FakeGeolocator(permission: .denied)), _notFound(.denied));
    expect(
      locate(_FakeGeolocator(permission: .deniedForever)),
      _notFound(.deniedForever),
    );
    expect(
      locate(
        _FakeGeolocator(
          last: () => throw UnimplementedError(),
          current: () => throw UnimplementedError(),
        ),
      ),
      _notFound(.unavailable),
    );
  });
}

Matcher _foundAt(double latitude) =>
    isA<DeviceFound>().having((fix) => fix.latitude, 'latitude', latitude);

Matcher _notFound(LocationProblem problem) =>
    isA<DeviceNotFound>().having((fix) => fix.problem, 'problem', problem);

Position _position(double latitude, double longitude, {int minutesAgo = 0}) =>
    .new(
      latitude: latitude,
      longitude: longitude,
      timestamp: _now.subtract(Duration(minutes: minutesAgo)),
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
  final LocationPermission Function()? check,
  final Future<LocationPermission> Function()? request,
  final Future<Position> Function()? current,
  final Future<Position?> Function()? last,
}) extends GeolocatorPlatform {
  @override
  Future<bool> isLocationServiceEnabled() async => isEnabled;

  @override
  Future<LocationPermission> checkPermission() async =>
      check?.call() ?? permission;

  @override
  Future<LocationPermission> requestPermission() async =>
      await request?.call() ?? permission;

  @override
  Future<Position> getCurrentPosition({LocationSettings? locationSettings}) =>
      current?.call() ?? Completer<Position>().future;

  @override
  Future<Position?> getLastKnownPosition({bool forceLocationManager = false}) =>
      last?.call() ?? Completer<Position?>().future;
}
