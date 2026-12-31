// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'device_location_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Keeps the place that follows the device up to date.

@ProviderFor(DeviceLocationNotifier)
final deviceLocationProvider = DeviceLocationNotifierProvider._();

/// Keeps the place that follows the device up to date.
final class DeviceLocationNotifierProvider
    extends $NotifierProvider<DeviceLocationNotifier, DeviceLocation> {
  /// Keeps the place that follows the device up to date.
  DeviceLocationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceLocationProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceLocationNotifierHash();

  @$internal
  @override
  DeviceLocationNotifier create() => DeviceLocationNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeviceLocation value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeviceLocation>(value),
    );
  }
}

String _$deviceLocationNotifierHash() =>
    r'a8e736d903ea0b52b4b857ed064d448de906ef90';

/// Keeps the place that follows the device up to date.

abstract class _$DeviceLocationNotifier extends $Notifier<DeviceLocation> {
  DeviceLocation build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DeviceLocation, DeviceLocation>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DeviceLocation, DeviceLocation>,
              DeviceLocation,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
