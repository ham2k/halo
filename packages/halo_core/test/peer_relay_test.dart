// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a device takes, holds and passes on of its group's information
// (docs/design/peer-network.md §5.1).

import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

const _groups = {'account'};

PeerMessage _fix(double latitude) => PeerMessage.position(latitude: latitude, longitude: 1, atMillis: 1);
PeerMessage _draft(String call) => PeerMessage.qsoDraft(
  qso: {
    'their': {'call': call},
  },
  operationUuid: 'op',
);
PeerMessage _claims(String op, {int seq = 1, int? ack}) => PeerMessage.serialClaims(
  operationUuid: op,
  seq: seq,
  claims: const [PeerSerialClaim(label: 'cq', number: 5)],
  labels: const ['cq'],
  ack: ack,
);

void main() {
  late PeerRelay phone;
  late PeerRelay laptop;

  setUp(() {
    phone = PeerRelay(localDeviceId: 'phone', run: 100);
    laptop = PeerRelay(localDeviceId: 'laptop', run: 900);
  });

  PeerInformation say(PeerMessage message) => phone.publish(message, groups: _groups);
  PeerNews take(PeerInformation info, {String via = 'phone', int at = 1000}) => laptop.take(info, via: via, nowMillis: at);

  test('an envelope survives the wire', () {
    final info = phone.publish(_claims('op'), groups: _groups, name: 'Phone');
    final read = PeerInformation.from(PeerMessage.decode(info.toMessage().encode())!)!;
    expect((read.origin, read.run, read.seq), ('phone', 100, info.seq));
    expect(read.groups, _groups);
    expect(read.name, 'Phone', reason: 'whatever is heard first of a device names it');
    expect(read.message.serialClaimsOrNull!.labels, {'cq'});
  });

  test('nothing that controls a device can travel in an envelope', () {
    // Relayed, a tune request would act on a radio in the name of a device
    // that never sent it.
    for (final message in [
      PeerMessage.catSet(radioId: 'rig', freqKHz: 14074),
      PeerMessage.screenUnsubscribe('screen'),
      PeerMessage.bye(),
      _claims('op', ack: 3),
    ]) {
      final envelope = PeerMessage(PeerMessageType.information, {
        'from': 'phone',
        'run': 1,
        'seq': 1,
        'groups': ['account'],
        'msg': {'t': message.type, ...message.fields},
      });
      expect(PeerInformation.from(envelope), isNull, reason: message.type);
    }
  });

  test('a message heard by two paths is taken once, and an older one never', () {
    final first = say(_fix(1));
    final second = say(_fix(2));
    expect(take(second), PeerNews.fresh);
    expect(take(second, via: 'tablet'), PeerNews.stale);
    expect(take(first, via: 'tablet'), PeerNews.stale);
  });

  test('a draft kept off one path is not taken for old behind a later fix', () {
    // The Bluetooth path skips the draft and delivers the fix first.
    final draft = say(_draft('K1ABC'));
    final fix = say(_fix(1));
    expect(take(fix), PeerNews.fresh);
    expect(take(draft, via: 'tablet'), PeerNews.fresh);
  });

  test('the claims of two operations each keep their own latest', () {
    final a = say(_claims('a'));
    final b = say(_claims('b', seq: 2));
    expect(take(b), PeerNews.fresh);
    expect(take(a), PeerNews.fresh);
    expect(laptop.held, hasLength(2));
  });

  test('a restarted app is not taken for an old one, though it counts from one again', () {
    for (var i = 0; i < 5; i++) {
      take(say(_fix(i.toDouble())));
    }
    final again = PeerRelay(localDeviceId: 'phone', run: 200).publish(_draft('K1ABC'), groups: _groups);
    expect(take(again), PeerNews.restarted);
    // And what the last run said is void, or its fix would go to every new
    // link as if it stood.
    expect(laptop.held.map((info) => info.message.type), [PeerMessageType.qsoDraft]);
    expect(take(say(_fix(9)), via: 'tablet'), PeerNews.stale, reason: 'a straggler of the last run');
  });

  test('a device that says it is going leaves nothing, and a straggler does not bring it back', () {
    final claims = say(_claims('op'));
    final late = say(_fix(1));
    take(claims);
    expect(take(say(PeerMessage.gone())), PeerNews.fresh);
    expect(laptop.held, isEmpty);
    expect(take(late, via: 'tablet'), PeerNews.stale);
    expect(laptop.isRelayed('phone'), isFalse);
    // Back: its word is renumbered past the goodbye.
    expect(phone.renewed(groups: _groups).map(take), everyElement(PeerNews.fresh));
  });

  test('a device out of reach keeps its claims only, and is taken at its word when it is back', () {
    final claims = say(_claims('op'));
    final fix = say(_fix(1));
    take(claims);
    take(fix);
    laptop.outOfReach('phone', 1500);
    expect(laptop.held.map((info) => info.message.type), [PeerMessageType.serialClaims]);
    // The phone never knew it was out of reach: the same message again.
    expect(take(fix, at: 2000), PeerNews.back);
    // All of it stands again, not only what brought it back.
    expect(laptop.heldOf('phone'), hasLength(2));
    expect(laptop.held, hasLength(2));
  });

  test('what a device out of reach says is kept until something newer than its loss is heard of it', () {
    take(say(_fix(1)), via: 'tablet');
    laptop.outOfReach('phone', 5000);
    // Handed on by a device that has not missed it yet: a device gone would
    // come back, and be lost again, on every new link.
    final draft = say(_draft('K1ABC'));
    expect(take(draft.aged(3000), via: 'desktop', at: 6000), PeerNews.stale);
    expect(laptop.isRelayed('phone'), isFalse);
    expect(take(say(PeerMessage.here()), via: 'desktop', at: 7000), PeerNews.back);
    expect(laptop.heldOf('phone').map((info) => info.message.type), contains(PeerMessageType.qsoDraft));
  });

  test('a message handed on counts as heard when the one handing it heard', () {
    final aged = PeerInformation.from(PeerMessage.decode(say(_fix(1)).aged(800).toMessage().encode())!)!;
    take(aged, via: 'tablet', at: 1000);
    expect(laptop.silenceOf('phone', 1000), 800);
    expect(laptop.expire(300), ['phone']);
  });

  test('a device that was asleep gives the others time to be heard again', () {
    take(say(_fix(1)), via: 'tablet', at: 1000);
    laptop.wasAsleep(90000);
    expect(laptop.expire(80000), isEmpty);
  });

  test('an app restarted with its clock set back is told, and taken again under a later run', () {
    take(say(_fix(1)));
    final again = PeerRelay(localDeviceId: 'phone', run: 40);
    final early = again.publish(_fix(2), groups: _groups);
    expect(take(early, via: 'tablet'), PeerNews.stale, reason: 'by another path it is a straggler of a run long over');
    expect(take(early), PeerNews.behind);
    expect(again.take(laptop.lastRunOf('phone'), via: 'laptop', nowMillis: 1000), PeerNews.behind);
    expect(take(again.renewed(groups: _groups).single), PeerNews.restarted);
  });

  test('a device is heard through others only by what others passed on', () {
    final fix = say(_fix(1));
    take(fix);
    expect(laptop.isRelayed('phone'), isFalse, reason: 'its own link says so already');
    // The same message by a second path: nothing new, but the path exists.
    take(fix, via: 'tablet', at: 2000);
    expect(laptop.isRelayed('phone'), isTrue);
    expect(laptop.expire(1500), isEmpty);
    expect(laptop.expire(2500), ['phone']);
    expect(laptop.isRelayed('phone'), isFalse);
  });

  test("a claim set held for a device long gone does not say it is here", () {
    take(say(_claims('op')), via: 'tablet');
    expect(laptop.isRelayed('phone'), isFalse);
  });

  test('what an origin out of the group said is let go', () {
    take(say(_fix(1)));
    expect(laptop.prune((id, groups) => groups.contains('other')), ['phone']);
    expect(laptop.held, isEmpty);
  });
}
