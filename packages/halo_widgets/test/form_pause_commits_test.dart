// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A form that saves as it is edited hears a text field when typing in it
// pauses, and hears what is still pausing when it closes. Each `onChange`
// there is a write — to a device's settings, the keychain, the device itself —
// so a pause must never hear what leaving the field would not.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  /// The form, with every (key, value) its `onChange` heard, in order.
  Future<List<(String, dynamic)>> pump(WidgetTester tester, List<Map<String, dynamic>> elements, Map<String, dynamic> initial) async {
    final heard = <(String, dynamic)>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: FormRenderer(
              formDefinition: {'title': 'Radio', 'commitAfterPause': true, 'elements': elements},
              initialState: initial,
              onChange: (key, value, state) async {
                heard.add((key, value));
                return null;
              },
              onSubmit: (_) {},
              onCancel: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return heard;
  }

  const address = [
    {'type': 'field', 'fieldType': 'text', 'key': 'host', 'label': 'Host', 'portField': 'port'},
    {'type': 'field', 'fieldType': 'number', 'key': 'port', 'label': 'Port'},
  ];

  // The trap: a pause on `host:5` on the way to `host:50001` split there would store port 5,
  // connect to it, and leave the rest of the port typed into the host.
  testWidgets('a pause hears an address as typed, and splits it only once the field is left', (tester) async {
    final heard = await pump(tester, address, {'host': '', 'port': 4532});
    // Typed, not pasted: a paste of a whole address splits as it lands (host_port_paste_test).
    await tester.enterText(find.widgetWithText(TextField, 'Host'), '10.0.0.5:');
    await tester.enterText(find.widgetWithText(TextField, 'Host'), '10.0.0.5:5');
    await tester.pump(const Duration(seconds: 2));

    expect(heard, [('host', '10.0.0.5:5')]);
    expect(tester.widget<TextField>(find.widgetWithText(TextField, 'Host')).controller!.text, '10.0.0.5:5', reason: 'not split mid-word');
  });

  // Half a password heard is half a password stored, and a login made with it.
  testWidgets('a secret is heard when it is left, never at a pause', (tester) async {
    final heard = await pump(tester, const [
      {'type': 'field', 'fieldType': 'secret', 'key': 'password', 'label': 'Password'},
    ], const {});
    await tester.enterText(find.byType(TextField), 'hunt');
    await tester.pump(const Duration(seconds: 2));
    expect(heard, isEmpty);
  });

  testWidgets('a field that says so is heard when it is left, never at a pause', (tester) async {
    final heard = await pump(tester, const [
      {'type': 'field', 'fieldType': 'text', 'key': 'station', 'label': 'Station', 'commitAfterPause': false},
    ], const {});
    await tester.enterText(find.byType(TextField), 'Sha');
    await tester.pump(const Duration(seconds: 2));
    expect(heard, isEmpty);
  });

  // A committed null erases the setting: closing the form on `1.2.` must leave the stored number.
  testWidgets('closing on a number that does not read yet hears nothing of it', (tester) async {
    final heard = await pump(
      tester,
      const [
        {'type': 'field', 'fieldType': 'number', 'key': 'offset', 'label': 'Offset'},
      ],
      const {'offset': 12},
    );
    await tester.enterText(find.byType(TextField), '1.2.');
    await tester.pumpWidget(const SizedBox());
    expect(heard, isEmpty);
  });

  testWidgets('closing on an address still pausing hears it as host and port', (tester) async {
    final heard = await pump(tester, address, {'host': '', 'port': 4532});
    for (final typed in ['10.0.0.5:', '10.0.0.5:5', '10.0.0.5:50', '10.0.0.5:500', '10.0.0.5:5000', '10.0.0.5:50001']) {
      await tester.enterText(find.widgetWithText(TextField, 'Host'), typed);
    }
    await tester.pumpWidget(const SizedBox());
    expect(heard, [('host', '10.0.0.5'), ('port', 50001)]);
  });
}
