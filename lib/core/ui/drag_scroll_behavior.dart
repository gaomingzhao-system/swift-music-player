import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:material_ui/material_ui.dart';

/// Lets a mouse drag a horizontal strip, since a wheel only scrolls up and
/// down.
///
/// Only for strips without selectable text, which a mouse selects by dragging.
class const DragScrollBehavior() extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {...super.dragDevices, .mouse};

  @override
  Widget buildScrollbar(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) => child;
}
