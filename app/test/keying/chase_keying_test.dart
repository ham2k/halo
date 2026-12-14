// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The keyer keys in the Chasing view: the same keys as an operation's
// (KeyingHost), and Chasing counted as an operation of its own for the
// Run/S&P tracking (docs/design/logging-fields.md § Operating style).
// Against a real CatService with the placeholder radio in CW, which runs the
// real send queue, so what is asserted is what the queue was handed.

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';
import 'package:ham2k_logger/services/cat/operating_style.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/chase_view.dart';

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
  late HaLoHarness harness;
  late HaLoServices services;
  late ValueNotifier<bool> visible;

  setUp(() async {
    harness = await makeHaLoServices(extensions: _TemplateExtensions());
    services = harness.services;
    await harness.settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    await harness.settings.setCwMessage(1, 'CQ TEST');
    await harness.settings.setCwMessage(3, 'TU');
    visible = ValueNotifier(true);
  });

  Future<void> pumpChasing(WidgetTester tester) async {
    final node = await services.cat.addNode(
      typeKey: 'placeholder-radio',
      name: 'Bench Rig',
      config: {...placeholderRadioModel.variants.single.defaultConfig, 'placeholderMode': 'CW'},
    );
    await tester.runAsync(() => services.cat.connect(node.uuid));
    addTearDown(() => services.cat.disconnect(node.uuid));
    await pumpHaLo(
      tester,
      (services) => ValueListenableBuilder(
        valueListenable: visible,
        builder: (context, shown, _) => ChaseView(services: services, visible: shown),
      ),
      harness: harness,
      size: const Size(1400, 900),
    );
    await settleFrames(tester);
  }

  Future<void> unmount(WidgetTester tester) async {
    services.cat.stopCw();
    await tester.pump(const Duration(seconds: 62));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  }

  // The trap: Chasing showing a keyer whose keys key nothing.
  testWidgets('a function key keys its message, and Escape stops it', (tester) async {
    await pumpChasing(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.f3);
    await tester.pump(const Duration(milliseconds: 100));
    expect(services.cat.cwProgress.value?.text, 'TU');
    expect(services.cat.cwSending, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump(const Duration(milliseconds: 100));
    expect(services.cat.cwSending, isFalse);
    await unmount(tester);
  });

  // The trap: Chasing stays mounted behind Home's other destinations, where a
  // function key meant for them would otherwise go out on the air.
  testWidgets('out of sight, Chasing keys nothing', (tester) async {
    await pumpChasing(tester);
    visible.value = false;
    await settleFrames(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.f3);
    await tester.pump(const Duration(milliseconds: 100));
    expect(services.cat.cwSending, isFalse);
    await unmount(tester);
  });

  // The trap: Chasing is never disposed behind Home's other destinations, so
  // a CQ repeat that stops only once its view is gone keeps calling from
  // there, where no Escape reaches it.
  testWidgets('a CQ repeating in Chasing stops when Chasing goes out of sight', (tester) async {
    await harness.settings.setCwRepeatCooldown(2);
    await harness.settings.setCwRepeat(true);
    await pumpChasing(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.f1);
    await tester.pump(const Duration(milliseconds: 100));
    expect(services.cat.keyerRepeating, isTrue);

    visible.value = false;
    for (var i = 0; i < 300; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(services.cat.keyerRepeating, isFalse);
    expect(services.cat.cwSending, isFalse);
    await unmount(tester);
  });

  // Under the default When using a Keyer, tracking follows keying per
  // operation. The traps: Chasing never tracked at all, since no operation is
  // open in it — and Chasing's keying counting for an operation opened over it.
  testWidgets("keying in Chasing tracks Run/S&P there, apart from an operation's", (tester) async {
    await pumpChasing(tester);
    expect(services.cat.tracksStyle, isFalse, reason: 'nothing keyed yet');

    await tester.sendKeyEvent(LogicalKeyboardKey.f1);
    await tester.pump(const Duration(milliseconds: 100));
    expect(services.cat.tracksStyle, isTrue);
    expect(services.cat.trackedStyleOf('A'), OperatingStyle.run, reason: 'message 1 is a CQ');

    final operation = services.openOperationContext('op');
    expect(services.cat.tracksStyle, isFalse, reason: 'the operation in front has keyed nothing');
    services.closeOperationContext(operation);
    expect(services.cat.tracksStyle, isTrue, reason: 'back in Chasing, which did');

    visible.value = false;
    await settleFrames(tester);
    expect(services.cat.tracksStyle, isFalse, reason: 'elsewhere on Home nothing is in front');
    await unmount(tester);
  });

  // A peer's keying is offered only where a view can stop it.
  testWidgets('on screen, Chasing lets a peer key this station; out of sight it does not', (tester) async {
    await pumpChasing(tester);
    expect(services.cat.operationOnScreen(), isTrue);
    visible.value = false;
    await settleFrames(tester);
    expect(services.cat.operationOnScreen(), isFalse);
    await unmount(tester);
  });
}
