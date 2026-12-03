// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The station calls an extension is handed. An operation in app-polo's shape
// keeps its first call in `stationCall` and the others beside it, and an
// extension reads `stationCall` alone: every hook call goes through the host's
// args filter, which joins them.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';

import '../support/fake_extension_host.dart';

const _source = [
  {'hookKey': 'pota'},
];

const _polo = <String, dynamic>{
  'stationCall': 'K8ERS',
  'stationCallPlusArray': ['W8BKS'],
  'allStationCalls': 'K8ERS, W8BKS',
  'stationCallPlus': 'K8ERS+1',
};

({ExtensionService service, List<Map<String, dynamic>> calls}) _capturingSelfSpots() {
  final calls = <Map<String, dynamic>>[];
  final host = FakeExtensionHost({
    'spots:pota:postSelfSpot': (Object? args) {
      calls.add((args as Map).cast<String, dynamic>());
      return {'ok': true};
    },
  });
  return (service: ExtensionServiceWithFakeHost(host), calls: calls);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test("a self-spot names every call of an operation in app-polo's shape", () async {
    final captured = _capturingSelfSpots();

    await captured.service.sendSpot(sources: _source, operation: _polo, freq: 14062, mode: 'CW');

    final operation = captured.calls.single['operation'] as Map;
    expect(operation['stationCall'], 'K8ERS, W8BKS');
    expect(operation.keys.toSet().intersection(poloStationCallKeys.toSet()), isEmpty);
  });

  test('a self-spot leaves out a call taken off the air', () async {
    // The spot call is the first call alone once W8BKS is off. Beside
    // app-polo's other calls, that reads as both of them again, and the
    // spot claims an operator who has gone.
    final captured = _capturingSelfSpots();

    await captured.service.sendSpot(
      sources: _source,
      operation: {
        ..._polo,
        stationCallsOffKey: ['W8BKS'],
      },
      freq: 14062,
      mode: 'CW',
    );

    expect((captured.calls.single['operation'] as Map)['stationCall'], 'K8ERS');
  });
}
