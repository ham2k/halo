// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A device on an account takes the account's callsign when its profile has
// none, whichever way it reached the account. Without it, the first
// operation opened asks for a callsign, and the answer can be written over a
// log pulled from the account. What must hold: an empty profile is filled, a
// callsign already there is never replaced, a guest device does not take the
// owner's call, account data for an account sync has left is not taken,
// onboarding keeps the first answer to itself, and an operator who clears the
// callsign by hand is not overruled until the account data changes.

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/tools/sync_account_identity.dart';

import '../support/halo_test_support.dart';

Map<String, dynamic> accountData(String uuid, String? call, {String? level, String status = 'active'}) => {
  'current_account': {'uuid': uuid, 'call': ?call},
  if (level != null) 'current_permission': {'level': level, 'status': status},
};

/// An install past onboarding with no callsign: Skip, or "Set up fresh" with
/// the field left empty.
Future<HaLoHarness> answeredWithoutCallsign() async {
  final harness = await makeHaLoServices();
  await harness.settings.setProfileOperatorCall(SettingsService.defaultProfileId, '');
  return harness;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('syncAccountCall', () {
    test('a device that owns or manages the account takes its call, upper-cased', () {
      expect(syncAccountCall(accountData('a', 'ea3izq', level: 'owner')), 'EA3IZQ');
      expect(syncAccountCall(accountData('a', 'EA3IZQ', level: 'manage')), 'EA3IZQ');
    });

    test("a guest device does not take the owner's call, whether its grant is active or not", () {
      // A club station linked at log is on the club's account; its callsign
      // is the club's, not the operator's at that station.
      expect(syncAccountCall(accountData('a', 'EA3URC', level: 'log')), isNull);
      expect(syncAccountCall(accountData('a', 'EA3URC', level: 'watch')), isNull);
      expect(syncAccountCall(accountData('a', 'EA3URC', level: 'log', status: 'pending')), isNull);
    });

    test("a payload that does not say the level counts as the device's own", () {
      expect(syncAccountCall(accountData('a', 'EA3IZQ')), 'EA3IZQ');
    });

    test('an account with no callsign, or no account, gives none', () {
      expect(syncAccountCall(accountData('a', null)), isNull);
      expect(syncAccountCall(accountData('a', '  ')), isNull);
      expect(syncAccountCall(null), isNull);
    });
  });

  group('watchAccountCall', () {
    test('an empty profile takes the call when account data for the linked account arrives', () async {
      final HaLoHarness(:services, :settings) = await answeredWithoutCallsign();
      await settings.setSyncState({...settings.syncState, 'accountData': accountData('anon', null)});
      services.watchAccountCall();

      await settings.setSyncState({...settings.syncState, 'accountData': accountData('linked', 'EA3IZQ', level: 'owner')});
      await pumpEventQueue();

      expect(settings.activeProfile.operatorCall, 'EA3IZQ');
    });

    test('a callsign the profile already has is never replaced', () async {
      final HaLoHarness(:services, :settings) = await makeHaLoServices();
      await settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
      services.watchAccountCall();

      await settings.setSyncState({...settings.syncState, 'accountData': accountData('linked', 'EA3IZQ', level: 'owner')});
      await pumpEventQueue();

      expect(settings.activeProfile.operatorCall, 'KI2D');
    });

    test('an install already linked with no callsign takes it at launch', () async {
      final HaLoHarness(:services, :settings) = await answeredWithoutCallsign();
      await settings.setSyncState({...settings.syncState, 'accountData': accountData('linked', 'EA3IZQ', level: 'owner')});

      services.watchAccountCall();
      await pumpEventQueue();

      expect(settings.activeProfile.operatorCall, 'EA3IZQ');
    });

    test('while onboarding is unanswered nothing is written, and its empty answer is filled', () async {
      // A callsign written under onboarding counts as onboarding answered,
      // and a launch killed before Done would never run its remaining steps.
      final HaLoHarness(:services, :settings) = await makeHaLoServices();
      services.watchAccountCall();
      await settings.setSyncState({...settings.syncState, 'accountData': accountData('linked', 'EA3IZQ', level: 'owner')});
      await pumpEventQueue();
      expect(settings.defaultProfileCallsignDefined, isFalse);

      // "Set up fresh" with the field left empty, the account linked behind it.
      await settings.setProfileOperatorCall(SettingsService.defaultProfileId, '');
      await pumpEventQueue();
      expect(settings.activeProfile.operatorCall, 'EA3IZQ');
    });

    test('account data for an account sync has since left is not taken', () async {
      // Its callsign is that other account's.
      final HaLoHarness(:services, :settings) = await answeredWithoutCallsign();
      await settings.setSyncEnabled(true);
      await settings.setSyncState({...settings.syncState, 'lastSyncAccountUUID': 'now', 'accountData': accountData('before', 'K1ABC', level: 'owner')});

      services.watchAccountCall();
      await pumpEventQueue();
      expect(settings.activeProfile.operatorCall, isEmpty);

      await settings.setSyncState({...settings.syncState, 'accountData': accountData('now', 'EA3IZQ', level: 'owner')});
      await pumpEventQueue();
      expect(settings.activeProfile.operatorCall, 'EA3IZQ');
    });

    test('a callsign cleared by hand stays cleared until the account data changes', () async {
      // Refilling on every settings change would make the field impossible
      // to empty while linked.
      final HaLoHarness(:services, :settings) = await answeredWithoutCallsign();
      await settings.setSyncState({...settings.syncState, 'accountData': accountData('linked', 'EA3IZQ', level: 'owner')});
      services.watchAccountCall();
      await pumpEventQueue();
      expect(settings.activeProfile.operatorCall, 'EA3IZQ');

      await services.setOperatorCall('');
      await settings.setSyncState({...settings.syncState, 'lastSyncAt': 1});
      await pumpEventQueue();
      expect(settings.activeProfile.operatorCall, isEmpty);
    });
  });
}
