// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Another station's spot of ours goes to the FYI area — once, and only when
// it is news: not our own self-spot, not one from before the operation was
// opened, and not a spot of anyone else.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/services/fyi_service.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/services/spots_service.dart';
import 'package:ham2k_logger/services/spotted_watch.dart';
import 'package:shared_preferences/shared_preferences.dart';

Map<String, dynamic> _spot(String call, {required String spotter, required int ageMinutes, double freq = 14025}) => {
  'their': {'call': call},
  'freq': freq,
  'hookKey': 'cluster',
  'spot': {
    'timeInMillis': nowMillis() - Duration(minutes: ageMinutes).inMilliseconds,
    'source': 'cluster',
    'sourceInfo': {'spotter': spotter},
  },
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test("a fresh spot of ours by another station is said once, on the set whose radio is there", () async {
    SharedPreferences.setMockInitialValues({});
    final radio = RadioService(await SharedPreferences.getInstance(), writeDelay: Duration.zero);
    radio.setVfo('vfoA', freq: 14025.3);
    var board = <Map<String, dynamic>>[];
    final spots = SpotsService(fetchSpots: () async => (items: board, succeeded: const ['cluster'], unreachable: const <String>[], failed: const <String>[]));
    addTearDown(spots.dispose);
    final fyi = FyiService();
    final operation = Operation(uuid: 'op', data: {'stationCall': 'N0DEV'});
    SpottedWatch(spots: spots, operation: () => operation, radio: radio, fyi: fyi).start();

    board = [
      _spot('N0DEV', spotter: 'N0DEV', ageMinutes: 1), // our own self-spot
      _spot('N0DEV', spotter: 'K1ABC', ageMinutes: 20), // from before: history
      _spot('W1XYZ', spotter: 'K1ABC', ageMinutes: 1), // someone else's
    ];
    await spots.refresh();
    expect(fyi.messages, isEmpty);

    board = [...board, _spot('N0DEV/P', spotter: 'w1aw', ageMinutes: 1)];
    await spots.refresh();
    final said = fyi.messages.single;
    expect(said.text, 'Spotted by W1AW on 14.025.0');
    expect(said.radio, 'A');

    // Fetched again, the same spot is not news again.
    fyi.clear(SpottedWatch.key);
    await spots.refresh();
    expect(fyi.messages, isEmpty);
  });
}
