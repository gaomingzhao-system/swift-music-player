import 'dart:ui';

/// Builds a smooth path through [points] that never overshoots them.
///
/// Uses monotone cubic interpolation, so a flat stretch stays flat and a peak
/// in the data is the peak on screen. Points must be ordered by `dx`.
Path smoothCurve(List<Offset> points) {
  final path = Path();
  if (points.isEmpty) return path;
  path.moveTo(points.first.dx, points.first.dy);
  if (points.length == 1) return path;

  final slopes = [
    for (var i = 1; i < points.length; i++)
      (points[i].dy - points[i - 1].dy) / (points[i].dx - points[i - 1].dx),
  ];
  double tangent(int i) {
    if (i == 0) return slopes.first;
    if (i == slopes.length) return slopes.last;
    final (before, after) = (slopes[i - 1], slopes[i]);
    // A turning point gets a level tangent, which is what rules out overshoot.
    if (before * after <= 0) return 0;
    return 2 * before * after / (before + after);
  }

  for (var i = 1; i < points.length; i++) {
    final (from, to) = (points[i - 1], points[i]);
    final third = (to.dx - from.dx) / 3;
    path.cubicTo(
      from.dx + third,
      from.dy + tangent(i - 1) * third,
      to.dx - third,
      to.dy - tangent(i) * third,
      to.dx,
      to.dy,
    );
  }
  return path;
}
