// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What an amplifier puts out for a given drive (docs/design/cat.md § Amplifiers,
// "Output is estimated").

import 'dart:math';

import 'equipment.dart';

/// A driver that can say what its amplifier puts out. Beside `EquipmentDriver` rather than in it:
/// one that cannot tell leaves the radio's own power standing.
abstract interface class AmplifierOutput {
  /// Whether the amplifier [status] describes works [band], in the app's names (`20m`). On any
  /// other, what the radio sends leaves by another connector, whatever the amplifier says.
  bool covers(String band, AmplifierStatus status);

  /// The output, in watts, for [drive] watts in, with the amplifier as [status] says it is: in
  /// operate, on its band and level. From published figures, never a reading.
  num outputFor(num drive, AmplifierStatus status);
}

/// 160 m to 6 m, which every amplifier here covers.
const amplifierHfAnd6m = {'160m', '80m', '60m', '40m', '30m', '20m', '17m', '15m', '12m', '10m', '6m'};

/// [drive] times [gain], rounded, and never past [limit]. Rounded because the gain is nominal: to
/// 5 W under 100, 50 W under 500 and 100 W above. Below 10 W it is to 1 W, so a QRP drive does
/// not round to nothing.
num amplifiedPower(num drive, {required num gain, required int limit}) {
  final watts = drive * gain;
  final step = switch (watts) {
    < 10 => 1,
    < 100 => 5,
    < 500 => 50,
    _ => 100,
  };
  return min(limit, max((watts / step).round() * step, drive));
}
