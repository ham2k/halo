// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The contact being typed survives a crash, a quit or leaving the
// operation: the panel writes it to the device's drafts as it is typed and
// puts it back when the operation opens again. The traps: a write that
// waits too long loses the entry to the crash it exists for; one that
// outlives a log brings that contact back to be logged twice.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/views/operation/logging_panel.dart';

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HaLoServices services;
  late Operation operation;

  setUp(() async {
    final harness = await makeHaLoServices();
    services = harness.services;
    operation = await services.operations.create(stationCall: 'N0CALL', userTitle: 'Test Op');
  });

  Widget wrap(Key key) => TranslationProvider(
    child: MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: 400,
          height: 800,
          child: LoggingPanel(
            key: key,
            operation: operation,
            services: services,
            qsos: const [],
            loggingControls: const [],
            onCommandAction: (action, [params]) async {},
          ),
        ),
      ),
    ),
  );

  Finder callField() => find.widgetWithText(TextField, 'Their call');

  Future<Map<String, dynamic>?> saved(WidgetTester t) async {
    final entry = await t.runAsync(() => services.drafts.load(operation.uuid, 'A'));
    return asQsonMap(entry?['qso']);
  }

  Future<void> settleWrites(WidgetTester t) async {
    await t.pump(const Duration(milliseconds: 600));
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
  }

  testWidgets('a typed call is kept, and comes back when the operation opens again', (t) async {
    await t.pumpWidget(wrap(const ValueKey('first')));
    await t.pump(const Duration(milliseconds: 100));
    await t.enterText(callField(), 'W1AW');
    await t.pump();
    await settleWrites(t);
    expect(((await saved(t))?['their'] as Map?)?['call'], 'W1AW');

    // A new panel, as after a restart: nothing of the first is left in memory.
    await t.pumpWidget(const SizedBox.shrink());
    await t.pumpWidget(wrap(const ValueKey('second')));
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await t.pump();
    await t.pump();
    expect(t.widget<TextField>(callField()).controller!.text, 'W1AW');
    await t.pump(const Duration(seconds: 6));
  });

  testWidgets('leaving the foreground writes at once, without waiting for typing to settle', (t) async {
    // A phone evicts a backgrounded app without another word; the debounce
    // may never get its turn.
    await t.pumpWidget(wrap(const ValueKey('panel')));
    await t.pump(const Duration(milliseconds: 100));
    await t.enterText(callField(), 'K1ABC');
    await t.pump();
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    expect(((await saved(t))?['their'] as Map?)?['call'], 'K1ABC');
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await t.pump(const Duration(seconds: 6));
  });

  testWidgets('a logged contact is forgotten at once', (t) async {
    await t.pumpWidget(wrap(const ValueKey('panel')));
    await t.pump(const Duration(milliseconds: 100));
    await t.enterText(callField(), 'W1AW');
    await t.pump();
    await settleWrites(t);
    expect(await saved(t), isNotNull, reason: 'sanity: the entry was kept');

    final logged = Qso(
      uuid: 'q1',
      operationUuid: operation.uuid,
      data: const {
        'their': {'call': 'W1AW'},
      },
    );
    t.widget<LoggingControls>(find.byType(LoggingControls)).log.onLogged!(logged);
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    expect(await saved(t), isNull);
    await t.pump(const Duration(seconds: 6));
  });

  testWidgets('a quit writes what was typed before the database closes', (t) async {
    // A desktop quit closes the database with no lifecycle change first;
    // without a closer the last half second of typing is lost.
    await t.pumpWidget(wrap(const ValueKey('panel')));
    await t.pump(const Duration(milliseconds: 100));
    await t.enterText(callField(), 'W1AW');
    await t.pump();
    await t.runAsync(() => Future.wait([for (final close in services.exitClosers.values) close()]));
    expect(((await saved(t))?['their'] as Map?)?['call'], 'W1AW');
    await t.pump(const Duration(seconds: 6));
  });
}
