import 'dart:async';

import 'package:tempo_weather_app/core/network/api_failure.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/core/network/snapshot.dart';
import 'package:tempo_weather_app/features/locations/domain/device_locator.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/locations/domain/place_namer.dart';
import 'package:tempo_weather_app/features/locations/domain/place_search.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_repository.dart';

/// Answers requests with [answer], a little later.
final class FakeWeatherRepository({
  required var Result<Snapshot<WeatherReport>> Function(int request) answer,

  /// What is on disk.
  final Snapshot<WeatherReport>? _disk,

  /// What is in memory already.
  final Snapshot<WeatherReport>? _memory,
}) implements WeatherRepository {
  static const diskTime = Duration(milliseconds: 5);
  static const networkTime = Duration(milliseconds: 100);

  int requests = 0;

  @override
  Snapshot<WeatherReport>? peek(Place place) => _memory;

  @override
  Future<Snapshot<WeatherReport>?> cached(Place place) =>
      Future.delayed(diskTime, () => _disk);

  @override
  Future<Result<Snapshot<WeatherReport>>> fetch(Place place) {
    final request = ++requests;
    return Future.delayed(networkTime, () => answer(request));
  }
}

final class FakeDeviceLocator(var DeviceFix fix) implements DeviceLocator {
  final List<bool> mayAsk = [];
  final List<LocationProblem> opened = [];

  /// How long it takes to find the device.
  Duration delay = .zero;

  @override
  Future<DeviceFix> locate({required bool mayAsk}) async {
    this.mayAsk.add(mayAsk);
    if (delay > .zero) await Future<void>.delayed(delay);
    return fix;
  }

  @override
  Future<void> openSettings(LocationProblem problem) async =>
      opened.add(problem);
}

final class FakePlaceNamer(var PlaceName? name) implements PlaceNamer {
  @override
  Future<PlaceName?> nameOf({
    required double latitude,
    required double longitude,
    required String language,
  }) async => name;
}

/// Finds [places] after [delay], unless it [isOffline].
final class FakePlaceSearch({
  final List<Place> places = const [],
  final Duration delay = Duration.zero,
}) implements PlaceSearch {
  bool isOffline = false;
  final List<String> queries = [];
  final List<String> cancelled = [];

  @override
  Future<Result<List<Place>>> search(
    String query, {
    required String language,
    required Future<void> cancelled,
  }) {
    queries.add(query);
    var isDone = false;
    unawaited(
      cancelled.then((_) {
        if (!isDone) this.cancelled.add(query);
      }),
    );
    return Future.delayed(delay, () {
      isDone = true;
      if (isOffline) return const Failure(UnreachableFailure());
      return Success([
        for (final place in places)
          if (place.name.toLowerCase().startsWith(query.toLowerCase())) place,
      ]);
    });
  }
}
