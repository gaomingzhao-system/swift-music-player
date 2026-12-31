import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// One tile of a [BentoGrid].
class const BentoTile({
  required final Widget child,

  /// How many columns the tile covers, as far as there are that many.
  final int span = 1,
});

/// A dashboard of tiles whose rows are as tall as their tallest tile.
///
/// The number of columns follows from the width and the size of the text. The
/// tiles need intrinsic heights, so they cannot contain a `LayoutBuilder` or a
/// list unless it sits in a box of a fixed height.
class const BentoGrid({
  required final List<BentoTile> tiles,
  final double minColumnWidth = 158,
  final double spacing = 12,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
      final columnWidth = minColumnWidth * scale.clamp(1, 2);
      final columns = math.max(
        1,
        (constraints.maxWidth + spacing) ~/ (columnWidth + spacing),
      );
      return Column(
        spacing: spacing,
        children: [
          for (final row in _rows(columns))
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: .stretch,
                spacing: spacing,
                children: [
                  for (final (child, span) in row)
                    Expanded(flex: span, child: child),
                ],
              ),
            ),
        ],
      );
    },
  );

  /// Fills the rows in reading order. The last tile of a row takes up the
  /// columns that are left over.
  List<List<(Widget child, int span)>> _rows(int columns) {
    final rows = <List<(Widget, int)>>[];
    var free = 0;
    void stretchLast() {
      if (rows.isEmpty || free == 0) return;
      final (child, span) = rows.last.removeLast();
      rows.last.add((child, span + free));
    }

    for (final tile in tiles) {
      final span = math.min(tile.span, columns);
      if (span > free) {
        stretchLast();
        rows.add([]);
        free = columns;
      }
      rows.last.add((tile.child, span));
      free -= span;
    }
    stretchLast();
    return rows;
  }
}
