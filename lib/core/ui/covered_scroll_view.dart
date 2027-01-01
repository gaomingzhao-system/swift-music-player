import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// A vertical list with things floating over its top and its bottom.
///
/// Whatever scrolls something into view, like the Tab key or a screen reader,
/// keeps it clear of them.
class const CoveredScrollView({
  /// How much of the list is under something else.
  required final EdgeInsets covered,
  super.controller,
  super.physics,
  super.slivers,
  super.key,
}) extends CustomScrollView {
  @override
  Widget buildViewport(
    BuildContext context,
    ViewportOffset offset,
    AxisDirection axisDirection,
    List<Widget> slivers,
  ) => _Viewport(
    covered: covered,
    offset: offset,
    axisDirection: axisDirection,
    slivers: slivers,
  );
}

class _Viewport({
  required final EdgeInsets covered,
  required super.offset,
  super.axisDirection,
  super.slivers,
}) extends Viewport {
  @override
  _RenderViewport createRenderObject(BuildContext context) => .new(
    covered: covered,
    offset: offset,
    axisDirection: axisDirection,
    crossAxisDirection: Viewport.getDefaultCrossAxisDirection(
      context,
      axisDirection,
    ),
  );

  @override
  void updateRenderObject(BuildContext context, _RenderViewport renderObject) {
    super.updateRenderObject(context, renderObject);
    renderObject.covered = covered;
  }
}

class _RenderViewport({
  required var EdgeInsets covered,
  required super.offset,
  required super.crossAxisDirection,
  super.axisDirection,
}) extends RenderViewport {
  /// Asks for more room than the target needs, so that what covers the list
  /// ends up next to the target and not on top of it.
  @override
  RevealedOffset getOffsetToReveal(
    RenderObject target,
    double alignment, {
    Rect? rect,
    Axis? axis,
  }) {
    final revealed = super.getOffsetToReveal(
      target,
      alignment,
      rect: covered.inflateRect(rect ?? target.paintBounds),
      axis: axis,
    );
    return RevealedOffset(
      offset: revealed.offset,
      rect: covered.deflateRect(revealed.rect),
    );
  }
}
