// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A park across several states asks the activator which one they are in, and
// the answer reaches the export as `US-4556@US-NY`. The traps: a park whose
// program never asked showing a marker that cannot be answered; an operation
// that already names its state asked again; a `state` left over from another
// reference counting as an answer; a pick that lands on the reference but
// not the operation, so the two disagree about the same station; and a
// malformed field from an extension taking a whole row down. The rule that
// keeps refs and operation agreeing is tested on its own in halo_core's
// state_from_refs_test; these pin that the sheet runs it.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/views/operation/activities_view.dart';

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const park = <String, dynamic>{
    'type': 'potaActivation',
    'ref': 'US-4556',
    'location': 'US-NY,US-PA',
    'locationChoices': ['NY', 'PA'],
  };

  group('refNeedsState', () {
    test('a park across several states needs one until a choice is picked', () {
      expect(refNeedsState(park), isTrue);
      expect(refNeedsState({...park, 'state': 'PA'}), isFalse);
    });

    test('a state that is not among the choices is no answer', () {
      expect(refNeedsState({...park, 'state': 'CT'}), isTrue);
    });

    test('one choice, or none, asks nothing', () {
      expect(refNeedsState(const {'type': 'potaActivation', 'ref': 'US-0001'}), isFalse);
      expect(
        refNeedsState(const {
          'type': 'potaActivation',
          'ref': 'US-0001',
          'locationChoices': ['NY'],
        }),
        isFalse,
      );
      expect(
        refLocationChoices(const {
          'type': 'potaActivation',
          'ref': 'US-0001',
          'locationChoices': ['NY'],
        }),
        isEmpty,
      );
    });
  });

  group('refPickedLocation', () {
    test('names the picked one as the program writes it, and how many there are', () {
      expect(refPickedLocation({...park, 'state': 'PA'}), (location: 'PA', count: 2));
      // Across a border the list keeps its countries, and so does the pick.
      expect(
        refPickedLocation({
          ...park,
          'location': 'US-WA,CA-BC',
          'locationChoices': ['WA', 'BC'],
          'state': 'BC',
        }),
        (location: 'CA-BC', count: 2),
      );
    });

    test('nothing to say until a state is picked, so the row keeps the whole list', () {
      expect(refPickedLocation(park), isNull);
      expect(activityRowDetail(park, pickedLocation: (location, count) => '$location of $count'), 'NY, PA');
    });

    test('counts the choices the menu offers, not the areas `location` happens to list', () {
      expect(refPickedLocation({...park, 'location': 'US-NY', 'state': 'NY'}), (location: 'NY', count: 2));
    });
  });

  test('a location or choices of the wrong shape are no location, never an error', () {
    // Extensions and synced data feed every row; one bad answer must not turn
    // the row into an error box.
    expect(
      activityRowDetail({
        'name': 'A Park',
        'location': ['US-NY'],
      }),
      'A Park',
    );
    expect(refLocationChoices({'locationChoices': 'NY,PA'}), isEmpty);
    expect(
      refPickedLocation({
        'location': 42,
        'locationChoices': ['NY', 'PA'],
        'state': 'NY',
      }),
      (location: 'NY', count: 2),
    );
  });

  group('locationForDisplay', () {
    test('areas of one country are listed without it, a space after each comma', () {
      expect(locationForDisplay('US-GA,US-NC,US-TN'), 'GA, NC, TN');
      expect(locationForDisplay('US-ME'), 'ME');
    });

    test('areas in different countries keep theirs, so the list still says which is which', () {
      expect(locationForDisplay('US-WA,CA-BC'), 'US-WA, CA-BC');
    });

    test('text that is not a list of areas is only spaced', () {
      // Another program's free-text location must not lose a word that
      // happens to contain a dash.
      expect(locationForDisplay('Sierra Nevada,Mono County'), 'Sierra Nevada, Mono County');
      expect(locationForDisplay('Kern-Tulare'), 'Kern-Tulare');
      // Uppercase codes that are not a country and a subdivision keep both
      // halves: an island group, a three-letter prefix.
      expect(locationForDisplay('NA-001'), 'NA-001');
      expect(locationForDisplay('KOO-WEE'), 'KOO-WEE');
    });
  });

  Future<List<Operation>> pumpSheet(WidgetTester tester, Map<String, dynamic> data, {List<Map<String, dynamic>> suggestions = const []}) async {
    final HaLoHarness(:services) = await makeHaLoServices(
      extensions: ExtensionServiceWithFakeHost(
        FakeExtensionHost({
          'activity:*:suggest': [
            {'key': 'pota', 'ok': true, 'value': suggestions},
          ],
        }),
      ),
    );
    final changes = <Operation>[];
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: OperationSheet(
              services: services,
              operation: Operation(uuid: 'op-123', data: data),
              onOperationChanged: changes.add,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return changes;
  }

  Finder rowFor(String reference) => find.ancestor(of: find.text(reference), matching: find.byType(ListTile));

  testWidgets('picking a state stores it on the park and as the operation\'s state', (tester) async {
    final changes = await pumpSheet(tester, {
      'state': 'CT',
      'county': 'Hartford',
      'refs': [park],
    });

    final alert = find.descendant(of: rowFor('US-4556'), matching: find.byIcon(MdiIcons.mapMarkerAlert));
    expect(alert, findsOneWidget);
    await tester.tap(alert);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(MenuItemButton, 'PA'));
    await tester.pumpAndSettle();

    final data = changes.last.data;
    expect(((data['refs'] as List).single as Map)['state'], 'PA');
    expect(data['state'], 'PA');
    // Hartford is a Connecticut county; kept beside PA it would name a place
    // that does not exist.
    expect(data['county'], isNull);
    expect(find.descendant(of: rowFor('US-4556'), matching: find.byIcon(MdiIcons.mapMarkerRadius)), findsOneWidget);
    expect(find.descendant(of: rowFor('US-4556'), matching: find.text('PA (out of 2 locations)')), findsOneWidget);
  });

  testWidgets('a park added to an operation that already names one of its states takes it without asking', (tester) async {
    final changes = await pumpSheet(
      tester,
      {'state': 'NY'},
      suggestions: [
        {...park, 'label': 'POTA US-4556: A Park', 'shortLabel': 'POTA US-4556'},
      ],
    );

    await tester.tap(find.text('POTA US-4556').first);
    await tester.pumpAndSettle();

    expect(((changes.last.data['refs'] as List).single as Map)['state'], 'NY');
    expect(find.byIcon(MdiIcons.mapMarkerAlert), findsNothing);
    expect(find.byIcon(MdiIcons.mapMarkerRadius), findsOneWidget);
  });

  testWidgets('confirming a GPS state on a park row makes it an operator entry', (tester) async {
    final changes = await pumpSheet(tester, {
      'state': 'NY',
      'gpsState': 'NY',
      'county': '',
      'refs': [
        {...park, 'state': 'NY'},
      ],
    });

    Future<void> pickState(String state) async {
      await tester.tap(find.descendant(of: rowFor('US-4556'), matching: find.byIcon(MdiIcons.mapMarkerRadius)));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(MenuItemButton, state));
      await tester.pumpAndSettle();
    }

    await pickState('NY');
    expect(changes.last.data['state'], 'NY');
    expect(changes.last.data['gpsState'], isNull);
    await pickState('PA');
    expect(changes.last.data['state'], 'PA');
    expect(changes.last.data['county'], '');
  });

  testWidgets('changing one park of a two-fer moves the other that answered alike', (tester) async {
    final changes = await pumpSheet(tester, {
      'state': 'NY',
      'refs': [
        {...park, 'state': 'NY'},
        {...park, 'ref': 'US-4557', 'state': 'NY'},
      ],
    });

    await tester.tap(find.descendant(of: rowFor('US-4556'), matching: find.byIcon(MdiIcons.mapMarkerRadius)));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(MenuItemButton, 'PA'));
    await tester.pumpAndSettle();

    expect([for (final ref in changes.last.data['refs'] as List) (ref as Map)['state']], ['PA', 'PA']);
  });

  testWidgets('a county named under no state survives the first pick', (tester) async {
    final changes = await pumpSheet(tester, {
      'county': 'Westchester',
      'refs': [park],
    });

    await tester.tap(find.byIcon(MdiIcons.mapMarkerAlert));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(MenuItemButton, 'NY'));
    await tester.pumpAndSettle();

    expect(changes.last.data['state'], 'NY');
    expect(changes.last.data['county'], 'Westchester');
  });

  testWidgets('a park with no state choices shows no marker', (tester) async {
    await pumpSheet(tester, {
      'refs': [
        {'type': 'potaActivation', 'ref': 'US-0001'},
      ],
    });
    expect(find.byIcon(MdiIcons.mapMarkerAlert), findsNothing);
    expect(find.byIcon(MdiIcons.mapMarkerRadius), findsNothing);
  });
}
