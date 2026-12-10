// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The pane layout options dialog as the operator sees it
// (docs/design/user-interface.md § Settings lists).

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/views/operation/pane_layout_options.dart';

void main() {
  testWidgets("the Panel Settings heading lines up with the panel's own rows", (tester) async {
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => showPaneLayoutOptions(
                  context,
                  paneTitle: 'Spots',
                  defaultTitle: 'Spots',
                  inTabset: false,
                  developerMode: false,
                  current: PaneLayoutOptions.none,
                  onChanged: (_) {},
                  onReset: () {},
                  resetTitle: 'Reset',
                  resetBody: 'Reset?',
                  panelSettingsBuilder: (_) => const ListTile(title: Text('A Setting')),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    // The rows take their inset from the SettingsList around them, and the
    // pane pads nothing: a heading outside that SettingsList has no inset to
    // read and sits at the pane's edge, left of the rows it heads.
    expect(tester.getTopLeft(find.text(t.operation.layout.panelSettingsAction)).dx, tester.getTopLeft(find.text('A Setting')).dx);
  });

  group('on a narrow screen, where the pane is the whole screen', () {
    Future<void> open(WidgetTester tester, {required int rows}) async {
      tester.view.physicalSize = const Size(475, 816);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: TextButton(
                  onPressed: () => showPaneLayoutOptions(
                    context,
                    paneTitle: 'QSOs',
                    defaultTitle: 'QSOs',
                    inTabset: true,
                    developerMode: false,
                    current: PaneLayoutOptions.none,
                    onChanged: (_) {},
                    onReset: () {},
                    resetTitle: 'Reset',
                    resetBody: 'Reset?',
                    panelSettingsBuilder: rows == 0
                        ? null
                        : (_) => SingleChildScrollView(
                            child: Column(children: [for (var row = 0; row < rows; row++) ListTile(title: Text('Setting $row'))]),
                          ),
                  ),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
    }

    void expectFooterAtTheFoot(WidgetTester tester) {
      final done = tester.getRect(find.text(t.common.done));
      expect(done.bottom, greaterThan(816 - 60));
      expect(done.bottom, lessThanOrEqualTo(816));
      expect(tester.getRect(find.text(t.operation.layout.paneTitle)).top, greaterThanOrEqualTo(0), reason: 'and Title still on the pane');
    }

    // The fields and Panel Settings share the pane's height. Split evenly
    // between two flexible halves, a long settings form is cut off at half
    // the height the fields above it left unused, over an empty stretch.
    testWidgets('a long Panel Settings form takes the height the fields above it leave', (tester) async {
      await open(tester, rows: 40);
      expectFooterAtTheFoot(tester);
      final form = tester.getRect(find.ancestor(of: find.text('Setting 0'), matching: find.byType(SingleChildScrollView)).first);
      expect(form.bottom, greaterThan(816 - 120), reason: 'the form reaches down to the footer');
    });

    // The footer is the screen's, not the form's: under a short form it
    // would sit mid-screen with nothing below it.
    testWidgets('the footer is at the foot of the screen under a short form', (tester) async {
      await open(tester, rows: 2);
      expectFooterAtTheFoot(tester);
      expect(tester.getRect(find.text('Setting 0')).top, lessThan(400), reason: 'the form still starts under the fields');
    });

    testWidgets('and with no Panel Settings at all', (tester) async {
      await open(tester, rows: 0);
      expectFooterAtTheFoot(tester);
    });
  });
}
