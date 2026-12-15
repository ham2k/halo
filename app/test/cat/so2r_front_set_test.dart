// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Under SO2R the operator's radio — what the function keys, the VFO keys and
// the style act on — is the set of the view in front (docs/design/cat.md §
// SO2R). Each view's logging panel notes its set against its own entry, and
// the view coming to the front brings that set with it.

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/chase_view.dart';
import 'package:ham2k_logger/views/operation_view.dart';

import '../support/halo_test_support.dart';

void main() {
  late HaLoHarness harness;
  late HaLoServices services;

  setUp(() async {
    harness = await makeHaLoServices();
    services = harness.services;
    await services.settings.setExperimentEnabled('so2r', true);
  });

  // The trap: the operator's radio as whichever panel reported last, so
  // closing operation B, left in set A, keys radio A from operation A's
  // set B.
  test('closing a nested operation keys the radio of the set the one under it is in', () {
    services.openOperationContext('a');
    services.noteOperatorSetFor('a', 'B');
    expect(services.cat.operatorRadio, 'B');

    final nested = services.openOperationContext('b');
    expect(services.cat.operatorRadio, 'A', reason: 'an operation opens in set A');
    services.closeOperationContext(nested);
    expect(services.cat.operatorRadio, 'B');
  });

  // The trap: Chasing, mounted out of sight behind another Home destination,
  // noting its set and so moving the radio the operation in front keys.
  test('a panel behind another view moves nothing on the air, until its view is in front', () {
    final chasing = services.openChasingContext();
    final operation = services.openOperationContext('op');
    services.noteOperatorSetFor('', 'B');
    expect(services.cat.operatorRadio, 'A');

    services.showChasingContext(chasing);
    expect(services.cat.operatorRadio, 'A', reason: 'Chasing is on screen under the operation');
    services.closeOperationContext(operation);
    expect(services.cat.operatorRadio, 'B');
  });

  // The front changes from a view's initState and dispose. The trap: the
  // service telling its listeners there and then, so the status bar and the
  // keyer area rebuild during a build, or while the tree is locked.
  testWidgets('an operation opened and closed over Chasing in another set rebuilds nothing mid-build', (tester) async {
    await harness.settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    await harness.settings.recordOnboardingShown(OnboardingFlows.operationSheet);
    final operation = await services.operations.create(stationCall: 'KI2D');
    await pumpHaLo(
      tester,
      (services) => Column(
        children: [
          ListenableBuilder(listenable: services.cat, builder: (context, _) => Text('radio ${services.cat.operatorRadio}')),
          Expanded(child: ChaseView(services: services)),
        ],
      ),
      harness: harness,
      size: const Size(1400, 900),
    );
    await settleFrames(tester);
    services.noteOperatorSetFor('', 'B');
    await tester.pump();
    expect(find.text('radio B'), findsOneWidget);

    final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
    unawaited(
      navigator.push(
        MaterialPageRoute<void>(
          builder: (_) => OperationView(services: services, operationUuid: operation.uuid),
        ),
      ),
    );
    await settleFrames(tester);
    expect(find.text('radio A', skipOffstage: false), findsOneWidget);

    navigator.pop();
    await settleFrames(tester);
    expect(find.text('radio B'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });

  // The view underneath is current from the pop on. The trap: the operation
  // leaving the stack only as it is disposed, once its exit animation ends,
  // so for that moment Escape then F1 keys the radio of the set it was in.
  testWidgets("an operation's set stops keying as its route is popped, not once it has slid away", (tester) async {
    await harness.settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    await harness.settings.recordOnboardingShown(OnboardingFlows.operationSheet);
    final operation = await services.operations.create(stationCall: 'KI2D');
    await pumpHaLo(
      tester,
      (services) => ChaseView(services: services),
      harness: harness,
      size: const Size(1400, 900),
    );
    await settleFrames(tester);

    final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
    unawaited(
      navigator.push(
        MaterialPageRoute<void>(
          builder: (_) => OperationView(services: services, operationUuid: operation.uuid),
        ),
      ),
    );
    await settleFrames(tester);
    services.noteOperatorSetFor(operation.uuid, 'B');
    expect(services.cat.operatorRadio, 'B');

    navigator.pop();
    await tester.pump();
    expect(find.byType(OperationView), findsOneWidget, reason: 'still animating out');
    expect(services.cat.operatorRadio, 'A');
    expect(services.frontOperationContext?.chasing, isTrue);

    await settleFrames(tester);
    expect(services.cat.operatorRadio, 'A');
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });

  // Out of front is not closed. The trap: the operation no longer open from
  // the pop, so a shared operation's purge, which waits only while the
  // operation is open, runs under the view still sliding away.
  testWidgets('an operation popped stays open until its view is gone', (tester) async {
    await harness.settings.recordOnboardingShown(OnboardingFlows.operationSheet);
    final operation = await services.operations.create(stationCall: 'KI2D');
    await pumpHaLo(
      tester,
      (services) => ChaseView(services: services),
      harness: harness,
      size: const Size(1400, 900),
    );
    await settleFrames(tester);

    final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
    unawaited(
      navigator.push(
        MaterialPageRoute<void>(
          builder: (_) => OperationView(services: services, operationUuid: operation.uuid),
        ),
      ),
    );
    await settleFrames(tester);

    navigator.pop();
    await tester.pump();
    expect(find.byType(OperationView), findsOneWidget, reason: 'still animating out');
    expect(services.openOperationUuids, [operation.uuid]);

    await settleFrames(tester);
    expect(find.byType(OperationView), findsNothing);
    expect(services.openOperationUuids, isEmpty);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });

  // The same operation open twice (⌘K offers the one already open) is two
  // entries with one uuid. The trap: the leaving view's panel reaching its
  // entry by uuid once that entry is off the stack, so the null it publishes
  // as it disposes detaches the dispatcher of the copy still on screen — and
  // ⌘K's "20M" interprets, then does nothing.
  testWidgets('closing a second copy of the same operation leaves the first its command dispatcher', (tester) async {
    await harness.settings.recordOnboardingShown(OnboardingFlows.operationSheet);
    final operation = await services.operations.create(stationCall: 'KI2D');
    await pumpHaLo(
      tester,
      (services) => ChaseView(services: services),
      harness: harness,
      size: const Size(1400, 900),
    );
    await settleFrames(tester);

    final navigator = tester.state<NavigatorState>(find.byType(Navigator).first);
    for (var copy = 0; copy < 2; copy++) {
      unawaited(
        navigator.push(
          MaterialPageRoute<void>(
            builder: (_) => OperationView(services: services, operationUuid: operation.uuid),
          ),
        ),
      );
      await settleFrames(tester);
    }
    expect(services.currentCommandDispatch, isNotNull);

    navigator.pop();
    await settleFrames(tester);
    expect(find.byType(OperationView), findsOneWidget);
    expect(services.frontOperationContext?.uuid, operation.uuid);
    expect(services.currentCommandDispatch, isNotNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });
}
