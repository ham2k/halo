// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The spots list's layout when the board changes under a scrolled list.
//
// pumpAndSettle is deliberately absent: the age labels ride the shared
// once-per-second WallClock, so a settle loop never finds the list idle.

import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart' show RenderSliverList, SliverMultiBoxAdaptorParentData;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/spot_rows_unplaced.dart';
import 'package:ham2k_logger/views/operation/spots_panel.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/fake_extension_host.dart' show LookupCallsOneByOne;

/// Serves whatever [board] holds at the moment the panel fetches.
class _FakeExtensions extends ExtensionService with LookupCallsOneByOne {
  List<Map<String, dynamic>> board = const [];

  @override
  Future<({List<Map<String, dynamic>> items, List<String> succeeded, List<String> unreachable, List<String> failed})> getSpots() async =>
      (items: board, succeeded: const ['test'], unreachable: const <String>[], failed: const <String>[]);

  @override
  Future<Map<String, String>> getSpotSourceNames() async => const {'test': 'Test Source'};
}

/// The same for every spot, so a spot on two boards keeps its row's key.
final _spottedAt = nowMillis() - 60000;

/// A spot on [band] at [freq], spotted a minute ago.
Map<String, dynamic> _spot(String call, String band, double freq, {String? label}) => {
  'their': {'call': call},
  'freq': freq,
  'band': band,
  'mode': 'SSB',
  'refs': const <Map<String, dynamic>>[],
  'spot': {'timeInMillis': _spottedAt, 'source': 'test', 'label': ?label},
  'hookKey': 'test',
};

/// A spots panel grouped by band, in a 500x600 window, showing [board].
Future<({_FakeExtensions extensions, HaLoServices services, ScrollController controller})> _pumpPanel(
  WidgetTester tester,
  List<Map<String, dynamic>> board, {
  String sortBy = 'frequency',
}) async {
  final db = HaLoDatabase(NativeDatabase.memory());
  addTearDown(db.close);
  SharedPreferences.setMockInitialValues({});
  final settings = await SettingsService.load();
  await settings.setSpottingFilters({'bandFilter': 'any', 'modeFilter': 'any', 'sortBy': sortBy, 'groupByBand': true, 'groupCallsWithNotes': false});
  final operation = await OperationsRepository(db).create(stationCall: 'N0CALL', userTitle: 'Test Op');
  final extensions = _FakeExtensions()..board = board;
  final services = HaLoServices(db, settings, extensions: extensions);

  tester.view.physicalSize = const Size(500, 600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        theme: buildHaLoTheme(Brightness.light),
        home: Scaffold(
          body: SpotsPanel(operation: operation, services: services, logRevision: 'r1', visible: ValueNotifier(true)),
        ),
      ),
    ),
  );
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
  final controller = tester.widget<CustomScrollView>(find.descendant(of: find.byType(SpotsPanel), matching: find.byType(CustomScrollView))).controller!;
  return (extensions: extensions, services: services, controller: controller);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // The list reports a stranded row once a session; without the reset, a test
  // after the one that used the report up could strand rows unseen.
  setUp(debugResetSpotRowsUnplacedReports);

  // A section list that ends up below the viewport, still holding rows from
  // deep in its content, walks back to its first row when it is next laid out.
  // When the rows it rebuilds on the way are taller than the ones it measured
  // before, the walk comes up short and the list asks the viewport for a
  // scroll correction — and a list below the viewport is handed the same
  // constraints on the retry, so the framework reuses its answer instead of
  // laying it out again. The viewport retries to its cycle limit, which a
  // release build passes silently and then paints a half-laid-out list, every
  // frame after, as a null-check in RenderSliverMultiBoxAdaptor.paint.
  testWidgets('rows growing in a section scrolled out of view leave the list laid out', (tester) async {
    List<Map<String, dynamic>> board({required bool labelled}) => [
      for (var i = 0; i < 40; i++) _spot('K${i}AA', '40m', 7000.0 + i),
      // The same 20m stations both times, so every row keeps its place and its
      // key — only the leading rows' heights change, as a reference label
      // arriving on a later poll does.
      for (var i = 0; i < 40; i++) _spot('W${i}BB', '20m', 14000.0 + i, label: labelled && i < 20 ? 'US-0001 Somewhere National Park' : null),
    ];
    final (:extensions, :services, :controller) = await _pumpPanel(tester, board(labelled: false));

    // Deep into the 20m section, so its list holds only rows from its middle.
    controller.jumpTo(controller.position.maxScrollExtent);
    await tester.pump();
    expect(find.text('W39BB'), findsOneWidget, reason: 'the setup has to have scrolled the 20m rows into view');
    expect(find.text('W0BB'), findsNothing, reason: 'the 20m list must be holding only rows past the ones that grow');

    extensions.board = board(labelled: true);
    await services.spots.refresh();
    // Back to the top in the same frame the taller rows land, so the 20m list
    // is next laid out entirely below the viewport.
    controller.jumpTo(0);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(tester.takeException(), isNull);
    expect(find.text('K0AA'), findsOneWidget);
    // Inside the cache extent the 20m list's constraints would move with each
    // correction and the stock list would converge, fix or no fix.
    expect(find.text('K39AA'), findsNothing, reason: 'the 40m section must run past the cache extent, leaving the 20m one beyond it');
  });

  // The viewport gives up on a layout after a fixed number of passes, and a
  // release build then goes on to paint and hit-test a list still holding
  // rows it never placed. Painting such a row throws on every repaint, and a
  // hit test that throws drops the whole pointer event: no tap anywhere in the
  // window lands. Whatever path leaves the rows there, the list has to carry
  // on, and say once what state it was in.
  testWidgets('a section holding a row its layout never placed keeps taking taps, and reports it once', (tester) async {
    await _pumpPanel(tester, [
      for (var i = 0; i < 4; i++) _spot('K${i}AA', '40m', 7000.0 + i),
      for (var i = 0; i < 4; i++) _spot('W${i}BB', '20m', 14000.0 + i),
    ]);
    expect(find.text('W3BB').hitTestable(), findsOneWidget, reason: 'the setup has to show the 20m rows');

    // What a layout cut short leaves behind: a row with no position.
    void strand() {
      final list = tester.allRenderObjects.whereType<RenderSliverList>().first;
      (list.childAfter(list.firstChild!)!.parentData! as SliverMultiBoxAdaptorParentData).layoutOffset = null;
      list.markNeedsPaint();
    }

    strand();
    // Measuring the stranded row, as the reveal does, asks for its place.
    expect(() => tester.getTopLeft(find.text('K1AA', skipOffstage: false)), returnsNormally);
    // A tap before the list lays itself out again, on the row above the
    // stranded one: the hit test walks the rows from the bottom up, so it
    // reaches the stranded row before this one.
    await tester.tap(find.text('K0AA'), warnIfMissed: false);
    // One frame skipping the list's paint, then the layout it asked for.
    await tester.pump();
    await tester.pump();
    expect(find.text('K1AA').hitTestable(), findsOneWidget, reason: 'the list lays the stranded row out again');
    // Raised rather than thrown: the first error, and the only one — the
    // null check on the stranded row would have come first.
    final raised = tester.takeException();
    expect(raised, isA<SpotRowsUnplaced>());
    expect(raised.toString(), contains('section 40m: 1 of 4 rows unplaced'));

    strand();
    await tester.pump();
    await tester.pump();
    expect(tester.takeException(), isNull, reason: 'one report a session, however often it happens');
  });

  // Two rows sharing a key that move together — new spots arriving above
  // them — are both handed one slot by the sliver list, which never removes
  // the one it drops. A release build keeps that row in the list, unplaced,
  // one more on every poll; a debug build asserts on the child order. Spots with no frequency are
  // never merged, so two of one station at one time are such a pair.
  testWidgets('rows of one station at one time keep their own places as spots arrive above them', (tester) async {
    Map<String, dynamic> unfrequenced(String call, int time) => {
      'their': {'call': call},
      'band': '20m',
      'mode': 'CW',
      'refs': const <Map<String, dynamic>>[],
      'spot': {'timeInMillis': time, 'source': 'test'},
      'hookKey': 'test',
    };
    final pair = [unfrequenced('K1DUP', _spottedAt), unfrequenced('K1DUP', _spottedAt)];
    final (:extensions, :services, :controller) = await _pumpPanel(tester, pair, sortBy: 'time');
    expect(find.text('K1DUP'), findsNWidgets(2), reason: 'the setup needs both rows of the pair on screen');

    for (var poll = 1; poll <= 3; poll++) {
      // Two at a time: one above the pair moves only its second row onto
      // the slot the first held, which the list sorts out.
      extensions.board = [
        for (var i = 0; i < 2 * poll; i++) _spot('W${i}NEW', '20m', 14000.0 + i)..['spot'] = {'timeInMillis': _spottedAt + 1000 * (i + 1), 'source': 'test'},
        ...pair,
      ];
      await services.spots.refresh();
      await tester.pump();
      await tester.pump();
      expect(tester.takeException(), isNull);
    }

    final list = tester.allRenderObjects.whereType<RenderSliverList>().first;
    var held = 0;
    for (var child = list.firstChild; child != null; child = list.childAfter(child)) {
      held++;
    }
    expect(held, 8, reason: 'six new rows and the pair, nothing left behind');
  });
}
