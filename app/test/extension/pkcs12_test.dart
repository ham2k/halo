// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Opening a `.p12` for a `certificate` account field, against synthetic
// TrustedQSL backups (test/fixtures/pkcs12/README.md): one in the current
// PBES2/AES form, one in the legacy RC2/3DES form TQSL wrote for years.

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:pointycastle/asn1.dart';
import 'package:ham2k_logger/services/extensions/pkcs12.dart';

Uint8List _fixture(String name) => File('test/fixtures/pkcs12/$name').readAsBytesSync();

const _password = 'ferry-fixture';

void main() {
  final vector = jsonDecode(File('test/fixtures/pkcs12/vector.json').readAsStringSync()) as Map<String, dynamic>;

  for (final format in ['current', 'legacy']) {
    group('a $format backup', () {
      test('opens to the key and the certificate that matches it', () {
        final opened = openPkcs12(_fixture('synthetic-$format.p12'), _password);
        final certificate = opened.certificate;
        // The serial in decimal, as LoTW's status lookup takes it.
        expect(certificate.serial, BigInt.parse('754765C3BB7917368C4164E3FE67D1DE0F43525D', radix: 16).toString());
        expect(certificate.notBefore, DateTime.utc(2026, 10, 22, 23, 22, 34));
        expect(certificate.notAfter, DateTime.utc(2030, 10, 21, 23, 22, 35));
        // Keyed by OID: the host knows nothing of LoTW's callsign attribute.
        expect(certificate.subject, contains((oid: '1.3.6.1.4.1.12348.1.1', value: 'W1AW')));
        expect(certificate.subject, contains((oid: '2.5.4.3', value: 'Ferry synthetic fixture only')));
      });

      test('signs exactly as OpenSSL does', () {
        // PKCS#1 v1.5 is deterministic: any other bytes mean the wrong key,
        // hash or padding, and LoTW would reject every upload.
        final opened = openPkcs12(_fixture('synthetic-$format.p12'), _password);
        final signature = signPkcs1v15(opened.key, Uint8List.fromList(ascii.encode(vector['canonical'] as String)), 'SHA-1');
        expect(base64Encode(signature), vector['signatureBase64']);
        // And again from the PKCS#8 the host keeps, which is what signs later.
        final kept = rsaKeyFromPkcs8(opened.privateKeyPkcs8);
        expect(base64Encode(signPkcs1v15(kept, Uint8List.fromList(ascii.encode(vector['canonical'] as String)), 'SHA-1')), vector['signatureBase64']);
      });

      test('names a wrong password, and a missing one', () {
        for (final password in ['wrong', '']) {
          expect(
            () => openPkcs12(_fixture('synthetic-$format.p12'), password),
            throwsA(isA<Pkcs12Exception>().having((e) => e.problem, 'problem', Pkcs12Problem.password)),
          );
        }
      });
    });
  }

  test('names a file that is not a PKCS#12 at all', () {
    // The operator picked the wrong file: neither a wrong password nor a
    // broken certificate, and the message must say which.
    for (final bytes in [Uint8List.fromList(utf8.encode('not a certificate file')), _fixture('certificate.pem')]) {
      expect(() => openPkcs12(bytes, _password), throwsA(isA<Pkcs12Exception>().having((e) => e.problem, 'problem', Pkcs12Problem.notPkcs12)));
    }
  });

  test('refuses an empty file and one past the size limit before reading it', () {
    for (final bytes in [Uint8List(0), Uint8List(kMaxPkcs12Bytes + 1)]) {
      expect(() => openPkcs12(bytes, _password), throwsA(isA<Pkcs12Exception>()));
    }
  });

  test('a truncated file is refused, never a crash', () {
    // Every prefix: a parser that indexes past the end throws RangeError,
    // which would escape as an unexplained failure.
    final whole = _fixture('synthetic-current.p12');
    for (var length = 1; length < whole.length; length += 97) {
      expect(() => openPkcs12(Uint8List.sublistView(whole, 0, length), _password), throwsA(isA<Pkcs12Exception>()), reason: 'length $length');
    }
  });

  test('signs SHA-256 too, and refuses a hash it does not know', () {
    final opened = openPkcs12(_fixture('synthetic-current.p12'), _password);
    expect(signPkcs1v15(opened.key, Uint8List.fromList([1, 2, 3]), 'SHA-256'), hasLength(opened.key.modulus!.bitLength ~/ 8));
    expect(() => signPkcs1v15(opened.key, Uint8List(1), 'MD5'), throwsArgumentError);
  });

  test('a key whose factors would divide by zero is refused, never a crash', () {
    // p = 1, q = n multiplies out to the modulus; the CRT checks after it
    // would then divide by p - 1, and an UnsupportedError would escape
    // every caller that handles a refused file.
    final key = openPkcs12(_fixture('synthetic-current.p12'), _password).key;
    final n = key.modulus!;
    final d = key.privateExponent!;
    final rsa = ASN1Sequence(
      elements: [
        for (final part in [BigInt.zero, n, BigInt.from(65537), d, BigInt.one, n, d, d, BigInt.one]) ASN1Integer(part),
      ],
    );
    final pkcs8 = ASN1Sequence(
      elements: [
        ASN1Integer(BigInt.zero),
        ASN1Sequence(elements: [ASN1ObjectIdentifier.fromIdentifierString('1.2.840.113549.1.1.1'), ASN1Null()]),
        ASN1OctetString(octets: rsa.encode()),
      ],
    ).encode();
    expect(() => rsaKeyFromPkcs8(pkcs8), throwsA(isA<Pkcs12Exception>()));
  });
}
