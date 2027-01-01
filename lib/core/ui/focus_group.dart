import 'package:flutter/widgets.dart';

/// Keeps the Tab key inside [child] until everything in there had its turn.
///
/// Without a group, the key goes from left to right through whatever is at the
/// same height, and so it mixes things that only happen to be side by side.
class const FocusGroup({required final Widget child, super.key})
    extends StatelessWidget {
  // Moves the focus like any other app, but always shows where it went. The
  // default only scrolls in the direction of the key, and after the last thing
  // on a page, the first one is in the other direction.
  static final _policy = ReadingOrderTraversalPolicy(
    requestFocusCallback:
        (node, {alignmentPolicy, alignment, duration, curve}) {
          node.requestFocus();
          node.context?.findRenderObject()?.showOnScreen();
        },
  );

  @override
  Widget build(BuildContext context) =>
      FocusTraversalGroup(policy: _policy, child: child);
}
