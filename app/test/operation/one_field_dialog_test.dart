// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A one-field dialog that requires a callsign, as the ADIF import's
// station-call question does. The trap: an Enter it refuses takes the cursor
// out of the field, so what is typed next goes nowhere. (One that does not
// require it only warns about a call that does not parse: see
// settings_view_profiles_test.)

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/views/operation_dialogs.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';

void main() {
  testWidgets('an Enter a required callsign field refuses keeps the cursor in the field', (tester) async {
    final harness = await makeHaLoServices();
    String? answer = 'unanswered';
    await pumpHaLo(
      tester,
      harness: harness,
      (services) => Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () async =>
                answer = await editOneFieldDialog(context, title: 'Callsign', fieldLabel: 'Callsign', fieldInitial: '', callsign: true, required: true),
            child: const Text('ask'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('ask'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'n0dev w1aw');
    await tester.pump();
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(find.byType(Dialog), findsOneWidget);
    expect(tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus, isTrue);

    await tester.enterText(find.byType(TextField), 'n0dev');
    await tester.pump();
    await tester.tap(find.text(t.common.save));
    await tester.pumpAndSettle();
    expect(answer, 'N0DEV');
  });
}
