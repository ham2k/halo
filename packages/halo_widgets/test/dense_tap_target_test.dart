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

  group('the room around a shrunk button', () {
    // The dense rungs shrink a phone's log button to the fields' height.
    // Its 48pt touch square has to come back from the empty room around it
    // without growing the row — or a thumb landing just off the circle logs
    // nothing.
    Future<({Rect circle, int Function() logged, int Function() neighbour, int Function() wiped})> pumpButton(
      WidgetTester tester, {
      bool wipeAbove = false,
    }) async {
      final button = GlobalKey();
      final wipe = GlobalKey();
      var logged = 0;
      var neighbour = 0;
      var wiped = 0;
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(materialTapTargetSize: MaterialTapTargetSize.padded),
          home: Center(
            child: TapTargetGaps(
              target: button,
              yieldTo: [wipe],
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (wipeAbove) ...[
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(width: 44),
                        SizedBox(
                          key: wipe,
                          width: 32,
                          height: 32,
                          child: IconButton(
                            style: IconButton.styleFrom(tapTargetSize: MaterialTapTargetSize.shrinkWrap, minimumSize: Size.zero, padding: EdgeInsets.zero),
                            icon: const Icon(Icons.delete, size: 20),
                            onPressed: () => wiped++,
                          ),
                        ),
                        const SizedBox(width: 20),
                      ],
                    ),
                    const SizedBox(height: 6),
                  ] else
                    const SizedBox(height: 20),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // A neighbour whose edge reaches into the square.
                      GestureDetector(behavior: HitTestBehavior.opaque, onTap: () => neighbour++, child: const SizedBox(width: 40, height: 32)),
                      const SizedBox(width: 4),
                      SizedBox(
                        key: button,
                        width: 32,
                        height: 32,
                        child: IconButton(
                          style: IconButton.styleFrom(tapTargetSize: MaterialTapTargetSize.shrinkWrap, minimumSize: Size.zero, padding: EdgeInsets.zero),
                          icon: const Icon(Icons.add, size: 20),
                          onPressed: () => logged++,
                        ),
                      ),
                      const SizedBox(width: 20),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      );
      return (circle: tester.getRect(find.byKey(button)), logged: () => logged, neighbour: () => neighbour, wiped: () => wiped);
    }

    testWidgets('takes a tap in the gap above or below it, out to 48pt and no further', (tester) async {
      final taps = await pumpButton(tester);
      final circle = taps.circle;
      await tester.tapAt(circle.topCenter - const Offset(0, 6));
      await tester.tapAt(circle.bottomCenter + const Offset(0, 6));
      await tester.tapAt(circle.centerRight + const Offset(6, 0));
      expect(taps.logged(), 3);
      await tester.tapAt(circle.topCenter - const Offset(0, 10));
      expect(taps.logged(), 3, reason: 'past the 48pt square');
    });

    testWidgets('leaves a neighbour inside the square its own taps', (tester) async {
      final taps = await pumpButton(tester);
      final circle = taps.circle;
      await tester.tapAt(circle.centerLeft - const Offset(6, 0));
      expect(taps.neighbour(), 1);
      expect(taps.logged(), 0);
    });

    testWidgets('shares a gap with the Wipe button above it at the middle', (tester) async {
      // Wipe keeps no room of its own: a thumb just under it that the log
      // button took would log a half-typed contact instead of clearing it.
      final taps = await pumpButton(tester, wipeAbove: true);
      final circle = taps.circle;
      await tester.tapAt(circle.topCenter - const Offset(0, 2));
      expect(taps.logged(), 1, reason: 'nearer the log button');
      await tester.tapAt(circle.topCenter - const Offset(0, 4));
      expect(taps.logged(), 1, reason: 'nearer Wipe');
      expect(taps.wiped(), 0, reason: 'a miss on Wipe stays a miss');
    });
  });
}
