// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'car_pages.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The places on the first page, in the order of the app. Where the car is
/// comes first.
///
/// What is selected on the phone makes no difference: the list must not change
/// under the eyes of the driver because somebody looks at another city.

@ProviderFor(carPlaces)
final carPlacesProvider = CarPlacesProvider._();

/// The places on the first page, in the order of the app. Where the car is
/// comes first.
///
/// What is selected on the phone makes no difference: the list must not change
/// under the eyes of the driver because somebody looks at another city.

final class CarPlacesProvider
    extends $FunctionalProvider<List<Place>, List<Place>, List<Place>>
    with $Provider<List<Place>> {
  /// The places on the first page, in the order of the app. Where the car is
  /// comes first.
  ///
  /// What is selected on the phone makes no difference: the list must not change
  /// under the eyes of the driver because somebody looks at another city.
  CarPlacesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'carPlacesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$carPlacesHash();

  @$internal
  @override
  $ProviderElement<List<Place>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Place> create(Ref ref) {
    return carPlaces(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Place> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Place>>(value),
    );
  }
}

String _$carPlacesHash() => r'0d4ff61ae6df77cb76f59dce111468e0b4e2fd83';

/// The first page: the weather here, what it means for the drive, and the
/// other places to choose from.

@ProviderFor(carOverview)
final carOverviewProvider = CarOverviewProvider._();

/// The first page: the weather here, what it means for the drive, and the
/// other places to choose from.

final class CarOverviewProvider
    extends $FunctionalProvider<CarPage, CarPage, CarPage>
    with $Provider<CarPage> {
  /// The first page: the weather here, what it means for the drive, and the
  /// other places to choose from.
  CarOverviewProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'carOverviewProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$carOverviewHash();

  @$internal
  @override
  $ProviderElement<CarPage> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CarPage create(Ref ref) {
    return carOverview(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CarPage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CarPage>(value),
    );
  }
}

String _$carOverviewHash() => r'65bc05a03eeb4d135af504213b4f7e6b8c6ba401';

/// The page about the [opened] place. Android Auto shows four rows at most.

@ProviderFor(carPlacePage)
final carPlacePageProvider = CarPlacePageFamily._();

/// The page about the [opened] place. Android Auto shows four rows at most.

final class CarPlacePageProvider
    extends $FunctionalProvider<CarPage, CarPage, CarPage>
    with $Provider<CarPage> {
  /// The page about the [opened] place. Android Auto shows four rows at most.
  CarPlacePageProvider._({
    required CarPlacePageFamily super.from,
    required Place super.argument,
  }) : super(
         retry: null,
         name: r'carPlacePageProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$carPlacePageHash();

  @override
  String toString() {
    return r'carPlacePageProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<CarPage> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CarPage create(Ref ref) {
    final argument = this.argument as Place;
    return carPlacePage(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CarPage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CarPage>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CarPlacePageProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$carPlacePageHash() => r'a54fe6200079445c35c479ed82107bf9356b972d';

/// The page about the [opened] place. Android Auto shows four rows at most.

final class CarPlacePageFamily extends $Family
    with $FunctionalFamilyOverride<CarPage, Place> {
  CarPlacePageFamily._()
    : super(
        retry: null,
        name: r'carPlacePageProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The page about the [opened] place. Android Auto shows four rows at most.

  CarPlacePageProvider call(Place opened) =>
      CarPlacePageProvider._(argument: opened, from: this);

  @override
  String toString() => r'carPlacePageProvider';
}
