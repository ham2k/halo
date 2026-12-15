// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:convert';

import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

void main() {
  group('records', () {
    test('numeric fields go out as JSON numbers, everything else as ADIF text', () {
      // A peer that reads FREQ as a number would refuse "14.074"; one that
      // reads DXCC as the enumeration it is would refuse 291.
      final record = hdxipRecordOf({'call': 'NR0Q', 'FREQ': '14.074', 'TX_PWR': '100', 'DXCC': '291', 'QSO_DATE': '20260824', 'RST_SENT': '599'});
      expect(record, {'CALL': 'NR0Q', 'FREQ': 14.074, 'TX_PWR': 100, 'DXCC': '291', 'QSO_DATE': '20260824', 'RST_SENT': '599'});
    });

    test('a numeric field whose value is not a number stays text rather than being dropped', () {
      expect(hdxipRecordOf({'FREQ': 'abc'}), {'FREQ': 'abc'});
    });

    test("a peer's record reads back as ADIF fields, whatever JSON types it chose", () {
      final fields = adifFieldsOfHdxipRecord({
        'CALL': 'NR0Q',
        'FREQ': 14.074,
        'TX_PWR': 100.0,
        'CQZ': 4,
        'QSO_RANDOM': true,
        'NOTES': null,
        'APP_EpicLog_FOO': 'x',
        'nested': {'a': 1},
        'SEQ': 8,
      });
      // SEQ is the UDP exchange's, not the contact's; an object is no ADIF value.
      expect(fields, {'CALL': 'NR0Q', 'FREQ': '14.074', 'TX_PWR': '100', 'CQZ': '4', 'QSO_RANDOM': 'Y', 'APP_EPICLOG_FOO': 'x'});
    });

    test('records become ADIF text the importer reads into contacts', () {
      final text = adifTextOfHdxipRecords([
        {'CALL': 'NR0Q', 'QSO_DATE': '20260824', 'TIME_ON': '1432', 'BAND': '20m', 'MODE': 'FT8', 'FREQ': 14.074},
      ], header: const HdxipHeader(programId: 'EpicLog', programVersion: '1.0', recordCount: 1));
      final log = parseAdifLog(text);
      expect(log.qsos, hasLength(1));
      expect(log.qsos.single.qso['their']['call'], 'NR0Q');
      expect(log.qsos.single.qso['band'], '20m');
    });

    test('ADIF text splits into one field map per record', () {
      expect(adifFieldsOfAdifText('<CALL:4>NR0Q <BAND:3>20m <EOR> <call:4>KI2D <EOR>'), [
        {'CALL': 'NR0Q', 'BAND': '20m'},
        {'CALL': 'KI2D'},
      ]);
    });
  });

  group('header', () {
    test('reads back what it writes', () {
      const header = HdxipHeader(programId: 'Ham2K Logger', programVersion: '26.12.1', recordCount: 18);
      final read = HdxipHeader.fromJson(jsonDecode(jsonEncode(header.toJson())) as Map<String, Object?>)!;
      expect((read.adifVersion, read.programId, read.programVersion, read.recordCount), ('3.1.7', 'Ham2K Logger', '26.12.1', 18));
    });

    test('a query is never taken for a header, even one carrying a count', () {
      // §2: the receiver tells them apart by HDXIP_QUERY alone.
      expect(HdxipHeader.fromJson({'HDXIP_QUERY': true, 'RECORD_COUNT': 3}), isNull);
    });

    test('without a record count it is no header', () {
      expect(HdxipHeader.fromJson({'PROGRAMID': 'EpicLog'}), isNull);
    });
  });

  group('query filters', () {
    test('ranges take two ends, either open', () {
      expect(
        hdxipFiltersProblem({
          'QSO_DATE': ['20260601', null],
          'BAND': ['20m', '40m'],
          'DXCC': [291],
        }),
        isNull,
      );
      expect(
        hdxipFiltersProblem({
          'QSO_DATE': ['20260601'],
        }),
        contains('[start, end]'),
      );
      expect(hdxipFiltersProblem({'BAND': '20m'}), contains('list'));
      expect(
        hdxipFiltersProblem({
          'bad key': ['x'],
        }),
        contains('ADIF field'),
      );
    });
  });

  group('UDP datagrams', () {
    List<int> bytes(Object json) => utf8.encode(jsonEncode(json));

    test('tells each message of the exchange apart', () {
      expect(HdxipDatagram.parse(bytes({'ADIF_VER': '3.1.7', 'PROGRAMID': 'EpicLog', 'RECORD_COUNT': 2})), isA<HdxipHeaderDatagram>());
      expect(HdxipDatagram.parse(bytes({'ACK': 'HEADER', 'READY': true})), isA<HdxipHeaderAck>());
      expect((HdxipDatagram.parse(bytes({'ACK': 8}))! as HdxipRecordAck).seq, 8);
      final completion = HdxipDatagram.parse(bytes({'EXPECTED': 18, 'RCVD': 17}))! as HdxipCompletionDatagram;
      expect((completion.expected, completion.received), (18, 17));
      final record = HdxipDatagram.parse(bytes({'SEQ': 3, 'CALL': 'NR0Q'}))! as HdxipRecordDatagram;
      expect(record.seq, 3);
      expect(record.record, {'CALL': 'NR0Q'});
      expect(HdxipDatagram.parse(bytes(hdxipQuery({}))), isA<HdxipQueryDatagram>());
    });

    test('anything else on the port is not HDXIP', () {
      expect(HdxipDatagram.parse(utf8.encode('<contactinfo/>')), isNull);
      expect(HdxipDatagram.parse(bytes([1, 2])), isNull);
      expect(HdxipDatagram.parse(bytes({'CALL': 'NR0Q'})), isNull);
      expect(HdxipDatagram.parse([0xff, 0xfe]), isNull);
    });
  });
}
