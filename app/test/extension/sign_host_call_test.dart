// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `host.sign` as the app answers it: with the key of the calling
// extension's own account, never another's, and only for what the SDK
// promises the host takes.

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart' show ExtensionHostException;
import 'package:ham2k_logger/services/extensions/account_keys.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/extensions/pkcs12.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final vector = jsonDecode(File('test/fixtures/pkcs12/vector.json').readAsStringSync()) as Map<String, dynamic>;
  final canonical = base64Encode(ascii.encode(vector['canonical'] as String));
  final key = openPkcs12(File('test/fixtures/pkcs12/synthetic-current.p12').readAsBytesSync(), 'ferry-fixture').privateKeyPkcs8;

  late ExtensionService extensions;
  setUp(() async {
    FlutterSecureStorage.setMockInitialValues({});
    extensions = ExtensionService();
    await extensions.accountKeys.update('n0dev-lotw', {'certificate': key}, keep: const {});
    await extensions.setAccountCredentials('n0dev-lotw', {'certificate': '{}'});
  });

  Future<dynamic> sign(Map<String, dynamic> params) => extensions.debugHandleHostCall('sign', {'ns': 'n0dev-lotw', 'kvKey': 'n0dev-lotw', ...params});

  test("signs with the caller's own account key", () async {
    expect(await sign({'field': 'certificate', 'data': canonical, 'hash': 'SHA-1'}), vector['signatureBase64']);
  });

  test("refuses an account outside the caller's namespace", () async {
    // The kernel stamps both; the host judges the pair again, or a bundle
    // that got past the kernel would sign with any extension's certificate.
    await expectLater(
      extensions.debugHandleHostCall('sign', {'ns': 'n0dev-other', 'kvKey': 'n0dev-lotw', 'field': 'certificate', 'data': canonical, 'hash': 'SHA-1'}),
      throwsA(isA<ExtensionHostException>()),
    );
  });

  test('refuses what the SDK would not send, and a field with no key', () async {
    for (final params in [
      {'field': 'certificate', 'data': canonical, 'hash': 'MD5'},
      {'field': 'certificate', 'data': 'not base64!', 'hash': 'SHA-1'},
      {'field': 'certificate', 'data': base64Encode(Uint8List(kMaxSignBytes + 1)), 'hash': 'SHA-1'},
      {'data': canonical, 'hash': 'SHA-1'},
    ]) {
      await expectLater(sign(params), throwsA(isA<ExtensionHostException>()), reason: '$params');
    }
    await expectLater(sign({'field': 'certificate2', 'data': canonical, 'hash': 'SHA-1'}), throwsA(isA<AccountKeyMissing>()));
  });

  test('data past the limit is refused before it is decoded', () async {
    // Not Base64 at all, so the answer says which check ran first: a host
    // that decodes before it measures allocates whatever a bundle sends, and
    // names the encoding instead of the size.
    await expectLater(
      sign({'field': 'certificate', 'data': '!' * (kMaxSignBytes * 2), 'hash': 'SHA-1'}),
      throwsA(isA<ExtensionHostException>().having((e) => e.message, 'message', contains('at most $kMaxSignBytes bytes'))),
    );
    // The most the limit allows still signs: it is on the bytes, not on
    // their longer encoding.
    expect(await sign({'field': 'certificate', 'data': base64Encode(Uint8List(kMaxSignBytes)), 'hash': 'SHA-1'}), isA<String>());
  });

  test('refuses a field the credentials no longer name, though its key is still there', () async {
    // A Disconnect whose key delete failed leaves the key on the device;
    // the disconnected account must not go on signing with it.
    await extensions.setAccountCredentials('n0dev-lotw', {});
    await expectLater(sign({'field': 'certificate', 'data': canonical, 'hash': 'SHA-1'}), throwsA(isA<AccountKeyMissing>()));
  });

  test('a key the store cannot use is refused in words the extension can show', () async {
    // The raw failure names parser internals, and reaching the extension
    // only as text, it would never be reported.
    await extensions.accountKeys.update('n0dev-lotw', {
      'certificate': Uint8List.fromList([1, 2, 3]),
    }, keep: const {});
    await expectLater(sign({'field': 'certificate', 'data': canonical, 'hash': 'SHA-1'}), throwsA(isA<AccountKeyUnusable>()));
  });

  test('a Test signs with the key of a certificate not saved yet', () async {
    // Neither the credentials nor the store name it: the operator picked
    // the file and pressed Test before Save.
    final signed = await extensions.accountKeys.withKeys('n0dev-lotw', {
      'certificate2': key,
    }, () => sign({'field': 'certificate2', 'data': canonical, 'hash': 'SHA-1'}));
    expect(signed, vector['signatureBase64']);
  });
}
