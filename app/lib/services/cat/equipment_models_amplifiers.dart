// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Linear amplifiers the app works over their own control port
// (docs/design/cat.md § Amplifiers).

import 'package:halo_i18n/halo_i18n.dart';

import 'drivers/elecraft_amp_driver.dart';
import 'drivers/spe_expert_driver.dart';
import 'equipment.dart';
import 'equipment_brands.dart';
import 'equipment_registry.dart';
import 'transports/serial_transport.dart';
import 'transports/tcp_transport.dart';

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

/// The KPA1500 over its USB port, which is a serial port to the computer, or over its TCP
/// server. 38400 is a prefill: the amplifier takes 4800 to 230400, set in its SERIAL SPEED HOST
/// menu. The TCP server takes one client at a time.
const kpa1500Model = EquipmentModel(
  key: 'elecraft-kpa1500',
  category: kCategoryAmplifier,
  name: _kpa1500Name,
  suggestedName: _kpa1500Name,
  manufacturer: elecraftBrand,
  variants: [
    EquipmentVariant(
      key: 'elecraft-kpa1500-serial',
      driver: ElecraftAmpDriver(ElecraftAmp.kpa1500),
      transport: SerialTransport(),
      defaultConfig: {'baudRate': 38400},
      notes: _kpa1500Notes,
    ),
    EquipmentVariant(
      key: 'elecraft-kpa1500-tcp',
      driver: ElecraftAmpDriver(ElecraftAmp.kpa1500, overNetwork: true),
      // Its own key: the serial variant's `port` is the port picker.
      transport: TcpTransport(portConfigKey: 'tcpPort'),
      defaultConfig: {'tcpPort': 1500},
      notes: _kpa1500Notes,
    ),
  ],
);

/// The KPA500 over its PC serial port, at the 38400 its PC port can be set to: 4800 to 38400.
const kpa500Model = EquipmentModel(
  key: 'elecraft-kpa500',
  category: kCategoryAmplifier,
  name: _kpa500Name,
  suggestedName: _kpa500Name,
  manufacturer: elecraftBrand,
  variants: [
    EquipmentVariant(
      key: 'elecraft-kpa500-serial',
      driver: ElecraftAmpDriver(ElecraftAmp.kpa500),
      transport: SerialTransport(),
      defaultConfig: {'baudRate': 38400},
      notes: _kpa500Notes,
    ),
  ],
);

String _kpa1500Name() => t.settings.station.models.kpa1500;

String _kpa500Name() => t.settings.station.models.kpa500;

List<Map<String, dynamic>> _kpa1500Notes() => [
  {'type': 'markdown', 'collapsible': true, 'title': t.settings.station.troubleshootingNotes, 'text': t.settings.station.kpa1500Notes},
];

List<Map<String, dynamic>> _kpa500Notes() => [
  {'type': 'markdown', 'collapsible': true, 'title': t.settings.station.troubleshootingNotes, 'text': t.settings.station.kpa500Notes},
];
