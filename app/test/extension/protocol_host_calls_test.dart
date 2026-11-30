// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The rules of `host.protocols` that need no kernel: where a datagram may
// go, and what a listener hears while no runtime is there to hand it to (an
// extension listens from `onActivation`, while the runtime is still booting,
// and a port that cannot be bound fails at once). The grants and the
// decoding go through the real kernel in protocol_capability_gate_test.dart.

import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/extensions/protocol_host_calls.dart';
import 'package:ham2k_logger/services/protocols/protocol_address.dart';
import 'package:ham2k_logger/services/protocols/protocol_sockets.dart';
import 'package:ham2k_logger/services/udp_datagram.dart';

const _info = ExtensionInfo(
  key: 'early',
  file: 'early.js',
  source: ExtensionSource.dev,
  core: true,
  name: 'early',
  protocols: {
    'n1mm': ['listen'],
  },
);

const _contactInfo = '<contactinfo><call>W1AW</call><txfreq>1420000</txfreq></contactinfo>';

void main() {
  final heard = <(int, String?)>[];
  void deliver(int socketId, Map<String, Object?> event) => heard.add((socketId, event['type'] as String?));

  setUp(heard.clear);

  test('a protocol address is on the local network, a multicast group or the broadcast, and IPv4', () {
    for (final address in ['192.168.1.20', '127.0.0.1', '239.255.0.1', '255.255.255.255', 'shack-pc.local']) {
      expect(isProtocolAddress(address), isTrue, reason: address);
    }
    // Every protocol socket is IPv4: an IPv6 address the local-network rule
    // takes would be refused only at the send, as a failure.
    for (final address in ['8.8.8.8', 'example.com', 'fe80::1', '::1']) {
      expect(isProtocolAddress(address), isFalse, reason: address);
    }
  });

  Future<void> listen(ProtocolHostCalls calls, int socketId) async {
    await calls.handle('protocolListen', {'extensionKey': 'early', 'socketId': socketId, 'protocol': 'n1mm', 'port': 12060});
  }

  // Without the hold, the error and close go nowhere and the extension's
  // listener stays open forever on a port it never got.
  test('a listener opened before the runtime is up hears, once it is, that its port was refused', () async {
    final calls = ProtocolHostCalls(
      sockets: ProtocolSockets(open: (port, groups, _) => Stream.error('port $port is in use'), send: (_, _, _) async {}),
      supported: true,
    )..allow(const [_info]);
    await listen(calls, 1);
    await pumpEventQueue();
    expect(heard, isEmpty);

    calls.attach(deliver);
    expect(heard, [(1, 'error'), (1, 'close')]);
  });

  // Which copy of the app hears a unicast datagram is the kernel's choice,
  // so a listener with no multicast group must have its port alone, and the
  // operator reads why it has not: a raw socket error would leave them
  // looking for a fault in N1MM. One on a multicast group or a broadcast
  // address shares the port, since every socket on it hears those.
  test('only a listener with no multicast or broadcast group asks for its port alone, and is told in words when another program shares it', () async {
    final asked = <int, bool>{};
    final calls = ProtocolHostCalls(
      sockets: ProtocolSockets(
        open: (port, groups, unicast) {
          asked[port] = unicast;
          return unicast ? Stream.error(PortShared(port)) : const Stream.empty();
        },
        send: (_, _, _) async {},
      ),
      supported: true,
    )..allow(const [_info]);
    final events = <Map<String, Object?>>[];
    calls.attach((_, event) => events.add(event));
    await calls.handle('protocolListen', {'extensionKey': 'early', 'socketId': 1, 'protocol': 'n1mm', 'port': 12060});
    await calls.handle('protocolListen', {'extensionKey': 'early', 'socketId': 2, 'protocol': 'n1mm', 'port': 12061, 'group': '192.168.1.20'});
    await calls.handle('protocolListen', {'extensionKey': 'early', 'socketId': 3, 'protocol': 'n1mm', 'port': 12062, 'group': '239.255.0.1'});
    await calls.handle('protocolListen', {'extensionKey': 'early', 'socketId': 4, 'protocol': 'n1mm', 'port': 12063, 'group': '192.168.1.255'});
    await calls.handle('protocolListen', {'extensionKey': 'early', 'socketId': 5, 'protocol': 'n1mm', 'port': 12064, 'group': '255.255.255.255'});
    await pumpEventQueue();

    expect(asked, {12060: true, 12061: true, 12062: false, 12063: false, 12064: false});
    final errors = events.where((event) => event['type'] == 'error').map((event) => event['message']);
    expect(errors, everyElement('Port in use by another app'));
    expect(errors, hasLength(2));
  });

  // The replay runs inside the runtime's start: one event that cannot be
  // handed over would otherwise stop the start half done.
  test('a held event that cannot be handed over is dropped, and the rest still go', () async {
    final calls = ProtocolHostCalls(
      sockets: ProtocolSockets(open: (port, groups, _) => Stream.error('port $port is in use'), send: (_, _, _) async {}),
      supported: true,
    )..allow(const [_info]);
    await listen(calls, 1);
    await pumpEventQueue();

    calls.attach((socketId, event) {
      if (event['type'] == 'error') throw const FormatException('not JSON');
      deliver(socketId, event);
    });
    expect(heard, [(1, 'close')]);
  });

  // A runtime whose start failed after an extension listened is not there
  // to take anything until the next start: what waits for it is bounded,
  // and the close that ends a listener is never what gets dropped.
  test('messages wait for the runtime up to a bound, and a close always does', () async {
    final port = StreamController<UdpDatagram>();
    final calls = ProtocolHostCalls(
      sockets: ProtocolSockets(open: (_, _, _) => port.stream, send: (_, _, _) async {}),
      supported: true,
    )..allow(const [_info]);
    await listen(calls, 1);
    for (var i = 0; i < maxHeldProtocolMessages + 10; i++) {
      port.add((data: Uint8List.fromList(_contactInfo.codeUnits), sender: '192.168.1.20', senderPort: 50123));
    }
    await port.close();
    await pumpEventQueue();

    calls.attach(deliver);
    expect(heard.where((event) => event.$2 == 'message'), hasLength(maxHeldProtocolMessages));
    expect(heard.last, (1, 'close'));
  });

  // The next runtime hands the same socket ids out again: an event its
  // predecessor's listener heard would arrive at a stranger's.
  test('what a runtime that went away heard is never handed to the next one', () async {
    final port = StreamController<UdpDatagram>();
    final calls = ProtocolHostCalls(
      sockets: ProtocolSockets(open: (_, _, _) => port.stream, send: (_, _, _) async {}),
      supported: true,
    )..allow(const [_info]);
    await listen(calls, 1);
    port.add((data: Uint8List.fromList(_contactInfo.codeUnits), sender: '192.168.1.20', senderPort: 50123));
    await pumpEventQueue();

    calls
      ..allow(const [_info])
      ..attach(deliver);
    expect(heard, isEmpty);
  });

  // A program announces itself long before it logs a contact; the operator
  // switches its address on from that first message, not the first contact.
  test('each message a listener hears says who sent it to the app, garbage does not', () async {
    final port = StreamController<UdpDatagram>();
    final told = <(String, String)>[];
    final calls = ProtocolHostCalls(
      sockets: ProtocolSockets(open: (_, _, _) => port.stream, send: (_, _, _) async {}),
      supported: true,
    )..allow(const [_info]);
    calls.onHeard = (extensionKey, sender) => told.add((extensionKey, sender));
    await listen(calls, 1);
    calls.attach(deliver);
    port
      ..add((data: Uint8List.fromList('not a protocol message'.codeUnits), sender: '192.168.1.30', senderPort: 50123))
      ..add((data: Uint8List.fromList(_contactInfo.codeUnits), sender: '192.168.1.20', senderPort: 50123));
    await pumpEventQueue();
    expect(told, [('early', '192.168.1.20')]);
    await port.close();
  });
}
