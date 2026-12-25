// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What the sync engine says about itself, as the operator and the
// maintainers see it: backfill progress in the footer, the notices of a
// refused registration and of a sync that keeps failing, and the report of a
// stalled loop.

part of 'halo_services.dart';

mixin _SyncStatus {
  StatusBarService get statusBar;
  WakeLockService get wakeLock;
  void openSettingsPanel(String panel);

  /// Surfaces backfill progress in the footer. Backfill can take a while on
  /// a large account (the server cooldown-gates fetch rounds), so without
  /// this the app looks idle while history is still arriving. Completion
  /// pushes the bar to 1.0, which StatusBarService auto-clears shortly
  /// after.
  void _showSyncProgress(SyncProgress progress) {
    wakeLock.onBackfillProgress(progress);
    final total = (progress.qsosTotal ?? 0) + (progress.operationsTotal ?? 0);
    if (!progress.backfilling) {
      // Only announce completion if progress was actually shown: a fresh
      // empty account completes backfill on its first round, and "history
      // downloaded" out of nowhere would just confuse.
      if (statusBar.items.any((item) => item.key == HaLoServices.syncProgressStatusKey)) {
        statusBar.setProgress(key: HaLoServices.syncProgressStatusKey, icon: 'cloud-sync', title: 'Sync', text: 'Account history downloaded', value: 1.0);
      }
      return;
    }
    if (total <= 0) return;
    final left = (progress.qsosLeft ?? 0) + (progress.operationsLeft ?? 0);
    final done = (total - left).clamp(0, total);
    final qsoTotal = progress.qsosTotal ?? 0;
    final qsoDone = (qsoTotal - (progress.qsosLeft ?? 0)).clamp(0, qsoTotal);
    statusBar.setProgress(
      key: HaLoServices.syncProgressStatusKey,
      icon: 'cloud-sync',
      title: 'Syncing in progress…',
      text: qsoTotal > 0 ? '${formatNumber(qsoDone)} of ${formatNumber(qsoTotal)} QSOs' : '${formatNumber(done)} of ${formatNumber(total)} records',
      value: done / total,
    );
  }

  /// The server has rejected this device's registration for several rounds
  /// running (SyncEngine's [SyncEngine.authErrorNotifyThreshold]) — not a
  /// transient blip, so it's worth surfacing. The likely fix is on the
  /// user's end (e.g. the callsign on file no longer matches the server's
  /// expected format), so the action opens Sync settings directly rather
  /// than just naming the problem.
  void _showSyncAuthNotice(String message, {int? status}) {
    statusBar.showNotice(
      key: HaLoServices.syncAuthNoticeKey,
      icon: 'cloud-off',
      title: t.settings.syncPanel.authIssueTitle,
      text: t.settings.syncPanel.authIssueText,
      actions: [StatusBarAction(label: t.settings.syncPanel.openSettings, onTap: () => openSettingsPanel('sync'))],
    );
  }

  /// [SyncEngine.onStuck]. Not kept across a restart, whose new engine has
  /// no stretch to take it down with. The time is real (time.md §1).
  void _showSyncStuckNotice(DateTime? failingSince) {
    if (failingSince == null) return statusBar.dismissNotice(HaLoServices.syncStuckNoticeKey);
    final format = DateFormat(DateUtils.isSameDay(failingSince, realNowUtc()) ? 'HH:mm' : 'MMM d, HH:mm');
    statusBar.showNotice(
      key: HaLoServices.syncStuckNoticeKey,
      icon: 'cloud-off',
      title: t.settings.syncPanel.stuckTitle(time: '${format.format(failingSince)}z'),
      text: t.settings.syncPanel.stuckText,
      actions: [StatusBarAction(label: t.settings.syncPanel.openSettings, onTap: () => openSettingsPanel('sync'))],
      persist: false,
    );
  }

  /// [SyncEngine.onStalled]. One title for every device, so Sentry groups the
  /// stalls on one issue and the engine state each carries is the
  /// device-by-device detail.
  void _reportSyncStall(Map<String, Object?> engineState) =>
      ErrorReportingService.diagnostic(title: 'Sync stalled', body: [for (final MapEntry(:key, :value) in engineState.entries) '- $key: $value'].join('\n'));
}
