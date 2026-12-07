// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What the opt-in kinds share — claims (claims_sync.dart) and import files
// (imports_sync.dart): each pages forward from the start, during a backfill
// too, and keeps its own watermark, cursor and caught-up flag.

part of 'sync_engine.dart';

/// Where one opt-in kind keeps its paging state in [SyncSettings.state].
typedef _ForwardKeys = ({String watermark, String cursor, String caughtUp});

const _ForwardKeys _claimKeys = (watermark: SyncEngine.claimWatermarkKey, cursor: SyncEngine.claimCursorKey, caughtUp: SyncEngine.claimsCaughtUpKey);

/// Every opt-in kind's paging state, cleared together when the log starts
/// over.
Map<String, dynamic> get _optInStateCleared => {
  for (final keys in [_claimKeys, _importFileKeys]) ...{keys.watermark: null, keys.cursor: null, keys.caughtUp: null},
};

extension _OptInKinds on SyncEngine {
  /// For a log that starts over: an account change, or SYNCALL. Claims always
  /// go, since an epoch only ranks rows that share one history: claims built
  /// from this device's log alone would outrank the account's and withdraw
  /// slots its other devices hold. They are rebuilt once the account's
  /// history is here. Import files a replaced log took with it are already
  /// gone (`_backupAndClearAll`); the ones kept, for a log combined into an
  /// account or started over with the same one, are sent again, since the
  /// rows this device never sent exist only here.
  Future<void> _startOptInOver() async {
    _quarantinedClaims.clear();
    _quarantinedImportFiles.clear();
    await claims?.clearAll();
    await imports?.resetSyncedStatus();
  }

  Future<bool> _optInPending() async => (_claimsOn && await claims!.hasUnsynced()) || (_importsOn && await imports!.hasUnsynced());

  /// Every client's rows until the kind's first catch-up after it was
  /// cleared, since a device starting over (a new account, SYNCALL) needs
  /// back the rows it pushed itself. Other clients' only after that: this
  /// device's own would come straight back after every push.
  Map<String, dynamic> _forwardWindow(Map<String, dynamic> state, _ForwardKeys keys, int limit) => {
    'syncedSinceMillis': (state[keys.watermark] as num?)?.toInt() ?? 0,
    if (state[keys.cursor] != null) 'cursor': state[keys.cursor],
    'limit': limit,
    'anyClient': state[keys.caughtUp] != true,
  };

  /// The kind's watermark and cursor follow the forward rules of
  /// `_processResponseMeta` in every round that asked for it, whether or not
  /// the other sides are still backfilling: a page built from a cursor banks
  /// one millisecond short, and a page that named no position, or a refused
  /// cursor, drops the cursor.
  Future<void> _bankForward(
    Map<String, dynamic> response,
    String side,
    _ForwardKeys keys, {
    required String? sentCursor,
    required List<Map<String, dynamic>> inbound,
  }) async {
    final meta = (response['meta'] as Map?)?.cast<String, dynamic>() ?? const {};
    final updates = <String, dynamic>{};
    int? latest;
    for (final row in inbound) {
      final stamp = row['syncedAtMillis'];
      if (stamp is num && (latest == null || stamp > latest)) latest = stamp.toInt();
    }
    if (latest != null) {
      final candidate = sentCursor != null ? latest - 1 : latest;
      if (candidate > ((settings.state[keys.watermark] as num?)?.toInt() ?? 0)) updates[keys.watermark] = candidate;
    }
    final cursor = _cursorFrom(meta, side);
    if (cursor != null) {
      updates[keys.cursor] = cursor;
    } else if (inbound.isNotEmpty || _cursorRefused(response, side)) {
      updates[keys.cursor] = null;
    }
    final sideMeta = meta[side];
    final left = sideMeta is Map ? sideMeta['records_left'] ?? sideMeta['recordsLeft'] : null;
    if (left == 0 && settings.state[keys.caughtUp] != true) updates[keys.caughtUp] = true;
    if (updates.isNotEmpty) await settings.setState({...settings.state, ...updates});
  }
}

/// The rows [side] carries in [response], when it carries any.
List<Map<String, dynamic>> _inboundRows(Map<String, dynamic> response, String side) =>
    (response[side] as List?)?.whereType<Map<String, dynamic>>().toList() ?? const <Map<String, dynamic>>[];

/// Whether [response] says the server stores [kind] (`claims`, `imports`),
/// or null for a reply that carries no flags at all and so says nothing
/// either way.
bool? _serverTakes(Map<String, dynamic> response, String kind) {
  final flags = (response['meta'] as Map?)?['flags'];
  if (flags is! Map) return null;
  return flags[kind] == true;
}
