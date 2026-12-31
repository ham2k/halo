// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// One live conversation with one PEER DEVICE (HALO-310, HALO-334).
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
//     (HALO-365): what this device receives follows the operations the PEER
//     declares it carries, and what it sends follows its own ([setSharing] /
//     the `sharing` message). A device carries every shared operation it
//     holds, open or not, and the one its operator has open
//     (peer-network.md §5); one link carries every one of them.
//
// What may be received or served is decided one operation at a time, by
// [PeerAdmission] (docs/design/shared-operations.md §6.6). A shared operation
// follows its member list: an active member or one of the owner's devices is
// served it and taken from, with every change held to its maker's level, and
// a peer with a row at any other status hands over only what this device has
// never held. Such a peer needs no pairing for it ([admitted]), and the
// answer is asked again whenever the member list changes under the session.
// Any other operation crosses only between devices of one account's group,
// its guests included (peer-network.md §5.2).
//
// Stopping is asymmetric with it: closing an operation stops what this
// device SERVES, never what it receives, since the peer is still in that
// operation and still logging. The master switch and leaving the group are
// what stop the inbound side.
//
// That asymmetry is what lets an operation created on one device reach the
// other at all. A device can only ever declare an operation it HAS, so
// requiring the two declarations to match — as this once did — left a brand
// new operation unreachable: the far side had nothing to name. Following the
// peer's declaration instead, it pulls the operation and its log, and the
// operator finds it in their list. An unshared operation stays receive-only
// there until they open it: the outbox holds it only while it is open, so
// nothing is served for an unshared operation the operator is not in. A
// shared one is carried whether open or not, so what this device merges of
// it is passed on to its other peers (peer-network.md §5.1).
//
// The shape of a session, in order:
//   1. Both sides send `hello`, unprompted, on connect, and each its
//      address book (`peers`) once it has the other's.
//   2. Each side independently decides whether the two devices are in a
//      group together (`PeerGroupStore`, peer-network.md §5.2), and sends
//      the other the guest lists it is on (`guests`). Two devices in no
//      group wait in `needsPairing` until one offers the other a place
//      (`groupOffer`) or asks for one (`groupAsk`) and the other's operator
//      agrees: the approving device lists the new one, the list crosses,
//      and both find the two in a group. A list that puts them in one with
//      neither operator asked is the peer's word alone, and waits for this
//      one's Add or Join ([_settleClaim]). A peer with a part in a shared
//      operation this device holds is not asked about: its logs flow as
//      [PeerAdmission] allows, with or without a group.
//   3. Each side that finds them in a group sends `trusted`.
//   4. Nothing flows until BOTH have — see [_maybeEstablish]. Each side
//      reads its own copy of the lists, which may not agree yet: the peer
//      may have been approved while this device was away.
//   5. Established. For each operation the peer names as carried, this side
//      asks for that operation's outbox after its own durable cursor,
//      applies what comes back, and acks; the acked side sends the next
//      batch, until there is nothing left and the session reads as caught
//      up. A `sharing` change re-runs this against the new list.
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
import '../db/database.dart' show PeerGuestRow, SharedOperationRow, SharedOperationsCompanion;
import '../repo/member_rows.dart';
import '../repo/operations_repository.dart';
import '../repo/owner_sharing.dart' show shareTitleOf;
import '../repo/peer_intake.dart';
import '../repo/qsos_repository.dart';
import '../repo/shared_operations_repository.dart';
import 'peer_admission.dart';
import 'peer_apply_failures.dart';
import 'peer_book.dart';
import 'peer_join.dart';
import 'peer_link.dart';
import 'peer_protocol.dart';
import 'peer_guests.dart';
import 'peer_outbox.dart';

part 'peer_session_claims.dart';
part 'peer_session_serving.dart';

enum PeerSessionState {
  /// `hello` sent, the peer's not yet received or not yet acted on.
  handshaking,

  /// The peer identified itself and the two are in no group together.
  /// Nothing flows until one offers the other a place and it is taken.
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

  /// The port this device's link server listens on, said in the hello so
  /// the peer can dial back; null while it has none.
  final int? localLinkPort;

  /// Decides, operation by operation, what this session carries.
  final PeerAdmission admission;

  /// How many joins each device may send this one (§5.1): one for every
  /// session, so a device dialling again does not start a fresh count.
  final PeerJoinLimit joinLimit;

  final PeerOutbox outbox;
  final PeerCursorStore cursors;
  final PeerGroupStore groups;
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

  /// The peer's address book (`peers`, peer-network.md §4.5), each time it
  /// sends one. Fired once the peer's hello is in, established or not: the
  /// book crosses before any trust, and what the far side puts in it for a
  /// stranger is its own to limit.
  final void Function(PeerSession session, List<PeerBookEntry> entries)? onPeers;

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

  /// A batch from the peer was merged and acked: what this device took of it
  /// is in its own tables now, for its outbox to pass on to its other peers
  /// at once rather than after the debounce a local write waits for
  /// (peer-network.md §5.1).
  final void Function(PeerSession session)? onMerged;

  /// Records of a batch that kept failing, skipped so the rest of the
  /// operation could arrive (see [applyFailures]). Each is the operator's
  /// to hear of and the backend's to report.
  final void Function(PeerSession session, List<PeerSkippedRecord> skipped)? onRecordsSkipped;

  /// The guest lists changed, by an approval made on this session or a list
  /// the peer sent: every session's peer may be in or out of a group with
  /// this device now, and owed the lists ([groupsChanged]). This session has
  /// already been told.
  final void Function(PeerSession session)? onGroupsChanged;

  /// The peer has taken [contacts], which LoFi has never held, from this
  /// device, which is out of the operation (shared-operations.md §6.7).
  final void Function(PeerSession session, String operationUuid, Set<String> contacts)? onTaken;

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
    required this.groups,
    required this.operations,
    required this.qsos,
    String? sharedOperationUuid,
    Set<String> carriedOperations = const {},
    PeerShare? share,
    this.localAccountTag,
    this.localDeviceTag,
    this.localCall,
    this.localLinkPort,
    PeerAdmission? admission,
    PeerJoinLimit? joinLimit,
    this.localCapabilities = const [],
    this.batchLimit = defaultBatchLimit,
    this.onChanged,
    this.onEphemeral,
    this.onPeers,
    this.onEstablished,
    this.onRecoveryOffered,
    this.onRecordsSkipped,
    this.onMerged,
    this.onGroupsChanged,
    this.onTaken,
    PeerApplyFailures? applyFailures,
    this.log,
  }) : applyFailures = applyFailures ?? PeerApplyFailures(),
       _localSharing = sharedOperationUuid,
       _localCarries = carriedOperations,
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

  /// What each side has open, and what else it carries (peer-network.md
  /// §5). This device SERVES what it carries ([_served]) and RECEIVES what
  /// the peer carries ([_offered]), whether or not they are the same — an
  /// operation this device has never seen can only ever arrive under the
  /// name its owner gives it.
  String? _localSharing;
  String? _peerSharing;
  Set<String> _localCarries;
  Set<String> _peerCarries = const {};

  /// The open operation counts as carried whatever the list says.
  Set<String> get _served => {..._localCarries, ?_localSharing};
  Set<String> get _offered => {..._peerCarries, ?_peerSharing};

  /// The operation the peer has open, and every one it carries with it,
  /// as its last `sharing` said: what places it in this device's rings
  /// (peer-network.md §5).
  String? get peerOpen => _peerSharing;
  Set<String> get peerCarries => _offered;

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

  /// The operations this side has asked the peer for, each with whether a
  /// batch of it is in train — a mirror of the peer's declaration that
  /// outlives the catch-up itself, since the same operation keeps arriving
  /// as live pushes afterwards. Two jobs: it suppresses a duplicate request
  /// when nothing moved, and it is the admission gate in [_onEvents].
  final Map<String, bool> _receiving = {};

  /// The operations of [_receiving] still to be asked for, oldest first, and
  /// the one whose catch-up is in train. One at a time: each catch-up's
  /// first batch is a full one, and a link meeting a peer that carries many
  /// operations would otherwise queue one per operation back to back, with
  /// a GPS fix or a radio command behind all of them — on BLE, where a
  /// batch is held small for exactly that, half a minute of them.
  final List<String> _toCatchUp = [];
  String? _catchingUp;

  /// The operations the PEER has asked this side for, each with whether a
  /// batch of it is in train. Only ever holds what [_onCatchUp] accepted, so
  /// each is one this device carries — the send direction's counterpart to
  /// [_receiving], and what tells [_pushLocal] there is somebody listening.
  /// A peer that never asked is not owed a live push.
  ///
  /// Both maps' flags are what [_refreshSyncState] reads. Both directions
  /// must be quiet for the session to read as caught up, or the device
  /// doing the SENDING would report itself idle while it feeds the other one
  /// a whole log.
  final Map<String, bool> _serving = {};

  /// The highest outbox `seq` this side has put on the wire, per operation.
  /// An optimization only: it saves resending, but the peer's own cursor is
  /// what decides correctness after a reconnect.
  final Map<String, int> _lastSentSeq = {};

  /// As [_lastSentSeq], for what this device hands over while out of an
  /// operation. Apart from it, since a hand-off leaves out most of the log.
  final Map<String, int> _handedSeq = {};

  /// The operations the peer asked for whole, to recover them.
  final Set<String> _wholeLogs = {};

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
        linkPort: localLinkPort,
      ),
    );
    return Future.value();
  }

  /// Whether THIS side has declared trust: it finds the two devices in a
  /// group together.
  ///
  /// Not the same question as [state] leaving [PeerSessionState.needsPairing]:
  /// that needs BOTH sides, so a session sits in `needsPairing` after this
  /// side has, while the far one has not yet had the list that says so, or
  /// has it only from this device.
  bool get localTrusts => _localTrusts;

  /// The peer is signed in to this device's account, so the two trust each
  /// other with no approval (peer-network.md §5.2). False until its hello.
  bool get sameAccount => _peer?.sameAccountAs(localAccountTag) ?? false;

  /// The two may still be put in a group: the peer said hello and they are
  /// in none together, whether it waits in `needsPairing` or carries logs
  /// by membership.
  bool get pairable => !_closed && _peer != null && (!_localTrusts || _reopened) && !_established && (_state == PeerSessionState.needsPairing || _admitted);

  /// The peer offered or asked though this side trusts it already: it has
  /// not heard of the approval this device goes by, so its operator's Add or
  /// Join is answered as a stranger's is. Ignored, it would wait forever.
  bool _reopened = false;

  /// The peer's last guest list, while this side does not trust it: what it
  /// says of the two waits here for this operator's Add or Join.
  List<PeerGuestRow>? _claim;

  /// The group the peer offered this device a place in, its operator's
  /// question being whether to join it; null when none is open.
  String? get peerOffer => pairable ? _peerOffer : null;
  String? _peerOffer;

  /// The peer asked for a place in this device's group, its operator's
  /// question being whether to add it.
  bool get peerAsks => pairable && _peerAsks;
  bool _peerAsks = false;

  /// This side offered or asked, and waits on the far operator's answer.
  bool get awaitingAnswer => pairable && (_offeredGroup != null || _asked);
  String? _offeredGroup;
  bool _asked = false;

  /// The question the prompt asks this operator: the peer offered a place
  /// or asked for one. Not while the peer offered a recovery: its operator
  /// is asked that instead, and a group would hand the peer this station's
  /// radios.
  bool get asksToPair => (peerOffer != null || peerAsks) && _recoveryOffered.isEmpty;

  /// Offers the peer a place in this device's group (Add). False when this
  /// device may approve nobody (a guest of an account's group), or when the
  /// peer's own offer stands, which this operator is asked about instead. A
  /// peer that already asked, or says it is in a group this device approves
  /// into, is approved at once. Offering again while an offer is out sends
  /// nothing.
  Future<bool> offer() async {
    if (!pairable || _peerOffer != null) return false;
    if (_offeredGroup != null) return true;
    if (await _claimSettled(add: true)) return true;
    final groupId = await groups.approvingGroup(localAccountTag);
    if (groupId == null || !pairable) return false;
    if (_peerAsks) {
      await _enqueue(() => _approve(groupId));
      return true;
    }
    _offeredGroup = groupId;
    _send(PeerMessage.groupOffer(groupId));
    onChanged?.call(this);
    return true;
  }

  /// Asks the peer for a place in its group (Join). The peer's own offer,
  /// if it made one, is taken instead, and a list it sent already that names
  /// this device is its answer. False when there is nothing to wait for: the
  /// peer says it is in this device's group instead, and this operator is
  /// asked to add it, or both are guests of one account's group, where
  /// neither may say yes.
  Future<bool> ask() async {
    if (!pairable) return false;
    if (_asked) return true;
    _asked = true;
    if (await _claimSettled(add: false)) return true;
    if (!pairable || !_asked) return false;
    _send(PeerMessage.groupAsk(groupId: _peerOffer));
    onChanged?.call(this);
    return true;
  }

  /// The operator said yes to [asksToPair]: adds the peer that asked, or
  /// joins the group the peer offered.
  Future<void> acceptPairing() async {
    if (_peer == null || _closed) return;
    if (_peerAsks) {
      if (!await _claimSettled(add: true)) await _enqueue(() => _approve(null));
    } else if (_peerOffer != null) {
      await ask();
    }
  }

  /// The operator declined. Refuses rather than silently idling, so the far
  /// side learns it was turned down instead of waiting forever.
  Future<void> rejectPairing() async {
    _send(PeerMessage.refuse(PeerRefusal.notTrusted));
    _refusedReason = PeerRefusal.notTrusted;
    await _finish(PeerSessionState.refused);
  }

  /// Lists the peer as a guest of [preferred] (the group this side offered),
  /// once this device's operator and the peer's have both agreed, and tells
  /// everyone concerned. The lists may have moved since the offer: another
  /// approval put this device in a group, or it left the one offered. Then
  /// the group it approves into now is used, and with none the peer is
  /// refused, so it never waits on an answer that is not coming.
  Future<void> _approve(String? preferred) async {
    final peer = _peer;
    if (peer == null || _closed || !pairable) return;
    Future<bool> into(String? groupId) async =>
        groupId != null &&
        await groups.approveIfAllowed(groupId, deviceId: peer.deviceId, name: peer.deviceName, localName: localDeviceName, localAccount: localAccountTag);
    if (!await into(preferred) && !await into(await groups.approvingGroup(localAccountTag))) {
      _offeredGroup = null;
      _peerAsks = false;
      // A member keeps the link its membership carries.
      if (!_admitted) return _refuse(PeerRefusal.notTrusted);
      onChanged?.call(this);
      return;
    }
    _reopened = false;
    await _groupsChanged();
    onGroupsChanged?.call(this);
  }

  /// The guest lists changed: sends the peer the ones it is on, and trusts
  /// it if the two are in a group now. False when this side trusted the
  /// peer and the lists no longer put them together, which only a new
  /// session undoes: this one is closed, here, before a `trusted` already
  /// on its way can establish it.
  Future<bool> groupsChanged() async {
    var keep = true;
    await _enqueue(() async => keep = await _groupsChanged());
    return keep;
  }

  /// [groupsChanged], from inside the queue.
  Future<bool> _groupsChanged() async {
    final peer = _peer;
    if (peer == null || _closed) return true;
    await _sendGuests();
    final together = sameAccount || await _inGroup(peer);
    if (together && !_localTrusts) await _declareTrust();
    if (together || !_localTrusts) return true;
    _localTrusts = false;
    await _finish(PeerSessionState.closed);
    return false;
  }

  /// Sends the peer the lists it is on now, outside the queue: a device
  /// being removed learns it before its link is cut, without waiting behind
  /// a sync batch.
  Future<void> sendGuestsNow() => _sendGuests();

  Future<bool> _inGroup(PeerHello peer) => groups.inGroupWith(peer.deviceId, peerAccount: peer.accountTag, localAccount: localAccountTag);

  /// What [_sendGuests] last sent, so an unchanged list is not sent again.
  String? _guestsSent;

  Future<void> _sendGuests() async {
    final peer = _peer;
    if (peer == null || _closed) return;
    final rows = [for (final row in await groups.listFor(peer.deviceId, peer.accountTag)) row.toJson()];
    final encoded = jsonEncode(rows);
    if (rows.isEmpty || encoded == _guestsSent || _closed) return;
    _guestsSent = encoded;
    _send(PeerMessage.guests(rows));
  }

  Future<void> _onGroupOffer(PeerMessage message) async {
    final groupId = message.groupId;
    final peer = _peer;
    if (groupId == null || peer == null || !await _opens(groupId, localDeviceId, localAccountTag)) return;
    // Both offered at once: the lower id's offer stands, and the higher id's
    // operator is asked about it.
    if (_offeredGroup != null && localDeviceId.compareTo(peer.deviceId) < 0) return;
    _offeredGroup = null;
    _peerOffer = groupId;
    // This side asked first, so its operator has agreed already.
    if (_asked) {
      _send(PeerMessage.groupAsk(groupId: groupId));
    }
    onChanged?.call(this);
  }

  Future<void> _onGroupAsk(PeerMessage message) async {
    final peer = _peer;
    if (peer == null) return;
    final asked = message.groupId;
    if (!await _opens(asked ?? await groups.approvingGroup(localAccountTag), peer.deviceId, peer.accountTag)) return;
    final offered = _offeredGroup;
    if (offered != null && (asked == null || asked == offered)) return _approve(offered);
    final groupId = asked ?? await groups.approvingGroup(localAccountTag);
    if (groupId == null || !await groups.mayApprove(groupId, localAccountTag)) {
      // Nobody here can say yes. A stranger hears so; a member keeps the
      // link its membership carries.
      if (!_admitted) await _refuse(PeerRefusal.notTrusted);
      return;
    }
    _peerAsks = true;
    onChanged?.call(this);
  }

  Future<void> _onGuests(PeerMessage message) async {
    final peer = _peer;
    if (peer == null) return;
    final rows = <PeerGuestRow>[];
    for (final row in (message.fields['rows'] is List ? message.fields['rows'] as List : const [])) {
      if (row is! Map) continue;
      try {
        rows.add(PeerGuestRow.fromJson(row.cast<String, dynamic>()));
      } catch (e) {
        log?.call('peer guest row unreadable: $e');
      }
    }
    if (rows.isEmpty) return;
    if (await groups.merge(rows, senderId: peer.deviceId, senderAccount: peer.accountTag, localAccount: localAccountTag)) {
      await _groupsChanged();
      onGroupsChanged?.call(this);
    }
    await _onClaim(peer, rows);
  }

  /// This side's open operation changed — to another one, or to none — or
  /// what else it carries did ([carries]; null keeps the list), or the join
  /// code it puts on the air did. Announces it and re-evaluates the sync,
  /// all without touching the link: the session belongs to the DEVICE, and
  /// surviving an operation switch is the point of it.
  Future<void> setSharing(String? operationUuid, {PeerShare? share, Set<String>? carries}) async {
    final carried = carries ?? _localCarries;
    final sameCarries = carried.length == _localCarries.length && carried.containsAll(_localCarries);
    if (_closed || (_localSharing == operationUuid && sameCarries && _localShare == share)) return;
    _localShare = share;
    if (_localSharing == operationUuid && sameCarries) {
      _send(PeerMessage.sharing(operationUuid, share: share, carries: _carriesSent ?? const {}));
      return;
    }
    _localSharing = operationUuid;
    _localCarries = carried;
    // What is no longer carried is no longer served: the peer re-requests
    // whatever it hears carried again, and until it does, a stale flag left
    // over from an abandoned batch would read as a batch in train the moment
    // this device carries the same operation again.
    _serving.removeWhere((uuid, _) => !_served.contains(uuid));
    await _enqueue(() => _sendCarries(always: true));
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

  /// Sends this device's address book, as much of it as this peer is to
  /// be told ([PeerMessageType.peers]). Dropped until the peer's hello is
  /// in, and once the session has ended.
  void sendPeers(List<PeerBookEntry> entries) {
    if (_peer == null || _closed) return;
    _send(PeerMessage.peers(entries));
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

  /// [close], telling the peer this device stays: the link is one the ring
  /// no longer wants (peer-network.md §5).
  Future<void> closeForRing() async {
    _ringClosed = true;
    _send(PeerMessage.bye(reason: PeerMessage.byeRing));
    await _finish(PeerSessionState.closed);
  }

  /// Closed by either end because the ring no longer wants the link: no
  /// device went anywhere, so nothing is reported and nothing failed.
  bool get ringClosed => _ringClosed || _peerClosedForRing;
  bool _ringClosed = false;

  /// [ringClosed] by the far end, whose ring no longer wants the link;
  /// this side's own may still.
  bool get peerClosedForRing => _peerClosedForRing;
  bool _peerClosedForRing = false;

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
        // The raw field: a `reason` that is not a string, from a build that
        // sends a structured one or from anyone who can open a link, must
        // not throw here, outside every handler's catch.
        if (message.fields['reason'] == PeerMessage.byeRing) {
          _peerClosedForRing = true;
        } else {
          _peerLeft = true;
        }
        unawaited(_finish(PeerSessionState.closed));
      // The flag at once, and the session established at once if this side
      // trusts already: the peer sends its snapshots the moment IT
      // establishes, right behind this, and they bypass the queue, where a
      // guest list being merged would hold this `trusted` back past them.
      case PeerMessageType.trusted:
        _peerTrustsUs = true;
        if (_establishNow()) _enqueue(_syncStateChanged);
        _enqueue(() => _handle(message));
      case PeerMessageType.hello:
      case PeerMessageType.groupOffer:
      case PeerMessageType.groupAsk:
      case PeerMessageType.guests:
      case PeerMessageType.refuse:
      case PeerMessageType.sharing:
      case PeerMessageType.members:
      case PeerMessageType.join:
      case PeerMessageType.joined:
      case PeerMessageType.peers:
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
      case PeerMessageType.groupOffer:
        await _onGroupOffer(message);
      case PeerMessageType.groupAsk:
        await _onGroupAsk(message);
      case PeerMessageType.guests:
        await _onGuests(message);
      case PeerMessageType.refuse:
        _refusedReason = message.reason ?? PeerRefusal.notTrusted;
        await _finish(PeerSessionState.refused);
      case PeerMessageType.sharing:
        _peerSharing = message.operationUuid;
        _peerCarries = message.carries;
        _setPeerShare(message.share);
        // A peer that carries an operation this device recovers carries it.
        if (!_admitted && !_established && await _admits()) _admitted = true;
        await _syncStateChanged();
      case PeerMessageType.members:
        await _onMembers(message);
      case PeerMessageType.join:
        await _onJoin(message);
      case PeerMessageType.joined:
        await _onJoined(message);
      case PeerMessageType.peers:
        if (_peer != null) onPeers?.call(this, message.bookEntries);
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
    // A device signed in to this device's account is in its group, with no
    // approval and nothing stored (peer-network.md §5.2): signing either
    // out ends it, at the next hello.
    final together = sameAccount || await _inGroup(hello);
    try {
      await groups.rename(hello.deviceId, hello.deviceName);
    } catch (e) {
      // A name is a label: the handshake below goes on without it.
      log?.call('peer guest rename failed: $e');
    }
    await _sendGuests();
    if (together) {
      await _declareTrust();
    } else if (!_admitted) {
      _setState(PeerSessionState.needsPairing);
    }
    // A member is not asked about: the approval that admitted it was the
    // room's decision, and pairing would hand it the radios too.
    if (_admitted) await _syncStateChanged();
    await _sendCarries();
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
    await _sendCarries();
    await _sendMembers();
    // The rows offered with a recovery, merged once its operator said yes,
    // and let go only once merged.
    for (final MapEntry(key: operationUuid, value: offer) in _recoveryOffers.entries.toList()) {
      if ((await _access(operationUuid, offered: true)).intake == null) continue;
      await _onMembers(PeerMessage.decode(offer)!, offered: true);
      _recoveryOffers.remove(operationUuid);
    }
    for (final pending in _receiving.keys.toList()) {
      if (!_carriesLogs || (await _access(pending)).intake == null) _stopReceiving(pending);
    }
    // Let back in: the peer is owed what the hand-off left out.
    for (final operationUuid in _handedSeq.keys.toList()) {
      if (!(await _access(operationUuid)).handOff) await _sendBatchAfter(operationUuid);
    }
    await _syncStateChanged();
  }

  /// What [_sendCarries] last said this side carries, or null before it said
  /// anything.
  Set<String>? _carriesSent;

  /// Says what this side has open, and which of the operations it carries it
  /// serves this peer: no more, since the list names shared operations, and
  /// a stranger is told none of them, as the address book tells it none
  /// (peer-network.md §4.5). Before the peer's hello is in, nothing is
  /// known to be served, so the list is empty. Sent when the list changes,
  /// or [always].
  Future<void> _sendCarries({bool always = false}) async {
    if (_closed) return;
    final served = <String>{};
    if (_peer != null) {
      for (final operationUuid in _localCarries) {
        if ((await _access(operationUuid)).serve) served.add(operationUuid);
      }
    }
    final sent = _carriesSent;
    if (!always && sent != null && sent.length == served.length && sent.containsAll(served)) return;
    _carriesSent = served;
    _send(PeerMessage.sharing(_localSharing, share: _localShare, carries: served));
  }

  /// What [_sendMembers] last sent of each operation, so a table change that
  /// left the rows as they were sends nothing.
  final Map<String, String> _membersSent = {};

  /// The member rows of each operation this side carries.
  Future<void> _sendMembers() async {
    for (final operationUuid in _served) {
      await _sendMembersOf(operationUuid);
    }
  }

  /// The member rows of operation [operationUuid], to a peer with a part in
  /// it: a member at any status, or one of the owner's devices (§6.6),
  /// confirmed or not, so a removal reaches a device no longer admitted to
  /// the log. `call`, `deviceName` and `note` of rows that are not active go
  /// only to a peer that decides on them.
  Future<void> _sendMembersOf(String operationUuid) async {
    final peer = _peer;
    if (peer == null || _closed) return;
    final shared = SharedOperationsRepository(admission.db);
    if (await shared.get(operationUuid) == null) return;
    final access = await _access(operationUuid);
    if (access.ended || (!access.serve && access.intake == null)) return;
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
    if (encoded == _membersSent[operationUuid]) return;
    _membersSent[operationUuid] = encoded;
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
  /// in some shared operation this device holds, or carries one this device
  /// recovers (§6.6), which admits only the peer holding it.
  Future<bool> _admits() async {
    if (await admission.admitsWithoutPairing(_peer!, localAccountTag: localAccountTag)) return true;
    if (_established) return false;
    for (final operationUuid in _offered) {
      if ((await _access(operationUuid)).intake != null) return true;
    }
    return false;
  }

  /// The `members` message each recovery was offered with, held until this
  /// device's operator recovers the operation (§6.6), and the operations
  /// offered in this meeting: each is asked about once per meeting. Held as
  /// it came, since a short row takes many times its text once it is read.
  final _recoveryOffers = <String, List<int>>{};
  final _recoveryOffered = <String>{};

  /// How many offers one meeting may leave held, and how much they may take.
  /// The uuid and the rows are the peer's own word.
  static const _maxRecoveryOffers = 5;
  static const _maxRecoveryOfferBytes = 1024 * 1024;

  /// Member rows from a peer with a part in the operation, for one this
  /// device holds a role in, or recovers: each field judged by the writer it
  /// carries. One of this account's own operations, from a peer that does
  /// not count for it here, is offered for recovery instead (§6.6).
  Future<void> _onMembers(PeerMessage message, {bool offered = false}) async {
    final operationUuid = message.operationUuid;
    if (_peer == null || operationUuid == null) return;
    final shared = SharedOperationsRepository(admission.db);
    final access = await _access(operationUuid, offered: offered);
    if (access.ended) return;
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
    final offer = message.encode();
    final others = [
      for (final MapEntry(:key, :value) in _recoveryOffers.entries)
        if (key != operationUuid) value,
    ];
    if (others.length >= _maxRecoveryOffers || others.fold(offer.length, (sum, other) => sum + other.length) > _maxRecoveryOfferBytes) return;
    _recoveryOffers[operationUuid] = offer;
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
    // One held under no sharing names no owner, so the answer stands: two
    // accounts can hold copies of one log, and joining makes it one again.
    return known == null || said == known ? null : 'unexpected';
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
    if (_establishNow()) await _syncStateChanged();
  }

  /// Establishes the session, if both sides trust and it has not: true when
  /// it did. Synchronous, with no await before [_established] is set:
  /// ephemeral messages bypass the queue and are dropped until it is, and
  /// the peer sends its snapshots the moment IT establishes. A device
  /// removed from the group is handled by [_groupsChanged] closing the
  /// session, not by asking the lists again here.
  bool _establishNow() {
    if (!_localTrusts || !_peerTrustsUs || _established || _closed) return false;
    _established = true;
    // Before the caller's _syncStateChanged, which sets the state this
    // notification should not clobber — and snapshots sent from here must
    // already pass sendEphemeral's established gate.
    onEstablished?.call(this);
    return true;
  }

  /// Re-derives what the RECEIVE direction should be doing from what the
  /// peer carries. Runs on establish and on either side's `sharing` change —
  /// this side's own change matters here only because it can turn the
  /// session from carrying nothing into carrying something.
  Future<void> _syncStateChanged() async {
    if (!_carriesLogs || _closed) return;
    final offered = _offered;
    // A catch-up in train for an operation the peer no longer carries ends
    // here. Batches still in flight name their operation, so the guard in
    // _onEvents makes them harmless.
    for (final uuid in _receiving.keys.where((uuid) => !offered.contains(uuid)).toList()) {
      _stopReceiving(uuid);
    }
    for (final incoming in offered) {
      if (_receiving.containsKey(incoming) || _closed) continue;
      // One not admitted is skipped silently, without refusing the session:
      // the pair stays up for ephemeral traffic and for the operations they
      // DO share. Nothing is requested, so the guard in _onEvents drops an
      // unsolicited batch.
      if ((await _access(incoming)).intake == null) continue;
      _receiving[incoming] = true;
      _toCatchUp.add(incoming);
    }
    _refreshSyncState();
    await _nextCatchUp();
  }

  /// Asks for the next operation waiting in [_toCatchUp], unless a catch-up
  /// is in train.
  Future<void> _nextCatchUp() async {
    while (_catchingUp == null && _toCatchUp.isNotEmpty && !_closed) {
      final operationUuid = _toCatchUp.removeAt(0);
      if (!_receiving.containsKey(operationUuid)) continue;
      _catchingUp = operationUuid;
      final since = await cursors.lastAppliedSeq(_peer!.deviceId, operationUuid);
      // Recovered from a device that is out of it, the log would otherwise
      // come without its operation (§6.6).
      _send(PeerMessage.catchUp(operationUuid, since, whole: (await _access(operationUuid)).recovery));
    }
  }

  void _stopReceiving(String operationUuid) {
    _receiving.remove(operationUuid);
    _toCatchUp.remove(operationUuid);
    if (_catchingUp == operationUuid) _catchingUp = null;
  }

  /// [operationUuid]'s receive flag, set to [busy] as [_setBusy] does; a
  /// catch-up that is done lets the next one go.
  Future<void> _received(String operationUuid, bool busy) async {
    _setBusy(_receiving, operationUuid, busy);
    if (busy || _catchingUp != operationUuid) return;
    _catchingUp = null;
    await _nextCatchUp();
  }

  /// What [admission] allows for [operationUuid] with this peer — see this
  /// file's header. Asked again on every change of what either side shares,
  /// and on every batch, never cached for longer: a membership changes
  /// under a live session.
  ///
  /// A recovery takes only from a peer that carries the operation, or the
  /// rows it [offered] with the question (§6.6): without this, any stranger
  /// nearby could write member rows into a recovered operation.
  Future<PeerOperationAccess> _access(String operationUuid, {bool offered = false}) async {
    final access = await admission.access(_peer!, operationUuid, localAccountTag: localAccountTag, confirmed: _established);
    return access.recovery && !offered && !_offered.contains(operationUuid) ? PeerOperationAccess.none : access;
  }

  /// Both directions in one label. `connected` only when there is nothing to
  /// carry either way; anything in train is `syncing`; quiet with something
  /// shared is `live`.
  ///
  /// A flag counts only while its operation is still carried. A serve
  /// interrupted mid-backlog — the operator closes the operation between a
  /// full batch and its ack — would leave its flag set with no ack coming to
  /// clear it, and reading it would pin a healthy session at `syncing` for
  /// as long as it lives; [setSharing] drops it instead.
  void _refreshSyncState() {
    if (!_carriesLogs || _closed) return;
    if (_receiving.isEmpty && _serving.isEmpty) {
      _setState(PeerSessionState.connected);
      return;
    }
    final busy = _receiving.containsValue(true) || _serving.containsValue(true);
    _setState(busy ? PeerSessionState.syncing : PeerSessionState.live);
  }

  /// Sets [operationUuid]'s flag in [direction] while it is still there: a
  /// batch that finishes after its operation was dropped must not bring it
  /// back.
  void _setBusy(Map<String, bool> direction, String operationUuid, bool busy) {
    if (direction.containsKey(operationUuid)) direction[operationUuid] = busy;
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
    if (operationUuid == null || !_receiving.containsKey(operationUuid)) return;
    // Asked again for each batch, as for serving: a membership ended since
    // the request takes nothing more. Without advancing the cursor, so what
    // is dropped is asked for again from it if the peer is admitted again
    // (_membershipChanged).
    final access = await _access(operationUuid);
    final intake = access.intake;
    if (intake == null) {
      await _received(operationUuid, false);
      return;
    }
    final events = message.events;
    if (events.isEmpty) {
      await _received(operationUuid, message.hasMore);
      return;
    }

    final operationRecords = <Map<String, dynamic>>[];
    final qsoRecords = <Map<String, dynamic>>[];
    final held = <String>{};
    var highestSeq = 0;
    for (final event in events) {
      if (event.seq > highestSeq) highestSeq = event.seq;
      if (event.held && event.data['uuid'] is String) held.add(event.data['uuid'] as String);
      // After an end only a contact nobody else may hold is taken: a deletion
      // or an edit of one LoFi holds would go up as the owner's own.
      if (access.ended && (event.kind != PeerEventKind.qso || event.held || event.data['deleted'] == true)) continue;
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
        if (!message.handOff) await cursors.advanceTo(deviceId, operationUuid, highestSeq);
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
      _send(PeerMessage.ack(operationUuid, highestSeq, handOff: message.handOff));
      await _received(operationUuid, message.hasMore);
      onMerged?.call(this);
      return;
    }
    applyFailures.cleared(_peer!.deviceId, operationUuid);

    // A hand-off leaves out most of the log: the cursor moved past what was
    // left out would never ask for it once the peer is let back in.
    if (!message.handOff) await cursors.advanceTo(_peer!.deviceId, operationUuid, highestSeq);
    _send(PeerMessage.ack(operationUuid, highestSeq, handOff: message.handOff));
    await _received(operationUuid, message.hasMore);
    onMerged?.call(this);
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
