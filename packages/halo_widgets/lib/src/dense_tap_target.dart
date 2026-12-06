// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The logging panel's buttons on the dense rungs: no taller than the fields
// beside them, and blended there and back as the keyboard moves the panel
// across the dense boundary.

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

import 'density.dart';

/// A button that sheds its touch padding on the [LayoutDensity.isDense]
/// rungs.
///
/// On a phone Material pads a button out to a 48pt tap target, which stands
/// it taller than the fields beside it and grows the row or the open panel
/// it sits in to match. The dense rungs shrink-wrap it instead. Between the
/// two ([LayoutDensity.denseOf]) the button is shrink-wrapped and padded by
/// a box that blends from that 48pt down to the button's own size, so the row
/// eases rather than jumping at the moment the target changes.
///
/// [builder] gets the tap target size to give the button: null, the theme's
/// own, with no tightening at all, so `normal` and above build exactly the
/// button they always did.
class DenseTapTarget extends StatelessWidget {
  final Widget Function(MaterialTapTargetSize? tapTargetSize) builder;

  const DenseTapTarget({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    final dense = LayoutDensity.denseOf(context);
    final padded = Theme.of(context).materialTapTargetSize == MaterialTapTargetSize.padded;
    return _MinSize(
      minSize: padded && dense > 0 ? kMinInteractiveDimension : 0,
      padding: 1 - dense,
      child: builder(dense > 0 ? MaterialTapTargetSize.shrinkWrap : null),
    );
  }
}

/// [VisualDensity.compact] by [LayoutDensity.denseOf], from the theme's own:
/// null with no tightening, so the button keeps its theme default exactly.
VisualDensity? denseVisualDensityOf(BuildContext context) {
  final dense = LayoutDensity.denseOf(context);
  return dense > 0 ? VisualDensity.lerp(Theme.of(context).visualDensity, VisualDensity.compact, dense) : null;
}

/// Lays [child] out as offered and stands [padding] of the way from its own
/// size to at least [minSize] square around it, centered — Material's own
/// tap-target padding, by a fraction. A fraction of the difference rather
/// than of [minSize]: the button's own size is most of 48pt, so a fraction of
/// 48 would drop it by most of the difference in the first step. At a
/// [minSize] of 0, exactly the child. One render object whatever the size, so
/// a blend reaching or leaving 0 keeps the button mounted.
class _MinSize extends SingleChildRenderObjectWidget {
  final double minSize;
  final double padding;

  const _MinSize({required this.minSize, required this.padding, required super.child});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderMinSize(minSize, padding);

  @override
  void updateRenderObject(BuildContext context, _RenderMinSize renderObject) => renderObject
    ..minSize = minSize
    ..padding = padding;
}

class _RenderMinSize extends RenderShiftedBox {
  _RenderMinSize(this._size, this._padding) : super(null);

  double _size;
  set minSize(double value) {
    if (value == _size) return;
    _size = value;
    markNeedsLayout();
  }

  double _padding;
  set padding(double value) {
    if (value == _padding) return;
    _padding = value;
    markNeedsLayout();
  }

  @override
  void performLayout() {
    final child = this.child!;
    child.layout(constraints, parentUsesSize: true);
    size = constraints.constrain(Size(_atLeast(child.size.width), _atLeast(child.size.height)));
    (child.parentData! as BoxParentData).offset = Alignment.center.alongOffset(size - child.size as Offset);
  }

  @override
  double computeMinIntrinsicHeight(double width) => _atLeast(super.computeMinIntrinsicHeight(width));
  @override
  double computeMaxIntrinsicHeight(double width) => _atLeast(super.computeMaxIntrinsicHeight(width));
  @override
  double computeMinIntrinsicWidth(double height) => _atLeast(super.computeMinIntrinsicWidth(height));
  @override
  double computeMaxIntrinsicWidth(double height) => _atLeast(super.computeMaxIntrinsicWidth(height));

  double _atLeast(double value) => value < _size ? value + (_size - value) * _padding : value;

  /// A tap anywhere in the box goes to the child's centre, as Material's own
  /// padding sends it: a ring that took no taps would leave the operator
  /// pressing a target that does nothing.
  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    if (super.hitTest(result, position: position)) return true;
    if (!size.contains(position)) return false;
    final center = child!.size.center(Offset.zero);
    return result.addWithRawTransform(
      transform: MatrixUtils.forceToPoint(center),
      position: center,
      hitTest: (result, position) => child!.hitTest(result, position: center),
    );
  }

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final natural = child!.getDryLayout(constraints);
    return constraints.constrain(Size(_atLeast(natural.width), _atLeast(natural.height)));
  }
}
