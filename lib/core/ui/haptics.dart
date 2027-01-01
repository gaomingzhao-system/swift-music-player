import 'dart:async';

import 'package:flutter/services.dart';

/// Taps the user on the finger. Devices without a motor ignore it.
abstract final class Haptics {
  /// The value under the finger changed.
  static void tick() => unawaited(HapticFeedback.selectionClick());

  /// Something fell into place.
  static void bump() => unawaited(HapticFeedback.lightImpact());
}
