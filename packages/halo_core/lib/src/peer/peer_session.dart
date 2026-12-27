// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// One live conversation with one PAIRED PEER DEVICE (HALO-310, HALO-334).
// Transport-agnostic by construction: it is handed a [PeerLink] and never
// learns whether that is a LAN socket, BLE, or a relay.
//
// The session binds to the DEVICE, not to an operation. Once established it
// stays up while both apps run, carrying two kinds of traffic:
//
//   - Ephemeral messages (a GPS fix, a radio's VFO, a tune request) — sent
//     any time the session is established, latest-value-wins, never
//     persisted, delivered through [onEphemeral].
//   - The durable QSO/operation sync, whose two directions are INDEPENDENT
//     (HALO-365): what this device receives follows the operation the PEER
//     declares it is sharing, and what it sends follows its own
//     ([setSharing] / the `sharing` message).
//
// What may be received or served is decided one operation at a time, by
// [PeerAdmission] (docs/design/shared-operations.md §6.6). A shared operation
// follows its member list: an active member or one of the owner's devices is
// served it and taken from, with every change held to its maker's level, and
// a peer with a row at any other status hands over only what this device has
// never held. Such a peer needs no pairing for it ([admitted]), and the
// answer is asked again whenever the member list changes under the session.
// Any other operation crosses only between paired devices of one account; a
// pair where either side is signed in to nothing carries only what both
// already hold.
//
// Stopping is asymmetric with it: closing an operation stops what this
// device SERVES, never what it receives, since the peer is still in that
// operation and still logging. The master switch and unpairing are what
// stop the inbound side.
//
// That asymmetry is what lets an operation created on one device reach the
// other at all. A device can only ever declare an operation it HAS, so
// requiring the two declarations to match — as this once did — left a brand
// new operation unreachable: the far side had nothing to name. Following the
// peer's declaration instead, it pulls the operation and its log, and the
// operator finds it in their list. It stays receive-only there until they
// open it: the outbox only ever holds the operation this device has open, so
// nothing is served for an operation the operator is not in.
//
// The shape of a session, in order:
//   1. Both sides send `hello`, unprompted, on connect.
//   2. Each side independently decides whether it trusts the other's
//      deviceId, asking its operator once if it has never seen it
//      (trust-on-first-use, `PeerTrustStore`). A peer with a part in a
//      shared operation this device holds is not asked about: its logs
//      flow as [PeerAdmission] allows, with or without trust.
//   3. Each side that has decided YES sends `trusted`.
//   4. Nothing flows until BOTH have — see [_maybeEstablish]. Trust is
//      per-device and one-directional in the store, so a peer this operator
//      welcomed must still wait to be welcomed back.
//   5. Established. Whenever the peer names an operation it is sharing, this
//      side asks for that operation's outbox after its own durable cursor,
//      applies what comes back, and acks; the acked side sends the next
//      batch, until there is nothing left and the session reads as caught
//      up. A `sharing` change re-runs this against the new operation.
//   6. A side going away on purpose (quitting, or switching peer sync off)
//      says `bye` before it closes ([leave]). The other side then knows it
//      left rather than that the link failed, and neither reports it lost
//      nor redials it.
//
// Cursors, not acks, are the source of truth for what has been applied: the
// receiver advances `PeerCursors` only after `mergeFromPeer` has committed,
// so a link that dies mid-catch-up resumes from the last COMMITTED batch and
// never from an optimistic sender-side count.

import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' show TableUpdate, TableUpdateQuery, Value;

import '../app_clock.dart';
import '../db/database.dart' show SharedOperationRow, SharedOperationsCompanion;
import '../repo/member_rows.dart';
import '../repo/operations_repository.dart';
import '../repo/owner_sharing.dart' show shareTitleOf;
import '../repo/peer_intake.dart';
import '../repo/qsos_repository.dart';
import '../repo/shared_operations_repository.dart';
import 'peer_admission.dart';
import 'peer_apply_failures.dart';
import 'peer_join.dart';
import 'peer_link.dart';
import 'peer_protocol.dart';
import 'peer_trust.dart';
import 'peer_outbox.dart';

enum PeerSessionState {
  /// `hello` sent, the peer's not yet received or not yet acted on.
  handshaking,

  /// The peer identified itself and this device has never paired with it.
  /// Waiting on the operator — nothing flows until [acceptPairing].
  needsPairing,

  /// Mutually trusted, or admitted for a shared operation by its member
  /// list ([PeerSession.admitted]). The durable sync is idle because neither
  /// side has named an operation to carry.
  connected,

  /// Mutually trusted, with a batch in train in either direction.
  syncing,

  /// Caught up in both directions; local writes stream as they happen.
  live,

  /// Terminal, with [refusedReason] set — a version mismatch, this device
  /// talking to itself, or the peer declining us.
  refused,

  /// Terminal.
  closed,
}

class PeerSession {
  final PeerLink link;
  final String localDeviceId;
  final String localDeviceName;

  /// What this side advertises it can offer the peer (`gps`, `cat`) —
  /// carried in the hello, surfaced from [peer] on the far side.
  final List<String> localCapabilities;

  /// This device's account stand-in, or null when signed in to none — see
  /// [PeerHello.accountTag] for what it may and may not be.
  final String? localAccountTag;

  /// This device's tag (shared-operations.md §1), or null when signed in to
  /// none: what a shared operation's member list names it by.
  final String? localDeviceTag;

  /// The callsign of this device's current profile, said in the hello.
  final String? localCall;

  /// Decides, operation by operation, what this session carries.
  final PeerAdmission admission;

  /// How many joins each device may send this one (§5.1): one for every
  /// session, so a device dialling again does not start a fresh count.
  final PeerJoinLimit joinLimit;

  final PeerOutbox outbox;
  final PeerCursorStore cursors;
  final PeerTrustStore trust;
  final OperationsRepository operations;
  final QsosRepository qsos;

  /// How many outbox rows one `events` message may carry. The default is
  /// sized for fast links; a slower transport passes its own smaller limit.
  /// This constant is the single owner of the default, so attach paths
  /// never restate it as a second magic number.
  static const int defaultBatchLimit = 200;

  final int batchLimit;

  /// Fired after any observable change — state, peer identity, progress —
  /// so an app-layer ChangeNotifier can republish it. Plain callback rather
  /// than a Flutter type: halo_core has no Flutter dependency (DESIGN.md §4).
  final void Function(PeerSession session)? onChanged;

  /// Ephemeral traffic from the peer — a `position`, `catStatus`, `catSet`,
  /// or any type a newer build defines. Fired only once the session is
  /// established (mutual trust), so a consumer never has to re-check that an
  /// untrusted device is feeding it positions or tuning its radio.
  ///
  /// Called straight off the link, NOT through the [_enqueue] serialization:
  /// ephemeral messages touch no cursor, and a GPS fix must not queue behind
  /// a large catch-up batch's database work.
  final void Function(PeerSession session, PeerMessage message)? onEphemeral;

  /// Fired once on becoming established — the moment to send snapshots of
  /// latest-value state (current position, current VFO), since the peer
  /// missed everything broadcast before it arrived.
  final void Function(PeerSession session)? onEstablished;

  /// The peer holds operation [operationUuid] of this device's own account
  /// and does not otherwise count for it here: a replacement for the
  /// owner's lost device, perhaps. Nothing of it is taken until this
  /// device's operator says to recover it (`confirmRecovery`, §6.6); the
  /// peer's member rows wait for that answer in the session. Asked once a
  /// meeting while the operator has not said. Without it no recovery is
  /// offered, and the peer is asked to pair as any other.
  final void Function(PeerSession session, String operationUuid, String? title)? onRecoveryOffered;

  /// Records of a batch that kept failing, skipped so the rest of the
  /// operation could arrive (see [applyFailures]). Each is the operator's
  /// to hear of and the backend's to report.
  final void Function(PeerSession session, List<PeerSkippedRecord> skipped)? onRecordsSkipped;

  /// Failed attempts at each batch, shared with the sessions a reconnect
  /// makes; one of its own counts none past this session, and never skips.
  final PeerApplyFailures applyFailures;

  final void Function(String message)? log;

  PeerSession({
    required this.link,
    required this.localDeviceId,
    required this.localDeviceName,
    required this.outbox,
    required this.cursors,
    required this.trust,
    required this.operations,
    required this.qsos,
    String? sharedOperationUuid,
    PeerShare? share,
    this.localAccountTag,
    this.localDeviceTag,
    this.localCall,
    PeerAdmission? admission,
    PeerJoinLimit? joinLimit,
    this.localCapabilities = const [],
    this.batchLimit = defaultBatchLimit,
    this.onChanged,
    this.onEphemeral,
    this.onEstablished,
    this.onRecoveryOffered,
    this.onRecordsSkipped,
    PeerApplyFailures? applyFailures,
    this.log,
  }) : applyFailures = applyFailures ?? PeerApplyFailures(),
       _localSharing = sharedOperationUuid,
       _localShare = share,
       admission = admission ?? PeerAdmission(operations.db),
       joinLimit = joinLimit ?? PeerJoinLimit();

  PeerSessionState _state = PeerSessionState.handshaking;
  PeerSessionState get state => _state;

  String? _refusedReason;
  String? get refusedReason => _refusedReason;

  PeerHello? _peer;

  /// Who the far side says it is — null until its `hello` arrives. The
  /// pairing prompt reads this.
  PeerHello? get peer => _peer;

  /// What each side has open. [_localSharing] is the only operation this
  /// device SERVES; [_peerSharing] is the only one it RECEIVES, whether or
  /// not it is the same one — an operation this device has never seen can
  /// only ever arrive under the name its owner gives it.
  String? _localSharing;
  String? _peerSharing;

  /// The join code this side puts on the air for [_localSharing], and the
  /// one the peer last put on the air for its own (shared-operations.md
  /// §5.2). Each crosses before any confirmation: it is what lets a
  /// stranger's device ask to join.
  PeerShare? _localShare;
  PeerShare? _peerShare;

  /// The join code the peer has on the air, or null.
  PeerShare? get peerShare => _peerShare;

  bool _localTrusts = false;
  bool _peerTrustsUs = false;
  bool _established = false;

  /// Mutual trust declared, both ways — the gate on ephemeral traffic, and
  /// on any operation that is not shared.
  bool get established => _established;

  /// The peer has a part in some shared operation this device holds (a row
  /// in its member list, or it is one of the owner's devices), so those
  /// operations' logs flow with no pairing, as [admission] allows each:
  /// membership is the confirmation for them, and for nothing else
  /// (shared-operations.md §6.6). No ephemeral traffic, and so no radio or
  /// screen control, rides it.
  bool get admitted => _admitted;
  bool _admitted = false;

  /// Some log may flow: what every durable-sync handler checks first. Each
  /// operation is then asked of [admission] on its own.
  bool get _carriesLogs => _established || _admitted;

  /// Which operation this side has asked the peer for — a mirror of the
  /// peer's declaration that outlives the catch-up itself, since the same
  /// operation keeps arriving as live pushes afterwards. Two jobs: it
  /// suppresses a duplicate request when nothing moved, and it is the
  /// admission gate in [_onEvents]. Null only while the peer names nothing.
  String? _catchUpOperation;

  /// The operation the PEER last asked this side for, or null. Only ever set
  /// to something [_onCatchUp] accepted, so it names an operation this
  /// device has open — the send direction's counterpart to
  /// [_catchUpOperation], and what tells [_pushLocal] there is somebody
  /// listening. A peer that never asked is not owed a live push.
  String? _servingOperation;

  /// Whether each direction has a batch in train — what [_refreshSyncState]
  /// reads. Both must be quiet for the session to read as caught up, or the
  /// device doing the SENDING would report itself idle while it feeds the
  /// other one a whole log.
  bool _receiveBusy = false;
  bool _serveBusy = false;

  /// The highest outbox `seq` this side has put on the wire, per operation.
  /// An optimization only: it saves resending, but the peer's own cursor is
  /// what decides correctness after a reconnect.
  final Map<String, int> _lastSentSeq = {};

  StreamSubscription<List<int>>? _subscription;
  StreamSubscription<Set<TableUpdate>>? _membershipChanges;
  bool _closed = false;

  /// The peer said `bye` before the session closed: it left on purpose,
  /// rather than the link failing under it.
  bool get peerLeft => _peerLeft;
  bool _peerLeft = false;

  /// Serializes the durable-sync handlers. They await the database, and two
  /// `events` batches arriving back-to-back must not interleave their
  /// apply-then-advance-cursor sequences — the second could otherwise
  /// advance the cursor past a batch the first has not committed yet.
  /// Ephemeral messages deliberately do not pass through here.
  Future<void> _tail = Future.value();

  Future<void> start() {
    _subscription = link.inbound.listen(_dispatch, onError: (Object e) => log?.call('peer link error: $e'));
    unawaited(link.closed.then((_) => _finish(PeerSessionState.closed)));
    _send(
      PeerMessage.hello(
        deviceId: localDeviceId,
        deviceName: localDeviceName,
        operationUuid: _localSharing,
        share: _localShare,
        accountTag: localAccountTag,
        deviceTag: localDeviceTag,
        call: localCall,
        capabilities: localCapabilities,
      ),
    );
    return Future.value();
  }

  /// Whether THIS side has declared trust — the operator answered, or the
  /// peer was already in the trust store.
  ///
  /// Not the same question as [state] leaving [PeerSessionState.needsPairing]:
  /// that needs BOTH sides, so a session sits in `needsPairing` after this
  /// operator has confirmed, while the far one has not. A caller asking
  /// "should I prompt?" must read this, or it re-asks an operator who has
  /// already answered, once per notification, until the far side confirms.
  bool get localTrusts => _localTrusts;

  /// This side may still declare trust: the peer said hello and the two
  /// are not paired, whether it waits in `needsPairing` or carries logs
  /// by membership. On an [admitted] session that declaration is the Link
  /// tap: it is what asks the far operator.
  bool get pairable => !_closed && _peer != null && !_localTrusts && !_established && (_state == PeerSessionState.needsPairing || _admitted);

  /// The question the pairing prompt asks this operator. Always, in
  /// `needsPairing`; on an [admitted] session only once the far side has
  /// declared trust, its operator having tapped Link or Allow, since
  /// membership alone never prompts (shared-operations.md §6.6). Nor does a
  /// peer that offered a recovery: its operator is asked that instead, and
  /// pairing would hand the peer this station's radios.
  bool get asksToPair => pairable && (_state == PeerSessionState.needsPairing || _peerTrustsUs) && !(_recoveryOffered.isNotEmpty && !_peerTrustsUs);

  /// The operator confirmed the peer shown in [peer]. Records the trust so
  /// this never asks again, then lets the session proceed.
  ///
  /// With [remember] false nothing is recorded: this side answers for this
  /// session only, and the caller records the trust once the far side has
  /// answered too. Trust recorded before then outlives a refusal.
  Future<void> acceptPairing({bool remember = true}) async {
    final peer = _peer;
    if (peer == null || _closed) return;
    if (remember) await trust.trust(peer.deviceId, name: peer.deviceName);
    await _enqueue(() => _declareTrust());
  }

  /// The operator declined. Refuses rather than silently idling, so the far
  /// side learns it was turned down instead of waiting forever.
  Future<void> rejectPairing() async {
    _send(PeerMessage.refuse(PeerRefusal.notTrusted));
    _refusedReason = PeerRefusal.notTrusted;
    await _finish(PeerSessionState.refused);
  }

  /// This side's shared operation changed — to another one, or to none — or
  /// the join code it puts on the air for it did. Announces it and
  /// re-evaluates the sync, all without touching the link: the session
  /// belongs to the DEVICE, and surviving an operation switch is the point
  /// of it.
  Future<void> setSharing(String? operationUuid, {PeerShare? share}) async {
    if (_closed || (_localSharing == operationUuid && _localShare == share)) return;
    _localShare = share;
    if (_localSharing == operationUuid) {
      _send(PeerMessage.sharing(operationUuid, share: share));
      return;
    }
    _localSharing = operationUuid;
    // Whatever was being served is over: the peer re-requests on hearing the
    // change below, and until it does, a stale [_serveBusy] left over from an
    // abandoned batch would read as a batch in train the moment this device
    // returns to the same operation.
    _servingOperation = null;
    _serveBusy = false;
    _send(PeerMessage.sharing(operationUuid, share: share));
    await _enqueue(_syncStateChanged);
    await _enqueue(_sendMembers);
  }

  /// Asks the peer to join the operation whose join code it has on the air
  /// ([peerShare]), as this device, under [call], [deviceName] and [note]
  /// (§5.3). Completes with the peer's `joined` once it is taken here, with
  /// this side's refusal of one it does not take, or with null when the peer
  /// puts no code on the air or the session closes first. The caller decides
  /// how long to wait.
  Future<PeerMessage?> join({required String code, String? call, required String deviceName, String? note}) {
    final share = _peerShare;
    if (share == null || _closed) return Future.value(null);
    _joining?.complete(null);
    final asked = Completer<PeerMessage?>();
    _joining = asked;
    _joiningOperation = share.operationUuid;
    _send(PeerMessage.join(code: code, call: call, deviceName: deviceName, note: note));
    return asked.future;
  }

  /// The [join] waiting on its answer, and the operation it asked for: a
  /// `joined` that arrives with none waiting, or for another operation, is
  /// dropped, or any peer could hand this device a membership.
  Completer<PeerMessage?>? _joining;
  String? _joiningOperation;

  /// Called when this device's own outbox has grown. No-op unless the
  /// session is past catch-up, since catch-up already sends everything.
  Future<void> pushLocal() => _enqueue(_pushLocal);

  /// Sends one ephemeral message — dropped, not queued, unless the session
  /// is established. The caller owns choosing a type the peer understands;
  /// an unknown type costs the peer nothing (`PeerMessage.decode`).
  void sendEphemeral(PeerMessage message) {
    if (!_established || _closed) return;
    _send(message);
  }

  Future<void> close() async {
    await _finish(PeerSessionState.closed);
  }

  /// [close], telling the peer first that this device is going away on
  /// purpose ([PeerMessageType.bye]).
  Future<void> leave() async {
    _send(PeerMessage.bye());
    await _finish(PeerSessionState.closed);
  }

  /// First look at every inbound frame. Ephemeral types are delivered
  /// immediately; everything else joins the serialized sync queue.
  void _dispatch(List<int> raw) {
    final message = PeerMessage.decode(raw);
    // Unreadable — dropped, never fatal.
    if (message == null) return;

    switch (message.type) {
      // Not queued behind the sync handlers: a batch still applying there
      // would hold the close back, and the peer that sent this is gone.
      case PeerMessageType.bye:
        _peerLeft = true;
        unawaited(_finish(PeerSessionState.closed));
      case PeerMessageType.hello:
      case PeerMessageType.trusted:
      case PeerMessageType.refuse:
      case PeerMessageType.sharing:
      case PeerMessageType.members:
      case PeerMessageType.join:
      case PeerMessageType.joined:
      case PeerMessageType.catchUp:
      case PeerMessageType.events:
      case PeerMessageType.ack:
        _enqueue(() => _handle(message));
      default:
        // Every type this build does not handle above is ephemeral by
        // definition — including types a newer build invented, which a
        // consumer is free to ignore. Gated on established: nothing an
        // untrusted device sends reaches the app.
        // `_closed` too, though today's teardown cancels the subscription
        // with no await in between: that ordering is one refactor away from
        // delivering into a torn-down consumer, and this check costs nothing.
        if (_established && !_closed) onEphemeral?.call(this, message);
    }
  }

  Future<void> _enqueue(Future<void> Function() work) {
    final next = _tail.then((_) async {
      if (_closed) return;
      try {
        await work();
      } catch (e) {
        log?.call('peer session error: $e');
      }
    });
    _tail = next;
    return next;
  }

  Future<void> _handle(PeerMessage message) async {
    switch (message.type) {
      case PeerMessageType.hello:
        await _onHello(message);
      case PeerMessageType.trusted:
        _peerTrustsUs = true;
        await _maybeEstablish();
        // Nothing else changes on an admitted session, whose state already
        // reads connected: without this the prompt never hears to open.
        if (asksToPair) onChanged?.call(this);
      case PeerMessageType.refuse:
        _refusedReason = message.reason ?? PeerRefusal.notTrusted;
        await _finish(PeerSessionState.refused);
      case PeerMessageType.sharing:
        _peerSharing = message.operationUuid;
        _setPeerShare(message.share);
        // A peer that opens an operation this device recovers carries it.
        if (!_admitted && !_established && await _admits()) _admitted = true;
        await _syncStateChanged();
      case PeerMessageType.members:
        await _onMembers(message);
      case PeerMessageType.join:
        await _onJoin(message);
      case PeerMessageType.joined:
        await _onJoined(message);
      case PeerMessageType.catchUp:
        await _onCatchUp(message);
      case PeerMessageType.events:
        await _onEvents(message);
      case PeerMessageType.ack:
        await _onAck(message);
    }
  }

  Future<void> _onHello(PeerMessage message) async {
    final hello = message.helloOrNull;
    if (hello == null) return;
    if (_peer != null) return; // a second hello changes nothing
    _peer = hello;
    _peerSharing = hello.operationUuid;
    _setPeerShare(hello.share);

    if (hello.protocolVersion != peerProtocolVersion) {
      return _refuse(PeerRefusal.protocolVersion);
    }
    // Its own announcement, reflected back by a broadcast it can hear — or
    // a genuine second install carrying a cloned id. Either way this device
    // must not sync with itself: the outbox and the cursor would chase each
    // other, and every record would look like it came from elsewhere.
    if (hello.deviceId == localDeviceId) {
      return _refuse(PeerRefusal.sameDevice);
    }

    _admitted = await _admits();
    if (await trust.isTrusted(hello.deviceId)) {
      await trust.markSeen(hello.deviceId);
      await _declareTrust();
    } else if (!_admitted) {
      _setState(PeerSessionState.needsPairing);
    }
    // A member is not asked about: the approval that admitted it was the
    // room's decision, and pairing would hand it the radios too.
    if (_admitted) await _syncStateChanged();
    await _sendMembers();
    if (_closed) return;
    final db = admission.db;
    _membershipChanges = db
        .tableUpdates(TableUpdateQuery.onAllTables([db.sharedOperations, db.sharedMembers, db.sharedRecoveries]))
        .listen((_) => unawaited(_enqueue(_membershipChanged)));
  }

  /// The member list or this device's own rows changed: a member approved
  /// while the session is up gets the log now, from the room (§6.6), and one
  /// removed stops. A catch-up the change cut off is asked for again from
  /// the cursor once it is admitted again, so nothing dropped meanwhile is
  /// skipped by the next live push.
  Future<void> _membershipChanged() async {
    final peer = _peer;
    if (peer == null || _closed) return;
    final admitted = await _admits();
    _admitted = admitted;
    // As at hello: a peer no longer admitted, and not paired, waits on its
    // operator. One admitted again reads as what it carries, below.
    if (!admitted && !_established) _setState(PeerSessionState.needsPairing);
    await _sendMembers();
    // The rows offered with a recovery, merged once its operator said yes,
    // and let go only once merged.
    for (final MapEntry(key: operationUuid, value: offer) in _recoveryOffers.entries.toList()) {
      if ((await _access(operationUuid, offered: true)).intake == null) continue;
      await _onMembers(offer, offered: true);
      _recoveryOffers.remove(operationUuid);
    }
    final pending = _catchUpOperation;
    if (pending != null && (!_carriesLogs || (await _access(pending)).intake == null)) {
      _catchUpOperation = null;
      _receiveBusy = false;
    }
    await _syncStateChanged();
  }

  /// What [_sendMembers] last sent, so a table change that left the rows as
  /// they were sends nothing.
  String? _membersSent;

  /// The member rows of the operation this side has open, to a peer with a
  /// part in it: a member at any status, or one of the owner's devices
  /// (§6.6), confirmed or not, so a removal reaches a device no longer
  /// admitted to the log. `call`, `deviceName` and `note` of rows that are
  /// not active go only to a peer that decides on them.
  Future<void> _sendMembers() async {
    final peer = _peer;
    final operationUuid = _localSharing;
    if (peer == null || operationUuid == null || _closed) return;
    final shared = SharedOperationsRepository(admission.db);
    if (await shared.get(operationUuid) == null) return;
    final access = await _access(operationUuid);
    if (!access.serve && access.intake == null) return;
    final decides = await admission.decidesFor(peer, operationUuid, localAccountTag: localAccountTag);
    final rows = [for (final row in await shared.members(operationUuid)) decides || memberGrants(row) ? row : _withoutSelfReport(row)];
    if (rows.isEmpty) return;
    final record = await operations.get(operationUuid);
    final message = PeerMessage.members(
      operationUuid,
      rows,
      ownerTag: await shared.ownerTagOf(operationUuid),
      title: record == null ? null : shareTitleOf(record),
    );
    final encoded = jsonEncode(message.fields);
    if (encoded == _membersSent) return;
    _membersSent = encoded;
    _send(message);
  }

  static Map<String, dynamic> _withoutSelfReport(Map<String, dynamic> row) {
    const self = ['call', 'deviceName', 'note'];
    return {
      for (final entry in row.entries)
        if (!self.contains(entry.key)) entry.key: entry.value,
      if (row['at'] is Map)
        'at': {
          for (final entry in (row['at'] as Map).entries)
            if (!self.contains(entry.key)) entry.key: entry.value,
        },
    };
  }

  /// Whether the session carries logs with no pairing: the peer has a part
  /// in some shared operation this device holds, or has open one this device
  /// recovers (§6.6), which admits only the peer holding it.
  Future<bool> _admits() async {
    if (await admission.admitsWithoutPairing(_peer!, localAccountTag: localAccountTag)) return true;
    final open = _peerSharing;
    return open != null && !_established && (await _access(open)).intake != null;
  }

  /// The `members` message each recovery was offered with, held until this
  /// device's operator answers (§6.6), and the operations offered in this
  /// meeting: each is asked about once per meeting.
  final _recoveryOffers = <String, PeerMessage>{};
  final _recoveryOffered = <String>{};

  /// Member rows from a peer with a part in the operation, for one this
  /// device holds a role in, or recovers: each field judged by the writer it
  /// carries. One of this account's own operations, from a peer that does
  /// not count for it here, is offered for recovery instead (§6.6).
  Future<void> _onMembers(PeerMessage message, {bool offered = false}) async {
    final operationUuid = message.operationUuid;
    if (_peer == null || operationUuid == null) return;
    final shared = SharedOperationsRepository(admission.db);
    final access = await _access(operationUuid, offered: offered);
    if (access.serve || access.intake != null) {
      if (await shared.get(operationUuid) != null || await shared.recovering(operationUuid, localAccountTag)) {
        await shared.mergeMembers(operationUuid, message.memberRows);
      }
      return;
    }
    final account = localAccountTag;
    final ask = onRecoveryOffered;
    // One of the account's own devices is paired as ever, unshared
    // operations and all.
    if (ask == null || account == null || message.membersOwnerTag != account || _peer!.sameAccountAs(account)) return;
    // Only a device that does not hold the operation is asked: one that does
    // lost nothing, and takes what it lacks from LoFi. That also keeps any
    // peer's word on the owner from outranking what this device holds.
    final db = admission.db;
    if (await shared.get(operationUuid) != null || await shared.recovering(operationUuid, account)) return;
    if (await (db.select(db.operations)..where((o) => o.uuid.equals(operationUuid))).getSingleOrNull() != null) return;
    _recoveryOffers[operationUuid] = message;
    if (!_recoveryOffered.add(operationUuid)) return;
    ask(this, operationUuid, message.membersTitle);
    onChanged?.call(this);
  }

  /// A device asking to join the operation this side puts on the air. It
  /// hears back whatever happens here: one that hears nothing waits out its
  /// time and asks LoFi, which may not know the code yet.
  Future<void> _onJoin(PeerMessage message) async {
    final peer = _peer;
    if (peer == null) return;
    final share = _localShare?.operationUuid == _localSharing ? _localShare : null;
    final PeerMessage answer;
    try {
      answer = await answerJoin(
        admission.db,
        message,
        peer: peer,
        share: share,
        localAccountTag: localAccountTag,
        localDeviceTag: localDeviceTag,
        limit: joinLimit,
      );
    } catch (_) {
      _send(PeerMessage.joinRefused('unexpected'));
      rethrow;
    }
    _send(answer);
  }

  /// The answer to this side's [join]. A membership it carries is kept as
  /// one learned in the room, which LoFi has not listed yet (§6.3), before
  /// the caller hears of it: the rows that follow it in `members` messages
  /// are taken only for an operation this device holds a role in.
  Future<void> _onJoined(PeerMessage message) async {
    final asked = _joining;
    final operationUuid = _joiningOperation;
    if (asked == null) return;
    var answer = message;
    final entry = message.fields['shared_operation'];
    if (entry is Map) {
      final membership = membershipFromEntry(entry.cast<String, dynamic>(), learnedFrom: 'peer', unknownToLofiSinceMillis: realNowMillis());
      if (membership == null || membership.uuid.value != operationUuid) return;
      final shared = SharedOperationsRepository(admission.db);
      final held = await shared.get(operationUuid!);
      if (await _refusalOf(membership, held) case final code?) return _answered(asked, PeerMessage.joinRefused(code));
      if (held != null && held.state == 'shared' && held.status == 'active' && !held.removed) {
        // A device already in stays in at its level, and its operator hears
        // that: what changes either is its own member row, judged by the
        // writer the row carries (§4.3).
        answer = PeerMessage.joinedAs({
          ...entry.cast<String, dynamic>(),
          'member': {'status': held.status, 'level': held.level},
        });
      } else {
        // A membership that ended, by LoFi never hearing of it among other
        // ways, is a new one when joined again: kept with its old clock, the
        // 7-day rule (§6.3) would end it again at the next 404.
        await shared.put(
          held == null || held.state != 'shared'
              ? membership
              : membership.copyWith(learnedFrom: Value(held.learnedFrom), unknownToLofiSinceMillis: Value(held.unknownToLofiSinceMillis)),
        );
        // The request this device filed is its own change, kept to carry up:
        // until LoFi has it, it stands over LoFi's older word on the row
        // (§6.6), or a decline LoFi still lists from an earlier request is
        // put back over it at the next refresh.
        final own = entry['member'];
        final deviceTag = admission.db.recordMaker?.call()?.deviceTag;
        if (own is Map && own['status'] == 'pending' && deviceTag != null && own['deviceTag'] == deviceTag) {
          await shared.mergeMembers(operationUuid, [own.cast<String, dynamic>()]);
        }
      }
      // The answering device's own row, taken as the membership is, on its
      // word: judged by its writer, a manager's row LoFi has served fails,
      // since LoFi keeps no `acct` for the owner who made it manager.
      final answering = _peer?.deviceTag;
      for (final row in message.memberRows) {
        if (answering != null && row['deviceTag'] == answering && await shared.member(operationUuid, answering) == null) {
          await shared.putMember(operationUuid, row, synced: true);
        }
      }
      // As on the side asked: admitted now, not when the table's change
      // comes round, or the caller hears of the join while the session
      // still waits to pair, and its operator is asked.
      await _membershipChanged();
    }
    _answered(asked, answer);
  }

  /// Hands the caller of [join] waiting on [asked] its [answer].
  void _answered(Completer<PeerMessage?> asked, PeerMessage answer) {
    // A second join, or the session closing, may have answered this one
    // while the rows were written: that one is the caller's now.
    if (identical(_joining, asked)) {
      _joining = null;
      _joiningOperation = null;
    }
    if (!asked.isCompleted) asked.complete(answer);
  }

  /// The refusal's code for an answer that gives this device [membership], or
  /// null when it is taken; [held] is what this device holds already. The
  /// peer chose the operation it puts on the air, and an ended membership
  /// takes its log off this device (§6.7): an answer lets this device in, and
  /// can neither end a sharing nor say whose a held operation is.
  Future<String?> _refusalOf(SharedOperationsCompanion membership, SharedOperationRow? held) async {
    if (membership.state.value != 'shared' || membership.removed.value || !const ['pending', 'active'].contains(membership.status.value)) return 'unexpected';
    final db = admission.db;
    final uuid = membership.uuid.value;
    final said = membership.ownerTag.value;
    final known = await SharedOperationsRepository(db).ownerTagOf(uuid);
    if (held?.role == 'owner' || localAccountTag != null && (said == localAccountTag || known == localAccountTag)) return 'own_operation';
    if (known != null) return said == known ? null : 'unexpected';
    // One held under no sharing is this device's own.
    final own = held == null && await (db.select(db.operations)..where((o) => o.uuid.equals(uuid))).getSingleOrNull() != null;
    return own ? 'own_operation' : null;
  }

  void _setPeerShare(PeerShare? share) {
    if (share == _peerShare) return;
    _peerShare = share;
    onChanged?.call(this);
  }

  Future<void> _declareTrust() async {
    if (_localTrusts) return;
    _localTrusts = true;
    _send(PeerMessage.trusted());
    await _maybeEstablish();
  }

  Future<void> _maybeEstablish() async {
    if (!_localTrusts || !_peerTrustsUs || _established || _closed) return;
    // Set in the same tick the last `trusted` is handled, with no await in
    // between: ephemeral messages bypass the queue and are dropped until
    // this is set, and the peer sends its snapshots the moment IT
    // establishes. A forgotten device is handled by closing its sessions
    // (`PeerService.revokeTrust`), not by asking the store again here.
    _established = true;
    // Before _syncStateChanged, which sets the state this notification
    // should not clobber — and snapshots sent from here must already pass
    // sendEphemeral's established gate.
    onEstablished?.call(this);
    await _syncStateChanged();
  }

  /// Re-derives what the RECEIVE direction should be doing from the peer's
  /// sharing declaration. Runs on establish and on either side's `sharing`
  /// change — this side's own change matters here only because it can turn
  /// the session from carrying nothing into carrying something.
  Future<void> _syncStateChanged() async {
    if (!_carriesLogs || _closed) return;
    final incoming = _peerSharing;
    if (incoming == null) {
      // Any catch-up in train is for an operation the peer has since left.
      // Batches still in flight name their operation, so the guards in
      // _onEvents / _onCatchUp make them harmless; the request state resets.
      _catchUpOperation = null;
      _receiveBusy = false;
      _refreshSyncState();
      return;
    }
    if (_catchUpOperation == incoming) {
      _refreshSyncState();
      return;
    }
    if ((await _access(incoming)).intake == null) {
      // Silently, and without refusing the session: the pair stays up for
      // ephemeral traffic and for any operation they DO share. Nothing is
      // requested, so the guard in _onEvents drops an unsolicited batch.
      _catchUpOperation = null;
      _receiveBusy = false;
      _refreshSyncState();
      return;
    }
    _catchUpOperation = incoming;
    _receiveBusy = true;
    _refreshSyncState();
    final peerDeviceId = _peer!.deviceId;
    final since = await cursors.lastAppliedSeq(peerDeviceId, incoming);
    _send(PeerMessage.catchUp(incoming, since));
  }

  /// What [admission] allows for [operationUuid] with this peer — see this
  /// file's header. Asked again on every change of what either side shares,
  /// and on every batch, never cached for longer: a membership changes
  /// under a live session.
  ///
  /// A recovery takes only from the peer that has the operation open, or
  /// the rows it [offered] with the question (§6.6): without this, any
  /// stranger nearby could write member rows into a recovered operation.
  Future<PeerOperationAccess> _access(String operationUuid, {bool offered = false}) async {
    final access = await admission.access(_peer!, operationUuid, localAccountTag: localAccountTag, confirmed: _established);
    return access.recovery && !offered && _peerSharing != operationUuid ? PeerOperationAccess.none : access;
  }

  /// Both directions in one label. `connected` only when there is nothing to
  /// carry either way; anything in train is `syncing`; quiet with something
  /// shared is `live`.
  ///
  /// Each busy flag counts only while its own direction is still running.
  /// A serve interrupted mid-backlog — the operator closes the operation
  /// between a full batch and its ack — leaves [_serveBusy] set with no ack
  /// coming to clear it, and reading it unconditionally would pin a healthy
  /// session at `syncing` for as long as it lives.
  void _refreshSyncState() {
    if (!_carriesLogs || _closed) return;
    final receiving = _catchUpOperation != null;
    final serving = _servingOperation != null && _servingOperation == _localSharing;
    if (!receiving && !serving) {
      _setState(PeerSessionState.connected);
      return;
    }
    final busy = (receiving && _receiveBusy) || (serving && _serveBusy);
    _setState(busy ? PeerSessionState.syncing : PeerSessionState.live);
  }

  /// The peer wants this device's outbox for an operation from `sinceSeq` on.
  Future<void> _onCatchUp(PeerMessage message) async {
    // Established, not merely trusted by this side: a peer that sends its
    // hello and never its `trusted` is in no peer list, so nothing on screen
    // would show the log being read.
    if (!_carriesLogs) return;
    final operationUuid = message.operationUuid;
    // Only the operation this side currently has open is served. A peer
    // asking for anything else — stale, confused, or probing — gets silence,
    // and its own _syncStateChanged re-requests when this side next opens it.
    if (operationUuid == null || operationUuid != _localSharing) return;
    final sinceSeq = message.intSinceSeq ?? 0;
    _lastSentSeq[operationUuid] = sinceSeq;
    // Somebody is listening: from here on, local writes push live to them,
    // whether or not they share anything back.
    _servingOperation = operationUuid;
    _serveBusy = true;
    _refreshSyncState();
    await _sendBatchAfter(operationUuid, sinceSeq);
  }

  Future<void> _sendBatchAfter(String operationUuid, int sinceSeq) async {
    // Asked again for each batch: a peer removed mid-session stops here,
    // with an empty last batch, or its request would read as one in train
    // for as long as the link lives.
    if (!(await _access(operationUuid)).serve) {
      _servingOperation = null;
      _serveBusy = false;
      _send(PeerMessage.eventsBatch(operationUuid, const [], hasMore: false));
      _refreshSyncState();
      return;
    }
    final rows = await outbox.eventsSince(operationUuid, sinceSeq, limit: batchLimit);
    if (rows.isEmpty) {
      _send(PeerMessage.eventsBatch(operationUuid, const [], hasMore: false));
      _serveBusy = false;
      _refreshSyncState();
      return;
    }
    final decoded = [for (final row in rows) (row, _decodeRow(row.data))];
    final held = {
      ...await operations.heldByLofi([
        for (final (row, data) in decoded)
          if (row.kind == PeerEventKind.operation) ?data['uuid'] as String?,
      ]),
      ...await qsos.heldByLofi([
        for (final (row, data) in decoded)
          if (row.kind == PeerEventKind.qso) ?data['uuid'] as String?,
      ]),
    };
    final payload = [for (final (row, data) in decoded) PeerEventPayload(seq: row.seq, kind: row.kind, data: data, held: held.contains(data['uuid'])).toJson()];
    final lastSeq = rows.last.seq;
    if (lastSeq > (_lastSentSeq[operationUuid] ?? 0)) _lastSentSeq[operationUuid] = lastSeq;
    // `hasMore` is honest about the batch limit, not about whether the peer
    // has caught up with a log still being written: a full batch means ask
    // again, and the peer does exactly that on ack.
    final hasMore = rows.length >= batchLimit;
    _send(PeerMessage.eventsBatch(operationUuid, payload, hasMore: hasMore));
    _serveBusy = hasMore;
    _refreshSyncState();
  }

  Future<void> _onEvents(PeerMessage message) async {
    if (!_carriesLogs) return;
    final operationUuid = message.operationUuid;
    // Only the catch-up actually in train is applied: a batch must name the
    // operation this side asked for, which is the one the peer declared.
    // Anything else — a batch still in flight when sharing moved, an
    // unsolicited push at an operation nobody asked about — is dropped
    // WITHOUT advancing any cursor, so its records are re-served from where
    // the cursor stands if sharing later lines up.
    //
    // What this does NOT do is bound a trusted peer to one operation: the
    // declaration it is checked against is the PEER's, so a paired device
    // can reach any operation whose uuid it knows by declaring it first.
    // That is inside the protocol's stated trust model, not outside it —
    // the same device can already tune this station's radio, and nothing
    // here authenticates anyone (see peer_protocol.dart's header). The
    // gate is against a misdirected batch, not against a hostile peer.
    if (operationUuid == null || operationUuid != _catchUpOperation) return;
    // Asked again for each batch, as for serving: a membership ended since
    // the request takes nothing more. Without advancing the cursor, so what
    // is dropped is asked for again from it if the peer is admitted again
    // (_membershipChanged).
    final intake = (await _access(operationUuid)).intake;
    if (intake == null) {
      _receiveBusy = false;
      _refreshSyncState();
      return;
    }
    final events = message.events;
    if (events.isEmpty) {
      _receiveBusy = message.hasMore;
      _refreshSyncState();
      return;
    }

    final operationRecords = <Map<String, dynamic>>[];
    final qsoRecords = <Map<String, dynamic>>[];
    final held = <String>{};
    var highestSeq = 0;
    for (final event in events) {
      if (event.seq > highestSeq) highestSeq = event.seq;
      if (event.held && event.data['uuid'] is String) held.add(event.data['uuid'] as String);
      // Admission was for this operation alone: a peer let in by its member
      // list may write nothing of any other, which on the owner's device
      // would go up through the owner's account.
      final foreign = intake.shared && (event.kind == PeerEventKind.operation ? event.data['uuid'] : event.data['operation']) != operationUuid;
      switch (event.kind) {
        case PeerEventKind.operation when !foreign:
          operationRecords.add(event.data);
        case PeerEventKind.qso when !foreign:
          qsoRecords.add(event.data);
        // A kind this build doesn't know still advances the cursor: it came
        // from a peer on the SAME protocol version, so refusing to move past
        // it would wedge catch-up forever on a record we can never apply.
      }
    }

    final batchIntake = PeerIntake(changes: intake.changes, shared: intake.shared, ownerTag: intake.ownerTag, cleanWhenHeld: intake.cleanWhenHeld, held: held);
    try {
      // Operations first: a QSO can reference an operation this device has
      // never seen, and applying the parent first means the counters its
      // insert refreshes land on a row that exists.
      if (operationRecords.isNotEmpty) await operations.mergeFromPeer(operationRecords, intake: batchIntake);
      if (qsoRecords.isNotEmpty) await qsos.mergeFromPeer(qsoRecords, intake: batchIntake);
    } catch (e) {
      // The cursor deliberately does NOT advance — see this file's header:
      // it may only move past what committed. But the session must not just
      // stop either: the peer is waiting on an ack it will never get, with
      // no timeout behind it, so both sides would sit in `syncing` forever
      // on one bad record or a transient lock. Ending the session lets the
      // service's normal reconnect retry the same batch from the same
      // cursor, which is what gets a transient failure past it. One that
      // keeps failing is applied a record at a time, below.
      final deviceId = _peer!.deviceId;
      final skipped = applyFailures.failed(deviceId, operationUuid, await cursors.lastAppliedSeq(deviceId, operationUuid))
          ? await _applyEachSkippingFailures(operationRecords, qsoRecords, batchIntake: batchIntake)
          : null;
      if (_closed) return;
      // A database refusing writes fails every record on its own too, and
      // skipping them would lose the batch to a lock.
      if (skipped == null || (skipped.isNotEmpty && !await cursors.writable(deviceId, operationUuid))) {
        log?.call('apply failed, dropping the session so catch-up can retry: $e');
        await _finish(PeerSessionState.closed);
        return;
      }
      try {
        await cursors.advanceTo(deviceId, operationUuid, highestSeq);
      } catch (e) {
        log?.call('apply failed, dropping the session so catch-up can retry: $e');
        await _finish(PeerSessionState.closed);
        return;
      }
      applyFailures.cleared(deviceId, operationUuid);
      if (skipped.isNotEmpty) {
        log?.call('apply kept failing; skipped ${skipped.length} record(s) so the rest can arrive');
        onRecordsSkipped?.call(this, skipped);
      }
      _send(PeerMessage.ack(operationUuid, highestSeq));
      _receiveBusy = message.hasMore;
      _refreshSyncState();
      return;
    }
    applyFailures.cleared(_peer!.deviceId, operationUuid);

    await cursors.advanceTo(_peer!.deviceId, operationUuid, highestSeq);
    _send(PeerMessage.ack(operationUuid, highestSeq));
    _receiveBusy = message.hasMore;
    _refreshSyncState();
  }

  /// A batch that kept failing, one record at a time and in the batch's
  /// order, so only the records that fail on their own are lost to it.
  Future<List<PeerSkippedRecord>> _applyEachSkippingFailures(
    List<Map<String, dynamic>> operationRecords,
    List<Map<String, dynamic>> qsoRecords, {
    required PeerIntake batchIntake,
  }) async {
    final skipped = <PeerSkippedRecord>[];
    for (final (isQso, records) in [(false, operationRecords), (true, qsoRecords)]) {
      for (final record in records) {
        try {
          await (isQso ? qsos.mergeFromPeer([record], intake: batchIntake) : operations.mergeFromPeer([record], intake: batchIntake));
        } catch (e, st) {
          skipped.add(PeerSkippedRecord(isQso: isQso, uuid: record['uuid'] as String?, error: e, stackTrace: st));
        }
      }
    }
    return skipped;
  }

  Future<void> _onAck(PeerMessage message) async {
    if (!_carriesLogs) return;
    final operationUuid = message.operationUuid;
    if (operationUuid == null || operationUuid != _localSharing) return;
    final seq = message.intSeq ?? 0;
    if (seq > (_lastSentSeq[operationUuid] ?? 0)) _lastSentSeq[operationUuid] = seq;
    // Whatever the peer just acked may not have been everything — either the
    // batch hit its limit, or local writes landed while it was in flight.
    await _sendBatchAfter(operationUuid, seq);
  }

  Future<void> _pushLocal() async {
    if (!_carriesLogs || _closed) return;
    final operationUuid = _localSharing;
    // Gated on the PEER having asked for this operation, not on what it
    // shares back: the device a peer is pulling FROM sees that peer sharing
    // nothing, and gating on a shared operation would hand it the backlog
    // once and then never another QSO until the link dropped.
    if (operationUuid == null || operationUuid != _servingOperation) return;
    await _sendBatchAfter(operationUuid, _lastSentSeq[operationUuid] ?? 0);
  }

  Future<void> _refuse(String reason) async {
    _send(PeerMessage.refuse(reason));
    _refusedReason = reason;
    await _finish(PeerSessionState.refused);
  }

  void _send(PeerMessage message) {
    if (_closed) return;
    link.send(message.encode());
  }

  Future<void> _finish(PeerSessionState finalState) async {
    if (_closed) return;
    _closed = true;
    _joining?.complete(null);
    _joining = null;
    _setState(finalState);
    await _membershipChanges?.cancel();
    _membershipChanges = null;
    await _subscription?.cancel();
    _subscription = null;
    await link.close();
  }

  void _setState(PeerSessionState next) {
    if (_state == next) return;
    _state = next;
    onChanged?.call(this);
  }

  Map<String, dynamic> _decodeRow(String json) {
    final decoded = jsonDecodeMap(json);
    return decoded ?? const {};
  }
}

/// Tolerant JSON-object decode — a row this device wrote itself should always
/// parse, so a failure is a corrupt row rather than untrusted input, and
/// dropping just that row beats failing the whole batch.
Map<String, dynamic>? jsonDecodeMap(String json) {
  try {
    final decoded = jsonDecode(json);
    return decoded is Map ? decoded.cast<String, dynamic>() : null;
  } catch (_) {
    return null;
  }
}
