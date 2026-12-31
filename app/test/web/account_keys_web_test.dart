// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A `certificate` field on the web: the `.p12` opens under JavaScript
// numbers (BigInt arithmetic and all), the key goes into WebCrypto as one
// that cannot be exported, and it signs exactly as OpenSSL does
// (test/fixtures/pkcs12, inlined: a browser test reads no files).

@TestOn('browser')
library;

import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/extensions/account_keys.dart';
import 'package:ham2k_logger/services/extensions/account_keys_web.dart';
import 'package:ham2k_logger/services/extensions/pkcs12.dart';

/// test/fixtures/pkcs12/synthetic-legacy.p12: RC2 and 3DES, the slow path.
const _p12 =
    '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';
const _canonical = '5FN31PR8TOLLANDCT20MK1ABC14.074FT82026-10-2212:34:56Z';
const _signature =
    'Qu9QXJEhorYxQAt7L62s/SnpIkDHvMI2ZVICMqgWD8mulAD7UtQWCyV49mMeKi2NwE0DkFayPqtpH+WXG8yFrQB/vsZHDtgY8G1PXlMhT/QvpFKindKNB2BpIYlYQOffWtrrtJoUdHhRrxpldIaIneX7WVbilvM1UtP0HCpFItSd5dDukTUt54TijataXaFe0pjDdPwDmNjQuo23ov/fuVwHSyBmRuuhgVpinzwUqjXCqJBfLYavA8cvPkDoC156uoNk3HAca1fjo60W3Kdon6iAKUrhuMxydFAW7UzMtoRFC4B8+XArjtqqm2KKX2gq0t/6vXt8fZrd0dhwT9Aifw==';

void main() {
  final run = Random().nextInt(1 << 30);
  var databases = 0;
  WebCryptoAccountKeyStore fresh() => WebCryptoAccountKeyStore(databaseName: 'halo-account-keys-test-$run-${databases++}');
  final data = Uint8List.fromList(ascii.encode(_canonical));

  test('opens under JavaScript and signs through WebCrypto as OpenSSL does', () async {
    final opened = openPkcs12(base64Decode(_p12), 'ferry-fixture');
    final keys = fresh();
    await keys.update('n0dev-lotw', {'certificate': opened.privateKeyPkcs8}, keep: const {});
    expect(base64Encode(await keys.sign('n0dev-lotw', 'certificate', data, 'SHA-1')), _signature);
    expect(await keys.sign('n0dev-lotw', 'certificate', data, 'SHA-256'), hasLength(256));
  });

  test('keeps what a Save names, drops the rest, and a removed account signs nothing', () async {
    final pkcs8 = openPkcs12(base64Decode(_p12), 'ferry-fixture').privateKeyPkcs8;
    final keys = fresh();
    await keys.update('n0dev-lotw', {'certificate': pkcs8, 'certificate2': pkcs8}, keep: const {});
    await keys.update('n0dev-lotw', const {}, keep: {'certificate'});
    expect(await keys.sign('n0dev-lotw', 'certificate', data, 'SHA-1'), isNotEmpty);
    await expectLater(keys.sign('n0dev-lotw', 'certificate2', data, 'SHA-1'), throwsA(isA<AccountKeyMissing>()));
    await keys.remove('n0dev-lotw');
    await expectLater(keys.sign('n0dev-lotw', 'certificate', data, 'SHA-1'), throwsA(isA<AccountKeyMissing>()));
  });

  test("an uninstall forgets every account the extension owns, and no other's", () async {
    // The keychain sweep never reaches this database: without its own
    // removal, a private key outlives the extension whose certificate it was.
    final pkcs8 = openPkcs12(base64Decode(_p12), 'ferry-fixture').privateKeyPkcs8;
    final keys = fresh();
    for (final kvKey in ['n0dev-lotw', 'n0dev-lotw_second', 'n0dev-lotwx']) {
      await keys.update(kvKey, {'certificate': pkcs8}, keep: const {});
    }
    await keys.forgetExtension((kvKey) => kvKey.split('_').first == 'n0dev-lotw');
    for (final gone in ['n0dev-lotw', 'n0dev-lotw_second']) {
      await expectLater(keys.sign(gone, 'certificate', data, 'SHA-1'), throwsA(isA<AccountKeyMissing>()), reason: gone);
    }
    expect(await keys.sign('n0dev-lotwx', 'certificate', data, 'SHA-1'), isNotEmpty);
  });

  test("a changed extension key brings its accounts' keys across, and an account already there keeps its own", () async {
    // The keychain copy never reaches this database: without its own, a
    // built-in replaced by its catalog twin shows the certificate chosen,
    // signs with nothing, and the old key's uninstall deletes the key.
    final pkcs8 = openPkcs12(base64Decode(_p12), 'ferry-fixture').privateKeyPkcs8;
    final keys = fresh();
    for (final kvKey in ['lotw', 'lotw_second', 'lotwx']) {
      await keys.update(kvKey, {'certificate': pkcs8}, keep: const {});
    }
    await keys.update('ham2k-lotw_second', {'other': pkcs8}, keep: const {});
    expect(await keys.extensionCopied(from: 'lotw', to: 'ham2k-lotw'), isFalse);
    await keys.copyExtension(from: 'lotw', to: 'ham2k-lotw');
    expect(await keys.extensionCopied(from: 'lotw', to: 'ham2k-lotw'), isTrue);
    expect(base64Encode(await keys.sign('ham2k-lotw', 'certificate', data, 'SHA-1')), _signature);
    expect(await keys.holds('ham2k-lotw_second', 'other'), isTrue);
    expect(await keys.holds('ham2k-lotw_second', 'certificate'), isFalse);
    expect(await keys.holds('ham2k-lotwx', 'certificate'), isFalse);
  });

  test("a Save's undo puts back the keys it replaced, or none", () async {
    final pkcs8 = openPkcs12(base64Decode(_p12), 'ferry-fixture').privateKeyPkcs8;
    final keys = fresh();
    await keys.update('n0dev-lotw', {'certificate': pkcs8}, keep: const {});
    final undo = await keys.update('n0dev-lotw', const {}, keep: const {});
    expect(await keys.holds('n0dev-lotw', 'certificate'), isFalse);
    await undo();
    expect(base64Encode(await keys.sign('n0dev-lotw', 'certificate', data, 'SHA-1')), _signature);
    final first = await keys.update('n0dev-other', {'certificate': pkcs8}, keep: const {});
    await first();
    expect(await keys.holds('n0dev-other', 'certificate'), isFalse);
  });

  test('a Test signs with the key of a file just picked, under JavaScript numbers', () async {
    // Lent keys sign in Dart rather than WebCrypto: the BigInt arithmetic
    // has to come out as OpenSSL's under dart2js too.
    final pkcs8 = openPkcs12(base64Decode(_p12), 'ferry-fixture').privateKeyPkcs8;
    final keys = fresh();
    final signed = await keys.withKeys('n0dev-lotw', {'certificate': pkcs8}, () => keys.sign('n0dev-lotw', 'certificate', data, 'SHA-1'));
    expect(base64Encode(signed), _signature);
    expect(await keys.holds('n0dev-lotw', 'certificate'), isFalse);
  });
}
