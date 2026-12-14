// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Station rows' plug while a connection is changing. An auto-reconnect
// burst against equipment that is not there spends most of its run in
// `connecting`, so a spinner that only spins leaves the operator watching
// attempts they cannot stop.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/views/station_rows.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final st = t.settings.station;

  Future<List<String>> pumpToggle(WidgetTester tester, {required bool connecting}) async {
    final pressed = <String>[];
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: StationConnectionToggle(
              busy: true,
              connecting: connecting,
              connected: false,
              onConnect: () => pressed.add('connect'),
              onDisconnect: () => pressed.add('disconnect'),
            ),
          ),
        ),
      ),
    );
    return pressed;
  }

  testWidgets('a connect under way is called off from its spinner', (tester) async {
    final pressed = await pumpToggle(tester, connecting: true);
    expect(find.bySemanticsLabel(st.stopConnecting), findsOneWidget);
    await tester.tap(find.byType(ConnectionBusySpinner));
    expect(pressed, ['disconnect']);
  });

  testWidgets('a disconnect under way takes no tap: it is already going where any tap would send it', (tester) async {
    final pressed = await pumpToggle(tester, connecting: false);
    expect(find.bySemanticsLabel(st.stopConnecting), findsNothing);
    await tester.tap(find.byType(ConnectionBusySpinner), warnIfMissed: false);
    expect(pressed, isEmpty);
  });

  group("a row's plug", () {
    Future<List<String>> pumpPlug(WidgetTester tester, {required bool disconnecting}) async {
      final pressed = <String>[];
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Scaffold(
              body: RowPlug(
                connecting: true,
                disconnecting: disconnecting,
                connected: false,
                onConnect: () => pressed.add('connect'),
                onDisconnect: () => pressed.add('disconnect'),
              ),
            ),
          ),
        ),
      );
      return pressed;
    }

    testWidgets('stops a device that is connecting', (tester) async {
      final pressed = await pumpPlug(tester, disconnecting: false);
      await tester.tap(find.byType(ConnectionBusySpinner));
      expect(pressed, ['disconnect']);
    });

    testWidgets('takes no tap while another entry of its device is already disconnecting', (tester) async {
      // A K4 whose Sub is still connecting as its Main goes down: a stop there
      // would only queue a second disconnect behind the first.
      final pressed = await pumpPlug(tester, disconnecting: true);
      await tester.tap(find.byType(ConnectionBusySpinner), warnIfMissed: false);
      expect(pressed, isEmpty);
    });
  });
}
