// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// This device's identity on the sync server: the callsign a profile without
// one takes from the linked account; and, across a macOS keychain move
// (edition_keychain.dart), a client of its own once the move has brought along
// a device key other editions may share, and the notice for the one account
// change the move can cause.

part of 'halo_services.dart';

mixin _SyncIdentity {
  SettingsService get settings;
  ExtensionService get extensions;
  StatusBarService get statusBar;
  void openSettingsPanel(String panel);
  Future<void> setOperatorCall(String call);

  static const syncAccountReplacedNoticeKey = 'sync:account-replaced';

  /// Gives this device a sync client of its own, on the account it is on,
  /// once a keychain move has brought along a device key other editions on
  /// this Mac may share ([MacKeychainMove.syncClientSplitDue]): one client
  /// shared by several apps is one sync cooldown they fight over. The current
  /// client approves the new one, so the account never changes and nothing is
  /// asked; the current client stays on the account for whoever else uses it.
  /// Anything short of a finished split leaves the device as it was, to try
  /// again on the next launch. One attempt at a time.
  Future<void> splitSyncClientIfDue() => _syncClientSplit ??= _splitSyncClient().whenComplete(() => _syncClientSplit = null);
  Future<void>? _syncClientSplit;

  Future<void> _splitSyncClient() async {
    if (!MacKeychainMove.syncClientSplitDue || settings.syncDeviceKey == null) return;
    final key = uuidGenerator.v4();
    final result = await extensions.syncMoveToNewClient(key);
    if (result == null || result['client'] is! String) {
      debugPrint('[sync] client split not done this launch: ${result?['error'] ?? 'no answer'}');
      return;
    }
    // The transport speaks as the new client from here on, so the key must
    // follow; a write that fails leaves the next launch on the old client,
    // still on this account, and the split due again.
    try {
      await settings.adoptSyncDeviceKey(key);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'sync:client-split');
      return;
    }
    await extensions.setSyncCredentials(deviceKey: key, operatorCall: settings.activeProfile.operatorCall);
    await MacKeychainMove.settleSyncClientSplit();
    // The account stays, so nothing else says the stored account data names
    // the client this device no longer is: the device tag it stamps comes
    // from there (shared-operations.md §2).
    await extensions.syncAccountData();
  }

  /// The sync engine moved this device to a new account without asking
  /// ([SyncEngine.onAccountReplaced]): its sync identity was left behind by a
  /// keychain move, and the server gave the new one an account of its own.
  /// Sync goes on there, so nothing is lost; the operator is told which
  /// account it left, so they can link back to it.
  void _showSyncAccountReplacedNotice(String from, String to) {
    statusBar.showNotice(
      key: syncAccountReplacedNoticeKey,
      icon: 'account-switch',
      title: t.notices.syncAccountReplacedTitle,
      text: t.notices.syncAccountReplaced(previous: syncAccountShortId(from), account: syncAccountShortId(to)),
      actions: [StatusBarAction(label: t.settings.syncPanel.openSettings, onTap: () => openSettingsPanel('sync'))],
    );
  }

  /// Gives a profile with no callsign the linked account's ([syncAccountCall]),
  /// whichever way the device came to that account: Settings › Sync, an
  /// account switch, the engine adopting one on its own, or "Set up fresh"
  /// with the account linked behind it — and, at launch, an install already
  /// linked with no callsign. A profile that has a callsign keeps it.
  ///
  /// Without a callsign, the first operation opened asks for one, and every
  /// operation started logs under an empty station call; the account already
  /// knows the answer.
  ///
  /// Runs when the stored account data names a different account or call, or
  /// onboarding answers the callsign question — not on every settings change:
  /// an operator who clears the callsign by hand is not overruled until the
  /// account data next changes or the app next launches. The account data
  /// itself follows the account sync is on through `followRecordMaker`.
  void watchAccountCall() {
    String accountKey() {
      final data = settings.syncState['accountData'];
      return '${syncAccountUuid(data)}|${syncAccountCall(data)}|${settings.defaultProfileCallsignDefined}';
    }

    var seen = accountKey();
    settings.addListener(() {
      final key = accountKey();
      if (key == seen) return;
      seen = key;
      unawaited(_takeAccountCall());
    });
    unawaited(_takeAccountCall());
  }

  Future<void> _takeAccountCall() async {
    // Onboarding owns the first answer: its link step sets the account's call
    // itself, and a callsign written under it would count as onboarding
    // answered with its remaining steps never run.
    if (!settings.defaultProfileCallsignDefined || settings.activeProfile.operatorCall.isNotEmpty) return;
    // Stored account data for an account sync has since left names that
    // account's callsign, not this one's.
    if (accountDataBehind(settings)) return;
    final call = syncAccountCall(settings.syncState['accountData']);
    if (call == null) return;
    try {
      await setOperatorCall(call);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'sync:account-call');
    }
  }
}
