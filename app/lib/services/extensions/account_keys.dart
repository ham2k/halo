// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Where the private key of an extension's `certificate` account field is
// kept, and how it signs (docs/extensions/accounts.md). The key never goes
// back to the extension: an extension asks the host to sign
// (`host.sign`), and the host signs with the key of the CALLING
// extension's own account.
//
// Native: the key as PKCS#8 in the keychain, one item per account, never
// synchronized whatever the account declares (a key stays on the device it
// was chosen on). Web: imported once into WebCrypto as a key that cannot be
// exported, and kept in the app's IndexedDB, which the extensions' sandboxed
// iframe cannot reach (engine_runtime_web.dart).

import 'dart:typed_data';

import 'package:flutter/foundation.dart' show protected;
import 'package:pointycastle/export.dart' show RSAPrivateKey;

import '../error_reporting_service.dart';
import 'pkcs12.dart';

export 'account_keys_io.dart' if (dart.library.js_interop) 'account_keys_web.dart';

/// The hashes `host.sign` takes, with RSASSA-PKCS1-v1_5.
const kAccountSignHashes = {'SHA-1', 'SHA-256'};

/// The most bytes one `host.sign` call may ask to have signed.
const kMaxSignBytes = 64 * 1024;

/// An account field with no key to sign with: never chosen, or removed.
class AccountKeyMissing implements Exception {
  const AccountKeyMissing(this.field);

  final String field;

  @override
  String toString() => 'The account holds no certificate key for "$field". Choose its certificate in the account settings.';
}

/// An account field whose key is there and cannot sign: a keychain that
/// refuses the read, or a stored key that no longer parses.
class AccountKeyUnusable implements Exception {
  const AccountKeyUnusable(this.field);

  final String field;

  @override
  String toString() => 'The certificate key for "$field" could not be used. Choose its certificate again in the account settings.';
}

/// Puts back what [AccountKeyStore.update] replaced: Save's way out when
/// the credentials naming the new certificate could not be written.
typedef UndoKeys = Future<void> Function();

abstract class AccountKeyStore {
  /// Keys signing for an account ahead of its stored ones while
  /// [withKeys] runs, by account and field.
  final Map<String, Map<String, RSAPrivateKey>> _trying = {};

  /// Gives [kvKey] the keys in [added] (field → PKCS#8 DER), keeps those of
  /// the fields in [keep], and drops every other: a field whose certificate
  /// was removed loses its key in the same Save. Answers how to put back
  /// what was there before.
  Future<UndoKeys> update(String kvKey, Map<String, Uint8List> added, {required Set<String> keep});

  /// Every key [kvKey] holds, gone.
  Future<void> remove(String kvKey);

  /// Whether [kvKey] holds a key for [field] on this device. A certificate
  /// view in synchronized credentials reaches devices its key never does.
  Future<bool> holds(String kvKey, String field);

  /// Every key of every account [owns] claims by its `kvKey`, gone: an
  /// extension's uninstall.
  Future<void> forgetExtension(bool Function(String kvKey) owns);

  /// [from]'s accounts' keys copied onto [to]'s, as the keychain items are
  /// when an extension changes its key; an account [to] already holds keys
  /// for keeps them. Throws when they could not be copied, so the caller
  /// keeps [from] rather than uninstalling it with them.
  Future<void> copyExtension({required String from, required String to});

  /// Whether every account key [from] owns has its copy under [to]: what
  /// makes [from]'s safe to forget.
  Future<bool> extensionCopied({required String from, required String to});

  /// Runs [body] with [keys] (field → PKCS#8 DER) signing for [kvKey] ahead
  /// of its stored ones, and nothing stored: a Test of a certificate just
  /// picked, before Save keeps its key.
  Future<T> withKeys<T>(String kvKey, Map<String, Uint8List> keys, Future<T> Function() body) async {
    if (keys.isEmpty) return body();
    final previous = _trying[kvKey];
    _trying[kvKey] = {...?previous, for (final MapEntry(:key, :value) in keys.entries) key: rsaKeyFromPkcs8(value)};
    try {
      return await body();
    } finally {
      if (previous == null) {
        _trying.remove(kvKey);
      } else {
        _trying[kvKey] = previous;
      }
    }
  }

  /// Whether [withKeys] has a key signing for [field] of [kvKey] right now.
  bool isTrying(String kvKey, String field) => _trying[kvKey]?.containsKey(field) ?? false;

  /// [data] signed with the key of [field] in [kvKey]. Throws
  /// [AccountKeyMissing] when there is none, and [AccountKeyUnusable] when
  /// it cannot sign: the extension gets the failure only as its text, so it
  /// is reported here, or no one sees why every upload of the account fails.
  Future<Uint8List> sign(String kvKey, String field, Uint8List data, String hash) async {
    try {
      if (_trying[kvKey]?[field] case final key?) return signPkcs1v15(key, data, hash);
      return await signStored(kvKey, field, data, hash);
    } on AccountKeyMissing {
      rethrow;
    } catch (e, stack) {
      ErrorReportingService.report(e, stack, context: 'extensions:sign');
      throw AccountKeyUnusable(field);
    }
  }

  /// [sign] with the stored key.
  @protected
  Future<Uint8List> signStored(String kvKey, String field, Uint8List data, String hash);
}
