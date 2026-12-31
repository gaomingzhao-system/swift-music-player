// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'place_suggestions.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What the user has typed into the search field.

@ProviderFor(PlaceQuery)
final placeQueryProvider = PlaceQueryProvider._();

/// What the user has typed into the search field.
final class PlaceQueryProvider extends $NotifierProvider<PlaceQuery, String> {
  /// What the user has typed into the search field.
  PlaceQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'placeQueryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$placeQueryHash();

  @$internal
  @override
  PlaceQuery create() => PlaceQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$placeQueryHash() => r'a0456de9ea57b90d7bdde575bb9370a4966b5855';

/// What the user has typed into the search field.

abstract class _$PlaceQuery extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The places that match the [PlaceQuery].
///
/// Every keystroke starts this provider over, which calls off the request that
/// is still running. Until the new one is done, the previous places stay
/// available as the value of the `AsyncLoading`.

@ProviderFor(placeSuggestions)
final placeSuggestionsProvider = PlaceSuggestionsProvider._();

/// The places that match the [PlaceQuery].
///
/// Every keystroke starts this provider over, which calls off the request that
/// is still running. Until the new one is done, the previous places stay
/// available as the value of the `AsyncLoading`.

final class PlaceSuggestionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Place>>,
          List<Place>,
          FutureOr<List<Place>>
        >
    with $FutureModifier<List<Place>>, $FutureProvider<List<Place>> {
  /// The places that match the [PlaceQuery].
  ///
  /// Every keystroke starts this provider over, which calls off the request that
  /// is still running. Until the new one is done, the previous places stay
  /// available as the value of the `AsyncLoading`.
  PlaceSuggestionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'placeSuggestionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$placeSuggestionsHash();

  @$internal
  @override
  $FutureProviderElement<List<Place>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Place>> create(Ref ref) {
    return placeSuggestions(ref);
  }
}

String _$placeSuggestionsHash() => r'9fc392bcb9cf13c1c557b64febbbc2f5d943dbeb';
