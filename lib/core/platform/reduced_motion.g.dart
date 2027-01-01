// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

// coverage:ignore-file

part of 'reduced_motion.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether macOS or Windows is set to show less motion.
///
/// Flutter reports the setting everywhere but there, so the runners do it
/// (`MainFlutterWindow.swift` and `flutter_window.cpp`). They answer when asked
/// and speak up when it changes.

@ProviderFor(DesktopReducesMotion)
final desktopReducesMotionProvider = DesktopReducesMotionProvider._();

/// Whether macOS or Windows is set to show less motion.
///
/// Flutter reports the setting everywhere but there, so the runners do it
/// (`MainFlutterWindow.swift` and `flutter_window.cpp`). They answer when asked
/// and speak up when it changes.
final class DesktopReducesMotionProvider
    extends $NotifierProvider<DesktopReducesMotion, bool> {
  /// Whether macOS or Windows is set to show less motion.
  ///
  /// Flutter reports the setting everywhere but there, so the runners do it
  /// (`MainFlutterWindow.swift` and `flutter_window.cpp`). They answer when asked
  /// and speak up when it changes.
  DesktopReducesMotionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'desktopReducesMotionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$desktopReducesMotionHash();

  @$internal
  @override
  DesktopReducesMotion create() => DesktopReducesMotion();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$desktopReducesMotionHash() =>
    r'4c7de5a312949425b471233b7bdd9885d3f3d4a2';

/// Whether macOS or Windows is set to show less motion.
///
/// Flutter reports the setting everywhere but there, so the runners do it
/// (`MainFlutterWindow.swift` and `flutter_window.cpp`). They answer when asked
/// and speak up when it changes.

abstract class _$DesktopReducesMotion extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
