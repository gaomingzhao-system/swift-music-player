// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'clock.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(clock)
final clockProvider = ClockProvider._();

final class ClockProvider extends $FunctionalProvider<Clock, Clock, Clock>
    with $Provider<Clock> {
  ClockProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'clockProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$clockHash();

  @$internal
  @override
  $ProviderElement<Clock> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Clock create(Ref ref) {
    return clock(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Clock value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Clock>(value),
    );
  }
}

String _$clockHash() => r'6d3442c2a0d9d789958160b396d6ca169d2baffe';

/// The current UTC time, renewed at the start of every minute.
///
/// Watch it for anything that moves with the time, such as the "now" marker or
/// "Updated 5 min ago".

@ProviderFor(CurrentMinute)
final currentMinuteProvider = CurrentMinuteProvider._();

/// The current UTC time, renewed at the start of every minute.
///
/// Watch it for anything that moves with the time, such as the "now" marker or
/// "Updated 5 min ago".
final class CurrentMinuteProvider
    extends $NotifierProvider<CurrentMinute, DateTime> {
  /// The current UTC time, renewed at the start of every minute.
  ///
  /// Watch it for anything that moves with the time, such as the "now" marker or
  /// "Updated 5 min ago".
  CurrentMinuteProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentMinuteProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentMinuteHash();

  @$internal
  @override
  CurrentMinute create() => CurrentMinute();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DateTime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DateTime>(value),
    );
  }
}

String _$currentMinuteHash() => r'348d9453986428d9d68b0fd620e29ebbb7704b60';

/// The current UTC time, renewed at the start of every minute.
///
/// Watch it for anything that moves with the time, such as the "now" marker or
/// "Updated 5 min ago".

abstract class _$CurrentMinute extends $Notifier<DateTime> {
  DateTime build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DateTime, DateTime>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DateTime, DateTime>,
              DateTime,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
