// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The `peers` message's entries on the wire (docs/design/peer-network.md
// §4.5). The book crosses before any trust, so whatever a peer sends must
// cost the receiver an entry at most, never the message or the session.

import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

void main() {
  test('an entry survives the wire whole', () {
    const entry = PeerBookEntry(
      deviceId: 'device-c',
      deviceName: 'Tablet',
      deviceTag: 'c0c0',
      accountTag: 'acct',
      operations: ['op-1'],
      addresses: [PeerAddress('192.168.1.20', 7373, PeerAddressKind.lan), PeerAddress('100.100.0.3', 7373, PeerAddressKind.vpn)],
      ageSeconds: 4,
    );
    final decoded = PeerMessage.decode(PeerMessage.peers([entry]).encode())!.bookEntries.single;
    expect(decoded.signature, entry.signature);
    expect(decoded.ageSeconds, 4);
  });

  test("a malformed entry or address costs only itself, and a crowd is cut, not refused", () {
    // A newer build's kind, a port out of range, an entry with no id: each
    // dropped where it stands, so one bad item never empties the book.
    final message = PeerMessage(PeerMessageType.peers, {
      'devices': [
        {'name': 'no id', 'addrs': <Object>[]},
        {
          'id': 'device-c',
          'name': 'Tablet',
          'addrs': [
            {'host': '10.0.0.3', 'port': 7373, 'kind': 'lan'},
            {'host': '10.0.0.4', 'port': 70000, 'kind': 'lan'},
            {'host': 'relay.example', 'port': 443, 'kind': 'mesh'},
          ],
        },
        for (var i = 0; i < 100; i++) {'id': 'device-$i', 'name': 'Phone', 'addrs': <Object>[]},
      ],
    });
    final entries = message.bookEntries;
    expect(entries.first.deviceId, 'device-c');
    expect(entries.first.addresses, [const PeerAddress('10.0.0.3', 7373, PeerAddressKind.lan)]);
    expect(entries, hasLength(PeerBookEntry.maxEntries));
  });

  test('a host that hides a port or a path, or names this device, is no address', () {
    // A book is dialled with nobody looking at it, and a dial builds a URL
    // from the host: a stranger's `host:80/admin` would send a request to
    // whatever it named.
    for (final host in ['192.168.1.1:80/admin?x=', '10.0.0.3/x', 'a b', 'localhost', '127.0.0.1', '0.0.0.0', '']) {
      expect(PeerAddress.fromJson({'host': host, 'port': 7373, 'kind': 'lan'}), isNull, reason: host);
    }
    for (final host in ['10.0.0.3', 'shack-laptop.example.ts.net']) {
      expect(PeerAddress.fromJson({'host': host, 'port': 7373, 'kind': 'lan'}), isNotNull, reason: host);
    }
  });

  test("an entry's age is left out of its signature, which says whether a book changed", () {
    // The age moves with every send: counting it would send every book
    // again on every beacon interval.
    const a = PeerBookEntry(deviceId: 'd', deviceName: 'n', ageSeconds: 1);
    const b = PeerBookEntry(deviceId: 'd', deviceName: 'n', ageSeconds: 9);
    expect(a.signature, b.signature);
    const moved = PeerBookEntry(deviceId: 'd', deviceName: 'n', addresses: [PeerAddress('10.0.0.9', 7373, PeerAddressKind.lan)]);
    expect(moved.signature, isNot(a.signature));
  });
}
