// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'weather_widget_sync.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What the widgets should show: the selected place, or null as long as there
/// is no forecast for it.

@ProviderFor(weatherWidgetSnapshot)
final weatherWidgetSnapshotProvider = WeatherWidgetSnapshotProvider._();

/// What the widgets should show: the selected place, or null as long as there
/// is no forecast for it.

final class WeatherWidgetSnapshotProvider
    extends
        $FunctionalProvider<
          WeatherWidgetSnapshot?,
          WeatherWidgetSnapshot?,
          WeatherWidgetSnapshot?
        >
    with $Provider<WeatherWidgetSnapshot?> {
  /// What the widgets should show: the selected place, or null as long as there
  /// is no forecast for it.
  WeatherWidgetSnapshotProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weatherWidgetSnapshotProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$weatherWidgetSnapshotHash();

  @$internal
  @override
  $ProviderElement<WeatherWidgetSnapshot?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WeatherWidgetSnapshot? create(Ref ref) {
    return weatherWidgetSnapshot(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WeatherWidgetSnapshot? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WeatherWidgetSnapshot?>(value),
    );
  }
}

String _$weatherWidgetSnapshotHash() =>
    r'1d375ff6838801ef8b5cf3c267681121d516f6bc';

/// Passes every change on to the widgets: new data, another place, other units
/// or another language.
///
/// Runs for as long as something listens to it.

@ProviderFor(weatherWidgetSync)
final weatherWidgetSyncProvider = WeatherWidgetSyncProvider._();

/// Passes every change on to the widgets: new data, another place, other units
/// or another language.
///
/// Runs for as long as something listens to it.

final class WeatherWidgetSyncProvider
    extends $FunctionalProvider<void, void, void>
    with $Provider<void> {
  /// Passes every change on to the widgets: new data, another place, other units
  /// or another language.
  ///
  /// Runs for as long as something listens to it.
  WeatherWidgetSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weatherWidgetSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$weatherWidgetSyncHash();

  @$internal
  @override
  $ProviderElement<void> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  void create(Ref ref) {
    return weatherWidgetSync(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$weatherWidgetSyncHash() => r'aae85ed5feddb29baad7dbfa0b879df425daa037';
