// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Closing an operation takes this position off its serial-number series
// (docs/design/contests.md §5.8.1).

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/services/peer/peer_service.dart';
import 'package:ham2k_logger/views/operation_view.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../support/halo_test_support.dart';
import '../support/peer_network_fakes.dart';

void main() {
  setUpAll(initializeDateFormatting);

  testWidgets('closed with a logged contact open for editing, it leaves its series all the same', (tester) async {
    // The panel keeps a composed contact's number while an edit is open over
    // it. Closing the operation then, nothing else would let it go, and the
    // other positions would wait on this one, and skip its number, for good.
    tester.view.physicalSize = const Size(1000, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final harness = await makeHaLoServices();
    final db = harness.db;
    final outbox = PeerOutbox(db);
    final services = HaLoServices(
      db,
      harness.settings,
      extensions: harness.services.extensions,
      peerService: PeerService(
        db: db,
        outbox: outbox,
        operations: harness.services.operations,
        qsos: harness.services.qsos,
        localDeviceId: 'device-a',
        localDeviceName: 'Laptop',
        beaconPort: fakeBeaconPort,
        network: FakeLan().host().network,
      ),
    );
    await harness.settings.setExperimentEnabled('p2p', true);
    await harness.settings.setPeerSyncEnabled(true);
    await harness.settings.setProfileOperatorCall('default', 'KI2D');
    final operation = await services.operations.create(stationCall: 'KI2D');
    final qso = await services.qsos.add(operation.uuid, {
      'their': {'call': 'W1AW'},
      'band': '20m',
      'mode': 'SSB',
      'startAtMillis': 1000,
    });

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: OperationView(services: services, operationUuid: operation.uuid),
        ),
      ),
    );
    await tester.pumpAndSettle();
    LoggingControls panel() => tester.widget<LoggingControls>(find.byType(LoggingControls).first);
    tester.widget<QsoList>(find.byType(QsoList).first).onSelect(qso);
    await tester.pumpAndSettle();
    expect(panel().session.editingQso?.uuid, qso.uuid, reason: 'precondition');

    const descriptor = SequenceDescriptor(refType: 'cqwpx', field: 'ourSerial', key: 'cqwpx/serial');
    await services.serialClaims.claim(operation.uuid, descriptor.requestFor(qso));
    expect(services.serialClaims.localClaimsFor(operation.uuid), isNotEmpty, reason: 'precondition');

    await tester.pumpWidget(const SizedBox());
    final left = services.serialClaims.localClaimsFor(operation.uuid).isEmpty && services.serialClaims.idleLabels(operation.uuid).isEmpty;
    // Before the check: failing with the service up, the test would hang.
    // Not awaited: its sockets close on the test's clock, which only the
    // pump moves. For a minute: the lookup queue waits half of one for the
    // extensions, which this harness never starts.
    unawaited(services.peerService.setEnabled(false));
    for (var i = 0; i < 60; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(left, isTrue);
  });
}
