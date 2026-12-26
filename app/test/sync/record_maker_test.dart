// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// This device as the maker of what it writes (docs/design/shared-operations.md
// §2), read from the account LoFi last described. The traps: a device signed
// in to no account must stamp nothing, rather than a tag of nothing that
// every such device would share; and the tag is the LoFi client's, which is
// what LoFi lists members under, so a device that signs in again is a new
// maker.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart' show accountTagOf, deviceTagOf;
import 'package:ham2k_logger/services/peer/peer_account_tag.dart';

import '../support/halo_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('names the LoFi client and its account, and nobody while signed in to neither', () async {
    final harness = await makeHaLoServices();
    final settings = harness.settings;
    expect(recordMakerOf(settings), isNull);

    await settings.setSyncState({
      'accountData': {
        'current_client': {'uuid': 'client-1'},
        'current_account': null,
      },
    });
    expect(recordMakerOf(settings), isNull, reason: 'a client with no account');

    await settings.setSyncState({
      'accountData': {
        'current_client': {'uuid': 'client-1'},
        'current_account': {'uuid': 'account-1'},
      },
    });
    expect(recordMakerOf(settings), (deviceTag: deviceTagOf('client-1'), accountTag: accountTagOf('account-1')));

    await settings.setSyncState({
      'accountData': {
        'current_client': {'uuid': 'client-2'},
        'current_account': {'uuid': 'account-1'},
      },
    });
    expect(recordMakerOf(settings)?.deviceTag, deviceTagOf('client-2'));
  });

  // The stored account data is a copy nothing refreshes as sync goes on: an
  // account sync adopted, or one never shown in the Sync panel, would stamp
  // nothing for good, or another account's tags.
  test('follows the account sync is on, asking for its data again while the stored copy names another', () async {
    final harness = await makeHaLoServices(prefs: const {'syncEnabled': true});
    final settings = harness.settings;
    var asked = 0;
    final maker = followRecordMaker(settings, refreshAccount: () async => asked++);

    await settings.setSyncState({
      'lastSyncAccountUUID': 'account-2',
      'accountData': {
        'current_client': {'uuid': 'client-1'},
        'current_account': {'uuid': 'account-1'},
      },
    });
    await Future<void>.delayed(Duration.zero);
    expect(maker(), isNull, reason: 'not account-1\'s tags while sync is on account-2');
    // Claimed in a hello, account-1's devices would trust this one by it
    // (peer-network.md §5.2), and offline nothing corrects the copy.
    expect(peerAccountTag(settings), isNull);
    expect(asked, 1);

    await settings.setSyncState({
      'lastSyncAccountUUID': 'account-2',
      'accountData': {
        'current_client': {'uuid': 'client-2'},
        'current_account': {'uuid': 'account-2'},
      },
    });
    expect(maker(), (deviceTag: deviceTagOf('client-2'), accountTag: accountTagOf('account-2')));
    expect(asked, 1, reason: 'nothing to ask once the copy is the sync account\'s');
  });
}
