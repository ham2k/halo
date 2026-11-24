// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The native store of a `certificate` field's private key: what a Save
// keeps, adds and drops, and that what signs later is the key the operator
// chose (account_keys_io.dart).

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/extensions/account_keys.dart';
import 'package:ham2k_logger/services/extensions/pkcs12.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final vector = jsonDecode(File('test/fixtures/pkcs12/vector.json').readAsStringSync()) as Map<String, dynamic>;
  final canonical = Uint8List.fromList(ascii.encode(vector['canonical'] as String));
  final opened = openPkcs12(File('test/fixtures/pkcs12/synthetic-current.p12').readAsBytesSync(), 'ferry-fixture');

  late FlutterSecureStorage storage;
  late AccountKeyStore keys;
  setUp(() {
    FlutterSecureStorage.setMockInitialValues({});
    storage = const FlutterSecureStorage();
    keys = createAccountKeyStore(storage);
  });

  test('a stored key signs as the certificate it came with', () async {
    await keys.update('n0dev-lotw', {'certificate': opened.privateKeyPkcs8}, keep: const {});
    expect(base64Encode(await keys.sign('n0dev-lotw', 'certificate', canonical, 'SHA-1')), vector['signatureBase64']);
    // A store built afresh, as after a restart, reads the same key back.
    expect(base64Encode(await createAccountKeyStore(storage).sign('n0dev-lotw', 'certificate', canonical, 'SHA-1')), vector['signatureBase64']);
  });

  test('a Save keeps the fields it names, and drops every other', () async {
    // A certificate the operator removed must not go on signing: its key goes
    // in the same Save that drops it from the credentials.
    await keys.update('n0dev-lotw', {'certificate': opened.privateKeyPkcs8, 'certificate2': opened.privateKeyPkcs8}, keep: const {});
    await keys.update('n0dev-lotw', const {}, keep: {'certificate'});
    expect(await keys.sign('n0dev-lotw', 'certificate', canonical, 'SHA-1'), isNotEmpty);
    await expectLater(keys.sign('n0dev-lotw', 'certificate2', canonical, 'SHA-1'), throwsA(isA<AccountKeyMissing>()));
    // Keeping nothing removes the item itself.
    await keys.update('n0dev-lotw', const {}, keep: const {});
    expect(await storage.read(key: 'account_keys_n0dev-lotw'), isNull);
  });

  test("one account's key never signs for another", () async {
    await keys.update('n0dev-lotw', {'certificate': opened.privateKeyPkcs8}, keep: const {});
    await expectLater(keys.sign('n0dev-other', 'certificate', canonical, 'SHA-1'), throwsA(isA<AccountKeyMissing>()));
  });

  test('a removed account signs nothing, even with its key read before', () async {
    // The key is cached after the first signature: a removal that left the
    // cache would sign on until the app restarted.
    await keys.update('n0dev-lotw', {'certificate': opened.privateKeyPkcs8}, keep: const {});
    await keys.sign('n0dev-lotw', 'certificate', canonical, 'SHA-1');
    await keys.remove('n0dev-lotw');
    await expectLater(keys.sign('n0dev-lotw', 'certificate', canonical, 'SHA-1'), throwsA(isA<AccountKeyMissing>()));
  });

  test('a removal while a signature reads the key is not undone by that read', () async {
    // The read finishing after the removal would cache the removed key, and
    // the records after it would go on signing with it.
    final slow = _HeldReads();
    final store = createAccountKeyStore(slow);
    await store.update('n0dev-lotw', {'certificate': opened.privateKeyPkcs8}, keep: const {});
    slow.hold = Completer<void>();
    final signing = store.sign('n0dev-lotw', 'certificate', canonical, 'SHA-1');
    await pumpEventQueue();
    await store.remove('n0dev-lotw');
    slow.hold!.complete();
    slow.hold = null;
    await signing;
    await expectLater(store.sign('n0dev-lotw', 'certificate', canonical, 'SHA-1'), throwsA(isA<AccountKeyMissing>()));
  });

  test("a Save's undo puts back the keys it replaced, or none", () async {
    await keys.update('n0dev-lotw', {'certificate': opened.privateKeyPkcs8}, keep: const {});
    final before = await storage.read(key: 'account_keys_n0dev-lotw');
    final undo = await keys.update('n0dev-lotw', {'certificate': Uint8List.fromList(opened.privateKeyPkcs8.reversed.toList())}, keep: const {});
    await undo();
    expect(await storage.read(key: 'account_keys_n0dev-lotw'), before);
    // And the key read before the undo is not the one that signs after it.
    expect(base64Encode(await keys.sign('n0dev-lotw', 'certificate', canonical, 'SHA-1')), vector['signatureBase64']);

    final first = await keys.update('n0dev-other', {'certificate': opened.privateKeyPkcs8}, keep: const {});
    await first();
    expect(await storage.read(key: 'account_keys_n0dev-other'), isNull);
  });

  test('an account with no key removes as cleanly as one with, on macOS 26', () async {
    // Every Disconnect removes the account's keys, and a Save keeping none
    // removes the item: refused for an item never written, every account
    // without a certificate would fail its Save and report its Disconnect.
    final store = createAccountKeyStore(_MissingDeleteRefused());
    await store.remove('n0dev-qrz');
    final undo = await store.update('n0dev-lotw', const {}, keep: {'certificate'});
    await undo();
    await store.update('n0dev-lotw', {'certificate': opened.privateKeyPkcs8}, keep: const {});
    await store.remove('n0dev-lotw');
    expect(await store.holds('n0dev-lotw', 'certificate'), isFalse);
  });

  test('holds answers per account and field', () async {
    await keys.update('n0dev-lotw', {'certificate': opened.privateKeyPkcs8}, keep: const {});
    expect(await keys.holds('n0dev-lotw', 'certificate'), isTrue);
    expect(await keys.holds('n0dev-lotw', 'certificate2'), isFalse);
    expect(await keys.holds('n0dev-other', 'certificate'), isFalse);
  });

  test('keys lent for a Test sign only while it runs, and are never stored', () async {
    final signed = await keys.withKeys('n0dev-lotw', {'certificate': opened.privateKeyPkcs8}, () async {
      expect(keys.isTrying('n0dev-lotw', 'certificate'), isTrue);
      return keys.sign('n0dev-lotw', 'certificate', canonical, 'SHA-1');
    });
    expect(base64Encode(signed), vector['signatureBase64']);
    expect(keys.isTrying('n0dev-lotw', 'certificate'), isFalse);
    expect(await storage.read(key: 'account_keys_n0dev-lotw'), isNull);
    await expectLater(keys.sign('n0dev-lotw', 'certificate', canonical, 'SHA-1'), throwsA(isA<AccountKeyMissing>()));
  });
}

/// Secure storage that refuses to delete what it does not hold, as the
/// macOS 26 keychain does (errSecMissingEntitlement).
class _MissingDeleteRefused extends FlutterSecureStorage {
  _MissingDeleteRefused() {
    FlutterSecureStorage.setMockInitialValues({});
  }

  @override
  Future<void> delete({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    if (await read(key: key, iOptions: iOptions, mOptions: mOptions) == null) {
      throw PlatformException(code: 'Unexpected security result code', details: -34018);
    }
    return super.delete(key: key, iOptions: iOptions, aOptions: aOptions, lOptions: lOptions, webOptions: webOptions, mOptions: mOptions, wOptions: wOptions);
  }
}

/// Secure storage whose reads wait on [hold] once they have their answer:
/// a keychain read still in flight.
class _HeldReads extends FlutterSecureStorage {
  _HeldReads() {
    FlutterSecureStorage.setMockInitialValues({});
  }

  Completer<void>? hold;

  @override
  Future<String?> read({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    final value = await super.read(
      key: key,
      iOptions: iOptions,
      aOptions: aOptions,
      lOptions: lOptions,
      webOptions: webOptions,
      mOptions: mOptions,
      wOptions: wOptions,
    );
    await hold?.future;
    return value;
  }
}
