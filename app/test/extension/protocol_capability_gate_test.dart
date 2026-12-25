// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `host.protocols`: an extension hears and sends another program's
// messages only in the protocols and directions its manifest's `protocols`
// grants, only on the local network, and only as messages the app decodes
// and encodes — never bytes. Driven through the REAL kernel with probe
// bundles, as the cluster gate is: the app checks a key, the kernel makes it
// the caller's own, and a heard datagram crosses back to the listener the
// kernel reserved.

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart' show n1mmContactMessageTypes, n1mmFieldMessageTypes, wsjtxCommandTypes;
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/protocols/network_protocols.dart';
import 'package:ham2k_logger/services/protocols/protocol_sockets.dart';
import 'package:ham2k_logger/services/udp_datagram.dart';

import '../support/halo_test_support.dart';

String probe(String key) =>
    '''
  globalThis.__halo.defineExtension({
    key: '$key',
    name: '$key probe',
    version: '0.0.1',
    onActivation({ registerHook, hostCall }) {
      const heard = [];
      registerHook('bench', {
        key: '$key',
        hook: {
          call: async (args) => await hostCall(args.method, args.params ?? {}),
          listen: async (args) => {
            const socketId = globalThis.__halo.registerSocket((event) => { heard.push(event) });
            await hostCall('protocolListen', { socketId, ...args });
            return socketId;
          },
          heard: async () => heard,
        },
      });
    },
  });
''';

({String source, ExtensionInfo info}) bundle(String key, {Map<String, List<String>> protocols = const {}}) => (
  source: probe(key),
  info: ExtensionInfo(key: key, file: '$key.js', source: ExtensionSource.dev, core: true, name: key, hooks: const ['bench'], protocols: protocols),
);

/// The network, as the sockets see it: a datagram arrives on a port, and
/// every socket bound, group joined and datagram sent is recorded.
class FakeNetwork {
  final opened = <int>[];
  final closed = <int>[];
  final joined = <(int, String)>[];
  final sent = <({String text, String address, int port})>[];
  final _ports = <int, StreamController<UdpDatagram>>{};

  /// Groups the network refuses to join, as a host with no multicast route
  /// does.
  final refusedGroups = <String>{};

  late final sockets = ProtocolSockets(
    open: (port, groups, _) {
      opened.add(port);
      late final StreamSubscription<String> joins;
      final controller = StreamController<UdpDatagram>(
        onCancel: () {
          closed.add(port);
          return joins.cancel();
        },
      );
      joins = groups.listen((group) {
        joined.add((port, group));
        if (refusedGroups.contains(group)) controller.addError(MulticastJoinRefused(group, 'no route to $group'));
      });
      _ports[port] = controller;
      return controller.stream;
    },
    send: (data, address, port) async => sent.add((text: utf8.decode(data), address: address, port: port)),
    isSendingPort: (port) => port == sendingPort,
    isOwnAddress: (address) async => address == ownAddress,
  );

  /// The app's own: where it sends from.
  static const ownAddress = '192.168.1.5';
  static const sendingPort = 40000;

  void arrive(int port, String text, {String sender = '192.168.1.20', int senderPort = 50123}) =>
      _ports[port]!.add((data: Uint8List.fromList(utf8.encode(text)), sender: sender, senderPort: senderPort));
}

const contactInfo = '''<?xml version="1.0" encoding="utf-8"?>
<contactinfo><mycall>KI2D</mycall><call>W1AW</call><timestamp>2026-11-20 14:07:00</timestamp><txfreq>1420000</txfreq><mode>USB</mode><ID>abc123</ID></contactinfo>''';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ExtensionService extensions;
  late FakeNetwork network;

  setUp(() async {
    network = FakeNetwork();
    extensions = ExtensionService()..protocolCalls.sockets = network.sockets;
    prepareExtensionServiceForTest(extensions);
    await extensions.setDevBundles({
      'logger': bundle(
        'logger',
        protocols: const {
          'n1mm': ['listen', 'transmit'],
          'wsjtx': ['listen'],
        },
      ),
      'listener': bundle(
        'listener',
        protocols: const {
          'n1mm': ['listen'],
        },
      ),
      'plain': bundle('plain'),
    });
  });

  Future<dynamic> bench(String who, String method, Map<String, dynamic> args) =>
      extensions.host!.invokeHook('bench', key: who, method: method, args: args, timeout: const Duration(seconds: 10));

  Future<dynamic> call(String who, String method, Map<String, dynamic> params) => bench(who, 'call', {'method': method, 'params': params});

  /// What [who]'s listener has been handed, once [count] events have come.
  Future<List<Map<String, dynamic>>> heard(String who, int count) async {
    for (var i = 0; i < 100; i++) {
      final events = ((await bench(who, 'heard', const {})) as List).cast<Map<String, dynamic>>();
      if (events.length >= count) return events;
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    fail('$who heard fewer than $count events');
  }

  Matcher blocked(String what) => throwsA(isA<ExtensionHostException>().having((e) => e.toString(), 'message', contains(what)));

  const n1mmTo = {'address': '255.255.255.255', 'port': 12060};
  const contact = {
    'type': 'contactinfo',
    'qso': {
      'uuid': '0d6c-77aa',
      'our': {'call': 'KI2D'},
      'their': {'call': 'W1AW'},
      'freq': 14200.0,
      'mode': 'USB',
      'startAtMillis': 1795702020000,
    },
  };

  test('an extension that declares no protocols can neither listen nor send', () async {
    await expectLater(bench('plain', 'listen', {'protocol': 'n1mm', 'port': 12060}), blocked('does not declare n1mm listen'));
    await expectLater(call('plain', 'protocolTransmit', {'protocol': 'n1mm', 'message': contact, ...n1mmTo}), blocked('does not declare n1mm transmit'));
    expect(network.opened, isEmpty);
    expect(network.sent, isEmpty);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('listening to a protocol does not grant sending it', () async {
    await expectLater(call('listener', 'protocolTransmit', {'protocol': 'n1mm', 'message': contact, ...n1mmTo}), blocked('does not declare n1mm transmit'));
    await expectLater(
      call('logger', 'protocolTransmit', {
        'protocol': 'wsjtx',
        'message': const {'type': 'haltTx', 'id': 'WSJT-X'},
        'address': '127.0.0.1',
        'port': 50123,
      }),
      blocked('does not declare wsjtx transmit'),
    );
    expect(network.sent, isEmpty);
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The message, not the datagram: an extension that could read bytes could
  // read any protocol on any port it was granted one for.
  test('a datagram heard on the port reaches the listener as the decoded message, and nothing else does', () async {
    await bench('listener', 'listen', {'protocol': 'n1mm', 'port': 12060});
    network.arrive(12060, 'not an N1MM message');
    network.arrive(12060, contactInfo);
    final events = await heard('listener', 1);
    expect(events, hasLength(1));
    final event = events.single;
    expect(event['type'], 'message');
    expect(event['sender'], '192.168.1.20');
    expect(event['senderPort'], 50123, reason: 'WSJT-X takes replies on the port it sent from');
    final message = event['message'] as Map<String, dynamic>;
    expect(message['type'], 'contactinfo');
    expect((message['fields'] as Map)['id'], 'abc123');
    expect(((message['qso'] as Map)['their'] as Map)['call'], 'W1AW');
  }, timeout: const Timeout(Duration(seconds: 60)));

  // A second bind would split WSJT-X's unicast datagram between them.
  test('two extensions on one port share one socket, and both hear', () async {
    await bench('listener', 'listen', {'protocol': 'n1mm', 'port': 12060});
    await bench('logger', 'listen', {'protocol': 'n1mm', 'port': 12060});
    expect(network.opened, [12060]);
    network.arrive(12060, contactInfo);
    expect(await heard('listener', 1), hasLength(1));
    expect(await heard('logger', 1), hasLength(1));
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('closing a listener ends it with a close, and the socket goes with its last listener', () async {
    final socketId = await bench('listener', 'listen', {'protocol': 'n1mm', 'port': 12060});
    await expectLater(call('logger', 'protocolClose', {'socketId': socketId}), blocked('is not open'));
    await call('listener', 'protocolClose', {'socketId': socketId});
    expect((await heard('listener', 1)).single['type'], 'close');
    await pumpEventQueue();
    expect(network.closed, [12060]);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a runtime restart drops every listener and its socket', () async {
    await bench('listener', 'listen', {'protocol': 'n1mm', 'port': 12060});
    extensions.protocolCalls.allow(const []);
    await pumpEventQueue();
    expect(network.closed, [12060]);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a granted transmit writes the protocol on the local network, and never past it', () async {
    await call('logger', 'protocolTransmit', {'protocol': 'n1mm', 'message': contact, ...n1mmTo});
    final sent = network.sent.single;
    expect((sent.address, sent.port), ('255.255.255.255', 12060));
    expect(sent.text, contains('<contactinfo>'));
    expect(sent.text, contains('<call>W1AW</call>'));
    expect(sent.text, contains('<ID>0d6c77aa</ID>'));
    await expectLater(
      call('logger', 'protocolTransmit', {'protocol': 'n1mm', 'message': contact, 'address': '8.8.8.8', 'port': 12060}),
      blocked('address must be on the local network'),
    );
    await expectLater(
      call('logger', 'protocolTransmit', {
        'protocol': 'n1mm',
        'message': const {'type': 'radioinfo'},
        ...n1mmTo,
      }),
      blocked('n1mm transmits contactinfo, contactreplace, contactdelete'),
    );
    expect(network.sent, hasLength(1));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The other way to the station's equipment: a visitor who may only look would otherwise turn the
  // antenna, or tune the radio, from an extension's button.
  test('in a kiosk to look at, a transmit commands no other program, and still tells one of a contact', () async {
    final services = (await makeHaLoServices()).services;
    final operation = await services.operations.create(stationCall: 'KI2D');
    Future<dynamic> tune() => call('logger', 'protocolTransmit', {
      'protocol': 'n1mm',
      'message': const {'type': 'radio_setfrequency', 'frequency': 14050.0},
      ...n1mmTo,
    });
    await services.kiosk.start(pin: '2468', operationUuid: operation.uuid, canLog: true);
    await tune();
    expect(network.sent, hasLength(1));
    await services.kiosk.end();
    await services.kiosk.start(pin: '2468', operationUuid: operation.uuid, canLog: false);
    await expectLater(tune(), blocked('only to look at'));
    await call('logger', 'protocolTransmit', {'protocol': 'n1mm', 'message': contact, ...n1mmTo});
    expect(network.sent, hasLength(2));
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('which messages command the program they go to', () {
    bool commands(String protocol, Map<String, Object?> message) => networkProtocols[protocol]!.commands(message);
    expect(commands('pstrotator', {'type': 'command', 'azimuth': 90}), isTrue);
    expect(commands('pstrotator', {'type': 'command', 'stop': true, 'elevation': 10}), isTrue, reason: 'a turn, whatever else it carries');
    expect(commands('pstrotator', {'type': 'command', 'stop': true}), isFalse);
    expect(
      commands('pstrotator', {
        'type': 'command',
        'query': ['azimuth'],
      }),
      isFalse,
    );
    expect(commands('pstrotator', {'type': 'position', 'azimuth': 90}), isFalse);
    expect(
      {
        for (final type in wsjtxCommandTypes)
          if (!commands('wsjtx', {'type': type, 'id': 'WSJT-X'})) type,
      },
      {'haltTx', 'replay', 'highlightCallsign'},
    );
    expect(
      {
        for (final type in {...n1mmContactMessageTypes, ...n1mmFieldMessageTypes})
          if (commands('n1mm', {'type': type})) type,
      },
      {'radio_setfrequency'},
    );
    expect(commands('hdxip', {'type': 'records', 'adif': ''}), isFalse);
  });

  test('a listener joins only a multicast or local group', () async {
    await expectLater(bench('logger', 'listen', {'protocol': 'wsjtx', 'port': 2237, 'group': '8.8.8.8'}), blocked('group must be'));
    await bench('logger', 'listen', {'protocol': 'wsjtx', 'port': 2237, 'group': '239.255.0.1'});
    expect(network.opened, [2237]);
    expect(network.joined, [(2237, '239.255.0.1')]);
  }, timeout: const Timeout(Duration(seconds: 60)));

  // Without this, a contact an extension broadcasts to N1MM's port reaches
  // the app's own N1MM listener as one this device logged, which adds it to
  // the log a second time.
  test('a datagram the app sent itself is not heard back', () async {
    final heard = <String>[];
    final app = network.sockets.datagrams(port: 12060).listen((datagram) => heard.add('${datagram.sender}:${datagram.senderPort}'));
    addTearDown(app.cancel);
    network
      ..arrive(12060, contactInfo, sender: FakeNetwork.ownAddress, senderPort: FakeNetwork.sendingPort)
      ..arrive(12060, contactInfo, sender: FakeNetwork.ownAddress)
      ..arrive(12060, contactInfo, senderPort: FakeNetwork.sendingPort);
    await pumpEventQueue();
    expect(heard, ['${FakeNetwork.ownAddress}:50123', '192.168.1.20:${FakeNetwork.sendingPort}']);
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The app's WSJT-X listener shares the port: an extension's group that
  // cannot be joined would otherwise show on it as a failure of its own,
  // and be reported as one.
  test('a group that cannot be joined is reported to its listeners alone, and tried again for the next', () async {
    network.refusedGroups.add('239.255.0.2');
    final appErrors = <Object>[];
    final app = network.sockets.datagrams(port: 2237, group: '127.0.0.1').listen((_) {}, onError: appErrors.add);
    addTearDown(app.cancel);
    final asked = <Object>[];
    final first = network.sockets.datagrams(port: 2237, group: '239.255.0.2').listen((_) {}, onError: asked.add);
    addTearDown(first.cancel);
    await pumpEventQueue();
    expect(appErrors, isEmpty);
    expect(asked, ['no route to 239.255.0.2'], reason: 'the cause itself, as the socket gave it');

    final again = network.sockets.datagrams(port: 2237, group: '239.255.0.2').listen((_) {}, onError: (_) {});
    addTearDown(again.cancel);
    await pumpEventQueue();
    expect(network.joined.where((joined) => joined.$2 == '239.255.0.2'), hasLength(2));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The app listens for WSJT-X at the address its settings name, 127.0.0.1
  // unless the operator changed it; an extension naming another group, or
  // none, must not bind a second socket beside it, or WSJT-X's unicast
  // datagram reaches only one of the two.
  test('listeners naming different groups on one port share its socket, which joins each', () async {
    final app = network.sockets.datagrams(port: 2237, group: '127.0.0.1').listen((_) {});
    addTearDown(app.cancel);
    await bench('logger', 'listen', {'protocol': 'wsjtx', 'port': 2237});
    await bench('logger', 'listen', {'protocol': 'wsjtx', 'port': 2237, 'group': '239.255.0.1'});
    await pumpEventQueue();
    expect(network.opened, [2237]);
    expect(network.joined, [(2237, '127.0.0.1'), (2237, '239.255.0.1')]);
  }, timeout: const Timeout(Duration(seconds: 60)));
}
