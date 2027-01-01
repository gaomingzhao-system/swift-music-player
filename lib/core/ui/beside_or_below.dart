import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

enum BesideOrBelowSlot { start, end }

/// Shows [end] at the end of the line, or below [start] if the text there
/// would become too narrow to read.
///
/// That depends on the language, the font and the text size, so it asks the
/// children how wide they are. They must be able to tell, which a
/// `LayoutBuilder` is not.
class const BesideOrBelow({
  required final Widget start,
  final Widget? end,

  /// The least distance between the two when they are side by side.
  final double spacing = 16,

  /// The distance when they are not.
  final double runSpacing = 4,

  /// Whether [end] keeps to the end of its line below [start], as text does
  /// that is aligned to the right.
  final bool staysAtEnd = false,
  super.key,
}) extends SlottedMultiChildRenderObjectWidget<BesideOrBelowSlot, RenderBox> {
  @override
  Iterable<BesideOrBelowSlot> get slots => BesideOrBelowSlot.values;

  @override
  Widget? childForSlot(BesideOrBelowSlot slot) => switch (slot) {
    .start => start,
    .end => end,
  };

  @override
  RenderBesideOrBelow createRenderObject(BuildContext context) =>
      .new(spacing, runSpacing, Directionality.of(context), staysAtEnd);

  @override
  void updateRenderObject(
    BuildContext context,
    RenderBesideOrBelow renderObject,
  ) => renderObject.update(
    spacing,
    runSpacing,
    Directionality.of(context),
    staysAtEnd,
  );
}

class RenderBesideOrBelow(
  var double _spacing,
  var double _runSpacing,
  var TextDirection _direction,
  var bool _staysAtEnd,
) extends RenderBox
    with SlottedContainerRenderObjectMixin<BesideOrBelowSlot, RenderBox> {
  void update(
    double spacing,
    double runSpacing,
    TextDirection direction,
    bool staysAtEnd,
  ) {
    final isSame =
        spacing == _spacing &&
        runSpacing == _runSpacing &&
        direction == _direction &&
        staysAtEnd == _staysAtEnd;
    if (isSame) return;
    _spacing = spacing;
    _runSpacing = runSpacing;
    _direction = direction;
    _staysAtEnd = staysAtEnd;
    markNeedsLayout();
  }

  RenderBox get _start => childForSlot(.start)!;
  RenderBox? get _end => childForSlot(.end);

  @override
  Iterable<RenderBox> get children => [
    ?childForSlot(.start),
    ?childForSlot(.end),
  ];

  /// What is left for the start next to [end], or null if that is too little.
  double? _roomBeside(RenderBox end, double width) {
    final room = width - _spacing - end.getMaxIntrinsicWidth(.infinity);
    if (_start.getMaxIntrinsicWidth(.infinity) <= room) return room;
    // Text may wrap, but neither inside a word nor into a narrow column.
    final least = math.max(_start.getMinIntrinsicWidth(.infinity), width / 2);
    return least <= room ? room : null;
  }

  ({Size size, Offset start, Offset end}) _arrange(
    BoxConstraints constraints,
    ChildLayouter layoutChild,
  ) {
    final width = constraints.maxWidth;
    final end = _end;
    final room = end == null ? width : _roomBeside(end, width);
    final start = layoutChild(_start, BoxConstraints(maxWidth: room ?? width));
    if (end == null) {
      return (
        size: constraints.constrain(Size(width, start.height)),
        start: .zero,
        end: .zero,
      );
    }
    final last = layoutChild(end, BoxConstraints(maxWidth: width));
    final height = room == null
        ? start.height + _runSpacing + last.height
        : math.max(start.height, last.height);
    Offset place(Size child, {required double x, required double y}) =>
        Offset(_direction == .ltr ? x : width - x - child.width, y);
    return (
      size: constraints.constrain(Size(width, height)),
      start: place(
        start,
        x: 0,
        y: room == null ? 0 : (height - start.height) / 2,
      ),
      end: place(
        last,
        x: room == null && !_staysAtEnd ? 0 : width - last.width,
        y: room == null ? height - last.height : (height - last.height) / 2,
      ),
    );
  }

  @override
  Size computeDryLayout(BoxConstraints constraints) =>
      _arrange(constraints, ChildLayoutHelper.dryLayoutChild).size;

  @override
  void performLayout() {
    final result = _arrange(constraints, ChildLayoutHelper.layoutChild);
    size = result.size;
    (_start.parentData! as BoxParentData).offset = result.start;
    if (_end case final end?) {
      (end.parentData! as BoxParentData).offset = result.end;
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    for (final child in children) {
      final parentData = child.parentData! as BoxParentData;
      context.paintChild(child, parentData.offset + offset);
    }
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    for (final child in children) {
      final isHit = result.addWithPaintOffset(
        offset: (child.parentData! as BoxParentData).offset,
        position: position,
        hitTest: (result, transformed) =>
            child.hitTest(result, position: transformed),
      );
      if (isHit) return true;
    }
    return false;
  }
}
