import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reduced_motion.g.dart';

/// Whether macOS or Windows is set to show less motion.
///
/// Flutter reports the setting everywhere but there, so the runners do it
/// (`MainFlutterWindow.swift` and `flutter_window.cpp`). They answer when asked
/// and speak up when it changes.
@Riverpod(keepAlive: true)
class DesktopReducesMotion extends _$DesktopReducesMotion {
  static const _channel = BasicMessageChannel<Object?>(
    'tempo/reduced-motion',
    StandardMessageCodec(),
  );

  @override
  bool build() {
    if (defaultTargetPlatform case .macOS || .windows) {
      _channel.setMessageHandler((value) async => _report(value));
      ref.onDispose(() => _channel.setMessageHandler(null));
      unawaited(_channel.send(null).then(_report));
    }
    return false;
  }

  void _report(Object? value) {
    if (value is bool && ref.mounted) state = value;
  }
}
