// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'places_document.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the saved places are kept.

@ProviderFor(placesDocument)
final placesDocumentProvider = PlacesDocumentProvider._();

/// Where the saved places are kept.

final class PlacesDocumentProvider
    extends
        $FunctionalProvider<
          StoredDocument<SavedPlaces>,
          StoredDocument<SavedPlaces>,
          StoredDocument<SavedPlaces>
        >
    with $Provider<StoredDocument<SavedPlaces>> {
  /// Where the saved places are kept.
  PlacesDocumentProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'placesDocumentProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$placesDocumentHash();

  @$internal
  @override
  $ProviderElement<StoredDocument<SavedPlaces>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  StoredDocument<SavedPlaces> create(Ref ref) {
    return placesDocument(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StoredDocument<SavedPlaces> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StoredDocument<SavedPlaces>>(value),
    );
  }
}

String _$placesDocumentHash() => r'bb498d620afee65ad96a79ee773b8e0b0713a291';
