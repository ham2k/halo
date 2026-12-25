// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';

void main() {
  Widget host(Widget child) => MaterialApp(home: Scaffold(body: child));

  EditableText editable(WidgetTester tester) => tester.widget<EditableText>(find.byType(EditableText));

  testWidgets('starts obscured and toggles visibility on the button', (tester) async {
    await tester.pumpWidget(host(const SecretTextField(decoration: InputDecoration(labelText: 'Password'))));

    // A secret field must hide its text until the operator asks to see it.
    expect(editable(tester).obscureText, isTrue);

    // The eye button reveals it...
    await tester.tap(find.bySemanticsLabel('Show'));
    await tester.pump();
    expect(editable(tester).obscureText, isFalse);

    // ...and hides it again (the tooltip flips with the state).
    await tester.tap(find.bySemanticsLabel('Hide'));
    await tester.pump();
    expect(editable(tester).obscureText, isTrue);
  });

  testWidgets('injecting the toggle keeps the caller decoration and password autofill', (tester) async {
    await tester.pumpWidget(host(const SecretTextField(decoration: InputDecoration(labelText: 'API key'))));

    // The suffix button must not clobber the field's own label...
    expect(find.text('API key'), findsOneWidget);
    // ...and a password manager must still see it as a password (autofill/save).
    expect(tester.widget<TextField>(find.byType(TextField)).autofillHints, contains(AutofillHints.password));
  });

  testWidgets('a revealed secret still refuses autocorrect and keyboard suggestions', (tester) async {
    await tester.pumpWidget(host(const SecretTextField(decoration: InputDecoration(labelText: 'Password'))));

    // Reveal it: obscureText no longer forces these off, so the field itself
    // must — a shown password must not be autocorrected or learned/suggested
    // by the soft keyboard.
    await tester.tap(find.bySemanticsLabel('Show'));
    await tester.pump();
    final e = editable(tester);
    expect(e.obscureText, isFalse);
    expect(e.autocorrect, isFalse);
    expect(e.enableSuggestions, isFalse);
  });

  // A PIN and its repeat, typed blind: a Tab that stopped at the eye would
  // send the second one's digits nowhere.
  testWidgets('Tab goes from one secret to the next, and back, past the eye, where asked', (tester) async {
    final (first, second) = (FocusNode(), FocusNode());
    addTearDown(first.dispose);
    addTearDown(second.dispose);
    await tester.pumpWidget(
      host(
        Column(
          children: [
            SecretTextField(
              focusNode: first,
              autofocus: true,
              tabToEye: false,
              decoration: const InputDecoration(labelText: 'PIN'),
            ),
            SecretTextField(
              focusNode: second,
              tabToEye: false,
              decoration: const InputDecoration(labelText: 'Repeat'),
            ),
          ],
        ),
      ),
    );
    await tester.pump();
    expect(first.hasPrimaryFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(second.hasPrimaryFocus, isTrue);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pump();
    expect(first.hasPrimaryFocus, isTrue);
  });

  // Skipped everywhere, a password could not be looked at without a pointer.
  testWidgets('Tab reaches the eye of any other secret, and Space shows it', (tester) async {
    final focus = FocusNode();
    addTearDown(focus.dispose);
    await tester.pumpWidget(
      host(
        SecretTextField(
          focusNode: focus,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Password'),
        ),
      ),
    );
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(focus.hasPrimaryFocus, isFalse);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(editable(tester).obscureText, isFalse);
  });
}
