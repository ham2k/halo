// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The join code dialog on the owner's device (docs/design/shared-operations.md
// §7.1). The traps: a code shown as one run of six characters, which is not
// how it is read aloud across a table; a dialog that keeps the code it
// opened with after New Code or after LoFi replaced it; no sign that the
// code has not reached LoFi, so a JOIN through LoFi elsewhere fails with
// nothing on screen saying why, or one that flashes on every New Code, or
// shows for an auto-admit switch that leaves the code as it was; a blank
// where the code goes on a device still waiting for it; New Code offered on
// a sharing that ended; and a code that takes more than a tap to copy.

import 'package:drift/drift.dart' show Value;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/shared_operations_service.dart';
import 'package:ham2k_logger/views/operation/join_code_dialog.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';

void main() {
  testWidgets('shows the code in threes, says when LoFi has not got it, and follows New Code', (tester) async {
    late HaLoServices services;
    late String op;
    await tester.runAsync(() async {
      services = (await makeHaLoServices(extensions: ExtensionServiceWithFakeHost())).services;
      op = (await services.operations.create(stationCall: 'KI2D')).uuid;
      await services.sharedOperations.put(
        SharedOperationsCompanion.insert(
          uuid: op,
          role: 'owner',
          state: 'shared',
          learnedFrom: 'lofi',
          code: const Value('K7Q2XM'),
          pendingSharing: const Value('{"call":"start","at":1}'),
        ),
      );
    });
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: JoinCodeDialog(services: services, operationUuid: op),
            ),
          ),
        ),
      ),
    );
    Future<void> settle() async {
      for (var i = 0; i < 5; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump();
      }
    }

    await settle();
    final strings = t.activitiesView;
    expect(find.text('K7Q 2XM'), findsOneWidget);

    final copied = <String?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') copied.add((call.arguments as Map)['text'] as String?);
      return null;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
    await tester.tap(find.text('K7Q 2XM'));
    await tester.tap(find.bySemanticsLabel(strings.copyJoinLink));
    await settle();
    expect(copied, ['K7Q2XM', 'com.ham2k:///join?code=K7Q2XM'], reason: 'the code copies as typed for JOIN, the link as a link the join reads');
    expect(find.bySemanticsLabel(strings.joinCodeNotSynced), findsOneWidget, reason: 'a change long past waiting for LoFi');

    await tester.runAsync(() => services.sharedOperations.patch(op, const SharedOperationsCompanion(pendingSharing: Value(null))));
    await settle();
    expect(find.bySemanticsLabel(strings.joinCodeNotSynced), findsNothing);

    await tester.runAsync(
      () => services.sharedOperations.patch(
        op,
        SharedOperationsCompanion(pendingSharing: Value(encodePendingSharing((call: 'autoAdmit', at: 1, autoAdmitAt: null)))),
      ),
    );
    await settle();
    expect(find.bySemanticsLabel(strings.joinCodeNotSynced), findsNothing, reason: 'an auto-admit switch leaves the code as LoFi has it');
    await tester.runAsync(() => services.sharedOperations.patch(op, const SharedOperationsCompanion(pendingSharing: Value(null))));
    await settle();

    await tester.tap(find.bySemanticsLabel(strings.newJoinCode));
    await settle();
    final code = (await tester.runAsync(() => services.sharedOperations.get(op)))!.code!;
    expect(code, isNot('K7Q2XM'));
    expect(find.text('${code.substring(0, 3)} ${code.substring(3)}'), findsOneWidget);
    expect(find.bySemanticsLabel(strings.joinCodeNotSynced), findsNothing, reason: 'LoFi gets a few seconds before it counts as not reached');
    await tester.pump(const Duration(seconds: 5));
    expect(find.bySemanticsLabel(strings.joinCodeNotSynced), findsOneWidget, reason: 'the new code has still not reached LoFi');

    await tester.runAsync(() => services.sharedOperations.patch(op, const SharedOperationsCompanion(state: Value('ended'))));
    await settle();
    expect(find.bySemanticsLabel(strings.newJoinCode), findsNothing, reason: 'an ended sharing takes no new code');

    await tester.runAsync(() => services.sharedOperations.patch(op, const SharedOperationsCompanion(state: Value('shared'), code: Value(null))));
    await settle();
    expect(find.text(strings.joinCodeWaiting), findsOneWidget, reason: "on the owner's other device, until LoFi gives it the code");
    expect(find.bySemanticsLabel(strings.newJoinCode), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 10));
    }
  });
}
