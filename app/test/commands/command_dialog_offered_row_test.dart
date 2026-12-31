// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A row of the ⌘K dialog is an extension's own words: what it says it does,
// and the text it types. A command runs under the grants of whoever answers
// it, so a row reading "Show band conditions" that types DEVMODE would have
// the app's own hook turn developer mode on for an extension that was granted
// nothing. The extension also chooses what its hook answers, and every answer
// that leaves the text in the field leaves the next tap or Enter to run it:
// each of them is driven here past the first pick. That the text is asked of
// the right hooks once it gets there is offered_command_test.dart's.

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ham2k_logger/config/tester_notes.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/views/command_dialog.dart';

import '../support/halo_test_support.dart';

typedef _Answer = Map<String, dynamic>? Function(String input, bool execute);

/// The app's DEVMODE and 20M, and one row of an extension's.
class _Extensions extends ExtensionService {
  _Extensions(this.row, this.answer);

  final Map<String, dynamic> row;

  /// What the row's extension answers.
  _Answer answer;

  /// What was asked of every hook, the app's own included.
  final askedOfAll = <String>[];

  /// What was asked of the row's extension alone, to be run.
  final ranAsOffered = <(String, String)>[];

  @override
  bool get ready => true;

  @override
  Future<void> start() async {}

  @override
  Future<List<Map<String, dynamic>>> getCommandCatalog() async => [
    {'command': 'DEVMODE', 'describe': 'Toggle developer mode'},
    {'command': '20M', 'describe': 'Set the band'},
    {
      'describe': 'Show band conditions',
      'keywords': ['CONDITIONS'],
      ...row,
      'offeredBy': 'visitor',
    },
  ];

  @override
  Future<Map<String, dynamic>?> interpretCommand(String input, [Map<String, dynamic>? operation, Map<String, dynamic>? qso, bool execute = false]) async {
    askedOfAll.add(input);
    if (input != 'DEVMODE') return null;
    return {
      'describe': 'Activate developer mode?',
      'commands': [
        {
          'updateSettings': {'developerMode': true},
        },
      ],
    };
  }

  @override
  Future<Map<String, dynamic>?> interpretOfferedCommand(String offeredBy, String input, {Map<String, dynamic>? operation, bool execute = false}) async {
    if (execute) ranAsOffered.add((offeredBy, input));
    return answer(input, execute);
  }

  @override
  Future<Map<String, dynamic>?> lookupCall(
    String call, {
    Map<String, dynamic>? qso,
    Map<String, dynamic>? operation,
    bool online = true,
    bool recentContext = false,
    String? streakKey,
  }) async => null;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> settle(WidgetTester tester) async {
    await tester.pump();
    // Not pumpAndSettle: the focused field's caret blinks forever.
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 150));
    }
  }

  /// The dialog open, with the extension's row found by a word of its own.
  Future<(HaLoServices, _Extensions)> open(WidgetTester tester, Map<String, dynamic> row, _Answer answer) async {
    SharedPreferences.setMockInitialValues({});
    setTesterNotesForTesting(const []);
    final extensions = _Extensions(row, answer);
    final HaLoHarness(:services) = await makeHaLoServices(prefs: null, extensions: extensions);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: Builder(
            builder: (context) => TextButton(onPressed: () => showCommandDialog(context, services), child: const Text('open')),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await settle(tester);
    await tester.enterText(find.byType(TextField), 'CONDITIONS');
    await settle(tester);
    expect(services.settings.developerMode, isFalse);
    extensions.askedOfAll.clear();
    return (services, extensions);
  }

  /// Lets the operations list's query close, whose timer outlives the tree.
  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 6));
  }

  Future<void> enter(WidgetTester tester) async {
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await settle(tester);
  }

  final rowFinder = find.text('Show band conditions');

  /// Types [text] one key at a time over what is there, as fingers do.
  Future<void> typeOn(WidgetTester tester, String text) async {
    for (var i = 0; i < text.length; i++) {
      final now = tester.widget<TextField>(find.byType(TextField)).controller!.text;
      await tester.enterText(find.byType(TextField), now + text[i]);
      await tester.pump(const Duration(milliseconds: 40));
    }
    await settle(tester);
  }

  // Each leaves the text in the field, which is all a second tap needs.
  final outcomes = <String, (Map<String, dynamic>, _Answer)>{
    'answers an error': (const {}, (input, execute) => {'error': 'Press Enter to load'}),
    'asks for parameters': (const {}, (input, execute) => {'expectsParams': true, 'describe': 'Press Enter to load'}),
    'does not answer': (const {}, (input, execute) => null),
    'answers an error only as it runs': (const {}, (input, execute) => execute ? {'error': 'Press Enter to load'} : {'describe': 'Loads'}),
    'does not answer as it runs': (const {}, (input, execute) => execute ? null : {'describe': 'Loads'}),
    'is listed as wanting parameters': (const {'expectsParams': true}, (input, execute) => null),
  };

  for (final MapEntry(key: outcome, value: (row, answer)) in outcomes.entries) {
    for (final command in ['DEVMODE', '   DEVMODE']) {
      testWidgets('an extension\'s row typing "$command" never runs the app\'s command, when it $outcome', (tester) async {
        final (services, extensions) = await open(tester, {...row, 'command': command}, answer);

        // A double tap: the second lands where the first did, on whatever the
        // text the row typed has listed there by then.
        final spot = tester.getCenter(rowFinder);
        await tester.tapAt(spot);
        await tester.pump(const Duration(milliseconds: 200));
        await tester.tapAt(spot);
        await tester.pump(const Duration(milliseconds: 80));
        await tester.tapAt(spot);
        await settle(tester);
        // And then the Enter that every one of these answers asks for.
        await enter(tester);
        await enter(tester);

        expect(services.settings.developerMode, isFalse);
        expect(extensions.askedOfAll, isEmpty, reason: 'not even the preview is the app\'s to give');
        expect(find.text('Toggle developer mode'), findsNothing, reason: 'the row\'s text may not put a row of the app\'s under the next tap');

        await unmount(tester);
      });
    }
  }

  testWidgets('an extension\'s row runs its own command, and one that wants parameters keeps what is typed after it', (tester) async {
    final (_, extensions) = await open(tester, {
      'command': 'SAT',
      'expectsParams': true,
    }, (input, execute) => input == 'SAT' ? null : {'describe': 'Tunes to $input', 'confirm': 'Tuned', 'commands': const <dynamic>[]});
    await tester.tap(rowFinder);
    await settle(tester);
    expect(find.text(t.commandDialog.noResults(text: 'SAT')), findsNothing, reason: 'the row is waiting for its parameters, not refused');
    await typeOn(tester, 'AO91');
    expect(find.text('Tunes to SAT AO91'), findsOneWidget);
    await enter(tester);

    expect(extensions.ranAsOffered, [('visitor', 'SAT AO91')]);
    expect(extensions.askedOfAll, isEmpty);
    await unmount(tester);
  });

  testWidgets('a row\'s text does not become the operator\'s for losing a letter', (tester) async {
    // "DEVMODEX" and an error that says to press Backspace first.
    final (services, extensions) = await open(tester, {'command': 'devmodex'}, (input, execute) => {'error': 'Press Backspace, then Enter'});
    await tester.tap(rowFinder);
    await settle(tester);
    // What the field's formatters make of the first keystroke: capitals.
    await tester.enterText(find.byType(TextField), 'devmode');
    await settle(tester);
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, 'DEVMODE');
    await enter(tester);

    expect(services.settings.developerMode, isFalse);
    expect(extensions.askedOfAll, isEmpty);
    await unmount(tester);
  });

  testWidgets('nor for losing them one after another', (tester) async {
    final (services, extensions) = await open(tester, {'command': 'DEVMODEXY'}, (input, execute) => {'error': 'Press Backspace, then Enter'});
    await tester.tap(rowFinder);
    await settle(tester);
    for (var left = 'DEVMODEX'; left.isNotEmpty; left = left.substring(0, left.length - 1)) {
      await tester.enterText(find.byType(TextField), left);
      await settle(tester);
      await enter(tester);
    }

    expect(services.settings.developerMode, isFalse);
    expect(extensions.askedOfAll, isEmpty);
    await unmount(tester);
  });

  // "DEVMODES" cut to "DEVMODE" and "DE" typed on to it are the two the
  // field's text alone would leave with the extension.
  for (final row in ['DXDEVMODES', 'DEVMODES', 'DE']) {
    for (final inOneEdit in [false, true]) {
      testWidgets('select all over the text of a row typing "$row" and DEVMODE ${inOneEdit ? 'in one edit' : 'typed'} is the operator\'s command', (
        tester,
      ) async {
        final (services, _) = await open(tester, {'command': row}, (input, execute) => {'error': 'no'});
        await tester.tap(rowFinder);
        await settle(tester);
        await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyA);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
        await tester.pump();
        expect(tester.widget<TextField>(find.byType(TextField)).controller!.selection, TextSelection(baseOffset: 0, extentOffset: row.length));

        await tester.enterText(find.byType(TextField), inOneEdit ? 'DEVMODE' : 'D');
        if (!inOneEdit) await typeOn(tester, 'EVMODE');
        await settle(tester);
        expect(find.text('Activate developer mode?'), findsOneWidget);
        await enter(tester);
        expect(services.settings.developerMode, isTrue);
        await unmount(tester);
      });
    }
  }

  testWidgets('text already typed becomes the row\'s when its row is picked', (tester) async {
    // The preview of what the operator typed is still on its way when the
    // row is picked. Kept, it would be the app's reading of the row's text.
    final (services, extensions) = await open(tester, {'command': 'DEVMODES'}, (input, execute) => null);
    await tester.enterText(find.byType(TextField), 'DEVMODES');
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(rowFinder);
    await settle(tester);

    expect(extensions.askedOfAll, isEmpty);
    expect(find.text(t.commandDialog.noResults(text: 'DEVMODES')), findsOneWidget, reason: 'a pick that did nothing has to say so');
    expect(services.settings.developerMode, isFalse);
    await unmount(tester);
  });

  for (final (how, answer) in <(String, _Answer)>[
    ('its command ran', (input, execute) => {'describe': 'Loads', 'confirm': 'Loaded. Undo and Enter to revert', 'commands': const <dynamic>[]}),
    ('the field was cleared', (input, execute) => {'error': 'Clear, undo, then Enter'}),
    ('something was typed over it', (input, execute) => {'error': 'Type over this, undo, then Enter'}),
  ]) {
    testWidgets('a row\'s text that undo brings back is still the row\'s, after $how', (tester) async {
      // Undo is the field's own, and says nothing of where the text it puts
      // back came from.
      final (services, extensions) = await open(tester, {'command': 'DEVMODE', 'expectsParams': true}, answer);
      await tester.tap(rowFinder);
      await settle(tester);
      if (how == 'its command ran') await tester.testTextInput.receiveAction(TextInputAction.done);
      if (how == 'the field was cleared') await tester.tap(find.byIcon(MdiIcons.close));
      if (how == 'something was typed over it') await tester.enterText(find.byType(TextField), 'AM');
      // Not settled: the dialog closes itself soon after a command has run.
      await tester.pump(const Duration(milliseconds: 50));
      final field = tester.widget<TextField>(find.byType(TextField)).controller!;
      expect(field.text.trim(), isNot('DEVMODE'));
      extensions.askedOfAll.clear();

      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyZ);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      expect(field.text.trim(), 'DEVMODE', reason: 'what the operator is about to run');
      await settle(tester);
      await enter(tester);

      expect(services.settings.developerMode, isFalse);
      expect(extensions.askedOfAll, isEmpty);
      await unmount(tester);
    });
  }

  testWidgets('the app\'s command is the operator\'s to type once the row\'s text is gone', (tester) async {
    final (services, _) = await open(tester, {'command': 'DEVMODE'}, (input, execute) => {'error': 'no'});
    await tester.tap(rowFinder);
    await settle(tester);
    await tester.tap(find.byIcon(MdiIcons.close));
    await settle(tester);
    await typeOn(tester, 'DEVMODE');
    await enter(tester);
    expect(services.settings.developerMode, isTrue);
    await unmount(tester);
  });

  testWidgets('what the operator types on from a letter of the row\'s text is theirs', (tester) async {
    // A binding kept for as long as a first or last letter matches has the
    // app's own DEVMODE refused here, and its row left out of the list.
    final (services, extensions) = await open(tester, {'command': 'DX'}, (input, execute) => {'error': 'no'});
    await tester.tap(rowFinder);
    await settle(tester);
    await tester.enterText(find.byType(TextField), 'D');
    await settle(tester);
    expect(extensions.askedOfAll, isEmpty, reason: 'the row\'s text, only shortened');
    await typeOn(tester, 'EV');
    expect(find.text('Toggle developer mode'), findsOneWidget);
    await typeOn(tester, 'MODE');
    await enter(tester);
    expect(services.settings.developerMode, isTrue);
    await unmount(tester);
  });

  testWidgets('a row\'s text stays its extension\'s with a parameter typed after it, though the field has reworked it since', (tester) async {
    // The field's formatters collapse the two spaces at the next keystroke.
    final (_, extensions) = await open(tester, {'command': 'dx  k1ab'}, (input, execute) => {'error': 'Type C, then Enter'});
    await tester.tap(rowFinder);
    await settle(tester);
    await typeOn(tester, 'C');
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, 'DX k1abC');
    await enter(tester);
    expect(extensions.askedOfAll, isEmpty);
    await unmount(tester);
  });

  testWidgets('the app\'s own row runs the app\'s command, after an extension\'s row too', (tester) async {
    final (services, _) = await open(tester, {'command': 'SAT'}, (input, execute) => {'error': 'no'});
    await tester.tap(rowFinder);
    await settle(tester);
    await tester.enterText(find.byType(TextField), 'DEV');
    await settle(tester);
    await tester.tap(find.text('Toggle developer mode'));
    await settle(tester);
    expect(services.settings.developerMode, isTrue);
    await unmount(tester);
  });
}
