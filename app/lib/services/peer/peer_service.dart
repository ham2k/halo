// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Ties peer sync together (HALO-310): announces this device, watches for
// others, opens a link to each, and owns one `PeerSession` per peer. Links
// arrive over LAN, and over BLE when its sub-switch adds that transport
// (HALO-342) — sessions never know which carried them.
//
// Per-peer state lives in a map keyed by the peer's device id, never in a
// field — the lesson docs/design/cat.md draws from app-polo's singleton
// connection state, which is what made a second device impossible there.
//
// SCOPE. Only while the master switch is on does anything bind, announce,
// or connect; turning it off tears the whole lot down, so an operator who
// never uses this pays nothing but a null check, and no socket is open that
// the operator did not ask for. Sessions bind to the paired DEVICE (HALO-334)
// and stay up across operation switches — the open operation only decides
// which log, if any, the durable sync carries ([sharedOperationUuid]).

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';

import '../../tools/backoff.dart';
import '../error_reporting_service.dart';
import 'ble/peer_ble_gateway.dart';
import 'ble/peer_ble_transport.dart';
import 'peer_beacon_types.dart';
import 'peer_link.dart';
import 'peer_network.dart';

/// How often this device says it is here. Frequent enough that opening the
/// app on a second device feels immediate, cheap enough to ignore: one small
/// datagram, and only while sharing is on.
const _announceInterval = Duration(seconds: 3);

/// A peer not heard from in this long is treated as gone. Several beacons'
/// worth, so one dropped datagram never drops a peer off the list.
const _beaconTimeout = Duration(seconds: 15);

/// How many LAN links may be up at once to devices not paired with this one,
/// in all and to one address. Any host on the network can open links, or
/// announce itself and be dialled, under as many names as it likes, and each
/// takes a socket. One of them gives way to a new one, never the new one to
/// them: a paired device is told from the rest only by its hello.
const _maxStrangers = 64;
const _maxStrangersPerAddress = 8;

/// How many dials may be under way at once, in all and to one address, beside
/// those to devices the operator linked or asked for. Each takes a socket too,
/// for seconds if nothing answers.
const _maxStrangerDials = 16;
const _maxStrangerDialsPerAddress = 4;

/// How long a LAN link may stay open with no hello on it. A device says hello
/// the moment its link is up.
const _helloTimeout = Duration(seconds: 10);

const _reconnectCap = Duration(seconds: 30);

/// Events per sync batch on a BLE link, against the LAN default of 200.
/// A 200-row batch is one ~220 KB frame — half a minute of head-of-line
/// blocking at BLE rates, with every ephemeral message stuck behind it. At
/// 20 rows a frame is ~25 KB, a couple of seconds worst case.
const _bleBatchLimit = 20;

/// One discovered peer and whatever session it currently has.
class PeerRuntime {
  PeerRuntime(this.beacon) : lastSeenMillis = realNowMillis();

  PeerBeacon beacon;
  PeerSession? session;

  /// Bumped on every connect attempt and teardown, re-checked after every
  /// await — the CAT `attemptSeq` guard, for the same reason: a dial that
  /// completes after this peer was torn down (or superseded by a newer
  /// beacon) must not install its session over the newer state.
  int attemptSeq = 0;

  int failures = 0;
  Timer? retryTimer;

  /// When a beacon from this peer last arrived — what [_sweepStalePeers]
  /// reads to forget a device that walked out of range.
  ///
  /// The REAL clock, deliberately (docs/design/time.md §1): this is a
  /// protocol timeout, and a developer time-travelling the app must not make
  /// every peer on the network drop off the list or linger forever.
  int lastSeenMillis;

  /// Set once the operator has been asked about this peer, so a peer that is
  /// declined (or simply left unanswered) is not re-prompted on every beacon.
  bool promptDismissed = false;

  /// The operator asked to link this peer (`PeerService.requestLink`): this
  /// side dials it whichever id is lower, and answers its own side of the
  /// pairing, until a session establishes or the peer refuses. The trust is
  /// recorded only once the session establishes.
  bool linkRequested = false;

  /// This device is asking the peer to join the operation it puts on the
  /// air (`PeerService.joinNearby`): dialled whichever id is lower, and not
  /// asked about here meanwhile, since the join is what the operator asked
  /// for, not a pairing.
  bool joinWanted = false;

  bool get isConnected => session != null && session!.state != PeerSessionState.closed;
}

class PeerService extends ChangeNotifier {
  PeerService({
    required this.db,
    required this.outbox,
    required this.operations,
    required this.qsos,
    required this.localDeviceId,
    required this.localDeviceName,
    this.beaconPort = peerBeaconPort,
    this.bleGateway,
    this.bleHeadStart = const Duration(seconds: 5),
    this.bleJitter = true,
    this.dialFallback = const Duration(seconds: 30),
    this.network = const RealPeerNetwork(),
  }) : cursors = PeerCursorStore(db),
       trust = PeerTrustStore(db) {
    // The ONLY thing that turns a local write into a live push. Without it
    // the outbox fills correctly and no peer is ever told, so a QSO logged
    // while both sides are connected does not cross until the link drops
    // and the reconnect's catch-up happens to pick it up.
    outbox.onScanned = () => unawaited(_pushToPeers());
    outbox.log = (message) => debugPrint('[peer] $message');
    // A sharing started, its code rotated or a manager's code arriving
    // changes what goes on the air for the open operation.
    _sharedChanges = SharedOperationsRepository(db).changes.listen((_) {
      if (_running) unawaited(_apply());
    });
    // The linked devices are shown (in the status bar) whether or not peer
    // sync is ever switched on, so this is read at construction rather than
    // at [_start].
    unawaited(refreshLinkedDevices());
  }

  final HaLoDatabase db;
  final PeerOutbox outbox;
  final OperationsRepository operations;
  final QsosRepository qsos;
  final PeerCursorStore cursors;
  final PeerTrustStore trust;
  final String localDeviceId;

  /// Mutable: the operator can rename this device in the Peers panel, and a
  /// `final` here left every peer seeing the old name (in beacons and in
  /// their pairing prompt) until the app restarted. It is also derived from
  /// the operator callsign, which is empty on a device constructed before
  /// onboarding finishes.
  String localDeviceName;

  /// What this device offers peers (`cat` when a radio is designated) —
  /// read fresh at each session's construction, since the answer changes
  /// with the station setup. Advisory only: every consumer still gates on
  /// trust, never on this list.
  List<String> Function()? localCapabilities;

  /// This device's cloud account as an opaque tag, or null when signed in to
  /// none — what decides, with a shared operation's member list, what a
  /// peer is served and taken from (`PeerAdmission`). Read fresh at each
  /// session's construction:
  /// the operator can sign in, out, or switch accounts while peers are up.
  ///
  /// A stand-in, never the account itself: the hello crosses before either
  /// side has decided to trust the other, so anything that can open a socket
  /// here can read it.
  String? Function()? localAccountTag;

  /// Whether a device nearby holding one of this account's shared
  /// operations is offered for recovery ([recoveryOffers]) rather than asked
  /// to pair: read at each session's construction.
  bool Function()? offersRecovery;

  /// This device's profile callsign, said in each session's hello beside its
  /// device tag, which comes from [db]'s record maker: a shared operation's
  /// member list names a device by that tag (shared-operations.md §6.6).
  /// Both read fresh at each session's construction, as [localAccountTag] is.
  String? Function()? localCall;
  final int beaconPort;

  /// Where sockets come from. Production is [RealPeerNetwork]; the tests
  /// pass a fake LAN so nothing binds a real port — see
  /// `test/peer_network_fakes.dart` for what that does and does not model.
  final PeerNetwork network;

  /// The BLE radio, or null where the platform has none (web, tests that
  /// don't care). Constructing it touches nothing; the radio is only woken
  /// by the reconciler when the sub-switch asks.
  final PeerBleGateway? bleGateway;

  /// Timing knobs for the BLE transport, production defaults. The fake-BLE
  /// tests shrink them: at the real five-second head start, a "never
  /// dialled" assertion passes before the dial timer ever comes due and
  /// proves nothing.
  final Duration bleHeadStart;
  final bool bleJitter;

  /// How long the higher id hears a device it trusts with no link from it
  /// before dialling it itself. Long against the lower id's first retry, so
  /// a pair that both dial at once settles on the lower id's next attempt.
  final Duration dialFallback;

  /// Whether this platform has a BLE transport at all — what the panel
  /// keys the sub-switch row on, so web never shows a switch that would
  /// silently do nothing.
  bool get bleAvailable => bleGateway != null;

  final Map<String, PeerRuntime> _peers = {};

  /// Sessions on inbound links whose peer has not identified itself yet.
  /// They belong to no [PeerRuntime] until `hello` arrives, so nothing else
  /// holds them — see [_stop].
  final Set<PeerSession> _unidentifiedSessions = {};

  /// The sessions counted against [_maxStrangers], oldest first, each with
  /// what closes it if its device never says hello.
  final Map<PeerSession, Timer> _strangers = {};

  /// The dials under way: the ids of the devices the operator linked or asked
  /// for, and for all others the addresses, which [_maxStrangerDials] counts.
  final Set<String> _ownDials = {};
  final List<String> _strangerDials = [];
  Map<String, PeerRuntime> get peers => Map.unmodifiable(_peers);

  /// The devices this operator has linked (the trust store's rows), cached so
  /// chrome can ask for them synchronously and refresh on this service's own
  /// notification.
  ///
  /// A cache rather than a watch on the store: the one surface that needs
  /// this live is the status bar, which is mounted for the app's whole life,
  /// and a drift subscription there leaves a pending timer behind at every
  /// widget teardown. Kept true by refreshing wherever trust is written —
  /// this service's [acceptPairing], [revokeTrust] and [_recordLink], which
  /// are the only paths that write it ([PeerSession] writes only through the
  /// first).
  Set<String> get linkedDeviceIds => _linkedDeviceIds;
  Set<String> _linkedDeviceIds = const {};

  /// Re-reads the trust store into [linkedDeviceIds], notifying only when the
  /// set actually changed: this is called from paths that notify anyway, and
  /// an unconditional notification from an async continuation would rebuild
  /// the chrome a frame after every pairing decision for nothing.
  ///
  /// Never throws. It is called from a fire-and-forget at construction and
  /// from the middle of [revokeTrust]'s teardown, where an escaping read
  /// error would leave a device the operator just forgot still connected and
  /// syncing. The read failing costs the count, which is reported here rather
  /// than left to a caller that has more urgent work to finish.
  Future<void> refreshLinkedDevices() async {
    final Set<String> ids;
    try {
      ids = {for (final row in await trust.all()) row.peerDeviceId};
    } catch (e, st) {
      // The status bar's own way of saying this is to show nothing at all,
      // which reads as "no devices linked" — a positive claim this cannot
      // make on a read that failed. The Peers panel says so on screen
      // (`_listProblem`); down here the report is what there is.
      debugPrint('[peer] could not read the linked devices: $e');
      ErrorReportingService.report(e, st, context: 'PeerService:refreshLinkedDevices');
      return;
    }
    if (_disposed || setEquals(ids, _linkedDeviceIds)) return;
    _linkedDeviceIds = ids;
    notifyListeners();
  }

  /// Whether discovery/announcement is up — the applied form of the master
  /// switch, distinct from [_enabled] (the intent) only while [_apply] is in
  /// flight.
  bool _running = false;
  bool get running => _running;

  /// The operation offered to the durable sync, or null when none is open.
  /// Independent of [running]: paired devices stay connected for ephemeral
  /// traffic with nothing shared at all.
  String? get sharedOperationUuid => _openOperationUuid;

  /// Ephemeral traffic from any established session — GPS fixes, CAT status,
  /// tune requests — with the sending peer's claimed device id. Set by the
  /// app layer; per-concern routing lives there, not here, so this service
  /// does not grow a dependency on every feature that rides the channel.
  void Function(String peerDeviceId, PeerMessage message)? onEphemeral;

  /// Fired when a session becomes established — the moment to send that
  /// peer the current latest-value snapshots (position, VFO), which it
  /// missed by not being there when they were last broadcast.
  void Function(PeerSession session)? onSessionEstablished;

  /// Fired when a peer connection is made, and again when an established one
  /// ends for a reason the operator did not cause — [left] when the peer said
  /// it was going ([PeerMessageType.bye]), rather than the link failing. What the app layer
  /// turns into status messages — a peer link is expected to come and go,
  /// and the operator's answer to "is my other device on?" is the only
  /// thing either edge is for.
  ///
  /// Distinct from [onSessionEstablished], which is the latest-value handoff
  /// and has no losing edge. Operator-caused disconnections — peer sync
  /// switched off, trust revoked, the app quitting — are deliberately
  /// silent: the operator just did that, and being told so is noise.
  void Function(String deviceId, String deviceName, {required bool connected, bool left})? onPeerConnectionChanged;

  /// Contacts from a paired device that kept failing to apply and were
  /// skipped so the rest of its log could arrive: how many in all from that
  /// device since the app started. Each also goes to crash reporting.
  Stream<PeerContactsSkipped> get contactsSkipped => _contactsSkippedEvents.stream;
  final _contactsSkippedEvents = StreamController<PeerContactsSkipped>.broadcast();

  final PeerApplyFailures _applyFailures = PeerApplyFailures();
  final Map<String, int> _contactsSkipped = {};

  void _onRecordsSkipped(PeerSession session, List<PeerSkippedRecord> skipped) {
    final peer = session.peer;
    final contacts = skipped.where((record) => record.isQso).length;
    final told = peer != null && _contactsSkippedEvents.hasListener && contacts > 0;
    for (final record in skipped) {
      ErrorReportingService.report(record.error, record.stackTrace, context: 'PeerService:recordSkipped', told: told && record.isQso);
    }
    if (!told) return;
    final total = _contactsSkipped[peer.deviceId] = (_contactsSkipped[peer.deviceId] ?? 0) + contacts;
    _contactsSkippedEvents.add((deviceId: peer.deviceId, deviceName: peer.deviceName, contacts: total));
  }

  /// Peers reported connected and not yet reported lost. Doubles as the
  /// suppression: an operator-caused disconnection takes the peer OUT of
  /// here before closing its session, so the close finds nothing to report.
  final Set<String> _announcedConnections = {};

  /// Sends [message] to every established session. Lossy by design: a peer
  /// mid-handshake simply misses it and is caught up by its establish-time
  /// snapshot.
  void broadcastEphemeral(PeerMessage message) {
    for (final runtime in _peers.values.toList()) {
      runtime.session?.sendEphemeral(message);
    }
  }

  /// Sends [message] to one peer — over a LAN link only, unless [allowBle].
  ///
  /// The BLE exclusion is the default on purpose. [broadcastEphemeral] fans
  /// out to every session, and the BLE conduit chunks at a few hundred bytes
  /// behind a 32 KiB credit window — a stream of anything sizeable there is
  /// tens of seconds of head-of-line blocking with every GPS fix and tune
  /// request stuck behind it. Screen sharing and drafts are LAN-only for
  /// that reason, and this is where it is enforced rather than at each call
  /// site. [allowBle] is for a message that is small AND that a peer on
  /// Bluetooth must not miss — a contest serial claim, where a position left
  /// out of the round is a duplicate number on the air.
  ///
  /// Returns whether it went anywhere. Lossy like the broadcast: a peer
  /// mid-handshake, on Bluetooth without [allowBle], or gone simply does not
  /// receive it.
  bool sendEphemeralTo(String peerDeviceId, PeerMessage message, {bool allowBle = false}) {
    final session = _peers[peerDeviceId]?.session;
    if (session == null || !session.established) return false;
    if (!allowBle && session.link is PeerBleLink) return false;
    session.sendEphemeral(message);
    return true;
  }

  /// Whether [peerDeviceId] is reachable over the LAN right now — what
  /// decides if a media link to it is even possible.
  bool hasLanSession(String peerDeviceId) {
    final session = _peers[peerDeviceId]?.session;
    return session != null && session.established && session.link is! PeerBleLink;
  }

  /// The IP address of [peerDeviceId]'s established LAN session, or null
  /// without one. The media link is dialled to, and accepted only from, this
  /// address: a beacon's address is whatever the last datagram claiming the
  /// peer's id came from, and anything on the segment can send one.
  String? lanAddressOf(String peerDeviceId) => hasLanSession(peerDeviceId) ? _peers[peerDeviceId]!.session!.link.remoteAddress : null;

  /// Whether [peerDeviceId] has an established session on any transport —
  /// the roster for traffic that goes wherever [allowBle] lets it.
  bool hasSession(String peerDeviceId) {
    final session = _peers[peerDeviceId]?.session;
    return session != null && session.established;
  }

  /// The port this device is listening on, or null while it is not.
  /// Published in the beacon already; named here for the media link, whose
  /// port a viewer must be TOLD when this device was the one that dialled.
  int? get linkServerPort => _linkServer?.port;

  /// Inbound media links (HALO-369), each with the ticket it presented.
  ///
  /// Its own controller rather than a getter onto [_linkServer]: the server
  /// is rebuilt on every start, and a listener bound to one instance would
  /// go deaf the first time peer sync was switched off and on again.
  Stream<PeerMediaConnection> get mediaConnections => _mediaConnections.stream;

  final _mediaConnections = StreamController<PeerMediaConnection>.broadcast();

  /// A device nearby holds one of this account's own shared operations
  /// that this device does not take from it yet: what its operator is asked
  /// to recover (shared-operations.md §6.6).
  Stream<PeerRecoveryOffer> get recoveryOffers => _recoveryOffers.stream;

  final _recoveryOffers = StreamController<PeerRecoveryOffer>.broadcast();

  PeerBeaconSocket? _beaconSocket;
  PeerLinkServer? _linkServer;
  StreamSubscription<PeerBeacon>? _beaconSubscription;
  StreamSubscription<PeerLink>? _linkSubscription;
  StreamSubscription<PeerMediaConnection>? _mediaSubscription;
  Timer? _announceTimer;
  Timer? _sweepTimer;

  /// Why peer sync isn't working, if it isn't.
  ///
  /// A separate field rather than only a crash report, for the reason
  /// `InboundQsoListenerService` learned: `ErrorReportingService.report` never
  /// puts anything on screen, so without this a refused bind looks exactly
  /// like "no other devices here" — and the operator has no way to tell a
  /// broken feature from an empty room.
  String? error;

  /// Same, for the Bluetooth transport alone — kept apart from [error] so a
  /// denied Bluetooth permission does not read as LAN sync being down, or
  /// the other way around.
  String? bleError;

  /// Whichever peer is waiting on THIS operator, if any. The UI prompts for
  /// this one and re-reads after answering.
  ///
  /// [PeerSession.asksToPair], never `needsPairing` alone. A session stays
  /// in that state until BOTH sides have declared trust, so the one this
  /// operator just confirmed is still `needsPairing` while the far device
  /// waits for its own operator, and [acceptPairing] notifies: read as the
  /// question, the prompt would reopen on that very notification, and again
  /// on every beacon after it. A session admitted by membership asks too,
  /// once the far operator has tapped Link.
  PeerRuntime? get pendingPairing {
    for (final runtime in _peers.values) {
      final session = runtime.session;
      // Not one the operator asked to link: [_onSessionChanged] accepts that
      // one itself, and a prompt raised in between would ask a question
      // already answered.
      if (session != null && session.asksToPair && !runtime.promptDismissed && !runtime.linkRequested && !runtime.joinWanted) {
        return runtime;
      }
    }
    return null;
  }

  /// Joins taken over a link, per device, across every session (§5.1).
  final PeerJoinLimit _joinLimit = PeerJoinLimit();

  bool _enabled = true;
  bool _bleEnabled = false;
  String? _openOperationUuid;

  /// The join code the open operation puts on the air, in beacons, hellos
  /// and `sharing` messages (`shareOnAir`), or null.
  PeerShare? _openShare;

  /// [_openShare] only while it is still the open operation's: between an
  /// operation switch and the apply that follows it, a beacon or hello would
  /// otherwise name one operation beside the other's code.
  PeerShare? get _currentShare => _openShare?.operationUuid == _openOperationUuid ? _openShare : null;

  /// The open shared operation's record, followed so a rename reaches the
  /// air: the title is the one part of [_openShare] no sharing change moves.
  StreamSubscription<Operation?>? _openRecord;
  String? _followed;
  StreamSubscription<void>? _sharedChanges;
  PeerBleTransport? _bleTransport;

  /// The master switch (`SettingsService.peerSyncEnabled`). Off tears
  /// everything down: no socket bound, no beacon sent, this device invisible.
  ///
  /// No unchanged-value early return here or in [setOpenOperation]: these are
  /// declarative inputs to one idempotent reconciler ([_applyNow]), and
  /// skipping it because THIS input did not change also skips reconciling
  /// the other — which is exactly how a device with the switch on and no
  /// operation open would never start at all.
  Future<void> setEnabled(bool enabled) async {
    _wanted = enabled;
    _enabled = enabled && !_leaving && !_paused;
    await _apply();
  }

  /// What the master switch asks for, held apart from [_enabled] so a
  /// [resume] knows what to go back to.
  bool _wanted = true;
  bool _paused = false;

  /// The app is being detached on a phone, which may be the end of it or may
  /// not: stops as [leave] does, telling each peer, but only until [resume].
  Future<void> pause() {
    _paused = true;
    _enabled = false;
    return _applyReported();
  }

  /// Back from a [pause]: shares again if the switch is still on.
  Future<void> resume() {
    if (!_paused) return Future.value();
    _paused = false;
    _enabled = _wanted && !_leaving;
    return _applyReported();
  }

  /// [_apply], for a caller that cannot add anything to its failure: settles
  /// once the failure has been reported, rather than handing the same error
  /// on to be reported again.
  Future<void> _applyReported() {
    // Ignored, not lost: [_apply]'s own handler has reported it.
    _apply().ignore();
    return _applyTail;
  }

  /// The app is quitting: stops everything the master switch would, telling
  /// each peer this device is going (a `bye` on every session, a last beacon
  /// saying so) — and for good, so an operation closing or a setting landing
  /// on the way out cannot start it again.
  Future<void> leave() {
    _leaving = true;
    _enabled = false;
    return _applyReported();
  }

  bool _leaving = false;

  /// The Bluetooth sub-switch (`SettingsService.peerBleEnabled`), effective
  /// only under the master switch. Its own opt-in, unlike location sharing:
  /// starting BLE pops OS permission prompts LAN never did, and keeps a
  /// radio busy.
  Future<void> setBleEnabled(bool enabled) async {
    _bleEnabled = enabled;
    await _apply();
  }

  /// Which operation the operator currently has open, or null for none.
  ///
  /// Sharing is deliberately NOT a per-operation decision: the master switch
  /// is the whole consent, and whichever operation is open follows it. That
  /// is what makes the field case work — open the app on a second device and
  /// it joins, with nothing to remember to switch on per activation.
  ///
  /// This decides what this device SERVES. What it receives follows the
  /// peer's open operation instead, so an operation created over there
  /// arrives here whether or not anything is open (`PeerSession`'s header).
  Future<void> setOpenOperation(String? operationUuid) async {
    _openOperationUuid = operationUuid;
    await _apply();
  }

  /// Serializes [_apply]. `updatePeerSharing` fires setEnabled and
  /// setOpenOperation back to back without awaiting either, and _apply has
  /// awaits (a teardown, a scan, two socket binds) between reading
  /// `_activeOperationUuid` and assigning it — so two overlapping calls can
  /// both pass the early-return, both reach `_start`, bind a second pair of
  /// sockets over the first, and settle on whichever finishes last rather
  /// than on the latest intent.
  Future<void> _applyTail = Future.value();

  /// Recomputes what should be shared and moves to it. Both inputs land here
  /// so there is one place that decides, rather than two setters each
  /// half-knowing the rule.
  Future<void> _apply() {
    final next = _applyTail.then((_) => _applyNow());
    // Every production caller fires this unawaited, so this handler is the
    // ONLY place a reconciliation failure can surface. Swallowing it here
    // leaves `_running` claiming a state the sockets are not in, with the
    // panel showing the switch on over a device that is invisible and deaf —
    // the exact "indistinguishable from an empty room" failure [error]
    // exists to prevent.
    _applyTail = next.catchError((Object e, StackTrace st) {
      error = 'Peer sync failed: $e';
      debugPrint('[peer] apply FAILED: $e');
      ErrorReportingService.report(e, st, context: 'PeerService:apply');
      notifyListeners();
    });
    return next;
  }

  Future<void> _applyNow() async {
    final shared = _enabled ? _openOperationUuid : null;
    _openShare = shared == null ? null : await shareOnAir(db, shared);
    _follow(_openShare == null ? null : shared);
    if (outbox.activeOperationUuid != shared) {
      outbox.activeOperationUuid = shared;
      if (shared != null) {
        // Capture what the operation ALREADY holds before any peer asks.
        // The outbox only records what a scan finds, and setting the active
        // operation resets its watermark — so without this first scan an
        // operation with an existing log has nothing for a peer to catch up
        // on, and only QSOs logged from here on would ever cross.
        try {
          await outbox.scanNow();
        } catch (e, st) {
          // Reset, so the next apply retries the capture instead of seeing
          // "already assigned" and skipping it forever. Left assigned, a
          // peer joining specifically to READ this log would catch up
          // against an empty outbox with every panel reading live — and if
          // nothing is ever logged again, that stays permanent.
          outbox.activeOperationUuid = null;
          error = 'Could not prepare the operation for sharing: $e';
          ErrorReportingService.report(e, st, context: 'PeerService:initialScan');
        }
      }
    }

    if (_enabled != _running) {
      if (_enabled) {
        _running = true;
        await _start();
      } else {
        _running = false;
        await _stop();
      }
    }

    // The BLE transport, reconciled on its own axis: it follows the master
    // switch AND the sub-switch, and either flipping re-lands here. Its
    // failures are caught HERE, not left to the apply tail: that handler
    // writes [error] — the LAN field this one's doc promises to keep apart
    // — and a throw escaping the start would leave [_bleTransport] set to a
    // half-started instance this reconciler (which only constructs when
    // null) would never retry.
    try {
      final wantBle = _enabled && _bleEnabled && bleGateway != null;
      if (wantBle && _bleTransport == null) {
        _bleTransport = PeerBleTransport(
          gateway: bleGateway!,
          localDeviceId: localDeviceId,
          onLink: _onBleLink,
          connectedDeviceIds: () => [
            for (final entry in _peers.entries)
              if (entry.value.isConnected) entry.key,
          ],
          onStatus: (problem) {
            // A late status from a transport being torn down — a reconcile
            // failing mid-dispose, say — must not touch a notifier that may
            // already be disposed, nor resurrect an error field the
            // teardown path just settled.
            if (_disposed) return;
            bleError = problem;
            notifyListeners();
          },
          log: (message) => debugPrint('[peer] $message'),
          headStart: bleHeadStart,
          jitter: bleJitter,
        );
        await _bleTransport!.start();
      } else if (!wantBle && _bleTransport != null) {
        final transport = _bleTransport!;
        _bleTransport = null;
        // The sub-switch is the third operator-caused disconnection, beside
        // the master switch and a revoke: the links this stop is about to
        // close must not report themselves lost. Only the BLE ones — a LAN
        // session dropping at this same moment is still news.
        for (final entry in _peers.entries) {
          if (entry.value.session?.link is PeerBleLink) _announcedConnections.remove(entry.key);
        }
        await transport.stop();
        bleError = null;
      } else if (!wantBle && _bleTransport == null) {
        // Steady-off carries no BLE status. This is also what retires the
        // error a FAILED stop recorded — without it that banner would
        // outlive the sub-switch forever, with nothing left to clear it.
        bleError = null;
      }
    } catch (e, st) {
      // AFTER the cleanup stop, or its own teardown would race this
      // assignment and the operator would see the error flash and vanish.
      final broken = _bleTransport;
      _bleTransport = null;
      if (broken != null) {
        try {
          await broken.stop();
        } catch (_) {
          // The stop of a transport that just failed failing too adds
          // nothing; the original error is the one to report.
        }
      }
      bleError = 'Bluetooth failed: $e';
      debugPrint('[peer] BLE transport FAILED: $e');
      ErrorReportingService.report(e, st, context: 'PeerService:bleTransport');
    }

    // Sessions survive the operation switch — that is the point of binding
    // them to the device. Each is told what this side now shares, and the
    // durable sync engages or idles inside the session accordingly.
    for (final runtime in _peers.values.toList()) {
      await runtime.session?.setSharing(shared, share: _openShare);
    }
    for (final session in _unidentifiedSessions.toList()) {
      await session.setSharing(shared, share: _openShare);
    }
    _announce();
    notifyListeners();
  }

  /// The local outbox grew — push to every live session. Wired to the same
  /// `onChange` fan-out `PeerOutbox.notifyChanged` already sits on, so the
  /// scan and the push happen off one signal.
  Future<void> pushLocal() async {
    await outbox.scanNow();
    await _pushToPeers();
  }

  /// Snapshotted before iterating: a beacon or a session identifying itself
  /// can insert into [_peers] from a stream event while this is awaiting a
  /// send, which would otherwise throw ConcurrentModificationError.
  Future<void> _pushToPeers() async {
    for (final runtime in _peers.values.toList()) {
      await runtime.session?.pushLocal();
    }
  }

  Future<void> acceptPairing(String peerDeviceId) async {
    final runtime = _peers[peerDeviceId];
    if (runtime?.session == null) return;
    runtime!.promptDismissed = false;
    await runtime.session!.acceptPairing();
    await refreshLinkedDevices();
    // Guarded: a Link's accept runs unawaited, and the service can be
    // disposed while it awaits the trust store.
    if (!_disposed) notifyListeners();
  }

  /// Joins the shared operation whose join code [code] a device nearby puts
  /// on the air, through that device (shared-operations.md §5.3), as this
  /// device under [call], [deviceName] and [note]. [nearby] is false when no
  /// session or beacon heard carries the code; [answer] is the device's
  /// `joined`, or null when it gave none within [wait]. Null when peer sync
  /// is not running. A device heard but not connected is dialled for it,
  /// whichever id is lower.
  Future<({bool nearby, PeerMessage? answer})?> joinNearby(
    String code, {
    String? call,
    required String deviceName,
    String? note,
    Duration wait = const Duration(seconds: 5),
  }) async {
    final wanted = normalizeJoinCode(code);
    bool carries(PeerShare? share) => wanted != null && share != null && normalizeJoinCode(share.code) == wanted;
    PeerSession? carrier() {
      for (final session in [for (final runtime in _peers.values) ?runtime.session, ..._unidentifiedSessions]) {
        if (session.state != PeerSessionState.closed && carries(session.peerShare)) return session;
      }
      return null;
    }

    if (!_running) return null;
    if (wanted == null) return (nearby: false, answer: null);
    final deadline = realNowUtc().add(wait);
    var session = carrier();
    PeerRuntime? dialled;
    if (session == null) {
      dialled = _peers.values.where((runtime) => carries(runtime.beacon.share)).firstOrNull;
      if (dialled == null) return (nearby: false, answer: null);
      dialled.joinWanted = true;
      dialled.retryTimer?.cancel();
      dialled.failures = 0;
      unawaited(_maybeDial(dialled));
      final ready = Completer<void>();
      void heard() {
        if (carrier() != null && !ready.isCompleted) ready.complete();
      }

      addListener(heard);
      try {
        await ready.future.timeout(deadline.difference(realNowUtc()), onTimeout: () {});
      } finally {
        removeListener(heard);
      }
      session = carrier();
    }
    try {
      if (session == null) return (nearby: true, answer: null);
      final answer = await session
          .join(code: wanted, call: call, deviceName: deviceName, note: note)
          .timeout(deadline.difference(realNowUtc()), onTimeout: () => null);
      return (nearby: true, answer: answer);
    } finally {
      if (dialled != null) {
        dialled.joinWanted = false;
        // Dialled only for the join: refused, or with no answer, it would
        // otherwise sit waiting to pair, and ask this operator to link a
        // device they only meant to join through.
        final left = dialled.session;
        if (left != null && left.state == PeerSessionState.needsPairing && !_weDial(dialled.beacon.deviceId)) {
          dialled.attemptSeq++;
          unawaited(left.close());
        }
      }
    }
  }

  /// The operator asked to link [peerDeviceId], from the Peers panel: the
  /// tap is this side's Allow, so only the far operator is asked.
  ///
  /// This side dials whichever id is lower. Waiting for the lower one is not
  /// enough: it dials only a device whose beacon it hears, and announcements
  /// can reach one way only, which leaves a device listed here that nothing
  /// will ever dial. It also clears [PeerRuntime.promptDismissed], which must
  /// not be permanent: without that, a device the operator forgot or declined
  /// could not be paired again short of restarting the app.
  void requestLink(String peerDeviceId) {
    final runtime = _peers[peerDeviceId];
    if (runtime == null) return;
    final session = runtime.session;
    // A session carrying logs by membership is answered here too: the tap is
    // this side's Allow, and it is what asks the far operator.
    if (session != null && session.pairable) {
      // Only the device the row names. A dial to its address that another
      // device answered is filed under this row too, and accepting it would
      // trust whichever device that was.
      if (session.peer?.deviceId != peerDeviceId) return;
      runtime.linkRequested = true;
      unawaited(_answerForLink(runtime));
    } else if (!runtime.isConnected) {
      runtime.promptDismissed = false;
      runtime.linkRequested = true;
      // Now, not after whatever backoff earlier failures built up: the
      // operator is watching the row.
      runtime.retryTimer?.cancel();
      runtime.failures = 0;
      unawaited(_maybeDial(runtime));
    }
    notifyListeners();
  }

  /// This side's yes to the session filed under [runtime], for a Link: given
  /// for this session only, since the far operator has not answered. The
  /// trust is recorded once the session establishes ([_recordLink]); written
  /// now, it would outlast a refusal that comes after a restart, or after
  /// the peer was swept, with nothing left to say it was provisional.
  Future<void> _answerForLink(PeerRuntime runtime) async {
    runtime.promptDismissed = false;
    await runtime.session?.acceptPairing(remember: false);
    if (!_disposed) notifyListeners();
  }

  /// Records the trust a Link answered with, now that the far side has too.
  /// Reported, not thrown: the session is up either way, and a write that
  /// failed only means the next session asks again.
  Future<void> _recordLink(String peerDeviceId, String name) async {
    try {
      await trust.trust(peerDeviceId, name: name);
    } catch (e, st) {
      debugPrint('[peer] could not record the link to $peerDeviceId: $e');
      ErrorReportingService.report(e, st, context: 'PeerService:recordLink');
    }
    await refreshLinkedDevices();
  }

  Future<void> rejectPairing(String peerDeviceId) async {
    final runtime = _peers[peerDeviceId];
    if (runtime == null) return;
    runtime.promptDismissed = true;
    runtime.linkRequested = false;
    await runtime.session?.rejectPairing();
    notifyListeners();
  }

  /// Withdraws trust and drops every live session that claims [peerDeviceId]
  /// — a peer that stays connected after being un-trusted would keep syncing
  /// until it happened to disconnect. That includes sessions not filed under
  /// the peer: one that sent its hello but never its `trusted` stays in
  /// [_unidentifiedSessions] holding this side's trust, and would otherwise
  /// establish after the forget with nothing on screen to show it.
  Future<void> revokeTrust(String peerDeviceId) async {
    await trust.revoke(peerDeviceId);
    // Before the close, so the drop this causes is not reported back to the
    // operator who just asked for it.
    _announcedConnections.remove(peerDeviceId);
    // First, so the teardown below cancels what their closes set in motion:
    // a closed session that names its peer is filed under it, which makes a
    // runtime for a device never heard announcing and schedules a redial.
    // All closed before any is awaited: a close marks its session closed
    // before its first await, so none of them can establish while another's
    // close runs, and announce a connection to a device just forgotten.
    final heard = _peers.containsKey(peerDeviceId);
    await Future.wait([
      for (final session in _unidentifiedSessions.toList())
        if (session.peer?.deviceId == peerDeviceId) session.close(),
    ]);
    if (!heard) _forget(peerDeviceId);
    final runtime = _peers[peerDeviceId];
    if (runtime != null) {
      runtime.attemptSeq++;
      await runtime.session?.close();
      // After the close, which schedules a redial of its own — and which a
      // slow link can hold open past that redial's delay, so a dial already
      // under way is told to drop its link.
      runtime.attemptSeq++;
      runtime.retryTimer?.cancel();
      runtime.session = null;
      runtime.promptDismissed = true;
      runtime.linkRequested = false;
    }
    // After the teardown: dropping the link is what this method is FOR, and
    // the count is a label on the chrome.
    await refreshLinkedDevices();
    notifyListeners();
  }

  Future<void> _start() async {
    error = null;
    _discoveryError = null;
    _linkError = null;
    try {
      _linkServer = await network.bindLinkServer();
    } catch (e, st) {
      // A device that cannot listen can still dial out, so this is degraded
      // rather than fatal — but it must be visible, since a firewall prompt
      // the operator dismissed is otherwise invisible forever.
      _linkError = 'Cannot accept incoming connections: $e';
      _refreshError();
      debugPrint('[peer] listen bind FAILED: $e');
      ErrorReportingService.report(e, st, context: 'PeerService:bindLinkServer');
    }
    _linkSubscription = _linkServer?.connections.listen(_onInboundLink);
    _mediaSubscription = _linkServer?.mediaConnections.listen((connection) {
      // `hasListener` as well as `isClosed`: this is a BROADCAST controller,
      // so with the screen-sharing experiment off nothing subscribes and an
      // added event is silently dropped — leaving an upgraded socket open
      // forever. Anything on this network segment could then hold file
      // descriptors open on every install with peer sync on, simply by
      // dialling /media repeatedly.
      if (_mediaConnections.isClosed || !_mediaConnections.hasListener) {
        unawaited(connection.link.close());
        return;
      }
      _mediaConnections.add(connection);
    });

    // `openPeerBeaconSocket` owns every way opening a socket can fail — the
    // bind and enabling broadcast on it alike — reporting the reason on
    // `beacons` and retrying on its own backoff. Nothing is expected out of
    // here any more; the catch stays because a throw that reaches it would
    // otherwise leave `_running` true over a device that is deaf, with
    // nothing on screen saying so.
    final PeerBeaconSocket socket;
    try {
      socket = await network.openBeaconSocket(port: beaconPort);
    } catch (e, st) {
      error = 'Discovery failed: $e';
      debugPrint('[peer] beacon socket FAILED: $e');
      ErrorReportingService.report(e, st, context: 'PeerService:beaconSocket');
      notifyListeners();
      return;
    }
    // The teardown does not wait for this method: `dispose` fires `_stop`
    // outside the apply tail, so a stop can land while this awaits its
    // socket. Assigning one then would hand `_beaconSocket` an object the
    // stop already decided against — bound, listening, and running a retry
    // ladder nothing will ever cancel.
    if (_disposed || !_enabled) {
      await socket.close();
      return;
    }
    _beaconSocket = socket;
    _beaconSubscription = socket.beacons.listen(
      _onBeacon,
      onError: (Object e, StackTrace st) {
        // Once per outage, not once per rebind. The socket now comes back on
        // its own, so a receive-side failure that recurs after every rebind
        // would upload on the announce interval for as long as it lasted —
        // the storm this whole card exists to stop, from the other side.
        final first = _discoveryError == null;
        _discoveryError = 'Discovery failed: $e';
        _refreshError();
        debugPrint('[peer] discovery FAILED: $e');
        if (first) ErrorReportingService.report(e, st, context: 'PeerService:beacons');
        notifyListeners();
      },
    );

    // Logged, not silent. This feature's failure mode is "finds nothing",
    // which is indistinguishable from "working, nobody else here" unless the
    // console says what it is doing — see docs/design/error-reporting.md on
    // why ErrorReportingService alone is not enough for an operator or a
    // developer standing in a field.
    debugPrint(
      '[peer] up as "$localDeviceName" ($localDeviceId), sharing ${_openOperationUuid ?? 'nothing'}, '
      'listening on ${_linkServer?.port}, beacons on $beaconPort',
    );
    _announce();
    _announceTimer = Timer.periodic(_announceInterval, (_) => _announce());
    _sweepTimer = Timer.periodic(_beaconTimeout, (_) => _sweepStalePeers());
    notifyListeners();
  }

  Future<void> _stop() async {
    debugPrint('[peer] peer sync stopped');
    // Cleared first: every session below is about to be closed on the
    // operator's own instruction, and each would otherwise report itself
    // lost on the way out.
    _announcedConnections.clear();
    _announceTimer?.cancel();
    _announceTimer = null;
    _sweepTimer?.cancel();
    _sweepTimer = null;
    await _beaconSubscription?.cancel();
    _beaconSubscription = null;
    await _linkSubscription?.cancel();
    _linkSubscription = null;
    await _mediaSubscription?.cancel();
    _mediaSubscription = null;
    // First, and the sessions below all at once: a quit gives this whole
    // stop a short budget, and one slow link closing must not use it up
    // before the others, or the devices with no session at all, hear that
    // this one is going. The beacon is for those — a device that only knows
    // this one by its beacons would otherwise list it until they time out.
    final port = _linkServer?.port;
    if (port != null) {
      _beaconSocket?.announce(PeerBeacon(deviceId: localDeviceId, deviceName: localDeviceName, port: port, leaving: true));
    }
    // Snapshotted: a session identifying itself can putIfAbsent into
    // _peers while this awaits a close (see _pushToPeers). Left, not closed:
    // this device is going on purpose, and saying so is what keeps each
    // peer from reporting it lost and redialling it.
    for (final runtime in _peers.values) {
      runtime.attemptSeq++;
      runtime.retryTimer?.cancel();
    }
    await Future.wait([
      for (final runtime in _peers.values.toList()) ?runtime.session?.leave(),
      // Sessions from links that never sent a valid hello are filed under no
      // peer id at all, so the peers cannot reach them — closing the server
      // does not close an already-upgraded socket, and each would keep a
      // live PeerSession behind it.
      for (final session in _unidentifiedSessions.toList()) session.leave(),
    ]);
    _unidentifiedSessions.clear();
    _peers.clear();
    await _beaconSocket?.close();
    _beaconSocket = null;
    await _linkServer?.close();
    _linkServer = null;
  }

  /// The two faults [error] can be showing, held apart because they recover
  /// separately: discovery comes back on its own, a refused listen bind does
  /// not. One slot on screen, so [_refreshError] decides which is showing —
  /// without this the recovery of one silently retires the other, and a
  /// device that cannot accept a single inbound link says so nowhere.
  String? _discoveryError;
  String? _linkError;

  void _refreshError() => error = _discoveryError ?? _linkError;

  /// Retires a discovery failure once the socket is back. Without this the
  /// banner outlives the outage — the socket rebinds seconds later and the
  /// operator is left with a red row over a working peer list, and no way
  /// to clear it but toggling the switch.
  void _clearRecoveredDiscoveryError() {
    if (_discoveryError == null || _beaconSocket?.healthy != true) return;
    _discoveryError = null;
    _refreshError();
    notifyListeners();
  }

  void _announce() {
    _clearRecoveredDiscoveryError();
    final port = _linkServer?.port;
    // Nothing to advertise without somewhere to dial back to. A device whose
    // listen bind failed stays silent rather than announcing a port it isn't
    // on: a peer dialling that would just time out, repeatedly.
    if (port == null) return;
    _beaconSocket?.announce(
      PeerBeacon(deviceId: localDeviceId, deviceName: localDeviceName, operationUuid: _openOperationUuid, share: _currentShare, port: port),
    );
  }

  void _onBeacon(PeerBeacon beacon) {
    if (beacon.deviceId == localDeviceId) return; // our own, heard back
    if (beacon.address == null) return;

    final existing = _peers[beacon.deviceId];
    if (beacon.leaving) {
      // A connected peer is left to its session, whose `bye` says the same
      // thing and ends it the right way.
      if (existing == null || existing.isConnected) return;
      _forget(beacon.deviceId);
      notifyListeners();
      return;
    }
    if (existing == null) {
      debugPrint(
        '[peer] discovered "${beacon.deviceName}" (${beacon.deviceId}) '
        'at ${beacon.address}:${beacon.port}',
      );
      final runtime = PeerRuntime(beacon);
      _peers[beacon.deviceId] = runtime;
      notifyListeners();
      unawaited(_maybeDial(runtime));
      return;
    }
    existing.lastSeenMillis = realNowMillis();
    // A peer that restarted is listening on a NEW ephemeral port, so a stale
    // address/port must not be dialled forever.
    final moved = existing.beacon.port != beacon.port || existing.beacon.address != beacon.address;
    existing.beacon = beacon;
    if (moved && !existing.isConnected) unawaited(_maybeDial(existing));
  }

  /// Who dials: the lexicographically lower device id.
  ///
  /// Both sides announce and both listen, so either could dial — and if both
  /// did, each would open a link the other also opened, leaving two
  /// half-sessions per pair to reconcile. Picking a side by comparing ids
  /// costs nothing and needs no negotiation.
  ///
  /// The lower id dials only a device it hears, though, and announcements
  /// can travel one way only. So the higher id dials too: at once for a
  /// device the operator tapped Link on ([requestLink]), and after
  /// [dialFallback] for one it trusts and hears but that has not dialled
  /// it. Two links that result anyway are settled as any duplicate is: each
  /// end keeps the session it filed first, and if the ends chose
  /// differently both close, and the lower id's retry comes first.
  bool _weDial(String peerDeviceId) => localDeviceId.compareTo(peerDeviceId) < 0;

  /// [fallback]: the higher id's wait on a trusted peer has run out.
  Future<void> _maybeDial(PeerRuntime runtime, {bool fallback = false}) async {
    if (!_running) return;
    final peerId = runtime.beacon.deviceId;
    if (!_weDial(peerId)) {
      if (!runtime.linkRequested && !runtime.joinWanted) {
        if (!_linkedDeviceIds.contains(peerId)) return;
        if (!fallback) {
          runtime.retryTimer?.cancel();
          runtime.retryTimer = Timer(dialFallback, () {
            if (_peers.containsValue(runtime)) unawaited(_maybeDial(runtime, fallback: true));
          });
          return;
        }
      }
      // The peer's own link may already be up and not yet filed: a session
      // files itself on its first change of state, and one this side trusted
      // on its hello has none while it waits on the far side's trust. A dial
      // now only opens a link the far side closes, on every retry.
      if (_unidentifiedSessions.any((s) => s.peer?.deviceId == peerId && s.state != PeerSessionState.closed)) return;
    }
    if (runtime.isConnected) return;
    // A runtime synthesized from an inbound session (rather than a beacon)
    // has no address to dial. Retrying it would fail on `address!` forever,
    // inflating the backoff against a peer we simply have not heard announce
    // yet — the real beacon replaces this and dialling resumes.
    if (runtime.beacon.address == null || runtime.beacon.port == 0) return;
    final beacon = runtime.beacon;
    final address = beacon.address!;
    // One of its own for a device the operator linked, not one for each
    // address it is announced at: anyone can announce its id.
    final own = (runtime.linkRequested || runtime.joinWanted || _linkedDeviceIds.contains(peerId)) && _ownDials.add(peerId);
    if (!own) {
      final toAddress = _strangerDials.where((other) => other == address).length;
      if (_strangerDials.length >= _maxStrangerDials || toAddress >= _maxStrangerDialsPerAddress) return _scheduleRetry(runtime);
      _strangerDials.add(address);
    }
    final attempt = ++runtime.attemptSeq;

    try {
      final link = await network.dial(address, beacon.port).whenComplete(() => own ? _ownDials.remove(peerId) : _strangerDials.remove(address));
      // Superseded while the dial was in flight — a teardown, a revoke, or a
      // newer beacon. Closing the link we just opened is the only way it
      // gets released.
      if (attempt != runtime.attemptSeq || !_running) {
        await link.close();
        return;
      }
      debugPrint('[peer] dialled ${beacon.deviceId} at ${beacon.address}:${beacon.port}');
      // The peer's own link may have arrived and been filed here while this
      // one was dialling. Kept, as a duplicate always is: attaching over it
      // would leave it open with nothing tracking it.
      if (runtime.isConnected) {
        await link.close();
        return;
      }
      _attach(runtime, link);
      // A paired device is dialled again soon however often it comes to that:
      // a far side that still holds a link this one lost closes each new one
      // as a duplicate.
      if (_linkedDeviceIds.contains(peerId)) runtime.failures = 0;
    } catch (e) {
      if (attempt != runtime.attemptSeq) return;
      runtime.failures++;
      debugPrint('[peer] dial to ${beacon.deviceId} failed (attempt ${runtime.failures}): $e');
      _scheduleRetry(runtime);
    }
  }

  void _scheduleRetry(PeerRuntime runtime) {
    runtime.retryTimer?.cancel();
    // Retries as long as the peer keeps announcing — unlike CAT, which gives
    // up after two tries because a radio that isn't answering usually isn't
    // there. A peer that is still beaconing IS there; it may just be mid-boot
    // or briefly firewalled.
    runtime.retryTimer = Timer(exponentialBackoff(runtime.failures, cap: _reconnectCap), () {
      if (_peers.containsValue(runtime)) unawaited(_maybeDial(runtime));
    });
  }

  void _onInboundLink(PeerLink link) {
    if (!_running) {
      unawaited(link.close());
      return;
    }
    // Which peer this is isn't known until its `hello` arrives, so the
    // session is created first and filed under its peer id once it
    // identifies itself.
    debugPrint('[peer] accepted an inbound link');
    _attach(null, link);
  }

  /// A ready BLE link — either side may have connected, so like an inbound
  /// LAN link it attaches unidentified and is filed once its hello arrives.
  void _onBleLink(PeerLink link) {
    if (!_running) {
      unawaited(link.close());
      return;
    }
    debugPrint('[peer] BLE link ready');
    _attach(null, link, batchLimit: _bleBatchLimit);
  }

  void _attach(PeerRuntime? runtime, PeerLink link, {int batchLimit = PeerSession.defaultBatchLimit}) {
    if (!_running) {
      unawaited(link.close());
      return;
    }
    final session = PeerSession(
      link: link,
      localDeviceId: localDeviceId,
      localDeviceName: localDeviceName,
      localCapabilities: localCapabilities?.call() ?? const [],
      localAccountTag: localAccountTag?.call(),
      localDeviceTag: db.recordMaker?.call()?.deviceTag,
      localCall: localCall?.call(),
      sharedOperationUuid: _openOperationUuid,
      share: _currentShare,
      outbox: outbox,
      cursors: cursors,
      trust: trust,
      operations: operations,
      qsos: qsos,
      batchLimit: batchLimit,
      joinLimit: _joinLimit,
      applyFailures: _applyFailures,
      onRecordsSkipped: _onRecordsSkipped,
      onChanged: _onSessionChanged,
      onEphemeral: (session, message) {
        final deviceId = session.peer?.deviceId;
        if (deviceId != null) onEphemeral?.call(deviceId, message);
      },
      onEstablished: (session) {
        // Here, not on a change of state: one admitted before it was paired
        // has none now.
        _strangers.remove(session)?.cancel();
        onSessionEstablished?.call(session);
        final peer = session.peer;
        if (peer == null) return;
        // Linked: a Link's answer is recorded now that both sides have
        // given one. Only for the device the hello names, the one the Link
        // answered for.
        if (_peers[peer.deviceId]?.linkRequested == true) unawaited(_recordLink(peer.deviceId, peer.deviceName));
        // Every runtime holding the session, not only the one its hello
        // names: a Link on a row whose address answered as another device
        // is done too, or it would redial that address after every drop.
        for (final runtime in _peers.values) {
          if (identical(runtime.session, session) || runtime.beacon.deviceId == peer.deviceId) runtime.linkRequested = false;
        }
        // A second session for a peer that already has one — a BLE link
        // racing an established LAN session — reaches here before
        // _onSessionChanged closes it, and the operator must not be told
        // twice about one connection.
        if (!_announcedConnections.add(peer.deviceId)) return;
        onPeerConnectionChanged?.call(peer.deviceId, peer.deviceName, connected: true);
      },
      onRecoveryOffered: offersRecovery?.call() != true
          ? null
          : (session, operation, title) => _recoveryOffers.add((
              operation: operation,
              title: title,
              deviceName: session.peer?.deviceName ?? session.peer?.deviceId ?? '?',
              accountTag: session.localAccountTag,
            )),
      log: (message) => debugPrint('[peer] $message'),
    );
    if (runtime != null) {
      runtime.session = session;
    } else {
      _unidentifiedSessions.add(session);
    }
    // Not BLE, which has no address: a radio allows only a few links.
    if (link.remoteAddress != null) _countStranger(session);
    unawaited(session.start());
    notifyListeners();
  }

  /// Counts [session] against [_maxStrangers] until the two devices turn out
  /// to be paired, and closes it if the far one says no hello.
  void _countStranger(PeerSession session) {
    final all = _strangers.keys;
    final toAddress = all.where((other) => other.link.remoteAddress == session.link.remoteAddress);
    final tooMany = toAddress.length >= _maxStrangersPerAddress
        ? toAddress
        : all.length >= _maxStrangers
        ? all
        : const <PeerSession>[];
    if (tooMany.isNotEmpty) {
      debugPrint('[peer] ${tooMany.length} links are up to devices not paired with this one: dropping one');
      // The oldest of the ones that matter least: a device this side trusts
      // waits only on the far operator, whom a Link may just have asked, and
      // one with a part in an operation here takes its log.
      int standing(PeerSession other) => other.localTrusts ? 2 : (other.admitted ? 1 : 0);
      unawaited(tooMany.reduce((least, other) => standing(other) < standing(least) ? other : least).close());
    }
    _strangers[session] = Timer(_helloTimeout, () {
      // Read only now: a hello from a device trusted here changes no state
      // until that device's own operator answers.
      if (session.peer == null) unawaited(session.close());
    });
  }

  void _onSessionChanged(PeerSession session) {
    final peer = session.peer;
    if (peer != null) _unidentifiedSessions.remove(session);
    if (session.state == PeerSessionState.closed || session.state == PeerSessionState.refused) _strangers.remove(session)?.cancel();
    debugPrint(
      '[peer] ${peer?.deviceId ?? 'unidentified'} → ${session.state.name}'
      '${session.refusedReason == null ? '' : ' (${session.refusedReason})'}',
    );
    if (peer != null) {
      // File an inbound session under its peer once it says who it is. A
      // runtime may not exist yet if this device heard the link before the
      // beacon — the peer is real either way.
      final runtime = _peers.putIfAbsent(
        peer.deviceId,
        () => PeerRuntime(PeerBeacon(deviceId: peer.deviceId, deviceName: peer.deviceName, operationUuid: peer.operationUuid, port: 0)),
      );
      if (runtime.session == null) {
        runtime.session = session;
      } else if (!identical(runtime.session, session)) {
        // Both sides opened one after all (a duplicate id, or the higher id
        // dialling on a Link or its fallback as the lower id did). Keep the
        // one filed first and close this, rather than leaving a live link
        // nothing tracks or tears down.
        unawaited(session.close());
        return;
      }
      // Not once a dial connects, unless the device is paired: one the far
      // side has no room for would be back every two seconds, and take
      // another's place there each time.
      if (session.established || session.admitted) runtime.failures = 0;
      // By the id the hello gave, which is the one the operator tapped Link
      // on only if this runtime carries the request: a dialled address that
      // answers as some other device gets no trust from that tap.
      if (runtime.linkRequested && session.pairable) {
        unawaited(_answerForLink(runtime));
      }
    }

    if (session.state == PeerSessionState.closed || session.state == PeerSessionState.refused) {
      _unidentifiedSessions.remove(session);
      for (final runtime in _peers.values.toList()) {
        if (!identical(runtime.session, session)) continue;
        runtime.session = null;
        // Only for the session this peer is actually filed under, so the
        // duplicate-link teardown above — which closes a session nothing
        // tracks — never reads as the peer going away.
        if (peer != null && _announcedConnections.remove(peer.deviceId)) {
          onPeerConnectionChanged?.call(peer.deviceId, peer.deviceName, connected: false, left: session.peerLeft);
        }
        // Gone on purpose: nothing to redial, and nothing to list until it
        // is heard announcing again. By the runtime's own key: a `bye` can
        // overtake the hello still queued behind it, leaving [peer] null.
        if (session.peerLeft) {
          _forget(runtime.beacon.deviceId);
          continue;
        }
        // A refusal is a decision, not a fault — retrying it would just
        // re-refuse in a loop. A plain close is worth reconnecting for.
        if (session.state == PeerSessionState.refused) runtime.linkRequested = false;
        if (session.state == PeerSessionState.closed && _running) {
          runtime.failures++;
          _scheduleRetry(runtime);
        }
      }
    }
    notifyListeners();
  }

  void _sweepStalePeers() {
    final cutoff = realNowMillis() - _beaconTimeout.inMilliseconds;
    final gone = [
      for (final entry in _peers.entries)
        // A connected peer is kept regardless of its beacons: the link is
        // better evidence it is there than a datagram that may simply have
        // been dropped.
        if (!entry.value.isConnected && entry.value.lastSeenMillis < cutoff) entry.key,
    ];
    if (gone.isEmpty) return;
    gone.forEach(_forget);
    notifyListeners();
  }

  /// Drops [deviceId] from the peers this device knows, with any dial or
  /// retry still pending for it.
  void _forget(String deviceId) {
    final runtime = _peers.remove(deviceId);
    runtime?.attemptSeq++;
    runtime?.retryTimer?.cancel();
    unawaited(runtime?.session?.close());
  }

  bool _disposed = false;

  /// Follows operation [uuid]'s record while it is on the air, re-applying
  /// only when its title changes: the record changes with every contact
  /// logged, and each apply sends a beacon.
  void _follow(String? uuid) {
    if (uuid == _followed) return;
    unawaited(_openRecord?.cancel());
    _openRecord = null;
    _followed = uuid;
    // An apply that outlived dispose must not open a stream nothing closes.
    if (uuid == null || _disposed) return;
    _openRecord = operations.watchOperation(uuid).listen((operation) {
      final share = _openShare;
      if (operation == null || share == null || !_running) return;
      if (shareTitleOf(operation) != share.title) unawaited(_apply());
    });
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_sharedChanges?.cancel());
    unawaited(_openRecord?.cancel());
    unawaited(_stop());
    // The reconciler owns the transport in life; in teardown nothing will
    // run it again, so the radio is released here. Its async tail can still
    // deliver a status after super.dispose() — [_disposed] is what keeps
    // that from touching the dead notifier.
    final transport = _bleTransport;
    _bleTransport = null;
    if (transport != null) unawaited(transport.stop());
    unawaited(_mediaConnections.close());
    unawaited(_recoveryOffers.close());
    unawaited(_contactsSkippedEvents.close());
    super.dispose();
  }
}

/// One of account [accountTag]'s shared operations, held by device
/// [deviceName] nearby, with the [title] it goes by.
typedef PeerContactsSkipped = ({String deviceId, String deviceName, int contacts});

typedef PeerRecoveryOffer = ({String operation, String? title, String deviceName, String? accountTag});
