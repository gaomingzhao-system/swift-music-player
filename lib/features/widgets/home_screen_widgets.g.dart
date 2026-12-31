// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'home_screen_widgets.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(homeScreenWidgets)
final homeScreenWidgetsProvider = HomeScreenWidgetsProvider._();

final class HomeScreenWidgetsProvider
    extends
        $FunctionalProvider<
          HomeScreenWidgets,
          HomeScreenWidgets,
          HomeScreenWidgets
        >
    with $Provider<HomeScreenWidgets> {
  HomeScreenWidgetsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeScreenWidgetsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeScreenWidgetsHash();

  @$internal
  @override
  $ProviderElement<HomeScreenWidgets> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  HomeScreenWidgets create(Ref ref) {
    return homeScreenWidgets(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HomeScreenWidgets value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HomeScreenWidgets>(value),
    );
  }
}

String _$homeScreenWidgetsHash() => r'9b72c5c6826a3e3c19059c7a436aba176114195c';
