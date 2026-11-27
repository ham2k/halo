// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Linear amplifiers the app works over their own control port
// (docs/design/cat.md § Amplifiers).

import 'package:halo_i18n/halo_i18n.dart';

import 'drivers/spe_expert_driver.dart';
import 'equipment.dart';
import 'equipment_registry.dart';
import 'transports/serial_transport.dart';

const speBrand = 'SPE';

/// The 1.3K-FA, 1.5K-FA and 2K-FA, as one entry: they speak one protocol,
/// and each names itself in every status it sends (`AmplifierStatus.model`),
/// so nothing about the connection depends on which one it is — the 2K-FA's
/// extra heatsink and combiner readings come from its report, not from here.
/// The USB port, or the RS-232 one, at 115200 — the most they take, and what
/// SPE's own program and every client of theirs runs at. The amplifier
/// follows a slower port by itself, so it stays a prefill. Over a serial
/// bridge too, through the derived Serial over TCP pairing, but held on only
/// through its own port: a bridge's lines are the bridge's.
const speExpertModel = EquipmentModel(
  key: 'spe-expert',
  category: kCategoryAmplifier,
  name: _speExpertName,
  suggestedName: _speExpertNodeName,
  manufacturer: speBrand,
  variants: [
    EquipmentVariant(
      key: 'spe-expert-serial',
      driver: SpeExpertDriver(),
      transport: SerialTransport(),
      defaultConfig: {'baudRate': 115200},
      notes: _speSerialNotes,
    ),
  ],
);

/// All three in the name, so the Add dialog's search finds "2K" or "1.5K".
String _speExpertName() => t.settings.station.models.speExpert;

String _speExpertNodeName() => t.settings.station.models.speExpertNode;

List<Map<String, dynamic>> _speSerialNotes() => [
  {'type': 'markdown', 'collapsible': true, 'title': t.settings.station.troubleshootingNotes, 'text': t.settings.station.speExpertNotes},
];
