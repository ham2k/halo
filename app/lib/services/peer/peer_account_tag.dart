// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The account stand-in a peer hello carries. Two paired devices signed in to
// the same LoFi account carry each other's operations; a shared operation
// goes by its member list and its `sharing.ownerTag`, which is this same tag
// (`PeerAdmission`); nothing else crosses between accounts.

import 'dart:async';

import 'package:halo_core/halo_core.dart' show RecordMaker, accountTagOf, deviceTagOf;

import '../error_reporting_service.dart';
import '../settings_service.dart';
import 'peer_service.dart';

/// Tells [peers] whenever this device signs in, out, or to another account.
/// Sessions trust a device on this account by the tag in its hello
/// (peer-network.md §5.2), so each is redone under the new one.
void followPeerAccount(SettingsService settings, PeerService peers) {
  var account = peerAccountTag(settings);
  settings.addListener(() {
    final now = peerAccountTag(settings);
    if (now == account) return;
    account = now;
    unawaited(peers.accountChanged());
  });
}

/// A stable, opaque tag for the account this device is signed in to, or null
/// when it is signed in to none.
///
/// Hashed, not the account uuid itself: a hello is sent before either side
/// has decided to trust the other, so anything that can open a socket to
/// this device reads whatever is in it. The domain prefix keeps the digest
/// from matching one computed over the bare uuid somewhere else.
///
/// Comparing tags is the ONLY use. Nothing may resolve one back to an
/// account, and a null must never compare equal to another null — see
/// `PeerHello.accountTag`.
///
/// Null as well while that account data is not the sync account's
/// ([accountDataBehind]): devices on the account it names would trust this
/// one by it, and offline nothing corrects it.
String? peerAccountTag(SettingsService settings) {
  if (accountDataBehind(settings)) return null;
  final accountData = settings.syncState['accountData'];
  final current = accountData is Map ? accountData['current_account'] : null;
  final uuid = current is Map ? current['uuid'] : null;
  if (uuid is! String || uuid.isEmpty) return null;
  return accountTagOf(uuid);
}

/// [recordMakerOf] as of the latest settings, worked out again only when
/// they change rather than at every write: it decodes the whole sync state.
///
/// The client a device tag comes from is known only from the account data
/// the Sync panel shows, a copy nothing refreshes as sync goes on. So when
/// that copy names another account than the one sync is on, or none, this
/// asks for it again through [refreshAccount], one request at a time, and
/// again at the next change while it is still behind (a runtime not up yet
/// answers nothing); until it arrives, [recordMakerOf] stamps nothing rather
/// than another account's tags.
RecordMaker? Function() followRecordMaker(SettingsService settings, {required Future<void> Function() refreshAccount}) {
  RecordMaker? maker;
  var refreshing = false;
  void follow() {
    maker = recordMakerOf(settings);
    if (refreshing || !accountDataBehind(settings)) return;
    refreshing = true;
    unawaited(
      refreshAccount()
          .then((_) {}, onError: (Object e, StackTrace stack) => ErrorReportingService.report(e, stack, context: 'sync:account-data'))
          .whenComplete(() => refreshing = false),
    );
  }

  follow();
  settings.addListener(follow);
  return () => maker;
}

/// This device as the maker of what it writes (docs/design/shared-operations.md
/// §2): its LoFi client's device tag and its account's tag, or null while it
/// is signed in to no account, when it stamps nothing, and while the account
/// data it would read them from is not the sync account's.
RecordMaker? recordMakerOf(SettingsService settings) {
  if (accountDataBehind(settings)) return null;
  final accountTag = peerAccountTag(settings);
  final accountData = settings.syncState['accountData'];
  final client = accountData is Map ? accountData['current_client'] : null;
  final clientUuid = client is Map ? client['uuid'] : null;
  if (accountTag == null || clientUuid is! String || clientUuid.isEmpty) return null;
  return (deviceTag: deviceTagOf(clientUuid), accountTag: accountTag);
}

/// Whether sync is on an account the stored account data does not name:
/// adopted by a sync round, or reached by a keychain move, since the
/// operator last opened the Sync panel.
bool accountDataBehind(SettingsService settings) {
  final state = settings.syncState;
  final syncing = state['lastSyncAccountUUID'];
  if (!settings.syncEnabled || syncing is! String || syncing.isEmpty) return false;
  final accountData = state['accountData'];
  final current = accountData is Map ? accountData['current_account'] : null;
  return current is! Map || current['uuid'] != syncing;
}
