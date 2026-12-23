// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The keyer's chords, as the operation view hears them: ⌥1-⌥8 for the
// function keys a laptop or tablet keyboard lacks, ⌥K for keyboard mode, and
// Stop sending on a key of the operator's choosing — and the system back, which
// a tablet keyboard may send from its Escape key.
// Against a real CatService with the placeholder radio in CW, which runs the
// real send queue, so what is asserted is what the queue was handed.

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/app_shell/system_back.dart';
import 'package:ham2k_logger/views/keyer_area.dart';
import 'package:ham2k_logger/views/operation_view.dart';

import '../support/halo_test_support.dart';

/// Stands in for the `template` hook without booting a JS engine.
class _TemplateExtensions extends ExtensionService {
  @override
  bool get ready => true;

  @override
  Future<void> start() async {}

  @override
  Future<String?> renderTemplate(
    String template, {
    Map<String, dynamic>? operation,
    Map<String, dynamic>? qso,
    Map<String, dynamic>? next,
    int? qsoCount,
    Map<String, dynamic>? log,
    Map<String, dynamic>? keyer,
  }) async => template;
}

void main() {
  late HaLoServices services;

  setUp(() async {
    final harness = await makeHaLoServices(extensions: _TemplateExtensions());
    services = harness.services;
    await harness.settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    await harness.settings.recordOnboardingShown(OnboardingFlows.operationSheet);
    await harness.settings.setCwMessage(1, 'CQ TEST');
    await harness.settings.setCwMessage(3, 'TU');
  });

  Future<void> pumpOperation(WidgetTester tester, {String mode = 'CW'}) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    // In CW, so the draft keys CW rather than playing a voice memory.
    final node = await services.cat.addNode(
      typeKey: 'placeholder-radio',
      name: 'Bench Rig',
      config: {...placeholderRadioModel.variants.single.defaultConfig, 'placeholderMode': mode},
    );
    await tester.runAsync(() => services.cat.connect(node.uuid));
    addTearDown(() => services.cat.disconnect(node.uuid));
    final operation = await services.operations.create(stationCall: 'KI2D');
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: OperationView(services: services, operationUuid: operation.uuid),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> unmount(WidgetTester tester) async {
    services.cat.stopCw();
    await tester.pump(const Duration(seconds: 62));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  }

  Future<void> chord(WidgetTester tester, LogicalKeyboardKey modifier, LogicalKeyboardKey key) async {
    await tester.sendKeyDownEvent(modifier);
    await tester.sendKeyEvent(key);
    await tester.sendKeyUpEvent(modifier);
    await tester.pump(const Duration(milliseconds: 100));
  }

  /// What the engine sends for a system back press.
  Future<void> systemBackPress(WidgetTester tester) async {
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      'flutter/navigation',
      const JSONMethodCodec().encodeMethodCall(const MethodCall('popRoute')),
      (_) {},
    );
    await tester.pumpAndSettle();
  }

  // Keyboard mode's field is in the keyer control's panel, which ⌥K opens.
  Finder typingField() => find.descendant(of: find.byType(KeyerControls), matching: find.byType(TextField));

  testWidgets('⌥1-⌥8 key the message the matching function key would', (tester) async {
    await pumpOperation(tester);
    await chord(tester, LogicalKeyboardKey.altLeft, LogicalKeyboardKey.digit3);
    expect(services.cat.cwProgress.value?.text, 'TU');
    await unmount(tester);
  });

  testWidgets('by the physical key: on a Mac, Option makes the digit another character', (tester) async {
    await pumpOperation(tester);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft, platform: 'web');
    // What a browser on a Mac reports for ⌥1: the character '¡', on the 1 key.
    await tester.sendKeyEvent(const LogicalKeyboardKey(0x000000a1), platform: 'web', physicalKey: PhysicalKeyboardKey.digit1, character: '¡');
    await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft, platform: 'web');
    await tester.pump(const Duration(milliseconds: 100));
    expect(services.cat.cwProgress.value?.text, 'CQ TEST');
    await unmount(tester);
  });

  testWidgets('in a Digital mode neither F1-F8, ⌥1-⌥8 nor ⌥K key anything', (tester) async {
    // A CW message keyed over an FT8 or RTTY contact goes out on the wrong
    // mode entirely; the keyer's pill is disabled there for the same reason.
    await pumpOperation(tester, mode: 'RTTY');
    await tester.sendKeyEvent(LogicalKeyboardKey.f1);
    await tester.pump(const Duration(milliseconds: 100));
    await chord(tester, LogicalKeyboardKey.altLeft, LogicalKeyboardKey.digit3);
    expect(services.cat.cwSending, isFalse);
    expect(services.cat.cwProgress.value, isNull);
    await chord(tester, LogicalKeyboardKey.altLeft, LogicalKeyboardKey.keyK);
    expect(services.cat.cwTyping.value, isNull, reason: 'nor does keyboard mode start, with no field to type into');
    await unmount(tester);
  });

  testWidgets('a digit with another modifier, or none, keys nothing', (tester) async {
    // The trap: reading the digit alone. A bare 1 is a character typed into
    // a field, and ⌘1 / ⌃1 belong to the browser and the desktop.
    await pumpOperation(tester);
    await chord(tester, LogicalKeyboardKey.metaLeft, LogicalKeyboardKey.digit1);
    await chord(tester, LogicalKeyboardKey.controlLeft, LogicalKeyboardKey.digit1);
    await tester.sendKeyEvent(LogicalKeyboardKey.digit1);
    await tester.pump();
    expect(services.cat.cwSending, isFalse);
    await unmount(tester);
  });

  testWidgets('⌥K turns keyboard mode on, and again off', (tester) async {
    await pumpOperation(tester);
    await chord(tester, LogicalKeyboardKey.altLeft, LogicalKeyboardKey.keyK);
    await tester.pump(const Duration(milliseconds: 300));
    expect(typingField(), findsOneWidget, reason: 'the keyer control opens for it, and the field takes the keyboard');
    await chord(tester, LogicalKeyboardKey.altLeft, LogicalKeyboardKey.keyK);
    await tester.pump(const Duration(milliseconds: 300));
    expect(typingField(), findsNothing);
    await unmount(tester);
  });

  // Off a Mac an Alt chord's event still carries its letter, and keyboard
  // mode's field keys what it is given as it is given: asked whether it would
  // take the letter, it must not put one on the air that nobody typed.
  testWidgets('a command key pressed in keyboard mode keys nothing of its own', (tester) async {
    await pumpOperation(tester);
    await chord(tester, LogicalKeyboardKey.altLeft, LogicalKeyboardKey.keyK);
    await tester.enterText(typingField(), 'TU');
    await tester.pump();
    final typing = services.cat.cwTyping.value!;
    Future<void> alt(LogicalKeyboardKey key, String character) async {
      await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
      await tester.sendKeyEvent(key, character: character);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
      await tester.pump(const Duration(milliseconds: 100));
    }

    // A bare key bound to a command, on a character the keyer can send: the
    // field is asked about it, and the press itself types nothing here.
    keyBindings.value = const KeyBindingOverrides().withCommand(keyerStopCommandId, [KeyChord.parse('=')!]).resolve();
    addTearDown(() => keyBindings.value = KeyBindings.resolve());
    await tester.sendKeyEvent(LogicalKeyboardKey.equal, character: '=');
    await tester.pump(const Duration(milliseconds: 100));
    expect(typing.text, 'TU');
    await alt(LogicalKeyboardKey.digit3, '3');
    expect(typing.text, 'TU');
    await alt(LogicalKeyboardKey.keyK, 'k');
    expect(typing.text, 'TU');
    expect(typing.done, isTrue, reason: '⌥K still ends the mode');
    await unmount(tester);
  });

  testWidgets('⌥K by the physical key: on a Mac, Option makes K a \'˚\'', (tester) async {
    await pumpOperation(tester);
    await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft, platform: 'web');
    await tester.sendKeyEvent(const LogicalKeyboardKey(0x000002da), platform: 'web', physicalKey: PhysicalKeyboardKey.keyK, character: '˚');
    await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft, platform: 'web');
    await tester.pump(const Duration(milliseconds: 300));
    expect(typingField(), findsOneWidget);
    await unmount(tester);
  });

  testWidgets('⌥-digits in free text are characters, not messages', (tester) async {
    // On a Spanish Mac layout ⌥2 is '@', on a German one ⌥5-⌥8 are brackets
    // and bars: typed into a note, they must not key a message instead.
    // Keyboard mode's own field is free text too (a sendable '@').
    await pumpOperation(tester);
    await chord(tester, LogicalKeyboardKey.altLeft, LogicalKeyboardKey.keyK);
    await tester.pump(const Duration(milliseconds: 300));
    expect(typingField(), findsOneWidget, reason: 'sanity: the focus is in keyboard mode\'s field');
    await chord(tester, LogicalKeyboardKey.altLeft, LogicalKeyboardKey.digit3);
    expect(services.cat.cwSending, isFalse);
    await unmount(tester);
  });

  testWidgets("F1 over message 1's own repeat is ignored: the chain runs on", (tester) async {
    // Sent, a second F1 ends the repeating CQ and starts another chain, with
    // a fresh five minutes.
    await pumpOperation(tester);
    var repeated = 0;
    services.cat.armKeyerRepeat(delay: const Duration(seconds: 5), text: 'CQ TEST', send: () => repeated++);
    final deadline = services.cat.keyerRepeatDeadlineMillis;
    await tester.sendKeyEvent(LogicalKeyboardKey.f1);
    await tester.pump(const Duration(milliseconds: 100));
    expect(services.cat.cwSending, isFalse, reason: 'nothing keyed over the chain');
    expect(services.cat.keyerRepeating, isTrue);
    expect(services.cat.keyerRepeatDeadlineMillis, deadline, reason: 'the same chain, not a new one');
    services.cat.cancelKeyerRepeat();
    await unmount(tester);
  });

  testWidgets('Stop sending, bound to a key, stops a message as Escape does', (tester) async {
    // For a keyboard whose Escape never reaches the app: on a Samsung tablet
    // One UI can make it Home, and the operator's only way to stop a message
    // from the keyboard is a key they bind themselves.
    keyBindings.value = const KeyBindingOverrides().withCommand(keyerStopCommandId, [KeyChord.parse('F12')!]).resolve();
    addTearDown(() => keyBindings.value = KeyBindings.resolve());
    await pumpOperation(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.f1);
    await tester.pump(const Duration(milliseconds: 100));
    expect(services.cat.cwSending, isTrue, reason: 'sanity: F1 is sending');
    await tester.sendKeyEvent(LogicalKeyboardKey.f12);
    await tester.pump(const Duration(milliseconds: 100));
    expect(services.cat.cwSending, isFalse);
    await unmount(tester);
  });

  testWidgets('a system back stops a message before it closes the view', (tester) async {
    // Many tablet keyboards send Back from their Escape key. Unclaimed, the
    // press pops the operation with the message still keying and the
    // operator no longer looking at the keyer to stop it.
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final node = await services.cat.addNode(
      typeKey: 'placeholder-radio',
      name: 'Bench Rig',
      config: {...placeholderRadioModel.variants.single.defaultConfig, 'placeholderMode': 'CW'},
    );
    await tester.runAsync(() => services.cat.connect(node.uuid));
    addTearDown(() => services.cat.disconnect(node.uuid));
    final operation = await services.operations.create(stationCall: 'KI2D');
    final navigator = GlobalKey<NavigatorState>();
    // Ahead of the MaterialApp, as HaLoApp attaches it.
    systemBack.attach();
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(navigatorKey: navigator, home: const Text('Home')),
      ),
    );
    unawaited(
      navigator.currentState!.push(
        MaterialPageRoute<void>(
          builder: (_) => OperationView(services: services, operationUuid: operation.uuid),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.sendKeyEvent(LogicalKeyboardKey.f1);
    await tester.pump(const Duration(milliseconds: 100));
    expect(services.cat.cwSending, isTrue, reason: 'sanity: F1 is sending');
    await systemBackPress(tester);
    expect(services.cat.cwSending, isFalse);
    expect(find.byType(OperationView), findsOneWidget, reason: 'the press went to the message, not the route');

    await systemBackPress(tester);
    expect(find.byType(OperationView), findsNothing, reason: 'with nothing sending, a back closes the view as ever');
    await unmount(tester);
  });

  testWidgets('⌘K is left to the command dialog', (tester) async {
    await pumpOperation(tester);
    final before = services.cat.keyboardModeRequests.value;
    await chord(tester, LogicalKeyboardKey.metaLeft, LogicalKeyboardKey.keyK);
    expect(services.cat.keyboardModeRequests.value, before);
    await unmount(tester);
  });
}
