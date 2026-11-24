// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The sheet places an operation from a park as it is added, on its draft,
// and its save tells the repository not to decide it again
// (docs/design/locations.md, "Located by its references"). Both halves are
// wiring the rule's own tests cannot see: drop the draft's call and the
// operation is placed only after the sheet closes — or never, since the save
// opts out; drop the opt-out and a location the operator cleared comes back.

import 'dart:async';

import 'package:drift/native.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/export_service.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/location_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/operation/activities_view.dart';
import 'package:ham2k_logger/views/operation/operation_location_pin.dart';

import '../support/halo_test_support.dart';

const _parkControl = {
  'key': 'pota/activation',
  'label': 'Parks on the Air',
  'input': {'kind': 'refList', 'refType': 'pota'},
};

const _parkLocation = GridLocation(41.7135, -74.5278);

/// About 75 km from the park, in another square.
const _farAway = GridLocation(41.2, -73.8);

const _secondParkSuggestion = {
  'type': 'pota',
  'ref': 'US-0002',
  'label': 'POTA US-0002',
  'shortLabel': 'POTA US-0002',
  'name': 'Another Park',
  'lat': 41.95,
  'lon': -74.3,
  'allowsMultiple': true,
};

const _parkSuggestion = {
  'type': 'pota',
  'ref': 'US-0001',
  'label': 'POTA US-0001',
  'shortLabel': 'POTA US-0001',
  'name': 'Some Park',
  'lat': 41.7135,
  'lon': -74.5278,
  'allowsMultiple': true,
};

class _ParkExtensions extends ExtensionServiceWithFakeHost {
  final Future<OperationLocationResult> Function(GridLocation, double)? resolveLocation;

  _ParkExtensions(this.resolveLocation)
    : super(
        FakeExtensionHost({
          'activity:*:suggest': [
            {
              'key': 'pota',
              'ok': true,
              'value': [_parkSuggestion, _secondParkSuggestion],
            },
          ],
        }),
      );

  @override
  Future<ControlsResult> operationControls(Map<String, dynamic> operationData, {Map<String, dynamic>? qso}) async =>
      (controls: const <Map<String, dynamic>>[_parkControl], loadFailed: false);

  @override
  Future<Map<String, dynamic>> decorateRef(Map<String, dynamic> ref) async => ref;

  @override
  Future<OperationLocationResult> resolveOperationLocation(GridLocation fix, {required double accuracyMeters}) async =>
      await resolveLocation?.call(fix, accuracyMeters) ?? noOperationLocation;
}

Future<(HaLoServices, Operation)> _harness({
  LocationService? location,
  Future<OperationLocationResult> Function(GridLocation, double)? subdivisions,
  int qsoCount = 0,
  Map<String, dynamic> locationDetails = const {},
}) async {
  SharedPreferences.setMockInitialValues({});
  final settings = SettingsService(await SharedPreferences.getInstance());
  final services = HaLoServices(
    HaLoDatabase(NativeDatabase.memory()),
    settings,
    extensions: _ParkExtensions(subdivisions)..settings = settings,
    location: location,
  );
  // The row exists so the save has something to update; the sheet is handed
  // the bare shape the other activities tests use.
  final created = await services.operations.create(stationCall: 'N0DEV');
  return (services, Operation(uuid: created.uuid, data: {'refs': const [], ...locationDetails}, qsoCount: qsoCount));
}

Future<OperationSheetState> _pumpSheet(WidgetTester tester, HaLoServices services, Operation operation, {void Function(Operation)? onChanged}) async {
  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        home: Scaffold(
          body: OperationSheet(services: services, operation: operation, onOperationChanged: onChanged),
        ),
      ),
    ),
  );
  await _pumpFrames(tester);
  return tester.state<OperationSheetState>(find.byType(OperationSheet));
}

Future<OperationSheetState> _pumpSheetAndAddPark(WidgetTester tester, HaLoServices services, Operation operation, {void Function(Operation)? onChanged}) async {
  final sheet = await _pumpSheet(tester, services, operation, onChanged: onChanged);
  await tester.tap(find.text('POTA US-0001').first);
  await _pumpFrames(tester);
  return sheet;
}

/// Frames, not pumpAndSettle: once a park or a fix places the operation, the
/// sheet searches again from there, and that search's progress bar keeps
/// animating while it waits on I/O a fake-async test never completes.
Future<void> _pumpFrames(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a park added in the sheet places the operation, and the save keeps it', (tester) async {
    final (services, operation) = await tester.runAsync(_harness) as (HaLoServices, Operation);
    final sheet = await _pumpSheetAndAddPark(tester, services, operation);

    await tester.runAsync(sheet.saveAndClose);

    final stored = (await tester.runAsync(() => services.operations.get(operation.uuid)))!;
    expect(stored.location, _parkLocation);
    expect(stored.data['gridSource'], refsGridSource);
  });

  testWidgets('a location cleared after adding the park stays cleared when the sheet closes', (tester) async {
    final (services, operation) = await tester.runAsync(_harness) as (HaLoServices, Operation);
    Operation? draft;
    final sheet = await _pumpSheetAndAddPark(tester, services, operation, onChanged: (op) => draft = op);
    expect(draft!.location, _parkLocation, reason: 'placed on the draft, before anything is saved');

    // What the Location screen's cleared fields merge into the draft.
    sheet.updateOperation(Operation(uuid: operation.uuid, data: {...draft!.data, 'grid': null, 'gridSource': null, 'lat': null, 'lon': null}));
    await _pumpFrames(tester);
    await tester.runAsync(sheet.saveAndClose);

    final stored = (await tester.runAsync(() => services.operations.get(operation.uuid)))!;
    expect(stored.refs.single['ref'], 'US-0001');
    expect(stored.location, isNull);
  });

  group('a live GPS fix', () {
    const fix = GridLocation(41.713456789, -74.527812345);
    const kent = GridLocation(41.700, -71.525);
    const boundary = GridLocation(41.76083, -71.43);
    const providence = GridLocation(41.78, -71.43);
    Future<OperationLocationResult> rhodeIsland(GridLocation fix, double _) async {
      return (
        state: 'RI',
        county: switch (fix) {
          boundary => null,
          providence => 'Providence',
          _ => 'Kent',
        },
        candidates: fix == boundary
            ? const <OperationLocationCandidate>[(state: 'RI', county: 'Kent'), (state: 'RI', county: 'Providence')]
            : const <OperationLocationCandidate>[],
      );
    }

    testWidgets('places an operation being set up, rounded, and the pill shows its six-character square', (tester) async {
      GridPrecision.configure(GridPrecision.eight);
      addTearDown(GridPrecision.reset);
      final gps = FakeGpsLocation()..fix = fix;
      final (services, operation) = await tester.runAsync(() => _harness(location: gps)) as (HaLoServices, Operation);
      Operation? draft;
      final sheet = await _pumpSheet(tester, services, operation, onChanged: (op) => draft = op);

      expect(draft?.data['gridSource'], gpsGridSource);
      expect(draft!.data['lat'], 41.71346);
      expect(
        find.text(locationToGrid6(fix.latitude, fix.longitude)),
        findsOneWidget,
        reason: 'six characters at an eight-character Grid Precision: the blue says GPS',
      );
      expect(find.byIcon(gpsPillIcon), findsOneWidget, reason: 'the map-app dot, not a pin');

      await tester.runAsync(sheet.saveAndClose);
      final stored = (await tester.runAsync(() => services.operations.get(operation.uuid)))!;
      expect(stored.data['gridSource'], gpsGridSource);
    });

    testWidgets('saves GPS subdivisions for a new operation and includes them in upload ADIF', (tester) async {
      final gps = FakeGpsLocation()..fix = kent;
      final (services, operation) = await tester.runAsync(() => _harness(location: gps, subdivisions: rhodeIsland)) as (HaLoServices, Operation);
      Operation? draft;
      final sheet = await _pumpSheet(tester, services, operation, onChanged: (op) => draft = op);

      expect(draft!.data['grid'], gpsLocationData(kent)['grid']);
      expect(draft!.data['state'], 'RI');
      expect(draft!.data['county'], 'Kent');

      await tester.runAsync(sheet.saveAndClose);
      final stored = (await tester.runAsync(() => services.operations.get(operation.uuid)))!;
      expect(stored.data['state'], 'RI');
      expect(stored.data['county'], 'Kent');

      final adif = await tester.runAsync(() async {
        final extensions = ExtensionService();
        prepareExtensionServiceForTest(extensions);
        await extensions.start();
        final contact = await services.qsos.add(stored.uuid, {
          'their': {'call': 'W1AW'},
          'band': '20m',
          'mode': 'CW',
          'startAtMillis': DateTime.utc(2026, 7, 15, 12).millisecondsSinceEpoch,
        });
        final exports = ExportService(extensions: extensions, qsos: services.qsos, settings: services.settings);
        final records = await exports.adifRecordsByQso(stored, [contact], stationCall: 'N0DEV');
        return records[contact.uuid]!.join();
      });
      expect(adif, contains('<MY_STATE:2>RI'));
      expect(adif, contains('<MY_CNTY:7>RI,Kent'));
    });

    testWidgets('a sharper fix clears an inferred county when its radius crosses a county line', (tester) async {
      final gps = FakeGpsLocation()
        ..fix = kent
        ..accuracy = 400;
      final (services, operation) = await tester.runAsync(() => _harness(location: gps, subdivisions: rhodeIsland)) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheet(tester, services, operation, onChanged: (op) => draft = op);
      expect(draft!.data['county'], 'Kent');

      // The Pawtuxet River divides Warwick in Kent County from Cranston in
      // Providence County. Both sides of this fix's radius are in Rhode Island.
      gps.setFix(boundary, accuracy: 200);
      await _pumpFrames(tester);

      expect(draft!.location, boundary);
      expect(draft!.data['state'], 'RI');
      expect((draft!.data['county'] as String?) ?? '', isEmpty);
      final reviewGps = find.text(AppLocale.en.buildSync().operationLocationScreen.reviewGps);
      expect(reviewGps, findsOneWidget);

      gps.setFix(providence, accuracy: 5);
      await _pumpFrames(tester);

      expect(draft!.data['state'], 'RI');
      expect(draft!.data['county'], 'Providence');
      expect(reviewGps, findsNothing, reason: 'a resolved fix supersedes the earlier boundary options');
    });

    testWidgets('the setup GPS pill opens the county choices and keeps the chosen county', (tester) async {
      final gps = FakeGpsLocation()..fix = boundary;
      final (services, operation) = await tester.runAsync(() => _harness(location: gps, subdivisions: rhodeIsland)) as (HaLoServices, Operation);
      Operation? draft;
      final sheet = await _pumpSheet(tester, services, operation, onChanged: (op) => draft = op);
      expect(draft!.data['state'], 'RI');
      expect(draft!.data['county'], isNull, reason: 'the operator can leave County blank');

      final t = AppLocale.en.buildSync();
      await tester.tap(find.text(t.operationLocationScreen.reviewGps));
      await _pumpFrames(tester);
      expect(find.text('Kent, RI'), findsOneWidget);
      await tester.tap(find.text('Providence, RI'));
      await _pumpFrames(tester);
      await tester.tap(find.text(t.common.save));
      await _pumpFrames(tester);

      expect(draft!.location, boundary);
      expect(draft!.data['state'], 'RI');
      expect(draft!.data['county'], 'Providence');
      expect(draft!.data['gpsCounty'], isNull, reason: 'a choice is the operator’s stated county');
      await tester.runAsync(sheet.saveAndClose);
      final stored = (await tester.runAsync(() => services.operations.get(operation.uuid)))!;
      expect(stored.data['county'], 'Providence');
    });

    testWidgets('a GPS fix preserves state and county the operator already entered', (tester) async {
      final gps = FakeGpsLocation()..fix = kent;
      // An older client can edit the value without clearing its GPS metadata.
      const edited = {'state': 'MA', 'county': 'Bristol', 'gpsState': 'RI', 'gpsCounty': 'Kent'};
      final (services, operation) =
          await tester.runAsync(() => _harness(location: gps, subdivisions: rhodeIsland, locationDetails: edited)) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheet(tester, services, operation, onChanged: (op) => draft = op);

      expect(draft!.data['grid'], gpsLocationData(kent)['grid']);
      expect(draft!.data['state'], 'MA');
      expect(draft!.data['county'], 'Bristol');
    });

    testWidgets('a county the operator clears stays blank when a sharper fix arrives', (tester) async {
      final gps = FakeGpsLocation()
        ..fix = kent
        ..accuracy = 300;
      final (services, operation) = await tester.runAsync(() => _harness(location: gps, subdivisions: rhodeIsland)) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheet(tester, services, operation, onChanged: (op) => draft = op);
      expect(draft!.data['county'], 'Kent');

      await tester.tap(find.text(locationToGrid6(kent.latitude, kent.longitude)));
      await _pumpFrames(tester);
      final county = find.widgetWithText(TextField, 'Kent');
      await tester.ensureVisible(county);
      await tester.enterText(county, '');
      await tester.tap(find.text(AppLocale.en.buildSync().common.save));
      await _pumpFrames(tester);

      gps.setFix(const GridLocation(41.701, -71.525), accuracy: 5);
      await _pumpFrames(tester);
      expect(draft!.data['state'], 'RI');
      expect(draft!.data['county'], '');
    });

    testWidgets('a lookup for an earlier fix cannot put its county onto the improved fix', (tester) async {
      final earlier = Completer<OperationLocationResult>();
      final later = Completer<OperationLocationResult>();
      Future<OperationLocationResult> subdivisions(GridLocation fix, double _) => fix == kent ? earlier.future : later.future;
      final gps = FakeGpsLocation()
        ..fix = kent
        ..accuracy = 300;
      final (services, operation) = await tester.runAsync(() => _harness(location: gps, subdivisions: subdivisions)) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheet(tester, services, operation, onChanged: (op) => draft = op);

      expect(draft!.location, kent, reason: 'the grid is available before the county lookup finishes');
      gps.setFix(providence, accuracy: 5);
      later.complete((state: 'RI', county: 'Providence', candidates: const <OperationLocationCandidate>[]));
      await _pumpFrames(tester);
      expect(draft!.data['county'], 'Providence');

      earlier.complete((state: 'RI', county: null, candidates: [(state: 'RI', county: 'Kent'), (state: 'RI', county: 'Providence')]));
      await _pumpFrames(tester);
      expect(draft!.location, providence);
      expect(draft!.data['county'], 'Providence');
      expect(find.text(AppLocale.en.buildSync().operationLocationScreen.reviewGps), findsNothing);
    });

    // A log reopened somewhere else — at home, the day after — must not be
    // moved to wherever the device is now.
    testWidgets('leaves an operation that already has contacts unplaced', (tester) async {
      final gps = FakeGpsLocation()..fix = fix;
      final (services, operation) = await tester.runAsync(() => _harness(location: gps, qsoCount: 3)) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheet(tester, services, operation, onChanged: (op) => draft = op);

      expect(draft, isNull, reason: 'nothing was written to the draft');
    });

    // A park picked before the fix arrived stands against a fix taken
    // elsewhere — the operator's home on the way out — and the pill keeps
    // the park's own six characters.
    testWidgets('arriving away from the park the refs placed leaves the park', (tester) async {
      GridPrecision.configure(GridPrecision.eight);
      addTearDown(GridPrecision.reset);
      final gps = FakeGpsLocation();
      final (services, operation) = await tester.runAsync(() => _harness(location: gps)) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheetAndAddPark(tester, services, operation, onChanged: (op) => draft = op);
      expect(draft!.data['gridSource'], refsGridSource);

      gps.setFix(_farAway);
      await _pumpFrames(tester);

      expect(draft!.data['gridSource'], refsGridSource);
      final grid = locationToGrid6(_parkLocation.latitude, _parkLocation.longitude);
      expect(find.text(grid), findsWidgets, reason: 'six characters at an eight-character Grid Precision');
    });

    // At the park, the fix says where in it the station stands; the park's
    // published point only says where the park is.
    testWidgets('arriving at the park the refs placed replaces it', (tester) async {
      final gps = FakeGpsLocation();
      final (services, operation) = await tester.runAsync(() => _harness(location: gps)) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheetAndAddPark(tester, services, operation, onChanged: (op) => draft = op);
      expect(draft!.data['gridSource'], refsGridSource);

      gps.setFix(fix);
      await _pumpFrames(tester);

      expect(draft!.data['gridSource'], gpsGridSource);
    });

    // The common real path: the sheet opens, and the fix lands seconds later.
    testWidgets('arriving after the sheet opened is captured', (tester) async {
      final gps = FakeGpsLocation();
      final (services, operation) = await tester.runAsync(() => _harness(location: gps)) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheet(tester, services, operation, onChanged: (op) => draft = op);
      expect(draft, isNull);

      gps.setFix(fix);
      await _pumpFrames(tester);

      expect(draft?.data['gridSource'], gpsGridSource);
    });

    // A receiver with nothing to report yet can read exactly 0,0. Captured,
    // its JJ00aa locator places the station at Null Island although every
    // reader refuses the pair.
    testWidgets('a 0,0 reading is not captured', (tester) async {
      final gps = FakeGpsLocation();
      final (services, operation) = await tester.runAsync(() => _harness(location: gps)) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheet(tester, services, operation, onChanged: (op) => draft = op);

      gps.setFix(const GridLocation(0, 0));
      await _pumpFrames(tester);

      expect(draft, isNull);
    });

    // The service keeps its last position through a restart's `determining`
    // and a stream error. Read as live, it would place a new operation
    // wherever the device was hours ago.
    testWidgets('a remembered position is never captured', (tester) async {
      final gps = FakeGpsLocation()
        ..fix = fix
        ..statusOverride = LocationStatus.determining;
      final (services, operation) = await tester.runAsync(() => _harness(location: gps)) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheet(tester, services, operation, onChanged: (op) => draft = op);

      expect(draft, isNull);
    });

    // A device's first answer is often its worst: a cached position, a Wi-Fi
    // estimate. Stored once and never revisited, it would ship in every export.
    testWidgets('is refined by a more accurate one while the sheet is open, and never by a vaguer one', (tester) async {
      const better = GridLocation(41.72, -74.53);
      const worse = GridLocation(41.8, -74.6);
      final gps = FakeGpsLocation()
        ..fix = fix
        ..accuracy = 300;
      final (services, operation) = await tester.runAsync(() => _harness(location: gps)) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheet(tester, services, operation, onChanged: (op) => draft = op);
      expect(draft!.data['lat'], 41.71346);

      gps.setFix(better, accuracy: 10);
      await _pumpFrames(tester);
      expect(draft!.data['lat'], better.latitude, reason: 'a tighter fix replaces the one this session captured');

      gps.setFix(worse, accuracy: 50);
      await _pumpFrames(tester);
      expect(draft!.data['lat'], better.latitude, reason: 'a vaguer fix does not');
    });

    testWidgets('vaguer than half a kilometre is never stored', (tester) async {
      final gps = FakeGpsLocation()
        ..fix = fix
        ..accuracy = 2000;
      final (services, operation) = await tester.runAsync(() => _harness(location: gps)) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheet(tester, services, operation, onChanged: (op) => draft = op);

      expect(draft, isNull, reason: 'an IP estimate can name the wrong town');
    });

    // Clearing the location is the operator's answer. Captured again on the
    // next position update, it would be impossible to leave a new operation
    // unlocated while GPS is allowed.
    testWidgets('a location the operator cleared in the sheet stays cleared', (tester) async {
      final gps = FakeGpsLocation()..fix = fix;
      final (services, operation) = await tester.runAsync(() => _harness(location: gps)) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheet(tester, services, operation, onChanged: (op) => draft = op);
      expect(draft!.data['gridSource'], gpsGridSource);

      await tester.tap(find.text(locationToGrid6(fix.latitude, fix.longitude)));
      await _pumpFrames(tester);
      await tester.enterText(find.widgetWithText(TextField, gpsLocationData(fix)['grid'] as String), '');
      await tester.tap(find.text(AppLocale.en.buildSync().common.save));
      await _pumpFrames(tester);
      expect(draft!.location, isNull);

      gps.setFix(const GridLocation(41.72, -74.53), accuracy: 1);
      await _pumpFrames(tester);
      expect(draft!.location, isNull);
    });
  });

  // A park picked while a fix is live is checked against it (docs/design/
  // locations.md, "GPS or the reference"): at the park the fix stands; away
  // from it the operator chooses, since they may be on their way.
  group('picking a park with a live fix', () {
    final t = AppLocale.en.buildSync().activitiesView.gpsOrReference;
    Finder inDialog(String text) => find.descendant(of: find.byType(Dialog), matching: find.text(text));
    Future<OperationLocationResult> westchester(GridLocation _, double _) async =>
        (state: 'NY', county: 'Westchester', candidates: const <OperationLocationCandidate>[]);

    testWidgets('at the park, the fix stays the location and nothing is asked', (tester) async {
      final gps = FakeGpsLocation()..fix = const GridLocation(41.714, -74.528);
      final (services, operation) = await tester.runAsync(() => _harness(location: gps)) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheetAndAddPark(tester, services, operation, onChanged: (op) => draft = op);

      expect(find.text(t.title), findsNothing);
      expect(draft!.data['gridSource'], gpsGridSource);
    });

    testWidgets('away from the park, picking the park moves the location and keeps GPS-filled subdivisions', (tester) async {
      final gps = FakeGpsLocation()..fix = _farAway;
      final (services, operation) = await tester.runAsync(() => _harness(location: gps, subdivisions: westchester)) as (HaLoServices, Operation);
      Operation? draft;
      final sheet = await _pumpSheetAndAddPark(tester, services, operation, onChanged: (op) => draft = op);
      expect(find.text(t.title), findsOneWidget);
      expect(draft!.data['gridSource'], gpsGridSource, reason: 'nothing moves until the operator answers');
      expect(draft!.location, _farAway);
      expect(draft!.data['state'], 'NY');
      expect(draft!.data['county'], 'Westchester');

      await tester.tap(inDialog('POTA US-0001'));
      await _pumpFrames(tester);

      expect(draft!.data['gridSource'], refsGridSource);
      expect(draft!.location, _parkLocation);
      expect(draft!.data['state'], 'NY');
      expect(draft!.data['county'], 'Westchester');

      await tester.runAsync(sheet.saveAndClose);
      final stored = (await tester.runAsync(() => services.operations.get(operation.uuid)))!;
      expect(stored.location, _parkLocation);
      expect(stored.data['state'], 'NY');
      expect(stored.data['county'], 'Westchester');
    });

    testWidgets('away from the park, the operator keeps the fix', (tester) async {
      final gps = FakeGpsLocation()..fix = _farAway;
      final (services, operation) = await tester.runAsync(() => _harness(location: gps, subdivisions: westchester)) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheetAndAddPark(tester, services, operation, onChanged: (op) => draft = op);

      await tester.tap(inDialog(t.currentGps));
      await _pumpFrames(tester);

      expect(draft!.data['gridSource'], gpsGridSource);
      expect(draft!.data['lat'], _farAway.latitude);
      expect(draft!.data['state'], 'NY');
      expect(draft!.data['county'], 'Westchester');
    });

    testWidgets('away from the park, Live GPS keeps the fix and clears only inferred subdivisions', (tester) async {
      final gps = FakeGpsLocation()..fix = _farAway;
      final (services, operation) =
          await tester.runAsync(() => _harness(location: gps, subdivisions: westchester, locationDetails: {'state': 'NY'})) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheetAndAddPark(tester, services, operation, onChanged: (op) => draft = op);
      expect(draft!.data['gpsCounty'], 'Westchester');

      await tester.tap(inDialog(t.liveGps));
      await _pumpFrames(tester);

      expect(followsGps(draft!), isTrue);
      expect(draft!.location, _farAway);
      expect(draft!.data['state'], 'NY');
      expect(draft!.data['county'], isNull);
      expect(draft!.data['gpsCounty'], isNull);
    });
  });

  // The refs follow only the first park, so a second one in another square
  // would otherwise leave the operation in the first without anyone deciding.
  group('a second park in another square', () {
    final t = AppLocale.en.buildSync().activitiesView.gpsOrReference;
    Finder inDialog(String text) => find.descendant(of: find.byType(Dialog), matching: find.text(text));

    testWidgets('picked, it becomes the operator\'s own location, which the refs no longer move', (tester) async {
      final (services, operation) = await tester.runAsync(_harness) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheetAndAddPark(tester, services, operation, onChanged: (op) => draft = op);
      expect(draft!.data['gridSource'], refsGridSource);

      await tester.tap(find.text('POTA US-0002').first);
      await _pumpFrames(tester);
      expect(find.text(t.title), findsOneWidget);

      await tester.tap(inDialog('POTA US-0002'));
      await _pumpFrames(tester);

      expect(draft!.data['gridSource'], 'manual', reason: 'as refs, the next refs edit would put it back on the first park');
      expect(draft!.location, const GridLocation(41.95, -74.3));
    });

    testWidgets('dismissed, the first park stays', (tester) async {
      final (services, operation) = await tester.runAsync(_harness) as (HaLoServices, Operation);
      Operation? draft;
      await _pumpSheetAndAddPark(tester, services, operation, onChanged: (op) => draft = op);

      await tester.tap(find.text('POTA US-0002').first);
      await _pumpFrames(tester);
      await tester.tapAt(Offset.zero);
      await _pumpFrames(tester);

      expect(find.text(t.title), findsNothing);
      expect(draft!.data['gridSource'], refsGridSource);
      expect(draft!.location, _parkLocation);
    });
  });
}
