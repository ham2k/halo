// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The import files side of a sync round (docs/design/imports.md §5): one more
// opt-in kind beside claims, sent and asked for only after a reply carrying
// `meta.flags.imports` ([syncImportsSupportedKey]), marked synced only on
// such a reply, paged forward from the start and kept out of
// `completedFullSync`. Only where the app keeps import history
// ([SyncSettings.syncsImports]).

part of 'sync_engine.dart';

/// Whether the server takes import files, as the last reply that said either
/// way had it.
const syncImportsSupportedKey = 'importsSupported';

/// Where import files keep their paging state, as claims keep theirs
/// ([SyncEngine.claimWatermarkKey] and the rest).
const syncImportFileWatermarkKey = 'latestImportFileSyncedAtMillis';
const syncImportFileCursorKey = 'forwardImportFileCursor';
const syncImportFilesCaughtUpKey = 'importFilesCaughtUp';

const _ForwardKeys _importFileKeys = (watermark: syncImportFileWatermarkKey, cursor: syncImportFileCursorKey, caughtUp: syncImportFilesCaughtUpKey);

/// The wire's name for the side.
const _importFilesSide = 'importFiles';

extension _ImportsSide on SyncEngine {
  bool get _importsOn => imports != null && settings.syncsImports && settings.state[syncImportsSupportedKey] == true;

  /// Files go alongside whatever else is pushed: they depend on no other
  /// record.
  Future<List<ImportFileRow>> _pendingImportFiles(int limit) async =>
      _importsOn ? await imports!.unsyncedBatch(limit, excluding: _activeQuarantine(_quarantinedImportFiles)) : const <ImportFileRow>[];

  Map<String, dynamic> _importFilesWindow(Map<String, dynamic> state, int limit) => _forwardWindow(state, _importFileKeys, limit);

  /// Settles what the server took of [batch]'s files and returns them.
  /// Whether it takes them at all is read from this reply, as claims' is
  /// (`_receiveClaims`): one that stopped answers 200 and drops them.
  Future<List<ImportFileRow>> _settleImportFiles(Map<String, dynamic> response, SyncBatch batch, {required bool Function() stillCurrent}) async {
    final refused = _rejectedUuids(response, _importFilesSide);
    _reportRejections(refused, _importFilesSide);
    _reportUnreadable(response, _importFilesSide);
    _quarantine(refused.keys, _quarantinedImportFiles);

    final takes = _serverTakes(response, 'imports');
    if (imports == null || takes == null) return const [];
    if (takes != (settings.state[syncImportsSupportedKey] == true)) {
      await settings.setState({...settings.state, syncImportsSupportedKey: takes});
    }
    if (!takes) return const [];
    final taken = [
      for (final row in batch.importFiles)
        if (!refused.containsKey(row.uuid)) row,
    ];
    await imports!.markSynced(taken, stillCurrent: stillCurrent);
    return taken;
  }

  /// Merges and banks what a round that asked for files ([requested]) got
  /// back. After the contacts' merge and watermarks, as claims' is: a
  /// failure here must not cost the contacts' cursor. Returns how many came.
  Future<int> _receiveImportFiles(Map<String, dynamic> response, {required bool requested, required String? sentCursor, required int generation}) async {
    if (!requested || _serverTakes(response, 'imports') != true) return 0;
    final inbound = _inboundRows(response, _importFilesSide);
    if (inbound.isNotEmpty) {
      final skipped = await imports!.mergeFromSync(inbound);
      if (skipped > 0) log?.call('[sync] passed over $skipped unreadable $_importFilesSide from the server');
    }
    // A reset during the merge cleared this position; banked, it would be back.
    if (generation != _generation) return 0;
    await _bankForward(response, _importFilesSide, _importFileKeys, sentCursor: sentCursor, inbound: inbound);
    return inbound.length;
  }
}
