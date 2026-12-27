// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The serving half of a PeerSession: this device's log going out to the
// peer, batch by batch. A part of peer_session.dart, sharing its state.

part of 'peer_session.dart';

extension _PeerSessionServing on PeerSession {
  /// The peer wants this device's outbox for an operation from `sinceSeq` on.
  Future<void> _onCatchUp(PeerMessage message) async {
    // Established, not merely trusted by this side: a peer that sends its
    // hello and never its `trusted` is in no peer list, so nothing on screen
    // would show the log being read.
    if (!_carriesLogs) return;
    final operationUuid = message.operationUuid;
    if (operationUuid == null) return;
    // Only what this side carries is served. A peer asking for anything else
    // — stale, confused, or probing — is answered with nothing, a last empty
    // batch: it asks for one operation at a time, and silence would hold up
    // every one after this. Its own _syncStateChanged asks again when this
    // side next says it carries it.
    if (!_served.contains(operationUuid)) {
      _send(PeerMessage.eventsBatch(operationUuid, const [], hasMore: false));
      return;
    }
    final sinceSeq = message.intSinceSeq ?? 0;
    _lastSentSeq[operationUuid] = sinceSeq;
    _handedSeq.remove(operationUuid);
    message.whole ? _wholeLogs.add(operationUuid) : _wholeLogs.remove(operationUuid);
    // Somebody is listening: from here on, local writes push live to them,
    // whether or not they share anything back.
    _serving[operationUuid] = true;
    _refreshSyncState();
    await _reportTaken(operationUuid, sinceSeq);
    await _sendBatchAfter(operationUuid, sinceSeq);
  }

  /// Says which of the contacts this device is handing over the peer has,
  /// now that it said it took everything up to [seq]. Those with no event yet
  /// are not among them: the outbox records a write a moment after it.
  Future<void> _reportTaken(String operationUuid, int seq) async {
    if (onTaken == null || !(await _access(operationUuid)).handOff) return;
    final taken = await outbox.recordedThrough(operationUuid, seq, await qsos.neverHeldInOperation(operationUuid));
    if (taken.isNotEmpty) onTaken?.call(this, operationUuid, taken);
  }

  /// Sends what the outbox holds after [sinceSeq], or after what was last
  /// sent, up to a batch.
  Future<void> _sendBatchAfter(String operationUuid, [int? sinceSeq]) async {
    // Asked again for each batch: a peer removed mid-session stops here,
    // with an empty last batch, or its request would read as one in train
    // for as long as the link lives.
    final access = await _access(operationUuid);
    if (!access.serve) {
      _serving.remove(operationUuid);
      _send(PeerMessage.eventsBatch(operationUuid, const [], hasMore: false));
      _refreshSyncState();
      return;
    }
    // Out of the operation, this device hands over only what LoFi lacks, on
    // a position of its own: what it leaves out is still owed from
    // [_lastSentSeq] if it is let back in.
    final handOff = access.handOff && !_wholeLogs.contains(operationUuid);
    final contacts = handOff ? await qsos.neverHeldInOperation(operationUuid) : null;
    final sent = handOff ? _handedSeq : _lastSentSeq;
    final since = sinceSeq ?? sent[operationUuid] ?? _lastSentSeq[operationUuid] ?? 0;
    handOff ? _handedSeq.putIfAbsent(operationUuid, () => since) : _handedSeq.remove(operationUuid);
    final rows = await outbox.eventsSince(operationUuid, since, limit: batchLimit, contacts: contacts);
    if (rows.isEmpty) {
      _send(PeerMessage.eventsBatch(operationUuid, const [], hasMore: false));
      _setBusy(_serving, operationUuid, false);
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
    if (lastSeq > (sent[operationUuid] ?? 0)) sent[operationUuid] = lastSeq;
    // `hasMore` is honest about the batch limit, not about whether the peer
    // has caught up with a log still being written: a full batch means ask
    // again, and the peer does exactly that on ack.
    final hasMore = rows.length >= batchLimit;
    _send(PeerMessage.eventsBatch(operationUuid, payload, hasMore: hasMore, handOff: handOff));
    _setBusy(_serving, operationUuid, hasMore);
  }

  Future<void> _onAck(PeerMessage message) async {
    if (!_carriesLogs) return;
    final operationUuid = message.operationUuid;
    if (operationUuid == null || !_serving.containsKey(operationUuid)) return;
    final seq = message.intSeq ?? 0;
    final access = await _access(operationUuid);
    final handing = access.handOff && !_wholeLogs.contains(operationUuid);
    // Let back in since: [_membershipChanged] goes on from [_lastSentSeq].
    if (message.handOff && !handing) return;
    final sent = message.handOff ? _handedSeq : _lastSentSeq;
    if (seq > (sent[operationUuid] ?? 0)) sent[operationUuid] = seq;
    await _reportTaken(operationUuid, seq);
    // Whatever the peer just acked may not have been everything — either the
    // batch hit its limit, or local writes landed while it was in flight.
    await _sendBatchAfter(operationUuid, handing && !message.handOff ? null : seq);
  }

  Future<void> _pushLocal() async {
    if (!_carriesLogs || _closed) return;
    // Gated on the PEER having asked for each operation, not on what it
    // carries back: the device a peer is pulling FROM sees that peer
    // carrying nothing, and gating on that would hand it the backlog once
    // and then never another QSO until the link dropped.
    for (final operationUuid in _serving.keys.toList()) {
      if (_closed) return;
      await _sendBatchAfter(operationUuid);
    }
  }
}
