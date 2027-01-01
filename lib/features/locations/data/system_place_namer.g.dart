// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'system_place_namer.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(placeNamer)
final placeNamerProvider = PlaceNamerProvider._();

final class PlaceNamerProvider
    extends $FunctionalProvider<PlaceNamer, PlaceNamer, PlaceNamer>
    with $Provider<PlaceNamer> {
  PlaceNamerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'placeNamerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$placeNamerHash();

  @$internal
  @override
  $ProviderElement<PlaceNamer> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PlaceNamer create(Ref ref) {
    return placeNamer(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlaceNamer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlaceNamer>(value),
    );
  }
}

String _$placeNamerHash() => r'76d54904a2f83826c51f2c519ed0ebce1efb0702';
