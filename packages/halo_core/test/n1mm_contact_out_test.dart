// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The contact datagrams an extension transmits as N1MM (`host.protocols`).
// A program listening for N1MM must read them as N1MM's own, so each test
// reads what was written back through the app's own N1MM reader.

import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

final _startAt = DateTime.utc(2026, 11, 20, 14, 7).millisecondsSinceEpoch;

final _qso = {
  'uuid': '6f1c2a90-77aa-4c1e-9f00-1234567890ab',
  'our': {'call': 'KI2D', 'sent': '59'},
  'their': {'call': 'W1AW', 'sent': '57', 'name': 'Hiram'},
  'freq': 14200.0,
  'band': '20m',
  'mode': 'USB',
  'startAtMillis': _startAt,
};

Map<String, String> _read(String datagram) => readN1mmMessage(datagram)!.fields;

void main() {
  test('a contactinfo written from a QSO reads back as the same contact', () {
    final datagram = encodeN1mmMessage('contactinfo', n1mmFieldsForQso('contactinfo', _qso));
    final message = readN1mmMessage(datagram)!;
    expect(message.type, 'contactinfo');
    final contact = n1mmContactFromFields(message.fields)!;
    expect(contact.myCall, 'KI2D');
    expect(contact.qso['their'], {'call': 'W1AW', 'sent': '57', 'name': 'Hiram'});
    expect(contact.qso['our'], {'call': 'KI2D', 'sent': '59'});
    expect(contact.qso['freq'], 14200.0);
    expect(contact.qso['band'], '20m');
    expect(contact.qso['mode'], 'USB');
    expect(contact.qso['startAtMillis'], _startAt);
  });

  // Programs match an edit or a delete to the contact by `ID`: without one
  // from the same QSO every time, a replace would read as a new contact.
  test('every message names the contact by its uuid, a delete as well as an info', () {
    expect(_read(encodeN1mmMessage('contactinfo', n1mmFieldsForQso('contactinfo', _qso)))['id'], '6f1c2a9077aa4c1e9f001234567890ab');
    final delete = _read(encodeN1mmMessage('contactdelete', n1mmFieldsForQso('contactdelete', _qso)));
    expect(delete['id'], '6f1c2a9077aa4c1e9f001234567890ab');
    expect(delete['call'], 'W1AW');
    expect(delete['timestamp'], '2026-11-20 14:07:00');
    expect(delete.containsKey('mode'), isFalse, reason: 'a delete carries what identifies the contact, nothing more');
  });

  test("the caller's fields replace the derived ones, whatever their case", () {
    final fields = n1mmFieldsForQso('contactreplace', _qso, overrides: {'id': 'theirs', 'contestname': 'CQWWSSB'});
    expect(fields.keys.where((name) => name.toLowerCase() == 'id'), ['id']);
    final read = _read(encodeN1mmMessage('contactreplace', fields));
    expect(read['id'], 'theirs');
    expect(read['contestname'], 'CQWWSSB');
  });

  // Which program a message claims to come from is the extension's to say.
  test('the app names no program, and one the caller names comes first, as N1MM sends it', () {
    expect(n1mmFieldsForQso('contactinfo', _qso).keys.map((name) => name.toLowerCase()), isNot(contains('app')));
    final fields = n1mmFieldsForQso('contactinfo', _qso, overrides: {'app': 'N1MM'});
    expect(fields.keys.first, 'app');
    expect(_read(encodeN1mmMessage('contactinfo', fields))['app'], 'N1MM');
  });

  test('a value is escaped, and a name that is not a tag is refused', () {
    final read = _read(encodeN1mmMessage('contactinfo', {'comment': 'S&P <QRM>'}));
    expect(read['comment'], 'S&P <QRM>');
    expect(() => encodeN1mmMessage('contactinfo', {'bad tag': 'x'}), throwsFormatException);
    expect(() => encodeN1mmMessage('contact info', const {}), throwsFormatException);
  });

  // The codes N1MM Logger+ itself sent for these bands: a program reading
  // N1MM's broadcast may know a band by nothing else.
  test('a band is written as the code N1MM writes for it', () {
    final codes = {
      for (final band in ['20m', '17m', '15m', '12m', '30m', '160m', '80m'])
        band: n1mmFieldsForQso('contactinfo', {..._qso, 'band': band, 'freq': null})['band'],
    };
    expect(codes, {'20m': '14', '17m': '18', '15m': '21', '12m': '24', '30m': '10', '160m': '1.8', '80m': '3.5'});
  });

  test('a band the table does not know is taken from the frequency', () {
    expect(n1mmFieldsForQso('contactinfo', {..._qso, 'band': '20M'})['band'], '14');
  });

  // The reader takes a band from the code when a message has no frequency.
  test('a band with no frequency is written as a code the reader takes back to it', () {
    for (final band in ['160m', '60m', '30m', '17m', '12m', '2m', '70cm']) {
      final fields = n1mmFieldsForQso('contactinfo', {..._qso, 'freq': null, 'band': band});
      final contact = n1mmContactFromFields(_read(encodeN1mmMessage('contactinfo', fields)))!;
      expect(contact.qso['band'], band, reason: 'band code ${fields['band']}');
    }
  });
}
