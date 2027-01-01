// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'open_meteo_place_search.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(placeSearch)
final placeSearchProvider = PlaceSearchProvider._();

final class PlaceSearchProvider
    extends $FunctionalProvider<PlaceSearch, PlaceSearch, PlaceSearch>
    with $Provider<PlaceSearch> {
  PlaceSearchProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'placeSearchProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$placeSearchHash();

  @$internal
  @override
  $ProviderElement<PlaceSearch> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PlaceSearch create(Ref ref) {
    return placeSearch(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlaceSearch value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlaceSearch>(value),
    );
  }
}

String _$placeSearchHash() => r'e5936aa81e7bfba84f406ee9c17a47806bb74ed2';
