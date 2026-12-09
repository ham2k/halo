// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:halo_widgets/src/logging_controls_metrics.dart';
import 'package:material_ui/material_ui.dart';

/// A logging panel at [density] with a button that opens a dialog; [probe]
/// reads the context inside the panel and inside the dialog.
Widget _panel(LayoutDensity density, void Function(String where, BuildContext context) probe) => MaterialApp(
  theme: buildHaLoTheme(Brightness.light),
  home: LayoutDensityScope(
    density: density,
    child: Builder(
      builder: (context) => LoggingPanelTheme(
        accentTheme: Theme.of(context),
        child: Builder(
          builder: (context) {
            probe('panel', context);
            return TextButton(
              onPressed: () => showHaloDialog<void>(
                context: context,
                builder: (context) {
                  probe('dialog', context);
                  return const Dialog(child: SizedBox(width: 100, height: 100));
                },
              ),
              child: const Text('open'),
            );
          },
        ),
      ),
    ),
  ),
);

void main() {
  for (final density in LayoutDensity.values.where((d) => d.isDense)) {
    testWidgets('an open panel on the $density rung is exactly one main field tall', (tester) async {
      // The panel minimum is declared, the field's height is not: a change to
      // the field type sizes, the label gap or the tight padding moves the
      // field and leaves slack above and below every row of fields on the
      // rungs that can least spare it.
      await tester.pumpWidget(
        MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: LayoutDensityScope(
            density: density,
            child: Builder(
              builder: (context) => LoggingPanelTheme(
                accentTheme: Theme.of(context),
                child: Material(
                  child: Center(
                    child: SizedBox(
                      width: 120,
                      child: Builder(
                        builder: (context) => TextField(
                          style: mainFieldStyle(context, fontWeight: FontWeight.w500),
                          decoration: mainFieldDecoration(context, 'Call', horizontalPadding: 8),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      final field = find.byType(TextField);
      expect(tester.getSize(field).height, LayoutDensity.metricsOf(tester.element(field)).controlPanelMinHeight);
    });
  }

  for (final density in LayoutDensity.values) {
    testWidgets('a dialog opened from the $density panel never inherits its tight fields', (tester) async {
      final tight = <String, bool>{};
      final lineHeight = <String, double?>{};
      await tester.pumpWidget(
        _panel(density, (where, context) {
          tight[where] = tightFieldsOf(context);
          lineHeight[where] = Theme.of(context).textTheme.bodyLarge?.height;
        }),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      // The panel's fields tighten only below normal: a tie here would mean
      // either a roomy rung lost its standard fields or a dense one gained
      // nothing.
      expect(tight['panel'], density.isDense);
      // showDialog hands a dialog the theme of the context it opens from.
      // Without the restore, a dialog from a dense panel would lay its own
      // fields out tight — taller, with padding balanced for a line they
      // don't have — and squeeze its list titles to the panel's 1.1 line.
      expect(tight['dialog'], isFalse);
      expect(lineHeight['dialog'], isNot(tightFieldLineHeight));
    });
  }

  testWidgets('between dense and normal the panel\'s fields are between tight and standard', (tester) async {
    final padding = <double, double>{};
    final tightness = <double, double>{};
    for (final position in [1.0, 1.5, 2.0]) {
      await tester.pumpWidget(
        MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: LayoutDensityScope.blending(
            position: position,
            child: Builder(
              builder: (context) => LoggingPanelTheme(
                accentTheme: Theme.of(context),
                child: Builder(
                  builder: (context) {
                    padding[position] = fieldPaddingTopOf(context) + fieldPaddingBottomOf(context);
                    tightness[position] = fieldTightnessOf(context);
                    return const SizedBox();
                  },
                ),
              ),
            ),
          ),
        ),
      );
    }

    // The keyboard sliding away moves the panel through these positions. A
    // field that stayed tight until the end, or let go all at once, is the
    // jump the blend exists to remove.
    expect(tightness, {1.0: 1.0, 1.5: 0.5, 2.0: 0.0});
    expect(padding[1.5], allOf(greaterThan(math.min(padding[1.0]!, padding[2.0]!)), lessThan(math.max(padding[1.0]!, padding[2.0]!))));
  });
}
