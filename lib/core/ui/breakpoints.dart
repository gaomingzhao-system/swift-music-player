import 'package:flutter/widgets.dart';

/// How much room the window offers.
enum WindowSize {
  /// Below 600 dp: one column, and the places behind a button.
  compact,

  /// Up to 1024 dp: the places beside the forecast.
  medium,

  /// Above 1024 dp: a permanent sidebar and several columns.
  expanded;

  factory of(BuildContext context) =>
      WindowSize.forWidth(MediaQuery.widthOf(context));

  factory forWidth(double width) => switch (width) {
    < 600 => .compact,
    <= 1024 => .medium,
    _ => .expanded,
  };

  bool get isCompact => this == .compact;
}
