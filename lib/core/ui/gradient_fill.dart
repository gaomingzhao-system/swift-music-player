import 'package:flutter/painting.dart';

/// Paints gradients that stay smooth at any size.
///
/// On the desktop, Flutter draws rectangles and circles with a shader that
/// some drivers run with 16-bit numbers. The square of a length above 256
/// pixels doesn't fit into those, and the gradient ends in a hard edge there.
/// Filling a clipped canvas uses a shader without that limit.
extension GradientFill on Canvas {
  void fillRect(Rect rect, Shader shader) => this
    ..save()
    ..clipRect(rect)
    ..drawPaint(Paint()..shader = shader)
    ..restore();

  void fillRRect(RRect shape, Shader shader) => this
    ..save()
    ..clipRRect(shape)
    ..drawPaint(Paint()..shader = shader)
    ..restore();
}

/// A gradient behind a widget, painted with [GradientFill].
class const GradientDecoration(final Gradient gradient) extends Decoration {
  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) =>
      _GradientPainter(gradient);
}

class _GradientPainter(final Gradient _gradient) extends BoxPainter {
  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final bounds = offset & configuration.size!;
    canvas.fillRect(
      bounds,
      _gradient.createShader(
        bounds,
        textDirection: configuration.textDirection,
      ),
    );
  }
}
