// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Everything in the catalogue that is not a transceiver: antenna switches,
// rotators, SO2R switchers, a plain antenna and key, and the WinKeyer.

import 'package:halo_i18n/halo_i18n.dart';

import 'drivers/antenna_driver.dart';
import 'drivers/antenna_genius_driver.dart';
import 'drivers/buddihex_codec.dart' show buddihexAccessPointHost, buddihexPort;
import 'drivers/buddihex_driver.dart';
import 'drivers/gs232_driver.dart';
import 'drivers/pstrotator_driver.dart';
import 'drivers/rotctld_driver.dart';
import 'drivers/winkeyer_driver.dart';
import 'drivers/key_driver.dart';
import 'drivers/midi_controller_driver.dart';
import 'drivers/gpsd_driver.dart';
import 'drivers/nmea_gps_driver.dart';
import 'drivers/otrsp_driver.dart';
import 'drivers/sierra_coax_driver.dart';
import 'drivers/simulated_amplifier_driver.dart';
import 'drivers/simulated_rotator_driver.dart';
import 'drivers/simulated_switch_driver.dart';
import 'equipment.dart';
import 'equipment_registry.dart';
import 'transports/none_transport.dart';
import 'transports/placeholder_transport.dart';
import 'transports/serial_transport.dart';
import 'transports/tcp_transport.dart';
import 'transports/udp_listen_transport.dart';
import 'transports/udp_transport.dart';

const _winkeyerSerialKey = 'winkeyer-serial';
const _antennaGeniusTcpKey = 'antenna-genius-tcp';
const _sierraCoaxSerialKey = 'sierra-coax-serial';
const _gs232aSerialKey = 'gs232a-serial';
const _gs232aTcpKey = 'gs232a-tcp';
const _pstRotatorUdpKey = 'pstrotator-udp';
const _rotctldTcpKey = 'rotctld-tcp';
const _buddihexUdpKey = 'buddihex-udp';

/// The placeholder transport's knobs, prefilled: its validators reject a
/// blank box (placeholder_transport.dart says why).
const _placeholderLinkDefaults = <String, dynamic>{'placeholderConnectDelay': 0, 'placeholderDropAfter': 0};

/// A rotator that isn't there — see simulated_rotator_driver.dart. A
/// development tool, offered only in developer mode
/// ([developmentToolModelKeys]).
const simulatedRotatorModel = EquipmentModel(
  key: 'simulated-rotator',
  category: kCategoryRotator,
  name: _simulatedRotatorName,
  suggestedName: _simulatedRotatorName,
  variants: [
    EquipmentVariant(key: 'simulated-rotator', driver: SimulatedRotatorDriver(), transport: PlaceholderTransport(), defaultConfig: _placeholderLinkDefaults),
  ],
);

String _simulatedRotatorName() => t.settings.station.models.simulatedRotator;

/// An antenna switch that isn't there — see simulated_switch_driver.dart. A
/// development tool, offered only in developer mode
/// ([developmentToolModelKeys]).
const simulatedSwitchModel = EquipmentModel(
  key: 'simulated-switch',
  category: kCategoryAntennaSwitch,
  name: _simulatedSwitchName,
  suggestedName: _simulatedSwitchName,
  variants: [
    EquipmentVariant(
      key: 'simulated-switch',
      driver: SimulatedSwitchDriver(),
      transport: PlaceholderTransport(),
      defaultConfig: {
        ..._placeholderLinkDefaults,
        simulatedSwitchAntennasConfigKey: simulatedSwitchDefaultAntennas,
        simulatedSwitchRadiosConfigKey: simulatedSwitchDefaultRadios,
      },
    ),
  ],
);

String _simulatedSwitchName() => t.settings.station.models.simulatedSwitch;

/// An amplifier that isn't there — see simulated_amplifier_driver.dart. A
/// development tool, offered only in developer mode
/// ([developmentToolModelKeys]).
const simulatedAmplifierModel = EquipmentModel(
  key: 'simulated-amplifier',
  category: kCategoryAmplifier,
  name: _simulatedAmplifierName,
  suggestedName: _simulatedAmplifierName,
  variants: [
    EquipmentVariant(
      key: 'simulated-amplifier',
      driver: SimulatedAmplifierDriver(),
      transport: PlaceholderTransport(),
      defaultConfig: _placeholderLinkDefaults,
    ),
  ],
);

String _simulatedAmplifierName() => t.settings.station.models.simulatedAmplifier;

/// A 4O3A Antenna Genius, over the TCP protocol its Genius series shares.
///
/// In the searchable catalogue rather than [EquipmentModel.hiddenFromCatalog]
/// like the generic antenna and key nodes: it is a real product with a name
/// on the front, which is the distinction that flag draws. Its own note says
/// as much — "a real antenna switch added later belongs in the searchable
/// list like any other radio".
///
/// Found automatically: it announces itself over UDP broadcast on 9007, the
/// same port number its TCP API listens on. Address and port can always be
/// typed in as well — a switch on another subnet, or behind a router that
/// does not forward broadcasts, never announces.
const antennaGeniusModel = EquipmentModel(
  key: 'antenna-genius',
  category: kCategoryAntennaSwitch,
  name: _antennaGeniusName,
  manufacturer: '4O3A',
  variants: [
    EquipmentVariant(
      key: _antennaGeniusTcpKey,
      driver: AntennaGeniusDriver(),
      transport: TcpTransport(),
      defaultConfig: {'port': antennaGeniusDefaultPort, switchLayoutConfigKey: switchLayoutDevicePorts},
      discoverer: AntennaGeniusDiscoverer(typeKey: _antennaGeniusTcpKey),
    ),
  ],
);

String _antennaGeniusName() => t.settings.station.models.antennaGenius;

/// The Sierra Radio Systems CX-1 coax relay module, on the Device Control
/// Network.
///
/// No discoverer, and there cannot be one: the DCN is a serial bus with no
/// announcement of any kind. A module is found by picking its serial port
/// and telling the app which address its DIP switches are set to.
///
/// The serial port is either a USB-to-RS-485 dongle on the shared bus or the
/// module's own USB-C console jack; the addressed envelope this driver sends
/// works on both, so there is nothing to choose between them here.
const sierraCoaxModel = EquipmentModel(
  key: 'sierra-coax',
  category: kCategoryAntennaSwitch,
  name: _sierraCoaxName,
  manufacturer: 'Sierra Radio Systems',
  variants: [
    EquipmentVariant(
      key: _sierraCoaxSerialKey,
      driver: SierraCoaxDriver(),
      transport: SerialTransport(),
      // Fixed by the DCN specification, not a preference — so an override,
      // which also takes the baud picker out of the editor. Every module on
      // the bus runs at this rate and one that did not could not be on it.
      overrides: {'baudRate': sierraDcnBaudRate},
      defaultConfig: {sierraAddressConfigKey: sierraCoaxDefaultAddress, switchLayoutConfigKey: switchLayoutDevicePorts},
    ),
  ],
);

String _sierraCoaxName() => t.settings.station.models.sierraCoax;

/// A Yaesu GS-232A rotator interface — or any controller that emulates
/// one, which is most of them.
///
/// Over its own serial port, or over the network through a serial-to-TCP
/// bridge (ser2net, a remote station's port server): the protocol is the
/// same bytes either way, and a bridge has no standard port, so there is
/// nothing to prefill for it.
///
/// 9600 is a prefill rather than an override: the interface's speed is set
/// by DIP switch, anywhere from 150 to 9600 baud, and 9600 is what the
/// GS-232B and the emulators ship at.
const gs232aModel = EquipmentModel(
  key: 'gs232a',
  category: kCategoryRotator,
  name: _gs232aName,
  manufacturer: 'Yaesu',
  variants: [
    EquipmentVariant(
      key: _gs232aSerialKey,
      driver: Gs232Driver(),
      transport: SerialTransport(),
      defaultConfig: {'baudRate': 9600, rotatorAxesConfigKey: rotatorAxesAzimuth},
    ),
    EquipmentVariant(
      key: _gs232aTcpKey,
      driver: Gs232Driver(),
      // Its own key for the TCP port: the serial variant beside it has a
      // `port` too — the serial port's name, in a picker — and the editor
      // renders both variants' fields over one set of values.
      transport: TcpTransport(portConfigKey: 'tcpPort'),
      defaultConfig: {rotatorAxesConfigKey: rotatorAxesAzimuth},
    ),
  ],
);

String _gs232aName() => t.settings.station.models.gs232a;

/// PstRotator, YO3DMU's rotator control program, over its UDP Control port:
/// whatever controller PstRotator drives, from anywhere on the network.
///
/// 12000 is PstRotator's own default, and its answers come back on the port
/// after it, which this node listens on.
const pstRotatorModel = EquipmentModel(
  key: 'pstrotator',
  category: kCategoryRotator,
  name: _pstRotatorName,
  variants: [
    EquipmentVariant(
      key: _pstRotatorUdpKey,
      driver: PstRotatorDriver(),
      transport: UdpTransport(portConfigKey: 'udpPort', replyPortOffset: 1),
      defaultConfig: {'udpPort': 12000, rotatorAxesConfigKey: rotatorAxesAzimuth},
      notes: _pstRotatorNotes,
    ),
  ],
);

String _pstRotatorName() => t.settings.station.models.pstRotator;

/// The BuddiHex mast rotator: a WiFi controller on the MastWerks mast of
/// Buddipole's BuddiHex antenna, built from its project's open design. No
/// manufacturer: it is a build, not a product, like the rigctld bridge.
///
/// Prefilled with the address the controller has on the network it makes
/// for itself, which is where an operator first finds it, and its port. It
/// answers whichever port a command came from, so this node listens on one
/// the system picks.
const buddihexModel = EquipmentModel(
  key: 'buddihex',
  category: kCategoryRotator,
  name: _buddihexName,
  variants: [
    EquipmentVariant(
      key: _buddihexUdpKey,
      driver: BuddihexDriver(),
      transport: UdpTransport(portConfigKey: 'udpPort'),
      defaultConfig: {'host': buddihexAccessPointHost, 'udpPort': buddihexPort, rotatorAxesConfigKey: rotatorAxesAzimuth},
      notes: _buddihexNotes,
    ),
  ],
);

String _buddihexName() => t.settings.station.models.buddihex;

/// The controller answers nothing until this device is on its network or
/// it is on this device's, and its heading is magnetic until calibrated.
List<Map<String, dynamic>> _buddihexNotes() => [
  {'type': 'markdown', 'collapsible': true, 'title': t.settings.station.troubleshootingNotes, 'text': t.settings.station.buddihexTroubleshooting},
];

/// A Hamlib `rotctld` daemon: any rotator Hamlib has a backend for, and
/// PstRotator while its Gpredict tracker is selected. No manufacturer, like
/// the rigctld bridge.
const rotctldModel = EquipmentModel(
  key: 'rotctld',
  category: kCategoryRotator,
  name: _rotctldName,
  variants: [
    EquipmentVariant(
      key: _rotctldTcpKey,
      driver: RotctldDriver(),
      transport: TcpTransport(),
      defaultConfig: {'port': RotctldDriver.defaultPort, rotatorAxesConfigKey: rotatorAxesAzimuth},
      notes: _rotctldNotes,
    ),
  ],
);

String _rotctldName() => t.settings.station.models.rotctld;

List<Map<String, dynamic>> _rotctldNotes() => [
  {'type': 'markdown', 'collapsible': true, 'title': t.settings.station.troubleshootingNotes, 'text': t.settings.station.rotctldTroubleshooting},
];

/// PstRotator says nothing until UDP Control is on, and nothing while it has
/// no controller of its own: a node that never hears it needs to say where
/// to look.
List<Map<String, dynamic>> _pstRotatorNotes() => [
  {'type': 'markdown', 'collapsible': true, 'title': t.settings.station.troubleshootingNotes, 'text': t.settings.station.pstRotatorTroubleshooting},
];

const _antennaKey = 'antenna-none';
const _keyKey = 'key-none';

/// A generic antenna node — see [EquipmentModel.hiddenFromCatalog]. Offered
/// from the Add dialog's "Other Equipment" section, never its searchable
/// catalogue.
const antennaModel = EquipmentModel(
  key: 'antenna',
  category: kCategoryAntenna,
  name: _antennaModelName,
  hiddenFromCatalog: true,
  variants: [EquipmentVariant(key: _antennaKey, driver: AntennaDriver(), transport: NoneTransport())],
);

String _antennaModelName() => t.settings.station.models.antenna;

/// A generic CW key node — see [EquipmentModel.hiddenFromCatalog]. Offered
/// from the Add dialog's "Other Equipment" section, never its searchable
/// catalogue.
const keyModel = EquipmentModel(
  key: 'key',
  category: kCategoryKey,
  name: _keyModelName,
  hiddenFromCatalog: true,
  variants: [EquipmentVariant(key: _keyKey, driver: KeyDriver(), transport: NoneTransport())],
);

String _keyModelName() => t.settings.station.models.key;

/// A MIDI controller — see [EquipmentModel.hiddenFromCatalog]. Offered from
/// the Add dialog's "Other Equipment" section while `EXP MIDI` is on.
const midiControllerModel = EquipmentModel(
  key: 'midi-controller',
  category: kCategoryMidi,
  name: _midiControllerModelName,
  hiddenFromCatalog: true,
  variants: [EquipmentVariant(key: 'midi-controller-none', driver: MidiControllerDriver(), transport: NoneTransport())],
);

String _midiControllerModelName() => t.settings.station.models.midiController;

/// NMEA's own registered port, 10110: what the phone apps and serial servers
/// that share a GPS over the network offer first, where they let it be set.
const _nmeaNetworkPort = 10110;

/// Any GPS receiver speaking NMEA — see nmea_gps_driver.dart — over a serial
/// (USB) port, or over the network: a TCP port to connect to (a phone app,
/// a serial server), or datagrams pushed to a port here.
///
/// 9600 baud is a prefill rather than an override: it is what the u-blox
/// dongles most of these are built on send, but a SiRF puck sends 4800 and
/// some receivers are set faster, so the picker stays. The TCP port has its
/// own key, since `port` is the serial device's path.
const nmeaGpsModel = EquipmentModel(
  key: 'nmea-gps',
  category: kCategoryGps,
  name: _nmeaGpsModelName,
  hiddenFromCatalog: true,
  variants: [
    EquipmentVariant(key: 'nmea-gps-serial', driver: NmeaGpsDriver(), transport: SerialTransport(), defaultConfig: {'baudRate': 9600}),
    EquipmentVariant(
      key: 'nmea-gps-tcp',
      driver: NmeaGpsDriver(),
      transport: TcpTransport(portConfigKey: 'tcpPort'),
      defaultConfig: {'tcpPort': _nmeaNetworkPort},
    ),
    EquipmentVariant(key: 'nmea-gps-udp', driver: NmeaGpsDriver(), transport: UdpListenTransport(), defaultConfig: {udpListenPortConfigKey: _nmeaNetworkPort}),
  ],
);

String _nmeaGpsModelName() => t.settings.station.models.nmeaGps;

/// gpsd, on this computer by default — see gpsd_driver.dart. Its own entry
/// rather than a way of connecting a receiver: what the operator picks is a
/// program they run, and it is reached over TCP like the receiver's own
/// network entry, which the transport picker could not tell apart.
const gpsdModel = EquipmentModel(
  key: 'gpsd',
  category: kCategoryGps,
  name: _gpsdModelName,
  hiddenFromCatalog: true,
  variants: [
    EquipmentVariant(key: 'gpsd-tcp', driver: GpsdDriver(), transport: TcpTransport(), defaultConfig: {'host': 'localhost', 'port': gpsdDefaultPort}),
  ],
);

String _gpsdModelName() => t.settings.station.models.gpsd;

/// A K1EL Winkeyer over its own serial (USB) port — see winkeyer_driver.dart.
/// Offered from the Add dialog's "Other Equipment" rows beside a plain key,
/// which is where an operator looks for a key; its port speed is the
/// keyer's fixed 1200 baud, 2 stop bits, so neither is a field.
const winkeyerModel = EquipmentModel(
  key: 'winkeyer',
  manufacturer: 'K1EL',
  category: kCategoryKeyer,
  name: _winkeyerModelName,
  hiddenFromCatalog: true,
  variants: [
    EquipmentVariant(
      key: _winkeyerSerialKey,
      driver: WinkeyerDriver(),
      transport: SerialTransport(),
      // Overrides, not defaults: a default is only a prefill the Add form
      // may drop (1200 is not in the baud picker, and stopBits has no
      // field), while an override is merged into every target and takes
      // the baud picker off the form.
      overrides: {'baudRate': 1200, 'stopBits': 2},
      // The key port IS a prefill: the form must show the port the driver
      // will key, or the operator reads an empty picker while port 1 goes
      // out on the wire.
      defaultConfig: {winkeyerKeyPortConfigKey: '1'},
    ),
  ],
);

String _winkeyerModelName() => t.settings.station.models.winkeyer;

/// An OTRSP box's serial port: the spec's 9600 as a prefill, and RTS and DTR
/// held low whatever the operator ticks — OTRSP keys PTT on RTS and CW on
/// DTR, so a line held high is a transmitter keyed for as long as the port
/// is open.
const _otrspSerialDefaults = {'baudRate': otrspBaudRate};
const _otrspSerialOverrides = {serialRtsHighConfigKey: false, serialDtrHighConfigKey: false};

/// Any SO2R switcher speaking OTRSP (docs/design/cat.md § The SO2R
/// switcher), over its serial port or over TCP, which the spec allows since
/// v0.9 and names no port for — a software box such as GhostBox, or a
/// serial one behind a port server.
const otrspModel = EquipmentModel(
  key: 'otrsp',
  category: kCategorySo2rSwitch,
  name: _otrspName,
  variants: [
    EquipmentVariant(
      key: 'otrsp-serial',
      driver: OtrspDriver(),
      transport: SerialTransport(),
      defaultConfig: _otrspSerialDefaults,
      overrides: _otrspSerialOverrides,
    ),
    // Its own key for the TCP port, for the GS-232A's reason.
    EquipmentVariant(
      key: 'otrsp-tcp',
      driver: OtrspDriver(),
      transport: TcpTransport(portConfigKey: 'tcpPort'),
    ),
  ],
);

String _otrspName() => t.settings.station.models.otrsp;

/// The boxes that say they speak OTRSP, by name: each the generic entry's
/// serial pairing under the name on its front panel.
const so2rSwitchModels = [
  otrspModel,
  EquipmentModel(
    key: 'rigselect-pro',
    category: kCategorySo2rSwitch,
    name: _rigSelectProName,
    manufacturer: 'DX Engineering',
    variants: [
      EquipmentVariant(
        key: 'rigselect-pro-serial',
        driver: OtrspDriver(),
        transport: SerialTransport(),
        defaultConfig: _otrspSerialDefaults,
        overrides: _otrspSerialOverrides,
      ),
    ],
  ),
  EquipmentModel(
    key: 'yccc-so2r',
    category: kCategorySo2rSwitch,
    name: _ycccSo2rName,
    manufacturer: 'YCCC',
    variants: [
      EquipmentVariant(
        key: 'yccc-so2r-serial',
        driver: OtrspDriver(),
        transport: SerialTransport(),
        defaultConfig: _otrspSerialDefaults,
        overrides: _otrspSerialOverrides,
      ),
    ],
  ),
  EquipmentModel(
    key: 'so2rduino',
    category: kCategorySo2rSwitch,
    name: _so2rduinoName,
    variants: [
      EquipmentVariant(
        key: 'so2rduino-serial',
        driver: OtrspDriver(),
        transport: SerialTransport(),
        defaultConfig: _otrspSerialDefaults,
        overrides: _otrspSerialOverrides,
      ),
    ],
  ),
];

String _rigSelectProName() => t.settings.station.models.rigSelectPro;
String _ycccSo2rName() => t.settings.station.models.ycccSo2r;
String _so2rduinoName() => t.settings.station.models.so2rduino;
