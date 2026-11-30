// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The last two names take one join and each before them another, so a
// language can word them apart: one join for all would read "A & B & C".

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';

void main() {
  test('names join with the last two paired and the ones before set apart', () {
    expect(joinList([]), '');
    expect(joinList(['WSJT-X']), 'WSJT-X');
    expect(joinList(['N1MM+', 'WSJT-X']), 'N1MM+ & WSJT-X');
    expect(joinList(['N1MM+', 'WSJT-X', 'JTDX']), 'N1MM+, WSJT-X & JTDX');
    expect(joinList(['A', 'B', 'C', 'D']), 'A, B, C & D');
  });
}
