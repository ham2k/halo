// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:async';
import 'dart:io';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/udp_datagram.dart';
import 'package:ham2k_logger/services/udp_multicast_io.dart';

const _group = '239.239.77.7';
const _otherGroup = '239.239.77.8';
const _loopback = '127.0.0.1';
const _wifi = '192.0.2.1';
const _newWifi = '198.51.100.1';
const _ethernet = '203.0.113.1';
const _poll = Duration(seconds: 10);

class _Address extends Fake implements InterfaceAddress {
  @override
  final String address;
  @override
  InternetAddressType get type => InternetAddressType.IPv4;

  _Address(this.address);
}

class _Interface implements NetworkInterface {
  @override
  final int index;
  @override
  final String name;
  @override
  final List<InterfaceAddress> addresses;

  _Interface(this.index, String address) : name = 'test$index', addresses = [_Address(address)];
}

typedef _Membership = (String group, String? interfaceAddress);

class _Socket extends Fake implements RawDatagramSocket {
  final _events = StreamController<RawSocketEvent>();
  final joins = <_Membership>[];
  final leaves = <_Membership>[];
  final refusals = <_Membership>{};
  final _memberships = <_Membership, int?>{};
  var refusalReason = 'join refused';
  String? defaultAddress;
  var defaultRouteAvailable = true;

  bool get closed => _events.isClosed;
  Set<_Membership> get memberships => _memberships.keys.toSet();

  @override
  bool broadcastEnabled = false;

  @override
  StreamSubscription<RawSocketEvent> listen(void Function(RawSocketEvent)? onData, {Function? onError, void Function()? onDone, bool? cancelOnError}) =>
      _events.stream.listen(onData, onError: onError, onDone: onDone, cancelOnError: cancelOnError);

  @override
  void joinMulticast(InternetAddress group, [NetworkInterface? interface]) {
    final address = interface?.addresses.first.address;
    joins.add((group.address, address));
    final membership = (group.address, address ?? defaultAddress);
    if (refusals.contains((group.address, address))) throw OSError(refusalReason);
    if (_memberships.containsKey(membership)) throw const OSError('address in use', 48);
    _memberships[membership] = interface?.index;
  }

  @override
  void leaveMulticast(InternetAddress group, [NetworkInterface? interface]) {
    final address = interface?.addresses.first.address;
    leaves.add((group.address, address));
    // A bare leave can remove any membership for this group. Pick the
    // newest so that leaving a fallback after an explicit join catches
    // code that accidentally drops the new explicit membership.
    if (address == null && !defaultRouteAvailable) throw const OSError('no route for default membership', 19);
    final membership = address == null ? _memberships.keys.where((member) => member.$1 == group.address).lastOrNull : (group.address, address);
    if (!_memberships.containsKey(membership)) throw const OSError('no membership to leave');
    _memberships.remove(membership);
  }

  @override
  void setRawOption(RawSocketOption option) {
    expect(option.level, RawSocketOption.levelIPv4);
    expect(option.option, 81, reason: 'Darwin MCAST_LEAVE_GROUP');
    expect(option.value, hasLength(132), reason: 'Darwin group_req size');
    expect(option.value.sublist(4, 8), [16, 2, 0, 0], reason: 'IPv4 sockaddr length, family and port');
    final index = ByteData.sublistView(option.value).getUint32(0, Endian.host);
    final group = InternetAddress.fromRawAddress(option.value.sublist(8, 12)).address;
    final membership = _memberships.entries.where((entry) => entry.key.$1 == group && entry.value == index).firstOrNull?.key;
    expect(membership, isNotNull, reason: 'group $group has no membership on interface $index');
    leaves.add(membership!);
    _memberships.remove(membership);
  }

  @override
  void close() => unawaited(_events.close());
}

class _Listener {
  final socket = _Socket();
  final groups = StreamController<String>();
  final errors = <Object>[];
  late final StreamSubscription<UdpDatagram> subscription;

  _Listener(Future<List<NetworkInterface>> Function() listInterfaces) {
    subscription = udpMulticastDatagrams(
      port: 2237,
      groups: groups.stream,
      listInterfaces: listInterfaces,
      bindSocket: (_) async => socket,
    ).listen((_) {}, onError: errors.add);
  }

  void close() {
    unawaited(subscription.cancel());
    unawaited(groups.close());
  }
}

void main() {
  // A refused Wi-Fi join can recover with the same address. A healthy
  // loopback membership carries traffic while Wi-Fi is being retried.
  test('retries a refused interface on the next poll with the same network listing', () {
    fakeAsync((async) {
      final listener = _Listener(() async => [_Interface(2, _wifi), _Interface(1, _loopback)]);
      final socket = listener.socket;
      socket.refusals.add((_group, _wifi));
      listener.groups.add(_group);
      async.flushMicrotasks();
      expect(socket.memberships, {(_group, _loopback)});
      expect(listener.errors, isEmpty);

      socket.joins.clear();
      socket.refusals.clear();
      async.elapse(_poll);
      expect(socket.joins, [(_group, _wifi)]);
      expect(socket.leaves, isEmpty);
      expect(socket.memberships, {(_group, _loopback), (_group, _wifi)});
      listener.close();
    });
  });

  // A transient listing failure says nothing about working memberships.
  // A new Wi-Fi address on the same interface does require a fresh join.
  test('keeps healthy memberships when the network listing fails or another interface changes', () {
    fakeAsync((async) {
      var failListing = false;
      var wifi = _wifi;
      final listener = _Listener(() async {
        if (failListing) throw const SocketException('network listing unavailable');
        return [_Interface(1, _loopback), _Interface(2, wifi), if (wifi == _wifi) _Interface(3, _ethernet)];
      });
      final socket = listener.socket;
      listener.groups.add(_group);
      async.flushMicrotasks();
      expect(socket.memberships, {(_group, _loopback), (_group, _wifi), (_group, _ethernet)});

      socket.joins.clear();
      failListing = true;
      async.elapse(_poll);
      expect(socket.joins, isEmpty);
      expect(socket.leaves, isEmpty);
      expect(listener.errors, isEmpty);

      failListing = false;
      wifi = _newWifi;
      async.elapse(_poll);
      expect(socket.leaves, unorderedEquals([(_group, _wifi), (_group, _ethernet)]));
      expect(socket.joins, [(_group, _newWifi)]);
      expect(socket.memberships, {(_group, _loopback), (_group, _newWifi)});
      listener.close();
    });
  });

  // A second listener can ask again after a total refusal, but that must
  // still leave exactly one group for the next poll to retry.
  test('repeated requests retry a refused group without multiplying poll attempts', () {
    fakeAsync((async) {
      final listener = _Listener(() async => [_Interface(1, _loopback)]);
      final socket = listener.socket;
      socket.refusals.addAll([(_group, _loopback), (_group, null)]);
      listener.groups
        ..add(_group)
        ..add(_otherGroup);
      async.flushMicrotasks();
      expect(listener.errors, [isA<MulticastJoinRefused>().having((e) => e.group, 'group', _group)]);
      expect(socket.memberships, {(_otherGroup, _loopback)});

      socket.joins.clear();
      listener.groups.add(_group);
      async.flushMicrotasks();
      expect(listener.errors, hasLength(2));
      expect(socket.joins, [(_group, _loopback), (_group, null)]);

      socket.joins.clear();
      async.elapse(_poll);
      expect(socket.joins, [(_group, _loopback), (_group, null)]);
      expect(listener.errors, hasLength(2), reason: 'a poll must not repeat the same operator error');

      socket.joins.clear();
      socket.refusals.clear();
      async.elapse(_poll);
      expect(socket.joins, [(_group, _loopback)]);
      expect(socket.memberships, {(_group, _loopback), (_otherGroup, _loopback)});
      expect(socket.leaves, isEmpty);

      socket.joins.clear();
      listener.groups.add(_group);
      async.flushMicrotasks();
      expect(socket.joins, isEmpty, reason: 'a repeated request for a healthy group does not join it again');
      listener.close();
    });
  });

  // A VPN tunnel, or a Linux `lo` without multicast, refuses every join for
  // as long as it is listed: a console line on every poll would bury
  // everything else printed there. Printing only the first, though, would
  // hide a refusal whose reason changed, or one from a network that left
  // and came back — the line someone diagnosing silence needs.
  test('prints a refusing interface once per reason, and again after it returns', () {
    final printed = <String>[];
    final original = debugPrint;
    debugPrint = (message, {wrapWidth}) => printed.add(message ?? '');
    addTearDown(() => debugPrint = original);
    List<String> refusals() => [
      for (final line in printed)
        if (line.contains('refused')) line,
    ];
    fakeAsync((async) {
      var wifiListed = true;
      final listener = _Listener(() async => [_Interface(1, _loopback), if (wifiListed) _Interface(2, _wifi)]);
      final socket = listener.socket;
      socket.refusals.add((_group, _wifi));
      listener.groups.add(_group);
      async.flushMicrotasks();
      async.elapse(_poll * 3);
      expect(socket.joins.where((join) => join == (_group, _wifi)), hasLength(4), reason: 'still retried on every poll');
      expect(refusals(), hasLength(1));

      socket.refusalReason = 'no buffer space';
      async.elapse(_poll);
      expect(refusals(), hasLength(2), reason: 'a new reason for the same interface is printed');
      expect(refusals().last, contains('no buffer space'));

      wifiListed = false;
      async.elapse(_poll);
      wifiListed = true;
      async.elapse(_poll);
      expect(refusals(), hasLength(3), reason: 'a network that came back refusing is printed again');
      listener.close();
    });
  });

  // While the group is on the fallback, every poll probes the interfaces.
  // The probe on the fallback's own interface is refused by the app's own
  // membership, so printing it would name the one interface that works as
  // refused.
  test('prints nothing for the probes made while on the fallback', () {
    final printed = <String>[];
    final original = debugPrint;
    debugPrint = (message, {wrapWidth}) => printed.add(message ?? '');
    addTearDown(() => debugPrint = original);
    fakeAsync((async) {
      final listener = _Listener(() async => [_Interface(2, _wifi), _Interface(1, _loopback)]);
      final socket = listener.socket..defaultAddress = _wifi;
      socket.refusals.addAll([(_group, _wifi), (_group, _loopback)]);
      listener.groups.add(_group);
      async.flushMicrotasks();
      expect(socket.memberships, {(_group, _wifi)}, reason: 'on the fallback, by way of Wi-Fi');
      final printedAtFallback = printed.length;

      socket.refusals.remove((_group, _wifi));
      async.elapse(_poll * 2);
      expect(socket.joins.where((join) => join == (_group, _wifi)), hasLength(3), reason: 'Wi-Fi was probed on each poll');
      expect(printed.skip(printedAtFallback), isEmpty);
      listener.close();
    });
  });

  test('keeps the default membership while explicit joins are refused', () {
    fakeAsync((async) {
      final listener = _Listener(() async => [_Interface(2, _wifi)]);
      final socket = listener.socket;
      socket.refusals.add((_group, _wifi));
      listener.groups.add(_group);
      async.flushMicrotasks();
      expect(listener.errors, isEmpty);
      expect(socket.memberships, {(_group, null)});

      async.elapse(_poll);
      expect(socket.memberships, {(_group, null)});
      expect(socket.leaves, isEmpty);

      socket.refusals.clear();
      async.elapse(_poll);
      expect(socket.leaves, contains((_group, null)));
      expect(socket.memberships, {(_group, _wifi)});
      listener.close();
    });
  });

  // The fallback and an enumerated interface may be the same kernel
  // membership. An interface that starts accepting joins provides a
  // chance to replace the fallback with explicitly tracked memberships.
  test('tracks explicit memberships when the fallback overlaps an enumerated interface', () {
    fakeAsync((async) {
      final listener = _Listener(() async => [_Interface(2, _wifi), _Interface(1, _loopback)]);
      final socket = listener.socket..defaultAddress = _wifi;
      socket.refusals.addAll([(_group, _wifi), (_group, _loopback)]);
      listener.groups.add(_group);
      async.flushMicrotasks();
      expect(socket.joins, [(_group, _wifi), (_group, _loopback), (_group, null)]);
      expect(socket.memberships, {(_group, _wifi)});

      socket.refusals.clear();
      async.elapse(_poll);
      expect(socket.memberships, {(_group, _wifi), (_group, _loopback)});
      expect(listener.errors, isEmpty);

      socket.joins.clear();
      socket.leaves.clear();
      async.elapse(_poll);
      expect(socket.joins, isEmpty, reason: 'both explicit memberships are now tracked as healthy');
      expect(socket.leaves, isEmpty);
      listener.close();
    });
  });

  test('tries the default membership when interfaces cannot be listed at startup', () {
    fakeAsync((async) {
      final listener = _Listener(() async => throw const SocketException('network listing unavailable'));
      listener.groups.add(_group);
      async.flushMicrotasks();
      expect(listener.errors, isEmpty);
      expect(listener.socket.memberships, {(_group, null)});
      listener.close();
    });
  });

  // Linux may retain a default membership while a route is missing, but
  // refuse to drop it. A later join can then look like a duplicate.
  test('finishes refreshing the default membership after the route recovers', () {
    fakeAsync((async) {
      var networks = <NetworkInterface>[];
      final listener = _Listener(() async => networks);
      final socket = listener.socket..defaultAddress = _wifi;
      listener.groups.add(_group);
      async.flushMicrotasks();

      socket.defaultRouteAvailable = false;
      networks = [_Interface(2, _wifi)];
      async.elapse(_poll);
      expect(socket.memberships, {(_group, _wifi)});

      socket.defaultRouteAvailable = true;
      async.elapse(_poll);
      expect(socket.leaves, [(_group, null), (_group, null)]);
      expect(socket.joins, [(_group, null), (_group, _wifi)]);
      expect(listener.errors, isEmpty);
      listener.close();
    });
  });

  // A slow listing can outlive the socket. The next timer tick must not
  // start a second scan or let the pending scan touch the closed socket.
  test('cancels polling while a network listing is in flight', () {
    fakeAsync((async) {
      final listing = Completer<List<NetworkInterface>>();
      var scans = 0;
      final listener = _Listener(() async {
        if (scans++ == 0) return [_Interface(1, _loopback)];
        return listing.future;
      });
      final socket = listener.socket;
      listener.groups.add(_group);
      async.flushMicrotasks();
      async.elapse(_poll * 2);
      expect(scans, 2);
      expect(socket.memberships, {(_group, _loopback)});

      listener.close();
      listing.complete([_Interface(2, _wifi)]);
      async.elapse(_poll);
      expect(socket.closed, isTrue);
      expect(scans, 2);
      expect(socket.joins, [(_group, _loopback)]);
      expect(socket.leaves, isEmpty);
    });
  });
}
