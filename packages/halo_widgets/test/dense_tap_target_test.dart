// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A button's touch padding easing away as the keyboard blends the panel
// toward the dense rungs.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:halo_widgets/src/dense_tap_target.dart';

void main() {
  testWidgets('the touch padding eases away in even steps as the panel blends toward dense', (tester) async {
    final key = GlobalKey();
    Future<double> heightAt(double position) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(materialTapTargetSize: MaterialTapTargetSize.padded),
          home: Center(
            child: LayoutDensityScope.blending(
              position: position,
              child: DenseTapTarget(
                key: key,
                builder: (tapTargetSize) => IconButton(
                  style: IconButton.styleFrom(tapTargetSize: tapTargetSize, minimumSize: Size.zero, padding: const EdgeInsets.all(4)),
                  icon: const Icon(Icons.add, size: 20),
                  onPressed: () {},
                ),
              ),
            ),
          ),
        ),
      );
      return tester.getSize(find.byKey(key)).height;
    }

    final normal = LayoutDensity.normal.index.toDouble();
    final dense = LayoutDensity.dense.index.toDouble();
    final heights = [for (var step = 0; step <= 5; step++) await heightAt(normal + (dense - normal) * step / 5)];
    expect(heights.first, kMinInteractiveDimension);
    expect(heights.last, 28, reason: 'at dense, the button alone');
    // A fraction of 48 rather than of what the padding adds drops most of
    // the way in the first step, and the rest of the slide barely moves.
    for (var step = 1; step < heights.length; step++) {
      expect(heights[step - 1] - heights[step], closeTo((kMinInteractiveDimension - 28) / 5, 0.01), reason: 'step $step of $heights');
    }
  });
}
