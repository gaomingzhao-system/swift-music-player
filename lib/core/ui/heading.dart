import 'package:flutter/widgets.dart';

/// Marks a title, so that people can jump from one to the next with a screen
/// reader.
class const Heading({
  /// 1 for the title of a page, 2 for what is on it.
  required final int level,
  required final Widget child,

  /// Whether this is what the page is announced as.
  final bool namesRoute = false,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Semantics(
    // On its own, or the text below would become a part of the title.
    container: true,
    // Not every platform knows levels.
    header: true,
    headingLevel: level,
    namesRoute: namesRoute,
    child: child,
  );
}
