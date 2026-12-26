// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The ring each operation's devices link along (docs/design/peer-network.md
// §5): two neighbours each way, so any one device can fail without
// splitting the group, and the links grow as N rather than N².

import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

List<PeerRingSeat> _seats(int count) => [for (var i = 0; i < count; i++) (key: 'tag-$i', deviceId: 'device-$i')];

Set<String> _links(List<PeerRingSeat> seats, int self, {Set<String> unreachable = const {}}) =>
    peerRingLinks(seats, 'device-$self', reachable: (id) => !unreachable.contains(id));

void main() {
  test('with five devices or fewer, every device links to every other', () {
    for (var count = 1; count <= 5; count++) {
      final seats = _seats(count);
      for (var self = 0; self < count; self++) {
        expect(_links(seats, self), {for (var i = 0; i < count; i++) 'device-$i'}..remove('device-$self'), reason: '$count devices, device $self');
      }
    }
  });

  test('past five, each device links to the two either side, around the end of the ring', () {
    final seats = _seats(9);
    expect(_links(seats, 4), {'device-2', 'device-3', 'device-5', 'device-6'});
    expect(_links(seats, 0), {'device-7', 'device-8', 'device-1', 'device-2'});
    expect(_links(seats, 8), {'device-6', 'device-7', 'device-0', 'device-1'});
  });

  test('the ring is ordered by key, not by the order the seats arrive in', () {
    // Each device builds its seats from what it heard, in whatever order:
    // ordered by arrival, two devices would disagree on who neighbours whom
    // and each wanted link would be wanted from one end only.
    final shuffled = _seats(9).reversed.toList()..insert(0, _seats(9)[4]);
    expect(_links(shuffled, 4), {'device-2', 'device-3', 'device-5', 'device-6'});
  });

  test('every link is wanted from both ends', () {
    // A link one end wants and the other does not is one the higher id
    // waits out its fallback for, on every reconnect.
    final seats = _seats(12);
    for (var a = 0; a < 12; a++) {
      for (final b in _links(seats, a)) {
        expect(_links(seats, int.parse(b.split('-').last)), contains('device-$a'), reason: 'device $a wants $b');
      }
    }
  });

  test('a neighbour out of reach is skipped for the next one, and still dialled', () {
    // Skipped and dropped, it would never be tried again, and one bad
    // address would cut it out of the ring for good.
    final seats = _seats(9);
    expect(_links(seats, 4, unreachable: {'device-5'}), {'device-2', 'device-3', 'device-5', 'device-6', 'device-7'});
  });

  test('a member no device has heard of yet holds no link and costs none', () {
    final seats = [..._seats(9)]..[5] = (key: 'tag-5', deviceId: null);
    expect(_links(seats, 4), {'device-2', 'device-3', 'device-6', 'device-7'});
  });

  test('two devices claiming one tag both keep a seat', () {
    final seats = [..._seats(9), (key: 'tag-5', deviceId: 'device-5b')];
    expect(_links(seats, 4), {'device-2', 'device-3', 'device-5', 'device-5b'});
  });

  test('a device with no seat of its own links to nothing', () {
    expect(peerRingLinks(_seats(9), 'device-x', reachable: (_) => true), isEmpty);
  });
}
