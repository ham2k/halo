// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The board in IndexedDB, as the extension bundles are kept
// (bundle_storage_web.dart): one record, the board's JSON.

import 'dart:async';
import 'dart:js_interop';

import 'package:flutter/foundation.dart';
import 'package:web/web.dart' as web;

import 'spots_board_store.dart';

const kSpotsBoardDatabaseName = 'halo-spots';
const _store = 'board';
const _key = 'board';

SpotsBoardStore createSpotsBoardStore() => IndexedDbSpotsBoardStore();

class IndexedDbSpotsBoardStore implements SpotsBoardStore {
  /// [databaseName] is for tests, which each need a database of their own.
  IndexedDbSpotsBoardStore({this.databaseName = kSpotsBoardDatabaseName});

  final String databaseName;

  Future<web.IDBDatabase>? _db;

  Future<web.IDBDatabase> _open() => _db ??= _openDatabase();

  Future<web.IDBDatabase> _openDatabase() {
    final completer = Completer<web.IDBDatabase>();
    final request = web.window.indexedDB.open(databaseName, 1);
    request.onupgradeneeded = (web.IDBVersionChangeEvent event) {
      (request.result! as web.IDBDatabase).createObjectStore(_store);
    }.toJS;
    request.onsuccess = (web.Event _) {
      final db = request.result! as web.IDBDatabase;
      // Let go when the browser takes the database away (site data cleared
      // with the tab open): a closed connection fails every later call.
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
      completer.completeError(StateError('could not open the spots store: ${request.error?.message}'));
    }.toJS;
    return completer.future;
  }

  @override
  Future<SavedSpotsBoard> load() async {
    try {
      late web.IDBRequest request;
      await _transaction('readonly', (store) => request = store.get(_key.toJS));
      final text = request.result;
      if (text == null || text.isUndefined || !text.isA<JSString>()) return emptySpotsBoard;
      return decodeSpotsBoard((text as JSString).toDart);
    } catch (e) {
      debugPrint('[spots] saved board unreadable, starting empty: $e');
      return emptySpotsBoard;
    }
  }

  /// One `put` in one transaction, which commits whole or not at all.
  @override
  Future<void> save(SavedSpotsBoard board) {
    final text = encodeSpotsBoard(board);
    return _transaction('readwrite', (store) => store.put(text.toJS, _key.toJS));
  }

  /// Runs [body] in one transaction and completes when the TRANSACTION does:
  /// a write's success event fires before it is committed.
  Future<void> _transaction(String mode, void Function(web.IDBObjectStore store) body) async {
    web.IDBTransaction transaction;
    try {
      transaction = (await _open()).transaction(_store.toJS, mode);
    } catch (_) {
      // A connection closed under us without an event reaching the handlers
      // above: open a new one, once.
      _db = null;
      transaction = (await _open()).transaction(_store.toJS, mode);
    }
    final completer = Completer<void>();
    transaction.oncomplete = (web.Event _) {
      completer.complete();
    }.toJS;
    void fail(web.Event _) {
      if (!completer.isCompleted) completer.completeError(StateError('spots store $mode failed: ${transaction.error?.message}'));
    }

    transaction.onerror = fail.toJS;
    transaction.onabort = fail.toJS;
    body(transaction.objectStore(_store));
    return completer.future;
  }
}
