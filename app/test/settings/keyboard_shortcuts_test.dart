// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Keyboard Shortcuts through the real app (docs/design/keyboard-shortcuts.md):
// the experiment as the only thing that changes a key, keys bound to typed
// command text, and the editor taking a key from the command that had it.
// Driven through HaLoApp's own handler, since a handler copied into a test
// could not notice the app's one losing its bindings.

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/config/release_notes.dart';
import 'package:ham2k_logger/config/tester_notes.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart' show CatRadioAudioChoices;
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/key_bindings_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/command_dialog.dart';
import 'package:ham2k_logger/views/operation_view.dart';
import 'package:ham2k_logger/views/settings/keyboard_shortcuts_panel.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/halo_test_support.dart';

/// DEVMODE and CW run as they are, NOTE waits for its text, and nothing
/// else is a command.
class _Commands extends ExtensionService {
  final executed = <String>[];

  @override
  bool get ready => true;

  @override
  Future<void> start() async {}

  @override
  Future<List<Map<String, dynamic>>> getCommandCatalog() async => [
    {'command': 'DEVMODE', 'describe': 'Toggle developer mode'},
    {'command': 'NOTE', 'describe': 'Add a note', 'expectsParams': true},
  ];

  @override
  Future<Map<String, dynamic>?> interpretCommand(String input, [Map<String, dynamic>? operation, Map<String, dynamic>? qso, bool execute = false]) async {
    final text = input.trim().toUpperCase();
    if (text == 'DEVMODE') {
      if (execute) executed.add(text);
      return {'describe': 'Toggle developer mode?', 'confirm': 'Developer mode on', 'commands': const []};
    }
    if (text == 'CW') {
      if (execute) executed.add(text);
      return {'describe': 'Mode CW', 'confirm': 'Mode CW', 'commands': const []};
    }
    if (text == 'NOTE') return {'describe': 'Add a note', 'expectsParams': true};
    // Reads in the preview and fails as it runs, the way a hook that throws
    // does.
    if (text == 'BROKEN') return execute ? null : {'describe': 'Breaks'};
    return null;
  }
}

/// [before] runs on the services before the app is pumped — what the app
/// reads at launch, an operator's call among it, has to be there by then.
Future<({HaLoServices services, _Commands commands})> _boot(WidgetTester tester, {Future<void> Function(HaLoServices services)? before}) async {
  SharedPreferences.setMockInitialValues({});
  setReleaseNotesForTesting(const []);
  setTesterNotesForTesting(const []);
  final commands = _Commands();
  final HaLoHarness(:services) = await makeHaLoServices(prefs: null, extensions: commands);
  // A set of the operator's own in use: App Defaults takes no changes.
  await services.keyBindingsService.setSets(const [KeyBindingSet(id: 'mine', name: 'Mine')], active: 'mine');
  await before?.call(services);
  // The bindings are one value for the whole test process.
  addTearDown(() => keyBindings.value = KeyBindings.resolve());
  await tester.pumpWidget(TranslationProvider(child: HaLoApp(services: services)));
  await tester.pumpAndSettle();
  return (services: services, commands: commands);
}

Future<void> _press(WidgetTester tester, List<LogicalKeyboardKey> modifiers, LogicalKeyboardKey key, {String? character}) async {
  for (final m in modifiers) {
    await tester.sendKeyDownEvent(m);
  }
  await tester.sendKeyEvent(key, character: character);
  for (final m in modifiers.reversed) {
    await tester.sendKeyUpEvent(m);
  }
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

/// Past every message's own timer (a command's word stays up five seconds),
/// then down.
Future<void> _unmount(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 6));
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(milliseconds: 1));
}

void main() {
  // ⌃K kills to the end of the line in a Mac's text fields: taken for the
  // dialog too, it would never reach them.
  testWidgets('on a Mac, ⌘K opens the command dialog and ⌃K is left to text editing', variant: TargetPlatformVariant.only(TargetPlatform.macOS), (
    tester,
  ) async {
    await _boot(tester);
    await _press(tester, [LogicalKeyboardKey.controlLeft], LogicalKeyboardKey.keyK);
    expect(find.byType(CommandDialog), findsNothing);
    await _press(tester, [LogicalKeyboardKey.metaLeft], LogicalKeyboardKey.keyK);
    expect(find.byType(CommandDialog), findsOneWidget);
    await _unmount(tester);
  });

  testWidgets('on a Mac, ⌘M mutes all radio audio and brings it back', variant: TargetPlatformVariant.only(TargetPlatform.macOS), (tester) async {
    final (:services, commands: _) = await _boot(tester, before: (services) => services.settings.setExperimentEnabled('audio', true));

    await _press(tester, [LogicalKeyboardKey.metaLeft], LogicalKeyboardKey.keyM);
    expect(services.cat.mixVolumeMuted, isTrue);
    expect(services.statusBar.items.map((i) => i.text), contains(t.commands.audioMuted));

    await _press(tester, [LogicalKeyboardKey.metaLeft], LogicalKeyboardKey.keyM);
    expect(services.cat.mixVolumeMuted, isFalse);
    expect(services.statusBar.items.map((i) => i.text), contains(t.commands.audioUnmuted));
    // The word on a press goes: the red speaker is what stays.
    await tester.pump(const Duration(seconds: 5));
    expect(services.statusBar.items.map((i) => i.text), isNot(contains(t.commands.audioUnmuted)));
    await _unmount(tester);
  });

  // Taken with no radio audio to mute, the key would only hide a browser's
  // Minimize, and leave a mute waiting for the audio to come on silent.
  testWidgets('with no radio audio through the app, ⌘M is not the app\'s', variant: TargetPlatformVariant.only(TargetPlatform.macOS), (tester) async {
    final (:services, commands: _) = await _boot(tester);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.metaLeft);
    final taken = await tester.sendKeyEvent(LogicalKeyboardKey.keyM);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.metaLeft);
    expect(taken, isFalse);
    expect(services.cat.mixVolumeMuted, isFalse);
    await _unmount(tester);
  });

  // Mute's default stays bound when a key is given to command text too: with
  // no radio audio, matched first and declined, it would swallow that key.
  testWidgets('with no radio audio, command text bound to Ctrl+M runs', (tester) async {
    final (:services, :commands) = await _boot(tester);
    await services.keyBindingsService.setOverrides(const KeyBindingOverrides().withText('DEVMODE', [KeyChord.parse('ctrl+M')!]));

    await _press(tester, [LogicalKeyboardKey.controlLeft], LogicalKeyboardKey.keyM);

    expect(commands.executed, ['DEVMODE']);
    await _unmount(tester);
  });

  // MUTE ON typed over a mix already muted must leave it muted: a toggle
  // there would bring back audio the operator asked to keep off.
  testWidgets('MUTE ON and MUTE OFF say which, whatever the mix was', (tester) async {
    final (:services, commands: _) = await _boot(tester, before: (services) => services.settings.setExperimentEnabled('audio', true));
    for (final muted in [true, true, false, false]) {
      await services.handleCommandAction('setAudioMuted', {'muted': muted});
      expect(services.cat.mixVolumeMuted, muted);
    }
    // Taken as a toggle, a value the app cannot read would unmute a mix the
    // command meant to keep off.
    await services.handleCommandAction('setAudioMuted', {'muted': true});
    final refused = await services.handleCommandAction('setAudioMuted', {'muted': 'on'});
    expect(refused?.failed, isTrue);
    expect(services.cat.mixVolumeMuted, isTrue);
    await _unmount(tester);
  });

  testWidgets('a key bound to command text runs it, and says so on the status bar', (tester) async {
    final (:services, :commands) = await _boot(tester);
    await services.keyBindingsService.setOverrides(const KeyBindingOverrides().withText('DEVMODE', [KeyChord.parse('ctrl+J')!]));

    await _press(tester, [LogicalKeyboardKey.controlLeft], LogicalKeyboardKey.keyJ);

    expect(commands.executed, ['DEVMODE']);
    expect(services.statusBar.items.map((i) => i.text), contains('Developer mode on'));
    await _unmount(tester);
  });

  testWidgets('a chain runs its commands in order, and says what each did', (tester) async {
    final (:services, :commands) = await _boot(tester);
    await services.keyBindingsService.setOverrides(const KeyBindingOverrides().withText('CW; DEVMODE', [KeyChord.parse('ctrl+J')!]));

    await _press(tester, [LogicalKeyboardKey.controlLeft], LogicalKeyboardKey.keyJ);

    expect(commands.executed, ['CW', 'DEVMODE']);
    expect(services.statusBar.items.map((i) => i.text), contains('Mode CW · Developer mode on'));
    await _unmount(tester);
  });

  // Running on past a command that failed would apply the rest of a chain
  // the operator built to run together — a band change without its mode.
  testWidgets('a chain stops at the first command that cannot run', (tester) async {
    final (:services, :commands) = await _boot(tester);
    await services.keyBindingsService.setOverrides(const KeyBindingOverrides().withText('CW; NOPE; DEVMODE', [KeyChord.parse('ctrl+J')!]));

    await _press(tester, [LogicalKeyboardKey.controlLeft], LogicalKeyboardKey.keyJ);

    expect(commands.executed, ['CW']);
    expect(services.statusBar.items.map((i) => i.text), contains('Mode CW · Unknown command: NOPE'), reason: 'what ran before the stop is still named');
    await _unmount(tester);
  });

  testWidgets('a command that fails as it runs says so, instead of the key doing nothing', (tester) async {
    final (:services, commands: _) = await _boot(tester);
    await services.keyBindingsService.setOverrides(const KeyBindingOverrides().withText('BROKEN', [KeyChord.parse('ctrl+J')!]));

    await _press(tester, [LogicalKeyboardKey.controlLeft], LogicalKeyboardKey.keyJ);

    expect(services.statusBar.items.map((i) => i.text), contains('The command failed to run'));
    await _unmount(tester);
  });

  testWidgets('a command added in the settings stays listed with no key, until removed', (tester) async {
    final (:services, commands: _) = await _boot(tester);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: Scaffold(body: KeyboardShortcutsPanel(services: services)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    // One category open at a time: opening Commands closes App above it.
    await tester.tap(find.text('App'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Commands'));
    await tester.pumpAndSettle();
    expect(find.text('DEVMODE'), findsNothing, reason: 'only the commands the operator added are listed');

    await tester.tap(find.text('Add a Command…'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'cw ;devmode');
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();
    expect(find.text('cw; devmode'), findsOneWidget);
    expect(services.keyBindingsService.overrides.text, {'cw; devmode': isEmpty});

    await tester.tap(find.text('cw; devmode'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove Command'));
    await tester.pumpAndSettle();
    expect(find.text('cw; devmode'), findsNothing);
    expect(services.keyBindingsService.overrides.text, isEmpty);
    await _unmount(tester);
  });

  testWidgets('a command the app does not know is refused when added, naming which', (tester) async {
    final (:services, commands: _) = await _boot(tester);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: Scaffold(body: KeyboardShortcutsPanel(services: services)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    // One category open at a time: opening Commands closes App above it.
    await tester.tap(find.text('App'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Commands'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add a Command…'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'CW; NOPE');
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pumpAndSettle();
    expect(find.text('No command reads “NOPE”'), findsOneWidget);
    expect(services.keyBindingsService.overrides.text, isEmpty);
    await _unmount(tester);
  });

  testWidgets('a bare non-callsign key runs its command with no field to take it', (tester) async {
    final (:services, :commands) = await _boot(tester);
    await services.keyBindingsService.setOverrides(const KeyBindingOverrides().withText('DEVMODE', [KeyChord.parse(']')!]));
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump();

    await tester.sendKeyEvent(LogicalKeyboardKey.bracketRight, character: ']');
    await tester.pump();

    expect(commands.executed, ['DEVMODE']);
    await _unmount(tester);
  });

  testWidgets('a key bound to a command waiting for its text opens the dialog with it typed', (tester) async {
    final (:services, :commands) = await _boot(tester);
    await services.keyBindingsService.setOverrides(const KeyBindingOverrides().withText('NOTE', [KeyChord.parse('ctrl+J')!]));

    await _press(tester, [LogicalKeyboardKey.controlLeft], LogicalKeyboardKey.keyJ);

    expect(commands.executed, isEmpty, reason: 'a NOTE with nothing to say is not a NOTE');
    expect(find.byType(CommandDialog), findsOneWidget);
    expect(
      find.descendant(of: find.byType(CommandDialog), matching: find.byType(EditableText)).evaluate().map((e) => (e.widget as EditableText).controller.text),
      ['NOTE '],
    );
    await _unmount(tester);
  });

  // The bug's own scenario, through the app's handler and the real view: a
  // bare `-` bound to a command, the cursor in the call field, the key
  // pressed. Asked of the app, not the rule — a handler that stopped asking
  // fieldTakesKey, or a call field keeping the `-` its filter admits for the
  // time commands, would run nothing. The simulator types into no field, so
  // only the command is asked.
  testWidgets('a bare `-` bound to a command runs it from the call field', (tester) async {
    final (:services, :commands) = await _boot(
      tester,
      before: (services) async {
        await services.settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
        // Neither the operation sheet nor the Cloud Sync question over the view.
        await services.settings.recordOnboardingShown(OnboardingFlows.operationSheet);
        await services.settings.recordOnboardingShown(OnboardingFlows.cloudSync);
        // A stored VFO with a frequency and a mode, or the Radio control opens
        // over the entry row on mount (logging-fields.md § Asked up front).
        services.radio.setVfo('vfoA', freq: 14250, mode: 'USB');
      },
    );
    await services.keyBindingsService.setOverrides(const KeyBindingOverrides().withText('DEVMODE', [KeyChord.parse('-')!]));
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final operation = await services.operations.create(stationCall: 'KI2D');
    unawaited(
      navigatorKey.currentState!.push(
        MaterialPageRoute<void>(
          builder: (_) => OperationView(services: services, operationUuid: operation.uuid),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final call = find.widgetWithText(TextField, 'Their call');
    await tester.tap(call);
    await tester.pump();
    final focused = FocusManager.instance.primaryFocus?.context?.findAncestorWidgetOfExactType<EditableText>();
    expect(focused?.controller, same(tester.widget<TextField>(call).controller), reason: 'the cursor is in the call field');
    await tester.sendKeyEvent(LogicalKeyboardKey.minus, character: '-');
    await tester.pump();

    expect(commands.executed, ['DEVMODE']);
    await _unmount(tester);
    await tester.pump(const Duration(seconds: 5));
  });

  // The density and font keys differ by ⇧ alone: matched loosely, ⌃⇧= would
  // also zoom.
  testWidgets('⇧ parts Layout Density from Font Scale', (tester) async {
    final (:services, commands: _) = await _boot(tester);
    final scale = services.settings.fontScale;
    final density = services.settings.densityPreference;
    await _press(tester, [LogicalKeyboardKey.controlLeft, LogicalKeyboardKey.shiftLeft], LogicalKeyboardKey.minus);
    expect(services.settings.fontScale, scale);
    expect(services.settings.densityPreference, isNot(density));
    await _unmount(tester);
  });

  // Chasing is a private experiment: named to everyone, the panel would
  // announce a view most operators cannot open.
  testWidgets('the panel names Chasing only while Chasing is on', (tester) async {
    final (:services, commands: _) = await _boot(tester);
    tester.view.physicalSize = const Size(1000, 9000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: Scaffold(body: KeyboardShortcutsPanel(services: services)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    // A search opens every category it matches in.
    await tester.enterText(find.byType(TextField), 'view');
    await tester.pumpAndSettle();
    expect(find.text('Operation view'), findsWidgets);
    expect(find.text('Operation and Logs views'), findsWidgets);
    expect(find.textContaining('Chasing'), findsNothing);

    await services.settings.setExperimentEnabled('chase', true);
    await tester.pumpAndSettle();
    expect(find.text('Operation and Chasing views'), findsWidgets);
    await _unmount(tester);
  });

  testWidgets('the editor takes a key from the command that had it, when asked to', (tester) async {
    final (:services, commands: _) = await _boot(tester);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: Scaffold(body: KeyboardShortcutsPanel(services: services)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Switch between light and dark'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add Shortcut'));
    await tester.pump();
    await _press(tester, [LogicalKeyboardKey.controlLeft], LogicalKeyboardKey.keyK);
    expect(find.byType(CommandDialog), findsNothing, reason: 'the recorder hears ⌃K, not the app');
    expect(find.text('Take Ctrl+K from “Open the command dialog”'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();

    final bindings = services.keyBindingsService.overrides.resolve();
    final ctrlK = KeyChord.parse('ctrl+K')!;
    expect(bindings.chordsFor('app.toggleTheme'), contains(ctrlK));
    expect(bindings.chordsFor('app.commandDialog'), isNot(contains(ctrlK)));
    expect(bindings.conflicts, isEmpty);
    await _unmount(tester);
  });

  testWidgets('Reset to Default in the editor puts the command back as it shipped', (tester) async {
    final (:services, commands: _) = await _boot(tester);
    await services.keyBindingsService.setOverrides(const KeyBindingOverrides().withCommand('app.toggleTheme', const []));
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: Scaffold(body: KeyboardShortcutsPanel(services: services)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Switch between light and dark'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset to Default'));
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();
    expect(services.keyBindingsService.overrides.isEmpty, isTrue, reason: 'the defaults are not stored as a change');
    await _unmount(tester);
  });

  testWidgets('the recorder refuses a fixed key and a callsign character, and Escape stops it rather than being bound', (tester) async {
    final (:services, commands: _) = await _boot(tester);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: Scaffold(body: KeyboardShortcutsPanel(services: services)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Switch between light and dark'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add Shortcut'));
    await tester.pump();
    await _press(tester, const [], LogicalKeyboardKey.enter);
    expect(find.textContaining('can’t be changed'), findsOneWidget);
    expect(find.text('Press the keys for the shortcut…'), findsOneWidget, reason: 'still listening for one that can be bound');
    // The `?` of a partial call, typed by a key the table knows as `'` —
    // ⇧' on a Spanish layout, as a browser reports it: refused by what the
    // press typed, which the key's name does not say.
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft, platform: 'web');
    await tester.sendKeyEvent(LogicalKeyboardKey.quoteSingle, platform: 'web', physicalKey: PhysicalKeyboardKey.quote, character: '?');
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft, platform: 'web');
    await tester.pump();
    expect(find.textContaining('is how callsigns are typed'), findsOneWidget);
    expect(find.text('Press the keys for the shortcut…'), findsOneWidget, reason: 'refused, so still listening');

    await _press(tester, const [], LogicalKeyboardKey.escape);
    expect(find.text('Add Shortcut'), findsOneWidget, reason: 'Escape stopped listening');
    expect(find.byType(HaloDialog), findsOneWidget, reason: 'and did not also close the editor');
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();
    expect(services.keyBindingsService.overrides.isEmpty, isTrue);
    await _unmount(tester);
  });

  // A warning, not a refusal: the key is bound and the recorder stops. Without
  // the warning the operator finds out at the next `-1m` that never moved the
  // time.
  testWidgets("the recorder binds a key the call field's filter admits, and says the shortcut wins there", (tester) async {
    final (:services, commands: _) = await _boot(tester);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: Scaffold(body: KeyboardShortcutsPanel(services: services)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Switch between light and dark'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add Shortcut'));
    await tester.pump();
    await _press(tester, const [], LogicalKeyboardKey.minus, character: '-');
    final warning = find.textContaining('Bound, the shortcut wins there');
    expect(warning, findsOneWidget);
    expect(tester.widget<Text>(warning).style?.color, isNot(Theme.of(tester.element(warning)).colorScheme.error), reason: 'a warning, not a refusal');
    expect(find.text('Add Shortcut'), findsOneWidget, reason: 'bound, so the recorder stopped');
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();
    expect(services.keyBindingsService.overrides.resolve().chordsFor('app.toggleTheme'), contains(KeyChord.parse('-')!));
    await _unmount(tester);
  });
}
