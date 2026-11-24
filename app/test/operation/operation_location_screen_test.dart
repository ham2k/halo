// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/location_service.dart';
import 'package:ham2k_logger/views/operation/operation_location_screen.dart';

import '../support/halo_test_support.dart';

/// One control, publishing its own type and reaching back for the legacy
/// family by code — the shape `alsoHandles` exists for.
class _NyqpControls extends ExtensionServiceWithFakeHost {
  _NyqpControls() : super(FakeExtensionHost({}));

  @override
  Future<ControlsResult> operationControls(Map<String, dynamic> operationData, {Map<String, dynamic>? qso}) async => (
    controls: const [
      {
        'key': 'ham2k-new-york-qso-party/setup',
        'icon': 'pine-tree',
        'input': {
          'kind': 'refList',
          'refType': 'ny-qso-party',
          'alsoHandles': ['qp/ny'],
        },
      },
    ],
    loadFailed: false,
  );
}

class _PendingSubdivisions extends ExtensionServiceWithFakeHost {
  _PendingSubdivisions() : super(FakeExtensionHost({}));

  final answer = Completer<OperationLocationResult>();
  ({GridLocation fix, double accuracyMeters})? input;

  @override
  Future<OperationLocationResult> resolveOperationLocation(GridLocation fix, {required double accuracyMeters}) {
    input = (fix: fix, accuracyMeters: accuracyMeters);
    return answer.future;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a suggested-location ref from an unsupported extension shows a pale-red tile and question mark (issue #261)', (tester) async {
    // Empty host: no activity control is ever registered, so any ref type
    // is "unknown" — same setup as activities_disabled_extension_test.dart.
    final HaLoHarness(:services) = await makeHaLoServices();

    final operation = Operation(
      uuid: 'op-123',
      data: {
        'refs': [
          {'type': 'unsupported-type', 'ref': 'UN-9999', 'name': 'Unsupported Activity', 'grid': 'FN31pr'},
        ],
      },
    );

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: OperationLocationScreen(services: services, operation: operation),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final tileFinder = find.ancestor(of: find.text('UN-9999'), matching: find.byType(ListTile));
    expect(tileFinder, findsOneWidget);

    final tile = tester.widget<ListTile>(tileFinder);
    final theme = Theme.of(tester.element(tileFinder));
    expect(tile.tileColor, theme.colorScheme.errorContainer.withValues(alpha: 0.4));

    final leadingFinder = find.descendant(of: tileFinder, matching: find.byType(CircleAvatar));
    expect(leadingFinder, findsOneWidget);
    expect(find.descendant(of: leadingFinder, matching: find.byIcon(MdiIcons.help)), findsOneWidget);
  });

  // The other half of #261: a reference an installed extension DOES handle,
  // under a type it does not publish. The New York QSO Party claims `qp/ny`
  // rather than rewriting operations logged when every party shared one
  // extension, so a lookup here that passes only the type paints the row red
  // for a reference the party beside it is answering for.
  testWidgets('a suggested-location ref claimed by prefix is not treated as unsupported', (tester) async {
    final HaLoHarness(:services) = await makeHaLoServices(extensions: _NyqpControls());

    final operation = Operation(
      uuid: 'op-124',
      data: {
        'refs': [
          {'type': 'qp', 'ref': 'NY', 'name': 'New York QSO Party', 'grid': 'FN31pr'},
        ],
      },
    );

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: OperationLocationScreen(services: services, operation: operation),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final tileFinder = find.ancestor(of: find.text('NY'), matching: find.byType(ListTile));
    expect(tileFinder, findsOneWidget);

    final tile = tester.widget<ListTile>(tileFinder);
    final theme = Theme.of(tester.element(tileFinder));
    expect(tile.tileColor, isNot(theme.colorScheme.errorContainer.withValues(alpha: 0.4)));
    expect(find.descendant(of: tileFinder, matching: find.byIcon(MdiIcons.help)), findsNothing);
    expect(find.descendant(of: tileFinder, matching: find.byIcon(MdiIcons.pineTree)), findsOneWidget);
  });

  testWidgets('does not flash the unknown-type treatment on the very first frame, before controls finish loading', (tester) async {
    final HaLoHarness(:services) = await makeHaLoServices();

    final operation = Operation(
      uuid: 'op-123',
      data: {
        'refs': [
          {'type': 'unsupported-type', 'ref': 'UN-9999', 'name': 'Unsupported Activity', 'grid': 'FN31pr'},
        ],
      },
    );

    // pumpWidget's own single frame is the assertion point — before
    // operationControls()'s Future (started in initState) has a chance to
    // resolve and call setState; a further pump() would flush that
    // microtask first, hiding the very race this test guards against (the
    // controls list is empty either way here, so the *only* thing that can
    // distinguish "still loading" from "loaded and genuinely unknown" is
    // _loadingControls itself).
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: OperationLocationScreen(services: services, operation: operation),
        ),
      ),
    );

    final tileFinder = find.ancestor(of: find.text('UN-9999'), matching: find.byType(ListTile));
    expect(tileFinder, findsOneWidget);
    final tile = tester.widget<ListTile>(tileFinder);
    final theme = Theme.of(tester.element(tileFinder));
    expect(
      tile.tileColor,
      isNot(theme.colorScheme.errorContainer.withValues(alpha: 0.4)),
      reason: 'must not show the unknown-type treatment while controls are still loading',
    );
    expect(find.descendant(of: tileFinder, matching: find.byIcon(MdiIcons.help)), findsNothing);

    // Once loading finishes, THIS ref (its extension genuinely isn't
    // active) does become flagged — same end state as the test above.
    await tester.pumpAndSettle();
    final settledTile = tester.widget<ListTile>(tileFinder);
    expect(settledTile.tileColor, theme.colorScheme.errorContainer.withValues(alpha: 0.4));
  });

  group('grid validation', () {
    // Nothing downstream validates what this dialog returns, and a locator it
    // can't decode is worse than none: `gridToLocation` answers null, so the
    // search quietly loses its location while every control claims one is set.
    // The operator sees "No suggestions" and believes there is nothing nearby.
    Future<Map<String, dynamic>?> saveGrid(WidgetTester tester, String typed) async {
      final HaLoHarness(:services) = await makeHaLoServices();
      final operation = Operation(uuid: 'op-1', data: const {'refs': []});

      Map<String, dynamic>? popped;
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () async {
                  popped = await showDialog<Map<String, dynamic>>(
                    context: context,
                    builder: (_) => OperationLocationScreen(services: services, operation: operation),
                  );
                },
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).first, typed);
      await tester.pumpAndSettle();
      await tester.tap(find.text(AppLocale.en.buildSync().common.save));
      await tester.pumpAndSettle();
      return popped;
    }

    testWidgets('a half-typed locator is refused, and the dialog says why', (tester) async {
      final popped = await saveGrid(tester, 'FN');

      expect(popped, isNull, reason: 'nothing may be saved');
      expect(find.byType(OperationLocationScreen), findsOneWidget, reason: 'the dialog stays open to be corrected');
      expect(find.text(AppLocale.en.buildSync().operationLocationScreen.gridInvalid), findsOneWidget);
    });

    testWidgets('8- and 10-character locators are perfectly good', (tester) async {
      // Longer than the 6 the app itself generates, and legitimate Maidenhead.
      expect((await saveGrid(tester, 'FN31pr60'))?['grid'], 'FN31pr60');
      expect((await saveGrid(tester, 'FN31pr60ax'))?['grid'], 'FN31pr60ax');
    });

    testWidgets('an empty grid still means "no location", not an error', (tester) async {
      final popped = await saveGrid(tester, '');
      expect(popped, isNotNull);
      expect(popped!['grid'], isNull);
    });

    testWidgets('editing clears the complaint rather than making them Save to see it go', (tester) async {
      await saveGrid(tester, 'FN');
      final t = AppLocale.en.buildSync().operationLocationScreen;
      expect(find.text(t.gridInvalid), findsOneWidget);

      await tester.enterText(find.byType(TextField).first, 'FN31');
      await tester.pumpAndSettle();
      expect(find.text(t.gridInvalid), findsNothing);
    });
  });

  // A locator is a cell; the coordinate behind it is what every distance and
  // nearby search actually measures from. This dialog is the main way one gets
  // onto an operation, and the one place an operator can overwrite it by hand.
  group('coordinates', () {
    Map<String, dynamic>? popped;
    const stateLine = [(state: 'CT', county: 'New London'), (state: 'RI', county: 'Washington')];

    Future<void> open(
      WidgetTester tester,
      Operation operation, {
      GridPrecision? gridPrecision,
      LocationService? location,
      ExtensionService? subdivisions,
      HaLoHarness? harness,
      bool offerFollowGps = false,
    }) async {
      popped = null;
      final HaLoHarness(:services) = harness ?? await makeHaLoServices(location: location, extensions: subdivisions);
      // The operator's setting, not the global it resolves into: every
      // settings write re-applies the stored one over a global set by hand.
      if (gridPrecision != null) await services.settings.setGridPrecision(gridPrecision);

      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () async {
                  popped = await showDialog<Map<String, dynamic>>(
                    context: context,
                    builder: (_) => OperationLocationScreen(services: services, operation: operation, offerFollowGps: offerFollowGps),
                  );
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

    Future<void> save(WidgetTester tester) async {
      await tester.tap(find.text(AppLocale.en.buildSync().common.save));
      await tester.pumpAndSettle();
    }

    Operation withPark({double? lat, double? lon}) => Operation(
      uuid: 'op-1',
      data: {
        'refs': [
          {'type': 'potaActivation', 'ref': 'US-1234', 'grid': 'FN31', 'lat': ?lat, 'lon': ?lon},
        ],
      },
    );

    testWidgets("adopting a ref stores the coordinate its program published, not just the square", (tester) async {
      await open(tester, withPark(lat: 41.7135, lon: -72.7278));
      await tester.tap(find.text('US-1234'));
      await tester.pumpAndSettle();
      await save(tester);

      expect(popped!['lat'], closeTo(41.7135, 1e-9));
      expect(popped!['lon'], closeTo(-72.7278, 1e-9));
      // The ref's own `grid` is FN31 — four characters, a 9 x 5 km cell. What
      // gets stored is the locator for the coordinate instead, so the two
      // cannot describe different places. Its LENGTH is the operator's Grid
      // Precision, six by default; the coordinate beside it stays exact
      // either way, which is the whole point of storing both.
      expect(popped!['grid'], locationToGrid6(41.7135, -72.7278));
      // Picked here or placed by adding the park, it is the same location
      // (`locationFollowsRefs`): one that moves and clears with the park.
      expect(popped!['gridSource'], refsGridSource);
    });

    // The park's published point says where the park is, not where in it the
    // station stands; eight characters derived from it would claim the second.
    testWidgets('adopting a ref stores six characters even when the operator asked for eight', (tester) async {
      addTearDown(GridPrecision.reset);
      await open(tester, withPark(lat: 41.7135, lon: -72.7278), gridPrecision: GridPrecision.eight);
      await tester.tap(find.text('US-1234'));
      await tester.pumpAndSettle();
      await save(tester);

      expect(popped!['grid'], locationToGrid6(41.7135, -72.7278));
      expect(popped!['lat'], closeTo(41.7135, 1e-9));
    });

    testWidgets("adopting a ref whose program publishes no coordinate stores the square's center", (tester) async {
      await open(tester, withPark());
      await tester.tap(find.text('US-1234'));
      await tester.pumpAndSettle();
      await save(tester);

      expect(popped!['grid'], 'FN31');
      // A coordinate, so everything that MEASURES has one — but the center of
      // the very square that was stated, never a finer claim than the program
      // published.
      expect(popped!['lat'], closeTo(gridToLocation('FN31')!.latitude, 1e-9));
      expect(popped!['lon'], closeTo(gridToLocation('FN31')!.longitude, 1e-9));
    });

    // One mechanism enforces the rule — the text listener drops the adopted
    // coordinate the moment a key lands — so the case that pins it is the one
    // no after-the-fact comparison of the field could catch: text identical to
    // what was adopted, which is indistinguishable from an untouched field
    // unless something noticed a human typing it.
    testWidgets("retyping the very same locator by hand demotes it to the square's center", (tester) async {
      await open(tester, withPark(lat: 41.7135, lon: -72.7278));
      await tester.tap(find.text('US-1234'));
      await tester.pumpAndSettle();

      // Character for character what adopting the park put there — so the
      // save's own "does the text still match?" check cannot tell this from
      // an untouched field. Only the listener knows a human typed it, and
      // what they stated is a square.
      final adopted = locationToGrid6(41.7135, -72.7278);
      await tester.enterText(find.byType(TextField).first, adopted);
      await tester.pumpAndSettle();
      await save(tester);

      expect(popped!['grid'], adopted);
      // The park's own fix is gone — it outranks the grid everywhere it is
      // read, so surviving here would silently discard the correction. What
      // replaces it says exactly what the typed square said, in both halves.
      expect(popped!['lat'], closeTo(gridToLocation(adopted)!.latitude, 1e-9));
      expect(popped!['lon'], closeTo(gridToLocation(adopted)!.longitude, 1e-9));
      expect(popped!['lat'], isNot(closeTo(41.7135, 1e-9)));
    });

    testWidgets("typing a different locator over an adopted location moves to that square's center", (tester) async {
      await open(tester, withPark(lat: 41.7135, lon: -72.7278));
      await tester.tap(find.text('US-1234'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).first, 'DM33xk');
      await tester.pumpAndSettle();
      await save(tester);

      expect(popped!['grid'], 'DM33xk');
      // Keeping the park's coordinate would put the station straight back at
      // the park, since a coordinate outranks the grid everywhere it is read.
      expect(popped!['lat'], closeTo(gridToLocation('DM33xk')!.latitude, 1e-9));
      expect(popped!['lon'], closeTo(gridToLocation('DM33xk')!.longitude, 1e-9));
    });

    testWidgets('opening the dialog and saving it unchanged keeps the location it arrived with', (tester) async {
      // The patch is spread over the operation's data, so every key this
      // dialog returns overwrites what was there — a field nobody touched
      // coming back null silently strips a stored fix (and the source that
      // says where it came from).
      await open(
        tester,
        Operation(uuid: 'op-1', data: {'grid': locationToGrid8(41.7135, -72.7278), 'gridSource': 'gps', 'lat': 41.7135, 'lon': -72.7278, 'refs': const []}),
      );
      await save(tester);

      expect(popped!['lat'], closeTo(41.7135, 1e-9));
      expect(popped!['lon'], closeTo(-72.7278, 1e-9));
      expect(popped!['gridSource'], 'gps');
    });

    // The same fix the setup sheet would capture, stored the same way: a
    // receiver's fifteen digits claim nanometres, and they reach MY_LAT.
    testWidgets('Device GPS stores a rounded fix with its state and county', (tester) async {
      const fix = GridLocation(41.700012345, -71.525012345);
      final gps = FakeGpsLocation()
        ..fix = fix
        ..accuracy = 17;
      final subdivisions = _PendingSubdivisions();
      await open(tester, withPark(), location: gps, subdivisions: subdivisions);
      expect(find.textContaining('(41.70001, -71.52501)'), findsOneWidget, reason: 'the row says what it would store');
      await tester.tap(find.text(AppLocale.en.buildSync().operationLocationScreen.deviceGps));

      await tester.tap(find.text(AppLocale.en.buildSync().common.save));
      await tester.pump();
      expect(popped, isNull, reason: 'Save waits for the lookup for the selected fix');
      expect(subdivisions.input, (fix: fix, accuracyMeters: 17.0));
      subdivisions.answer.complete((state: 'RI', county: 'Kent', candidates: const <OperationLocationCandidate>[]));
      await tester.pumpAndSettle();

      expect(popped!['gridSource'], 'gps');
      expect(popped!['lat'], 41.70001);
      expect(popped!['lon'], -71.52501);
      expect(popped!['state'], 'RI');
      expect(popped!['county'], 'Kent');
    });

    testWidgets('choosing a park keeps State and County filled by Device GPS', (tester) async {
      const park = GridLocation(41.7135, -72.7278);
      final subdivisions = _PendingSubdivisions();
      await open(
        tester,
        withPark(lat: park.latitude, lon: park.longitude),
        location: FakeGpsLocation()..fix = const GridLocation(41.7, -71.525),
        subdivisions: subdivisions,
      );
      await tester.tap(find.text(AppLocale.en.buildSync().operationLocationScreen.deviceGps));
      subdivisions.answer.complete((state: 'RI', county: 'Kent', candidates: const <OperationLocationCandidate>[]));
      await tester.pumpAndSettle();

      await tester.tap(find.text('US-1234'));
      await tester.pumpAndSettle();
      await save(tester);

      expect(popped!['gridSource'], refsGridSource);
      expect(popped!['lat'], park.latitude);
      expect(popped!['lon'], park.longitude);
      expect(popped!['state'], 'RI');
      expect(popped!['county'], 'Kent');
    });

    for (final changeGrid in [false, true]) {
      final ending = changeGrid ? 'until a different grid is chosen' : 'without changing the saved State';
      testWidgets('Device GPS suggests County in an unsegmented log with contacts $ending', (tester) async {
        const fix = GridLocation(41.7, -71.525);
        final subdivisions = _PendingSubdivisions();
        await open(
          tester,
          const Operation(uuid: 'op-1', qsoCount: 3, data: {'state': 'RI', 'gpsState': 'RI'}),
          location: FakeGpsLocation()..fix = fix,
          subdivisions: subdivisions,
        );
        final t = AppLocale.en.buildSync().operationLocationScreen;
        await tester.tap(find.text(t.deviceGps));
        expect(subdivisions.input?.fix, fix);
        subdivisions.answer.complete((state: 'RI', county: 'Kent', candidates: const <OperationLocationCandidate>[]));
        await tester.pumpAndSettle();
        expect(find.widgetWithText(TextField, 'Kent'), findsOneWidget);
        if (changeGrid) await tester.enterText(find.widgetWithText(TextField, t.gridSquare), 'FN31pr');

        await save(tester);
        expect(popped!['state'], 'RI');
        expect(popped!['gpsState'], 'RI');
        expect(popped!['county'], changeGrid ? null : 'Kent');
      });
    }

    testWidgets('the regular Location editor can prefill after BREAK and respects a manual county clear', (tester) async {
      const fix = GridLocation(41.7, -71.525);
      final gps = FakeGpsLocation()..fix = fix;
      final subdivisions = _PendingSubdivisions();
      final harness = await makeHaLoServices(location: gps, extensions: subdivisions);
      final services = harness.services;
      final created = await services.operations.create(stationCall: 'N0DEV');
      await services.qsos.add(created.uuid, {
        'their': {'call': 'W1AW'},
        'band': '20m',
        'startAtMillis': 1000,
      });
      expect(await services.handleCommandAction('markSegment', {'kind': 'break', 'uuid': created.uuid}), isNull);
      final operation = (await services.operations.get(created.uuid))!;
      expect(operation.qsoCount, 1);
      await open(tester, operation, harness: harness);
      final t = AppLocale.en.buildSync().operationLocationScreen;
      await tester.tap(find.text(t.deviceGps));
      await tester.pumpAndSettle();
      expect(subdivisions.input?.fix, fix);

      final county = find.widgetWithText(TextField, t.county);
      await tester.ensureVisible(county);
      await tester.enterText(county, 'Kent');
      await tester.enterText(county, '');
      subdivisions.answer.complete((state: 'RI', county: 'Kent', candidates: const <OperationLocationCandidate>[]));
      await tester.pumpAndSettle();
      await save(tester);

      expect(popped!['state'], 'RI');
      expect(popped!['county'], '');
      expect(popped!['gpsCounty'], isNull);
    });

    testWidgets('a state-line fix offers state and county together without choosing one', (tester) async {
      final gps = FakeGpsLocation()..fix = const GridLocation(41.375, -71.835);
      final subdivisions = _PendingSubdivisions();
      await open(tester, withPark(), location: gps, subdivisions: subdivisions);

      final t = AppLocale.en.buildSync().operationLocationScreen;
      await tester.tap(find.text(t.deviceGps));
      subdivisions.answer.complete((state: null, county: null, candidates: stateLine));
      await tester.pumpAndSettle();

      expect(find.text(t.nearBoundary), findsOneWidget);
      expect(find.text('New London, CT'), findsOneWidget);
      expect(find.text('Washington, RI'), findsOneWidget);
      await save(tester);
      expect(popped!['state'], isNull);
      expect(popped!['county'], isNull);
    });

    testWidgets('a boundary choice preserves an entered province and its spelling', (tester) async {
      final gps = FakeGpsLocation()..fix = const GridLocation(45.865, -64.251);
      final subdivisions = _PendingSubdivisions();
      await open(
        tester,
        const Operation(uuid: 'op-1', data: {'state': 'NEW BRUNSWICK'}),
        location: gps,
        subdivisions: subdivisions,
      );

      final t = AppLocale.en.buildSync().operationLocationScreen;
      await tester.tap(find.text(t.deviceGps));
      subdivisions.answer.complete((
        state: null,
        county: null,
        candidates: const [(state: 'New Brunswick', county: 'Westmorland'), (state: 'Nova Scotia', county: 'Cumberland')],
      ));
      await tester.pumpAndSettle();

      expect(find.text('Cumberland, Nova Scotia'), findsNothing);
      await tester.tap(find.text('Westmorland, New Brunswick'));
      await save(tester);
      expect(popped!['state'], 'NEW BRUNSWICK');
      expect(popped!['county'], 'Westmorland');
      expect(popped!['gpsCounty'], isNull);
    });

    testWidgets('editing the grid discards boundary options from a lookup still in flight', (tester) async {
      final gps = FakeGpsLocation()..fix = const GridLocation(41.375, -71.835);
      final subdivisions = _PendingSubdivisions();
      await open(tester, withPark(), location: gps, subdivisions: subdivisions);

      final t = AppLocale.en.buildSync().operationLocationScreen;
      await tester.tap(find.text(t.deviceGps));
      await tester.enterText(find.widgetWithText(TextField, t.gridSquare), 'DM33xk');
      subdivisions.answer.complete((state: null, county: null, candidates: stateLine));
      await tester.pumpAndSettle();

      expect(find.text(t.nearBoundary), findsNothing);
      await save(tester);
      expect(popped!['grid'], 'DM33xk');
      expect(popped!['state'], isNull);
      expect(popped!['county'], isNull);
    });

    // The service keeps its last position while it says "Locating…"; offered
    // then, the row would store a position that can be hours old.
    testWidgets('Device GPS cannot be picked from a remembered position', (tester) async {
      final gps = FakeGpsLocation()
        ..fix = const GridLocation(41.71, -72.73)
        ..statusOverride = LocationStatus.determining;
      await open(tester, withPark(), location: gps);
      await tester.tap(find.text(AppLocale.en.buildSync().operationLocationScreen.deviceGps));
      await tester.pumpAndSettle();
      await save(tester);

      expect(popped!['gridSource'], isNot('gps'));
    });

    // A receiver with nothing to report yet can read exactly 0,0. Adopted, it
    // stores a JJ00aa locator that places the station at Null Island although
    // every reader refuses the pair.
    testWidgets('Device GPS cannot be picked from a 0,0 reading', (tester) async {
      final gps = FakeGpsLocation()..fix = const GridLocation(0, 0);
      await open(tester, withPark(), location: gps);
      expect(find.text(AppLocale.en.buildSync().operationLocationScreen.locating), findsOneWidget);
      await tester.tap(find.text(AppLocale.en.buildSync().operationLocationScreen.deviceGps));
      await tester.pumpAndSettle();
      await save(tester);

      expect(popped!['gridSource'], isNot('gps'));
    });

    // The refs always follow the FIRST park. A second one picked as `refs`
    // would be moved back to the first at their next edit, undoing the one
    // pick that changed anything.
    testWidgets('picking a park other than the first stores it as the operator\'s own', (tester) async {
      await open(
        tester,
        Operation(
          uuid: 'op-1',
          data: {
            'refs': [
              {'type': 'potaActivation', 'ref': 'US-1234', 'lat': 41.7135, 'lon': -72.7278},
              {'type': 'potaActivation', 'ref': 'US-5678', 'lat': 42.1, 'lon': -73.1},
            ],
          },
        ),
      );
      await tester.tap(find.text('US-5678'));
      await tester.pumpAndSettle();
      await save(tester);

      expect(popped!['gridSource'], 'manual');
      expect(popped!['lat'], closeTo(42.1, 1e-9));
      expect(popped!['grid'], locationToGrid6(42.1, -73.1));
    });

    // A trail's single point stands for hundreds of kilometres of it.
    testWidgets('a largeArea ref is not offered as a location', (tester) async {
      await open(
        tester,
        Operation(
          uuid: 'op-1',
          data: {
            'refs': [
              {'type': 'potaActivation', 'ref': 'US-4567', 'lat': 35.6, 'lon': -83.5, 'largeArea': true},
            ],
          },
        ),
      );

      expect(find.text('US-4567'), findsNothing);
    });

    // Following is this device's choice, kept in localData: carried in the
    // data patch the caller spreads over the operation, it would sync to
    // every device and move the operation to wherever each of them is.
    group('Live GPS location', () {
      final live = AppLocale.en.buildSync().operationLocationScreen.liveGps;

      testWidgets('switching it on takes the fix as the location', (tester) async {
        final gps = FakeGpsLocation()..fix = const GridLocation(41.713456789, -72.727812345);
        await open(tester, withPark(), location: gps, offerFollowGps: true);
        await tester.tap(find.text(live));
        await tester.pumpAndSettle();
        await save(tester);

        expect(popped![followGpsKey], isTrue);
        expect(popped!['gridSource'], gpsGridSource, reason: 'following keeps a fix as the location; any other is not followed');
        expect(popped!['lat'], 41.71346);
      });

      testWidgets('picking a park switches it off', (tester) async {
        final gps = FakeGpsLocation()..fix = const GridLocation(41.71, -72.73);
        await open(tester, withPark(lat: 41.7135, lon: -72.7278), location: gps, offerFollowGps: true);
        await tester.tap(find.text(live));
        await tester.pumpAndSettle();
        await tester.tap(find.text('US-1234'));
        await tester.pumpAndSettle();
        await save(tester);

        expect(popped![followGpsKey], isFalse, reason: 'a park says where the station is, and following would move it away');
      });

      testWidgets('is not offered, nor answered, unless asked for', (tester) async {
        await open(tester, withPark(), location: FakeGpsLocation()..fix = const GridLocation(41.71, -72.73));
        expect(find.text(live), findsNothing);
        await save(tester);
        expect(popped!.containsKey(followGpsKey), isFalse);
      });
    });
  });
}
