// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The amplifier a radio transmits through, as a Power field shows it
// (docs/design/cat.md § Amplifiers, "Output is estimated").

import 'package:halo_widgets/halo_widgets.dart' show AmplifierHookup;

import '../services/cat/cat_amplifier.dart';
import '../services/cat/cat_service.dart';
import '../services/cat/driver.dart' show AmplifierKey;
import '../services/cat/equipment.dart' show EquipmentStatus;

/// [amplifier] for the [AmplifierControls] beside a Power field; null for none in line.
AmplifierHookup? amplifierHookup(CatService cat, AmplifierInLine? amplifier) {
  final node = amplifier == null ? null : cat.nodeFor(amplifier.uuid);
  if (amplifier == null || node == null) return null;
  final status = amplifier.status;
  return AmplifierHookup(
    name: cat.displayNameFor(node),
    connected: cat.stateFor(node.uuid).status == EquipmentStatus.connected,
    operating: status?.operate,
    setting: (node.uuid, status?.model, status?.level, status?.band, status?.alarm),
    outputFor: (drive, band) => cat.outputPower(drive, amplifier, band: band),
    onOperate: () => cat.pressAmplifierKey(node.uuid, AmplifierKey.operate),
  );
}
