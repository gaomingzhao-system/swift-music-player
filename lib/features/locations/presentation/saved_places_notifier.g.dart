// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'saved_places_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The places as they were on disk. `bootstrap()` replaces this provider.

@ProviderFor(initialPlaces)
final initialPlacesProvider = InitialPlacesProvider._();

/// The places as they were on disk. `bootstrap()` replaces this provider.

final class InitialPlacesProvider
    extends $FunctionalProvider<SavedPlaces, SavedPlaces, SavedPlaces>
    with $Provider<SavedPlaces> {
  /// The places as they were on disk. `bootstrap()` replaces this provider.
  InitialPlacesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'initialPlacesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$initialPlacesHash();

  @$internal
  @override
  $ProviderElement<SavedPlaces> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SavedPlaces create(Ref ref) {
    return initialPlaces(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SavedPlaces value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SavedPlaces>(value),
    );
  }
}

String _$initialPlacesHash() => r'af35dfece7e9b8949c21ce21457fba2d3cdd697b';

/// The places the user follows, stored whenever they change.

@ProviderFor(SavedPlacesNotifier)
final savedPlacesProvider = SavedPlacesNotifierProvider._();

/// The places the user follows, stored whenever they change.
final class SavedPlacesNotifierProvider
    extends $NotifierProvider<SavedPlacesNotifier, SavedPlaces> {
  /// The places the user follows, stored whenever they change.
  SavedPlacesNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'savedPlacesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$savedPlacesNotifierHash();

  @$internal
  @override
  SavedPlacesNotifier create() => SavedPlacesNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SavedPlaces value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SavedPlaces>(value),
    );
  }
}

String _$savedPlacesNotifierHash() =>
    r'46e88eebef654d7c0f423b5c2bfe4f2aa807cd0d';

/// The places the user follows, stored whenever they change.

abstract class _$SavedPlacesNotifier extends $Notifier<SavedPlaces> {
  SavedPlaces build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SavedPlaces, SavedPlaces>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SavedPlaces, SavedPlaces>,
              SavedPlaces,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
