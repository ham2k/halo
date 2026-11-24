// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A settings row's description saying what the field holds now.
//
// A select's settings row shows its description and never the chosen label, so a fixed
// description says nothing of the choice: "Follow the VFO of the main configured radio" has to be
// filled from the value. Filled from the label alone, a set reads "Follow the VFO of Current Radio".

import 'package:flutter/material.dart'; // ignore: deprecated_member_use -- HALO-952 material_ui migration
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';

void main() {
  Widget renderer(List<Map<String, dynamic>> elements, Map<String, dynamic> state) => MaterialApp(
    home: Scaffold(
      body: FormRenderer(key: UniqueKey(), formDefinition: {'elements': elements}, initialState: state, settingsList: true, onSubmit: (_) {}, onCancel: () {}),
    ),
  );

  const radio = {
    'type': 'field',
    'fieldType': 'select',
    'key': 'radio',
    'label': 'Radio',
    'value': 'A',
    'description': r'Follow the VFO of ${value}',
    'options': [
      {'label': 'Current Radio', 'value': 'A', 'phrase': 'the main configured radio'},
      {'label': 'Shack Flex', 'value': 'flex'},
    ],
  };

  testWidgets("a select's description says the chosen option in its phrase, or its label", (tester) async {
    await tester.pumpWidget(renderer([radio], const {'radio': 'A'}));
    expect(find.text('Follow the VFO of the main configured radio'), findsOneWidget);
    await tester.pumpWidget(renderer([radio], const {'radio': 'flex'}));
    await tester.pumpAndSettle();
    expect(find.text('Follow the VFO of Shack Flex'), findsOneWidget);
  });

  testWidgets('a choice left unmade reads as the none option', (tester) async {
    const scope = {
      'type': 'field',
      'fieldType': 'select',
      'key': 'scope',
      'label': 'Spectrum from',
      'description': r'${value}',
      'options': [
        {'label': 'The selected radio', 'value': ''},
        {'label': 'Roof SDR', 'value': 'sdr-1'},
      ],
    };
    await tester.pumpWidget(renderer([scope], const {}));
    expect(find.text('The selected radio'), findsWidgets);
  });

  // Matched against '' alone, an option declared with a null value never names an unset field, and
  // the row shows the bare chosen label in place of the description.
  testWidgets('a choice left unmade reads as an option whose value is null', (tester) async {
    const mode = {
      'type': 'field',
      'fieldType': 'select',
      'key': 'mode',
      'label': 'Mode',
      'description': r'Log ${value}',
      'options': [
        {'label': 'Any mode', 'value': null, 'phrase': 'every mode'},
        {'label': 'CW', 'value': 'cw'},
      ],
    };
    await tester.pumpWidget(renderer([mode], const {}));
    expect(find.text('Log every mode'), findsOneWidget);
  });

  // Shown as written, the template would put `${value}` in front of the operator.
  testWidgets('a value no option holds leaves the description out rather than show the template', (tester) async {
    // No default to fall back on: a value no option holds is reset to none, which no option is.
    await tester.pumpWidget(
      renderer(
        [
          {...radio}..remove('value'),
        ],
        const {'radio': 'gone'},
      ),
    );
    expect(find.textContaining(r'${value}'), findsNothing);
  });

  testWidgets('a checkbox says its off description while off, and its description while on', (tester) async {
    const notes = {
      'type': 'field',
      'fieldType': 'checkbox',
      'key': 'notes',
      'label': 'Show annotations',
      'value': true,
      'description': 'Show spot annotations',
      'descriptionOff': "Don't show spot annotations",
    };
    await tester.pumpWidget(renderer([notes], const {'notes': true}));
    expect(find.text('Show spot annotations'), findsOneWidget);
    await tester.tap(find.text('Show annotations'));
    await tester.pumpAndSettle();
    expect(find.text("Don't show spot annotations"), findsOneWidget);
    expect(find.text('Show spot annotations'), findsNothing);
  });
}
