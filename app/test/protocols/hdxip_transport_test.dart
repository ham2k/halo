// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// HDXIP's exchanges over real loopback sockets: a batch sent arrives whole,
// in order, once, whichever transport carried it, and the sender learns
// what the peer took. The UDP exchange is the one with retries, so it is
// tested against a peer that loses datagrams.
//
// The receiver holds one number for both transports, and the system picks
// it for UDP alone: a pick TCP already holds must cost another pick, not a
// failed bind, and a number the caller named must not be swapped for one
// it didn't ask for.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/services/protocols/hdxip_transport.dart';
import 'package:ham2k_logger/services/protocols/hdxip_transport_io.dart' as io;

const _header = HdxipHeader(programId: 'Test', programVersion: '1', recordCount: 3);
final _records = [
  for (final call in ['NR0Q', 'KI2D', 'N0TTL']) {'CALL': call, 'QSO_DATE': '20260824', 'TIME_ON': '1432', 'BAND': '20m', 'MODE': 'FT8', 'FREQ': 14.074},
];

void main() {
  late HdxipReceiver receiver;
  setUp(() async => receiver = await bindHdxipReceiver(0));
  tearDown(() => receiver.close());

  for (final transport in ['udp', 'tcp']) {
    test('a batch sent over $transport arrives whole and in order, and the sender hears it was all taken', () async {
      final arrived = receiver.batches.first;
      final send = transport == 'udp' ? sendHdxipUdp : sendHdxipTcp;
      final result = await send('127.0.0.1', receiver.port, _header, _records);
      final batch = await arrived.timeout(const Duration(seconds: 5));
      expect(batch.transport, transport);
      expect(batch.header.programId, 'Test');
      expect([for (final record in batch.records) record['CALL']], ['NR0Q', 'KI2D', 'N0TTL']);
      // The receiver reads the records, not the exchange: no SEQ rides along.
      expect(batch.records.first.containsKey('SEQ'), isFalse);
      expect((result.expected, result.received, result.confirmed), (3, 3, true));
      expect(result.missing, isEmpty);
    });
  }

  test('a UDP header sent again is the same batch, not a second one', () async {
    // The sender repeats a header whose acknowledgement it lost; a receiver
    // that took each as a new batch would hand over the first one empty.
    final peer = await RawDatagramSocket.bind(InternetAddress.loopbackIPv4, 0);
    final batches = <HdxipBatch>[];
    final sub = receiver.batches.listen(batches.add);
    void send(Map<String, Object?> message) => peer.send(utf8.encode(jsonEncode(message)), InternetAddress.loopbackIPv4, receiver.port);
    send(const HdxipHeader(programId: 'Test', programVersion: '1', recordCount: 1).toJson());
    send(const HdxipHeader(programId: 'Test', programVersion: '1', recordCount: 1).toJson());
    send({..._records.first, 'SEQ': 1});
    await Future<void>.delayed(const Duration(milliseconds: 300));
    await sub.cancel();
    peer.close();
    expect(batches, hasLength(1));
    expect(batches.single.records.single['CALL'], 'NR0Q');
  });

  test('a UDP record the peer never acknowledged is sent again, and arrives once', () async {
    // A stand-in peer that loses the first copy of record 2, as Wi-Fi does.
    final peer = await RawDatagramSocket.bind(InternetAddress.loopbackIPv4, 0);
    final copiesOf2 = <int>[];
    final taken = <int, Map<String, Object?>>{};
    peer.listen((event) {
      if (event != RawSocketEvent.read) return;
      final datagram = peer.receive();
      if (datagram == null) return;
      void reply(Map<String, Object?> message) => peer.send(utf8.encode(jsonEncode(message)), datagram.address, datagram.port);
      switch (HdxipDatagram.parse(datagram.data)) {
        case HdxipHeaderDatagram():
          reply(hdxipHeaderAck());
        case HdxipRecordDatagram(:final seq, :final record):
          if (seq == 2) {
            copiesOf2.add(seq);
            if (copiesOf2.length == 1) return;
          }
          taken[seq] = record;
          reply(hdxipRecordAck(seq));
        case HdxipCompletionDatagram(:final expected):
          reply(hdxipCompletion(expected: expected, received: taken.length));
        default:
      }
    });
    final result = await sendHdxipUdp('127.0.0.1', peer.port, _header, _records);
    peer.close();
    expect(copiesOf2, hasLength(2));
    expect(taken.keys.toList()..sort(), [1, 2, 3]);
    expect(result.received, 3);
    expect(result.missing, isEmpty);
  });

  test('a UDP peer that never answers is reported, not waited on forever', () async {
    final silent = await RawDatagramSocket.bind(InternetAddress.loopbackIPv4, 0);
    await expectLater(sendHdxipUdp('127.0.0.1', silent.port, _header, _records), throwsA(isA<HdxipRefused>()));
    silent.close();
  });

  test('a TCP query is answered with the peer\'s records as one ADIF file, read line by line', () async {
    final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    Map<String, Object?>? asked;
    server.listen((socket) {
      utf8.decoder.bind(socket).transform(const LineSplitter()).first.then((line) {
        asked = jsonDecode(line) as Map<String, Object?>;
        socket.writeln(jsonEncode(const HdxipHeader(programId: 'EpicLog', programVersion: '1.0', recordCount: 2).toJson()));
        socket.writeln(jsonEncode(_records[0]));
        socket.writeln(jsonEncode(_records[1]));
      });
    });
    final answer = await queryHdxipTcp(
      '127.0.0.1',
      server.port,
      hdxipQuery({
        'QSO_DATE': ['20260601', null],
      }),
    );
    await server.close();
    expect(asked?['HDXIP_QUERY'], isTrue);
    expect((answer.header.programId, answer.count, answer.lastQsoDate), ('EpicLog', 2, '20260824'));
    expect(answer.adif, contains('<CALL:4>NR0Q'));
    expect(answer.adif, contains('<CALL:4>KI2D'));
  });

  /// A stand-in peer answering any query with [answer]'s lines, then
  /// closing.
  Future<ServerSocket> answering(List<Map<String, Object?>> answer) async {
    final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((socket) {
      utf8.decoder.bind(socket).transform(const LineSplitter()).first.then((_) async {
        for (final line in answer) {
          socket.writeln(jsonEncode(line));
        }
        await socket.flush();
        await socket.close();
      });
    });
    return server;
  }

  test('a query answer that stops short of its count is refused, not taken as the whole', () async {
    // Taken as whole, the pull's cursor would move past the records never
    // sent, and no later pull would ask for them again.
    final server = await answering([const HdxipHeader(programId: 'EpicLog', programVersion: '1.0', recordCount: 3).toJson(), _records[0], _records[1]]);
    await expectLater(queryHdxipTcp('127.0.0.1', server.port, hdxipQuery({})), throwsA(isA<HdxipRefused>()));
    await server.close();
  });

  test('a whole log answers a query, past the limit on a batch sent', () async {
    // A first pull asks for everything: a log larger than a batch's limit
    // refused here could never be pulled at all.
    const count = maxHdxipRecords + 2000;
    final server = await answering([
      const HdxipHeader(programId: 'EpicLog', programVersion: '1.0', recordCount: count).toJson(),
      for (var index = 0; index < count; index++) {'CALL': 'K${index}X', 'QSO_DATE': '20260824', 'TIME_ON': '1432', 'BAND': '20m', 'MODE': 'FT8'},
    ]);
    final answer = await queryHdxipTcp('127.0.0.1', server.port, hdxipQuery({}));
    await server.close();
    expect(answer.count, count);
    expect('<EOR>'.allMatches(answer.adif).length, count);
  });

  test('a TCP line that is not UTF-8 is read as Latin-1, and its batch still arrives', () async {
    // A Windows logger writing its code page: rejected as malformed, the
    // name would cost the whole batch, already sent and gone.
    final arrived = receiver.batches.first;
    final socket = await Socket.connect(InternetAddress.loopbackIPv4, receiver.port);
    socket.add(utf8.encode('${jsonEncode(const HdxipHeader(programId: 'Test', programVersion: '1', recordCount: 1).toJson())}\n'));
    socket.add([...latin1.encode('{"CALL":"DL1ABC","NAME":"M\u00fcller"}'), 10]);
    await socket.flush();
    final batch = await arrived.timeout(const Duration(seconds: 5));
    socket.destroy();
    expect(batch.records.single['NAME'], 'Müller');
  });

  test('a TCP query answered as one object carrying RECORDS reads the same', () async {
    final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((socket) {
      utf8.decoder.bind(socket).transform(const LineSplitter()).first.then((_) {
        socket.writeln(
          jsonEncode({
            ...const HdxipHeader(programId: 'EpicLog', programVersion: '1.0', recordCount: 1).toJson(),
            'RECORDS': [_records[0]],
          }),
        );
      });
    });
    final answer = await queryHdxipTcp('127.0.0.1', server.port, hdxipQuery({}));
    await server.close();
    expect(answer.count, 1);
    expect(answer.adif, contains('<CALL:4>NR0Q'));
  });

  test('a peer off the local network is never answered', () async {
    final guarded = await bindHdxipReceiver(0, isAllowedPeer: (_) async => false);
    final batches = <HdxipBatch>[];
    final sub = guarded.batches.listen(batches.add);
    await expectLater(sendHdxipUdp('127.0.0.1', guarded.port, _header, _records), throwsA(isA<HdxipRefused>()));
    await sub.cancel();
    await guarded.close();
    expect(batches, isEmpty);
  });

  group('one port number for UDP and TCP', () {
    test('a number the system picks that TCP already holds is passed over for another', () async {
      final held = await ServerSocket.bind(InternetAddress.anyIPv4, 0);
      addTearDown(held.close);
      var picks = 0;
      final picked = await io.bindHdxipReceiver(0, bindUdp: (port) => RawDatagramSocket.bind(InternetAddress.anyIPv4, picks++ == 0 ? held.port : port));
      addTearDown(picked.close);

      expect(picks, 2);
      expect(picked.port, isNot(held.port));
      // The passed-over UDP socket is closed, not leaked beside the receiver.
      (await RawDatagramSocket.bind(InternetAddress.anyIPv4, held.port, reuseAddress: false)).close();
    });

    test('a named number TCP already holds fails at once, and frees its UDP side', () async {
      final held = await ServerSocket.bind(InternetAddress.anyIPv4, 0);
      addTearDown(held.close);
      var binds = 0;
      await expectLater(
        io.bindHdxipReceiver(held.port, bindUdp: (port) => (binds++, RawDatagramSocket.bind(InternetAddress.anyIPv4, port)).$2),
        throwsA(isA<SocketException>()),
      );

      expect(binds, 1);
      (await RawDatagramSocket.bind(InternetAddress.anyIPv4, held.port, reuseAddress: false)).close();
    });
  });
}
