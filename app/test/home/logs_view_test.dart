// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Logs destination's table, picker and editor. Each case below guards a
// decision a reasonable-looking change would undo: the order an operator
// opens on, where a newly offered column lands, what the view remembers
// between visits, and — above all — that an edit typed into the editor is
// never thrown away without the operator being asked.

import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' show TableUpdate, Value;
import 'package:file_selector/file_selector.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/config/experiments.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/import_in_flight.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/home_navigation_rail.dart';
import 'package:ham2k_logger/views/home_view.dart';
import 'package:ham2k_logger/views/logs_view.dart';
import 'package:ham2k_logger/views/operation/adif_import_flow.dart' show adifImportInFlight;
import 'package:ham2k_logger/views/review_set_request.dart';
import 'package:ham2k_logger/views/file_open/file_destinations.dart' show logsAdifDestinationId;
import 'package:ham2k_logger/views/file_open/file_router.dart';
import 'package:ham2k_logger/views/dock_host.dart';

import '../support/halo_test_support.dart';

int _utc(int day, int hour) => DateTime.utc(2026, 9, day, hour).millisecondsSinceEpoch;

/// The table docked alone: the Info and Map panes beside it by default
/// mount a callsign lookup and a platform webview, neither of which a widget
/// test can serve. And the test font draws every glyph as a square as wide as
/// it is tall, so a frequency that fits its column in Roboto Mono overflows
/// it here — widened for the test only; nothing below is about widths.
Future<HaLoHarness> _harness({Map<String, Object?> stubs = const {}}) async {
  final h = await makeHaLoServices(stubs: {...coreAdifReaderStubs, ...stubs});
  await h.settings.setLayoutData(LayoutKeys.logsDock, DockGroup([LogsView.qsoTablePanelId]).toJson());
  await h.settings.setLayoutData(LayoutKeys.logsQsoColumnWidths, {'freq': 140.0, 'date': 160.0, 'time': 100.0, 'call': 120.0});
  return h;
}

Future<Qso> _log(HaLoServices services, Operation operation, String their, int at, {Map<String, dynamic> theirExtra = const {}}) =>
    services.qsos.add(operation.uuid, {
      'our': {'call': operation.stationCall},
      'their': {'call': their, ...theirExtra},
      'band': '20m',
      'mode': 'CW',
      'startAtMillis': at,
    });

/// Three contacts on two days, logged out of order so the table's order is
/// its own and not the insert order's.
Future<(Operation, Map<String, Qso>)> _seed(HaLoServices services, {String stationCall = 'K1ABC', String userTitle = ''}) async {
  final operation = await services.operations.create(stationCall: stationCall, userTitle: userTitle);
  final k2aa = await _log(services, operation, 'K2AA', _utc(21, 9));
  final w1aw = await _log(services, operation, 'W1AW', _utc(20, 10));
  final n3bb = await _log(services, operation, 'N3BB', _utc(21, 12));
  return (operation, {'K2AA': k2aa, 'W1AW': w1aw, 'N3BB': n3bb});
}

Future<void> _pumpLogs(WidgetTester tester, HaLoHarness h, {ThemeData? theme}) async {
  await pumpHaLo(
    tester,
    (services) => LogsView(services: services),
    harness: h,
    size: const Size(1400, 900),
    theme: theme,
  );
  await settleFrames(tester);
}

/// Logs as the app shows it: over Home, inside the shell that draws the
/// rail.
Future<void> _pumpShell(WidgetTester tester, HaLoHarness h) async {
  await h.settings.setExperimentEnabled('logs', true) /* stored key, see experiments.yaml */;
  addTearDown(() => homeRail.destination = HomeDestination.operations);
  tester.view.physicalSize = const Size(1400, 900);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        home: HomeRailShell(
          services: h.services,
          routes: HomeView(services: h.services),
        ),
      ),
    ),
  );
  homeRail.destination = HomeDestination.logs;
  await settleFrames(tester);
}

/// Unmounts the shell and lets Home's chained timers run out before the
/// pending-timer check.
Future<void> _unmountShell(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(seconds: 6));
  }
}

/// The QSO table's own list — the one fixed-extent list on screen, so a
/// callsign the info pane also shows is not mistaken for a row.
final _table = find.byWidgetPredicate((widget) => widget is ListView && widget.itemExtent != null);

Finder _row(String call) => find.descendant(of: _table, matching: find.text(call));

/// The table's callsigns top to bottom, of the ones given.
List<String> _order(WidgetTester tester, List<String> calls) {
  final shown = [
    for (final call in calls)
      if (_row(call).evaluate().isNotEmpty) call,
  ];
  return shown..sort((a, b) => tester.getTopLeft(_row(a)).dy.compareTo(tester.getTopLeft(_row(b)).dy));
}

Finder _field(String label) => find.widgetWithText(TextField, label);

/// The focus the table's keys arrive on — what a tap on a row gives focus to,
/// and what typing into the editor takes it from.
FocusNode _listFocus(WidgetTester tester) => tester
    .widget<Focus>(find.ancestor(of: _table, matching: find.byWidgetPredicate((widget) => widget is Focus && widget.onKeyEvent != null)).first)
    .focusNode!;

/// Which QSO the editor is open on, by its Their call field — null when it
/// is closed.
String? _editing(WidgetTester tester) {
  final field = _field('Their call');
  return field.evaluate().isEmpty ? null : tester.widget<TextField>(field).controller!.text;
}

Future<Qso> _stored(WidgetTester tester, HaLoServices services, Qso qso) async =>
    (await tester.runAsync(() => services.qsos.forOperation(qso.operationUuid)))!.singleWhere((row) => row.uuid == qso.uuid);

Future<void> _tapRow(WidgetTester tester, String call) async {
  await tester.tap(_row(call));
  await settleFrames(tester, frames: 6);
}

/// The table is up with a focused field or a dialog, and neither settles:
/// unmount and let drift's zero-length timer run before the pending-timer
/// check.
Future<void> _unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(milliseconds: 1));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('the table', () {
    testWidgets('opens newest first, re-sorts from a header, and keeps that sort for the next visit', (tester) async {
      final h = await _harness();
      // Ungrouped, so a sort runs across the whole table rather than within
      // each day.
      await h.settings.setLayoutData(LayoutKeys.logsFilter, {'group': 'none'});
      await _seed(h.services);
      await _pumpLogs(tester, h);
      const calls = ['K2AA', 'W1AW', 'N3BB'];

      // A log is read from the latest contact back: opened on the oldest,
      // anything just logged would be a scroll away.
      expect(_order(tester, calls), ['N3BB', 'K2AA', 'W1AW']);

      await tester.tap(find.descendant(of: find.byType(Row), matching: find.text('Call')).first);
      await settleFrames(tester, frames: 3);
      expect(_order(tester, calls), ['K2AA', 'N3BB', 'W1AW'], reason: 'a new column sorts ascending');

      await tester.tap(find.text('Call').first);
      await settleFrames(tester, frames: 3);
      expect(_order(tester, calls), ['W1AW', 'N3BB', 'K2AA'], reason: 'the sorted column flips');

      await _unmount(tester);
      await _pumpLogs(tester, h);
      expect(_order(tester, calls), ['W1AW', 'N3BB', 'K2AA'], reason: 'the sort outlives the visit');
      await _unmount(tester);
    });

    testWidgets('sorts by the whole timestamp from either clock header, not by the day or the time of day alone', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);
      const calls = ['K2AA', 'W1AW', 'N3BB'];

      // Oldest first: by the day alone, the 21st's two contacts would fall
      // back to the newest-first tie-break and come out N3BB, K2AA.
      await tester.tap(find.text('Date').first);
      await settleFrames(tester, frames: 3);
      expect(_order(tester, calls), ['W1AW', 'K2AA', 'N3BB']);

      // Time runs on the same clock, so it flips the order rather than
      // re-sorting. By the time of day alone, W1AW (10:00 on the 20th) would
      // land between N3BB (12:00) and K2AA (09:00 on the 21st).
      await tester.tap(find.text('Time').first);
      await settleFrames(tester, frames: 3);
      expect(_order(tester, calls), ['N3BB', 'K2AA', 'W1AW']);
      await _unmount(tester);
    });

    testWidgets('groups by year, month and day, each counted, and a sort reorders within them', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);
      const calls = ['K2AA', 'W1AW', 'N3BB'];

      expect(_row('2026'), findsOneWidget);
      expect(_row('September'), findsOneWidget);
      expect(
        find.descendant(of: _table, matching: find.text('3 QSOs')),
        findsNWidgets(2),
        reason: 'the year and the month hold all three',
      );
      expect(
        find.descendant(of: _table, matching: find.text('2 QSOs')),
        findsOneWidget,
        reason: 'the 21st',
      );

      // By callsign, W1AW would lead the list; grouped, it stays under the
      // 20th, after the 21st's two.
      await tester.tap(find.descendant(of: find.byType(Row), matching: find.text('Call')).first);
      await settleFrames(tester, frames: 3);
      expect(_order(tester, calls), ['K2AA', 'N3BB', 'W1AW']);

      // A header folds its group away, and opens it again.
      await tester.tap(_row('September'));
      await settleFrames(tester, frames: 3);
      expect(_row('K2AA'), findsNothing);
      expect(_row('September'), findsOneWidget);
      await tester.tap(_row('September'));
      await settleFrames(tester, frames: 3);
      expect(_row('K2AA'), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('a group\'s header row paints its ground from the list header token', (tester) async {
      // `list.header.background` is `surfaceContainer` in the built-in theme,
      // as `log.background` and the rail's ground are: a row on any of those,
      // or on the role itself, passes on the built-in colors.
      final h = await _harness();
      await _seed(h.services);
      const ground = Color(0xFF7A1FA2);
      await _pumpLogs(tester, h, theme: haloThemeWith({'list.header.background': ground.toARGB32()}));

      expect(tester.widget<Material>(find.ancestor(of: _row('September'), matching: find.byType(Material)).first).color, ground);
      await _unmount(tester);
    });

    testWidgets('not grouped, it is one list with no headers at all', (tester) async {
      final h = await _harness();
      await h.settings.setLayoutData(LayoutKeys.logsFilter, {'group': 'none'});
      await _seed(h.services);
      await _pumpLogs(tester, h);

      expect(_row('2026'), findsNothing);
      expect(_row('September'), findsNothing);
      expect(_order(tester, ['K2AA', 'W1AW', 'N3BB']), ['N3BB', 'K2AA', 'W1AW']);
      await _unmount(tester);
    });

    testWidgets('DX starts collapsed, keeps what is opened, and a modifier-click folds the siblings and everything in them', (tester) async {
      final h = await _harness();
      await h.settings.setLayoutData(LayoutKeys.logsFilter, {'group': 'dx'});
      final operation = await h.services.operations.create(stationCall: 'K1ABC');
      final dx = [('NA', 'United States'), ('NA', 'Canada'), ('EU', 'Germany'), ('AS', 'Japan')];
      for (final (i, (continent, entity)) in dx.indexed) {
        await _log(h.services, operation, 'K${i}AA', _utc(20 + i, 9), theirExtra: {'continent': continent, 'entityName': entity});
      }
      await _pumpLogs(tester, h);

      // Continents and entities are many: an index to open from, not a
      // wall of every QSO.
      expect(_row('North America'), findsOneWidget);
      expect(_row('Canada'), findsNothing);

      await tester.tap(_row('North America'));
      await settleFrames(tester, frames: 3);
      expect(_row('Canada'), findsOneWidget);
      expect(_row('K1AA'), findsNothing, reason: 'the entity inside stays as it was');

      await _unmount(tester);
      await _pumpLogs(tester, h);
      expect(_row('Canada'), findsOneWidget, reason: 'what was opened outlives the visit');

      // Alt on a closed continent opens every continent and every entity in
      // them; Ctrl on an open one closes them all again.
      await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
      await tester.tap(_row('Europe'));
      await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
      await settleFrames(tester, frames: 3);
      expect(_row('Japan'), findsOneWidget);
      expect(_row('K2AA'), findsOneWidget);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.tap(_row('Asia'));
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await settleFrames(tester, frames: 3);
      expect(_row('Canada'), findsNothing);
      expect(_row('Germany'), findsNothing);
      await _unmount(tester);
    });

    testWidgets('a search opens every group, and what it folds goes with it', (tester) async {
      final h = await _harness();
      await h.settings.setLayoutData(LayoutKeys.logsFilter, {'group': 'dx'});
      final operation = await h.services.operations.create(stationCall: 'K1ABC');
      final dx = [('NA', 'United States'), ('NA', 'Canada'), ('EU', 'Germany'), ('AS', 'Japan')];
      for (final (i, (continent, entity)) in dx.indexed) {
        await _log(h.services, operation, 'K${i}AA', _utc(20 + i, 9), theirExtra: {'continent': continent, 'entityName': entity});
      }
      await _pumpLogs(tester, h);
      await tester.tap(_row('North America'));
      await settleFrames(tester, frames: 3);

      // Under DX's closed groups, a match would be a count with nothing to
      // read.
      await tester.enterText(find.byType(TextField), 'K2');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await settleFrames(tester, frames: 3);
      expect(_row('K2AA'), findsOneWidget);
      await tester.tap(_row('Germany'));
      await settleFrames(tester, frames: 3);
      expect(_row('K2AA'), findsNothing, reason: 'a group still folds during a search');

      await tester.tap(find.byIcon(MdiIcons.close));
      await settleFrames(tester, frames: 3);
      expect(_row('Canada'), findsOneWidget, reason: 'the open continent is open again');
      expect(_row('Germany'), findsNothing, reason: 'Europe is closed again');
      expect(h.settings.layoutData(LayoutKeys.logsFilter)?['folds'], {
        'dx': {
          'own': {'NA': false},
          'under': <String, bool>{},
        },
      }, reason: 'nothing folded during the search is stored');
      await _unmount(tester);
    });

    testWidgets('a modifier-click stores one entry however many groups it folds, and they still open folded', (tester) async {
      final h = await _harness();
      final operation = await h.services.operations.create(stationCall: 'K1ABC');
      for (var day = 1; day <= 20; day++) {
        await _log(h.services, operation, 'K${day}AA', _utc(day, 9));
      }
      await _pumpLogs(tester, h);
      Object? stored() => h.settings.layoutData(LayoutKeys.logsFilter)?['folds'];
      Future<void> modifierTap(String header) async {
        await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
        await tester.tap(_row(header));
        await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
        await settleFrames(tester, frames: 3);
      }

      // Kept path by path, a log's years, months and days would each be one.
      await modifierTap('2026');
      expect(stored(), {
        'date': {
          'own': <String, bool>{},
          'under': {'': true},
        },
      });
      await tester.tap(_row('2026'));
      await settleFrames(tester, frames: 3);
      expect(_row('September'), findsOneWidget);
      expect(_row('K20AA'), findsNothing, reason: 'the month inside opens still folded');

      await modifierTap('September');
      expect(_row('K20AA'), findsOneWidget);
      await modifierTap('2026');
      expect(stored(), {
        'date': {
          'own': <String, bool>{},
          'under': {'': true},
        },
      }, reason: 'a modifier-click clears what it reaches into');
      await modifierTap('2026');
      expect(stored(), isEmpty, reason: 'all open is how Date starts');
      await _unmount(tester);
    });

    testWidgets('pins the headers of the groups scrolled through over the top of the table', (tester) async {
      final h = await _harness();
      final operation = await h.services.operations.create(stationCall: 'K1ABC');
      for (var day = 1; day <= 20; day++) {
        await _log(h.services, operation, 'K${day}AA', _utc(day, 9));
        await _log(h.services, operation, 'W${day}BB', _utc(day, 15));
      }
      await _pumpLogs(tester, h);

      tester.widget<ListView>(_table).controller!.jumpTo(800);
      await settleFrames(tester, frames: 3);

      // Far below the year's and the month's own rows, both still name the
      // rows under them, stacked at the table's top edge.
      final top = tester.getTopLeft(_table).dy;
      final extent = tester.getSize(find.ancestor(of: find.text('2026').first, matching: find.byType(InkWell)).first).height;
      double? pinnedAt(String text) {
        for (final element in find.descendant(of: find.byType(Stack), matching: find.text(text)).evaluate()) {
          final dy = tester.getTopLeft(find.byElementPredicate((e) => e == element)).dy - top;
          if (dy >= 0 && dy < extent * 3) return (dy / extent).floorToDouble();
        }
        return null;
      }

      expect(pinnedAt('2026'), 0);
      expect(pinnedAt('September'), 1);
      await _unmount(tester);
    });

    testWidgets('crossing the two-pane boundary does not trip the pinned headers', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);

      // The compact list and the wide one share the scroll controller, and
      // for the frame of the swap both are attached: read then, the offset
      // asserts.
      for (final width in [500.0, 1400.0]) {
        tester.view.physicalSize = Size(width, 900);
        await settleFrames(tester, frames: 3);
        expect(tester.takeException(), isNull, reason: 'at $width');
      }
      await _unmount(tester);
    });

    testWidgets('drops a dragged header into the gap on the side of the column it is over', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      const background = Color(0xFF7A1FA2);
      await _pumpLogs(tester, h, theme: haloThemeWith({'list.header.background': background.toARGB32()}));
      const headers = ['Date', 'Time', 'Frequency', 'Mode', 'Call', 'Name'];
      List<String> headerOrder() => [...headers]..sort((a, b) => tester.getTopLeft(find.text(a).first).dx.compareTo(tester.getTopLeft(find.text(b).first).dx));
      Rect column(String header) => tester.getRect(find.ancestor(of: find.text(header).first, matching: find.byType(SizedBox)).first);
      final dropLine = find.byKey(const ValueKey('logsColumnDropLine'));

      Future<TestGesture> lift(String header) async {
        final gesture = await tester.startGesture(tester.getCenter(find.text(header).first));
        await gesture.moveBy(const Offset(0, 20));
        await tester.pump();
        return gesture;
      }

      // Over Date's right half: the gap between Date and Time, marked in
      // that gap — lighting up Date's whole cell instead would leave the side
      // it lands on to guesswork.
      var gesture = await lift('Call');
      final date = column('Date');
      await gesture.moveTo(Offset(date.left + date.width * 0.75, date.center.dy));
      await tester.pump();
      final line = tester.getRect(dropLine);
      expect(line.center.dx, greaterThan(date.right));
      expect(line.center.dx, lessThan(column('Time').left));

      // What the pointer carries is the header cell, on the header's ground.
      expect(find.ancestor(of: find.text('Call').last, matching: find.byWidgetPredicate((w) => w is Material && w.color == background)), findsOneWidget);

      await gesture.up();
      await settleFrames(tester, frames: 3);
      expect(headerOrder(), ['Date', 'Call', 'Time', 'Frequency', 'Mode', 'Name']);
      expect(dropLine, findsNothing);

      // Over its left half: the gap before it, here the table's first.
      gesture = await lift('Mode');
      final dateNow = column('Date');
      await gesture.moveTo(Offset(dateNow.left + dateNow.width * 0.25, dateNow.center.dy));
      await tester.pump();
      await gesture.up();
      await settleFrames(tester, frames: 3);
      expect(headerOrder(), ['Mode', 'Date', 'Call', 'Time', 'Frequency', 'Name']);

      // Either side of the dragged column is where it already is: no line,
      // and nothing moves.
      gesture = await lift('Time');
      final time = column('Time');
      await gesture.moveTo(Offset(time.left + time.width * 0.9, time.center.dy));
      await tester.pump();
      expect(dropLine, findsNothing);
      await gesture.up();
      await settleFrames(tester, frames: 3);
      expect(headerOrder(), ['Mode', 'Date', 'Call', 'Time', 'Frequency', 'Name']);
      await _unmount(tester);
    });

    testWidgets('a header let go over a pane\'s tab bar plants nothing in the layout', (tester) async {
      // The default dock: the table beside Info and Map, both with title
      // bars — the dock's tab strips, which take any `String` dropped on them
      // as a pane to add.
      final h = await makeHaLoServices();
      await h.settings.setLayoutData(LayoutKeys.logsQsoColumnWidths, {'freq': 140.0, 'date': 160.0, 'time': 100.0, 'call': 120.0});
      await _seed(h.services);
      await _pumpLogs(tester, h);

      final gesture = await tester.startGesture(tester.getCenter(find.text('Mode').first));
      await gesture.moveBy(const Offset(0, 20));
      await tester.pump();
      await gesture.moveTo(tester.getCenter(find.text('Info')));
      await tester.pump();
      await gesture.up();
      await settleFrames(tester, frames: 3);

      // Accepted there, it would be an empty pane titled "mode", persisted.
      expect(find.text('mode'), findsNothing);
      expect(h.settings.layoutData(LayoutKeys.logsDock), isNull);
      await _unmount(tester);
    });

    testWidgets('opens on stored settings of the wrong shape instead of failing', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      // Written by another build, or hand-edited: a throw reading any of
      // these in initState would take the column menu — the only way to put
      // them right — down with the view.
      await h.settings.setLayoutData(LayoutKeys.logsQsoVisibleColumns, {'grid': 'yes', 'name': 1});
      await h.settings.setLayoutData(LayoutKeys.logsQsoColumnWidths, {'date': 'wide'});
      await h.settings.setLayoutData(LayoutKeys.logsQsoColumnOrder, {'order': 'date,time'});
      await h.settings.setLayoutData(LayoutKeys.logsQsoSort, {'column': 7, 'ascending': 'yes'});
      await _pumpLogs(tester, h);

      expect(tester.takeException(), isNull);
      expect(_row('W1AW'), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('keeps the columns nobody asked for out of the way', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);

      for (final label in ['Station', 'Band', 'Sent', 'Rcvd', 'Grid', 'State', 'Country', 'Refs']) {
        expect(find.text(label), findsNothing, reason: '$label is offered in the menu, not shown unasked');
      }
      expect(find.text('Name'), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('puts a column switched on after the order was saved ahead of Name, which keeps stretching', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      // An order saved when the table had six columns, and Grid switched on
      // since.
      await h.settings.setLayoutData(LayoutKeys.logsQsoColumnOrder, {
        'order': ['date', 'time', 'freq', 'mode', 'call', 'name'],
      });
      await h.settings.setLayoutData(LayoutKeys.logsQsoVisibleColumns, {'grid': true});
      await _pumpLogs(tester, h);

      // Appended, Grid would trail and take the stretch, leaving Name at its
      // fixed width with the pane's slack piled up in the Grid column.
      expect(tester.getTopLeft(find.text('Grid')).dx, lessThan(tester.getTopLeft(find.text('Name')).dx));
      expect(tester.getTopLeft(find.text('Call')).dx, lessThan(tester.getTopLeft(find.text('Grid')).dx));
      await _unmount(tester);
    });
  });

  // A set is the contacts the operator was asked to look at, wherever they
  // were logged. Under the log's own picks — the one callsign it settles on,
  // the period — they would vanish or be joined by the rest of the log, and
  // the note saying what is wrong with each would go with them.
  group('review sets', () {
    testWidgets('a set shows its contacts with their notes, and closing it goes back to the log', (tester) async {
      final h = await _harness();
      final (_, qsos) = await _seed(h.services);
      final set = await h.services.reviewSets.report(
        source: 'transfer:echo:k1abc',
        title: 'Echo K1ABC',
        failed: {qsos['K2AA']!.uuid: 'Bad grid', qsos['N3BB']!.uuid: 'No band'},
      );
      reviewSetRequest.value = set!.uuid;
      addTearDown(() => reviewSetRequest.value = null);
      await _pumpLogs(tester, h);

      expect(_order(tester, ['K2AA', 'W1AW', 'N3BB']), unorderedEquals(['K2AA', 'N3BB']));
      expect(find.text('Bad grid'), findsOneWidget);
      expect(find.text('No band'), findsOneWidget);

      await tester.tap(find.text('Dismiss').first);
      await settleFrames(tester);
      expect(find.text('Restore'), findsOneWidget, reason: 'a dismissed note stays in sight, to be brought back');
      expect(find.text('Dismiss'), findsOneWidget);

      await tester.tap(find.text('Back to the log'));
      await settleFrames(tester);
      expect(_order(tester, ['K2AA', 'W1AW', 'N3BB']), hasLength(3));
      expect(find.text('Bad grid'), findsNothing);
      await _unmount(tester);
    });

    // A contact deleted after a push refused it is never settled by a later
    // push, which owes no delete for it, so the set keeps its item until it
    // expires. Counted, the sheet promises a contact the set does not show.
    testWidgets('the sheet lists the sets only under EXP PUSH, counting the contacts the log still holds', (tester) async {
      final h = await _harness();
      final (_, qsos) = await _seed(h.services);
      await h.services.reviewSets.report(
        source: 'transfer:echo:k1abc',
        title: 'Echo K1ABC',
        failed: {qsos['K2AA']!.uuid: 'Bad grid', qsos['W1AW']!.uuid: 'No mode', qsos['N3BB']!.uuid: 'No band'},
      );
      await h.services.qsos.softDelete(qsos['N3BB']!);
      await _pumpLogs(tester, h);

      await tester.tap(find.text('Logs for K1ABC'));
      await settleFrames(tester, frames: 6);
      expect(find.widgetWithText(ListTile, 'Echo K1ABC'), findsNothing);
      await tester.tap(find.text('OK'));
      await settleFrames(tester, frames: 6);

      await h.settings.setExperimentEnabled(kPushExperiment, true);
      await tester.tap(find.text('Logs for K1ABC'));
      await settleFrames(tester, frames: 6);
      final row = find.widgetWithText(ListTile, 'Echo K1ABC');
      expect(row, findsOneWidget);
      expect(find.descendant(of: row, matching: find.text('2')), findsOneWidget);
      await tester.tap(find.text('OK'));
      await settleFrames(tester, frames: 6);
      await _unmount(tester);
    });

    testWidgets('the bar over a set paints from the caution tokens', (tester) async {
      // In the built-in theme the caution pair is also the logging area's
      // composing ground and ink, and Material's tertiary container pair: a
      // bar reading either of those passes on the built-in colors.
      final h = await _harness();
      final (_, qsos) = await _seed(h.services);
      final set = await h.services.reviewSets.report(source: 'transfer:echo:k1abc', title: 'Echo K1ABC', failed: {qsos['K2AA']!.uuid: 'Bad grid'});
      reviewSetRequest.value = set!.uuid;
      addTearDown(() => reviewSetRequest.value = null);
      const ground = Color(0xFF7A1FA2), ink = Color(0xFF1FA27A);
      await _pumpLogs(tester, h, theme: haloThemeWith({'caution.background': ground.toARGB32(), 'caution.text': ink.toARGB32()}));

      final count = find.text(t.home.logs.review.count(count: 1, n: '1'));
      final bar = find.ancestor(of: count, matching: find.byWidgetPredicate((w) => w is Card && w.color == ground));
      expect(bar, findsOneWidget);
      expect(tester.widget<Text>(count).style?.color, ink);
      expect(tester.widget<Icon>(find.descendant(of: bar, matching: find.byIcon(MdiIcons.clipboardCheckOutline))).color, ink);
      await _unmount(tester);
    });
  });

  group('imports', () {
    testWidgets('Imports opens a pane offering an ADIF file, even with nothing logged yet', (tester) async {
      final h = await _harness();
      await _pumpLogs(tester, h);

      // Exports needs contacts to export; an empty log is exactly when an
      // import is wanted.
      await tester.tap(find.byIcon(MdiIcons.import));
      await settleFrames(tester, frames: 6);
      expect(find.text('Import ADIF…'), findsOneWidget);
      await _unmount(tester);
    });
  });

  group('confirmations', () {
    Future<Qso> confirmed(HaLoServices services, Operation operation, String their, int at, Map<String, dynamic> qsl) => services.qsos.add(operation.uuid, {
      'our': {'call': operation.stationCall},
      'their': {'call': their},
      'band': '20m',
      'mode': 'CW',
      'startAtMillis': at,
      'qsl': qsl,
    });

    Icon? markOf(WidgetTester tester, String call) {
      // The nearest Row around the callsign is its table row: a farther one
      // holds every row, and would answer with the first row's mark.
      final row = find.ancestor(of: _row(call), matching: find.byWidgetPredicate((widget) => widget is Row)).first;
      final marks = find.descendant(of: row, matching: find.byIcon(MdiIcons.checkboxMarked));
      return marks.evaluate().isEmpty ? null : tester.widget<Icon>(marks.first);
    }

    testWidgets('the QSL column marks a contact in its most trusted confirmation\'s color, and sorts by it', (tester) async {
      final h = await _harness();
      final operation = await h.services.operations.create(stationCall: 'K1ABC');
      await confirmed(h.services, operation, 'W1AW', _utc(20, 10), {
        'eqsl': {'received': true},
        'lotw': {'received': true},
        'received': true,
      });
      await confirmed(h.services, operation, 'K2AA', _utc(21, 9), {
        'qsl': {'received': true},
        'received': true,
      });
      // Sent and not answered confirms nothing.
      await confirmed(h.services, operation, 'N3BB', _utc(21, 12), {
        'lotw': {'sentOn': _utc(21, 13)},
      });
      await h.settings.setLayoutData(LayoutKeys.logsQsoVisibleColumns, {'qsl': true});
      await h.settings.setLayoutData(LayoutKeys.logsQsoSort, {'column': 'qsl', 'ascending': true});
      await h.settings.setLayoutData(LayoutKeys.logsFilter, {'group': 'none'});
      // An accent of its own: the built-in light one is `primary`, which a
      // mark painted from the scheme would match too.
      const accent = Color(0xFF7A1FA2);
      await _pumpLogs(tester, h, theme: haloThemeWith({'accent': accent.toARGB32()}));

      final colors = HaLoColors.of(tester.element(_table));
      // LoTW outranks the eQSL beside it: the mark says how far the contact
      // is confirmed, not by whom first.
      expect(markOf(tester, 'W1AW')?.color, colors.important);
      expect(markOf(tester, 'K2AA')?.color, accent);
      expect(markOf(tester, 'N3BB'), isNull);
      expect(_order(tester, ['W1AW', 'K2AA', 'N3BB']), ['W1AW', 'K2AA', 'N3BB']);
      await _unmount(tester);
    });

    // A service's own word is the weakest confirmation there is. On `accent`
    // it would read as a paper card, which outranks it.
    testWidgets('a contact confirmed on a service\'s word alone is marked in the pending ink', (tester) async {
      final h = await _harness();
      final operation = await h.services.operations.create(stationCall: 'K1ABC');
      await confirmed(h.services, operation, 'W1AW', _utc(20, 10), {
        'qrz': {'received': true},
        'received': true,
      });
      await h.settings.setLayoutData(LayoutKeys.logsQsoVisibleColumns, {'qsl': true});
      await h.settings.setLayoutData(LayoutKeys.logsFilter, {'group': 'none'});
      const pending = Color(0xFF7A1FA2);
      await _pumpLogs(tester, h, theme: haloThemeWith({'pending': pending.toARGB32()}));

      expect(markOf(tester, 'W1AW')?.color, pending);
      await _unmount(tester);
    });

    testWidgets('the selected contact lists every confirmation, most trusted first, with the day it arrived', (tester) async {
      final h = await _harness();
      final operation = await h.services.operations.create(stationCall: 'K1ABC');
      await confirmed(h.services, operation, 'W1AW', _utc(20, 10), {
        'qrz': {'received': true, 'receivedOn': _utc(25, 0)},
        'lotw': {'received': true, 'receivedOn': _utc(22, 0)},
        'received': true,
      });
      await _pumpLogs(tester, h);
      await _tapRow(tester, 'W1AW');

      final lotw = find.text('LoTW 2026-09-22');
      final qrz = find.text('QRZ.com 2026-09-25');
      expect(lotw, findsOneWidget);
      expect(qrz, findsOneWidget);
      expect(tester.getTopLeft(lotw).dx, lessThan(tester.getTopLeft(qrz).dx));
      await _unmount(tester);
    });

    testWidgets('one dated past what a date can hold is listed without its day', (tester) async {
      final h = await _harness();
      final operation = await h.services.operations.create(stationCall: 'K1ABC');
      await confirmed(h.services, operation, 'W1AW', _utc(20, 10), {
        'lotw': {'received': true, 'receivedOn': 9000000000000000},
        'received': true,
      });
      await _pumpLogs(tester, h);
      await _tapRow(tester, 'W1AW');

      expect(find.text('LoTW'), findsOneWidget);
      await _unmount(tester);
    });
  });

  // The Logs table is a log like an operation's: a theme that sets a list
  // token reaches both. Each token is a color nothing else in the theme has,
  // so a header or a row left on a `ColorScheme` role fails.
  testWidgets('the table paints its header and its selected row from the list tokens', (tester) async {
    final h = await _harness();
    await _seed(h.services);
    await h.settings.setLayoutData(LayoutKeys.logsFilter, {'group': 'none'});
    const header = Color(0xFF100001), headerBorder = Color(0xFF100002), headerText = Color(0xFF100003);
    const row = Color(0xFF100004), selected = Color(0xFF100005), selectedBorder = Color(0xFF100006), selectedText = Color(0xFF100007);
    await _pumpLogs(
      tester,
      h,
      theme: haloThemeWith({
        'list.header.background': header.toARGB32(),
        'list.header.border': headerBorder.toARGB32(),
        'list.header.text': headerText.toARGB32(),
        'list.row': row.toARGB32(),
        'list.rowSelected': selected.toARGB32(),
        'list.rowSelectedBorder': selectedBorder.toARGB32(),
        'list.rowSelectedText': selectedText.toARGB32(),
      }),
    );

    final head = find.ancestor(of: find.text('Date').first, matching: find.byWidgetPredicate((widget) => widget is Container && widget.color == header));
    expect(head, findsOneWidget);
    expect((tester.widget<Container>(head).foregroundDecoration! as BoxDecoration).border?.bottom.color, headerBorder);
    expect(tester.widget<Text>(find.text('Date').first).style?.color, headerText);

    Color? fill(String call) => tester.widget<Material>(find.ancestor(of: _row(call), matching: find.byType(Material)).first).color;
    BoxBorder? edge(String call) =>
        (tester
                    .widget<DecoratedBox>(
                      find
                          .ancestor(
                            of: _row(call),
                            matching: find.byWidgetPredicate((widget) => widget is DecoratedBox && widget.position == DecorationPosition.foreground),
                          )
                          .first,
                    )
                    .decoration
                as BoxDecoration)
            .border;
    expect(fill('W1AW'), row);
    await _tapRow(tester, 'W1AW');
    expect(fill('W1AW'), selected);
    expect(edge('W1AW'), const Border.symmetric(horizontal: BorderSide(color: selectedBorder, width: 3)));
    expect(tester.widget<Text>(_row('W1AW')).style?.color, selectedText);
    expect(fill('K2AA'), row, reason: 'the selection is one row');
    await _unmount(tester);
  });

  group('the sheet', () {
    testWidgets('opens from the title even with one callsign, and a second one widens the view to All', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);

      // One callsign leaves nothing to pick there, but the grouping and the
      // period are still the sheet's: the title opens it regardless.
      expect(find.text('Logs for K1ABC'), findsOneWidget);
      await tester.tap(find.text('Logs for K1ABC'));
      await settleFrames(tester, frames: 6);
      expect(find.widgetWithText(ListTile, 'Not grouped'), findsOneWidget);
      await tester.tap(find.text('OK'));
      await settleFrames(tester, frames: 6);

      // The view chose K1ABC by itself, so a second callsign widens it to
      // All — pinned, the new callsign's QSOs would stay hidden. An open
      // editor rides along: its QSO is in All.
      await _tapRow(tester, 'W1AW');
      await tester.enterText(_field('Name'), 'Hiram');
      final other = await h.services.operations.create(stationCall: 'W2XYZ');
      await _log(h.services, other, 'VE3CC', _utc(22, 8));
      await settleFrames(tester, frames: 4);
      expect(find.text('All Logs'), findsOneWidget);
      expect(_row('VE3CC'), findsOneWidget);
      expect(tester.widget<TextField>(_field('Name')).controller!.text, 'Hiram');
      await _unmount(tester);
    });

    testWidgets('an open sheet follows what the log does on its own', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      final second = await h.services.operations.create(stationCall: 'W2XYZ');
      await _log(h.services, second, 'VE3CC', _utc(22, 8));
      await _pumpLogs(tester, h);
      await tester.tap(find.text('All Logs'));
      await settleFrames(tester, frames: 6);
      expect(find.widgetWithText(ListTile, 'N4QQ'), findsNothing);

      // A third station callsign arrives while the sheet is up, on All
      // already: the filter stays as it is, so the new callsign reaches the
      // sheet only because the callsigns themselves changed — nothing the
      // operator did wrote a setting that would have told it so.
      final third = await h.services.operations.create(stationCall: 'N4QQ');
      await _log(h.services, third, 'VE3DD', _utc(22, 9));
      await settleFrames(tester, frames: 6);
      expect(find.widgetWithText(ListTile, 'N4QQ'), findsOneWidget);
      await tester.tap(find.text('OK'));
      await settleFrames(tester, frames: 6);
      await _unmount(tester);
    });

    testWidgets('opens on every callsign at once, and on the last pick after that', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      final other = await h.services.operations.create(stationCall: 'W2XYZ');
      await _log(h.services, other, 'VE3CC', _utc(22, 8));
      await _pumpLogs(tester, h);

      expect(find.text('All Logs'), findsOneWidget);
      expect(_order(tester, ['VE3CC', 'N3BB']), ['VE3CC', 'N3BB'], reason: 'both stations, one table');

      await tester.tap(find.text('All Logs'));
      await settleFrames(tester, frames: 6);
      await tester.tap(find.widgetWithText(ListTile, 'W2XYZ'));
      await settleFrames(tester, frames: 4);
      await tester.tap(find.text('OK'));
      await settleFrames(tester, frames: 6);
      expect(_row('N3BB'), findsNothing);
      expect(_row('VE3CC'), findsOneWidget);

      await _unmount(tester);
      await _pumpLogs(tester, h);
      expect(find.text('Logs for W2XYZ'), findsOneWidget, reason: 'the title names the remembered pick');
      expect(_row('N3BB'), findsNothing);
      expect(_row('VE3CC'), findsOneWidget);
      await _unmount(tester);
    });
  });

  group('the time period', () {
    testWidgets('a custom range shows its days alone, and the period picked in the sheet outlives the visit', (tester) async {
      final h = await _harness();
      await h.settings.setLayoutData(LayoutKeys.logsFilter, {'period': 'custom', 'from': '2026-09-21', 'to': '2026-09-21'});
      await _seed(h.services);
      await _pumpLogs(tester, h);

      expect(_row('K2AA'), findsOneWidget);
      expect(_row('W1AW'), findsNothing, reason: 'the 20th is outside the range');
      expect(find.text('Logs for K1ABC in Custom Range'), findsOneWidget);

      await tester.tap(find.text('Logs for K1ABC in Custom Range'));
      await settleFrames(tester, frames: 6);
      await tester.tap(find.widgetWithText(ListTile, 'All time'));
      await settleFrames(tester, frames: 4);
      await tester.tap(find.text('OK'));
      await settleFrames(tester, frames: 6);
      expect(_row('W1AW'), findsOneWidget);

      await _unmount(tester);
      await _pumpLogs(tester, h);
      expect(_row('W1AW'), findsOneWidget, reason: 'All time is remembered');
      expect(find.text('Logs for K1ABC'), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('a stored Custom with no days to span opens on All time', (tester) async {
      final h = await _harness();
      await h.settings.setLayoutData(LayoutKeys.logsFilter, {'period': 'custom', 'from': 'garbage'});
      await _seed(h.services);
      await _pumpLogs(tester, h);

      // Showing every QSO under a title naming a range would say one thing
      // and show another.
      expect(find.text('Logs for K1ABC'), findsOneWidget);
      expect(_row('W1AW'), findsOneWidget);
      await _unmount(tester);
    });

    // At 13 Oct 2026. Every span is whole calendar months or years — a
    // rolling "3 months back from today" starts mid-July and splits a
    // month's log across the boundary.
    final now = DateTime.utc(2026, 10, 13, 15);
    DateTime? at(int? millis) => millis == null ? null : DateTime.fromMillisecondsSinceEpoch(millis, isUtc: true);

    test('runs over calendar months and years', () {
      expect(at(LogsPeriod.thisMonth.bounds(now).start), DateTime.utc(2026, 10));
      expect(at(LogsPeriod.last3Months.bounds(now).start), DateTime.utc(2026, 8), reason: 'this month and the two before it');
      expect(at(LogsPeriod.thisYear.bounds(now).start), DateTime.utc(2026));
      final lastYear = LogsPeriod.lastYear.bounds(now);
      expect((at(lastYear.start), at(lastYear.end)), (DateTime.utc(2025), DateTime.utc(2026)), reason: 'all of 2025, and nothing of 2026');
      expect(LogsPeriod.allTime.bounds(now), (start: null, end: null));
    });

    test('a custom range includes its last day', () {
      final range = DateTimeRange(start: DateTime(2026, 3, 1), end: DateTime(2026, 3, 31));
      final bounds = LogsPeriod.custom.bounds(now, range: range);
      expect((at(bounds.start), at(bounds.end)), (DateTime.utc(2026, 3), DateTime.utc(2026, 4)));
    });
  });

  group('the header', () {
    testWidgets('carries the count and the whole date span under the title', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);

      // Over all time the period has no days of its own: the span is the
      // QSOs' own.
      expect(find.text('3 QSOs · 2026-09-20 – 2026-09-21'), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('a narrow header drops its search row while the layout is edited, and gets it back after', (tester) async {
      // The wide title's search goes with the title while editing; the narrow
      // row is the same field, and leaving it up offers a search over a list
      // that takes no input until the edit ends.
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);
      tester.view.physicalSize = const Size(500, 900);
      await settleFrames(tester);
      final search = find.widgetWithText(TextField, 'Search callsign or name');
      expect(search, findsOneWidget);

      final host = tester.state(find.byType(LogsView)) as DockHost;
      host.startLayoutEditing();
      await settleFrames(tester);
      expect(search, findsNothing);

      host.revertLayout();
      await settleFrames(tester);
      expect(search, findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('dims the search hint', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);

      // At full strength the hint reads as a search already typed.
      final hint = tester.widget<Text>(find.text('Search callsign or name'));
      expect(hint.style?.color?.a, closeTo(0.38, 0.01));
      await _unmount(tester);
    });

    testWidgets('searches once typing pauses, or at once on Enter or clear', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);
      final field = find.byType(TextField);

      // Every search refilters and re-sorts the whole log; one per keystroke
      // stalls typing on a large one. Each keystroke restarts the wait.
      await tester.enterText(field, 'W');
      await tester.pump(const Duration(milliseconds: 500));
      await tester.enterText(field, 'W1');
      await tester.pump(const Duration(milliseconds: 500));
      expect(_row('K2AA'), findsOneWidget, reason: 'still typing: 500 ms since the last keystroke');
      await tester.pump(const Duration(milliseconds: 200));
      expect(_row('K2AA'), findsNothing);
      expect(_row('W1AW'), findsOneWidget);

      await tester.tap(find.byIcon(MdiIcons.close));
      await tester.pump();
      expect(_row('K2AA'), findsOneWidget, reason: 'clearing is not typing');

      await tester.enterText(field, 'N3');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      expect(_row('K2AA'), findsNothing, reason: 'Enter does not wait');
      expect(_row('N3BB'), findsOneWidget);
      await _unmount(tester);
    });
  });

  group('the editor', () {
    // The panel edits a logged QSO, as the logging area does when a row is
    // opened there, and has to read as the same act: the area's editing
    // ground, not a role that is the same blue in the built-in theme.
    testWidgets('paints from the logging area\'s editing colors: ground, rule, buttons and ink', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      const ground = Color(0xFF7A1FA2), accent = Color(0xFF1FA27A), onAccent = Color(0xFFA27A1F), ink = Color(0xFF1F7AA2);
      await _pumpLogs(
        tester,
        h,
        theme: haloThemeWith({
          'logging.edit.background': ground.toARGB32(),
          'logging.edit.accent': accent.toARGB32(),
          'logging.edit.onAccent': onAccent.toARGB32(),
          'logging.edit.text': ink.toARGB32(),
        }),
      );
      expect(find.byWidgetPredicate((w) => w is Material && w.color == ground), findsNothing);

      await _tapRow(tester, 'W1AW');
      final panel = find.ancestor(of: _field('Name'), matching: find.byWidgetPredicate((w) => w is Material && w.color == ground));
      expect(panel, findsOneWidget);
      bool ruled(Widget w) {
        final decoration = w is DecoratedBox ? w.decoration : null;
        final border = decoration is BoxDecoration ? decoration.border : null;
        return border is Border && border.bottom.color == accent;
      }

      expect(find.descendant(of: panel, matching: find.byWidgetPredicate(ruled)), findsOneWidget);
      final save = tester.widget<FilledButton>(find.ancestor(of: find.byIcon(MdiIcons.contentSave), matching: find.byType(FilledButton)));
      expect(save.style!.backgroundColor!.resolve({}), accent);
      expect(save.style!.foregroundColor!.resolve({}), onAccent);
      expect(
        find.descendant(of: panel, matching: find.byWidgetPredicate((w) => w is IconButton && w.color == accent)),
        findsOneWidget,
        reason: 'the delete button',
      );
      final open = tester.widget<ButtonStyleButton>(
        find.ancestor(of: find.byIcon(MdiIcons.openInNew), matching: find.byWidgetPredicate((w) => w is OutlinedButton)),
      );
      expect(open.style!.foregroundColor!.resolve({}), ink);
      await _unmount(tester);
    });

    testWidgets('asks before another row takes it, and does what the answer says', (tester) async {
      final h = await _harness();
      final (_, qsos) = await _seed(h.services);
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'W1AW');
      await tester.enterText(_field('Name'), 'Hiram');
      await _tapRow(tester, 'K2AA');
      expect(find.text('Unsaved changes'), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await settleFrames(tester, frames: 4);
      expect(_editing(tester), 'W1AW', reason: 'Cancel stays on the edit');
      expect(tester.widget<TextField>(_field('Name')).controller!.text, 'Hiram');

      await _tapRow(tester, 'K2AA');
      await tester.tap(find.text('Discard'));
      await settleFrames(tester, frames: 6);
      expect(_editing(tester), 'K2AA');
      expect((await _stored(tester, h.services, qsos['W1AW']!)).theirName, isNull, reason: 'Discard writes nothing');

      await tester.enterText(_field('Name'), 'Bob');
      await _tapRow(tester, 'N3BB');
      await tester.tap(find.text('Save'));
      await settleFrames(tester, frames: 6);
      expect(_editing(tester), 'N3BB');
      expect((await _stored(tester, h.services, qsos['K2AA']!)).theirName, 'Bob');
      await _unmount(tester);
    });

    testWidgets('keeps an open edit when the log narrows the filter on its own', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      final other = await h.services.operations.create(stationCall: 'W2XYZ');
      final lone = await _log(h.services, other, 'VE3CC', _utc(22, 8));
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'W1AW');
      await tester.enterText(_field('Name'), 'Hiram');
      // The other station's last QSO goes — from another device, say — and
      // All becomes K1ABC alone. Nothing the operator did asked the editor
      // to close.
      // In this zone and pumped, never under `runAsync`: the table's drift
      // streams were opened here, so their re-queries after the commit wait
      // on these pumps, and a delete that reads again once committed (the
      // operation lifecycle following the log) queues behind them — under
      // `runAsync`, which holds the pumps back, that never finishes.
      final deleting = h.services.qsos.softDelete(lone);
      await settleFrames(tester, frames: 6);
      await deleting;

      expect(find.text('Unsaved changes'), findsNothing);
      expect(_editing(tester), 'W1AW');
      expect(tester.widget<TextField>(_field('Name')).controller!.text, 'Hiram');
      await _unmount(tester);
    });

    testWidgets('an ADIF drop settles the edit before it starts', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'W1AW');
      await tester.enterText(_field('Name'), 'Hiram');
      // The import takes the table — and the editor in it — down while it
      // writes, so it asks first like everything else that would close it.
      unawaited(_logsDrop(tester)(XFile.fromData(Uint8List.fromList(utf8.encode('<eoh>')), name: 'log.adi', path: 'log.adi')));
      await settleFrames(tester, frames: 4);
      expect(find.text('Unsaved changes'), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await settleFrames(tester, frames: 4);
      expect(find.text('Reading ADIF file…'), findsNothing, reason: 'Cancel is no import at all');
      expect(tester.widget<TextField>(_field('Name')).controller!.text, 'Hiram');
      await _unmount(tester);
    });

    testWidgets('outlives a search that matches nothing', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'W1AW');
      await tester.enterText(_field('Name'), 'Hiram');
      // The search hides the selected row with the rest; with the table's
      // empty state standing in for the whole pane, the editor would go too.
      await tester.enterText(find.widgetWithText(TextField, 'Search callsign or name'), 'ZZ9');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await settleFrames(tester, frames: 4);
      expect(find.text('No QSOs match your search'), findsOneWidget);
      expect(tester.widget<TextField>(_field('Name')).controller!.text, 'Hiram');
      await _unmount(tester);
    });

    testWidgets('an ADIF drop closes the editor it settled, saved or discarded', (tester) async {
      final h = await _harness();
      final (_, qsos) = await _seed(h.services);
      await _pumpLogs(tester, h);
      Future<void> drop() async {
        unawaited(_logsDrop(tester)(XFile.fromData(Uint8List.fromList(utf8.encode('<eoh>')), name: 'log.adi', path: 'log.adi')));
        await settleFrames(tester, frames: 4);
      }

      Future<void> finishImport() async {
        // Nothing in the file: the import stops at its summary.
        for (var i = 0; i < 20 && find.text('Done').evaluate().isEmpty; i++) {
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
          await tester.pump(const Duration(milliseconds: 100));
        }
        await tester.tap(find.text('Done'));
        await settleFrames(tester, frames: 4);
      }

      // Left open after Discard, the discarded text stays on screen — and
      // the next Enter writes it after all.
      await _tapRow(tester, 'W1AW');
      await tester.enterText(_field('Name'), 'Hiram');
      await drop();
      await tester.tap(find.text('Discard'));
      await finishImport();
      expect(_editing(tester), isNull);
      expect((await _stored(tester, h.services, qsos['W1AW']!)).theirName, isNull);

      // Left open after Save, the saved edit still reads as unsaved.
      await _tapRow(tester, 'K2AA');
      await tester.enterText(_field('Name'), 'Bob');
      await drop();
      await tester.tap(find.text('Save'));
      await finishImport();
      expect(_editing(tester), isNull);
      expect((await _stored(tester, h.services, qsos['K2AA']!)).theirName, 'Bob');
      await _unmount(tester);
    });

    testWidgets('a second drop while the first settles the editor is turned away as busy', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);
      final onFile = _logsDrop(tester);
      XFile file() => XFile.fromData(Uint8List.fromList(utf8.encode('<eoh>')), name: 'log.adi', path: 'log.adi');

      await _tapRow(tester, 'W1AW');
      await tester.enterText(_field('Name'), 'Hiram');
      unawaited(onFile(file()));
      await settleFrames(tester, frames: 2);
      // The first import is waiting on the editor. Claimed only after that
      // wait, the busy flag would let this one through to race it.
      unawaited(onFile(file()));
      await settleFrames(tester, frames: 2);
      expect(find.text('An import is already running. Wait for it to finish before starting another.'), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('a dropped file with no station call asks for one, and the import carries on', (tester) async {
      // Every contact carries a station call (docs/design/imports.md §6); one
      // without would match any contact, by anyone. The question comes up
      // over the progress dialog, which has to survive it.
      //
      // The busy test before this one leaves its import holding the flag.
      adifImportInFlight = false;
      final h = await _harness();
      await h.settings.setExperimentEnabled(kImportVaultExperiment, true);
      await _seed(h.services);
      await _pumpLogs(tester, h);
      const row = '<CALL:4>W9ZZ<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<EOR>';
      unawaited(_logsDrop(tester)(XFile.fromData(Uint8List.fromList(utf8.encode('<eoh>$row')), name: 'log.adi', path: 'log.adi')));
      Future<void> until(String text) async {
        for (var i = 0; i < 40 && find.text(text).evaluate().isEmpty; i++) {
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
          await tester.pump(const Duration(milliseconds: 100));
        }
      }

      await until(t.adifImport.stationCallConfirm);
      await tester.enterText(find.widgetWithText(TextField, t.adifImport.stationCallLabel), 'KI2D');
      await tester.tap(find.text(t.adifImport.stationCallConfirm));
      await until(t.adifImport.confirm);
      // The summary names the call the rows will carry, not the file's none.
      expect(find.text(t.home.logs.import.fileCallsigns(count: 1, calls: 'KI2D')), findsOneWidget);
      await tester.tap(find.text(t.adifImport.confirm));
      await settleFrames(tester, frames: 6);
      for (var i = 0; i < 20; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump(const Duration(milliseconds: 100));
      }

      final stored = await tester.runAsync(() => h.services.qsos.historyForCall('W9ZZ'));
      expect([for (final qso in stored!) qso.ourCall], ['KI2D']);
      expect(h.settings.prefs.getString(unfinishedImportKey), isNull, reason: 'a mark left behind tells the next start the import was cut short');
      // Past the status bar's "imported" message, which dismisses on a timer.
      await tester.pump(const Duration(seconds: 6));
      await _unmount(tester);
    });

    testWidgets('a file whose rows make fewer contacts says how many are unique', (tester) async {
      // Two rows of one contact import as one: counted only as rows, the
      // summary's "will be imported" falls short of the file's total with
      // nothing to say where the rest went.
      adifImportInFlight = false;
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);
      String row(String time) => '<CALL:4>W9ZZ<STATION_CALLSIGN:4>KI2D<QSO_DATE:8>20260901<TIME_ON:4>$time<BAND:3>20m<MODE:2>CW<EOR>\n';
      final file = '<eoh>\n${row('1200')}${row('1202')}${row('1400')}';
      unawaited(_logsDrop(tester)(XFile.fromData(Uint8List.fromList(utf8.encode(file)), name: 'log.adi', path: 'log.adi')));
      for (var i = 0; i < 40 && find.text(t.adifImport.confirm).evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump(const Duration(milliseconds: 100));
      }

      expect(find.text(t.adifImport.totalInFileUnique(count: 2, total: '3', unique: '2')), findsOneWidget);
      // One day reads as a date, not a range from a day to itself.
      expect(find.text(t.home.logs.import.date(date: '2026-09-01')), findsOneWidget);
      expect(find.text(t.adifImport.willImport(count: 2, formatted: '2')), findsOneWidget);
      await tester.tap(find.text(t.common.cancel));
      await settleFrames(tester, frames: 6);
      await _unmount(tester);
    });

    testWidgets('a file that merges into logged contacts says so, and shows on request what it replaces', (tester) async {
      // A merge here overwrites the log's values with the file's: without the
      // count and the list, the summary reads "1 will be imported" over a
      // write that replaces a contact the operator already has.
      adifImportInFlight = false;
      final h = await _harness();
      await h.settings.setExperimentEnabled(kImportVaultExperiment, true);
      final (operation, _) = await _seed(h.services);
      await _log(h.services, operation, 'W9ZZ', DateTime.utc(2026, 9, 1, 12).millisecondsSinceEpoch, theirExtra: {'name': 'Hiram'});
      await _pumpLogs(tester, h);
      final file = '<eoh>\n<CALL:4>W9ZZ<STATION_CALLSIGN:5>K1ABC<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<NAME:5>Hyrum<EOR>\n';
      unawaited(_logsDrop(tester)(XFile.fromData(Uint8List.fromList(utf8.encode(file)), name: 'log.adi', path: 'log.adi')));
      for (var i = 0; i < 40 && find.text(t.adifImport.confirm).evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump(const Duration(milliseconds: 100));
      }

      expect(find.text(t.adifImport.merging(count: 1, formatted: '1')), findsOneWidget);
      await tester.tap(find.text(t.adifImport.showChanges));
      await tester.pump();
      expect(find.text(t.adifImport.replacedValue(field: 'their.name', was: 'Hiram', now: 'Hyrum')), findsOneWidget);
      await tester.tap(find.text(t.common.cancel));
      await settleFrames(tester, frames: 6);
      await _unmount(tester);
    });

    testWidgets('rows of one contact the operator deleted count as one, though none is imported', (tester) async {
      // Skipped rows name no contact the import makes: counted only over
      // those it makes, each would read as a contact of its own.
      adifImportInFlight = false;
      final h = await _harness();
      await h.settings.setExperimentEnabled(kImportVaultExperiment, true);
      final (operation, _) = await _seed(h.services);
      await h.services.qsos.softDelete(await _log(h.services, operation, 'W9ZZ', DateTime.utc(2026, 9, 1, 12).millisecondsSinceEpoch));
      await _pumpLogs(tester, h);
      String row(String time) => '<CALL:4>W9ZZ<STATION_CALLSIGN:5>K1ABC<QSO_DATE:8>20260901<TIME_ON:4>$time<BAND:3>20m<MODE:2>CW<EOR>\n';
      final file = '<eoh>\n${row('1200')}${row('1202')}${row('1400')}';
      unawaited(_logsDrop(tester)(XFile.fromData(Uint8List.fromList(utf8.encode(file)), name: 'log.adi', path: 'log.adi')));
      for (var i = 0; i < 40 && find.text(t.adifImport.confirm).evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump(const Duration(milliseconds: 100));
      }

      expect(find.text(t.adifImport.deletedSkipped(count: 2, formatted: '2')), findsOneWidget);
      expect(find.text(t.adifImport.totalInFileUnique(count: 2, total: '3', unique: '2')), findsOneWidget);
      await tester.tap(find.text(t.common.cancel));
      await settleFrames(tester, frames: 6);
      await _unmount(tester);
    });

    testWidgets("a later file's second park joins the one park a contact holds", (tester) async {
      // A drop merges every row it matches. Without the types the activities
      // stack, the merge keeps one park of each type, and the file's second
      // park is lost. A contact already holding two parks keeps both either
      // way, so this one holds a single park when the second file arrives.
      adifImportInFlight = false;
      var fileParks = ['US-1234'];
      final h = await _harness(
        stubs: {
          'activity:*:loggingControls': [
            {
              'key': 'pota',
              'ok': true,
              'value': [
                {
                  'key': 'pota/hunter',
                  'label': 'POTA',
                  'allowsMultiple': true,
                  'input': {'kind': 'refList', 'refType': 'pota'},
                },
              ],
            },
          ],
          'adifImport:*:refsForRecords': (Object? args) => [
            {
              'key': 'pota',
              'ok': true,
              'value': [
                for (final _ in (args as Map)['records'] as List)
                  {
                    'refs': [
                      for (final park in fileParks) {'type': 'pota', 'ref': park},
                    ],
                  },
              ],
            },
          ],
        },
      );
      await h.settings.setExperimentEnabled(kImportVaultExperiment, true);
      await _seed(h.services);
      await _pumpLogs(tester, h);
      String row(String parks) =>
          '<CALL:4>W9ZZ<STATION_CALLSIGN:5>K1ABC<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<POTA_REF:${parks.length}>$parks<EOR>';
      Future<void> drop(String parks) async {
        unawaited(_logsDrop(tester)(XFile.fromData(Uint8List.fromList(utf8.encode('<eoh>${row(parks)}')), name: 'p2p.adi', path: 'p2p.adi')));
        for (var i = 0; i < 40 && find.text(t.adifImport.confirm).evaluate().isEmpty; i++) {
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
          await tester.pump(const Duration(milliseconds: 100));
        }
        expect(find.text(t.adifImport.confirm), findsOneWidget, reason: 'each file brings a park the contact lacks');
        await tester.tap(find.text(t.adifImport.confirm));
        for (var i = 0; i < 20 && find.byType(Dialog).evaluate().isNotEmpty; i++) {
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
          await tester.pump(const Duration(milliseconds: 100));
        }
        adifImportInFlight = false;
      }

      Future<List<String>> parks() async => [
        for (final ref in ((await tester.runAsync(() => h.services.qsos.historyForCall('W9ZZ')))!.single.data['refs'] as List).cast<Map>())
          ref['ref'] as String,
      ];

      await drop('US-1234');
      expect(await parks(), ['US-1234']);

      fileParks = ['US-1234', 'US-5678'];
      await drop('US-1234,US-5678');
      expect((await parks())..sort(), ['US-1234', 'US-5678']);
      await tester.pump(const Duration(seconds: 6));
      await _unmount(tester);
    });

    testWidgets("a QRZ row whose time changed finds its contact by QRZ's log id", (tester) async {
      // An hour apart, the matcher takes the corrected row for another
      // contact; only the id QRZ writes in both exports finds the one the
      // first import made. Imported, the contact also reads as already in
      // that logbook, or the next push would send every one again.
      adifImportInFlight = false;
      final h = await _harness();
      await h.settings.setExperimentEnabled(kImportVaultExperiment, true);
      await _seed(h.services);
      await _pumpLogs(tester, h);
      Future<void> drop(String time) async {
        final row = '<CALL:4>W9ZZ<STATION_CALLSIGN:4>KI2D<QSO_DATE:8>20260901<TIME_ON:4>$time<BAND:3>20m<MODE:2>CW<APP_QRZLOG_LOGID:9>629033963<EOR>';
        unawaited(_logsDrop(tester)(XFile.fromData(Uint8List.fromList(utf8.encode('<eoh>$row')), name: 'qrz.adi', path: 'qrz.adi')));
        for (var i = 0; i < 40 && find.text(t.adifImport.confirm).evaluate().isEmpty; i++) {
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
          await tester.pump(const Duration(milliseconds: 100));
        }
        await tester.tap(find.text(t.adifImport.confirm));
        for (var i = 0; i < 20 && find.byType(Dialog).evaluate().isNotEmpty; i++) {
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
          await tester.pump(const Duration(milliseconds: 100));
        }
        adifImportInFlight = false;
      }

      await drop('1200');
      var stored = (await tester.runAsync(() => h.services.qsos.historyForCall('W9ZZ')))!;
      expect(transferRecordOf(stored.single.data, 'qrz:ki2d')?['id'], '629033963');
      expect(transferIsBehind(stored.single.data, 'qrz:ki2d'), isFalse);

      await drop('1300');
      stored = (await tester.runAsync(() => h.services.qsos.historyForCall('W9ZZ')))!;
      expect(stored, hasLength(1), reason: 'the corrected row is the same contact');
      expect(qsoStartMillis(stored.single.data), DateTime.utc(2026, 9, 1, 13).millisecondsSinceEpoch);
      await tester.pump(const Duration(seconds: 6));
      await _unmount(tester);
    });

    testWidgets('a file with no station call says so in the summary', (tester) async {
      // Without the import vault nothing asks for the call, so the summary
      // is where the operator learns the rows carry none; an empty
      // "Callsigns: " line reads as a rendering fault.
      adifImportInFlight = false;
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);
      const row = '<CALL:4>W9ZZ<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<EOR>';
      unawaited(_logsDrop(tester)(XFile.fromData(Uint8List.fromList(utf8.encode('<eoh>$row')), name: 'log.adi', path: 'log.adi')));
      for (var i = 0; i < 40 && find.text(t.adifImport.confirm).evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump(const Duration(milliseconds: 100));
      }

      expect(find.text(t.home.logs.import.noStationCall), findsOneWidget);
      expect(find.text(t.home.logs.import.fileCallsigns(count: 0, calls: '')), findsNothing);
      await tester.tap(find.text(t.common.cancel));
      await settleFrames(tester, frames: 6);
      await _unmount(tester);
    });

    testWidgets('an ADIF drop runs in one dialog that shows every step from the start', (tester) async {
      // The operator sees how much of the import is left, and each step's
      // own bar: one bar shared by every step sits full from the step before
      // while the next one works, looking stuck.
      adifImportInFlight = false;
      final h = await _harness();
      await h.settings.setExperimentEnabled(kImportVaultExperiment, true);
      await _seed(h.services);
      await _pumpLogs(tester, h);
      const row = '<CALL:4>W9ZZ<STATION_CALLSIGN:4>KI2D<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<EOR>';
      unawaited(_logsDrop(tester)(XFile.fromData(Uint8List.fromList(utf8.encode('<eoh>$row')), name: 'log.adi', path: 'log.adi')));
      for (var i = 0; i < 40 && find.text(t.adifImport.confirm).evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump(const Duration(milliseconds: 100));
      }

      final importT = t.home.logs.import;
      final steps = [importT.readingTitle, importT.parsingTitle, importT.comparingTitle, importT.checkingTitle, importT.importingTitle];
      final dialog = find.byType(Dialog);
      expect(dialog, findsOneWidget);
      for (final step in steps) {
        expect(
          find.descendant(of: dialog, matching: find.text(step)),
          findsOneWidget,
          reason: step,
        );
      }
      double opacityOf(String step) => tester.widget<Opacity>(find.ancestor(of: find.text(step), matching: find.byType(Opacity)).first).opacity;
      expect([for (final step in steps) opacityOf(step)], [1, 1, 1, 1, lessThan(1)], reason: 'only the steps that ran are lit');
      expect(find.descendant(of: dialog, matching: find.byIcon(MdiIcons.check)), findsNWidgets(4));
      final db = h.services.imports.db;
      expect(await tester.runAsync(() => db.select(db.importFiles).get()), isEmpty, reason: 'nothing is kept before the operator decides');

      await tester.tap(find.text(t.adifImport.confirm));
      for (var i = 0; i < 20 && dialog.evaluate().isNotEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(dialog, findsNothing, reason: 'the dialog closes once the contacts are written');
      final stored = await tester.runAsync(() => h.services.qsos.historyForCall('W9ZZ'));
      expect(stored, hasLength(1));
      final kept = (await tester.runAsync(() => db.select(db.importFiles).getSingle()))!;
      final contact = (await tester.runAsync(() => h.services.qsos.byUuids([stored!.single.uuid])))!.single;
      expect(qsoHistoryOf(contact.data).single['importFile'], kept.uuid, reason: "the contact's link to the file that brought it");
      // Past the status bar's "imported" message, which dismisses on a timer.
      await tester.pump(const Duration(seconds: 6));
      await _unmount(tester);
    });

    // Matched across the account, a file merges into its contacts wherever
    // they are. Into a shared operation this device edits, that is the file
    // import the operation itself refuses (shared-operations.md §6.2); into
    // one it manages, the merge goes in naming no file, the file's row being
    // this account's alone (§6.3).
    for (final level in ['edit', 'manage']) {
      testWidgets(
        level == 'edit' ? 'a file merges nothing into a shared operation it edits' : 'a file merges into a shared operation it manages, naming no file there',
        (tester) async {
          adifImportInFlight = false;
          final h = await _harness();
          await h.settings.setExperimentEnabled(kImportVaultExperiment, true);
          late Qso shared;
          await tester.runAsync(() async {
            h.services.db.recordMaker = () => (deviceTag: 'a' * 32, accountTag: 'b' * 32);
            final operation = await h.services.operations.create(stationCall: 'KI2D');
            await h.services.db
                .into(h.services.db.sharedOperations)
                .insert(
                  SharedOperationsCompanion.insert(
                    uuid: operation.uuid,
                    role: 'member',
                    state: 'shared',
                    learnedFrom: 'lofi',
                    level: Value(level),
                    status: const Value('active'),
                  ),
                );
            shared = await _log(h.services, operation, 'W9ZZ', _utc(1, 12));
          });
          await _pumpLogs(tester, h);
          const row = '<CALL:4>W9ZZ<STATION_CALLSIGN:4>KI2D<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<RST_SENT:3>599<EOR>';
          final file = XFile.fromData(Uint8List.fromList(utf8.encode('<eoh>$row')), name: 'log.adi', path: 'log.adi');
          unawaited(_logsDrop(tester)(file));
          for (var i = 0; i < 40 && find.byType(Dialog).evaluate().isEmpty; i++) {
            await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
            await tester.pump(const Duration(milliseconds: 100));
          }
          await settleFrames(tester, frames: 10);

          if (level == 'edit') {
            expect(find.text(t.adifImport.alreadyLogged(count: 1, formatted: '1')), findsOneWidget);
            expect(find.text(t.adifImport.confirm), findsNothing, reason: 'the RST it would bring is not merged into ${shared.uuid}');
            await tester.tap(find.text(t.common.done).last);
          } else {
            await tester.tap(find.text(t.adifImport.confirm));
            for (var i = 0; i < 20 && find.byType(Dialog).evaluate().isNotEmpty; i++) {
              await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
              await tester.pump(const Duration(milliseconds: 100));
            }
            final merged = (await tester.runAsync(() => h.services.qsos.byUuids([shared.uuid])))!.single;
            final entry = qsoHistoryOf(merged.data).last;
            expect(entry['source'], 'import:adif');
            expect(entry['importFile'], isNull);
            // Past the status bar's "imported" message, which dismisses on a timer.
            await tester.pump(const Duration(seconds: 6));
          }
          await settleFrames(tester, frames: 6);
          await _unmount(tester);
        },
      );
    }

    // A club station linked to its own account at log logs and edits
    // contacts; a whole log file dropped across the account is running the
    // log (imports.md §3), and asked first, nothing is read or planned.
    testWidgets('a device at log on its own account is refused a dropped file', (tester) async {
      adifImportInFlight = false;
      final h = await _harness();
      await tester.runAsync(() async {
        h.services.db.recordMaker = () => (deviceTag: 'a' * 32, accountTag: 'b' * 32);
        await h.settings.setSyncState({
          'accountData': {
            'current_permission': {'level': 'log', 'status': 'active'},
          },
        });
      });
      await _pumpLogs(tester, h);
      // Unreadable: read first, the import would say the read failed.
      unawaited(_logsDrop(tester)(_UnreadableAdif()));
      for (var i = 0; i < 40 && find.byType(Dialog).evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump(const Duration(milliseconds: 100));
      }
      await settleFrames(tester, frames: 10);

      expect(find.text(t.adifImport.needsAccountManage), findsOneWidget);
      expect(find.text(t.adifImport.confirm), findsNothing);
      await tester.tap(find.text(t.common.done).last);
      await settleFrames(tester, frames: 6);

      // Offered, the pane's Import ADIF would pick a file only to refuse it.
      await tester.tap(find.byIcon(MdiIcons.import).first);
      await settleFrames(tester, frames: 10);
      expect(tester.widget<ListTile>(find.widgetWithText(ListTile, t.home.logs.imports.adif)).enabled, isFalse);
      await _unmount(tester);
    });

    // The account data can be refreshed while the summary is open; the
    // write would take what the summary planned.
    testWidgets('a device lowered to log on its own account while the summary is open imports nothing', (tester) async {
      adifImportInFlight = false;
      final h = await _harness();
      Future<void> setLevel(String level) => h.settings.setSyncState({
        'accountData': {
          'current_permission': {'level': level, 'status': 'active'},
        },
      });
      await tester.runAsync(() async {
        h.services.db.recordMaker = () => (deviceTag: 'a' * 32, accountTag: 'b' * 32);
        await setLevel('manage');
      });
      await _pumpLogs(tester, h);
      const row = '<CALL:4>W9ZZ<STATION_CALLSIGN:4>KI2D<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<EOR>';
      unawaited(_logsDrop(tester)(XFile.fromData(Uint8List.fromList(utf8.encode('<eoh>$row')), name: 'log.adi', path: 'log.adi')));
      for (var i = 0; i < 40 && find.text(t.adifImport.confirm).evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.runAsync(() => setLevel('log'));
      await tester.tap(find.text(t.adifImport.confirm));
      for (var i = 0; i < 20 && find.text(t.adifImport.needsAccountManage).evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump(const Duration(milliseconds: 100));
      }

      expect(find.text(t.adifImport.needsAccountManage), findsOneWidget);
      expect(await tester.runAsync(() => h.services.qsos.historyForCall('W9ZZ')), isEmpty);
      await settleFrames(tester, frames: 6);
      await _unmount(tester);
    });

    testWidgets('without the vault, the dialog has no comparing step, and keeps nothing', (tester) async {
      // Gated (EXP VAULT): a step that never runs would sit greyed out.
      adifImportInFlight = false;
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);
      // No station call: the question that asks for one is the vault's too.
      const row = '<CALL:4>W9ZZ<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<EOR>';
      unawaited(_logsDrop(tester)(XFile.fromData(Uint8List.fromList(utf8.encode('<eoh>$row')), name: 'log.adi', path: 'log.adi')));
      for (var i = 0; i < 40 && find.text(t.adifImport.confirm).evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump(const Duration(milliseconds: 100));
      }

      final importT = t.home.logs.import;
      final dialog = find.byType(Dialog);
      for (final step in [importT.readingTitle, importT.parsingTitle, importT.checkingTitle, importT.importingTitle]) {
        expect(
          find.descendant(of: dialog, matching: find.text(step)),
          findsOneWidget,
          reason: step,
        );
      }
      expect(find.descendant(of: dialog, matching: find.text(importT.comparingTitle)), findsNothing);
      expect(find.text(t.adifImport.stationCallConfirm), findsNothing);

      await tester.tap(find.text(t.adifImport.confirm));
      for (var i = 0; i < 20 && dialog.evaluate().isNotEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(dialog, findsNothing);
      expect(await tester.runAsync(() => h.services.qsos.historyForCall('W9ZZ')), hasLength(1));
      final db = h.services.imports.db;
      expect(await tester.runAsync(() => db.select(db.importFiles).get()), isEmpty);
      // Past the status bar's "imported" message, which dismisses on a timer.
      await tester.pump(const Duration(seconds: 6));
      await _unmount(tester);
    });

    testWidgets('cancelling the station-call question takes the progress dialog down with it', (tester) async {
      // The question sits over the progress dialog, which cannot be dismissed
      // by hand: left up, it would block the view for good.
      adifImportInFlight = false;
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);
      const row = '<CALL:4>W9ZZ<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<EOR>';
      unawaited(_logsDrop(tester)(XFile.fromData(Uint8List.fromList(utf8.encode('<eoh>$row')), name: 'log.adi', path: 'log.adi')));
      for (var i = 0; i < 40 && find.text(t.adifImport.stationCallConfirm).evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.tap(find.text(t.common.cancel));
      await settleFrames(tester, frames: 6);

      expect(find.byType(Dialog), findsNothing);
      expect(adifImportInFlight, isFalse);
      await _unmount(tester);
    });

    testWidgets('↓ onto a row that goes while the dialog is up closes the editor instead', (tester) async {
      final h = await _harness();
      final (_, qsos) = await _seed(h.services);
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'N3BB');
      await tester.enterText(_field('Name'), 'Bob');
      _listFocus(tester).requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await settleFrames(tester, frames: 2);
      expect(find.text('Unsaved changes'), findsOneWidget);
      // K2AA, the row ↓ was headed for, is deleted from elsewhere meanwhile.
      // Pumped in this zone, not under `runAsync` — see the narrowing test above.
      final deleting = h.services.qsos.softDelete(qsos['K2AA']!);
      await settleFrames(tester, frames: 2);
      await deleting;
      await tester.tap(find.text('Save'));
      await settleFrames(tester, frames: 6);

      // Selected anyway, the vanished row would open no editor and anchor
      // the keyboard on nothing: Enter would reach no row at all.
      expect(_editing(tester), isNull);
      expect((await _stored(tester, h.services, qsos['N3BB']!)).theirName, 'Bob');
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settleFrames(tester, frames: 4);
      expect(_editing(tester), 'N3BB', reason: 'the keyboard is still on the row it left');
      await _unmount(tester);
    });

    testWidgets('one "Unsaved changes" dialog however many keys land before it has focus', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'N3BB');
      await tester.enterText(_field('Name'), 'Bob');
      _listFocus(tester).requestFocus();
      await tester.pump();
      // Two presses in one frame: a held key, or a quick double tap.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await settleFrames(tester, frames: 2);
      expect(find.text('Unsaved changes'), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('names a staged delete for what it is, and Discard keeps the QSO', (tester) async {
      final h = await _harness();
      final (_, qsos) = await _seed(h.services);
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'W1AW');
      await tester.tap(find.byIcon(MdiIcons.trashCanOutline));
      await tester.pump();
      await _tapRow(tester, 'K2AA');
      // "Unsaved changes" with a Save that deletes would have the operator
      // delete the QSO while meaning to keep their work.
      expect(find.text('This QSO is marked for deletion.'), findsOneWidget);
      expect(find.widgetWithText(FilledButton, 'Delete'), findsOneWidget);

      await tester.tap(find.text('Discard'));
      await settleFrames(tester, frames: 6);
      expect(_editing(tester), 'K2AA');
      expect((await _stored(tester, h.services, qsos['W1AW']!)).deleted, isFalse);
      await _unmount(tester);
    });

    testWidgets('Enter on a button in the editor is the button, not a save', (tester) async {
      final h = await _harness();
      final (_, qsos) = await _seed(h.services);
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'W1AW');
      await tester.enterText(_field('Name'), 'Hiram');
      Focus.of(tester.element(find.byIcon(MdiIcons.trashCanOutline))).requestFocus();
      await tester.pump();

      // On the delete button Enter stages the delete…
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(find.byIcon(MdiIcons.undo), findsOneWidget);
      expect(_editing(tester), 'W1AW', reason: 'not saved and closed');

      // …and on the Undo it becomes, Enter undoes it. Taken as a save, it
      // would have committed the very delete being undone.
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settleFrames(tester, frames: 3);
      expect(find.byIcon(MdiIcons.trashCanOutline), findsOneWidget);
      expect((await _stored(tester, h.services, qsos['W1AW']!)).deleted, isFalse);
      await _unmount(tester);
    });

    testWidgets('a grid that names no square refuses the save, says why, and stops saying it once edited', (tester) async {
      // Stored, "FN3" would name no square, and the pair written with it
      // would erase the coordinate. Quietly dropped, Enter would close the
      // editor as if it had taken what was typed.
      final h = await _harness();
      final operation = await h.services.operations.create(stationCall: 'K1ABC');
      final qso = await _log(h.services, operation, 'W1AW', _utc(20, 10), theirExtra: {'grid': 'FN31pr', 'lat': 41.71, 'lon': -72.73});
      await _pumpLogs(tester, h);
      const error = 'Needs 4, 6, 8 or 10 characters, like FN31pr';

      await _tapRow(tester, 'W1AW');
      await tester.enterText(_field('Grid'), 'FN3');
      await tester.enterText(_field('Our grid'), 'FN20z');
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settleFrames(tester, frames: 6);

      // Flagged by a red outline; the reason is said once, above the fields —
      // under a field this narrow it would be cut to "Needs 4, 6…".
      bool flagged(String label) => tester.widget<TextField>(_field(label)).decoration!.enabledBorder != null;
      expect(_editing(tester), 'W1AW', reason: 'the editor stays open on what was typed');
      expect(find.text(error), findsOneWidget);
      expect((flagged('Grid'), flagged('Our grid')), (true, true));
      final their = (await _stored(tester, h.services, qso)).data['their'] as Map;
      expect(their['grid'], 'FN31pr');
      expect((their['lat'], their['lon']), (41.71, -72.73));

      await tester.enterText(_field('Grid'), 'FN31');
      await tester.pump();
      expect((flagged('Grid'), flagged('Our grid')), (false, true), reason: 'the field being fixed stops; the other still needs fixing');
      expect(find.text(error), findsOneWidget);
      await tester.enterText(_field('Our grid'), '');
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settleFrames(tester, frames: 6);
      expect(_editing(tester), isNull);
      expect((await _stored(tester, h.services, qso)).theirGrid, 'FN31');
      await _unmount(tester);
    });

    testWidgets('a time typed without its colon is taken, and one that names no time refuses the save', (tester) async {
      // A paper log is typed as 0802; dropped in silence, the save would keep
      // the old time while the editor closed as if it had taken the new one.
      final h = await _harness();
      final operation = await h.services.operations.create(stationCall: 'K1ABC');
      final qso = await _log(h.services, operation, 'W1AW', _utc(20, 10));
      await _pumpLogs(tester, h);
      const error = 'Not a time: type it like 0802 or 08:02';

      await _tapRow(tester, 'W1AW');
      await tester.enterText(_field('Time (UTC)'), '082');
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settleFrames(tester, frames: 6);
      expect(_editing(tester), 'W1AW', reason: '082 is 0:82, not a guess at 08:02 or 08:20');
      expect(find.text(error), findsOneWidget);
      expect((await _stored(tester, h.services, qso)).startAtMillis, _utc(20, 10));

      await tester.enterText(_field('Time (UTC)'), '802');
      await tester.pump();
      expect(find.text(error), findsNothing);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settleFrames(tester, frames: 6);
      expect(_editing(tester), isNull);
      expect((await _stored(tester, h.services, qso)).startAtMillis, DateTime.utc(2026, 9, 20, 8, 2).millisecondsSinceEpoch);
      await _unmount(tester);
    });

    testWidgets('a date the calendar does not have refuses the save, and a save keeps the seconds', (tester) async {
      // Rolled over, 2026-02-30 saves as March 2; dropped, the save keeps the
      // old day while the editor closes as if the new one took. And the fields
      // show no seconds: a time rebuilt from them alone cuts the seconds off
      // a contact on every save, edited or not.
      final h = await _harness();
      final operation = await h.services.operations.create(stationCall: 'K1ABC');
      final at = DateTime.utc(2026, 9, 20, 10, 0, 37).millisecondsSinceEpoch;
      final qso = await _log(h.services, operation, 'W1AW', at);
      await _pumpLogs(tester, h);
      const error = 'Not a date: type it like 2026-12-12 or 20261212';

      await _tapRow(tester, 'W1AW');
      await tester.enterText(_field('Date'), '2026-02-30');
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settleFrames(tester, frames: 6);
      expect(_editing(tester), 'W1AW');
      expect(find.text(error), findsOneWidget);
      expect((await _stored(tester, h.services, qso)).startAtMillis, at);

      await tester.enterText(_field('Date'), '20260921');
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settleFrames(tester, frames: 6);
      expect(_editing(tester), isNull);
      expect((await _stored(tester, h.services, qso)).startAtMillis, DateTime.utc(2026, 9, 21, 10, 0, 37).millisecondsSinceEpoch);
      await _unmount(tester);
    });

    testWidgets('closes without asking when nothing was changed', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'W1AW');
      await _tapRow(tester, 'K2AA');
      // A prompt on every click through a log would teach the operator to
      // answer it without reading.
      expect(find.text('Unsaved changes'), findsNothing);
      expect(_editing(tester), 'K2AA');
      await _unmount(tester);
    });

    testWidgets('opens the operation the QSO belongs to from a button naming it', (tester) async {
      final h = await _harness();
      await _seed(h.services, userTitle: 'Hilltop');
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'W1AW');
      // The button that opens it, named by it: in a log spanning every
      // operation, an icon alone says nothing about where it leads.
      final button = find.ancestor(of: find.text('K1ABC Hilltop'), matching: find.byType(OutlinedButton));
      expect(button, findsOneWidget);
      expect(find.descendant(of: button, matching: find.byIcon(MdiIcons.openInNew)), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('a typed grid replaces the stored coordinate, and an untouched guess stays a guess', (tester) async {
      final h = await _harness();
      final operation = await h.services.operations.create(stationCall: 'K1ABC');
      final qso = await _log(
        h.services,
        operation,
        'W1AW',
        _utc(20, 10),
        theirExtra: {
          'lat': 41.71,
          'lon': -72.73,
          'guess': {'name': 'Hiram Percy Maxim', 'state': 'CT'},
        },
      );
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'W1AW');
      expect(tester.widget<TextField>(_field('Name')).controller!.text, 'Hiram Percy Maxim', reason: 'the guess is what the operator sees');
      await tester.enterText(_field('Grid'), 'FN20');
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settleFrames(tester, frames: 6);

      final their = (await _stored(tester, h.services, qso)).data['their'] as Map;
      final center = locationForStatedGrid('FN20')!;
      expect(their['grid'], 'FN20');
      // Left behind, the old pair would outrank the typed grid everywhere a
      // location is read (docs/design/locations.md).
      expect((their['lat'], their['lon']), (center.latitude, center.longitude));
      // Written back, the guess would become the operator's statement and
      // stop following the lookup.
      expect(their.containsKey('name'), isFalse);
      expect(their.containsKey('state'), isFalse);
      expect(_editing(tester), isNull, reason: 'Enter saves and closes');
      await _unmount(tester);
    });

    testWidgets("Our grid hints the operation's and, typed, gives the QSO a place of its own", (tester) async {
      final h = await _harness();
      final created = await h.services.operations.create(stationCall: 'K1ABC');
      final operation = Operation(uuid: created.uuid, data: {...created.data, 'grid': 'FN31pr'});
      await h.services.operations.saveData(operation);
      final qso = await _log(h.services, operation, 'W1AW', _utc(20, 10));
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'W1AW');
      await settleFrames(tester, frames: 6);
      final field = tester.widget<TextField>(_field('Our grid'));
      expect(field.controller!.text, isEmpty, reason: 'a QSO recording no place shows none, or saving would stamp one');
      expect(field.decoration!.hintText, 'FN31pr', reason: 'the place the QSO falls back to');

      await tester.enterText(_field('Our grid'), 'fn20aa');
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settleFrames(tester, frames: 6);

      final our = (await _stored(tester, h.services, qso)).data['our'] as Map;
      final center = locationForStatedGrid('FN20aa')!;
      expect(our['grid'], 'FN20aa');
      // Left behind, any old pair would outrank the typed grid
      // (docs/design/locations.md).
      expect((our['lat'], our['lon']), (center.latitude, center.longitude));
      await _unmount(tester);
    });

    testWidgets('Our grid emptied hands the QSO back to its operation, and untouched writes nothing', (tester) async {
      final h = await _harness();
      final operation = await h.services.operations.create(stationCall: 'K1ABC');
      final placed = await h.services.qsos.add(operation.uuid, {
        'our': {'call': 'K1ABC', 'grid': 'FN20aa', 'lat': 40.02, 'lon': -73.95},
        'their': {'call': 'W1AW'},
        'band': '20m',
        'mode': 'CW',
        'startAtMillis': _utc(20, 10),
      });
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'W1AW');
      // An edit elsewhere must not move the place: the field shows the
      // coordinate's square, and written back it would drop the coordinate.
      await tester.enterText(_field('Name'), 'Hiram');
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settleFrames(tester, frames: 6);
      expect((await _stored(tester, h.services, placed)).ourExactLocation, GridLocation(40.02, -73.95));

      await _tapRow(tester, 'W1AW');
      await tester.enterText(_field('Our grid'), '');
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settleFrames(tester, frames: 6);
      expect((await _stored(tester, h.services, placed)).ourLocation, isNull);
      await _unmount(tester);
    });

    // An incomplete call is never looked up, so nothing would ever replace the
    // guess left over from the call it was — and the list and every export
    // would go on naming W1AW's operator for `W1A?`.
    testWidgets('a call edited to an incomplete one drops the guess the old call carried', (tester) async {
      final h = await _harness();
      final operation = await h.services.operations.create(stationCall: 'K1ABC');
      final qso = await _log(
        h.services,
        operation,
        'W1AW',
        _utc(20, 10),
        theirExtra: {
          'guess': {'name': 'Hiram Percy Maxim', 'dxccCode': 291},
          'lookups': [
            {'source': 'qrz'},
          ],
        },
      );
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'W1AW');
      await tester.enterText(_field('Their call'), 'W1A?');
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settleFrames(tester, frames: 6);

      final stored = await _stored(tester, h.services, qso);
      expect(stored.theirCall, 'W1A?');
      expect((stored.data['their'] as Map)['guess'], isNull);
      expect((stored.data['their'] as Map)['lookups'], isNull);
      expect(stored.theirName, isNull);
      await _unmount(tester);
    });
  });

  group('the keyboard', () {
    testWidgets('↑/↓ step through the rows, Esc closes, and Enter goes into the editor and saves from it', (tester) async {
      final h = await _harness();
      final (_, qsos) = await _seed(h.services);
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'N3BB');
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await settleFrames(tester, frames: 4);
      expect(_editing(tester), 'K2AA');
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await settleFrames(tester, frames: 4);
      expect(_editing(tester), 'N3BB');

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await settleFrames(tester, frames: 6);
      expect(_editing(tester), isNull);
      // The keyboard keeps its place after the editor closes.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await settleFrames(tester, frames: 6);
      expect(_editing(tester), 'K2AA');

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(tester.widget<TextField>(_field('Their call')).focusNode!.hasFocus, isTrue);
      await tester.enterText(_field('Their call'), 'K2AB');
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settleFrames(tester, frames: 6);
      expect((await _stored(tester, h.services, qsos['K2AA']!)).theirCall, 'K2AB');
      expect(_editing(tester), isNull);
      await _unmount(tester);
    });

    testWidgets('↑/↓ carry on from a row a collapsed group hides', (tester) async {
      final h = await _harness();
      final operation = await h.services.operations.create(stationCall: 'K1ABC');
      await _log(h.services, operation, 'K22AA', _utc(22, 9));
      await _log(h.services, operation, 'K21AA', _utc(21, 9));
      await _log(h.services, operation, 'K20AA', _utc(20, 9));
      await _pumpLogs(tester, h);

      // From the top or the bottom, the keys would jump past every row
      // between there and the one that was selected.
      await _tapRow(tester, 'K21AA');
      await tester.tap(_row('Mon, Sep 21'));
      await settleFrames(tester, frames: 4);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await settleFrames(tester, frames: 4);
      expect(_editing(tester), 'K20AA');

      await tester.tap(_row('Mon, Sep 21'));
      await settleFrames(tester, frames: 4);
      await _tapRow(tester, 'K21AA');
      await tester.tap(_row('Mon, Sep 21'));
      await settleFrames(tester, frames: 4);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await settleFrames(tester, frames: 4);
      expect(_editing(tester), 'K22AA');
      await _unmount(tester);
    });

    testWidgets('↓ keeps the selected row in view when the pane runs its own density', (tester) async {
      final h = await _harness();
      final operation = await h.services.operations.create(stationCall: 'K1ABC');
      for (var i = 0; i < 80; i++) {
        await _log(h.services, operation, 'AA${i.toString().padLeft(3, '0')}', _utc(20, 0) + i * 60000);
      }
      // A pane density roomier than the view's: rows taller than the view
      // alone would say, so an offset worked out from the view's density
      // falls short by more at every row.
      await h.settings.setLayoutData(LayoutKeys.logsPaneOptions, {
        LogsView.qsoTablePanelId: {'density': 'sparsest'},
      });
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'AA079');
      for (var i = 0; i < 60; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pump();
      }
      await settleFrames(tester, frames: 8);
      expect(_editing(tester), 'AA019');
      final table = tester.getRect(_table);
      final row = tester.getRect(_row('AA019'));
      expect(row.top, greaterThanOrEqualTo(table.top));
      expect(row.bottom, lessThanOrEqualTo(table.bottom));
      await _unmount(tester);
    });

    testWidgets('Esc in the editor discards what was typed', (tester) async {
      final h = await _harness();
      final (_, qsos) = await _seed(h.services);
      await _pumpLogs(tester, h);

      await _tapRow(tester, 'W1AW');
      await tester.enterText(_field('Name'), 'Hiram');
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await settleFrames(tester, frames: 6);
      expect(find.text('Unsaved changes'), findsNothing, reason: 'Esc is the operator saying discard');
      expect(_editing(tester), isNull);
      expect((await _stored(tester, h.services, qsos['W1AW']!)).theirName, isNull);
      await _unmount(tester);
    });
  });

  group('a log it cannot read', () {
    testWidgets('the banner is a caution: its ground and ink are the caution tokens', (tester) async {
      final h = await _harness();
      final (_, qsos) = await _seed(h.services);
      await tester.runAsync(() => h.db.customStatement('UPDATE qsos SET data = ? WHERE uuid = ?', ['[]', qsos['K2AA']!.uuid]));
      const ground = Color(0xFF7A1FA2), ink = Color(0xFF1FA27A);
      await _pumpLogs(tester, h, theme: haloThemeWith({'caution.background': ground.toARGB32(), 'caution.text': ink.toARGB32()}));

      final banner = find.text('1 QSO in this log could not be read');
      expect(find.ancestor(of: banner, matching: find.byWidgetPredicate((w) => w is Card && w.color == ground)), findsOneWidget);
      expect(tester.widget<Text>(banner).style?.color, ink);
      await _unmount(tester);
    });

    testWidgets('a QSO whose data is damaged is left out, named in one banner for the log, and copyable whole', (tester) async {
      // Without the skip, one damaged row fails the whole query and the
      // table spins forever. Left out silently, the log comes up one short
      // and nobody can say which contact went missing — so the banner names
      // it, and the copy carries what it takes to rebuild it: the stored
      // text, and the indexed columns that outlive it.
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') copied = (call.arguments as Map)['text'] as String?;
        return null;
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
      final h = await _harness();
      final (_, qsos) = await _seed(h.services);
      final damaged = qsos['W1AW']!;
      await tester.runAsync(() => h.db.customStatement('UPDATE qsos SET data = ? WHERE uuid = ?', ['{"their": {"call"', damaged.uuid]));
      await tester.runAsync(() => h.db.customStatement('UPDATE qsos SET data = ? WHERE uuid = ?', ['[]', qsos['K2AA']!.uuid]));
      await _pumpLogs(tester, h);

      expect(_order(tester, ['K2AA', 'W1AW', 'N3BB']), ['N3BB']);
      expect(find.text('2 QSOs in this log could not be read'), findsOneWidget, reason: 'one banner for the log, not one per row');

      await tester.tap(find.text('Details…'));
      await settleFrames(tester, frames: 4);
      expect(find.text('{"their": {"call"'), findsOneWidget, reason: 'the stored text, on screen');
      expect(find.textContaining('Not valid JSON'), findsOneWidget);
      expect(find.text('Not a QSO record: the data is JSON array'), findsOneWidget);

      await tester.tap(find.text('Copy details'));
      await settleFrames(tester, frames: 4);
      expect(copied, contains('uuid: ${damaged.uuid}'));
      expect(copied, contains('their call: W1AW'));
      expect(copied, contains('{"their": {"call"'));
      expect(copied, contains('problem: notAnObject: array'));
      await _unmount(tester);
    });

    testWidgets('a QSO query that fails says so in place of the table, and reports it once, instead of spinning forever', (tester) async {
      // A StreamBuilder keeps a stream's error to itself, so without its own
      // error state the table waits for a snapshot that never comes, and
      // nothing is uploaded to say why. The callsign list still loads here:
      // only the QSO query reads `score_cache`.
      final backend = FakeErrorReportingBackend();
      await withErrorHooks(backend: backend, () async {
        final h = await _harness();
        await _seed(h.services);
        await tester.runAsync(() => h.db.customStatement('ALTER TABLE qsos RENAME COLUMN score_cache TO score_cache_gone'));
        await _pumpLogs(tester, h);

        expect(find.text('This log could not be read'), findsOneWidget);
        expect(find.byType(CircularProgressIndicator), findsNothing);
        expect(backend.exceptions.map((e) => e.context), ['logs:qsos']);
        // A failing query fails again on every write to its table, each time
        // with a new error: one visit uploads once, not once per write.
        h.db.notifyUpdates({TableUpdate.onTable(h.db.qsos)});
        await settleFrames(tester, frames: 6);
        h.db.notifyUpdates({TableUpdate.onTable(h.db.qsos)});
        await settleFrames(tester, frames: 6);
        expect(backend.exceptions, hasLength(1));
        await _unmount(tester);
      });
    });

    testWidgets('a QSO query that fails after the log is up keeps the log, and the edit in progress, on screen', (tester) async {
      // An error snapshot carries no data. Shown as "nothing", the selected
      // QSO is gone from the list and the editor closes with what the
      // operator typed.
      await withErrorHooks(backend: FakeErrorReportingBackend(), () async {
        final h = await _harness();
        await _seed(h.services);
        await _pumpLogs(tester, h);
        await _tapRow(tester, 'W1AW');
        await tester.enterText(_field('Name'), 'Hiram');

        await tester.runAsync(() => h.db.customStatement('ALTER TABLE qsos RENAME COLUMN score_cache TO score_cache_gone'));
        h.db.notifyUpdates({TableUpdate.onTable(h.db.qsos)});
        await settleFrames(tester, frames: 6);

        expect(find.text('This log could not be refreshed, so it shows as it was last read'), findsOneWidget);
        expect(_editing(tester), 'W1AW');
        expect(tester.widget<TextField>(_field('Name')).controller!.text, 'Hiram');

        // Exported, the last read would be a file short whatever changed since.
        await tester.tap(find.byIcon(MdiIcons.export));
        await settleFrames(tester, frames: 6);
        expect(find.text('Log Exports'), findsNothing);
        expect(
          h.services.statusBar.activeNotices.map((notice) => notice.text),
          contains('This log could not be refreshed, and an export would miss what changed since'),
        );
        await _unmount(tester);
      });
    });

    testWidgets('another callsign\'s log that fails to read shows no rows, not the last callsign\'s', (tester) async {
      // A StreamBuilder handed a new stream keeps the old one's data while
      // it waits. Taken as the last read, it stands in for the new log's
      // failure: K1ABC's QSOs under W2XYZ's name, there to be edited.
      await withErrorHooks(backend: FakeErrorReportingBackend(), () async {
        final h = await _harness();
        await _seed(h.services);
        final other = await h.services.operations.create(stationCall: 'W2XYZ');
        await _log(h.services, other, 'VE3CC', _utc(22, 8));
        await _pumpLogs(tester, h);
        expect(_row('W1AW'), findsOneWidget);

        await tester.runAsync(() => h.db.customStatement('ALTER TABLE qsos RENAME COLUMN score_cache TO score_cache_gone'));
        await tester.tap(find.text('All Logs'));
        await settleFrames(tester, frames: 6);
        await tester.tap(find.widgetWithText(ListTile, 'W2XYZ'));
        await settleFrames(tester, frames: 6);
        await tester.tap(find.text('OK'));
        await settleFrames(tester, frames: 6);

        expect(find.text('This log could not be read'), findsOneWidget);
        expect(_row('W1AW'), findsNothing);
        await _unmount(tester);
      });
    });

    testWidgets('Export refuses a log with a QSO it could not read, and says why', (tester) async {
      // The table shows the log without its damaged QSOs. Exported as shown,
      // the file — for an award, an upload — is short a contact, and the
      // banner it would need to say so stays behind on the Logs screen.
      final h = await _harness();
      final (_, qsos) = await _seed(h.services);
      await tester.runAsync(() => h.db.customStatement('UPDATE qsos SET data = ? WHERE uuid = ?', ['[]', qsos['K2AA']!.uuid]));
      await _pumpLogs(tester, h);

      await tester.tap(find.byIcon(MdiIcons.export));
      await settleFrames(tester, frames: 6);
      expect(find.text('Log Exports'), findsNothing);
      expect(
        h.services.statusBar.activeNotices.map((notice) => notice.text),
        contains('1 QSO in this log could not be read, and an export would leave it out'),
      );
      await _unmount(tester);
    });

    testWidgets('the banner coming up leaves the table where it was', (tester) async {
      // With the banner above it, the table sits one level deeper; built
      // there only when the banner shows, it remounts as the banner comes
      // and goes, back at the top of the log with keyboard focus gone.
      final h = await _harness();
      final (_, qsos) = await _seed(h.services);
      await _pumpLogs(tester, h);
      final scrollables = tester.stateList<ScrollableState>(find.descendant(of: _table, matching: find.byType(Scrollable))).toList();
      expect(scrollables, isNotEmpty);

      await tester.runAsync(() => h.db.customStatement('UPDATE qsos SET data = ? WHERE uuid = ?', ['[]', qsos['K2AA']!.uuid]));
      h.db.notifyUpdates({TableUpdate.onTable(h.db.qsos)});
      await settleFrames(tester, frames: 6);

      expect(find.text('1 QSO in this log could not be read'), findsOneWidget);
      expect(scrollables.every((state) => state.mounted), isTrue, reason: 'the same table, not a new one');
      await _unmount(tester);
    });

    testWidgets('the details still copy when the operations cannot be looked up', (tester) async {
      // Whatever damaged the QSO may have damaged its operation too. A
      // lookup failing there must not take the copy with it: the copy is
      // what the operator sends to get the QSO back.
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') copied = (call.arguments as Map)['text'] as String?;
        return null;
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
      await withErrorHooks(backend: FakeErrorReportingBackend(), () async {
        final h = await _harness();
        final (operation, qsos) = await _seed(h.services);
        await tester.runAsync(() => h.db.customStatement('UPDATE qsos SET data = ? WHERE uuid = ?', ['[]', qsos['K2AA']!.uuid]));
        await tester.runAsync(() => h.db.customStatement('UPDATE operations SET data = ? WHERE uuid = ?', ['[]', operation.uuid]));
        await _pumpLogs(tester, h);

        await tester.tap(find.text('Details…'));
        await settleFrames(tester, frames: 4);
        expect(find.text('Operation not found on this device'), findsNothing, reason: 'a lookup that failed found nothing missing');
        expect(find.text('Operation could not be looked up'), findsOneWidget);
        await tester.tap(find.text('Copy details'));
        await settleFrames(tester, frames: 4);
        expect(copied, contains('uuid: ${qsos['K2AA']!.uuid}'));
        expect(copied, contains('operation: ${operation.uuid} (lookup failed)'));
        await _unmount(tester);
      });
    });
  });

  group('leaving the destination', () {
    testWidgets('asks first when the editor holds an edit', (tester) async {
      final h = await _harness();
      await _seed(h.services);
      await _pumpShell(tester, h);

      await _tapRow(tester, 'W1AW');
      await tester.enterText(_field('Name'), 'Hiram');
      // The rail and the back key both leave through here.
      final leaving = homeRail.leaveTo(HomeDestination.operations);
      await settleFrames(tester, frames: 4);
      expect(find.text('Unsaved changes'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await settleFrames(tester, frames: 4);
      await leaving;
      expect(homeRail.destination, HomeDestination.logs, reason: 'Cancel keeps the operator on the edit');

      final leavingAgain = homeRail.leaveTo(HomeDestination.operations);
      await settleFrames(tester, frames: 4);
      await tester.tap(find.text('Discard'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      await leavingAgain;
      expect(homeRail.destination, HomeDestination.operations);
      // Mid-slide, Logs is still mounted — and a way back to it. Settled but
      // left open, the discarded edit would still be there to save by mistake.
      expect(find.byType(LogsView), findsOneWidget);
      expect(_editing(tester), isNull);
      await settleFrames(tester);

      await _unmountShell(tester);
    });
  });

  // With semantics on — a screen reader, or the dev web build, which forces
  // them on for agent tooling — Flutter web turns tappable semantics nodes
  // into DOM elements that receive the clicks themselves. So a node that
  // overlaps something it doesn't paint takes that thing's clicks.
  group('the semantics a click can land on', () {
    testWidgets('the title is named by its own two lines alone', (tester) async {
      final semantics = tester.ensureSemantics();
      final h = await _harness();
      await _seed(h.services);
      final other = await h.services.operations.create(stationCall: 'W2XYZ');
      await _log(h.services, other, 'VE3CC', _utc(22, 8));
      await _pumpLogs(tester, h);

      // Web lays the name out as DOM text in the title's own box, overflow
      // showing. A name longer than what the title shows — run together
      // with a label for the sheet's dots — wraps below the AppBar, and
      // clicks on the table header under it open the sheet.
      expect(
        tester.getSemantics(find.ancestor(of: find.text('All Logs'), matching: find.byType(InkWell)).first),
        isSemantics(label: 'All Logs, 4 QSOs · 2026-09-20 – 2026-09-22', hasTapAction: true),
      );
      await _unmount(tester);
      semantics.dispose();
    });

    testWidgets('Home leaves the semantics tree while Logs covers it', (tester) async {
      final semantics = tester.ensureSemantics();
      final h = await _harness();
      await _seed(h.services);
      await _pumpShell(tester, h);

      // Painted over but still in the tree, Home's operation cards take the
      // clicks on every empty stretch of the Logs view and open an operation
      // nobody can see.
      expect(find.bySemanticsLabel(RegExp('General Operation')), findsNothing);

      homeRail.destination = HomeDestination.operations;
      await settleFrames(tester);
      expect(find.bySemanticsLabel(RegExp('General Operation')), findsWidgets, reason: 'and comes back with Home');

      await _unmountShell(tester);
      semantics.dispose();
    });
  });
}

/// What the Logs view does with an ADIF file dropped on it — its own
/// suggestion, the one the file router sends the file to.
Future<void> Function(XFile file) _logsDrop(WidgetTester tester) {
  final zone = find.byWidgetPredicate((widget) => widget is FileSuggestions && widget.suggestions.any((d) => d.id == logsAdifDestinationId));
  final destination = tester.widget<FileSuggestions>(zone).suggestions.firstWhere((d) => d.id == logsAdifDestinationId);
  final context = tester.element(zone);
  return (file) => destination.open(context, file);
}

/// A file whose reading fails the import: refused after reading, it would
/// say the read failed instead.
class _UnreadableAdif extends XFile {
  _UnreadableAdif() : super('log.adi');

  @override
  Future<Uint8List> readAsBytes() => throw StateError('read');

  @override
  Stream<Uint8List> openRead([int? start, int? end]) => throw StateError('read');

  @override
  Future<int> length() => throw StateError('read');
}
