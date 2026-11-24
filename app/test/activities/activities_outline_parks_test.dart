// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The operation sheet's nearby list gains the POTA parks whose OUTLINE is
// near, not just those whose point is: a trail's point can sit a state away
// from where it passes the operator. A typed search is answered by what it
// names, so it never asks.

import 'dart:async';

import 'package:flutter/material.dart'; // ignore: deprecated_member_use -- HALO-952 material_ui migration
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';

import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/outline_grid_service.dart';
import 'package:ham2k_logger/views/operation/activities_view.dart';

import '../support/halo_test_support.dart';

/// As the fan-out hands it over: the catalog's POTA, keyed `ham2k-pota`.
/// Without the stamp no control serves POTA once the controls load, and the
/// sheet only asks for outlines because its first search beats them.
const _potaControl = {
  'key': 'pota/activation',
  controlExtensionKeyField: 'ham2k-pota',
  'label': 'Parks on the Air',
  'input': {'kind': 'refList', 'refType': 'potaActivation'},
};

/// POTA running, suggesting nothing by its points.
class _PotaExtensions extends ExtensionServiceWithFakeHost {
  _PotaExtensions()
    : super(
        FakeExtensionHost({
          'activity:*:suggest': [
            {'key': 'ham2k-pota', 'ok': true, 'value': <Object>[]},
          ],
        }),
      );

  @override
  Future<ControlsResult> operationControls(Map<String, dynamic> operationData, {Map<String, dynamic>? qso}) async =>
      (controls: const [_potaControl], loadFailed: false);
}

/// The Appalachian Trail, 170 m from the operation by its outline — once
/// [bundle] completes, as a first download would.
class _Trail extends NoOutlineGrid {
  final asked = <double>[];
  final bundle = Completer<void>();

  @override
  Future<OutlineParks> parksNear(GridLocation center, double radiusKm, {GridLocation? measureFrom, Set<String> known = const {}}) async {
    asked.add(radiusKm);
    await bundle.future;
    return (
      distances: const <String, double?>{'US-4556': 0.17},
      found: const [
        {'type': 'potaActivation', 'ref': 'US-4556', 'shortLabel': 'POTA US-4556', 'name': 'Appalachian Trail', 'distance': 0.17, 'relevance': 1},
      ],
      settled: true,
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('the nearby list offers a park by its outline, and a typed search does not ask', (tester) async {
    final trail = _Trail();
    final HaLoHarness(:services) = await makeHaLoServices(extensions: _PotaExtensions(), outlineGrid: trail);
    final operation = Operation(uuid: 'op-1', data: const {'refs': [], 'grid': 'FN31ah'});

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: OperationSheet(services: services, operation: operation),
          ),
        ),
      ),
    );
    // Stepped, not settled: the progress bar runs for as long as the bundle
    // is pending.
    await tester.pump(const Duration(seconds: 1));

    // While the bundle downloads the sheet is still looking — not telling an
    // operator standing in the park that nothing is nearby.
    expect(find.text('POTA US-4556'), findsNothing);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);

    // However long the first download takes, the park joins when it is read:
    // nothing here is held up by it, so nothing gives up on it.
    await tester.pump(const Duration(seconds: 5));
    trail.bundle.complete();
    await tester.pumpAndSettle();
    expect(find.text('POTA US-4556'), findsOneWidget, reason: 'its point is nowhere near; its outline is');
    expect(find.byType(LinearProgressIndicator), findsNothing);
    expect(trail.asked, [OutlineGridService.nearbyRadiusKm]);

    await tester.enterText(find.byType(TextField).first, 'bear');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    expect(trail.asked, hasLength(1), reason: 'a typed search is answered by what it names, not by where the operator is');
  });
}
