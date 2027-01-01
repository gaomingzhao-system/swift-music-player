import 'package:flutter/foundation.dart';

/// Whether the interface follows Apple's conventions.
bool get isApple => switch (defaultTargetPlatform) {
  .iOS || .macOS => true,
  .android || .fuchsia || .linux || .windows => false,
};

/// Whether the app runs in a window, with a keyboard and a pointer.
bool get isDesktop => switch (defaultTargetPlatform) {
  .linux || .macOS || .windows => true,
  .android || .fuchsia || .iOS => false,
};

/// Whether the device can show the app on the display of a car.
bool get isCarSupported => switch (defaultTargetPlatform) {
  .android || .iOS => true,
  .fuchsia || .linux || .macOS || .windows => false,
};

/// Whether the system can show the app's widget on a home screen or desktop.
bool get isWidgetSupported => switch (defaultTargetPlatform) {
  .android || .iOS || .macOS => true,
  .fuchsia || .linux || .windows => false,
};
