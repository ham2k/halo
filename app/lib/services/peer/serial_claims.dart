// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The contest serial numbers this device is holding for the contacts being
// composed, held against every other position sharing an operation
// (docs/design/contests.md §5.8.1, HALO-476).
//
// The one rule everything here serves: a number the operator has been shown
// is never changed. So the negotiation — hearing the other positions'
// claims, losing a tie-break, redrawing — all happens BEFORE `claim`
// resolves, and anything that arrives afterwards is recorded on the QSO
// rather than acted on.
//
// Claims are announcements, not requests. Two positions that claim one
// number inside a round trip each hear the other's and apply the same
// tie-break, so no reply is needed for that to come out right. The ack
// exists to answer a different question — has every live peer heard this
// claim, so no crossing one is still in flight? — and that wait is the only
// thing a claimant blocks on, capped because the human reading the number is
// still typing the callsign.
//
// A claim goes round the whole group, linked or not; the acks come only from
// the positions that compete on its label, each over a direct link this
// keeps with it. A position's first claim on a label also waits on every
// linked device: two that start together know of no competitor yet, and
// would otherwise both show the first number.

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';

/// Sends [message] to [peerDeviceId] over a direct link; false when there is
/// none.
typedef SerialClaimSend = bool Function(String peerDeviceId, PeerMessage message);

class _LocalClaim {
  final String operationUuid;
  final String label;
  int number;

  /// The claim round this number was announced in. A peer acks a round, and
  /// only the current one counts — an ack for a number since redrawn is stale.
  int seq;

  /// Live peers still to acknowledge [seq]; empty means shown (or showable).
  final Set<String> awaiting = {};

  /// This position claimed nothing on [label] before.
  final bool first;
  final Completer<int> settled = Completer<int>();
  Timer? deadline;

  /// Set once the operator has (or may have) read the number: from here on
  /// a losing tie-break marks the claim rather than redrawing it.
  bool shown = false;
  bool conflicted = false;

  _LocalClaim(this.operationUuid, this.label, this.number, this.seq, {required this.first});
}

class SerialClaims extends ChangeNotifier implements SerialNumberSource {
  SerialClaims({
    required this.localDeviceId,
    required this.peek,
    required this.linkedPeers,
    required this.isPresent,
    required this.publish,
    required this.send,
    this.onCommittedConflict,
    this.ackTimeout = const Duration(milliseconds: 500),
    this.committedGrace = const Duration(seconds: 60),
  });

  /// A number this device already LOGGED turns out to have been shown on
  /// another position too — the loser's mark arrived after the commit, so
  /// the record here has to be marked after the fact.
  final void Function(String operationUuid, SequenceRequest request, int number)? onCommittedConflict;

  /// The tie-break: of two positions claiming one number, the lower device
  /// id keeps it. Any stable total order would do; this one needs no
  /// negotiation.
  final String localDeviceId;

  /// The sequence's own next number — `SequencesRepository.peek` — which a
  /// claim starts from and the peers' holds move past.
  final Future<int> Function(String operationUuid, SequenceRequest request) peek;

  /// The devices with a direct link to this one, on any transport. A peer on
  /// Bluetooth is in the round like any other: leaving it out saves a wait
  /// and costs a duplicate number on the air.
  final Iterable<String> Function() linkedPeers;

  /// Whether a device is here at all, linked or not: a competitor without
  /// its link yet is waited on while the link comes up, one out of reach is
  /// not.
  final bool Function(String peerDeviceId) isPresent;

  /// Sends a claim set round the group.
  final void Function(PeerMessage message) publish;

  /// Sends an ack, over a direct link.
  final SerialClaimSend send;

  /// How long a claim waits for acks before showing regardless. Set by the
  /// human, not the network: the claim is taken on the first edit, and nobody
  /// reads the number aloud before finishing the callsign. Real time, never
  /// the app clock — it bounds a wire exchange.
  final Duration ackTimeout;

  /// How long a number this device just LOGGED stays announced as held. The
  /// QSO reaches the peers through the durable sync a moment later and their
  /// `peek` then skips it on its own; until it does, a claim released the
  /// instant it was committed would hand the same number to the next
  /// position to start typing.
  final Duration committedGrace;

  /// [competitors] moved.
  void Function()? onCompetitorsChanged;

  /// The labels this position competes on, by operation, each with the
  /// sequence it came from: every one it claimed on until it leaves the
  /// operation, held numbers or not, so that a quiet minute does not let two
  /// positions skip each other.
  final Map<String, Map<String, SequenceDescriptor>> _competing = {};

  /// Moves on each time this position leaves an operation.
  final Map<String, Object> _visits = {};

  /// Moves on each time it leaves them all: one whose claim is still being
  /// drawn is not yet named anywhere here.
  Object _allLeft = Object();

  /// The labels each peer says it competes on, by operation.
  final Map<String, Map<String, Set<String>>> _peerLabels = {};

  /// Every device competing with this one on some label.
  Set<String> get competitors => {
    for (final MapEntry(key: operationUuid, value: mine) in _competing.entries)
      for (final label in mine.keys) ..._competitorsOn(operationUuid, label),
  };

  Iterable<String> _competitorsOn(String operationUuid, String label) => [
    for (final MapEntry(key: peer, value: byOperation) in _peerLabels.entries)
      if (byOperation[operationUuid]?.contains(label) ?? false) peer,
  ];

  /// Rounds heard from a device no direct link led to: acked once one does.
  final Map<String, Map<String, PeerSerialClaimsPayload>> _owedAcks = {};

  /// This device's claims, by operation then label. Several operations can
  /// be composing at once — an operation opened over another keeps the one
  /// underneath, and its number, exactly where they were.
  final Map<String, Map<String, _LocalClaim>> _local = {};

  /// Numbers committed within [committedGrace], still announced. Operation
  /// to label to number, with the request it was issued under (what a
  /// write-back needs) and the timer that retires it.
  final Map<String, Map<String, Map<int, ({SequenceRequest request, Timer timer})>>> _committed = {};

  /// What each peer holds, by operation then label — the latest set it
  /// announced for that operation, every number on the label (a live claim
  /// beside a just-committed one, say). Kept whatever THIS device has open:
  /// a peer's hold on an operation this device opens a minute later has to
  /// be known by then, not re-learned — and kept while the peer is out of
  /// reach: a phone asleep in a pocket still holds its number until it comes
  /// back and says otherwise.
  final Map<String, Map<String, Map<String, List<PeerSerialClaim>>>> _peerClaims = {};

  /// The last version seen from each peer, per operation: two operations'
  /// sets can arrive by different paths in either order. A strictly newer
  /// one is acked, once.
  final Map<String, Map<String, int>> _peerSeq = {};

  /// Peers that let a claim round run to the cap. A session can stay
  /// established for minutes after the device behind it went to sleep, and a
  /// peer on a build predating this message never answers at all — so a peer
  /// that has missed one deadline is not waited on again until it next says
  /// anything. It is still TOLD every claim: waking up, it must skip them.
  final Set<String> _quiet = {};

  int _seq = 0;

  /// What this device holds on [operationUuid], as its peers are told it.
  List<PeerSerialClaim> localClaimsFor(String operationUuid) => [
    for (final claim in (_local[operationUuid] ?? const {}).values) PeerSerialClaim(label: claim.label, number: claim.number, conflicted: claim.conflicted),
    for (final entry in (_committed[operationUuid] ?? const {}).entries)
      for (final number in entry.value.keys) PeerSerialClaim(label: entry.key, number: number, committed: true),
  ];

  /// The peers' holds on [label] in [operationUuid], by device.
  Map<String, Set<int>> peerClaimsFor(String operationUuid, String label) => {
    for (final entry in _peerClaims.entries)
      if (entry.value[operationUuid]?[label] case final claims?)
        if (claims.isNotEmpty) entry.key: {for (final claim in claims) claim.number},
  };

  /// Whether [peerDeviceId] is currently one a claim does not wait on.
  @visibleForTesting
  bool isQuiet(String peerDeviceId) => _quiet.contains(peerDeviceId);

  /// Test seam: what one missed deadline does, without waiting for one.
  @visibleForTesting
  void markQuiet(String peerDeviceId) => _quiet.add(peerDeviceId);

  /// Every number a peer or a fresh commit holds on [label] here.
  Set<int> _taken(String operationUuid, String label) => {
    for (final numbers in peerClaimsFor(operationUuid, label).values) ...numbers,
    ...?_committed[operationUuid]?[label]?.keys,
  };

  @override
  Future<int> claim(String operationUuid, SequenceRequest request) async {
    if (_local[operationUuid]?[request.label] case final existing?) return existing.settled.future;

    final visit = (_visits[operationUuid], _allLeft);
    final number = await _nextFree(operationUuid, request);
    // `_nextFree` awaited the database. Left meanwhile, a claim now would
    // put this position back on the label, holding a number for no panel.
    if ((_visits[operationUuid], _allLeft) != visit) return number;
    // And a wipe or a competing claim may have landed: the later one wins
    // the slot.
    final claims = _local[operationUuid] ??= {};
    if (claims[request.label] case final raced?) return raced.settled.future;
    final claim = _LocalClaim(operationUuid, request.label, number, ++_seq, first: _compete(operationUuid, request));
    claims[request.label] = claim;
    _announce(claim);
    return claim.settled.future;
  }

  /// Joins [request]'s label; true when this position was not on it. A
  /// sequence declared anew for the same field, under another key or other
  /// scopes, starts the list for it afresh: its old labels name series
  /// nobody is keeping.
  bool _compete(String operationUuid, SequenceRequest request) {
    final mine = _competing[operationUuid] ??= {};
    final now = request.descriptor;
    mine.removeWhere(
      (_, before) => before.refType == now.refType && before.field == now.field && (before.key != now.key || !listEquals(before.scope, now.scope)),
    );
    final first = !mine.containsKey(request.label);
    mine[request.label] = now;
    if (first) onCompetitorsChanged?.call();
    return first;
  }

  @override
  void leave(String operationUuid) {
    _visits[operationUuid] = Object();
    release(operationUuid);
    if (_competing.remove(operationUuid) == null) return;
    _broadcast(operationUuid);
    onCompetitorsChanged?.call();
  }

  @override
  List<String> idleLabels(String operationUuid) => [
    for (final label in (_competing[operationUuid] ?? const {}).keys)
      if (!(_local[operationUuid]?.containsKey(label) ?? false)) label,
  ];

  @override
  void leaveLabel(String operationUuid, String label) {
    if (_competing[operationUuid]?.remove(label) == null) return;
    _broadcast(operationUuid);
    onCompetitorsChanged?.call();
    notifyListeners();
  }

  @override
  void release(String operationUuid, {Map<SequenceRequest, int> committed = const {}, Set<String>? labels}) {
    final claims = _local[operationUuid];
    var changed = false;
    if (claims != null) {
      for (final label in labels ?? claims.keys.toList()) {
        final claim = claims.remove(label);
        if (claim == null) continue;
        changed = true;
        claim.deadline?.cancel();
        // A claim released before it settled resolves to what it held — the
        // caller has already stopped caring, and a dangling future leaks.
        if (!claim.settled.isCompleted) claim.settled.complete(claim.number);
      }
      if (claims.isEmpty) _local.remove(operationUuid);
    }
    for (final entry in committed.entries) {
      changed = true;
      final label = entry.key.label;
      final holds = (_committed[operationUuid] ??= {})[label] ??= {};
      holds[entry.value]?.timer.cancel();
      holds[entry.value] = (
        request: entry.key,
        timer: Timer(committedGrace, () {
          final byLabel = _committed[operationUuid];
          final numbers = byLabel?[label];
          if (byLabel == null || numbers == null) return;
          numbers.remove(entry.value);
          if (numbers.isEmpty) byLabel.remove(label);
          if (byLabel.isEmpty) _committed.remove(operationUuid);
          _broadcast(operationUuid);
        }),
      );
    }
    if (!changed) return;
    _broadcast(operationUuid);
    notifyListeners();
  }

  /// Every hold this device has, gone — peer sharing switched off. Said, as
  /// any release is, though the peers' sessions are about to drop: what this
  /// device said last is what it says once sharing is back on, and a number
  /// long let go would be held against the others from then on.
  void releaseAll() {
    final held = {..._local.keys, ..._committed.keys, ..._competing.keys};
    _dropAll();
    held.forEach(_broadcast);
    onCompetitorsChanged?.call();
    notifyListeners();
  }

  void _dropAll() {
    for (final operationUuid in _local.keys.toList()) {
      for (final claim in _local[operationUuid]!.values) {
        claim.deadline?.cancel();
        if (!claim.settled.isCompleted) claim.settled.complete(claim.number);
      }
    }
    _local.clear();
    for (final byLabel in _committed.values) {
      for (final holds in byLabel.values) {
        for (final hold in holds.values) {
          hold.timer.cancel();
        }
      }
    }
    _committed.clear();
    _competing.clear();
    _visits.clear();
    _allLeft = Object();
  }

  @override
  bool isConflicted(String operationUuid, SequenceRequest request, int number) {
    final claim = _local[operationUuid]?[request.label];
    return claim != null && claim.number == number && claim.conflicted;
  }

  /// A peer announced (or acknowledged with) its claim set for one operation.
  void onPeerClaims(String peerDeviceId, PeerSerialClaimsPayload payload) {
    // Anything from a linked peer means it is awake and answering. Of one
    // with no link it says only that it is there: waited on again, it would
    // cost the cap on every claim while the link cannot be made.
    if (linkedPeers().contains(peerDeviceId)) _quiet.remove(peerDeviceId);

    // `seq` versions the sender's state: a message at or past the last one
    // seen carries that operation's current set (an ack re-sends it,
    // unbumped), an older one is a straggler and says nothing. Only a strictly
    // newer version is acked, and once.
    final versions = _peerSeq[peerDeviceId] ??= {};
    final previous = versions[payload.operationUuid];
    final isNewRound = previous == null || payload.seq > previous;
    if (previous == null || payload.seq >= previous) {
      versions[payload.operationUuid] = payload.seq;
      final byLabel = <String, List<PeerSerialClaim>>{};
      for (final claim in payload.claims) {
        (byLabel[claim.label] ??= []).add(claim);
      }
      (_peerClaims[peerDeviceId] ??= {})[payload.operationUuid] = byLabel;
      final labels = _peerLabels[peerDeviceId] ??= {};
      final before = labels[payload.operationUuid] ?? const <String>{};
      labels[payload.operationUuid] = payload.labels;
      if (!setEquals(before, payload.labels)) onCompetitorsChanged?.call();
    }

    // Tie-breaks BEFORE the ack is counted: an ack can carry the crossing
    // claim itself, and settling first would show a number about to be lost.
    var marked = false;
    final mineByLabel = _local[payload.operationUuid] ?? const <String, _LocalClaim>{};
    for (final theirs in payload.claims) {
      // A mark on a number this device has already logged: the record is
      // in the database, so the alert goes on after the fact.
      if (theirs.conflicted) {
        final hold = _committed[payload.operationUuid]?[theirs.label]?[theirs.number];
        if (hold != null) onCommittedConflict?.call(payload.operationUuid, hold.request, theirs.number);
      }
      final mine = mineByLabel[theirs.label];
      if (mine == null || mine.number != theirs.number) continue;
      // Theirs stands regardless of id when it is already in their log
      // (committed), or when they kept it after losing — their operator may
      // have sent it. Otherwise the lower device id keeps the number.
      final theirsStands = theirs.committed || theirs.conflicted || peerDeviceId.compareTo(localDeviceId) < 0;
      if (!theirsStands) continue;
      if (mine.shown) {
        marked = marked || !mine.conflicted;
        mine.conflicted = true;
      } else {
        _redraw(mine);
      }
    }

    if (payload.ack case final acked?) {
      for (final claim in mineByLabel.values) {
        // One ack answers every round up to it: the set it is for names all
        // this position holds, and a claim on another label announced right
        // behind this one may have been the only one to arrive.
        if (claim.seq <= acked && claim.awaiting.remove(peerDeviceId)) _maybeSettle(claim);
      }
    }

    // Ack a version exactly once — a re-announced set with the same seq is
    // the snapshot a reconnect sends, not a new round. A conflict this
    // device just recorded has to reach the winner too, which the ack carries
    // when there is one and a broadcast does otherwise.
    final acked = isNewRound && payload.ack == null && _ackTo(peerDeviceId, payload);
    if (marked && !acked) _broadcast(payload.operationUuid);
    notifyListeners();
  }

  /// The direct link to a peer dropped. What it held STAYS held: its operator
  /// may be mid-contact on a phone that went to sleep, and the number they
  /// read aloud is theirs until they come back and say otherwise. Only its
  /// pending ack is let go, or every claim in flight would sit out the whole
  /// timeout for a device that is gone.
  void linkLost(String peerDeviceId) {
    for (final claims in _local.values.toList()) {
      for (final claim in claims.values.toList()) {
        if (claim.awaiting.remove(peerDeviceId)) _maybeSettle(claim);
      }
    }
  }

  /// A direct link to a peer came up: a round of its heard before it did is
  /// answered now, inside the cap when the link was made for it.
  void linked(String peerDeviceId) {
    _quiet.remove(peerDeviceId);
    for (final payload in (_owedAcks.remove(peerDeviceId) ?? const {}).values) {
      _ackTo(peerDeviceId, payload);
    }
  }

  /// A peer went on purpose, or restarted: it holds nothing it says no more
  /// of, or a number of a run long over would stay blocked.
  void forgetPeer(String peerDeviceId) {
    linkLost(peerDeviceId);
    _peerClaims.remove(peerDeviceId);
    _peerSeq.remove(peerDeviceId);
    _quiet.remove(peerDeviceId);
    _owedAcks.remove(peerDeviceId);
    if (_peerLabels.remove(peerDeviceId) != null) onCompetitorsChanged?.call();
    notifyListeners();
  }

  Future<int> _nextFree(String operationUuid, SequenceRequest request) async {
    var number = await peek(operationUuid, request);
    final taken = _taken(operationUuid, request.label);
    while (taken.contains(number)) {
      number++;
    }
    return number;
  }

  void _announce(_LocalClaim claim) {
    // Who to wait on is settled first: publishing may bring an answer back
    // before it returns.
    claim.awaiting
      ..clear()
      ..addAll([..._competitorsOn(claim.operationUuid, claim.label).where(isPresent), if (claim.first) ...linkedPeers()])
      ..removeAll(_quiet);
    publish(_setFor(claim.operationUuid, seq: claim.seq));
    if (claim.shown || claim.settled.isCompleted) return;
    claim.deadline?.cancel();
    if (claim.awaiting.isEmpty) {
      _settle(claim);
      return;
    }
    claim.deadline = Timer(ackTimeout, () {
      // Whoever has not answered by now is not waited on next time.
      _quiet.addAll(claim.awaiting);
      _settle(claim);
    });
  }

  /// This device's number is not going to stand and nothing has been shown:
  /// take the next free number above it and start the round again. Counted
  /// up from the lost number rather than re-peeked, so it needs no database
  /// round trip and can never land back on the number just conceded.
  void _redraw(_LocalClaim claim) {
    claim.deadline?.cancel();
    var number = claim.number + 1;
    final taken = _taken(claim.operationUuid, claim.label);
    while (taken.contains(number)) {
      number++;
    }
    claim.number = number;
    claim.seq = ++_seq;
    _announce(claim);
  }

  void _maybeSettle(_LocalClaim claim) {
    if (claim.awaiting.isEmpty && !claim.shown) _settle(claim);
  }

  void _settle(_LocalClaim claim) {
    claim.deadline?.cancel();
    claim.deadline = null;
    claim.awaiting.clear();
    if (claim.shown) return;
    claim.shown = true;
    if (!claim.settled.isCompleted) claim.settled.complete(claim.number);
    notifyListeners();
  }

  /// Answers [payload]'s round with this device's own holds on the same
  /// operation — empty when it has none there, which is itself the answer.
  /// False when no direct link leads there: the ack is owed until one does.
  bool _ackTo(String peerDeviceId, PeerSerialClaimsPayload payload) {
    if (send(peerDeviceId, _setFor(payload.operationUuid, seq: _seq, ack: payload.seq))) return true;
    (_owedAcks[peerDeviceId] ??= {})[payload.operationUuid] = payload;
    return false;
  }

  PeerMessage _setFor(String operationUuid, {required int seq, int? ack}) => PeerMessage.serialClaims(
    operationUuid: operationUuid,
    seq: seq,
    claims: localClaimsFor(operationUuid),
    labels: (_competing[operationUuid] ?? const {}).keys,
    ack: ack,
  );

  /// The current set for [operationUuid] to the group, outside a claim
  /// round: a release, or a kept-after-conflict mark the winner has to hear
  /// about. A new version, so a peer that saw the previous set takes this one.
  void _broadcast(String operationUuid) {
    publish(_setFor(operationUuid, seq: ++_seq));
  }

  @override
  void dispose() {
    _dropAll();
    super.dispose();
  }
}
