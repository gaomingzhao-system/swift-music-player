import 'dart:async';

import 'package:flutter/services.dart';

/// What the macOS runner does for the app because no plugin does it: it stores
/// the data for the widget, passes on links and closes windows.
///
/// The other side is `macos/Runner/MacosBridge.swift`.
final class const MacosBridge() {
  static const _channel = MethodChannel('tempo/macos');

  /// Stores the [snapshot] for the widget and has it drawn again.
  Future<void> saveWidget(String? snapshot) =>
      _channel.invokeMethod('saveWidget', snapshot);

  /// Closes the window in front: the one of the app, which then ends, or the
  /// "About" panel.
  Future<void> closeWindow() => _channel.invokeMethod('closeWindow');

  /// Calls [open] with the link that started the app, if there was one, and
  /// with every link that follows.
  Future<void> listenToLinks(void Function(Uri link) open) async {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'openLink') open(.parse(call.arguments as String));
    });
    final first = await _channel.invokeMethod<String>('takeLink');
    if (first != null) open(.parse(first));
  }
}
