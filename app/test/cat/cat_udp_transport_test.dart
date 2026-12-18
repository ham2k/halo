// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The UDP transport PstRotator is reached over. UDP has no handshake, so
// nothing about the far end may end a connection: the silence watch is what
// says a node has stopped hearing, and it can only say so while the reply
// port is still listening.
//
// Imports the io implementation directly: the conditional export resolves
// to the web stub under the analyzer.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/cat/transports/udp_transport_io.dart';

/// A port with nothing on it, as far as a moment ago could tell.
Future<int> _freePort() async {
  final probe = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0, reuseAddress: false);
  final port = probe.port;
  probe.close();
  // The IO service releases a closed socket's port after `close` returns.
  await Future<void>.delayed(const Duration(milliseconds: 50));
  return port;
}

/// Every [debugPrint] line until the test ends, and no further.
List<String> _captureDebugPrint() {
  final logged = <String>[];
  final previousDebugPrint = debugPrint;
  debugPrint = (message, {wrapWidth}) => logged.add(message ?? '');
  addTearDown(() => debugPrint = previousDebugPrint);
  return logged;
}

/// A send to the broadcast address, which the OS refuses, then long enough
/// for the reply port to be bound again even through every in-use retry: a
/// send made mid-rebind goes to the closed socket and counts for nothing.
Future<void> _refusedSend(EquipmentConnection connection) async {
  connection.send(ascii.encode('<PST>AZ?</PST>'));
  await Future<void>.delayed(const Duration(milliseconds: 800));
}

void main() {
  const transport = UdpTransport(portConfigKey: 'udpPort', replyPortOffset: 1);

  tearDown(() => UdpTransport.debugReplyAddresses = null);

  // The SDK closes a datagram socket after any failed send — what a PC
  // asleep (no ARP answer) or a missing Local Network grant produces on
  // every poll. Closed for good, the node drops to "disconnected" with no
  // reason, and nothing reconnects a rotator.
  test('a send the OS refuses leaves the reply port listening', () async {
    final replyPort = await _freePort();
    // A host that is also reachable on loopback, so the test can answer as
    // it: a PC with two interfaces on one network answers from whichever it
    // routes by.
    UdpTransport.debugReplyAddresses = (_, dialled) async => {dialled.address, InternetAddress.loopbackIPv4.address};
    // A broadcast address on a socket without SO_BROADCAST: refused at
    // `sendto`, on every platform.
    final connection = await transport.connect({'host': '255.255.255.255', 'port': 9, 'replyPort': replyPort}, cancel: CatCancelToken());
    final received = <String>[];
    final subscription = connection.data.listen((chunk) => received.add(ascii.decode(chunk)));
    var closed = false;
    unawaited(connection.closed.then((_) => closed = true));
    try {
      connection.send(ascii.encode('<PST>AZ?</PST>'));
      await Future<void>.delayed(const Duration(milliseconds: 400));
      expect(closed, isFalse, reason: (connection as ExplainsClose).closeReason);

      final sender = await RawDatagramSocket.bind(InternetAddress.loopbackIPv4, 0);
      sender.send(ascii.encode('AZ:12.0\r'), InternetAddress.loopbackIPv4, replyPort);
      await Future<void>.delayed(const Duration(milliseconds: 200));
      sender.close();
      expect(received, ['AZ:12.0\r']);
    } finally {
      await subscription.cancel();
      await connection.close();
    }
  });

  // A host that is down refuses every poll for as long as it is down, and a
  // line per refusal buries every other line in the log. Folding without
  // ending the outage on a reply would leave the next one unlogged, and its
  // count added to this one's.
  test('an outage is logged as it starts and as a reply ends it, and the next one afresh', () async {
    final replyPort = await _freePort();
    UdpTransport.debugReplyAddresses = (_, dialled) async => {dialled.address, InternetAddress.loopbackIPv4.address};
    final logged = _captureDebugPrint();
    final connection = await transport.connect({'host': '255.255.255.255', 'port': 9, 'replyPort': replyPort}, cancel: CatCancelToken());
    final subscription = connection.data.listen((_) {});
    try {
      await _refusedSend(connection);
      await _refusedSend(connection);
      expect(logged.where((line) => line.contains('udp socket error')), hasLength(1), reason: logged.join('\n'));

      final sender = await RawDatagramSocket.bind(InternetAddress.loopbackIPv4, 0);
      sender.send(ascii.encode('AZ:12.0\r'), InternetAddress.loopbackIPv4, replyPort);
      await Future<void>.delayed(const Duration(milliseconds: 200));
      sender.close();
      expect(logged.where((line) => line.contains('udp replies again')).single, matches(RegExp(r'after [12] socket errors? \(')));

      await _refusedSend(connection);
      final errors = logged.where((line) => line.contains('udp socket error')).toList();
      expect(errors, hasLength(2), reason: logged.join('\n'));
      expect(errors.last, isNot(contains('before it')));
    } finally {
      await subscription.cancel();
      await connection.close();
    }
    // An outage still on at the close says how long it ran.
    expect(logged.last, contains('udp closed after 1 socket error ('));
  });

  // A host that accepts sends but never answers — the PC awake, PstRotator
  // not running — gives no reply to end an outage by. Without the quiet gap
  // the next outage, hours later, is never logged at all.
  test('a quiet gap ends an outage, so the next error starts a new one', () async {
    final replyPort = await _freePort();
    final gap = UdpTransport.outageQuietGap;
    UdpTransport.outageQuietGap = const Duration(milliseconds: 300);
    addTearDown(() => UdpTransport.outageQuietGap = gap);
    final logged = _captureDebugPrint();
    final connection = await transport.connect({'host': '255.255.255.255', 'port': 9, 'replyPort': replyPort}, cancel: CatCancelToken());
    final subscription = connection.data.listen((_) {});
    try {
      await _refusedSend(connection);
      await _refusedSend(connection);
      final errors = logged.where((line) => line.contains('udp socket error')).toList();
      expect(errors, hasLength(2), reason: logged.join('\n'));
      expect(errors.last, contains('before it, 1 socket error ('));
    } finally {
      await subscription.cancel();
      await connection.close();
    }
  });

  // A host that stops answering ARP gives EHOSTDOWN and EHOSTUNREACH by
  // turns as the neighbour entry ages: told apart, one outage logs a line
  // at every turn. Any other error is a cause of its own, which the log
  // must name rather than fold into the first.
  test('host down and no route to host are one cause; another error is its own', () {
    final down = udpErrorCause(const SocketException('Send failed', osError: OSError('Host is down', 64)));
    final noRoute = udpErrorCause(const SocketException('Send failed', osError: OSError('No route to host', 65)));
    final denied = udpErrorCause(const SocketException('Send failed', osError: OSError('Permission denied', 13)));
    expect(noRoute, down);
    expect(denied, isNot(down));
    expect(denied, contains('Permission denied'));
  });

  // Anyone who can reach the reply port could otherwise set the heading the
  // operator reads, and keep a dead rotator link looking alive.
  test('a reply from an address the host does not have is dropped', () async {
    final replyPort = await _freePort();
    UdpTransport.debugReplyAddresses = (_, dialled) async => {dialled.address};
    final connection = await transport.connect({'host': '192.0.2.1', 'port': 9, 'replyPort': replyPort}, cancel: CatCancelToken());
    final received = <String>[];
    final subscription = connection.data.listen((chunk) => received.add(ascii.decode(chunk)));
    try {
      final sender = await RawDatagramSocket.bind(InternetAddress.loopbackIPv4, 0);
      sender.send(ascii.encode('AZ:123.0\r'), InternetAddress.loopbackIPv4, replyPort);
      await Future<void>.delayed(const Duration(milliseconds: 200));
      sender.close();
      expect(received, isEmpty);
    } finally {
      await subscription.cancel();
      await connection.close();
    }
  });

  test('a host given as an address answers from that address alone; a name, from any it has', () async {
    expect(await replyAddresses('192.0.2.1', InternetAddress('192.0.2.1')), {'192.0.2.1'});
    final dialled = InternetAddress('192.0.2.1');
    expect(await replyAddresses('localhost', dialled), containsAll(['192.0.2.1', '127.0.0.1']));
  });

  test('a reply port held a moment longer is waited for', () async {
    final holder = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0, reuseAddress: false);
    final replyPort = holder.port;
    Timer(const Duration(milliseconds: 150), holder.close);
    final connection = await transport.connect({'host': '127.0.0.1', 'port': 9, 'replyPort': replyPort}, cancel: CatCancelToken());
    await connection.close();
  });

  // A reply port that stays held is a reason the operator can act on, with
  // the OS's own code kept for the recording — not a network that "cannot
  // find" a host the transport never asked.
  test('a reply port held for good is said to be in use', () async {
    final holder = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0, reuseAddress: false);
    try {
      await expectLater(
        transport.connect({'host': '127.0.0.1', 'port': 9, 'replyPort': holder.port}, cancel: CatCancelToken()),
        throwsA(isA<UdpReplyPortTaken>().having((e) => e.port, 'port', holder.port).having((e) => e.osError, 'osError', isNotNull)),
      );
    } finally {
      holder.close();
    }
  });

  test('a bind the OS refuses for another reason stays the OS\'s own error', () async {
    // Port 1 needs privileges on Linux and Android; on macOS and Windows it
    // binds, which leaves nothing to assert there.
    if (!(Platform.isLinux || Platform.isAndroid)) return;
    await expectLater(transport.connect({'host': '127.0.0.1', 'port': 0, 'replyPort': 1}, cancel: CatCancelToken()), throwsA(isA<SocketException>()));
  });
}
