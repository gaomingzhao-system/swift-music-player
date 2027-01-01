// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'car_display.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(carDisplay)
final carDisplayProvider = CarDisplayProvider._();

final class CarDisplayProvider
    extends $FunctionalProvider<CarDisplay, CarDisplay, CarDisplay>
    with $Provider<CarDisplay> {
  CarDisplayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'carDisplayProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$carDisplayHash();

  @$internal
  @override
  $ProviderElement<CarDisplay> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CarDisplay create(Ref ref) {
    return carDisplay(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CarDisplay value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CarDisplay>(value),
    );
  }
}

String _$carDisplayHash() => r'0502618f5b4567939a408adec388cecc3c5e9c7f';
