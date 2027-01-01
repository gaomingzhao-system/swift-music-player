import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Lets text wrap between its words and never inside one.
///
/// With the largest text sizes, a long word can be wider than a phone. Then the
/// text is drawn a little smaller instead.
class const WholeWords({required super.child, super.key})
    extends SingleChildRenderObjectWidget {
  @override
  RenderObject createRenderObject(BuildContext context) => _RenderWholeWords();
}

class _RenderWholeWords extends RenderProxyBox {
  double _scale = 1;

  /// The child gets room for its longest word.
  BoxConstraints _roomy(BoxConstraints constraints) {
    final longest = child!.getMinIntrinsicWidth(.infinity);
    return BoxConstraints(
      minWidth: constraints.minWidth,
      maxWidth: math.max(constraints.maxWidth, longest),
    );
  }

  static double _scaleFor(Size size, BoxConstraints constraints) =>
      math.min(1, constraints.maxWidth / size.width);

  double _heightFor(double width) =>
      getDryLayout(BoxConstraints(maxWidth: width)).height;

  @override
  double computeMinIntrinsicHeight(double width) => _heightFor(width);

  @override
  double computeMaxIntrinsicHeight(double width) => _heightFor(width);

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final size = child!.getDryLayout(_roomy(constraints));
    return constraints.constrain(size * _scaleFor(size, constraints));
  }

  @override
  double? computeDryBaseline(
    BoxConstraints constraints,
    TextBaseline baseline,
  ) => null;

  @override
  void performLayout() {
    final child = this.child!
      ..layout(_roomy(constraints), parentUsesSize: true);
    _scale = _scaleFor(child.size, constraints);
    size = constraints.constrain(child.size * _scale);
  }

  @override
  void applyPaintTransform(RenderObject child, Matrix4 transform) =>
      transform.scaleByDouble(_scale, _scale, 1, 1);

  @override
  void paint(PaintingContext context, Offset offset) {
    if (_scale == 1) {
      layer = null;
      super.paint(context, offset);
      return;
    }
    layer = context.pushTransform(
      needsCompositing,
      offset,
      .diagonal3Values(_scale, _scale, 1),
      super.paint,
      oldLayer: layer as TransformLayer?,
    );
  }
}

/// The width of [text] in a single line at the current text size.
double widthOfText(BuildContext context, String text, TextStyle? style) =>
    TextPainter.computeMaxIntrinsicWidth(
      text: TextSpan(
        text: text,
        style: DefaultTextStyle.of(context).style.merge(style),
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      locale: Localizations.localeOf(context),
    );
