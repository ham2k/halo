// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Asking the owner's operator before taking a log members' devices kept
// while the owner's were away (docs/design/shared-operations.md §4.4). The
// traps: an Accept that takes something other than what the dialog showed;
// one offered while nothing could be read, which takes nothing and says
// nothing; and a member counted once per carrier rather than once per
// device.

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/recovery_notices.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';
import 'package:ham2k_logger/views/operation/proposed_operation_dialog.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_harness.dart';

const _op = '7f3c2a10-0000-4000-8000-000000000003';

Map<String, dynamic> _proposal() => {
  'uuid': _op,
  'operation': {'title': 'Field Day', 'stationCall': 'W1AW'},
  'qsos': [
    {'uuid': 'q1'},
    {'uuid': 'q2'},
  ],
  // Two carriers' copies of K1ABC's row: rows merge field by field.
  'members': [
    {'deviceTag': 'a', 'call': 'K1ABC'},
    {'deviceTag': 'a', 'call': 'K1ABC', 'status': 'active'},
    {'deviceTag': 'b', 'deviceName': 'Galaxy'},
  ],
};

Future<void> _open(
  WidgetTester tester, {
  required Future<Map<String, dynamic>?> Function() load,
  required Future<bool> Function(Map<String, dynamic>) accept,
  List<bool?>? results,
  VoidCallback? unreadable,
}) async {
  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              final result = await showProposedOperationDialog(context, load: load, accept: accept, unreadable: unreadable);
              results?.add(result);
            },
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

void main() {
  final strings = t.sharedOperations.proposed;

  testWidgets('it shows what members kept, and Accept takes exactly that', (tester) async {
    final accepted = <Map<String, dynamic>>[];
    final results = <bool?>[];
    final proposal = _proposal();
    await _open(
      tester,
      load: () async => proposal,
      accept: (p) async {
        accepted.add(p);
        return true;
      },
      results: results,
    );

    expect(find.text('Field Day'), findsOneWidget);
    expect(find.text(strings.station(call: 'W1AW')), findsOneWidget);
    expect(find.text(strings.qsos(count: 2)), findsOneWidget);
    expect(find.text(strings.members(calls: 'Galaxy, K1ABC')), findsOneWidget);

    await tester.tap(find.text(strings.accept));
    await tester.pumpAndSettle();
    expect(accepted, [same(proposal)]);
    expect(results, [true]);
  });

  // The operator saw nothing to decline, so the question comes back on the
  // next sync round rather than the next launch.
  for (final (name, answer) in [
    ('no answer', null),
    ('a refusal', <String, dynamic>{'error': 'Server busy', 'error_status': 429}),
  ]) {
    testWidgets('$name offers nothing to accept, and is asked about again', (tester) async {
      var again = 0;
      await _open(tester, load: () async => answer, accept: (_) async => fail('nothing to accept'), unreadable: () => again++);
      expect(find.text(strings.unreadable), findsOneWidget);
      expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, strings.accept)).onPressed, isNull);
      expect(again, 1);
    });
  }

  testWidgets('a 404 says nothing waits any more, and does not ask again', (tester) async {
    // Another of the account's devices confirmed it: "try again" would send
    // the operator after something that no longer exists.
    var again = 0;
    await _open(
      tester,
      load: () async => {'error': 'Not found', 'error_status': 404},
      accept: (_) async => fail('nothing to accept'),
      unreadable: () => again++,
    );
    expect(find.text(strings.gone), findsOneWidget);
    expect(again, 0);
  });

  testWidgets('an Accept that fails says so and stops waiting', (tester) async {
    final results = <bool?>[];
    await _open(tester, load: () async => _proposal(), accept: (_) async => throw StateError('disk full'), results: results);
    await tester.tap(find.text(strings.accept));
    await tester.pumpAndSettle();
    expect(find.text(strings.notTaken), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(results, isEmpty, reason: 'still open');
  });

  testWidgets('a proposal with no operation record stays open and says why', (tester) async {
    final results = <bool?>[];
    await _open(tester, load: () async => _proposal(), accept: (_) async => false, results: results);
    await tester.tap(find.text(strings.accept));
    await tester.pumpAndSettle();
    expect(find.text(strings.noRecord), findsOneWidget);
    expect(results, isEmpty, reason: 'still open');
  });

  test('the notice names the operation, or says it is untitled, and offers Review', () async {
    final services = (await makeHaLoServices()).services;
    final asks = StreamController<ProposedOperation>();
    addTearDown(asks.close);
    listenForProposedOperations(services, asks.stream);
    StatusBarNotice? notice() => services.statusBar.activeNotices.where((n) => n.key.endsWith(_op)).firstOrNull;

    asks.add((uuid: _op, title: 'Field Day', stationCall: 'W1AW', qsos: 2, members: 2));
    await pumpEventQueue();
    expect(notice()?.text, strings.kept(title: 'Field Day'));
    expect(notice()?.actions.map((a) => a.label), [strings.review]);

    asks.add((uuid: _op, title: null, stationCall: null, qsos: 0, members: 0));
    await pumpEventQueue();
    expect(notice()?.text, strings.keptAny);
  });
}
