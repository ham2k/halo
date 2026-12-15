// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The radios that speak Kenwood CAT: Kenwood's own, Elecraft's, and the QRP
// Labs, BG2FX, Lab599 and RGO rigs that answer the same protocol.

import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:halo_i18n/halo_i18n.dart';

import 'driver.dart';
import 'drivers/k3_codec.dart' show k3VoiceMemoryCount;
import 'drivers/kenwood_cat_codec.dart' show kxVoiceMemoryCount;
import 'drivers/kenwood_driver.dart';
import 'drivers/meter_calibration.dart' show meterInfoConfigKey;
import 'equipment.dart';
import 'equipment_brands.dart';
import 'equipment_registry.dart';
import 'transports/bluetooth_serial_transport.dart';
import 'transports/serial_transport.dart';

const _kenwoodSerialKey = 'kenwood-serial';
const _qmxSerialKey = 'qmx-serial';
const _fx4crSerialKey = 'fx4cr-serial';
const _qcxSerialKey = 'qcx-serial';
const _ts590sgSerialKey = 'ts590sg-serial';
const _ts480SerialKey = 'ts480-serial';
const _ts480hxSerialKey = 'ts480hx-serial';
const _ts2000SerialKey = 'ts2000-serial';
const _ts590sSerialKey = 'ts590s-serial';
const _ts890sSerialKey = 'ts890s-serial';
const _ts990sSerialKey = 'ts990s-serial';
const _elecraftSerialKey = 'elecraft-serial';
const _kx2SerialKey = 'kx2-serial';
const _kx3SerialKey = 'kx3-serial';
const _k3SerialKey = 'k3-serial';
const _k3sSerialKey = 'k3s-serial';
const _tx500SerialKey = 'tx500-serial';
const _tx500mpSerialKey = 'tx500mp-serial';
const _tx500mpBluetoothKey = 'tx500mp-bluetooth';
const _rgoOneSerialKey = 'rgo-one-serial';

/// RTS held high on Kenwood's own entries, which almost no other entry does:
/// a Kenwood's CAT port, its USB one included, takes RTS/CTS as its hardware
/// handshake, so held low it may tell the radio never to answer. A default
/// rather than an override, because an interface that keys PTT from RTS — a
/// Digirig — would transmit with it, and that is the operator's to switch
/// off. The QRP Labs, BG2FX, Elecraft, Lab599 and RGO rigs on the same
/// protocol are not Kenwoods and keep it low.
const _kenwoodRtsHigh = {serialRtsHighConfigKey: true};

/// Kenwood TS-590SG over its built-in USB port, at the 115200 its USB speed
/// menu ships on. The operator who reported it working had set 38400.
///
/// Keys CW through Kenwood's own padded `KY`. No voice memories: playing
/// them needs an optional voice unit the app cannot detect, and a play the
/// radio ignores reads as going out. The `IF` mode offset is left to be
/// learned — the report behind this entry did not record it.
const ts590sgModel = EquipmentModel(
  key: 'ts590sg',
  manufacturer: kenwoodBrand,
  category: kCategoryTransceiver,
  name: _ts590sgName,
  variants: [
    EquipmentVariant(
      key: _ts590sgSerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {..._kenwoodRtsHigh, 'baudRate': 115200},
      overrides: {
        KenwoodDriver.cwDialectKey: 'kenwood',
        KenwoodDriver.voiceDialectKey: '',
        KenwoodDriver.voiceMemoriesKey: 0,
        KenwoodDriver.dataModeKey: true,
        KenwoodDriver.dataSendKey: true,
        KenwoodDriver.passbandDialectKey: 'ts590sg',
        KenwoodDriver.antennaDialectKey: 'ts590',
        KenwoodDriver.receiveLevelsKey: true,
        KenwoodDriver.monitorDialectKey: 'ts590sg',
        meterInfoConfigKey: 'kenwood/ts-590s',
      },
      notes: _kenwoodSerialNotes,
    ),
  ],
);

String _ts590sgName() => t.settings.station.models.ts590sg;

/// Kenwood TS-480SAT over its RS-232 CAT port, through a cable such as a
/// Digirig, at the 9600 it was reported working on. Same keyer, voice and
/// `IF` reasoning as [ts590sgModel]. Its keys are `ts480`, not `ts480sat`:
/// a configured node stores its variant's key, and a rename orphans it.
const ts480Model = EquipmentModel(
  key: 'ts480',
  manufacturer: kenwoodBrand,
  category: kCategoryTransceiver,
  name: _ts480Name,
  variants: [
    EquipmentVariant(
      key: _ts480SerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {..._kenwoodRtsHigh, 'baudRate': KenwoodDriver.defaultBaudRate},
      overrides: {..._ts480Overrides, meterInfoConfigKey: 'kenwood/ts-480sat'},
      notes: _kenwoodSerialNotes,
    ),
  ],
);

/// The TS-480HX: the SAT's CAT, at 200 W. A model of its own because its
/// power meter's full scale, and its `PC` ceiling, are twice the SAT's.
const ts480hxModel = EquipmentModel(
  key: 'ts480hx',
  manufacturer: kenwoodBrand,
  category: kCategoryTransceiver,
  name: _ts480hxName,
  variants: [
    EquipmentVariant(
      key: _ts480hxSerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {..._kenwoodRtsHigh, 'baudRate': KenwoodDriver.defaultBaudRate},
      overrides: {..._ts480Overrides, meterInfoConfigKey: 'kenwood/ts-480hx', 'maxWatts': 200},
      notes: _kenwoodSerialNotes,
    ),
  ],
);

const _ts480Overrides = {
  KenwoodDriver.cwDialectKey: 'kenwood',
  KenwoodDriver.voiceDialectKey: '',
  KenwoodDriver.voiceMemoriesKey: 0,
  KenwoodDriver.antennaDialectKey: 'twoPort',
  KenwoodDriver.receiveLevelsKey: true,
  KenwoodDriver.monitorDialectKey: 'ts480',
};

String _ts480Name() => t.settings.station.models.ts480;

String _ts480hxName() => t.settings.station.models.ts480hx;

/// Kenwood TS-2000 over its RS-232 CAT port, at the 9600 its menu ships on.
/// Reads frequency, mode and transmit state like any Kenwood, its `IF`
/// layout learned rather than declared — it is the TS-2000-era one the
/// driver exists to tell apart — its meters, and its `ML` monitor level on
/// the range Hamlib gives it, unverified on a radio. Nothing else is pinned:
/// no report has confirmed its `KY` takes the TS-590's padding, or which
/// of its receive commands match the TS-480's.
const ts2000Model = EquipmentModel(
  key: 'ts2000',
  manufacturer: kenwoodBrand,
  category: kCategoryTransceiver,
  name: _ts2000Name,
  variants: [
    EquipmentVariant(
      key: _ts2000SerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {..._kenwoodRtsHigh, 'baudRate': KenwoodDriver.defaultBaudRate},
      overrides: {
        KenwoodDriver.cwDialectKey: '',
        KenwoodDriver.voiceDialectKey: '',
        KenwoodDriver.voiceMemoriesKey: 0,
        KenwoodDriver.monitorDialectKey: 'ts480',
        meterInfoConfigKey: 'kenwood/ts-2000',
      },
      notes: _kenwoodSerialNotes,
    ),
  ],
);

String _ts2000Name() => t.settings.station.models.ts2000;

/// Kenwood TS-590S, TS-890S and TS-990S over their USB ports, at 115200 —
/// the rate the TS-590SG's USB menu ships on, taken for these until a
/// report says otherwise. Written from Kenwood's PC control command
/// references, not from a radio: frequency, mode and transmit state as any
/// Kenwood, the `IF` layout learned, their meters, and their `ML` monitor
/// (`MO0` the TS-890S's and TS-990S's switch). Nothing else is pinned, as
/// on [ts2000Model]: no report has confirmed their keyer, receive levels,
/// filters or antennas.
const ts590sModel = EquipmentModel(
  key: 'ts590s',
  manufacturer: kenwoodBrand,
  category: kCategoryTransceiver,
  name: _ts590sName,
  variants: [
    EquipmentVariant(
      key: _ts590sSerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {..._kenwoodRtsHigh, 'baudRate': 115200},
      overrides: {..._unreportedKenwoodOverrides, KenwoodDriver.monitorDialectKey: 'ts590s', meterInfoConfigKey: 'kenwood/ts-590s'},
      notes: _kenwoodSerialNotes,
    ),
  ],
);

/// See [ts590sModel].
const ts890sModel = EquipmentModel(
  key: 'ts890s',
  manufacturer: kenwoodBrand,
  category: kCategoryTransceiver,
  name: _ts890sName,
  variants: [
    EquipmentVariant(
      key: _ts890sSerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {..._kenwoodRtsHigh, 'baudRate': 115200},
      overrides: {..._unreportedKenwoodOverrides, KenwoodDriver.monitorDialectKey: 'ts890', meterInfoConfigKey: 'kenwood/ts-890s'},
      notes: _kenwoodSerialNotes,
    ),
  ],
);

/// See [ts590sModel]. 200 W, as the TS-480HX's.
const ts990sModel = EquipmentModel(
  key: 'ts990s',
  manufacturer: kenwoodBrand,
  category: kCategoryTransceiver,
  name: _ts990sName,
  variants: [
    EquipmentVariant(
      key: _ts990sSerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {..._kenwoodRtsHigh, 'baudRate': 115200},
      overrides: {..._unreportedKenwoodOverrides, KenwoodDriver.monitorDialectKey: 'ts990', meterInfoConfigKey: 'kenwood/ts-990s', 'maxWatts': 200},
      notes: _kenwoodSerialNotes,
    ),
  ],
);

const _unreportedKenwoodOverrides = {KenwoodDriver.cwDialectKey: '', KenwoodDriver.voiceDialectKey: '', KenwoodDriver.voiceMemoriesKey: 0};

String _ts590sName() => t.settings.station.models.ts590s;

String _ts890sName() => t.settings.station.models.ts890s;

String _ts990sName() => t.settings.station.models.ts990s;

/// Any radio speaking Kenwood CAT over a serial port — the Kenwood line, and
/// equally the SDR front-ends that implement the same protocol. Elecraft is
/// named separately ([elecraftGenericModel]), because that line answers at a
/// rate this one's default would miss.
///
/// Written from published CAT references rather than from a capture, and
/// proven since against a QRP Labs QMX (see [qmxModel]), an Elecraft KX2 and
/// KX3 (see [kx2Model]) and a Kenwood TS-590SG and TS-480 (see
/// [ts590sgModel]). The one field the references disagree
/// about — where the mode sits inside the `IF` status packet — is learned
/// from the radio at runtime instead of assumed, because a wrong offset would
/// report a plausible wrong mode forever rather than failing. See
/// kenwood_driver.dart.
const kenwoodGenericModel = EquipmentModel(
  key: 'kenwood-generic',
  manufacturer: kenwoodBrand,
  category: kCategoryTransceiver,
  name: _kenwoodGenericName,
  variants: [
    EquipmentVariant(
      key: _kenwoodSerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      // No keyer until a developer names a dialect: the line disagrees on
      // both (`KY` padded or not, `PB` with a list to open or not), and
      // the catalogue does not know which Kenwood this is.
      defaultConfig: {..._kenwoodRtsHigh, 'baudRate': KenwoodDriver.defaultBaudRate, voiceMemoriesConfigKey: 0},
      notes: _kenwoodSerialNotes,
    ),
  ],
);

String _kenwoodGenericName() => t.settings.station.models.kenwoodGeneric;

List<Map<String, dynamic>> _kenwoodSerialNotes() => [
  {
    'type': 'markdown',
    'collapsible': true,
    'title': t.settings.station.troubleshootingNotes,
    'text':
        '**${t.settings.station.kenwoodTroubleshootingTitle}**\n\n'
        '${t.settings.station.kenwoodTroubleshooting}',
  },
];

/// QRP Labs QMX, which speaks Kenwood CAT over its USB serial port.
///
/// Pins the `IF` mode offset [KenwoodDriver] would otherwise spend the first
/// seconds of every connection learning — this radio's layout is known. The
/// session still checks it against the radio, so a wrong entry here is caught
/// rather than believed.
const qmxModel = EquipmentModel(
  key: 'qmx',
  manufacturer: qrpLabsBrand,
  category: kCategoryTransceiver,
  name: _qmxName,
  variants: [
    EquipmentVariant(
      key: _qmxSerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {'baudRate': KenwoodDriver.defaultBaudRate},
      overrides: {
        KenwoodDriver.ifModeOffsetKey: 27,
        // hamlib keys a QMX through the Elecraft-shaped `KY`, but no QRP
        // Labs document says so, and it has no voice memories.
        KenwoodDriver.cwDialectKey: '',
        KenwoodDriver.voiceDialectKey: '',
        KenwoodDriver.voiceMemoriesKey: 0,
      },
      notes: _kenwoodSerialNotes,
    ),
  ],
);

String _qmxName() => t.settings.station.models.qmx;

/// BG2FX FX-4CR, which speaks Kenwood CAT over its USB serial port.
///
/// Its own entry rather than a line in the Kenwood generic's notes because
/// the brand gives away the protocol no more than the QMX's does, and
/// because a hardware report would otherwise file this radio under Kenwood.
///
/// Everything but the rate is the QMX's, which is where the entry comes
/// from — operators run this radio on [qmxModel] and it answers, so the `IF`
/// layout is the one pinned there. No QRP-Labs-style keyer either: nothing
/// published names a dialect for this radio, and it has no voice memories.
///
/// The rate is the one field no report establishes: those operators were on
/// the QMX entry's 9600 unless they changed it. A mismatch here is answered
/// with silence rather than an error, which is why it sits in the prefill
/// the operator can change and not in the overrides they cannot.
const fx4crModel = EquipmentModel(
  key: 'fx4cr',
  manufacturer: 'BG2FX',
  category: kCategoryTransceiver,
  name: _fx4crName,
  variants: [
    EquipmentVariant(
      key: _fx4crSerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {'baudRate': 115200},
      overrides: {KenwoodDriver.ifModeOffsetKey: 27, KenwoodDriver.cwDialectKey: '', KenwoodDriver.voiceDialectKey: '', KenwoodDriver.voiceMemoriesKey: 0},
      notes: _kenwoodSerialNotes,
    ),
  ],
);

String _fx4crName() => t.settings.station.models.fx4cr;

/// QRP Labs QCX, QCX+ and QCX-mini, which speak Kenwood CAT over a
/// USB-serial cable of the operator's own.
///
/// Everything but the rate is the QMX's: a QCX-mini has run on the QMX entry
/// with its `IF` mode offset declared and never contradicted. The rate is the
/// QCX line's 38400, which that operator had to change the QMX entry's 9600
/// to — a mismatch is answered with silence rather than an error.
const qcxModel = EquipmentModel(
  key: 'qcx',
  manufacturer: qrpLabsBrand,
  category: kCategoryTransceiver,
  name: _qcxName,
  variants: [
    EquipmentVariant(
      key: _qcxSerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {'baudRate': 38400},
      overrides: {KenwoodDriver.ifModeOffsetKey: 27, KenwoodDriver.cwDialectKey: '', KenwoodDriver.voiceDialectKey: '', KenwoodDriver.voiceMemoriesKey: 0},
      notes: _kenwoodSerialNotes,
    ),
  ],
);

String _qcxName() => t.settings.station.models.qcx;

/// Any Elecraft transceiver over its serial port, such as a K2. The K3, K3S,
/// KX2, KX3 and K4 have entries of their own.
///
/// Elecraft speaks Kenwood CAT, so this shares [KenwoodDriver] with
/// [kenwoodGenericModel]. It exists as its own entry because an operator
/// looks for the name on the front of their radio, and because the whole
/// line answers at 38400 rather than the Kenwood default of 9600 — a
/// mismatch there is answered with silence, not an error.
const elecraftGenericModel = EquipmentModel(
  key: 'elecraft-generic',
  manufacturer: elecraftBrand,
  category: kCategoryTransceiver,
  name: _elecraftGenericName,
  variants: [
    EquipmentVariant(
      key: _elecraftSerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      // No keyer until a developer names a dialect — a K4 plays through
      // `PB`/`DA`, a K3 with a KDVR3 through switch taps, and the entry
      // cannot tell them apart.
      defaultConfig: {'baudRate': _elecraftBaudRate, voiceMemoriesConfigKey: 0},
      overrides: {KenwoodDriver.passbandDialectKey: 'elecraft'},
      notes: _elecraftSerialNotes,
    ),
  ],
);

/// Elecraft KX2 and KX3 — the two rigs the Elecraft pairing is proven
/// against, both reported working on Windows and the KX3 on macOS too.
///
/// Each pins the `IF` mode offset [KenwoodDriver] would otherwise spend the
/// first seconds of every connection learning; 27 is what both radios were
/// observed to use. The session still checks it against the radio, so a
/// wrong entry here is caught rather than believed. The generic Elecraft
/// entry pins nothing — the rest of the line has not been seen.
const kx2Model = EquipmentModel(
  key: 'kx2',
  manufacturer: elecraftBrand,
  category: kCategoryTransceiver,
  name: _kx2Name,
  variants: [
    EquipmentVariant(
      key: _kx2SerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {'baudRate': _elecraftBaudRate},
      overrides: {
        KenwoodDriver.ifModeOffsetKey: 27,
        KenwoodDriver.cwDialectKey: 'elecraft',
        KenwoodDriver.voiceDialectKey: 'kx',
        KenwoodDriver.voiceMemoriesKey: kxVoiceMemoryCount,
        KenwoodDriver.passbandDialectKey: 'elecraft',
        KenwoodDriver.monitorDialectKey: 'elecraft',
        // Two fifteen-second messages, per the owner's manual.
        voiceCeilingConfigKey: 15,
      },
      notes: _elecraftSerialNotes,
    ),
  ],
);

/// See [kx2Model] — the same radio family, the same settings.
const kx3Model = EquipmentModel(
  key: 'kx3',
  manufacturer: elecraftBrand,
  category: kCategoryTransceiver,
  name: _kx3Name,
  variants: [
    EquipmentVariant(
      key: _kx3SerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {'baudRate': _elecraftBaudRate},
      overrides: {
        KenwoodDriver.ifModeOffsetKey: 27,
        KenwoodDriver.cwDialectKey: 'elecraft',
        KenwoodDriver.voiceDialectKey: 'kx',
        KenwoodDriver.voiceMemoriesKey: kxVoiceMemoryCount,
        KenwoodDriver.passbandDialectKey: 'elecraft',
        KenwoodDriver.monitorDialectKey: 'elecraft',
        // Two fifteen-second messages, per the owner's manual.
        voiceCeilingConfigKey: 15,
      },
      notes: _elecraftSerialNotes,
    ),
  ],
);

/// Elecraft K3, over its RS-232 port or a USB adapter, or a bridge to either.
///
/// Written from Elecraft's K3S/K3/KX3/KX2 Programmer's Reference (rev. G5)
/// and the K3S Owner's Manual (rev. A1), not from a capture. The `IF` layout
/// is the KX3's, so the mode offset is pinned at 27, and checked against the
/// radio like every pinned offset. CW through Elecraft's `KY`; the voice
/// keyer is the KDVR3's M1-M4, which the session drops when `OM;` says no
/// KDVR3 is fitted, as it drops the antenna ports the radio's modules do not
/// provide (kenwood_k3.dart).
const k3Model = EquipmentModel(
  key: 'k3',
  manufacturer: elecraftBrand,
  category: kCategoryTransceiver,
  name: _k3Name,
  // CAT plays M1-M4 and records nothing: the KDVR3 records only from the
  // front panel, and a PTT pressed before REC transmits instead.
  recordingHelp: _k3RecordingHelp,
  variants: [
    EquipmentVariant(
      key: _k3SerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {'baudRate': _elecraftBaudRate},
      overrides: _k3Overrides,
      notes: _elecraftSerialNotes,
    ),
  ],
);

/// The K3S: the K3's command set, with a USB port of its own. An entry of
/// its own so an operator finds the name on the front of the radio.
const k3sModel = EquipmentModel(
  key: 'k3s',
  manufacturer: elecraftBrand,
  category: kCategoryTransceiver,
  name: _k3sName,
  recordingHelp: _k3RecordingHelp,
  variants: [
    EquipmentVariant(
      key: _k3sSerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {'baudRate': _elecraftBaudRate},
      overrides: _k3Overrides,
      notes: _elecraftSerialNotes,
    ),
  ],
);

const _k3Overrides = {
  KenwoodDriver.ifModeOffsetKey: 27,
  KenwoodDriver.k3Key: true,
  KenwoodDriver.cwDialectKey: 'elecraft',
  KenwoodDriver.voiceDialectKey: 'k3',
  KenwoodDriver.voiceMemoriesKey: k3VoiceMemoryCount,
  KenwoodDriver.passbandDialectKey: 'elecraft',
  KenwoodDriver.antennaDialectKey: 'k3',
  KenwoodDriver.monitorDialectKey: 'elecraft',
};

/// The rate every Elecraft CAT menu ships on, and the one all three field
/// reports connected at. Not [KenwoodDriver.defaultBaudRate], which is the
/// Kenwood line's 9600.
const _elecraftBaudRate = 38400;

String _elecraftGenericName() => t.settings.station.models.elecraftGeneric;

String _k3Name() => t.settings.station.models.k3;

String _k3sName() => t.settings.station.models.k3s;

/// The KDVR3 procedure, from the K3S Owner's Manual (rev. A1, p. 31) and the
/// KDVR3 installation manual (rev. C, p. 14). Shared by the K3 and K3S.
String _k3RecordingHelp() => t.settings.radio.voiceMessages.recordHelpK3;

String _kx2Name() => t.settings.station.models.kx2;

String _kx3Name() => t.settings.station.models.kx3;

List<Map<String, dynamic>> _elecraftSerialNotes() => [
  {
    'type': 'markdown',
    'collapsible': true,
    'title': t.settings.station.troubleshootingNotes,
    'text':
        '**${t.settings.station.elecraftTroubleshootingTitle}**\n\n'
        '${t.settings.station.elecraftTroubleshooting}',
  },
];

/// Lab599 TX-500, over a CAT cable of the operator's own (Lab599's AD-502,
/// or a LiNK500's) at the 9600 the radio ships on.
///
/// Written from Lab599's getting-started guide and its CAT protocol
/// reference, rev. 3, not from a capture. The radio
/// offers two CAT protocols in its menu, and the session tells them apart by
/// `ID;` — see [KenwoodModeDialect.lab599]. No keyer, no voice memories and
/// no `DA`: none is in that reference.
const tx500Model = EquipmentModel(
  key: 'tx500',
  manufacturer: lab599Brand,
  category: kCategoryTransceiver,
  name: _tx500Name,
  variants: [
    EquipmentVariant(
      key: _tx500SerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {'baudRate': KenwoodDriver.defaultBaudRate},
      overrides: _lab599Overrides,
      notes: _lab599Notes,
    ),
  ],
);

/// Lab599 TX-500MP — the same protocol as [tx500Model], answering `ID505;`
/// instead of `ID500;` on LAB599. Over USB through a LiNK500MP or an AD-511
/// cable, or over Bluetooth through a LiNK500MP: Classic Bluetooth in its
/// Mode 3, on a computer, where it pairs as two serial ports and CAT is one
/// of them, and Bluetooth LE in its Mode 4 (the derived `tx500mp-ble`). It can mix its
/// GPS receiver's NMEA into the CAT channel, which the session drops — see
/// `AsciiCatFramer.dropsNmea`. Lab599's other interface, the LiNK500 for any
/// radio, carries CAT over USB only; its Bluetooth reaches the TNC.
const tx500mpModel = EquipmentModel(
  key: 'tx500mp',
  manufacturer: lab599Brand,
  category: kCategoryTransceiver,
  name: _tx500mpName,
  variants: [
    EquipmentVariant(
      key: _tx500mpSerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {'baudRate': KenwoodDriver.defaultBaudRate},
      overrides: _lab599Overrides,
      notes: _lab599Notes,
    ),
    EquipmentVariant(
      key: _tx500mpBluetoothKey,
      driver: KenwoodDriver(),
      transport: BluetoothSerialTransport(),
      defaultConfig: {'baudRate': KenwoodDriver.defaultBaudRate},
      overrides: _lab599Overrides,
      notes: _lab599Notes,
    ),
  ],
);

const _lab599Overrides = {
  KenwoodDriver.modeDialectKey: 'lab599',
  KenwoodDriver.cwDialectKey: '',
  KenwoodDriver.voiceDialectKey: '',
  KenwoodDriver.voiceMemoriesKey: 0,
  'maxWatts': 10,
  meterInfoConfigKey: 'lab599/tx500',
};

String _tx500Name() => t.settings.station.models.tx500;

String _tx500mpName() => t.settings.station.models.tx500mp;

/// On iOS only the Bluetooth LE pairing is offered (an iPhone has no serial
/// port), so the notes there are that one connection's, Mode 4 first.
List<Map<String, dynamic>> _lab599Notes() => [
  {
    'type': 'markdown',
    'collapsible': true,
    'title': t.settings.station.troubleshootingNotes,
    'text':
        '**${t.settings.station.lab599TroubleshootingTitle}**\n\n'
        '${!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS ? t.settings.station.lab599TroubleshootingIos : t.settings.station.lab599Troubleshooting}',
  },
];

/// RGO ONE V6, LZ2JR's HF kit, over its USB port: a virtual COM port the
/// radio's own microcontroller presents, which answers at any rate the host
/// opens it at. Menu 22's speed is the rear TTL CAT port's alone.
///
/// Frequency, mode, transmit, power, the S-meter and CW keying have been run
/// on a radio, the S-meter against the radio's own display. The rest is
/// written from the RGO ONE V6 CAT manual, v1.05 (firmware 1.11), and the
/// V6 operating manual, rev. 1.01A — not from a capture. The radio calls its
/// CAT "TS-480SAT compatible (modified)", answers `ID006;`, and offers LSB,
/// USB, CW and CW-R. Its CAT manual still gives the TS-480's `MD` codes for
/// FM, AM and a data mode, so the Kenwood table stands until a report says
/// the radio refuses them, and the `IF` layout is learned like any TS-480's.
/// CW through Kenwood's padded `KY`, which the manual gives as the TS-480's.
/// No voice keyer: its `PB` plays the four CW messages, answering a
/// three-digit queue no dialect here reads. 50 W is its `PC` ceiling.
///
/// RTS and DTR stay low, unlike [_kenwoodRtsHigh]'s Kenwoods: menus 32 and
/// 33 make this port's DTR a CW key and its RTS a PTT line — which is also
/// why its notes are its own: the Kenwoods' tell the operator to hold RTS
/// high.
///
/// Its calibration file scales only the S-meter. `RM` numbers its meters
/// differently from a Kenwood (`0` power, `1` ALC, `2` SWR, `3` COMP), and
/// what `SM0;` reads keyed is unpublished, so the transmit meters wait for a
/// bench capture rather than read a Kenwood's meter as another.
const rgoOneModel = EquipmentModel(
  key: 'rgo-one',
  manufacturer: 'RGO',
  category: kCategoryTransceiver,
  name: _rgoOneName,
  variants: [
    EquipmentVariant(
      key: _rgoOneSerialKey,
      driver: KenwoodDriver(),
      transport: SerialTransport(),
      defaultConfig: {'baudRate': KenwoodDriver.defaultBaudRate},
      overrides: {
        KenwoodDriver.cwDialectKey: 'kenwood',
        KenwoodDriver.voiceDialectKey: '',
        KenwoodDriver.voiceMemoriesKey: 0,
        'maxWatts': 50,
        meterInfoConfigKey: 'rgo/rgo-one',
      },
      notes: _rgoOneNotes,
    ),
  ],
);

String _rgoOneName() => t.settings.station.models.rgoOne;

List<Map<String, dynamic>> _rgoOneNotes() => [
  {
    'type': 'markdown',
    'collapsible': true,
    'title': t.settings.station.troubleshootingNotes,
    'text':
        '**${t.settings.station.rgoTroubleshootingTitle}**\n\n'
        '${t.settings.station.rgoTroubleshooting}',
  },
];
