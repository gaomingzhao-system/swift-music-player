import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tempo_weather_app/features/car/templates/android_auto_display.dart';
import 'package:tempo_weather_app/features/car/templates/car_page.dart';
import 'package:tempo_weather_app/features/car/templates/carplay_display.dart';

part 'car_display.g.dart';

/// The display of a car.
///
/// `flutter_carplay` has separate APIs for CarPlay and Android Auto. This is
/// what the app needs of both, in terms of a [CarPage].
abstract interface class CarDisplay {
  /// Calls [onChange] when the app appears on the display of a car and when it
  /// leaves it, starting with the present state.
  void watch(ValueChanged<bool> onChange);

  /// Shows [page] as the first page, or updates it there.
  ///
  /// Its header has a button named [refreshLabel]. A row that belongs to a
  /// place calls [onOpen] with the ID of the place.
  Future<void> showOverview(
    CarPage page, {
    required String refreshLabel,
    required VoidCallback onRefresh,
    required Future<void> Function(String placeId) onOpen,
  });

  /// Puts [page] on top of the overview.
  Future<void> open(CarPage page);

  /// Updates the page that was opened last. Returns false if the driver has
  /// left it.
  Future<bool> update(CarPage page);
}

/// What `flutter_carplay` cannot do, implemented in `CarRefreshButton.swift`
/// and `CarChannel.kt`.
final class CarChannel() {
  static const _channel = MethodChannel('tempo/car');

  /// Puts a button into the header of the first page, which has to be there.
  Future<void> addRefreshButton(String label, VoidCallback onRefresh) {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'refresh') onRefresh();
    });
    return _channel.invokeMethod('showRefreshButton', label);
  }

  /// Whether Android Auto shows the app at this moment.
  Future<bool> isConnected() async =>
      await _channel.invokeMethod<bool>('isConnected') ?? false;
}

@Riverpod(keepAlive: true)
CarDisplay carDisplay(Ref ref) => defaultTargetPlatform == .iOS
    ? CarPlayDisplay(CarChannel())
    : AndroidAutoDisplay(CarChannel());
