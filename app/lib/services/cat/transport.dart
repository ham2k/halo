// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Transports open connections and move bytes. They know nothing about what
// those bytes mean — that's a driver's job (see driver.dart, and the
// transport/driver split in docs/design/cat.md).

import 'dart:async';
import 'dart:typed_data';

/// Cancels an in-flight [EquipmentTransport.connect].
///
/// Dart has no `AbortController`, and `Socket.connect(..., timeout:)`
/// returns a future that can't be cancelled — so without an explicit token
/// a superseded attempt holds its socket for the whole handshake timeout.
/// app-polo's note on why that's not merely untidy: "some radios don't take
/// kindly to two overlapping connection attempts hitting them at once."
///
/// This is in `connect`'s signature from the first commit on purpose;
/// retrofitting it across every transport is what cost polo a hardening pass.
class CatCancelToken {
  final _completer = Completer<void>();

  bool get isCancelled => _completer.isCompleted;

  /// Completes when [cancel] is called, never with an error. Transports
  /// race this against their connect.
  Future<void> get whenCancelled => _completer.future;

  void cancel() {
    if (!_completer.isCompleted) _completer.complete();
  }
}

/// Thrown when an attempt is cancelled — by a newer connect, or by a
/// disconnect. Callers treat it as a clean exit, not a failure worth
/// reporting to the user.
class CatCancelledException implements Exception {
  const CatCancelledException();

  @override
  String toString() => 'Superseded by a newer connection attempt';
}

/// Marks a [EquipmentTransport.connect] failure that is about the equipment
/// rather than about this app: a rig switched off, a port another program
/// holds, a login the rig refuses. A transport must NOT use it for a failure
/// it cannot explain — `ErrorPolicy`'s `cat-equipment-unreachable` rule keeps
/// these out of the crash backend and off the operator's screen, so anything
/// tagged with it is silent by design.
abstract class CatUnreachable implements Exception {}

/// Why a serial port could not be opened, as far as the transport can tell.
///
/// Declared here rather than beside either transport because the two —
/// `serial_transport_io.dart` and `serial_transport_web.dart` — never compile
/// into the same binary, and [CatService] has to classify a failure from
/// whichever one it got. A shared type is what lets it do that with an `is`
/// test instead of matching a class name.
enum SerialFailure {
  /// Nothing is at that port: unplugged since it was picked, or a path that
  /// named something else entirely.
  missing,

  /// Another program holds it — WSJT-X, fldigi and rigctld are the usual
  /// three, and the one an operator is least likely to guess at.
  busy,

  /// The OS refused: a macOS sandbox without the `device.serial`
  /// entitlement, a Web Serial grant revoked, a Linux user outside `dialout`.
  denied,

  /// The port opened, but RTS or DTR read back somewhere other than where the
  /// node holds it — hardware flow control another program left on, or a
  /// driver that would not set the line. Refused rather than kept, because
  /// on a Digirig that line is PTT.
  lines,

  /// A USB device no serial driver claims — a chip the Android library does
  /// not know by its USB ids, or not a serial device at all. Fixed by picking
  /// a USB chip driver, not by checking the cable.
  unsupported,

  /// The port's worker is stuck in its driver from an earlier attempt, and
  /// another open would only block another thread there. Fixed by unplugging
  /// and replugging the cable, or restarting the app.
  stuck,

  /// Anything the transport could not place. Keeps its own words rather than
  /// being translated into a guess.
  other,
}

/// A serial open that failed, with [failure] saying which of the causes it
/// was — see [SerialFailure]. Implemented by both serial transports.
abstract class SerialPortProblem implements CatUnreachable {
  SerialFailure get failure;

  /// The USB device's `vvvv:pppp` ids, where the transport read them. A chip
  /// model, never a person — what says which adapter a failure was on.
  String? get usbId;
}

/// A bridge that accepted the connection and closed it within the settle
/// window a Serial over TCP connect waits through: most bridges take one
/// client per port and hang up on any other, so a silent hang-up usually
/// means something else — a logger, WSJT-X, rigctld at the station — has the
/// radio's port. [said] is the bridge's own reason when it gave one
/// (ser2net's "Port already in use", or its failure to open the device), one
/// printable line, and outranks that guess. [how] is the transport's account
/// of the close ([ExplainsClose]): a clean close and a reset by something in
/// the path read alike on the row, and only this tells them apart.
class SerialTcpBridgeClosed implements CatUnreachable {
  final String? said;
  final String? how;

  const SerialTcpBridgeClosed(this.said, {this.how});

  @override
  String toString() => ['The bridge closed the connection at once', if (how != null) ' ($how)', if (said != null) ': $said'].join();
}

/// A failed connect, tagged with the equipment type it was aimed at.
///
/// [CatService] wraps every throw out of [EquipmentTransport.connect] in this
/// before reporting it, because provenance is what `ErrorPolicy` needs to
/// tell a rig that is switched off — a SocketException, retried on a loop for
/// as long as the app runs — from the same exception type escaping anywhere
/// else in the app. Only the report is wrapped: the equipment row still shows
/// the underlying failure's own words.
class CatConnectFailure implements Exception {
  final String typeKey;
  final Object cause;

  const CatConnectFailure(this.typeKey, this.cause);

  @override
  String toString() => 'Connecting to $typeKey failed: $cause';
}

/// What handling a `type: 'action'` element (see [EquipmentTransport.runAction])
/// can produce. Deliberately not `halo_widgets`' own `FormActionResult` —
/// this layer speaks CAT/config, not the UI package, the same way
/// [EquipmentTransport.configElements] returns plain maps shaped for
/// FormRenderer without importing it. The UI layer translates.
class EquipmentActionResult {
  final String? message;
  final Map<String, dynamic>? fieldUpdates;

  const EquipmentActionResult({this.message, this.fieldUpdates});
}

/// A live byte pipe to one piece of equipment.
abstract class EquipmentConnection {
  /// Raw chunks as they arrive. NOT framed — a driver must handle a frame
  /// split across two chunks itself.
  Stream<Uint8List> get data;

  /// Completes when the connection is gone, for any reason.
  Future<void> get closed;

  /// Writes bytes. Never throws: drivers call this from unguarded timers,
  /// and a write to an already-dead socket must not blow up inside a timer
  /// callback. [closed] is what tells anyone the connection is gone.
  void send(List<int> bytes);

  Future<void> close();
}

/// A connection that queues writes ahead of the wire, and says how much.
abstract interface class OutputBacklog {
  /// Bytes written and not yet taken by the wire.
  int get outputBacklog;
}

/// A connection whose protocol frames its own messages and carries binary
/// ones beside the text — a WebSocket, where TCI sends its commands as text
/// and its IQ as binary frames.
///
/// The text goes up [EquipmentConnection.data] like any other connection's
/// bytes; the binary frames come here, whole, and never through `data`. A
/// session could not tell an IQ block from a command once both were bytes
/// in one stream, and the CAT traffic log, which records `data`, would fill
/// with samples.
abstract interface class BinaryFramesConnection {
  /// One event per binary frame. Broadcast: a frame nobody listens for is
  /// dropped rather than buffered, so an IQ stream left running costs no
  /// memory here.
  Stream<Uint8List> get binaryFrames;
}

/// A connection that also carries the radio's transmit audio — an Icom's
/// network link, whose audio stream sits beside its CI-V (docs/design/cat.md
/// § The computer's voice keyer).
abstract interface class TransmitAudioConnection {
  /// Whether this connection knows where the radio takes its audio: false
  /// leaves the radio unoffered as the voice keyer's output.
  bool get carriesTransmitAudio;

  /// The audio stream, opened the first time it is asked for and kept until
  /// it is lost or the connection closes. Fails with
  /// [TransmitAudioUnavailable] when the radio would not open it.
  Future<TransmitAudioLink> openTransmitAudio();
}

/// An open transmit audio stream, in the format its protocol fixes.
abstract interface class TransmitAudioLink {
  /// Sends one packet's [pcm]. Never throws, like [EquipmentConnection.send];
  /// [gone] is what tells anyone it stopped.
  void send(Uint8List pcm);

  /// Completes when the stream is gone — the radio stopped answering on it,
  /// or the connection closed.
  Future<void> get gone;
}

/// Why a radio's audio stream would not open, in words safe for the CAT
/// recording — which leaves the device, so never an address.
class TransmitAudioUnavailable implements Exception {
  final String reason;

  const TransmitAudioUnavailable(this.reason);

  @override
  String toString() => 'TransmitAudioUnavailable: $reason';
}

/// A connection whose DTR line can be moved while it is open: a serial
/// port's, which is how an SPE Expert amplifier is held on
/// (docs/design/cat.md § SPE Expert). Every other use of the lines sets them
/// once, as the port opens (§ RTS and DTR).
abstract interface class ControlLinesConnection {
  /// Drives DTR to [high]. False when the port is no longer open; throws
  /// what the port said when it refused, so the caller can report it.
  Future<bool> setDtr(bool high);
}

/// A connection that can say why it closed, for the CAT traffic log — which
/// otherwise records that a session ended and nothing about whether the
/// equipment, the cable or this device's own network ended it.
///
/// Apart from [EquipmentConnection] so a test double need not answer it;
/// every real connection but Bluetooth serial's does. Read once
/// [EquipmentConnection.closed] has completed. Null when the connection was
/// closed by [EquipmentConnection.close]
/// or the transport cannot tell.
///
/// The log leaves the device, so a reason never quotes an error's own text:
/// a serial error names its port, and a port name carries the adapter's
/// serial number. `osErrorDetail` is the part of an error that is safe to keep.
/// The one exception is Web Serial, whose errors name no device because a
/// browser never exposes a port's path.
abstract interface class ExplainsClose {
  String? get closeReason;
}

/// A server may explicitly end a session and require the operator to
/// reconnect. A transport drops and retries ordinary network failures.
abstract interface class RequiresManualReconnect {
  String? get manualReconnectReason;
}

/// A connect failure that keeps the OS error behind it, for `osErrorDetail`
/// to quote: the exception's own text names a port or an address, which the
/// CAT traffic log may not carry off the device.
abstract interface class CarriesOsError {
  /// An `OSError` where the platform has one. Typed loosely because this
  /// file also compiles for the web, which has no `dart:io`.
  Object? get osError;
}

abstract class EquipmentTransport {
  const EquipmentTransport();

  /// Stable id referenced by [EquipmentType.transportKey], e.g. `tcp`.
  String get key;

  /// False for a transport whose [connect] throws unconditionally on this
  /// platform — the TCP and Icom-network stubs on web, which have no raw
  /// sockets. True by default; only a platform stub overrides it. Used to
  /// keep the equipment list from offering (or discovery from probing for)
  /// a radio the operator could never actually connect.
  bool get isSupportedOnThisPlatform => true;

  /// Opens a connection to [target] — this transport's own [targetFor]
  /// output.
  ///
  /// Throws [CatCancelledException] if [cancel] fires first; any other
  /// throw is a real connection failure. A raw `SocketException` or
  /// `TimeoutException` is understood as the equipment's own doing; tag
  /// anything else it caused with [CatUnreachable]. Untagged, a failure is
  /// treated as a bug of ours and reported as such.
  Future<EquipmentConnection> connect(Map<String, dynamic> target, {required CatCancelToken cancel});

  /// Whether [target]'s device is there to connect to, for a transport that
  /// can tell without connecting to it — a desktop serial port's name back in
  /// the system's list once its cable is replugged. Null when it cannot tell,
  /// which is every transport that does not override this.
  ///
  /// Asked at a drop and every few seconds while the idle retry watches a
  /// port for its return, so it must touch nothing but the list: never
  /// the device, never a port another program holds.
  Future<bool?> targetPresent(Map<String, dynamic> target) async => null;

  /// Config keys whose values are credentials, kept in the platform
  /// keychain instead of the plain config blob. Empty for a transport that
  /// needs none — most do.
  Set<String> get secretFields => const {};

  /// Async prep [configElements] may need before it can render — no-op by
  /// default. [configElements] itself stays synchronous (every existing
  /// caller relies on that), so a transport whose fields depend on
  /// something async — the web serial transport's already-granted device
  /// list, fetched via `navigator.serial.getPorts()` — does that fetch
  /// here and caches it, rather than [configElements] returning a
  /// `Future` and rippling that through every transport, driver, and the
  /// registry self-check.
  Future<void> prepareConfigElements() async {}

  /// FormRenderer elements for this transport's own connection parameters
  /// (host, port, serial port picker, baud rate…). Nothing device-specific
  /// — that's [EquipmentDriver.configElements].
  ///
  /// [overrides] and [restrictions] come from the equipment definition,
  /// keyed by field key. A key this transport doesn't recognize is
  /// silently ignored — it belongs to the driver instead. [overrides]
  /// means "hardcode this value and don't show the field at all";
  /// [restrictions] means "narrow what the field would otherwise offer"
  /// (e.g. a subset of baud rates). Prefill defaults aren't a parameter
  /// here — [EquipmentType.defaultConfig] feeds the form's initial state
  /// directly, without either owner needing to know about it.
  List<Map<String, dynamic>> configElements({Map<String, dynamic> overrides = const {}, Map<String, dynamic> restrictions = const {}}) => const [];

  /// Per-field version, for the editor. Null for a key this transport
  /// doesn't own.
  String? validateField(String key, dynamic value, Map<String, dynamic> config) => null;

  /// Every config key this transport reads, whether or not it shows a
  /// field for it. Defaults to exactly the keys [configElements] declares
  /// as fields — override this too if a key is read straight out of the
  /// config (never shown, never optional) rather than collected through a
  /// field, so a typo'd [EquipmentType.overrides]/`restrictions` key still
  /// gets caught instead of silently doing nothing.
  Set<String> get recognizedConfigKeys => configElements().where((e) => e['type'] == 'field').map((e) => e['key'] as String).toSet();

  /// Turns the merged config (submitted values plus the definition's
  /// [EquipmentType.overrides]) into what [connect] needs. Identity by
  /// default — a transport with nothing to reshape just uses the config
  /// as-is.
  Map<String, dynamic> targetFor(Map<String, dynamic> config) => config;

  /// True when the field that says where the device is — a serial port, a
  /// host — is blank. An operator may add a radio before they have the cable
  /// or the address, so the editor saves it without one and the connection
  /// layer leaves it alone rather than failing at it on every retry.
  bool isUnconfigured(Map<String, dynamic> config) => false;

  /// A one-line "where is it" fragment for the equipment list — e.g.
  /// `192.168.1.5:4992` or `/dev/cu.usbserial @ 4800`. Empty by default.
  String describeTarget(Map<String, dynamic> config) => '';

  /// Handles a `type: 'action'` element this transport declared in
  /// [configElements] — e.g. the web serial transport's "add a USB
  /// device" button. That can't be a plain field: authorizing a new
  /// device needs a direct user gesture and opens the browser's own
  /// native picker, not something a declarative field can drive. Null
  /// (the default) for a transport with no actions of its own, or for a
  /// key this transport didn't declare.
  Future<EquipmentActionResult?> runAction(String actionKey, String method, Map<String, dynamic> state) async => null;

  /// Other fields to set when the operator changes [key] to [value] in the
  /// editor — a picked Bluetooth LE device's name beside its handle, or a
  /// serial port's control lines where the entry's [restrictions] say what
  /// its own port needs. [config] is the editor's values as they stand, for a
  /// companion that follows only a value the operator has not set. Null (the
  /// default) for nothing to add.
  Map<String, dynamic>? fieldChanged(String key, dynamic value, {Map<String, dynamic> restrictions = const {}, Map<String, dynamic> config = const {}}) => null;
}
