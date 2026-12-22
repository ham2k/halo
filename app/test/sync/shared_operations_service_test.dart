// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Joining a shared operation by its code (docs/design/shared-operations.md
// §4.4, §5), and the `join` deep link that starts it. The traps: the device
// asks as the operator now at it, under the device's own name, since those
// label its member row, and with no operator call sends none rather than an
// empty one, which LoFi would keep over the account's; a refusal must say
// why, because "removed" and "wrong code" leave the operator with different
// things to do; and nothing is recorded about an operation LoFi did not
// admit this device to.

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart' show PeerMessage, SharedOperationsCompanion, membershipFromEntry;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/config/device_identity.dart';
import 'package:ham2k_logger/services/deep_link_service.dart';
import 'package:ham2k_logger/services/shared_operations_service.dart';
import 'package:ham2k_logger/views/operation/join_code_dialog.dart' show joinLinkFor;

import '../support/halo_harness.dart';

const _uuid = '0b9f4c0e-6a54-4c1f-9d3e-1f2a3b4c5d6e';

Map<String, dynamic> _entry({String status = 'active', Object? copy, String title = 'Field Day', String? stationCall}) => {
  'operation': {
    'uuid': _uuid,
    'title': title,
    'stationCall': ?stationCall,
    'sharing': {'state': 'shared', 'ownerTag': 'f' * 32, 'ownerCall': 'KI2D', 'autoAdmit': 'watch'},
  },
  'permission': {'level': 'watch', 'status': status == 'active' ? 'active' : 'pending', 'removed': false},
  'member': {'deviceTag': 'a' * 32, 'status': status, 'level': status == 'pending' ? null : 'watch', 'removed': false},
  'copy': copy,
};

void main() {
  setUp(() => debugDeviceIdentity = (name: 'Galaxy', description: 'Samsung | SM-S918 | Galaxy'));
  tearDown(() => debugDeviceIdentity = null);

  test('joining asks as the operator at this device, and records the membership LoFi answers with', () async {
    Object? asked;
    final harness = await makeHaLoServices(
      prefs: const {},
      stubs: {
        'syncTransport:null:joinSharedOperation': (Object? args) {
          asked = args;
          return {'shared_operation': _entry()};
        },
      },
    );
    await harness.settings.setProfileOperatorCall(harness.settings.activeProfileId, 'n0call');

    final outcome = await harness.services.sharedOps.join('K7Q2XM');

    expect(asked, {'code': 'K7Q2XM', 'call': 'N0CALL', 'deviceName': 'Galaxy'});
    expect((outcome.state, outcome.title, outcome.ownerCall), (JoinState.joined, 'Field Day', 'KI2D'));
    expect(
      joinOutcomeText(outcome),
      'You joined a shared operation for KI2D',
      reason: "the owner's call, not the title: often a bare reference the operator never typed",
    );
    final row = await harness.services.sharedOperations.get(_uuid);
    expect(row?.role, 'member');
    expect((row?.level, row?.status, row?.state, row?.ownerCall, row?.learnedFrom), ('watch', 'active', 'shared', 'KI2D', 'lofi'));
  });

  test('with no operator call, the request leaves the call to the account', () async {
    Object? asked;
    final harness = await makeHaLoServices(
      stubs: {
        'syncTransport:null:joinSharedOperation': (Object? args) {
          asked = args;
          return {'shared_operation': _entry()};
        },
      },
    );

    await harness.services.sharedOps.join('K7Q2XM');

    expect(asked, {'code': 'K7Q2XM', 'deviceName': 'Galaxy'});
  });

  test('a request still waiting is reported as asked, not joined', () async {
    final harness = await makeHaLoServices(
      stubs: {
        'syncTransport:null:joinSharedOperation': (Object? _) => {'shared_operation': _entry(status: 'pending')},
      },
    );

    final outcome = await harness.services.sharedOps.join('K7Q2XM');

    expect(outcome.state, JoinState.asked);
    expect((await harness.services.sharedOperations.get(_uuid))?.status, 'pending');
  });

  test('a request still waiting names the operation by its station, then its title: a generated title alone reads "at US-1234"', () async {
    final harness = await makeHaLoServices(
      stubs: {
        'syncTransport:null:joinSharedOperation': (Object? _) => {'shared_operation': _entry(status: 'pending', title: 'at US-1234', stationCall: 'N0DEV')},
      },
    );

    final outcome = await harness.services.sharedOps.join('K7Q2XM');

    expect(joinOutcomeText(outcome), t.sharedOperations.askedTo(title: 'N0DEV at US-1234', owner: 'KI2D'));
  });

  test('an operation with no title, which a device nearby names by its station call, is not named twice', () {
    const outcome = (state: JoinState.asked, code: null, error: null, retryAfter: null, title: 'N0DEV', stationCall: 'N0DEV', ownerCall: 'KI2D');
    expect(joinOutcomeText(outcome), t.sharedOperations.askedTo(title: 'N0DEV', owner: 'KI2D'));
  });

  test('a refusal says why and records nothing', () async {
    final harness = await makeHaLoServices(
      stubs: {
        'syncTransport:null:joinSharedOperation': (Object? _) => {
          'error': 'LoFi request failed: This device was removed from the operation',
          'error_status': 403,
          'code': 'removed',
        },
      },
    );

    final outcome = await harness.services.sharedOps.join('K7Q2XM');

    expect((outcome.state, outcome.code), (JoinState.refused, 'removed'));
    expect(await harness.services.sharedOperations.watchShared().first, isEmpty);
  });

  test('a rate limit says how long LoFi asks the device to wait', () async {
    final harness = await makeHaLoServices(
      stubs: {
        'syncTransport:null:joinSharedOperation': (Object? _) => {
          'error': 'Too many wrong codes',
          'error_status': 429,
          'code': 'rate_limited',
          'retryAfter': 600,
        },
      },
    );

    final outcome = await harness.services.sharedOps.join('K7Q2XM');

    expect((outcome.state, outcome.code, outcome.retryAfter), (JoinState.refused, 'rate_limited', const Duration(minutes: 10)));
  });

  // A server that answered is not one that could not be reached, and a
  // refusal with no reason would read "Could not join: " and stop there.
  test('an answer this app cannot read is a refusal of its own, and records nothing', () async {
    for (final answer in <Object?>[
      <String, Object?>{},
      {'shared_operation': 'not a map'},
      {'shared_operation': _entry(status: 'declined')},
    ]) {
      final harness = await makeHaLoServices(stubs: {'syncTransport:null:joinSharedOperation': (Object? _) => answer});

      final outcome = await harness.services.sharedOps.join('K7Q2XM');

      expect((outcome.state, outcome.code), (JoinState.refused, 'unexpected'), reason: '$answer');
      expect(await harness.services.sharedOperations.watchShared().first, isEmpty, reason: '$answer');
    }
  });

  test('a membership LoFi answers with is no longer one it has not heard of', () async {
    final harness = await makeHaLoServices(
      stubs: {
        'syncTransport:null:joinSharedOperation': (Object? _) => {'shared_operation': _entry()},
      },
    );
    final repository = harness.services.sharedOperations;
    await repository.put(
      SharedOperationsCompanion.insert(uuid: _uuid, role: 'member', state: 'shared', learnedFrom: 'peer', unknownToLofiSinceMillis: const Value(1764518400000)),
    );

    await harness.services.sharedOps.join('K7Q2XM');

    final row = await repository.get(_uuid);
    expect((row?.learnedFrom, row?.unknownToLofiSinceMillis), ('lofi', null));
  });

  test('a transport that cannot be asked reads as unavailable, not as a refusal', () async {
    final harness = await makeHaLoServices();

    final outcome = await harness.services.sharedOps.join('K7Q2XM');

    expect(outcome.state, JoinState.unavailable);
    expect(outcome.code, isNull);
  });

  group('through a device nearby', () {
    // Tried first (§5.3): it works with no internet, and a sharing started
    // offline has no code on LoFi yet. Its answer is the answer, a refusal
    // included; only silence sends the join on to LoFi.
    // [nearby] null: this device does not look for devices nearby.
    Future<(SharedOperationsService, List<Object?>)> service({required bool? nearby, PeerMessage? answer, Object? lofi}) async {
      final asked = <Object?>[];
      final harness = await makeHaLoServices(
        stubs: {
          if (lofi != null)
            'syncTransport:null:joinSharedOperation': (Object? args) {
              asked.add(args);
              return lofi;
            },
        },
      );
      await harness.settings.setProfileOperatorCall(harness.settings.activeProfileId, 'n0call');
      return (
        SharedOperationsService(
          extensions: harness.services.extensions,
          repository: harness.services.sharedOperations,
          settings: harness.settings,
          nearby: (code, {call, required deviceName}) async {
            asked.add(('nearby', code, call, deviceName));
            return nearby == null ? null : (nearby: nearby, answer: answer);
          },
        ),
        asked,
      );
    }

    test("is asked first, as the operator at this device, and its answer is the join's", () async {
      final (sharedOps, asked) = await service(
        nearby: true,
        answer: PeerMessage.joinedAs(_entry(status: 'pending')),
        lofi: {'shared_operation': _entry()},
      );
      final outcome = await sharedOps.join('K7Q2XM');
      expect((outcome.state, outcome.title, outcome.ownerCall), (JoinState.asked, 'Field Day', 'KI2D'));
      expect(asked, [('nearby', 'K7Q2XM', 'N0CALL', 'Galaxy')], reason: 'LoFi is not asked');
    });

    test('a refusal from it says why, and LoFi is not asked over it', () async {
      final (sharedOps, asked) = await service(
        nearby: true,
        answer: PeerMessage.joinRefused('rate_limited', retryAfter: 120),
        lofi: {'shared_operation': _entry()},
      );
      final outcome = await sharedOps.join('K7Q2XM');
      expect((outcome.state, outcome.code, outcome.retryAfter), (JoinState.refused, 'rate_limited', const Duration(minutes: 2)));
      expect(joinOutcomeText(outcome), 'Too many tries. Try again in 2 minutes');
      expect(asked, hasLength(1));
    });

    test('one that gives no answer leaves the join to LoFi', () async {
      final (sharedOps, asked) = await service(nearby: true, lofi: {'shared_operation': _entry()});
      final outcome = await sharedOps.join('K7Q2XM');
      expect(outcome.state, JoinState.joined);
      expect(asked, hasLength(2));
    });

    test('with LoFi out of reach too, the operator hears which nearby failed, and nothing of devices nearby when none is looked for', () async {
      final (silent, _) = await service(nearby: true);
      final noAnswer = await silent.join('K7Q2XM');
      expect((noAnswer.state, noAnswer.code), (JoinState.unavailable, 'no_answer'));
      expect(joinOutcomeText(noAnswer), t.sharedOperations.noAnswer);

      final (none, _) = await service(nearby: false);
      expect(joinOutcomeText(await none.join('K7Q2XM')), t.sharedOperations.noNearby);

      final (off, _) = await service(nearby: null);
      expect(joinOutcomeText(await off.join('K7Q2XM')), t.sharedOperations.unavailable);
    });

    // A sharing started offline has its code on the air before LoFi knows
    // it: "no shared operation has that join code" would send the operator
    // away from the device that does.
    test("LoFi not knowing a code a device nearby has on the air reads as that device's silence", () async {
      final (sharedOps, _) = await service(nearby: true, lofi: {'error': 'Unknown join code', 'code': 'unknown_code'});
      final outcome = await sharedOps.join('K7Q2XM');
      expect((outcome.state, outcome.code), (JoinState.unavailable, 'no_answer'));

      final (away, _) = await service(nearby: false, lofi: {'error': 'Unknown join code', 'code': 'unknown_code'});
      expect((await away.join('K7Q2XM')).code, 'unknown_code');
    });
  });

  test('a copy LoFi has made reads as taken, one on offer as eligible', () {
    expect(membershipFromEntry(_entry(copy: 'eligible'))?.copy.value, 'eligible');
    expect(membershipFromEntry(_entry(copy: {'operation': 'x'}))?.copy.value, 'taken');
    expect(membershipFromEntry(_entry())?.copy.value, isNull);
    expect(membershipFromEntry({'operation': 'not a map'}), isNull);
  });

  group('the join link', () {
    test('carries the code the QR shows, in either authority form', () {
      for (final link in ['com.ham2k:///join?code=K7Q2XM', 'com.ham2k://join?code=K7Q2XM', 'com.ham2k:///join?op=$_uuid&code=K7Q2XM']) {
        expect(DeepLinkService.joinCode(Uri.parse(link)), 'K7Q2XM', reason: link);
      }
    });

    test("the dialog's QR holds a link the join reads back: a mismatch makes every scan a dead link", () {
      expect(DeepLinkService.joinCode(Uri.parse(joinLinkFor('K7Q2XM'))), 'K7Q2XM');
    });

    test('is nothing without a code, or outside the public scheme', () {
      expect(DeepLinkService.joinCode(Uri.parse('com.ham2k:///join?op=$_uuid')), isNull);
      expect(DeepLinkService.joinCode(Uri.parse('com.ham2k:///join?code=')), isNull);
      expect(DeepLinkService.joinCode(Uri.parse('https://example.com/join?code=K7Q2XM')), isNull);
    });
  });
}
