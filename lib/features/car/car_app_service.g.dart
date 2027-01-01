// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'car_app_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Runs the app on the display of a car.
///
/// It needs neither a window nor a widget: a car may start the app while the
/// phone stays locked. Everything it shows comes from the same providers as
/// the interface on the phone.

@ProviderFor(CarAppService)
final carAppServiceProvider = CarAppServiceProvider._();

/// Runs the app on the display of a car.
///
/// It needs neither a window nor a widget: a car may start the app while the
/// phone stays locked. Everything it shows comes from the same providers as
/// the interface on the phone.
final class CarAppServiceProvider
    extends $NotifierProvider<CarAppService, void> {
  /// Runs the app on the display of a car.
  ///
  /// It needs neither a window nor a widget: a car may start the app while the
  /// phone stays locked. Everything it shows comes from the same providers as
  /// the interface on the phone.
  CarAppServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'carAppServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$carAppServiceHash();

  @$internal
  @override
  CarAppService create() => CarAppService();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$carAppServiceHash() => r'9fb3e28b60191a33f6c2f8a282e0b25b1f0f2551';

/// Runs the app on the display of a car.
///
/// It needs neither a window nor a widget: a car may start the app while the
/// phone stays locked. Everything it shows comes from the same providers as
/// the interface on the phone.

abstract class _$CarAppService extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
