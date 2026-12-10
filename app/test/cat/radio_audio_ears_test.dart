// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A radio's ears in the computer's mixer, when it is SO2R's switcher
// (docs/design/cat.md § The SO2R switcher): what each route's gains become.

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/audio/radio_audio.dart';
import 'package:ham2k_logger/services/cat/so2r_audio.dart';

void main() {
  test('each ear takes the radio\'s level, and an ear it is not in takes none', () {
    final ears = <String, So2rEar>{'a': So2rEar.left, 'b': So2rEar.right, 'c': So2rEar.muted, 'd': So2rEar.both};
    final audio = RadioAudio(outputs: () => const [], level: (radio) => 0.5, volume: () => 0.8, ear: (radio) => ears[radio]);
    expect(audio.gainsFor('a'), (0.4, 0.0));
    expect(audio.gainsFor('b'), (0.0, 0.4));
    expect(audio.gainsFor('c'), (0.0, 0.0));
    expect(audio.gainsFor('d'), (0.4, 0.4));
    // With no switcher, a radio is in both ears at its level.
    expect(audio.gainsFor('none'), (0.4, 0.4));
  });

  // A balance turns the far ear down and keeps the near one at the radio's level: moved towards
  // one ear, the radio must never get louder there, or centring it again would sound quieter.
  test('a balance turns the far ear down, and never the near one up', () {
    final balances = {'left': -0.5, 'right': 1.0, 'centre': 0.0};
    final audio = RadioAudio(outputs: () => const [], level: (radio) => 0.5, volume: () => 0.8, balance: (radio) => balances[radio] ?? 0);
    final (left, right) = audio.gainsFor('left');
    expect(left, 0.4);
    expect(right, closeTo(0.2, 1e-9));
    expect(audio.gainsFor('right'), (0.0, 0.4));
    expect(audio.gainsFor('centre'), (0.4, 0.4));
  });

  // SO2R's switcher decides which ears a radio is in; the balance only shades within that.
  test("a balance never puts a radio in an ear SO2R's switcher took it out of", () {
    final audio = RadioAudio(outputs: () => const [], level: (radio) => 0.5, volume: () => 0.8, ear: (radio) => So2rEar.left, balance: (radio) => 1);
    expect(audio.gainsFor('a'), (0.0, 0.0));
  });
}
