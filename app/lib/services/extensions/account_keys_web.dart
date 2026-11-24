// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:typed_data';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:web/web.dart' as web;

import 'account_keys.dart';

const kAccountKeysDatabaseName = 'halo-account-keys';
const _store = 'keys';

AccountKeyStore createAccountKeyStore(FlutterSecureStorage _) => WebCryptoAccountKeyStore();

/// Each key imported once per hash as a WebCrypto key that cannot be
/// exported, and the key objects kept in IndexedDB. Only the app's own page
/// can open that database: the extensions run in a sandboxed iframe with an
/// opaque origin, which owns no storage at all.
class WebCryptoAccountKeyStore extends AccountKeyStore {
  /// [databaseName] is for tests, which each need a database of their own.
  WebCryptoAccountKeyStore({this.databaseName = kAccountKeysDatabaseName});

  final String databaseName;

  Future<web.IDBDatabase>? _db;

  @override
  Future<UndoKeys> update(String kvKey, Map<String, Uint8List> added, {required Set<String> keep}) async {
    final before = await _record(kvKey);
    final record = JSObject();
    var fields = 0;
    for (final field in keep) {
      final byHash = before?.getProperty<JSObject?>(field.toJS);
      if (byHash == null || added.containsKey(field)) continue;
      record.setProperty(field.toJS, byHash);
      fields++;
    }
    for (final MapEntry(key: field, value: pkcs8) in added.entries) {
      final byHash = JSObject();
      for (final hash in kAccountSignHashes) {
        final key = await web.window.crypto.subtle.importKey('pkcs8', pkcs8.toJS, _algorithm(hash), false, ['sign'.toJS].toJS).toDart;
        byHash.setProperty(hash.toJS, key);
      }
      record.setProperty(field.toJS, byHash);
      fields++;
    }
    if (fields == 0) {
      await remove(kvKey);
    } else {
      await _transaction('readwrite', (store) => store.put(record, kvKey.toJS));
    }
    return () => before == null ? remove(kvKey) : _transaction('readwrite', (store) => store.put(before, kvKey.toJS));
  }

  @override
  Future<void> remove(String kvKey) => _transaction('readwrite', (store) => store.delete(kvKey.toJS));

  @override
  Future<bool> holds(String kvKey, String field) async => (await _record(kvKey))?.getProperty<JSObject?>(field.toJS) != null;

  /// The keychain copy never reaches this database, so an extension changing
  /// its key brings its accounts' keys across here itself.
  @override
  Future<void> copyExtension({required String from, required String to}) async {
    final names = await _names();
    final copies = <(String, String)>[
      for (final name in names)
        if (_renamed(name, from: from, to: to) case final copy? when !names.contains(copy)) (name, copy),
    ];
    if (copies.isEmpty) return;
    final records = [for (final (name, copy) in copies) (copy, await _record(name))];
    await _transaction('readwrite', (store) {
      for (final (copy, record) in records) {
        if (record != null) store.put(record, copy.toJS);
      }
    });
  }

  @override
  Future<bool> extensionCopied({required String from, required String to}) async {
    final names = await _names();
    return names.every(
      (name) => switch (_renamed(name, from: from, to: to)) {
        null => true,
        final copy => names.contains(copy),
      },
    );
  }

  /// [name] under [to] when it is one of [from]'s accounts: `from` itself,
  /// or `from_<suffix>`.
  String? _renamed(String name, {required String from, required String to}) => name == from
      ? to
      : name.startsWith('${from}_')
      ? '$to${name.substring(from.length)}'
      : null;

  Future<Set<String>> _names() async {
    late web.IDBRequest request;
    await _transaction('readonly', (store) => request = store.getAllKeys());
    return {
      for (final name in (request.result! as JSArray<JSAny?>).toDart)
        if (name case final JSString name) name.toDart,
    };
  }

  /// The keychain sweep never reaches this database, so an uninstall
  /// removes the extension's accounts here itself.
  @override
  Future<void> forgetExtension(String key) async {
    final owned = [
      for (final name in await _names())
        if (name == key || name.startsWith('${key}_')) name,
    ];
    if (owned.isEmpty) return;
    await _transaction('readwrite', (store) {
      for (final name in owned) {
        store.delete(name.toJS);
      }
    });
  }

  @override
  Future<Uint8List> signStored(String kvKey, String field, Uint8List data, String hash) async {
    final byHash = (await _record(kvKey))?.getProperty<JSObject?>(field.toJS);
    final key = byHash?.getProperty<web.CryptoKey?>(hash.toJS);
    if (key == null) throw AccountKeyMissing(field);
    final signature = await web.window.crypto.subtle.sign('RSASSA-PKCS1-v1_5'.toJS, key, data.toJS).toDart;
    return (signature! as JSArrayBuffer).toDart.asUint8List();
  }

  Future<JSObject?> _record(String kvKey) async {
    late web.IDBRequest request;
    await _transaction('readonly', (store) => request = store.get(kvKey.toJS));
    final record = request.result;
    return record == null || record.isUndefined ? null : record as JSObject;
  }

  JSObject _algorithm(String hash) => JSObject()
    ..setProperty('name'.toJS, 'RSASSA-PKCS1-v1_5'.toJS)
    ..setProperty('hash'.toJS, hash.toJS);

  Future<web.IDBDatabase> _open() => _db ??= () {
    final completer = Completer<web.IDBDatabase>();
    final request = web.window.indexedDB.open(databaseName, 1);
    request.onupgradeneeded = (web.IDBVersionChangeEvent _) {
      (request.result! as web.IDBDatabase).createObjectStore(_store);
    }.toJS;
    request.onsuccess = (web.Event _) {
      final db = request.result! as web.IDBDatabase;
      // Let go when the browser takes the database away; without this every
      // later call fails on a closed connection until the page reloads.
      db.onversionchange = (web.Event _) {
        db.close();
        _db = null;
      }.toJS;
      db.onclose = (web.Event _) {
        _db = null;
      }.toJS;
      completer.complete(db);
    }.toJS;
    request.onerror = (web.Event _) {
      _db = null;
      completer.completeError(StateError('could not open the account key store: ${request.error?.message}'));
    }.toJS;
    return completer.future;
  }();

  Future<void> _transaction(String mode, void Function(web.IDBObjectStore store) body) async {
    final db = await _open();
    final tx = db.transaction(_store.toJS, mode);
    final done = Completer<void>();
    tx.oncomplete = (web.Event _) {
      done.complete();
    }.toJS;
    tx.onerror = (web.Event _) {
      if (!done.isCompleted) done.completeError(StateError('account key store: ${tx.error?.message}'));
    }.toJS;
    tx.onabort = (web.Event _) {
      if (!done.isCompleted) done.completeError(StateError('account key store aborted: ${tx.error?.message}'));
    }.toJS;
    body(tx.objectStore(_store));
    await done.future;
  }
}
