// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Copies of the log files an account imported (docs/design/imports.md §2):
// kept here gzipped until the account's sync service holds them, then read
// back from it. The sync transport only names the request; the app sends the
// file itself, since a whole log is far more than a call into the extension
// sandbox carries.

import 'dart:async';
import 'dart:convert';

import 'package:archive/archive.dart' show GZipDecoder, GZipEncoder;
import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';
import 'package:http/http.dart' as http;

import 'error_reporting_service.dart';
import 'extensions/extension_service.dart';

/// A file left with no copy: it could not be kept here, or the sync service
/// will never take it (too large, or not the file its row names). Nothing the
/// operator asked for failed, and nothing else says so: reported.
class ImportCopyLost implements Exception {
  ImportCopyLost(this.sha256, this.reason);
  final String sha256;
  final String reason;

  @override
  String toString() => 'ImportCopyLost: the file $sha256 has no copy: $reason';
}

/// An answer to a copy request that neither the uploader nor the download
/// acts on: a status the service does not give for it, or one from something
/// between them, which says nothing about the file or this device. Not a
/// [http.ClientException]: the request went through, and ErrorPolicy reads
/// those as the connection failing.
class ImportCopyRefused implements Exception {
  ImportCopyRefused(this.method, this.status);
  final String method;
  final int status;

  @override
  String toString() => 'ImportCopyRefused: $method answered HTTP $status';
}

/// The `error` the sync service answers a refused copy request with, or null
/// when [response] is not its JSON: a proxy or firewall answering for it.
String? _serviceError(http.Response response) {
  try {
    final body = jsonDecode(response.body);
    return body is Map && body['error'] is String ? body['error'] as String : null;
  } on FormatException {
    return null;
  }
}

/// The extension whose service holds the copies, and whose declared hosts
/// the requests for them are held to.
const _transportKey = 'ham2k-lofi';

/// [bytes] gzipped, as a copy is kept and sent.
Uint8List gzipImportCopy(Uint8List bytes) => GZipEncoder().encodeBytes(bytes);

Uint8List _gunzip(Uint8List gzip) => GZipDecoder().decodeBytes(gzip);

/// Keeps a copy of the file [draft] read, gzipped, until the sync service
/// holds it. Off the UI's thread where there is one: a whole log takes a
/// moment.
Future<void> keepImportCopy(ImportsRepository imports, ImportFileDraft draft) async {
  final bytes = draft.bytes;
  if (bytes == null || await imports.keepsCopy(draft.fileSha256)) return;
  await imports.keepCopy(draft.fileSha256, await compute(gzipImportCopy, bytes));
}

/// How long a request carrying or bringing [bytes] may take: a minute, and
/// a second more for every 64 KB, the pace of a poor mobile link. Past it
/// the request is abandoned, and closed with it, so it never runs on beside
/// the next attempt.
Duration importCopyAllowance(int bytes) => Duration(minutes: 1, milliseconds: bytes ~/ 64);

/// The longest a download is allowed, its size unknown until it arrives:
/// [importCopyAllowance] of the largest copy the service keeps.
final _downloadAllowance = importCopyAllowance(100 * 1024 * 1024);

/// Sends the requests for the account's copies, as the sync transport names
/// them ([ExtensionService.importFileCopyRequest]).
class ImportCopyRequests {
  ImportCopyRequests({required this.extensions, this.clients = defaultExtensionClient});

  final ExtensionService extensions;

  /// Where each request's client comes from; a test answers them.
  final ExtensionClientFactory clients;

  /// [method] on the copy reached through the file row [uuid], with [body]
  /// as a gzip; asked again with fresh credentials when the first are
  /// refused. Null when no transport names the request.
  Future<http.Response?> send(String uuid, String method, {Uint8List? body, required Duration allowance}) async {
    for (final renew in [false, true]) {
      final named = await extensions.importFileCopyRequest(uuid, renew: renew);
      if (named == null) return null;
      final response = await _once(named, method, body, allowance);
      if (response.statusCode != 401 || renew) return response;
    }
    throw StateError('unreachable');
  }

  Future<http.Response> _once(ImportCopyRequest named, String method, Uint8List? body, Duration allowance) async {
    // Held to the transport's declared hosts, as its own requests are: the
    // URL is the extension's.
    final client = ExtensionClient(extensions.networkGrantFor(_transportKey), clients: clients);
    try {
      final request = http.Request(method, named.url)..headers.addAll(named.headers);
      if (body != null) {
        request.headers['Content-Type'] = 'application/gzip';
        request.bodyBytes = body;
      }
      return await client.send(request).then(http.Response.fromStream).timeout(allowance);
    } finally {
      // Closing the client aborts a request still running past its allowance.
      client.close();
    }
  }
}

/// The file [earlier] read: the copy kept here while it waits for the sync
/// service, or the service's. No [bytes] when no service answered, or, with
/// [noneKept], when the service holds no copy of it. Throws
/// [ImportCopyRefused] on any other answer.
Future<({Uint8List? bytes, bool noneKept})> importCopyOf(ImportsRepository imports, ImportCopyRequests requests, ImportFileRow earlier) async {
  final kept = await imports.pendingCopy(earlier.sha256);
  if (kept != null) return (bytes: await compute(_gunzip, kept), noneKept: false);
  final answer = await requests.send(earlier.uuid, 'GET', allowance: _downloadAllowance);
  if (answer == null) return (bytes: null, noneKept: false);
  if (answer.statusCode == 404 && _serviceError(answer) != null) return (bytes: null, noneKept: true);
  if (answer.statusCode != 200) throw ImportCopyRefused('GET', answer.statusCode);
  return (bytes: await compute(_gunzip, answer.bodyBytes), noneKept: false);
}

/// Sends the copies kept here to the sync service, through a synced row of
/// each one's file, and drops each once the service holds it.
class ImportCopyUploader {
  ImportCopyUploader({required this.imports, required this.requests, required this.enabled});

  final ImportsRepository imports;
  final ImportCopyRequests requests;

  /// Only where import history is kept.
  final bool Function() enabled;

  /// The copies that failed, by hash: how many times running, and the
  /// earliest the next try goes. Here only: a restart tries them all again.
  final _failed = <String, ({int times, int notBeforeMillis})>{};

  /// Set once the service takes no copies from this device (below
  /// `manage`): learning it again costs a whole upload per file. Here only:
  /// a device raised to `manage` sends again after a restart.
  bool _takesNone = false;

  Future<void>? _running;

  static const _streakKey = 'importCopies:upload';

  /// Each copy's own failure streak: one shared by all is reset by every
  /// other copy that goes up, and a copy that always fails is never reported.
  static String _streakOf(String sha256) => '$_streakKey:$sha256';

  /// One pass over the copies kept here; a call while one runs waits for it.
  /// A copy whose row the service does not hold yet waits for a later pass;
  /// one that failed waits longer each time, without holding up the rest.
  Future<void> uploadPending() => _running ??= _upload().whenComplete(() => _running = null);

  Future<void> _upload() async {
    await imports.dropOrphanCopies();
    if (!enabled()) return;
    if (_takesNone) return imports.dropAllCopies();
    for (final sha256 in await imports.pendingCopies()) {
      final failed = _failed[sha256];
      if (failed != null && realNowMillis() < failed.notBeforeMillis) continue;
      final row = await imports.syncedFileOf(sha256);
      if (row == null) continue;
      try {
        if (!await _uploadOne(sha256, row)) return;
      } catch (e, stack) {
        // One failure is the network; the same one every time is a defect
        // whose only other trace is copies that never go up.
        debugPrint('[importCopies] $sha256 failed: $e');
        ErrorReportingService.reportIfRepeated(_streakOf(sha256), e, stack, context: _streakKey);
        _failedAgain(sha256);
      }
    }
  }

  /// Sends the copy of [sha256] through [row] unless the service holds it
  /// already. False when nothing more can go up this pass: no transport
  /// answered, or the service takes no copies from this device. Throws
  /// [ImportCopyRefused] for an answer it does not act on.
  Future<bool> _uploadOne(String sha256, ImportFileRow row) async {
    final gzip = await imports.pendingCopy(sha256);
    if (gzip == null) return true;

    // Asked first: a file imported again, or on another device, is held
    // already, and sending it again costs the whole upload.
    // A 409, the service holding no row of it, waits like a failure: its
    // row has synced here, so asking again every pass finds the same.
    final held = await requests.send(row.uuid, 'HEAD', allowance: importCopyAllowance(0));
    if (held == null) return false;
    switch (held.statusCode) {
      case 200:
        await _held(sha256);
        return true;
      case 404:
        break;
      default:
        throw ImportCopyRefused('HEAD', held.statusCode);
    }

    // A refusal for good is the service's own, in its JSON: the same status
    // from a proxy between them says nothing about the file or this device.
    final stored = await requests.send(row.uuid, 'PUT', body: gzip, allowance: importCopyAllowance(gzip.length));
    if (stored == null) return false;
    final error = _serviceError(stored);
    switch (stored.statusCode) {
      case >= 200 && < 300:
        await _held(sha256);
      case 413 || 422 when error != null:
        await _lost(sha256, 'refused, HTTP ${stored.statusCode}: $error');
      case 403 when error != null:
        // A device below `manage` does not import files to keep: none it
        // holds would ever go up. The account's choice, not a defect.
        _takesNone = true;
        await imports.dropAllCopies();
        debugPrint('[importCopies] the sync service takes no copies from this device; dropped them all');
        return false;
      default:
        throw ImportCopyRefused('PUT', stored.statusCode);
    }
    return true;
  }

  Future<void> _held(String sha256) async {
    await imports.dropCopy(sha256);
    _failed.remove(sha256);
    ErrorReportingService.recordSuccess(_streakOf(sha256));
  }

  /// Waits a minute after the first failure, doubling each time to a day.
  void _failedAgain(String sha256) {
    final times = (_failed[sha256]?.times ?? 0) + 1;
    final wait = Duration(minutes: 1 << (times - 1).clamp(0, 11));
    _failed[sha256] = (times: times, notBeforeMillis: realNowMillis() + (wait > const Duration(days: 1) ? const Duration(days: 1) : wait).inMilliseconds);
  }

  Future<void> _lost(String sha256, String reason) async {
    await imports.dropCopy(sha256);
    _failed.remove(sha256);
    ErrorReportingService.recordSuccess(_streakOf(sha256));
    ErrorReportingService.report(ImportCopyLost(sha256, reason), StackTrace.current, context: 'importCopies:refused');
  }
}
