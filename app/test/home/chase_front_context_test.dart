// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Chasing in front as an operation is, while it is on screen with none open
// over it (HaLoServices.showChasingContext): what ⌘K, a `/qso` link and an
// extension reach the logging fields through. Without it each of them took
// Chasing for Home — ⌘K's commands went nowhere, and a link opened the most
// recent operation over the view the operator was logging in.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ham2k_logger/views/chase_view.dart';
import 'package:ham2k_logger/views/command_engine.dart' show dispatchCommandActions;

import '../support/halo_test_support.dart';

void main() {
  late HaLoHarness harness;
  late ValueNotifier<bool> visible;

  setUp(() async {
    harness = await makeHaLoServices();
    await harness.services.setOperatorCall('N0DEV');
    visible = ValueNotifier(true);
  });

  Future<void> pumpChasing(WidgetTester tester) async {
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

  /// Whether a field of the logging panel reads [text] — the call field, the
  /// only one these fill.
  Finder fieldReading(String text) => find.byWidgetPredicate((w) => w is EditableText && w.controller.text == text);

  testWidgets("⌘K's commands reach Chasing's logging fields, against the chasing station", (tester) async {
    await pumpChasing(tester);
    final services = harness.services;
    expect(services.currentOperationContext?['stationCall'], 'N0DEV', reason: 'what command hooks interpret against');

    await dispatchCommandActions(services, [
      {
        'setCallField': {'text': 'K1ABC'},
      },
    ], (action, params) async {});
    await settleFrames(tester);
    expect(fieldReading('K1ABC'), findsOneWidget);
  });

  testWidgets('a /qso link and an extension fill the fields in Chasing', (tester) async {
    await pumpChasing(tester);
    final front = harness.services.frontOperationContext!;
    expect(front.chasing, isTrue);

    front.suggestQso!({
      'their': {'call': 'W1AW'},
    });
    await settleFrames(tester);
    expect(fieldReading('W1AW'), findsOneWidget);

    expect(
      front.updateDraft!({
        'their': {'call': 'K2DEF'},
      }, replace: false),
      isTrue,
    );
    await settleFrames(tester);
    expect(fieldReading('K2DEF'), findsOneWidget);
  });

  // The traps: Chasing kept in front from behind another Home destination,
  // and Chasing in front of an operation opened over it.
  testWidgets('Chasing is in front only on screen, and behind any operation opened over it', (tester) async {
    await pumpChasing(tester);
    final services = harness.services;

    final operation = services.openOperationContext('op');
    expect(services.frontOperationContext, same(operation));
    expect(services.openOperationUuids, ['op'], reason: 'Chasing is no open operation to an extension listing them');
    services.closeOperationContext(operation);
    expect(services.frontOperationContext?.chasing, isTrue);

    visible.value = false;
    await settleFrames(tester);
    expect(services.frontOperationContext, isNull);
    expect(services.currentCommandDispatch, isNull);

    visible.value = true;
    await settleFrames(tester);
    expect(services.currentCommandDispatch, isNotNull, reason: "the panel's dispatcher, kept while out of sight");
  });

  // The trap: a panel that mounts while Chasing is out of sight publishes
  // its dispatcher with Chasing off the stack, so a lookup of the stack
  // alone drops it, and ⌘K reaches nothing once Chasing comes on screen.
  testWidgets("a panel that mounts out of sight still reaches ⌘K once Chasing shows", (tester) async {
    visible.value = false;
    await pumpChasing(tester);
    final services = harness.services;
    expect(services.frontOperationContext, isNull);

    visible.value = true;
    await settleFrames(tester);
    expect(services.currentCommandDispatch, isNotNull);
  });

  // ⌘K offers OPER, POSITION and the segment commands in Chasing, which has
  // no operation for them to change. The trap: "That command needs an open
  // operation", said over a view standing in for one.
  test('an operation-only command in Chasing says why it changed nothing', () async {
    final services = (await makeHaLoServices()).services;
    final chasing = services.openChasingContext();
    services.showChasingContext(chasing);

    final oper = await services.handleCommandAction('updateOperation', {'operatorCall': 'K1ABC', 'uuid': ''});
    expect((oper?.failed, oper?.text), (true, 'Chasing logs outside any operation: set its operator in Chasing Station'));
    final position = await services.handleCommandAction('updateOperation', {'multiIdentifier': '2', 'uuid': ''});
    expect(position?.text, 'Chasing logs outside any operation, so that command has nothing to change');
    final start = await services.handleCommandAction('markSegment', {'kind': 'start', 'uuid': ''});
    expect(start?.text, 'Chasing logs outside any operation, so that command has nothing to change');

    services.hideChasingContext(chasing);
    final elsewhere = await services.handleCommandAction('markSegment', {'kind': 'start'});
    expect(elsewhere?.text, 'That command needs an open operation', reason: 'out of sight, Chasing is not where it was typed');
  });
}
