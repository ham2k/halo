// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/services/connectivity_service.dart';
import 'package:ham2k_logger/views/operation/spots_panel.dart';

import '../support/halo_test_support.dart';

class _SpotSource extends ExtensionServiceWithFakeHost {
  _SpotSource(this.board);

  List<Map<String, dynamic>> board;
  int fetches = 0;
  Object? failWith;

  @override
  Future<({List<Map<String, dynamic>> items, List<String> succeeded, List<String> unreachable, List<String> failed})> getSpots() async {
    fetches++;
    if (failWith case final failure?) throw failure;
    return (items: board, succeeded: const ['test'], unreachable: const <String>[], failed: const <String>[]);
  }
}

Map<String, dynamic> _spot(String call, double freq) => {
  'their': {'call': call},
  'freq': freq,
  'band': '20m',
  'mode': 'SSB',
  'refs': const <Map<String, dynamic>>[],
  'spot': {'timeInMillis': nowMillis() - 60000, 'source': 'test'},
  'hookKey': 'test',
};

Future<HaLoHarness> _showPanel(WidgetTester tester, _SpotSource source) async {
  final harness = await makeHaLoServices(extensions: source);
  await harness.settings.setSpottingFilters({'bandFilter': 'any', 'modeFilter': 'any'});
  final operation = await OperationsRepository(harness.db).create(stationCall: 'N0CALL', userTitle: 'Test Op');
  final visible = ValueNotifier(true);
  addTearDown(visible.dispose);
  await pumpHaLo(
    tester,
    (services) => Scaffold(
      body: SpotsPanel(operation: operation, services: services, logRevision: 'r1', visible: visible),
    ),
    harness: harness,
    size: const Size(390, 844),
    theme: buildHaLoTheme(Brightness.light),
  );
  await settleFrames(tester);
  return harness;
}

final _spotsList = find.descendant(of: find.byType(RefreshIndicator), matching: find.byType(Scrollable));

String? _notRefreshed(HaLoHarness harness) => harness.services.statusBar.items.where((item) => item.key == 'spots:not-refreshed').singleOrNull?.text;

Future<void> _unmount(WidgetTester tester) async {
  // The board owns the automatic refresh subscription while the panel is
  // mounted; the test binding's timer check runs after this.
  await tester.pumpWidget(const SizedBox());
  await tester.pump();
}

void main() {
  // A filtered board too short to scroll must take the pull a longer one
  // does: on a phone the pull is the refresh people reach for. The populated
  // board's scroll controller turns off the always-scrollable default, which
  // is the trap this guards.
  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    for (final initiallyEmpty in [false, true]) {
      testWidgets('${platform.name}: pulling a ${initiallyEmpty ? 'no-results' : 'short populated'} board fetches fresh spots', (tester) async {
        final source = _SpotSource(initiallyEmpty ? [] : [_spot('K1ABC', 14250), _spot('W2DEF', 14260)]);
        final harness = await makeHaLoServices(extensions: source);
        await harness.settings.setSpottingFilters({'bandFilter': 'any', 'modeFilter': 'any'});
        final operation = await OperationsRepository(harness.db).create(stationCall: 'N0CALL', userTitle: 'Test Op');
        final visible = ValueNotifier(true);
        addTearDown(visible.dispose);
        await pumpHaLo(
          tester,
          (services) => Scaffold(
            body: SpotsPanel(operation: operation, services: services, logRevision: 'r1', visible: visible),
          ),
          harness: harness,
          size: const Size(390, 844),
          theme: buildHaLoTheme(Brightness.light),
        );
        await settleFrames(tester);
        expect(source.fetches, 1);
        if (!initiallyEmpty) {
          expect(find.text('K1ABC'), findsOneWidget);
          expect(find.text('W2DEF'), findsOneWidget);
        }

        final spotsList = find.descendant(of: find.byType(RefreshIndicator), matching: find.byType(Scrollable));
        expect(spotsList, findsOneWidget);
        expect(
          tester.state<ScrollableState>(spotsList).position.maxScrollExtent,
          0,
          reason: 'the board must fit without scrolling, or this no longer tests the trap',
        );
        source.board = [_spot('W3GHI', 14270)];
        await tester.drag(spotsList, const Offset(0, 350));
        await settleFrames(tester);

        expect(source.fetches, 2, reason: 'pulling requests fresh spots without waiting for the automatic refresh');
        expect(find.text('W3GHI'), findsOneWidget);
        expect(find.text('K1ABC'), findsNothing);

        // Unmount before the test binding checks timers: the board owns the
        // automatic refresh subscription while this panel is mounted.
        await tester.pumpWidget(const SizedBox());
        await tester.pump();
      }, variant: TargetPlatformVariant.only(platform));
    }
  }

  // A refresh that brings nothing back has learned nothing about the bands:
  // the spots already on the board are what the operator is working from, and
  // the failure belongs in the status bar, not in place of the list.
  testWidgets('a failed refresh keeps the board and says so in the status bar, until one succeeds', (tester) async {
    final source = _SpotSource([_spot('K1ABC', 14250)]);
    final harness = await _showPanel(tester, source);
    expect(find.text('K1ABC'), findsOneWidget);

    source.failWith = Exception('cluster down');
    await tester.drag(_spotsList, const Offset(0, 350));
    await settleFrames(tester);

    expect(source.fetches, 2, reason: 'without the failed fetch this proves nothing');
    expect(find.text('K1ABC'), findsOneWidget, reason: 'the failure says nothing about the band, so its spots stand');
    expect(find.byIcon(resolveIconName('refresh')), findsOneWidget, reason: 'the refresh button is how the operator tries again');
    expect(_notRefreshed(harness), contains('cluster down'));

    source.failWith = null;
    source.board = [_spot('W3GHI', 14270)];
    await tester.drag(_spotsList, const Offset(0, 350));
    await settleFrames(tester);

    expect(find.text('W3GHI'), findsOneWidget);
    expect(_notRefreshed(harness), isNull, reason: 'a message that outlives the failure reports one that is over');
    await _unmount(tester);
  });

  testWidgets('a failed first fetch says why in the list, which can still be pulled', (tester) async {
    final source = _SpotSource([])..failWith = Exception('cluster down');
    await _showPanel(tester, source);
    expect(find.textContaining('cluster down'), findsWidgets, reason: 'an empty board after a failure is not "no spots match"');
    expect(find.text('No spots match your filters'), findsNothing);

    source.failWith = null;
    source.board = [_spot('W3GHI', 14270)];
    await tester.drag(_spotsList, const Offset(0, 350));
    await settleFrames(tester);
    expect(find.text('W3GHI'), findsOneWidget);
    await _unmount(tester);
  });

  // The pull is the same request as the refresh button, so an offline skip
  // must answer it the same way; the offline icon elsewhere is no answer.
  testWidgets('a pull skipped for being offline says so', (tester) async {
    final source = _SpotSource([_spot('K1ABC', 14250)]);
    final harness = await _showPanel(tester, source);
    addTearDown(ConnectivityService.resetForTesting);
    for (var i = 0; i < ConnectivityService.probeFailureThreshold; i++) {
      ConnectivityService.reportProbe(reached: false);
    }
    expect(ConnectivityService.isOffline, isTrue, reason: 'without the offline state there is no skip to report');

    await tester.drag(_spotsList, const Offset(0, 350));
    await settleFrames(tester);

    expect(source.fetches, 1);
    expect(find.text('K1ABC'), findsOneWidget);
    expect(_notRefreshed(harness), 'No connection — spots were not refreshed');
    await _unmount(tester);
  });
}
