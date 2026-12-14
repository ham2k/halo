// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The claims side of a sync round (docs/design/claims.md §7): a third kind
// of record beside operations and contacts, opt-in on both ends.
//
// A server that predates claims answers 200 and drops them, so they are sent
// and asked for only after a reply carrying `meta.flags.claims`
// ([SyncEngine.claimsSupportedKey]), and marked synced only on such a reply.
//
// Claims are never backfilled. They are paged forward from the start, during
// a backfill too, so a device still downloading its history reads every
// checklist at once ([SyncEngine.claimWatermarkKey],
// [SyncEngine.claimCursorKey]). They take no part in `completedFullSync`.

part of 'sync_engine.dart';

extension _ClaimsSide on SyncEngine {
  bool get _claimsOn => claims != null && settings.state[SyncEngine.claimsSupportedKey] == true;

  /// Claims go alongside whatever else is pushed, never instead of it: they
  /// depend on no other record.
  Future<List<StoredClaim>> _pendingClaims(int limit) async =>
      _claimsOn ? await claims!.unsyncedBatch(limit, excluding: _activeQuarantine(_quarantinedClaims)) : const <StoredClaim>[];

  Map<String, dynamic> _claimsWindow(Map<String, dynamic> state, int limit) => _forwardWindow(state, _claimKeys, limit);

  /// Settles what the server took of [batch]'s claims and returns what it
  /// sent back. Whether it takes claims at all is read from this reply, not
  /// from the state that sent the batch: one that stopped (a rollback)
  /// answers 200 and drops them, and marking them synced on that answer
  /// would leave the server without them for good.
  Future<({List<StoredClaim> accepted, List<Map<String, dynamic>> inbound})> _receiveClaims(
    Map<String, dynamic> response,
    SyncBatch batch, {
    required bool requested,
    required bool Function() stillCurrent,
  }) async {
    final rejected = _rejectedUuids(response, 'claims');
    _reportRejections(rejected, 'claims');
    _reportUnreadable(response, 'claims');
    _quarantine(rejected.keys, _quarantinedClaims);

    final takes = _serverTakes(response, 'claims');
    if (claims == null || takes == null) return (accepted: const <StoredClaim>[], inbound: const <Map<String, dynamic>>[]);
    if (takes != (settings.state[SyncEngine.claimsSupportedKey] == true)) {
      await settings.setState({...settings.state, SyncEngine.claimsSupportedKey: takes});
    }
    if (!takes) return (accepted: const <StoredClaim>[], inbound: const <Map<String, dynamic>>[]);

    final accepted = [
      for (final claim in batch.claims)
        if (!rejected.containsKey(claim.uuid)) claim,
    ];
    if (accepted.isNotEmpty) await claims!.markSynced(accepted, stillCurrent: stillCurrent);
    final inbound = requested ? _inboundRows(response, 'claims') : const <Map<String, dynamic>>[];
    return (accepted: accepted, inbound: inbound);
  }

  Future<void> _bankClaims(Map<String, dynamic> response, {required String? sentCursor, required List<Map<String, dynamic>> inbound}) =>
      _bankForward(response, 'claims', _claimKeys, sentCursor: sentCursor, inbound: inbound);
}
