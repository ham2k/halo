// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pointycastle/export.dart' show RSAPrivateKey;

import '../edition_keychain.dart';
import 'extension_keychain.dart' show isKeychainItemMissing;
import 'account_keys.dart';
import 'pkcs12.dart';

/// The keychain item holding [kvKey]'s keys.
String accountKeysItem(String kvKey) => 'account_keys_$kvKey';

AccountKeyStore createAccountKeyStore(FlutterSecureStorage storage) => KeychainAccountKeyStore(storage);

class KeychainAccountKeyStore extends AccountKeyStore {
  KeychainAccountKeyStore(this._storage);

  final FlutterSecureStorage _storage;

  /// Keys already read, by account: a push signs one record after another,
  /// and a keychain read for each would be most of its time.
  final Map<String, Map<String, RSAPrivateKey>> _cache = {};

  /// Bumped for an account before and after every change to its keys. A
  /// read that overlapped one is not cached: it would put back a key just
  /// removed or replaced.
  final Map<String, int> _generation = {};

  void _changed(String kvKey) {
    _cache.remove(kvKey);
    _generation[kvKey] = (_generation[kvKey] ?? 0) + 1;
  }

  @override
  Future<UndoKeys> update(String kvKey, Map<String, Uint8List> added, {required Set<String> keep}) async {
    _changed(kvKey);
    final before = await _raw(kvKey);
    final kept = before == null ? const <String, String>{} : _decode(before);
    final keys = {
      for (final MapEntry(:key, :value) in kept.entries)
        if (keep.contains(key) && !added.containsKey(key)) key: value,
      for (final MapEntry(:key, :value) in added.entries) key: base64Encode(value),
    };
    if (keys.isEmpty) {
      await remove(kvKey);
    } else {
      await _write(kvKey, jsonEncode(keys));
      _changed(kvKey);
    }
    return () async {
      _changed(kvKey);
      before == null ? await remove(kvKey) : await _write(kvKey, before);
      _changed(kvKey);
    };
  }

  @override
  Future<void> remove(String kvKey) async {
    _changed(kvKey);
    try {
      await _storage.delete(key: accountKeysItem(kvKey), mOptions: accountKeyOptions.mOptions, iOptions: accountKeyOptions.iOptions);
    } catch (e) {
      // macOS 26 answers a delete of an item that was never there with
      // errSecMissingEntitlement; every account without a certificate is one.
      if (!isKeychainItemMissing(e)) rethrow;
    } finally {
      _changed(kvKey);
    }
  }

  @override
  Future<bool> holds(String kvKey, String field) async => (await _stored(kvKey)).containsKey(field);

  /// The keychain items are swept with the extension's others
  /// (extension_keychain.dart), which is what reaches every account of it;
  /// only the read keys held in memory are this store's.
  @override
  Future<void> forgetExtension(String key) async {
    for (final kvKey in _cache.keys.where((kvKey) => kvKey == key || kvKey.startsWith('${key}_')).toList()) {
      _changed(kvKey);
    }
  }

  /// The keychain copy carries `account_keys_` items with the extension's
  /// others (extension_keychain.dart), and checks them.
  @override
  Future<void> copyExtension({required String from, required String to}) async {}

  @override
  Future<bool> extensionCopied({required String from, required String to}) async => true;

  @override
  Future<Uint8List> signStored(String kvKey, String field, Uint8List data, String hash) async {
    var keys = _cache[kvKey];
    if (keys == null) {
      final generation = _generation[kvKey];
      keys = await _read(kvKey);
      if (_generation[kvKey] == generation) _cache[kvKey] = keys;
    }
    final key = keys[field];
    if (key == null) throw AccountKeyMissing(field);
    return signPkcs1v15(key, data, hash);
  }

  Future<Map<String, RSAPrivateKey>> _read(String kvKey) async => {
    for (final MapEntry(:key, :value) in (await _stored(kvKey)).entries) key: rsaKeyFromPkcs8(base64Decode(value)),
  };

  /// What the keychain item holds: field → PKCS#8 in Base64.
  Future<Map<String, String>> _stored(String kvKey) async {
    final raw = await _raw(kvKey);
    return raw == null ? const {} : _decode(raw);
  }

  Map<String, String> _decode(String raw) => (jsonDecode(raw) as Map).cast<String, String>();

  Future<String?> _raw(String kvKey) => _storage.read(key: accountKeysItem(kvKey), mOptions: accountKeyOptions.mOptions, iOptions: accountKeyOptions.iOptions);

  Future<void> _write(String kvKey, String value) =>
      _storage.write(key: accountKeysItem(kvKey), value: value, mOptions: accountKeyOptions.mOptions, iOptions: accountKeyOptions.iOptions);
}
