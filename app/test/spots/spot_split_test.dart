// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A spot whose comment says the station listens up is a split contact
// (docs/design/logging-fields.md § Split): picked as a plain one, the operator
// would call on the DX's own frequency, where the DX is not listening.

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/views/operation/spots_panel.dart';

Map<String, dynamic> _spot({required String label, String mode = 'SSB', double freq = 14195}) => {
  'their': {'call': 'VP8A'},
  'freq': freq,
  'band': '20m',
  'mode': mode,
  'spot': {'timeInMillis': 0, 'source': 'cluster', 'label': label},
};

void main() {
  test('UP 5 is heard on the spot and worked 5 kHz up', () {
    final qso = suggestedQsoFromSpot(_spot(label: 'QSX UP 5'));
    expect(qso['freq'], 14200);
    expect((qso['their'] as Map)['freq'], 14195);
  });

  test('a bare UP in CW is a kHz up', () {
    final qso = suggestedQsoFromSpot(_spot(label: 'UP', mode: 'CW', freq: 14025));
    expect((qso['freq'], (qso['their'] as Map)['freq']), (14026, 14025));
  });

  test('a spot with no UP is worked where it is', () {
    final qso = suggestedQsoFromSpot(_spot(label: 'CQ DX'));
    expect(qso['freq'], 14195);
    expect((qso['their'] as Map).containsKey('freq'), isFalse);
  });
}
