// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The WSJT-X listener's multicast socket, against real loop-back sends.
//
// Imports the io implementation directly: the conditional export resolves
// to the web stub under the analyzer.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/udp_datagram.dart';
import 'package:ham2k_logger/services/udp_multicast_io.dart';

/// Not WSJT-X's own group: a real WSJT-X on this machine must not feed any
/// assertion here.
final _group = InternetAddress('239.239.77.7');
final _otherGroup = InternetAddress('239.239.77.8');

/// A port with nothing on it, as far as a moment ago could tell.
Future<int> _freePort() async {
  final probe = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0, reuseAddress: false);
  final port = probe.port;
  probe.close();
  // The IO service releases a closed socket's port after `close` returns.
  await Future<void>.delayed(const Duration(milliseconds: 50));
  return port;
}

/// The loop-back interface, or null where it refuses a multicast join — a
/// Linux `lo` without the MULTICAST flag. The behaviour under test cannot
/// be exercised there, so the tests skip rather than fail.
Future<NetworkInterface?> _multicastLoopback() async {
  final interfaces = await NetworkInterface.list(includeLoopback: true, type: InternetAddressType.IPv4);
  final loopback = interfaces.where((i) => i.addresses.any((a) => a.isLoopback)).firstOrNull;
  if (loopback == null) return null;
  final probe = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
  try {
    probe.joinMulticast(_group, loopback);
    return loopback;
  } on Object {
    return null;
  } finally {
    probe.close();
  }
}

/// Whether a bare `joinMulticast(group)` — the kernel's default-interface
/// membership — can be made here. The kernel picks that interface by a route
/// for the group, and a machine with no default route (Wi-Fi off, no cable)
/// has none; the fallback under test cannot be exercised there.
Future<bool> _defaultRouteJoins() async {
  final probe = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
  try {
    probe.joinMulticast(_group);
    return true;
  } on Object {
    return false;
  } finally {
    probe.close();
  }
}

/// Sends to [_group] on the loop-back interface until [heard] reports a
/// receipt, bounded. A listener that binds and joins asynchronously gives
/// no signal for when it is ready, so the send is repeated rather than
/// timed.
Future<void> _sendOnLoopbackUntil(int port, bool Function() heard) async {
  final sender = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
  try {
    // The only way Dart picks the outgoing multicast interface:
    // `RawDatagramSocket.multicastInterface` is unimplemented.
    sender.setRawOption(RawSocketOption(RawSocketOption.levelIPv4, RawSocketOption.IPv4MulticastInterface, InternetAddress.loopbackIPv4.rawAddress));
    for (var attempt = 0; attempt < 100 && !heard(); attempt++) {
      sender.send('ping $attempt'.codeUnits, _group, port);
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
  } finally {
    sender.close();
  }
}

/// An interface no join can succeed on: an index no system has, and no
/// IPv4 address (macOS joins IPv4 groups by interface address and refuses an
/// interface without one; every other platform joins by index). A stand-in
/// address cannot fill that role: `dart:io` casts it to its own private
/// address class.
class _RefusingInterface implements NetworkInterface {
  @override
  final addresses = const <InterfaceAddress>[];
  @override
  final index = 999999;
  @override
  final name = 'nowhere0';
}

void main() {
  // The trap: multicast membership is per interface, and a bare
  // `joinMulticast(group)` joins on the kernel's default-route interface
  // only. WSJT-X's "Outgoing interfaces" list ticks the loop-back interface
  // by default, and a socket joined on the LAN interface alone hears nothing
  // of what it puts there — while looking healthy, since its join succeeded.
  // A send pinned to lo0 is also the one multicast path macOS's
  // Local Network privacy never gates, which is what lets flutter_tester
  // run this for real.
  test('hears a multicast datagram sent on the loop-back interface', () async {
    if (await _multicastLoopback() == null) {
      markTestSkipped('the loop-back interface refuses multicast here');
      return;
    }
    final port = await _freePort();
    final received = <String>[];
    Object? listenError;
    final subscription = udpMulticastDatagrams(
      port: port,
      groups: Stream.value(_group.address),
    ).listen((datagram) => received.add(String.fromCharCodes(datagram.data)), onError: (Object e) => listenError = e);
    addTearDown(subscription.cancel);

    await _sendOnLoopbackUntil(port, () => received.isNotEmpty || listenError != null);
    expect(listenError, isNull);
    expect(received, isNotEmpty, reason: 'a multicast datagram sent on lo0 was never heard');
  });

  // Memberships are made on the networks there are at the join: a Mac that
  // moves to another Wi-Fi, or gets a cable or a VPN, after the listener
  // started hears nothing sent to the group on it, while the listener looks
  // healthy. Here the loop-back interface is the network that appears: were
  // the listing read only once, it would never be joined.
  test('joins the group again on a network that appears after the join', () async {
    final loopback = await _multicastLoopback();
    if (loopback == null) {
      markTestSkipped('the loop-back interface refuses multicast here');
      return;
    }
    final port = await _freePort();
    var listings = 0;
    final received = <String>[];
    final subscription = udpMulticastDatagrams(
      port: port,
      groups: Stream.value(_group.address),
      networkCheck: const Duration(milliseconds: 20),
      listInterfaces: () async => listings++ == 0 ? [_RefusingInterface()] : [_RefusingInterface(), loopback],
      // With no route for the group, the first join is refused: what the
      // later network fixes, so not what this test is about.
    ).listen((datagram) => received.add(String.fromCharCodes(datagram.data)), onError: (_) {});
    addTearDown(subscription.cancel);

    await _sendOnLoopbackUntil(port, () => received.isNotEmpty);
    expect(listings, greaterThan(1), reason: 'the networks were never listed again');
    expect(received, isNotEmpty, reason: 'a network that appeared after the join was never joined');
  });

  // A VPN tunnel or a multicast-less interface in the list must cost
  // nothing but a console line — were its refusal to abort the joins, the
  // loop-back membership behind it would never be made and the first test's
  // failure would be back, only on machines with one more interface.
  test('an interface that refuses the join does not block the others', () async {
    final loopback = await _multicastLoopback();
    if (loopback == null) {
      markTestSkipped('the loop-back interface refuses multicast here');
      return;
    }
    final probe = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
    addTearDown(probe.close);
    // The fake must really refuse, or this test proves nothing.
    expect(() => probe.joinMulticast(_group, _RefusingInterface()), throwsA(anything));

    final port = await _freePort();
    final received = <String>[];
    Object? listenError;
    final subscription = udpMulticastDatagrams(
      port: port,
      groups: Stream.value(_group.address),
      listInterfaces: () async => [_RefusingInterface(), loopback],
    ).listen((datagram) => received.add(String.fromCharCodes(datagram.data)), onError: (Object e) => listenError = e);
    addTearDown(subscription.cancel);

    await _sendOnLoopbackUntil(port, () => received.isNotEmpty || listenError != null);
    expect(listenError, isNull);
    expect(received, isNotEmpty, reason: 'the loop-back join after a refused one was never made');
  });

  // Nothing joinable in the list — or no list at all — means the bare
  // `joinMulticast(group)`, the default-interface membership, not an error:
  // a device whose interface table cannot be read, or refuses every join,
  // still gets the listener that membership gives, not none. A second join
  // of the same group on the same socket is refused, which is what proves
  // the bare one was made — on the real kernel, not on a fake's idea of it.
  test('falls back to the default-interface join when every interface refuses', () async {
    if (!await _defaultRouteJoins()) {
      markTestSkipped('no route for a multicast group here');
      return;
    }
    final listings = <String, Future<List<NetworkInterface>> Function()>{
      'a refusing interface': () async => [_RefusingInterface()],
      'no interfaces': () async => [],
      'a listing that fails': () async => throw const SocketException('cannot list interfaces'),
    };
    for (final MapEntry(key: listing, value: listInterfaces) in listings.entries) {
      RawDatagramSocket? socket;
      var listed = false;
      var ended = false;
      final errors = <Object>[];
      final subscription = udpMulticastDatagrams(
        port: await _freePort(),
        groups: Stream.value(_group.address),
        listInterfaces: () {
          listed = true;
          return listInterfaces();
        },
        bindSocket: (port) async => socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, port),
      ).listen((_) {}, onError: errors.add, onDone: () => ended = true);
      addTearDown(subscription.cancel);
      for (var wait = 0; wait < 100 && !listed; wait++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      // The joins follow the listing within the same event-loop turn.
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(errors, isEmpty, reason: 'with $listing');
      expect(ended, isFalse, reason: 'the listener ended with $listing');
      // A missing or closed socket refuses the join below too, and would
      // pass it vacuously: another group's join proves this one still works.
      expect(socket, isNotNull, reason: 'with $listing');
      expect(() => socket!.joinMulticast(_otherGroup), returnsNormally, reason: 'the listener\'s socket is not usable with $listing');
      expect(() => socket!.joinMulticast(_group), throwsA(anything), reason: 'no default-interface membership with $listing');
    }
  });

  // On macOS every unicast datagram to a shared port goes to the socket
  // bound first: a second copy of the app, started while another listens
  // to N1MM, binds without complaint and hears none of its contacts. A
  // multicast datagram reaches every member, so a listener on a group
  // still shares the port with GridTracker and the like.
  test('a unicast listener refuses a port another program shares, and a multicast one shares it', () async {
    final port = await _freePort();
    RawDatagramSocket other;
    try {
      other = await RawDatagramSocket.bind(InternetAddress.anyIPv4, port, reuseAddress: true, reusePort: true);
    } on Object {
      other = await RawDatagramSocket.bind(InternetAddress.anyIPv4, port, reuseAddress: true);
    }
    addTearDown(other.close);

    final errors = <Object>[];
    var ended = false;
    udpMulticastDatagrams(port: port, groups: const Stream.empty(), unicast: true).listen((_) {}, onError: errors.add, onDone: () => ended = true);
    for (var wait = 0; wait < 100 && !ended; wait++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    expect(errors, [isA<PortShared>().having((e) => e.port, 'port', port)]);
    expect(ended, isTrue, reason: 'a refused port ends the stream');

    final received = <String>[];
    final shared = udpMulticastDatagrams(
      port: port,
      groups: const Stream.empty(),
    ).listen((d) => received.add(String.fromCharCodes(d.data)), onError: errors.add);
    addTearDown(shared.cancel);
    // The other socket was bound first and takes the unicast datagrams, so
    // the check is that this one bound at all: no error, and not ended.
    await Future<void>.delayed(const Duration(milliseconds: 200));
    expect(errors, hasLength(1), reason: 'a listener that shares the port is not refused it');
  });

  // An extension runtime that restarts while its listeners are still
  // opening cancels each mid-bind and opens it again at once: the cancelled
  // one binds and closes a moment later, and a check that answers on its
  // first try finds the app's own socket there and reports the port in use
  // by another app.
  test('a unicast listener opened again while its cancelled one is still binding is not refused', () async {
    final port = await _freePort();
    for (var round = 0; round < 10; round++) {
      final errors = <Object>[];
      await udpMulticastDatagrams(port: port, groups: const Stream.empty(), unicast: true).listen((_) {}, onError: errors.add).cancel();
      final again = udpMulticastDatagrams(port: port, groups: const Stream.empty(), unicast: true).listen((_) {}, onError: errors.add);
      await Future<void>.delayed(const Duration(milliseconds: 700));
      await again.cancel();
      expect(errors, isEmpty, reason: 'round $round');
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
  });
}
