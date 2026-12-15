// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `host.protocols` for HDXIP, without a network: the grant decides who may
// listen, send and look for peers; a batch arrives as one message; and an
// advertisement lives exactly as long as the listener that asked for it,
// since one left behind would announce a port nobody listens on.

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_extension_host/halo_extension_host.dart' show ExtensionHostException;
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/extensions/protocol_host_calls.dart';
import 'package:ham2k_logger/services/protocols/hdxip_mdns.dart';
import 'package:ham2k_logger/services/protocols/hdxip_protocol.dart';
import 'package:ham2k_logger/services/protocols/hdxip_transport.dart';

const _logger = ExtensionInfo(
  key: 'logger',
  file: 'logger.js',
  source: ExtensionSource.dev,
  core: true,
  name: 'logger',
  protocols: {
    'hdxip': ['listen', 'transmit'],
  },
);

const _listenerOnly = ExtensionInfo(
  key: 'ears',
  file: 'ears.js',
  source: ExtensionSource.dev,
  core: true,
  name: 'ears',
  protocols: {
    'hdxip': ['listen'],
  },
);

class _FakeReceiver implements HdxipReceiver {
  final batches_ = StreamController<HdxipBatch>.broadcast();
  bool closed = false;

  @override
  int get port => 4397;

  @override
  Stream<HdxipBatch> get batches => batches_.stream;

  @override
  Future<void> close() async {
    closed = true;
    await batches_.close();
  }
}

void main() {
  late _FakeReceiver receiver;
  late List<int> advertised;
  late List<int> withdrawn;
  late List<(int, Map<String, Object?>)> events;

  ProtocolHostCalls calls({bool supported = true, List<HdxipPeer> peers = const [], Future<int> Function()? advertiseWith}) {
    receiver = _FakeReceiver();
    advertised = [];
    withdrawn = [];
    events = [];
    return ProtocolHostCalls(
        supported: supported,
        hdxip: HdxipCalls(
          discover: () async => peers,
          sendHttp: (url, header, records, headers) async => HdxipSendResult(expected: records.length, received: records.length),
        ),
        bindHdxip: (port) async => receiver,
        advertise: ({required instance, required port, required txt}) async {
          advertised.add(port);
          return advertiseWith != null ? advertiseWith() : advertised.length;
        },
        stopAdvertising: (id) async => withdrawn.add(id),
      )
      ..allow(const [_logger, _listenerOnly])
      ..attach((socketId, event) => events.add((socketId, event)));
  }

  test('a batch a peer sends reaches the extension as one message, its contacts read', () async {
    final host = calls();
    await host.handle('protocolListen', {'extensionKey': 'logger', 'socketId': 1, 'protocol': 'hdxip', 'port': 4397});
    await pumpEventQueue();
    receiver.batches_.add(
      const HdxipBatch(
        header: HdxipHeader(programId: 'EpicLog', programVersion: '1.0', recordCount: 1),
        records: [
          {'CALL': 'NR0Q', 'QSO_DATE': '20260824', 'TIME_ON': '1432', 'BAND': '20m', 'MODE': 'FT8', 'FREQ': 14.074},
        ],
        sender: '192.168.1.20',
        senderPort: 5000,
        transport: 'udp',
      ),
    );
    await pumpEventQueue();
    final (socketId, event) = events.single;
    expect(socketId, 1);
    expect(event['sender'], '192.168.1.20');
    final message = event['message']! as Map<String, Object?>;
    expect(message['program'], {'id': 'EpicLog', 'version': '1.0'});
    final record = (message['records']! as List).single as Map<String, Object?>;
    expect(record['fields'], containsPair('FREQ', '14.074'));
    expect((record['qso']! as Map)['their'], containsPair('call', 'NR0Q'));
  });

  test('an advertisement goes when its listener closes, not before and not never', () async {
    final host = calls();
    await host.handle('protocolListen', {
      'extensionKey': 'logger',
      'socketId': 1,
      'protocol': 'hdxip',
      'port': 4397,
      'advertise': {'name': 'KI2D-Ham2K', 'call': 'KI2D'},
    });
    await pumpEventQueue();
    expect(advertised, [4397]);
    expect(withdrawn, isEmpty);
    await host.handle('protocolClose', {'extensionKey': 'logger', 'socketId': 1});
    await pumpEventQueue();
    expect(withdrawn, [1]);
    expect(receiver.closed, isTrue);
  });

  test('a receiver whose sockets close under it takes its advertisement down too', () async {
    // Left up, the advertisement would keep announcing a port nobody
    // listens on, and peers would keep sending to it.
    final host = calls();
    await host.handle('protocolListen', {
      'extensionKey': 'logger',
      'socketId': 1,
      'protocol': 'hdxip',
      'port': 4397,
      'advertise': {'name': 'KI2D-Ham2K'},
    });
    await pumpEventQueue();
    await receiver.close();
    await pumpEventQueue();
    expect(withdrawn, [1]);
    expect(events.last.$1, 1);
    expect(events.last.$2, {'type': 'close'});
  });

  test('an advertisement failing after its listener closed tells nobody: the id may be another listener\'s', () async {
    final failing = Completer<int>();
    final host = calls(advertiseWith: () => failing.future);
    await host.handle('protocolListen', {
      'extensionKey': 'logger',
      'socketId': 1,
      'protocol': 'hdxip',
      'port': 4397,
      'advertise': {'name': 'KI2D-Ham2K'},
    });
    await pumpEventQueue();
    await host.handle('protocolClose', {'extensionKey': 'logger', 'socketId': 1});
    await pumpEventQueue();
    events.clear();
    failing.completeError(StateError('5353 refused'));
    await pumpEventQueue();
    expect(events, isEmpty);
  });

  test('a runtime going away takes its HDXIP ports and advertisements with it', () async {
    final host = calls();
    await host.handle('protocolListen', {
      'extensionKey': 'logger',
      'socketId': 1,
      'protocol': 'hdxip',
      'port': 4397,
      'advertise': {'name': 'KI2D-Ham2K'},
    });
    await pumpEventQueue();
    host.closeAll();
    await pumpEventQueue();
    expect(receiver.closed, isTrue);
    expect(withdrawn, [1]);
  });

  test('looking for peers is part of sending: a listener-only extension may not', () async {
    final host = calls(
      peers: const [
        HdxipPeer(name: 'NR0Q-EpicLog', address: '192.168.1.20', port: 5000, transports: ['tcp']),
      ],
    );
    final found = await host.handle('protocolDiscover', {'extensionKey': 'logger', 'protocol': 'hdxip'}) as List;
    expect((found.single as Map)['name'], 'NR0Q-EpicLog');
    await expectLater(
      host.handle('protocolDiscover', {'extensionKey': 'ears', 'protocol': 'hdxip'}),
      throwsA(isA<ExtensionHostException>().having((e) => e.message, 'message', contains('does not declare hdxip transmit'))),
    );
    await expectLater(host.handle('protocolDiscover', {'extensionKey': 'logger', 'protocol': 'n1mm'}), throwsA(isA<ExtensionHostException>()));
  });

  test('on the web, HDXIP reaches a URL and nothing else', () async {
    final host = calls(supported: false);
    final sent = await host.handle('protocolTransmit', {
      'extensionKey': 'logger',
      'protocol': 'hdxip',
      'message': {
        'type': 'records',
        'adif': ['<CALL:4>NR0Q <EOR>'],
      },
      'url': 'http://192.168.1.20/hdxip/submit',
    });
    expect((sent as Map)['received'], 1);
    await expectLater(
      host.handle('protocolTransmit', {
        'extensionKey': 'logger',
        'protocol': 'hdxip',
        'message': {'type': 'records', 'adif': <String>[]},
        'address': '192.168.1.20',
        'port': 5000,
      }),
      throwsA(isA<ExtensionHostException>()),
    );
    await expectLater(
      host.handle('protocolListen', {'extensionKey': 'logger', 'socketId': 1, 'protocol': 'hdxip', 'port': 4397}),
      throwsA(isA<ExtensionHostException>()),
    );
  });
}
