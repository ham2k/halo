// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Callsigns in the Call Info detail are set in RobotoMono, as the logging
// fields, the Logs table and Chasing set them: a callsign is read character
// by character, and 0/O or 1/I side by side are only told apart in a face
// built for it. The title is the Logs table's callsign (mono, extra-bold);
// the "with <call>" on a history row sets only the call in mono, wherever
// the translation puts it, and leaves the words around it in the body face.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/views/operation/call_info_panel.dart';

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(initializeDateFormatting);

  Future<void> pumpPanel(WidgetTester tester, HaLoServices services, Operation operation, String call) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: CallInfoPanel(operation: operation, services: services, call: call, guess: const {}),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('the title callsign is monospace and extra-bold', (tester) async {
    final services = (await makeHaLoServices()).services;
    final current = await services.operations.create(stationCall: 'N0DEV');
    await pumpPanel(tester, services, current, 'W1AW');

    final title = tester.widget<Text>(find.text('W1AW'));
    expect(title.style?.fontFamily, 'RobotoMono');
    expect(title.style?.fontWeight, FontWeight.w800);
  });

  testWidgets('a history row sets the other station call in mono, and only the call', (tester) async {
    final services = (await makeHaLoServices()).services;
    final current = await services.operations.create(stationCall: 'KI2D');
    final elsewhere = await services.operations.create(stationCall: 'N0DEV');
    await services.qsos.add(elsewhere.uuid, {
      'their': {'call': 'W2XYZ'},
      'our': {'call': 'N0DEV'},
      'band': '20m',
      'startAtMillis': 2000,
    });
    await pumpPanel(tester, services, current, 'W2XYZ');

    final row = tester.widget<Text>(find.textContaining(t.callInfo.withCall(call: 'N0DEV')));
    final spans = <TextSpan>[];
    row.textSpan!.visitChildren((span) {
      if (span is TextSpan && span.text != null) spans.add(span);
      return true;
    });
    final mono = [
      for (final span in spans)
        if (span.style?.fontFamily == 'RobotoMono') span.text,
    ];
    expect(mono, ['N0DEV'], reason: 'the station call and nothing else in the row is mono');
    expect(row.textSpan!.toPlainText(), endsWith(t.callInfo.withCall(call: 'N0DEV')));
  });
}
