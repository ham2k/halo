// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Moving between the panel's fields: Space and Tab advancing, the arrow keys
// at a value's edges, the entry row as a loop, and the widths the row gives
// each field. Where focus falls back to, and the keyboard path across the
// secondary controls, are beside this file.

import 'package:flutter/foundation.dart' show debugDefaultTargetPlatformOverride;
import 'package:flutter/material.dart'; // ignore: deprecated_member_use -- HALO-952 material_ui migration
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:halo_widgets/src/logging_controls_metrics.dart';

import 'support/logging_controls_harness.dart';

void main() {
  installLoggingHarness();

  group('mobile "." to "/" autocorrect', () {
    // debugDefaultTargetPlatformOverride must be back to null before the
    // test body returns — the test framework's invariant check runs right
    // after, ahead of any tearDown/addTearDown callback — hence try/finally
    // around each test instead of a shared setUp/tearDown.
    testWidgets('on mobile, "." becomes "/" once the text looks like a callsign', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        await tester.pumpWidget(host());

        await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'K1ABC.P');
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);

        final logged = await waitForQsos(tester, 1);
        expect(logged, hasLength(1));
        expect(logged.single.theirCall, 'K1ABC/P');
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('on mobile, a digit-only prefix keeps its "." — frequency entry is unaffected', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        await tester.pumpWidget(host());

        await tester.enterText(find.widgetWithText(TextField, 'Their call'), '14.285');
        await tester.pump();

        final callField = tester.widget<TextField>(find.widgetWithText(TextField, 'Their call'));
        expect(callField.controller!.text, '14.285');
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('a digit-then-letter prefix (e.g. a Japanese-style call) also converts', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        await tester.pumpWidget(host());

        await tester.enterText(find.widgetWithText(TextField, 'Their call'), '7K4ABC.QRP');
        await tester.pump();

        final callField = tester.widget<TextField>(find.widgetWithText(TextField, 'Their call'));
        expect(callField.controller!.text, '7K4ABC/QRP');
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    test('a leading "." converts only when a letter or another separator follows', () {
      // The mistyped "/" can open a call too — a suffix typed on its own, or
      // the "//" of a prefix not yet known. What must NOT move is a lone "."
      // or one before a digit: that is a frequency being typed, and rewriting
      // it to "/285" as the operator reaches for 14.285 is worse than the
      // suffix it would have fixed. The pairs below straddle exactly that line
      // — flipping the rule to "any leading dot" breaks the last two.
      String run(String text) => MobileDotToSlashFormatter().formatEditUpdate(const TextEditingValue(text: ''), TextEditingValue(text: text)).text;

      expect(run('.P'), '/P');
      expect(run('..P'), '//P');
      expect(run('..'), '//');
      expect(run('.'), '.');
      expect(run('.285'), '.285');
      // The discriminator is the PREFIX, not where the period sits — a period
      // further in converts happily when a call opens the text ("K1ABC.P",
      // above). Read it as "a period is safe after a digit" and the guard
      // simplifies into a regression.
      expect(run('14.2P'), '14.2P');
      // The GHz band designations (radio-commands' parseGigBandCommand) ride on the
      // same rule, and match the dotted spelling only: rewrite these and "1.2G" reaches
      // the command as "1/2G" and is read as a callsign instead of the 23cm band.
      expect(run('1.2G'), '1.2G');
      expect(run('5.7GHZ'), '5.7GHZ');
    });

    test('a leading "/" keeps later periods converting', () {
      // Every keystroke re-runs this on text the PREVIOUS one already
      // rewrote, so a call that opens with a slash is this formatter's own
      // output: gate the prefix on "." alone and "//KI..KN" stops converting
      // the moment its leading ".." becomes "//".
      String run(String text) => MobileDotToSlashFormatter().formatEditUpdate(const TextEditingValue(text: ''), TextEditingValue(text: text)).text;

      expect(run('//KI..KN'), '//KI//KN');
      expect(run('/P.QRP'), '/P/QRP');
      // A suffix-first call reaches "/P" one keystroke at a time too, so the
      // conversion has to survive its own output at every length.
      expect(run('/P'), '/P');
      expect(run('/P.'), '/P/');
      // The digit rule holds after a slash exactly as it does after a period
      // — the prefix decides, and it never reads a digit as a call. Pin it on
      // text that HOLDS a period, or the early "no period, nothing to do"
      // return answers and the prefix is never consulted.
      expect(run('/2.85'), '/2.85');
    });
  });

  testWidgets('off mobile, "." in the call field is left alone', (tester) async {
    // Under FLUTTER_TEST, defaultTargetPlatform defaults to android unless
    // overridden — force a desktop platform to exercise the non-mobile path.
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    try {
      await tester.pumpWidget(host());

      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'K1ABC.P');
      await tester.pump();

      final callField = tester.widget<TextField>(find.widgetWithText(TextField, 'Their call'));
      expect(callField.controller!.text, 'K1ABC.P');
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  // The panel publishes this row rather than drawing it (the app draws it below
  // the status footer, on top of the keyboard — see KeyboardAccessoryController),
  // and publishing lands after the frame so it cannot notify a listening
  // ancestor mid-build. So the row appears ONE FRAME after whatever changed it:
  // [pumpRow] is that frame, and any assertion about the row's contents needs it.
  group('mobile numbers row (issue #27)', () {
    Finder keyInRow(String glyph) => find.descendant(of: find.byType(NumberKeys), matching: find.text(glyph));

    Future<void> pumpRow(WidgetTester tester) async {
      await tester.pump(); // runs the publish
      await tester.pump(); // renders what it published
    }

    testWidgets('shows above the keyboard on mobile when enabled and a field has focus', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        raiseKeyboard(tester);
        await tester.pumpWidget(host(prefs: LoggingPreferences(showNumbersRow: true)));
        // Focus is explicit: mobile without a hardware keyboard starts with
        // no field focused, and the row needs "a field has focus" to show.
        await tester.tap(find.widgetWithText(TextField, 'Their call'));
        await pumpRow(tester);
        expect(find.byType(NumberKeys), findsOneWidget);
        // The full digit set is there…
        for (final d in ['0', '1', '5', '9']) {
          expect(keyInRow(d), findsOneWidget);
        }
        // …and the empty call field reads as numeric, so the extra key is ".".
        expect(keyInRow('.'), findsOneWidget);
        expect(keyInRow('/'), findsNothing);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('is hidden when the setting is off', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        raiseKeyboard(tester);
        await tester.pumpWidget(host(prefs: LoggingPreferences(showNumbersRow: false)));
        await tester.pump();
        expect(find.byType(NumberKeys), findsNothing);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('is hidden while the keyboard is down', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        // No raiseKeyboard — the keyboard is down.
        await tester.pumpWidget(host(prefs: LoggingPreferences(showNumbersRow: true)));
        await tester.pump();
        expect(find.byType(NumberKeys), findsNothing);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('stays hidden for the hardware-keyboard accessory bar, not a full keyboard', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        // iOS raises only a ~50px shortcuts bar when a hardware keyboard is
        // attached — that bumps viewInsets, but it isn't a virtual keyboard,
        // so the numbers row (redundant with physical number keys) stays away.
        raiseKeyboard(tester, logicalHeight: 50);
        await tester.pumpWidget(host(prefs: LoggingPreferences(showNumbersRow: true)));
        await tester.pump();
        expect(find.byType(NumberKeys), findsNothing);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('never shows off mobile, even with the keyboard up', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        raiseKeyboard(tester);
        await tester.pumpWidget(host(prefs: LoggingPreferences(showNumbersRow: true)));
        await tester.pump();
        expect(find.byType(NumberKeys), findsNothing);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('tapping a digit inserts it at the focused field', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        raiseKeyboard(tester);
        await tester.pumpWidget(host(prefs: LoggingPreferences(showNumbersRow: true)));
        await tester.tap(find.widgetWithText(TextField, 'Their call')); // mobile starts unfocused
        await pumpRow(tester);

        await tester.tap(keyInRow('5'));
        await tester.pump();
        await tester.tap(keyInRow('9'));
        await tester.pump();

        final callField = tester.widget<TextField>(find.widgetWithText(TextField, 'Their call'));
        expect(callField.controller!.text, '59');
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('extra key is "/" while composing a callsign, "." in a numeric field', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        raiseKeyboard(tester);
        await tester.pumpWidget(host(prefs: LoggingPreferences(showNumbersRow: true)));

        // A partial callsign in the (focused) call field → "/".
        await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW');
        await pumpRow(tester);
        expect(keyInRow('/'), findsOneWidget);
        expect(keyInRow('.'), findsNothing);

        // Tapping it appends the slash the mobile keyboard buries a layer down.
        await tester.tap(keyInRow('/'));
        await tester.pump();
        final callField = tester.widget<TextField>(find.widgetWithText(TextField, 'Their call'));
        expect(callField.controller!.text, 'W1AW/');

        // Moving focus to the numeric Sent field flips the extra key to ".".
        await tester.enterText(find.widgetWithText(TextField, 'Sent'), '59');
        await pumpRow(tester);
        expect(keyInRow('.'), findsOneWidget);
        expect(keyInRow('/'), findsNothing);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('under comma conventions the extra key is "," but "." in the Freq field', (tester) async {
      // Two marks that must not swap. An extension reads its own numeric
      // fields with the device's separators, so a "." there is grouping and
      // `0.5` becomes 5; the Freq field writes "." on every device, so a ","
      // there shows a mark its own value never carries.
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      NumberFormatting.instance.configure(decimal: ',', grouping: '.', locale: 'de_DE');
      try {
        raiseKeyboard(tester);
        await tester.pumpWidget(host(prefs: LoggingPreferences(showNumbersRow: true)));

        await tester.enterText(find.widgetWithText(TextField, 'Sent'), '59');
        await pumpRow(tester);
        expect(keyInRow(','), findsOneWidget);
        expect(keyInRow('.'), findsNothing);

        await openControl(tester, MdiIcons.radio);
        await tester.tap(find.widgetWithText(TextField, 'Frequency'));
        await pumpRow(tester);
        expect(keyInRow('.'), findsOneWidget);
        expect(keyInRow(','), findsNothing);
      } finally {
        NumberFormatting.instance.reset();
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('a secondary field gets the row too, and a tapped digit is typed, not just written', (tester) async {
      // Notes reaches the draft only through its own `onChanged`. A row that
      // wrote the field's controller directly — or that only knew the main
      // fields — would leave the digits on screen and off the logged QSO.
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        raiseKeyboard(tester);
        await tester.pumpWidget(
          host(
            prefs: LoggingPreferences(showNumbersRow: true),
            strip: ControlStripSettings(controlOrder: const ['time', 'radio', 'notes']),
          ),
        );
        await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW');
        await tester.pump();

        await openControl(tester, MdiIcons.noteOutline);
        await tester.tap(find.widgetWithText(TextField, 'Notes'));
        await pumpRow(tester);
        expect(find.byType(NumberKeys), findsOneWidget);
        expect(keyInRow('.'), findsOneWidget, reason: 'only the call field offers "/"');

        await tester.tap(keyInRow('5'));
        await tester.pump();
        await tester.tap(keyInRow('0'));
        await tester.pump();
        expect(tester.widget<TextField>(find.widgetWithText(TextField, 'Notes')).controller!.text, '50');

        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await settleControl(tester);
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        final logged = await waitForQsos(tester, 1);
        expect(logged.single.data['notes'], '50');
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('the More pane gets the row too, though it is a route of its own', (tester) async {
      // The pane's fields sit outside the panel's focus scope, so a row gated
      // on that scope alone vanishes the moment the pane opens.
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        raiseKeyboard(tester);
        await tester.pumpWidget(host(prefs: LoggingPreferences(showNumbersRow: true)));
        await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW');
        await tester.pump();

        await tester.tap(find.byIcon(MdiIcons.pencil), warnIfMissed: false);
        await tester.pumpAndSettle();
        // Far down the pane, which the raised keyboard has shortened.
        await tester.ensureVisible(find.widgetWithText(TextField, 'CQ Zone'));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(TextField, 'CQ Zone'));
        await pumpRow(tester);
        expect(find.byType(NumberKeys), findsOneWidget);

        await tester.tap(keyInRow('1'));
        await tester.pump();
        await tester.tap(keyInRow('4'));
        await tester.pump();
        expect(tester.widget<TextField>(find.widgetWithText(TextField, 'CQ Zone')).controller!.text, '14');

        await tester.tap(find.widgetWithText(FilledButton, 'Save'));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(TextField, 'Their call'));
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        final logged = await waitForQsos(tester, 1);
        expect((logged.single.data['their'] as Map)['cqZone'], 14);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets("the More pane's callsign field declares its own \"/\", and it leaves with the field", (tester) async {
      // The extra key comes from the focused field, not from which of the
      // panel's own nodes has focus — a rule keyed on the panel's call field
      // never sees the pane's.
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        raiseKeyboard(tester);
        await tester.pumpWidget(host(prefs: LoggingPreferences(showNumbersRow: true)));
        await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW');
        await tester.pump();

        await tester.tap(find.byIcon(MdiIcons.pencil), warnIfMissed: false);
        await tester.pumpAndSettle();
        final paneCall = find.descendant(of: find.byType(FormRenderer), matching: find.widgetWithText(TextField, 'Their call'));
        await tester.ensureVisible(paneCall);
        await tester.pumpAndSettle();
        await tester.tap(paneCall);
        await pumpRow(tester);
        expect(keyInRow('/'), findsOneWidget);

        await tester.ensureVisible(find.widgetWithText(TextField, 'CQ Zone'));
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(TextField, 'CQ Zone'));
        await pumpRow(tester);
        expect(keyInRow('.'), findsOneWidget);
        expect(keyInRow('/'), findsNothing);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('an extension field offers the extra key it declares, and only a single character', (tester) async {
      // The key is read off the descriptor the extension sent; a panel that
      // dropped `numbersRowKey` anywhere between the descriptor and the field
      // would offer the decimal separator in its place.
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        raiseKeyboard(tester);
        await tester.pumpWidget(
          host(
            prefs: LoggingPreferences(showNumbersRow: true),
            log: LogHooks(operation: running(['cqwpx']), qsosRepository: qsos),
            activities: ActivityHooks(
              activityControls: const [
                {
                  'key': 'cqwpx/theirZone',
                  'label': 'Zone',
                  'icon': 'flag-checkered',
                  'input': {'kind': 'text', 'refType': 'cqwpx', 'field': 'theirZone', 'numbersRowKey': '-'},
                },
                {
                  'key': 'cqwpx/theirName',
                  'label': 'Name',
                  'icon': 'flag-checkered',
                  // Too long for a key the row sizes like a digit.
                  'input': {'kind': 'text', 'refType': 'cqwpx', 'field': 'theirName', 'numbersRowKey': 'AB'},
                },
                {
                  'key': 'pota/hunter',
                  'label': 'POTA',
                  'icon': 'pine-tree',
                  // Declares nothing: a reference field's own default.
                  'input': {'kind': 'refList', 'refType': 'pota'},
                },
              ],
            ),
          ),
        );

        Future<void> focus(String label) async {
          tester.widget<TextField>(find.widgetWithText(TextField, label)).focusNode!.requestFocus();
          await pumpRow(tester);
        }

        await focus('Zone');
        expect(keyInRow('-'), findsOneWidget);
        expect(keyInRow('.'), findsNothing);

        await focus('Name');
        expect(keyInRow('.'), findsOneWidget);
        expect(keyInRow('AB'), findsNothing);

        await openControl(tester, MdiIcons.pineTree);
        await focus('POTA');
        expect(keyInRow('-'), findsOneWidget);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('a read-only field gets no row, since a tap would still write into it', (tester) async {
      // EditableText's own user-edit path does not check `readOnly`, so the
      // row's gate is the only thing keeping digits out of a serial the
      // contest numbers itself.
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        raiseKeyboard(tester);
        await tester.pumpWidget(
          host(
            prefs: LoggingPreferences(showNumbersRow: true),
            log: LogHooks(operation: running(['cqwpx']), qsosRepository: qsos),
            activities: ActivityHooks(
              activityControls: const [
                {
                  'key': 'cqwpx/ourSerial',
                  'label': 'Our #',
                  'icon': 'flag-checkered',
                  'input': {
                    'kind': 'serial',
                    'refType': 'cqwpx',
                    'field': 'ourSerial',
                    'editable': false,
                    'sequence': {'key': 'serial'},
                  },
                },
              ],
            ),
          ),
        );
        await tester.tap(find.widgetWithText(TextField, 'Their call'));
        await pumpRow(tester);
        expect(find.byType(NumberKeys), findsOneWidget, reason: 'guard the premise: the row is up for an editable field');

        final serial = tester.widget<TextField>(find.widgetWithText(TextField, 'Our #'));
        serial.focusNode!.requestFocus();
        await pumpRow(tester);
        expect(serial.focusNode!.hasFocus, isTrue);
        expect(find.byType(NumberKeys), findsNothing);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('a field outside the panel gets no row', (tester) async {
      // The row is the panel's: without the scope check, focus anywhere else
      // in the app would leave it up, typing into a field the panel knows
      // nothing about.
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        raiseKeyboard(tester);
        final elsewhere = FocusNode();
        addTearDown(elsewhere.dispose);
        await tester.pumpWidget(
          host(
            prefs: LoggingPreferences(showNumbersRow: true),
            trailing: TextField(
              focusNode: elsewhere,
              decoration: const InputDecoration(labelText: 'Elsewhere'),
            ),
          ),
        );
        await tester.tap(find.widgetWithText(TextField, 'Their call'));
        await pumpRow(tester);
        expect(find.byType(NumberKeys), findsOneWidget, reason: 'guard the premise: the row is up for a panel field');

        await tester.tap(find.widgetWithText(TextField, 'Elsewhere'));
        await pumpRow(tester);
        expect(elsewhere.hasFocus, isTrue);
        expect(find.byType(NumberKeys), findsNothing);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('the extra key can be turned off', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        raiseKeyboard(tester);
        await tester.pumpWidget(host(prefs: LoggingPreferences(showNumbersRow: true, showExtraInNumbersRow: false)));
        await tester.tap(find.widgetWithText(TextField, 'Their call')); // mobile starts unfocused
        await pumpRow(tester);
        expect(find.byType(NumberKeys), findsOneWidget);
        expect(keyInRow('.'), findsNothing);
        expect(keyInRow('/'), findsNothing);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });
  });

  testWidgets('space advances focus call → sent → rcvd → call', (tester) async {
    await tester.pumpWidget(host());

    TextField field(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));

    await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW');
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(field('Their call').controller!.text, 'W1AW', reason: 'space must not clear the call');
    expect(field('Sent').focusNode!.hasFocus, isTrue);
    // Cursor placed at the end on focus, not selecting the default RST.
    expect(field('Sent').controller!.selection.isCollapsed, isTrue);
    expect(field('Sent').controller!.selection.baseOffset, field('Sent').controller!.text.length);

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(field('Rcvd').focusNode!.hasFocus, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(field('Their call').focusNode!.hasFocus, isTrue);
    // Cursor placed at the end on refocus, not selecting the call — a stray
    // keystroke right after cycling back shouldn't wipe out what's typed.
    expect(field('Their call').controller!.selection.isCollapsed, isTrue);
    expect(field('Their call').controller!.selection.baseOffset, field('Their call').controller!.text.length);
  });

  testWidgets('Shift-Space walks back call → rcvd → sent', (tester) async {
    await tester.pumpWidget(host());
    TextField field(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));
    Future<void> shiftSpace() async {
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pump();
    }

    await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW');
    await tester.pump();
    await shiftSpace();
    // Unbound, a shifted space reaches the call field as text and walks FORWARD.
    expect(field('Rcvd').focusNode!.hasFocus, isTrue, reason: 'back from Call wraps to the last field, as Shift-Tab does');
    expect(field('Their call').controller!.text, 'W1AW');
    await shiftSpace();
    expect(field('Sent').focusNode!.hasFocus, isTrue);
    await shiftSpace();
    expect(field('Their call').focusNode!.hasFocus, isTrue);
  });

  testWidgets('space cycles through contest exchange fields, not just the built-in ones', (tester) async {
    // A contest exchange is a PRIMARY field, so it takes its turn in the same
    // keyboard cycle as Sent/Rcvd — an operator running a contest never leaves
    // the keyboard, and a field that Tab reaches but Space skips strands them
    // mid-QSO. `_advancePrimaryFocus` listed these from the start; Space's own
    // caller had a separate hardcoded list that didn't, so they cycled on Tab
    // and sat inert on Space.
    const controls = [
      {
        'key': 'cqwpx/ourSerial',
        'label': 'Our #',
        'icon': 'flag-checkered',
        'input': {
          'kind': 'serial',
          'refType': 'cqwpx',
          'field': 'ourSerial',
          'sequence': {'key': 'serial'},
        },
      },
      {
        'key': 'cqwpx/theirSerial',
        'label': 'Their #',
        'icon': 'flag-checkered',
        'input': {'kind': 'text', 'refType': 'cqwpx', 'field': 'theirSerial', 'numeric': true},
      },
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoggingControls(
            log: LogHooks(operation: running(['cqwpx']), qsosRepository: qsos),
            radio: baseRadio(),
            activities: ActivityHooks(activityControls: controls),
          ),
        ),
      ),
    );
    await tester.pump();

    TextField field(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));

    await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW');
    await tester.pump();

    // Call → Sent → Rcvd, as before.
    for (final label in ['Sent', 'Rcvd']) {
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();
      expect(field(label).focusNode!.hasFocus, isTrue, reason: 'space should reach $label');
    }

    // …then the exchanges, in declared order, before wrapping to Call.
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(field('Our #').focusNode!.hasFocus, isTrue, reason: 'space advances Rcvd → Our #');

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(field('Their #').focusNode!.hasFocus, isTrue, reason: 'space advances Our # → Their # — a serial is not skipped');

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(field('Their call').focusNode!.hasFocus, isTrue, reason: 'and wraps back to Call');
    // Space is the advance shortcut here, never a literal character.
    expect(field('Our #').controller!.text.contains(' '), isFalse);
    expect(field('Their #').controller!.text.contains(' '), isFalse);
  });

  testWidgets('a skipFocus serial is passed over by Space and Tab, reached by the arrows, and stepped by a period or comma', (tester) async {
    // The mutation this catches: `skipFocus` read by Space but not by Tab (or
    // the reverse) — the two walks drifting is what `_primaryFields` exists to
    // prevent. And the step keys are useless if the digits-only filter runs
    // first and eats them, which only the real field's formatter order shows.
    const controls = [
      {
        'key': 'cqwpx/ourSerial',
        'label': 'Our #',
        'icon': 'flag-checkered',
        'skipFocus': true,
        'input': {
          'kind': 'serial',
          'refType': 'cqwpx',
          'field': 'ourSerial',
          'sequence': {'key': 'serial'},
        },
      },
      {
        'key': 'cqwpx/theirSerial',
        'label': 'Their #',
        'icon': 'flag-checkered',
        'input': {'kind': 'text', 'refType': 'cqwpx', 'field': 'theirSerial', 'numeric': true},
      },
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoggingControls(
            log: LogHooks(operation: running(['cqwpx']), qsosRepository: qsos),
            radio: baseRadio(),
            activities: ActivityHooks(activityControls: controls),
          ),
        ),
      ),
    );
    await tester.pump();

    TextField field(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));

    field('Rcvd').focusNode!.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(field('Their #').focusNode!.hasFocus, isTrue, reason: 'Space passes over Our #');

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(field('Their call').focusNode!.hasFocus, isTrue);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pump();
    expect(field('Their #').focusNode!.hasFocus, isTrue, reason: 'Shift-Tab from Call wraps to the last field');
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pump();
    expect(field('Rcvd').focusNode!.hasFocus, isTrue, reason: 'Shift-Tab passes over Our #');

    field('Rcvd').controller!.selection = TextSelection.collapsed(offset: field('Rcvd').controller!.text.length);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(field('Our #').focusNode!.hasFocus, isTrue, reason: 'the arrows still stop on a skipped field');

    await tester.enterText(find.widgetWithText(TextField, 'Our #'), '41');
    await tester.enterText(find.widgetWithText(TextField, 'Our #'), '41.');
    await tester.pump();
    expect(field('Our #').controller!.text, '42');
    await tester.enterText(find.widgetWithText(TextField, 'Our #'), '42,');
    await tester.pump();
    expect(field('Our #').controller!.text, '41');
    await tester.enterText(find.widgetWithText(TextField, 'Their #'), '17');
    await tester.enterText(find.widgetWithText(TextField, 'Their #'), '17.');
    await tester.pump();
    expect(field('Their #').controller!.text, '18', reason: 'the received serial steps too');
  });

  testWidgets('Backspace in an empty field goes back to the previous stop, as if deleting the space between them', (tester) async {
    // The mutations this catches: the walk ignoring `skipFocus` (landing on
    // Our #, a stop Space never made), firing in a field that still has text
    // to delete, firing on a key repeat (held Backspace emptying Their # then
    // marching on into the reports), or wrapping from Call to the last field.
    const controls = [
      {
        'key': 'cqwpx/ourSerial',
        'label': 'Our #',
        'icon': 'flag-checkered',
        'skipFocus': true,
        'input': {
          'kind': 'serial',
          'refType': 'cqwpx',
          'field': 'ourSerial',
          'sequence': {'key': 'serial'},
        },
      },
      {
        'key': 'cqwpx/theirSerial',
        'label': 'Their #',
        'icon': 'flag-checkered',
        'input': {'kind': 'text', 'refType': 'cqwpx', 'field': 'theirSerial', 'numeric': true},
      },
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoggingControls(
            log: LogHooks(operation: running(['cqwpx']), qsosRepository: qsos),
            radio: baseRadio(),
            activities: ActivityHooks(activityControls: controls),
          ),
        ),
      ),
    );
    await tester.pump();

    TextField field(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));
    bool focused(String label) => field(label).focusNode!.hasFocus;

    await tester.showKeyboard(find.widgetWithText(TextField, 'Their #'));
    tester.testTextInput.updateEditingValue(const TextEditingValue(text: '7', selection: TextSelection.collapsed(offset: 1)));
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
    await tester.pump();
    expect(focused('Their #'), isTrue, reason: 'a field with text deletes it and stays');
    expect(field('Their #').controller!.text, '');

    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.backspace);
    await tester.pump();
    expect(focused('Their #'), isTrue, reason: 'a held Backspace stops once the field is empty');

    await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
    await tester.pump();
    expect(focused('Rcvd'), isTrue, reason: 'passes over the skipped Our #, as Shift-Tab does');

    await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
    await tester.pump();
    expect(focused('Sent'), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
    await tester.pump();
    expect(focused('Their call'), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
    await tester.pump();
    expect(focused('Their call'), isTrue, reason: 'nothing comes before the first field — no wrap');
  });

  testWidgets('a received serial that is not digits-only never steps', (tester) async {
    // nrrl-nfd's shape: a digimode QSO logs a locator in Their #, and a step
    // keeps only digits — a stray comma would turn `JP50` into `49`.
    const controls = [
      {
        'key': 'nrrl-nfd/theirSerial',
        'label': 'Their #',
        'icon': 'flag-checkered',
        'input': {'kind': 'text', 'refType': 'nrrl-nfd', 'field': 'theirSerial', 'maxLength': 6},
      },
    ];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoggingControls(
            log: LogHooks(operation: running(['nrrl-nfd']), qsosRepository: qsos),
            radio: baseRadio(),
            activities: ActivityHooks(activityControls: controls),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.enterText(find.widgetWithText(TextField, 'Their #'), 'JP50');
    await tester.enterText(find.widgetWithText(TextField, 'Their #'), 'JP50,');
    await tester.pump();
    expect(tester.widget<TextField>(find.widgetWithText(TextField, 'Their #')).controller!.text, 'JP50,');
  });

  testWidgets('tab reaches the contest exchange fields as well', (tester) async {
    const controls = [
      {
        'key': 'c/exchange',
        'label': 'Exch',
        'icon': 'flag-checkered',
        'input': {'kind': 'text', 'refType': 'c', 'field': 'exchange'},
      },
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoggingControls(
            log: LogHooks(operation: running(['c']), qsosRepository: qsos),
            radio: baseRadio(),
            activities: ActivityHooks(activityControls: controls),
          ),
        ),
      ),
    );
    await tester.pump();

    tester.widget<TextField>(find.widgetWithText(TextField, 'Their call')).focusNode!.requestFocus();
    await tester.pump();

    var reached = false;
    for (var i = 0; i < 8 && !reached; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      reached = tester.widget<TextField>(find.widgetWithText(TextField, 'Exch')).focusNode!.hasFocus;
    }
    expect(reached, isTrue, reason: 'Tab traversal must reach a primary exchange field');
  });

  testWidgets('a space from an on-screen keyboard advances focus too, not just the hardware Space key', (tester) async {
    await tester.pumpWidget(host());
    TextField field(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));

    // A virtual keyboard delivers a space as a text edit, not a key event, so
    // the panel's Space shortcut never fires and the field's own filter would
    // otherwise strip the space silently. `enterText` goes through the input
    // connection and the field's formatters — exactly that soft-keyboard path,
    // where `sendKeyEvent` (the test above) is the hardware path.
    await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW');
    await tester.pump();
    await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW ');
    await tester.pump(); // let the interceptor's deferred handler run

    expect(field('Their call').controller!.text, 'W1AW', reason: 'the soft-keyboard space is consumed, not inserted');
    expect(field('Sent').focusNode!.hasFocus, isTrue, reason: 'a virtual-keyboard space must advance focus');

    // Sent's own filter also strips spaces — the interceptor has to run there
    // too, or Space would be a dead key in every field but Call.
    await tester.enterText(find.widgetWithText(TextField, 'Sent'), ' ');
    await tester.pump();
    expect(field('Rcvd').focusNode!.hasFocus, isTrue);
  });

  testWidgets('an exchange field refuses keyboard help like every other main field', (tester) async {
    // A county code is not prose. With only autocorrect off, Android keeps
    // its suggestion strip over the field and iOS turns a typed `-` into a
    // dash the formatters never undo.
    const controls = [
      {
        'key': 'qp/county',
        'label': 'County',
        'icon': 'flag-checkered',
        'input': {'kind': 'text', 'refType': 'qp', 'field': 'county'},
      },
    ];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoggingControls(
            log: LogHooks(operation: running(['qp']), qsosRepository: qsos),
            radio: baseRadio(),
            activities: ActivityHooks(activityControls: controls),
          ),
        ),
      ),
    );
    await tester.pump();
    final field = tester.widget<TextField>(find.widgetWithText(TextField, 'County'));
    // Sent is a fixed main field; the exchange refuses exactly what it does.
    final sent = tester.widget<TextField>(find.widgetWithText(TextField, 'Sent'));
    expect(
      (field.autocorrect, field.enableSuggestions, field.smartDashesType, field.smartQuotesType),
      (sent.autocorrect, sent.enableSuggestions, sent.smartDashesType, sent.smartQuotesType),
    );
    expect(field.enableSuggestions, isFalse);
    expect(field.smartDashesType, SmartDashesType.disabled);
  });

  testWidgets('an on-screen-keyboard space advances out of a contest exchange too', (tester) async {
    // The soft-keyboard half of the same rule. Without the panel's Space
    // formatter installed FIRST on an `ExchangeField`, a phone — where there
    // IS no hardware Space — has no way out of an exchange field, however
    // well the hardware path is covered.
    const controls = [
      {
        'key': 'cqwpx/ourSerial',
        'label': 'Our #',
        'icon': 'flag-checkered',
        'input': {
          'kind': 'serial',
          'refType': 'cqwpx',
          'field': 'ourSerial',
          'sequence': {'key': 'serial'},
        },
      },
      {
        'key': 'cqwpx/theirSerial',
        'label': 'Their #',
        'icon': 'flag-checkered',
        'input': {'kind': 'text', 'refType': 'cqwpx', 'field': 'theirSerial', 'numeric': true},
      },
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoggingControls(
            log: LogHooks(operation: running(['cqwpx']), qsosRepository: qsos),
            radio: baseRadio(),
            activities: ActivityHooks(activityControls: controls),
          ),
        ),
      ),
    );
    await tester.pump();

    TextField field(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));

    field('Our #').focusNode!.requestFocus();
    await tester.pump();

    // Both fields are numeric, so digitsOnly would silently eat the space if
    // the interceptor weren't ahead of it — the exact dead-key symptom.
    // Entered in two steps because the interceptor recognises the gesture by
    // diffing: a LONE space appended to what was already there, not a paste
    // that happens to contain one.
    await tester.enterText(find.widgetWithText(TextField, 'Our #'), '7');
    await tester.pump();
    await tester.enterText(find.widgetWithText(TextField, 'Our #'), '7 ');
    await tester.pump(); // let the interceptor's deferred handler run
    expect(field('Our #').controller!.text, '7', reason: 'the space is consumed, not inserted');
    expect(field('Their #').focusNode!.hasFocus, isTrue, reason: 'and it advances to the next primary field');

    await tester.enterText(find.widgetWithText(TextField, 'Their #'), '12');
    await tester.pump();
    await tester.enterText(find.widgetWithText(TextField, 'Their #'), '12 ');
    await tester.pump();
    expect(field('Their call').focusNode!.hasFocus, isTrue, reason: 'wrapping back to Call');
  });

  testWidgets('a pasted value containing a space is filtered normally, not treated as an advance', (tester) async {
    await tester.pumpWidget(host());
    TextField field(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));

    // Only a lone single-space insertion is the advance gesture. A multi-char
    // edit that merely contains a space (a paste) must fall through to the
    // callsign filter, which drops the space — focus stays put.
    await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1 AW');
    await tester.pump();

    expect(field('Their call').controller!.text, 'W1AW', reason: 'the callsign filter strips the space');
    expect(field('Their call').focusNode!.hasFocus, isTrue, reason: 'a paste is not a Space-to-advance gesture');
  });

  testWidgets('a soft-keyboard space is a LITERAL character while a command awaits its parameter, not an advance', (tester) async {
    // Locks the observable virtual-path behavior in command free-text mode: a
    // soft-keyboard space must land in the field, not consume-and-advance. The
    // hardware test above uses sendKeyEvent, which bypasses formatters, so this
    // is the only coverage for the input-connection path here. (The interceptor
    // branches use the NARROWER interceptor, which stands aside for every space
    // but the double-space that exits the field — and even if it didn't,
    // _handleSpace re-inserts the literal space for those modes, a safety net
    // this test also exercises end to end. The exit itself is covered below.)
    Future<Map<String, dynamic>?> fakeReloadPrefix(String input, [Map<String, dynamic>? operation, Map<String, dynamic>? qso, bool execute = false]) async {
      if (input.trim().toUpperCase() == 'RELOAD') return {'expectsParams': true};
      return null;
    }

    await tester.pumpWidget(host(commands: CommandHooks(interpretCommand: fakeReloadPrefix)));
    TextField field(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));

    await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'RELOAD');
    await tester.pump(const Duration(milliseconds: 200)); // let the debounced interpret() switch modes

    // Typing a space via the input connection (soft keyboard) once RELOAD is
    // recognized: it must land in the field, not consume and advance focus.
    await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'RELOAD ');
    await tester.pump();

    expect(field('Their call').controller!.text, 'RELOAD ', reason: 'the space is a literal parameter character here');
    expect(field('Their call').focusNode!.hasFocus, isTrue, reason: 'focus must not advance mid-command');
  });

  testWidgets('Shift-Space is a literal character while a command awaits its parameter, even typed at once', (tester) async {
    // Read off the debounced interpretation alone, "RELOAD" Shift-Spaced in
    // one motion walks the operator back a field with the space lost.
    Future<Map<String, dynamic>?> fakeReloadPrefix(String input, [Map<String, dynamic>? operation, Map<String, dynamic>? qso, bool execute = false]) async {
      if (input.trim().toUpperCase() == 'RELOAD') return {'expectsParams': true};
      return null;
    }

    await tester.pumpWidget(host(commands: CommandHooks(interpretCommand: fakeReloadPrefix)));
    TextField field(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));
    await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'RELOAD');
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pump();
    expect(field('Their call').controller!.text, 'RELOAD ');
    expect(field('Their call').focusNode!.hasFocus, isTrue);
  });

  group('the entry row is a loop, not a waypoint', () {
    // Tab used to fall through to Flutter's own traversal at both ends of the
    // row, which walks on into the secondary-control chips and the Log button.
    // An operator running a pileup tabs by feel: landing on a button (where the
    // next keystroke does nothing, or worse, logs) costs a QSO. The rules here
    // are specified in docs/design/logging-fields.md.
    TextField field(WidgetTester tester, String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));

    testWidgets('Tab off the last main field returns to the call field', (tester) async {
      await tester.pumpWidget(host());

      field(tester, 'Rcvd').focusNode!.requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();

      expect(field(tester, 'Their call').focusNode!.hasFocus, isTrue, reason: 'Tab past the last field wraps to Call rather than leaving the row');
    });

    testWidgets('Shift-Tab off the call field goes to the last main field', (tester) async {
      await tester.pumpWidget(host());

      field(tester, 'Their call').focusNode!.requestFocus();
      await tester.pump();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pump();

      expect(field(tester, 'Rcvd').focusNode!.hasFocus, isTrue, reason: 'Shift-Tab wraps backwards to the last field, not out of the row');
    });

    testWidgets('Tab in the MIDDLE of the row is left to the ordinary traversal', (tester) async {
      // The edges are the only thing worth intercepting. If this ever fails it
      // means the handler started claiming interior Tabs, at which point the
      // row's order lives in two places (here and Flutter's geometry sort) and
      // they will disagree the first time the layout changes.
      await tester.pumpWidget(host());

      field(tester, 'Their call').focusNode!.requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();

      expect(field(tester, 'Sent').focusNode!.hasFocus, isTrue);
    });
  });

  group('arrow keys travel between fields at the value edges', () {
    // Reading back a logged exchange means walking the row with the arrows; the
    // caret stopping dead at a field boundary forces a reach for the mouse.
    TextField field(WidgetTester tester, String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));

    testWidgets('right arrow at the end of a value moves to the START of the next field', (tester) async {
      await tester.pumpWidget(host());

      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW');
      await tester.pump();
      // enterText leaves the caret at the end — the edge the rule is about.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();

      expect(field(tester, 'Sent').focusNode!.hasFocus, isTrue);
      // Position 0, NOT the usual cursor-at-end: the caret keeps travelling in
      // the direction it was pushed. This is the one path that overrides the
      // end-of-value default every other kind of focus change wants.
      expect(field(tester, 'Sent').controller!.selection.baseOffset, 0);
    });

    testWidgets('left arrow at position 0 moves to the END of the previous field', (tester) async {
      await tester.pumpWidget(host());

      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW');
      await tester.pump();
      field(tester, 'Sent').focusNode!.requestFocus();
      await tester.pump();
      final sent = field(tester, 'Sent').controller!;
      sent.selection = const TextSelection.collapsed(offset: 0);
      await tester.pump();

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pump();

      expect(field(tester, 'Their call').focusNode!.hasFocus, isTrue);
      expect(field(tester, 'Their call').controller!.selection.baseOffset, 4, reason: 'lands at the end of "W1AW"');
    });

    testWidgets('the traversal wraps at both ends of the row', (tester) async {
      await tester.pumpWidget(host());

      field(tester, 'Rcvd').focusNode!.requestFocus();
      await tester.pump();
      field(tester, 'Rcvd').controller!.selection = TextSelection.collapsed(offset: field(tester, 'Rcvd').controller!.text.length);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();

      expect(field(tester, 'Their call').focusNode!.hasFocus, isTrue);
    });

    testWidgets('a modified arrow key is left to the platform', (tester) async {
      // Cmd/Option+arrow are line- and word-wise caret moves. Claiming them
      // would take a real editing gesture away and teleport the operator into
      // another field instead. Shift is the only modifier that means anything
      // here, and only because it reverses Tab.
      await tester.pumpWidget(host());

      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW');
      await tester.pump();

      await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
      await tester.pump();

      expect(field(tester, 'Their call').focusNode!.hasFocus, isTrue, reason: 'Cmd+Right is a caret move, not a field change');
      expect(field(tester, 'Sent').focusNode!.hasFocus, isFalse);
    });

    testWidgets('a Tab that goes nowhere leaves no caret instruction behind', (tester) async {
      // With the call field the ONLY primary field, Tab wraps onto the node
      // that already has focus, so no focus listener runs. A caret instruction
      // written unconditionally by the move would sit there uncollected, and
      // the next field to focus — Frequency, which is not even a primary field
      // — would take it and put its caret at 0 instead of the end of "14285".
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: LoggingControls(log: baseLog(), radio: baseRadio(), prefs: LoggingPreferences(showRSTFields: false)),
          ),
        ),
      );
      await tester.pump();

      // Give Frequency a value FIRST — it is the give-away field (it shares the
      // same focus listener but is a secondary-control field, so it must never
      // resolve one of these), and an empty one would swallow the stale
      // instruction harmlessly before the assertion could see it.
      await openControl(tester, MdiIcons.radio);
      await tester.enterText(find.widgetWithText(TextField, 'Frequency'), '14285');
      await tester.pump();
      await openControl(tester, MdiIcons.radio); // collapse — focus returns to Call

      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW');
      await tester.pump();
      // The no-op wrap: Call is the only primary field, so this lands on the
      // node that already has focus and no listener runs.
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();

      await openControl(tester, MdiIcons.radio);
      final freq = tester.widget<TextField>(find.widgetWithText(TextField, 'Frequency'));

      expect(freq.controller!.selection.baseOffset, 5, reason: 'Frequency keeps cursor-at-end; it must not inherit a stale instruction');
    });

    testWidgets('an arrow key INSIDE a value still just moves the caret', (tester) async {
      // The whole point is that this stays ordinary text editing. A handler that
      // grabbed every arrow key would make the fields unnavigable.
      await tester.pumpWidget(host());

      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW');
      await tester.pump();
      final call = field(tester, 'Their call').controller!;
      call.selection = const TextSelection.collapsed(offset: 2);
      await tester.pump();

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();

      expect(field(tester, 'Their call').focusNode!.hasFocus, isTrue, reason: 'focus must not leave mid-value');
    });
  });

  group('double space exits a field that accepts spaces', () {
    // A command awaiting parameters turns the call field into free text, where
    // a space is a character rather than "next field". Without an exit gesture
    // the field is a keyboard dead end — the operator has to reach for the
    // mouse, mid-QSO, which is exactly what the entry row exists to avoid.
    Future<Map<String, dynamic>?> reloadPrefix(String input, [Map<String, dynamic>? operation, Map<String, dynamic>? qso, bool execute = false]) async {
      if (input.trim().toUpperCase() == 'RELOAD') return {'expectsParams': true};
      return null;
    }

    TextField field(WidgetTester tester, String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));

    testWidgets('a second hardware space removes both and advances', (tester) async {
      await tester.pumpWidget(host(commands: CommandHooks(interpretCommand: reloadPrefix)));

      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'RELOAD');
      await tester.pump(const Duration(milliseconds: 200)); // debounced interpret() switches modes

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();
      expect(field(tester, 'Their call').controller!.text, 'RELOAD ', reason: 'the first space is a literal parameter character');
      expect(field(tester, 'Their call').focusNode!.hasFocus, isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();
      expect(field(tester, 'Their call').controller!.text, 'RELOAD', reason: 'both spaces come off — the value left behind carries neither');
      expect(field(tester, 'Sent').focusNode!.hasFocus, isTrue);
    });

    testWidgets('a second soft-keyboard space does the same', (tester) async {
      // The path that actually matters on a phone: there IS no hardware Space
      // there, and the command modes used to drop the interceptor entirely, so
      // the field had no keyboard exit at all.
      await tester.pumpWidget(host(commands: CommandHooks(interpretCommand: reloadPrefix)));

      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'RELOAD');
      await tester.pump(const Duration(milliseconds: 200));
      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'RELOAD ');
      await tester.pump();
      expect(field(tester, 'Their call').controller!.text, 'RELOAD ');

      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'RELOAD  ');
      await tester.pump(); // let the interceptor's deferred handler run

      expect(field(tester, 'Their call').controller!.text, 'RELOAD');
      expect(field(tester, 'Sent').focusNode!.hasFocus, isTrue);
    });

    testWidgets("iOS's \".\" shortcut is the exit gesture in disguise, not punctuation", (tester) async {
      // Found on the simulator: with a space already in the text, iOS turns the
      // second space-bar press into ONE edit replacing that space with ". ", so
      // it never looks like a space insertion and a period landed in the field.
      // It can only happen in a space-accepting field — everywhere else the
      // first space is consumed before it reaches the text, leaving iOS nothing
      // to convert.
      // The matcher is iOS-gated (an Android IME's smart punctuation could
      // produce the same shape and would swallow a deliberately typed "."), so
      // the platform has to be iOS or this passes for the wrong reason.
      // Restored in a finally: the framework's invariant check runs before any
      // tearDown.
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      try {
        await tester.pumpWidget(host(commands: CommandHooks(interpretCommand: reloadPrefix)));

        await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'RELOAD');
        await tester.pump(const Duration(milliseconds: 200));
        await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'RELOAD ');
        await tester.pump();

        // Exactly what iOS sends, traced on an iPhone 17 Pro simulator: TWO
        // edits, the first REPLACING the trailing space with a period at the
        // same length, the second re-adding the space.
        //
        // Sent back to back with NO pump between them, which is the whole point:
        // on the device both edits are applied synchronously before any
        // microtask runs. Pumping in between drains our deferred handler early
        // and the test then passes against code that leaves the period behind on
        // a real phone — which is exactly what happened.
        //
        // `updateEditingValue` rather than `enterText` so each edit goes to
        // whatever client is attached at the time, as the real ones do.
        tester.testTextInput.updateEditingValue(const TextEditingValue(text: 'RELOAD.', selection: TextSelection.collapsed(offset: 7)));
        tester.testTextInput.updateEditingValue(const TextEditingValue(text: 'RELOAD. ', selection: TextSelection.collapsed(offset: 8)));
        await tester.pump();

        expect(field(tester, 'Their call').controller!.text, 'RELOAD', reason: 'the whole gesture comes off — no period, no spaces');
        expect(field(tester, 'Sent').focusNode!.hasFocus, isTrue);
        expect(field(tester, 'Rcvd').focusNode!.hasFocus, isFalse, reason: 'one gesture advances one field, not two');
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('off iOS the same edit is left alone — a typed period survives', (tester) async {
      // The gate's reason for existing: the shape is generic enough that
      // another platform's IME could produce it, and there swallowing it would
      // silently eat a period the operator typed.
      await tester.pumpWidget(host(commands: CommandHooks(interpretCommand: reloadPrefix)));

      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'RELOAD');
      await tester.pump(const Duration(milliseconds: 200));
      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'RELOAD ');
      await tester.pump();
      tester.testTextInput.updateEditingValue(const TextEditingValue(text: 'RELOAD.', selection: TextSelection.collapsed(offset: 7)));
      await tester.pump();

      expect(field(tester, 'Their call').controller!.text, 'RELOAD.');
      expect(field(tester, 'Their call').focusNode!.hasFocus, isTrue);
    });

    testWidgets('a COMPLETE command exits too — the flags are not what makes a field space-accepting', (tester) async {
      // Third way into free-text mode, and the one the flags miss: once the
      // text holds a space, `_commandExpectsParams` latches on regardless of
      // what the interpretation says (see `_callsignModeSafeText`). A complete
      // command reached that way carries neither `expectsParams` nor
      // `mixedCase`, so keying the exit to those flags advanced focus while
      // leaving the trailing space sitting in the value.
      Future<Map<String, dynamic>?> completeAfterParam(String input, [Map<String, dynamic>? operation, Map<String, dynamic>? qso, bool execute = false]) async {
        final text = input.trim().toUpperCase();
        if (text == 'EXP') return {'expectsParams': true};
        if (text.startsWith('EXP ')) return {'describe': 'toggle experiment'}; // complete, no flags
        return null;
      }

      await tester.pumpWidget(host(commands: CommandHooks(interpretCommand: completeAfterParam)));

      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'EXP');
      await tester.pump(const Duration(milliseconds: 200));
      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'EXP LA');
      await tester.pump(const Duration(milliseconds: 200));
      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'EXP LA ');
      await tester.pump(const Duration(milliseconds: 200));
      expect(field(tester, 'Their call').controller!.text, 'EXP LA ', reason: 'test setup: space is literal here');

      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pump();

      expect(field(tester, 'Their call').controller!.text, 'EXP LA', reason: 'the trailing space comes off, whichever route put the field in free-text mode');
      expect(field(tester, 'Sent').focusNode!.hasFocus, isTrue);
    });

    testWidgets('a period typed deliberately is left alone', (tester) async {
      // The guard on the rule above: only the exact space→". " replacement is
      // claimed. A period typed by hand never follows a trailing space (it
      // lands after it, "RELOAD ." not "RELOAD. "), so it can't be mistaken
      // for the shortcut.
      await tester.pumpWidget(host(commands: CommandHooks(interpretCommand: reloadPrefix)));

      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'RELOAD');
      await tester.pump(const Duration(milliseconds: 200));
      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'RELOAD A');
      await tester.pump();
      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'RELOAD A.');
      await tester.pump();

      expect(field(tester, 'Their call').controller!.text, 'RELOAD A.');
      expect(field(tester, 'Their call').focusNode!.hasFocus, isTrue);
    });

    testWidgets('a space in the MIDDLE of the parameter is still literal', (tester) async {
      await tester.pumpWidget(host(commands: CommandHooks(interpretCommand: reloadPrefix)));

      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'RELOAD');
      await tester.pump(const Duration(milliseconds: 200));
      await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'RELOAD A B');
      await tester.pump();

      expect(field(tester, 'Their call').controller!.text, 'RELOAD A B', reason: 'only a space landing after an existing trailing space is an exit');
      expect(field(tester, 'Their call').focusNode!.hasFocus, isTrue);
    });
  });

  testWidgets('a contest exchange also gets the cursor at the end on focus', (tester) async {
    // The fixed primary fields have done this since they were written; the
    // exchange fields only ever got `selectAllOnFocus: false`, which stops the
    // select-all but leaves the caret wherever it last sat. Tabbing back into a
    // filled exchange then put the caret mid-value, so the next digit typed
    // landed in the middle of the number.
    const controls = [
      {
        'key': 'c/exchange',
        'label': 'Exch',
        'icon': 'flag-checkered',
        'input': {'kind': 'text', 'refType': 'c', 'field': 'exchange'},
      },
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoggingControls(
            log: LogHooks(operation: running(['c']), qsosRepository: qsos),
            radio: baseRadio(),
            activities: ActivityHooks(activityControls: controls),
          ),
        ),
      ),
    );
    await tester.pump();

    TextField field(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));

    await tester.enterText(find.widgetWithText(TextField, 'Exch'), '1234');
    await tester.pump();
    // Leave the caret somewhere in the middle, then come back to the field.
    field('Exch').controller!.selection = const TextSelection.collapsed(offset: 1);
    field('Their call').focusNode!.requestFocus();
    await tester.pump();
    field('Exch').focusNode!.requestFocus();
    await tester.pump();

    expect(field('Exch').controller!.selection.isCollapsed, isTrue, reason: 'never select the whole value');
    expect(field('Exch').controller!.selection.baseOffset, 4, reason: 'caret at the end, ready for the next digit');
  });

  testWidgets('a soft-keyboard space advances through State and Grid too, not only Call and Sent', (tester) async {
    // State and Grid carry the interceptor (their formatter list changed from
    // `const [UpperCaseTextFormatter()]` to include it); the hardware test
    // bypasses formatters, so dropping `_virtualSpace` from either would go
    // unnoticed on the virtual path without this. `enterText`ing the field's
    // current text plus one space is a genuine single-space insertion.
    //
    // Freq is intentionally NOT covered here: it uses a numeric keyboard
    // (numberWithOptions), which has no space bar, so a soft-keyboard space
    // can't occur in it on a device — the interceptor there is only defensive.
    await tester.pumpWidget(host(prefs: LoggingPreferences(showStateField: true, showGridField: true)));
    TextField field(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));

    await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW');
    await tester.pump();
    await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW ');
    await tester.pump();
    expect(field('Sent').focusNode!.hasFocus, isTrue);

    await tester.enterText(find.widgetWithText(TextField, 'Sent'), ' ');
    await tester.pump();
    expect(field('Rcvd').focusNode!.hasFocus, isTrue);

    await tester.enterText(find.widgetWithText(TextField, 'Rcvd'), ' ');
    await tester.pump();
    expect(field('State').focusNode!.hasFocus, isTrue, reason: 'space advances Rcvd → State');

    await tester.enterText(find.widgetWithText(TextField, 'State'), ' ');
    await tester.pump();
    expect(field('Grid').focusNode!.hasFocus, isTrue, reason: 'space advances State → Grid');

    await tester.enterText(find.widgetWithText(TextField, 'Grid'), ' ');
    await tester.pump();
    expect(field('Their call').focusNode!.hasFocus, isTrue, reason: 'space wraps Grid → Call');
  });

  testWidgets('on iOS the numeric fields (RST and Freq) use the numbers-and-punctuation keyboard, not a pure number pad', (tester) async {
    // numberWithOptions(signed: true) is the TextInputType that maps to iOS's
    // NumbersAndPunctuation keyboard: numbers up front, but WITH the symbols
    // these fields use and a space bar — so Space still rotates focus and RST
    // digits aren't buried behind the default keyboard's "123" key.
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    try {
      await tester.pumpWidget(host());
      await openControl(tester, MdiIcons.radio); // reveal the Frequency field
      TextField field(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));

      for (final label in ['Sent', 'Rcvd', 'Frequency']) {
        expect(field(label).keyboardType.signed, isTrue, reason: '$label should use the numbers-and-punctuation keyboard on iOS');
      }
    } finally {
      // Reset before the body returns — the binding's platform-override
      // invariant is checked before tearDown runs.
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('the logging code fields disable autocorrect, suggestions, and smart punctuation', (tester) async {
    // Callsigns, RSTs, grids, states, frequencies are codes, not prose — the
    // soft keyboard must not autocorrect / spell-check / predict / smart-
    // punctuate them. (autocorrect:false also disables iOS spell check.)
    await tester.pumpWidget(host(prefs: LoggingPreferences(showStateField: true, showGridField: true)));
    await openControl(tester, MdiIcons.radio); // reveal the Frequency field
    TextField field(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));

    for (final label in ['Sent', 'Rcvd', 'State', 'Grid', 'Frequency']) {
      final f = field(label);
      expect(f.autocorrect, isFalse, reason: '$label must not autocorrect/spell-check');
      expect(f.enableSuggestions, isFalse, reason: '$label must not show predictive suggestions');
      expect(f.smartDashesType, SmartDashesType.disabled, reason: '$label must not smart-dash');
      expect(f.smartQuotesType, SmartQuotesType.disabled, reason: '$label must not smart-quote');
    }
  });

  testWidgets('off iOS the numeric fields keep their platform-default keyboard', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    try {
      await tester.pumpWidget(host());
      await openControl(tester, MdiIcons.radio);
      TextField field(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));

      // RST falls back to the default keyboard (letters + space) — TextField
      // resolves the null we pass to TextInputType.text for a single-line
      // field. Freq keeps the decimal pad it has always used off iOS.
      expect(field('Sent').keyboardType, TextInputType.text);
      expect(field('Rcvd').keyboardType, TextInputType.text);
      expect(field('Frequency').keyboardType.decimal, isTrue);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('Tab cycles focus only through the logging controls, never escaping to a sibling', (tester) async {
    final outside = FocusNode(debugLabel: 'outside');
    addTearDown(outside.dispose);
    // A focusable field sits below the panel, standing in for the QSO list.
    await tester.pumpWidget(
      host(
        trailing: TextField(
          focusNode: outside,
          decoration: const InputDecoration(labelText: 'Outside'),
        ),
      ),
    );

    await tester.tap(find.widgetWithText(TextField, 'Their call'));
    await tester.pump();

    // Tab far more times than there are controls: focus must wrap within
    // the panel and never land on the sibling outside it.
    for (var i = 0; i < 12; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(outside.hasFocus, isFalse, reason: 'Tab escaped the logging controls on press ${i + 1}');
    }

    // Shift+Tab (reverse) is confined too.
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    for (var i = 0; i < 12; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
      expect(outside.hasFocus, isFalse, reason: 'Shift+Tab escaped the logging controls on press ${i + 1}');
    }
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
  });

  group('main field widths', () {
    /// The rendered width of one of the main logging fields, by its label.
    double widthOf(WidgetTester tester, String label) => tester.getSize(find.widgetWithText(TextField, label)).width;

    /// The width [text] actually paints at in [label]'s own field, read off
    /// the `EditableText` in the tree rather than re-derived from the style
    /// constants the widget uses — a test that recomputed those couldn't fail
    /// when they change.
    double paintedWidth(WidgetTester tester, String label, String text) {
      final editable = tester.widget<EditableText>(find.descendant(of: find.widgetWithText(TextField, label), matching: find.byType(EditableText)));
      return (TextPainter(
        text: TextSpan(text: text, style: editable.style),
        textDirection: TextDirection.ltr,
      )..layout()).width;
    }

    /// The bare gap between two adjacent fields, and the padding between a
    /// field's own left edge and where its value starts — the two things the
    /// row gives up once the fields are at their floors.
    double gapBetween(WidgetTester tester, String left, String right) =>
        tester.getTopLeft(find.widgetWithText(TextField, right)).dx - tester.getTopRight(find.widgetWithText(TextField, left)).dx;

    double innerPadding(WidgetTester tester, String label) =>
        tester.getTopLeft(find.descendant(of: find.widgetWithText(TextField, label), matching: find.byType(EditableText))).dx -
        tester.getTopLeft(find.widgetWithText(TextField, label)).dx;

    /// Pins the panel to [width] logical pixels. 600 tall throughout: only the
    /// horizontal budget is under test.
    ///
    /// Three frames because the row reserves the log button's MEASURED width:
    /// the first resolves against the fallback, the second against the real
    /// thing once that measurement lands. (A change of available width is not
    /// animated — see `LoggingEntryRow`'s width duration — so no settling is needed on
    /// top of that.)
    Future<void> pumpAt(WidgetTester tester, double width, {Widget? at}) async {
      await tester.binding.setSurfaceSize(Size(width, 600));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(at!);
      await tester.pump();
      await tester.pump();
    }

    /// Long enough for a field to finish animating to a new width. The first
    /// pump is the one that rebuilds with the new target (the focus listener
    /// defers its `setState` to the end of the frame in progress); the second
    /// runs the animation out. Not `pumpAndSettle`: the panel carries a 1Hz
    /// clock that never settles.
    Future<void> settleWidths(WidgetTester tester) async {
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
    }

    // Every field the panel can put in the row at once: the two RSTs, a
    // contest exchange, State and Grid — each with a different min, ideal or
    // max, which is what lets the order below be told apart.
    Widget crowded() => MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            const Expanded(child: SizedBox.shrink()),
            LoggingControls(
              log: LogHooks(operation: running(['contest']), qsosRepository: qsos),
              activities: ActivityHooks(
                activityControls: const [
                  {
                    'key': 'contest/exchange',
                    'label': 'Exch',
                    'icon': 'flag-checkered',
                    'input': {'kind': 'text', 'refType': 'contest', 'field': 'exchange'},
                  },
                ],
              ),
              prefs: LoggingPreferences(showStateField: true, showGridField: true),
            ),
          ],
        ),
      ),
    );

    /// Each field's [FieldChars], by label — the ones the row is built with.
    final chars = <String, FieldChars>{
      'Their call': callFieldChars,
      'Sent': rstFieldChars,
      'Rcvd': rstFieldChars,
      'State': stateFieldChars,
      'Grid': gridFieldChars,
      'Exch': exchangeFieldChars(const {'kind': 'text'}),
    };
    const trailing = ['Sent', 'Rcvd', 'State', 'Grid', 'Exch'];

    /// How wide a field of [n] characters is with its padding whole.
    double px(WidgetTester tester, int n) {
      final metrics = mainFieldMetrics(tester.element(find.widgetWithText(TextField, 'Sent')));
      return mainFieldValueWidth(metrics, n) + metrics.fullPadding;
    }

    // The widths below are in TEST-font units, where every glyph is a square
    // of the font size — roughly 1.7x the real face's advance, so the panel
    // runs out of room sooner here than on screen. At 1000 every field is at
    // its max; at 800 past its ideal; at 700 the callsign has its ideal and
    // the fields are on their way to theirs; at 670 there is room for any one
    // field to take its ideal with the padding whole; at 620 the fields are at
    // their mins and the callsign on its way to its ideal; below about 590 even
    // the mins don't fit; at 400 the gaps and padding are gone, and below that
    // the fields go under their mins.

    testWidgets('the callsign field always fits at least 6 characters', (tester) async {
      await pumpAt(tester, 500, at: crowded());

      // 6 characters is a full call with a portable suffix. Measured as the
      // field itself would paint it, so this fails if the minimum silently
      // stops covering the field's own padding or font.
      expect(
        widthOf(tester, 'Their call'),
        greaterThanOrEqualTo(paintedWidth(tester, 'Their call', 'W1AW/4')),
        reason: 'the callsign field is the one field always present — it never squeezes to nothing',
      );
    });

    testWidgets('with room to spare, every field reaches its max and the callsign takes the rest', (tester) async {
      await pumpAt(tester, 1000, at: crowded());
      for (final label in trailing) {
        expect(widthOf(tester, label), moreOrLessEquals(px(tester, chars[label]!.max!), epsilon: 0.01), reason: '$label at its max');
      }
      expect(widthOf(tester, 'Their call'), greaterThan(px(tester, callFieldChars.ideal) + 100));
    });

    testWidgets('the callsign reaches its ideal before any field leaves its min', (tester) async {
      await pumpAt(tester, 620, at: crowded());
      for (final label in trailing) {
        expect(widthOf(tester, label), moreOrLessEquals(px(tester, chars[label]!.min), epsilon: 0.01), reason: '$label waits at its min');
      }
      expect(widthOf(tester, 'Their call'), greaterThan(px(tester, callFieldChars.min)));
      expect(widthOf(tester, 'Their call'), lessThan(px(tester, callFieldChars.ideal)));
    });

    testWidgets('then the fields reach their ideals together, each in proportion to what it needs', (tester) async {
      await pumpAt(tester, 700, at: crowded());
      expect(widthOf(tester, 'Their call'), moreOrLessEquals(px(tester, callFieldChars.ideal), epsilon: 0.01));

      // The same fraction of the way there for every field that has a way to
      // go: an even split in pixels would have the one-character RST arrive
      // long before the three-character exchange.
      double progress(String label) {
        final (:min, :ideal, max: _) = chars[label]!;
        return (widthOf(tester, label) - px(tester, min)) / (px(tester, ideal) - px(tester, min));
      }

      expect(progress('Sent'), greaterThan(0.1));
      expect(progress('Sent'), lessThan(0.9));
      for (final label in ['Rcvd', 'Grid', 'Exch']) {
        expect(progress(label), moreOrLessEquals(progress('Sent'), epsilon: 0.01), reason: label);
      }
    });

    testWidgets('past their ideals the fields grow toward their maxes beside the callsign, the wider getting more', (tester) async {
      await pumpAt(tester, 800, at: crowded());
      final sentGrew = widthOf(tester, 'Sent') - px(tester, rstFieldChars.ideal);
      final callGrew = widthOf(tester, 'Their call') - px(tester, callFieldChars.ideal);
      expect(sentGrew, greaterThan(1));
      expect(widthOf(tester, 'Sent'), lessThan(px(tester, rstFieldChars.max!)));
      expect(callGrew, greaterThan(sentGrew), reason: 'in proportion to width, and the callsign is the widest');
      expect(widthOf(tester, 'State'), moreOrLessEquals(px(tester, stateFieldChars.max!), epsilon: 0.01), reason: 'a field at its max takes no more');
    });

    testWidgets('the focused field takes its ideal, and the others pay', (tester) async {
      await pumpAt(tester, 670, at: crowded());
      final call = widthOf(tester, 'Their call');

      await tester.tap(find.widgetWithText(TextField, 'Exch'));
      await settleWidths(tester);

      // The field you are typing in is worth reading, whatever the row's
      // budget — the ones you are not carry its share.
      expect(widthOf(tester, 'Exch'), moreOrLessEquals(px(tester, 6), epsilon: 0.01));
      expect(widthOf(tester, 'Sent'), moreOrLessEquals(px(tester, rstFieldChars.min), epsilon: 0.01));
      expect(widthOf(tester, 'Their call'), lessThan(call));

      // And it gives the width back on the way out.
      await tester.tap(find.widgetWithText(TextField, 'Sent'));
      await settleWidths(tester);
      expect(widthOf(tester, 'Sent'), moreOrLessEquals(px(tester, rstFieldChars.ideal), epsilon: 0.01));
      expect(widthOf(tester, 'Exch'), lessThan(px(tester, 6)));
    });

    testWidgets('a field animates to a new width rather than jumping there', (tester) async {
      await pumpAt(tester, 670, at: crowded());
      final before = widthOf(tester, 'Exch');

      await tester.tap(find.widgetWithText(TextField, 'Exch'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 30));

      // Caught in flight: past where it started, not yet where it's going.
      // Widths change on every focus move once the row is squeezed, so the
      // row has to follow the keyboard rather than snap at it.
      final midway = widthOf(tester, 'Exch');
      expect(midway, greaterThan(before), reason: 'it has started moving');
      expect(midway, lessThan(px(tester, 6)), reason: 'it has not arrived in one frame');

      await settleWidths(tester);
      expect(widthOf(tester, 'Exch'), moreOrLessEquals(px(tester, 6), epsilon: 0.01), reason: 'and it does arrive');
    });

    testWidgets('no field is squeezed past its min in characters of its own value', (tester) async {
      // Narrower than the mins fit in with their padding.
      await pumpAt(tester, 450, at: crowded());
      for (final label in trailing) {
        final min = chars[label]!.min;
        expect(widthOf(tester, label), greaterThanOrEqualTo(paintedWidth(tester, label, 'W' * min)), reason: '$label still shows $min characters');
      }
      expect(widthOf(tester, 'Grid'), greaterThan(widthOf(tester, 'Sent')), reason: 'a four-character min is wider than a three-character one');
    });

    testWidgets('with the gaps and padding gone, the fields go under their mins before the callsign does', (tester) async {
      await pumpAt(tester, 370, at: crowded());
      expect(gapBetween(tester, 'Sent', 'Rcvd'), 0);
      expect(widthOf(tester, 'Sent'), lessThan(paintedWidth(tester, 'Sent', 'WWW')), reason: 'a min is not a guarantee');
      for (final label in trailing) {
        expect(widthOf(tester, label), greaterThanOrEqualTo(paintedWidth(tester, label, 'WW')), reason: '$label stops at two characters');
      }
      expect(widthOf(tester, 'Their call'), greaterThanOrEqualTo(paintedWidth(tester, 'Their call', 'W1AW/4')));
    });

    testWidgets("short of the mins, the gaps and the fields' own padding go next", (tester) async {
      await pumpAt(tester, 620, at: crowded());
      final roomyGap = gapBetween(tester, 'Sent', 'Rcvd');
      final roomyPadding = innerPadding(tester, 'Sent');
      expect(roomyGap, greaterThan(0));
      expect(roomyPadding, greaterThan(0));

      // Below the point where every field is at its min, the only room left
      // is between and inside them — and it goes gradually, both together,
      // rather than snapping off at a breakpoint.
      await pumpAt(tester, 540, at: crowded());
      final tightGap = gapBetween(tester, 'Sent', 'Rcvd');
      final tightPadding = innerPadding(tester, 'Sent');
      expect(tightGap, lessThan(roomyGap));
      expect(tightPadding, lessThan(roomyPadding));

      await pumpAt(tester, 480, at: crowded());
      expect(gapBetween(tester, 'Sent', 'Rcvd'), lessThan(tightGap), reason: 'gradually, not in one step');
      expect(innerPadding(tester, 'Sent'), lessThan(tightPadding));

      // The callsign is still holding its own six characters — it is the LAST
      // thing the row gives up, after the gaps and the padding.
      expect(widthOf(tester, 'Their call'), greaterThanOrEqualTo(paintedWidth(tester, 'Their call', 'W1AW/4')));

      // And they go all the way to nothing, not to some residue. Material adds
      // 4pt a side to every `filled` field that no InputDecoration field
      // exposes (`_kInputExtraPadding`), so a value would otherwise stop 8pt
      // short of its own edge with no way to say otherwise; the row cancels it
      // with a negative content padding once it needs to.
      await pumpAt(tester, 400, at: crowded());
      expect(gapBetween(tester, 'Sent', 'Rcvd'), 0);
      expect(innerPadding(tester, 'Sent'), 0);
    });
  });
}
