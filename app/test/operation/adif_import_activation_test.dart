// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The activation an ADIF file recorded, added to the operation it is imported
// into: decorated like a reference added by hand, in one bridge crossing for
// however many references the file carries.

import 'dart:convert';

import 'package:file_selector/file_selector.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/views/operation/adif_import_flow.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';

void main() {
  test('fifty references are decorated in ONE crossing, and land on the operation named', () async {
    // Awaited one at a time, each reference would wait out the one before it
    // — up to a ten-second budget apiece, while the operator watches the import.
    final host = FakeExtensionHost({
      'ref:potaActivation:null:decorateRef': (Object? args) => {...((args! as Map)['ref'] as Map), 'name': 'Park ${((args as Map)['ref'] as Map)['ref']}'},
    });
    final HaLoHarness(:services) = await makeHaLoServices(extensions: ExtensionServiceWithFakeHost(host));
    final created = await services.operations.create(stationCall: 'N0DEV');

    await addActivationToOperation(services, created, [
      for (var i = 0; i < 50; i++) {'type': 'potaActivation', 'ref': 'US-$i'},
    ]);

    // Saving the refs also re-titles the operation, in a batch of its own.
    final decorating = [
      for (final batch in host.batches)
        if (batch.first.method == 'decorateRef') batch,
    ];
    expect(decorating, hasLength(1));
    expect(decorating.single, hasLength(50));
    final saved = (await services.operations.get(created.uuid))!;
    expect([for (final ref in saved.refs) ref['name']], [for (var i = 0; i < 50; i++) 'Park US-$i']);
  });

  test('a reference the operation already carries is neither asked about nor added twice', () async {
    final host = FakeExtensionHost({
      'ref:potaActivation:null:decorateRef': (Object? args) => {...((args! as Map)['ref'] as Map), 'name': 'Decorated'},
    });
    final HaLoHarness(:services) = await makeHaLoServices(extensions: ExtensionServiceWithFakeHost(host));
    final created = await services.operations.create(stationCall: 'N0DEV');
    await services.operations.saveData(
      Operation(
        uuid: created.uuid,
        data: {
          ...created.data,
          'refs': [
            {'type': 'potaActivation', 'ref': 'US-1', 'name': 'Named by hand'},
          ],
        },
      ),
    );
    final current = (await services.operations.get(created.uuid))!;

    await addActivationToOperation(services, current, [
      {'type': 'potaActivation', 'ref': 'US-1'},
      {'type': 'potaActivation', 'ref': 'US-2'},
    ]);

    final decorating = [
      for (final batch in host.batches)
        if (batch.first.method == 'decorateRef') batch,
    ];
    expect(decorating.single, hasLength(1), reason: 'only the new reference is decorated');
    final saved = (await services.operations.get(created.uuid))!;
    expect([for (final ref in saved.refs) (ref['ref'], ref['name'])], [('US-1', 'Named by hand'), ('US-2', 'Decorated')]);
  });

  testWidgets('the summary names the program of each activation it offers to add', (tester) async {
    // Any hook that reads the file may tag a reference of its own type for the
    // operation. By its code alone it passes for the park the file names, and
    // ticking the box takes part in an activity nobody mentioned.
    final harness = await makeHaLoServices(
      stubs: {
        ...coreAdifReaderStubs,
        'adifImport:*:refsForRecords': [
          for (final type in ['potaActivation', 'w7abcLake'])
            {
              'key': type,
              'ok': true,
              'value': [
                {
                  'refs': [
                    {'type': type, 'ref': 'US-2072', 'for': 'operation'},
                  ],
                },
              ],
            },
        ],
      },
    );
    final operation = (await tester.runAsync(() => harness.services.operations.create(stationCall: 'N0DEV')))!;
    final file = XFile.fromData(utf8.encode('<EOH>\n<CALL:4>W1AW<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<EOR>\n'), path: 'log.adi');
    await pumpHaLo(
      tester,
      harness: harness,
      (services) => Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => importAdifFile(context, services: services, operation: operation, file: file),
            child: const Text('import'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('import'));
    for (var i = 0; i < 20 && find.byType(Dialog).evaluate().isEmpty; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
      await tester.pump(const Duration(milliseconds: 100));
    }

    expect(find.text(t.adifImport.activationFound(refs: 'POTA US-2072, W7ABCLAKE US-2072')), findsOneWidget);
  });
}
