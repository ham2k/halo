// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What an extension's HDXIP transmit becomes, and what it is told back: the
// contacts it hands over as ADIF go out as the peer's records, in batches
// the spec allows, and the peer's answer comes back about the extension's
// own entries, not the records the app made of them. Where a URL may go is
// the one place HDXIP leaves the local network, so its rule is tested here.

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/services/cat/transports/mdns_codec.dart';
import 'package:ham2k_logger/services/protocols/hdxip_http.dart';
import 'package:ham2k_logger/services/protocols/hdxip_protocol.dart';
import 'package:ham2k_logger/services/protocols/hdxip_transport.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

String _adif(String call) => '<CALL:${call.length}>$call <QSO_DATE:8>20260824 <TIME_ON:4>1432 <BAND:3>20m <MODE:3>FT8 <FREQ:6>14.074 <EOR>';

void main() {
  group('sending records', () {
    test('over UDP, a long send goes out in batches of 100, and a record missing is named by its contact', () async {
      final batches = <List<Map<String, Object?>>>[];
      final calls = HdxipCalls(
        sendUdp: (address, port, header, records) async {
          batches.add(records);
          expect(header.recordCount, records.length);
          // The second batch loses its first record.
          final missing = batches.length == 2 ? [0] : <int>[];
          return HdxipSendResult(expected: records.length, received: records.length - missing.length, missing: missing);
        },
      );
      final adif = [for (var i = 0; i < 150; i++) _adif('W${i}AW')];
      final result = await calls.transmit({'type': 'records', 'adif': adif}, const HdxipPeerAddress('192.168.1.20', 5000, 'udp'));
      expect([for (final batch in batches) batch.length], [100, 50]);
      expect(batches.first.first['FREQ'], 14.074, reason: 'a numeric field goes out as a number');
      expect(result['expected'], 150);
      expect(result['received'], 149);
      // Record 100 is the 101st contact: an extension retries that one.
      expect(result['rejected'], [
        {'index': 100},
      ]);
    });

    test('over UDP, a batch failing after one was taken keeps what was taken: the rest are retried, not all', () async {
      // HDXIP has no id for a contact: a whole-send failure here would have
      // the extension send the first batch again, and the peer log it twice.
      var sent = 0;
      final calls = HdxipCalls(
        sendUdp: (address, port, header, records) async {
          if (++sent == 2) throw const HdxipRefused('no answer from the peer');
          return HdxipSendResult(expected: records.length, received: records.length);
        },
      );
      final adif = [for (var i = 0; i < 250; i++) _adif('W${i}AW')];
      final result = await calls.transmit({'type': 'records', 'adif': adif}, const HdxipPeerAddress('192.168.1.20', 5000, 'udp'));
      expect(sent, 2, reason: 'a peer gone quiet is not asked for a third batch');
      expect((result['received'], result['confirmed']), (100, false));
      expect([for (final entry in result['rejected']! as List) (entry as Map)['index']], [for (var i = 100; i < 250; i++) i]);
      expect((result['rejected']! as List).every((entry) => !(entry as Map).containsKey('reason')), isTrue, reason: 'never acknowledged, so retried');
    });

    test('over UDP, a first batch failing fails the send: nothing was taken', () async {
      final calls = HdxipCalls(sendUdp: (_, _, _, _) async => throw const HdxipRefused('no answer from the peer'));
      await expectLater(
        calls.transmit({
          'type': 'records',
          'adif': [_adif('NR0Q')],
        }, const HdxipPeerAddress('192.168.1.20', 5000, 'udp')),
        throwsA(isA<HdxipRefused>()),
      );
    });

    test('a contact written as several records is refused as one entry, with the reason the peer gave', () async {
      final calls = HdxipCalls(
        sendTcp: (address, port, header, records) async =>
            HdxipSendResult(expected: records.length, received: 2, missing: const [1], reasons: const {1: 'Missing required field GRIDSQUARE'}),
      );
      final result = await calls.transmit({
        'type': 'records',
        'adif': [_adif('NR0Q') + _adif('NR0Q'), _adif('KI2D')],
      }, const HdxipPeerAddress('192.168.1.20', 5000, 'tcp'));
      expect(result['rejected'], [
        {'index': 0, 'reason': 'Missing required field GRIDSQUARE'},
      ]);
    });

    test('a message HDXIP cannot carry is refused before anything is sent', () async {
      final calls = HdxipCalls(sendTcp: (_, _, _, _) => fail('nothing should be sent'));
      const to = HdxipPeerAddress('192.168.1.20', 5000, 'tcp');
      await expectLater(calls.transmit({'type': 'records', 'adif': 'x'}, to), throwsFormatException);
      await expectLater(calls.transmit({'type': 'records', 'adif': <String>[], 'qso': {}}, to), throwsFormatException);
      await expectLater(calls.transmit({'type': 'shout'}, to), throwsFormatException);
    });
  });

  group('querying', () {
    test('a query goes out with its filters, and the answer comes back as an ADIF file with its latest day', () async {
      Map<String, Object?>? sent;
      final calls = HdxipCalls(
        queryTcp: (address, port, query) async {
          sent = query;
          const header = HdxipHeader(programId: 'EpicLog', programVersion: '1.0', recordCount: 1);
          final adif =
              adifHeaderOfHdxip(header) + adifRecordOfHdxipRecord({'CALL': 'NR0Q', 'QSO_DATE': '20260824', 'TIME_ON': '1432', 'BAND': '20m', 'MODE': 'FT8'});
          return HdxipQueryAnswer(header: header, count: 1, adif: adif, lastQsoDate: '20260824');
        },
      );
      final answer = await calls.transmit({
        'type': 'query',
        'filters': {
          'qso_date': ['20260601', null],
        },
      }, const HdxipPeerAddress('192.168.1.20', 5000, 'tcp'));
      expect((sent!['FILTERS']! as Map)['QSO_DATE'], ['20260601', null]);
      expect((answer['type'], answer['count'], answer['lastQsoDate']), ('answer', 1, '20260824'));
      expect(answer['program'], {'id': 'EpicLog', 'version': '1.0'});
      // What a transfer pull hands back is what an ADIF import reads.
      expect(parseAdifLog(answer['adif']! as String).qsos.single.qso['their']['call'], 'NR0Q');
    });

    test('a query over UDP or to a URL is refused: the spec answers one over TCP alone', () async {
      final calls = HdxipCalls(queryTcp: (_, _, _) => fail('nothing should be asked'));
      await expectLater(calls.transmit({'type': 'query'}, const HdxipPeerAddress('192.168.1.20', 5000, 'udp')), throwsFormatException);
      await expectLater(calls.transmit({'type': 'query'}, HdxipUrl(Uri.parse('https://x.org/'), null)), throwsFormatException);
    });
  });

  group('destinations', () {
    HdxipDestination parse(Map<String, dynamic> params, [List<String> domains = const []]) => HdxipDestination.parse(params, domains: domains);

    test('a URL on the local network may be plain http; one off it must be https on a declared domain', () {
      expect(parse({'url': 'http://192.168.1.20:8080/hdxip/submit'}), isA<HdxipUrl>());
      expect(parse({'url': 'https://log.example.org/hdxip/submit'}, ['*.example.org']), isA<HdxipUrl>());
      // Without the domain rule, any extension granted hdxip could post the
      // log anywhere on the internet.
      expect(() => parse({'url': 'https://log.example.org/hdxip/submit'}), throwsA(isA<HdxipDestinationRefused>()));
      expect(() => parse({'url': 'http://log.example.org/hdxip/submit'}, ['*']), throwsA(isA<HdxipDestinationRefused>()));
      expect(() => parse({'url': 'ftp://192.168.1.20/'}), throwsA(isA<HdxipDestinationRefused>()));
    });

    test('a peer is one address on the local network, never a broadcast or a group', () {
      expect(parse({'address': '192.168.1.20', 'port': 5000}), isA<HdxipPeerAddress>().having((to) => to.transport, 'transport', 'tcp'));
      for (final address in ['8.8.8.8', '239.255.0.1', '192.168.1.255', '255.255.255.255']) {
        expect(() => parse({'address': address, 'port': 5000}), throwsA(isA<HdxipDestinationRefused>()), reason: address);
      }
      expect(() => parse({'address': '192.168.1.20', 'port': 5000, 'transport': 'sctp'}), throwsA(isA<HdxipDestinationRefused>()));
    });
  });

  group('HTTP POST', () {
    const header = HdxipHeader(programId: 'Ham2K Logger', programVersion: '1', recordCount: 2);
    final records = [
      {'CALL': 'NR0Q'},
      {'CALL': 'KI2D'},
    ];

    test('the batch goes as one body, and the records the service refused come back by index with its reason', () async {
      late Map<String, Object?> body;
      late Map<String, String> headers;
      final client = MockClient((request) async {
        body = jsonDecode(request.body) as Map<String, Object?>;
        headers = request.headers;
        return http.Response(
          jsonEncode({
            'EXPECTED': 2,
            'RCVD': 1,
            'REJECTED': [
              {'INDEX': 1, 'REASON': 'Missing required field GRIDSQUARE'},
            ],
          }),
          200,
        );
      });
      final result = await sendHdxipHttp(Uri.parse('https://x.org/hdxip/submit'), header, records, headers: {'Authorization': 'Bearer t'}, client: client);
      expect(body['RECORD_COUNT'], 2);
      expect((body['RECORDS']! as List).length, 2);
      expect(headers['Authorization'], 'Bearer t');
      expect(result.received, 1);
      expect(result.missing, [1]);
      expect(result.reasons[1], 'Missing required field GRIDSQUARE');
    });

    test('a refusal by status is an error worded for the operator, not a count', () async {
      final client = MockClient((_) async => http.Response('', 401));
      await expectLater(
        sendHdxipHttp(Uri.parse('https://x.org/'), header, records, client: client),
        throwsA(isA<HdxipRefused>().having((e) => e.message, 'message', contains('credentials'))),
      );
    });
  });

  group('mDNS answers', () {
    test('what the responder says about a service is what the app\'s own browser finds', () {
      // The app finds peers with its browser and announces itself with its
      // responder: if the two disagreed, two copies of the app would never
      // see each other.
      final packet = buildMdnsResponse(
        [const MdnsAnswer(name: '_hdxip._tcp.local', type: mdnsTypePtr, ttl: 4500, target: 'KI2D-Ham2K._hdxip._tcp.local')],
        additional: [
          const MdnsAnswer(name: 'KI2D-Ham2K._hdxip._tcp.local', type: mdnsTypeSrv, ttl: 120, target: 'shack-ham2k.local', port: 4397),
          const MdnsAnswer(name: 'KI2D-Ham2K._hdxip._tcp.local', type: mdnsTypeTxt, ttl: 4500, txt: {'version': '1', 'id': 'Ham2K Logger', 'call': 'KI2D'}),
          const MdnsAnswer(name: 'shack-ham2k.local', type: mdnsTypeA, ttl: 120, address: '192.168.1.30'),
        ],
      );
      final services = mdnsServicesIn(parseMdnsResponse(packet), '_hdxip._tcp.local');
      final service = services.values.single;
      expect((service.instance, service.host, service.port), ('KI2D-Ham2K', 'shack-ham2k.local', 4397));
      expect(service.txt, {'version': '1', 'id': 'Ham2K Logger', 'call': 'KI2D'});
    });

    test('a browser\'s question reads back as asked, unicast bit included', () {
      final query = parseMdnsQuery(buildMdnsQuery([(name: '_hdxip._udp.local', type: mdnsTypePtr)]));
      expect(query.questions.single, (name: '_hdxip._udp.local', type: mdnsTypePtr, unicast: true));
      // A response is never taken for a question to answer.
      expect(parseMdnsQuery(buildMdnsResponse(const [])).questions, isEmpty);
    });
  });
}
