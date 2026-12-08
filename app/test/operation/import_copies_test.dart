// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The copies an account keeps of the files it imported
// (docs/design/imports.md §2). The traps: a copy dropped before the sync
// service holds it is lost for good; one sent while its row has not synced is
// refused, and sent again every round; one that fails, retried at once and
// first in line, is sent whole every round and holds up every copy after it;
// one the service will never take, kept, is sent again every round as well;
// a refusal from a proxy between them, read as the service's, drops a copy
// the service would take; one whose row is gone never goes up and never
// leaves; and a pull, written anew by its service each time, would keep a new
// copy every time.

import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart' show GZipDecoder;
import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/config/experiments.dart';
import 'package:ham2k_logger/services/adif_import_plan.dart';
import 'package:ham2k_logger/services/adif_import_records.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/services/import_copies.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import '../support/halo_test_support.dart';

Uint8List _adif(String call) => Uint8List.fromList(
  utf8.encode('<EOH>\n<CALL:${call.length}>$call<QSO_DATE:8>20260901<TIME_ON:4>1200<BAND:3>20m<MODE:2>CW<STATION_CALLSIGN:5>N0DEV<EOR>\n'),
);

final _file = _adif('W1AW');

void main() {
  late List<http.Request> sent;
  late http.Response Function(http.Request) server;
  late int renewals;

  late HaLoServices s;
  late ImportCopyUploader uploader;
  late ImportCopyRequests requests;

  setUp(() async {
    sent = [];
    server = (_) => http.Response('', 500);
    renewals = 0;
    final HaLoHarness(:services, :settings) = await makeHaLoServices(
      stubs: {
        'syncTransport:null:importFileCopyRequest': (Object? args) {
          final map = args! as Map;
          if (map['renew'] == true) renewals++;
          return {
            'url': 'https://lofi.example/v1/import_files/${map['uuid']}/copy',
            'headers': {'Authorization': 'Bearer token-$renewals'},
          };
        },
      },
    );
    s = services;
    s.extensions.debugSetAvailableExtensions([
      ExtensionInfo(key: 'ham2k-lofi', file: 'ham2k-lofi.js', core: true, name: 'LoFi', domains: const ['*']),
    ]);
    await settings.setExperimentEnabled(kImportVaultExperiment, true);
    requests = ImportCopyRequests(
      extensions: s.extensions,
      clients: ({required guarded}) => MockClient((request) async {
        sent.add(request);
        return server(request);
      }),
    );
    uploader = ImportCopyUploader(imports: s.imports, requests: requests, enabled: () => importKeepsRecords(s));
  });

  /// [bytes] imported and recorded, as an import does, with a copy kept.
  Future<ImportTriage> imported(Uint8List bytes, {bool synced = true}) async {
    final triage = await triageAdifFile(s, bytes: bytes, log: parseAdifLogBytes(bytes), filename: 'log.adi');
    await recordAdifOutcome(s, triage, const AdifImportPlan(filename: 'log.adi'), imported: 1);
    if (synced) {
      await (s.db.update(s.db.importFiles)..where((f) => f.uuid.equals(triage.draft!.uuid))).write(const ImportFilesCompanion(synced: Value(true)));
    }
    return triage;
  }

  String sha256Of(ImportTriage triage) => triage.draft!.fileSha256;
  List<String> methods() => [for (final r in sent) r.method];

  test('an import keeps its file gzipped, and a pull keeps none', () async {
    final triage = await imported(_file);
    expect(GZipDecoder().decodeBytes((await s.imports.pendingCopy(sha256Of(triage)))!), _file);

    final other = _adif('K1ABC');
    final pulled = await triageAdifFile(s, bytes: other, log: parseAdifLogBytes(other), filename: 'qrz.adi');
    await recordAdifOutcome(s, pulled, const AdifImportPlan(filename: 'qrz.adi'), imported: 0, keepCopy: false);
    expect(await s.imports.pendingCopies(), [sha256Of(triage)]);
  });

  test('a copy goes up through its synced row, as the transport names it, and is dropped once the service holds it', () async {
    final triage = await imported(_file);
    server = (r) => http.Response('', r.method == 'HEAD' ? 404 : 200);

    await uploader.uploadPending();

    expect(methods(), ['HEAD', 'PUT']);
    final put = sent.last;
    expect(put.url.path, '/v1/import_files/${triage.draft!.uuid}/copy');
    expect(put.headers['Authorization'], 'Bearer token-0');
    expect(put.headers['Content-Type'], 'application/gzip');
    expect(GZipDecoder().decodeBytes(put.bodyBytes), _file);
    expect(await s.imports.pendingCopies(), isEmpty);
  });

  // Without the renewal, a device whose token expired never sends a copy.
  test('refused credentials are renewed once, and the request sent again', () async {
    await imported(_file);
    server = (r) => r.headers['Authorization'] == 'Bearer token-0' ? http.Response('', 401) : http.Response('', 200);

    await uploader.uploadPending();

    expect(renewals, 1);
    expect(await s.imports.pendingCopies(), isEmpty, reason: 'the renewed HEAD says the service holds it');
  });

  // The same file imported again, or on another device: sending it again
  // would cost the whole upload for nothing.
  test('a copy the service holds already is dropped without going up', () async {
    await imported(_file);
    server = (_) => http.Response('', 200);

    await uploader.uploadPending();

    expect(methods(), ['HEAD']);
    expect(await s.imports.pendingCopies(), isEmpty);
  });

  test('a copy waits while its row has not synced, here or at the service', () async {
    final triage = await imported(_file, synced: false);
    await uploader.uploadPending();
    expect(sent, isEmpty, reason: 'the service has no row to take it through yet');

    await s.db.update(s.db.importFiles).write(const ImportFilesCompanion(synced: Value(true)));
    server = (_) => http.Response('', 409);
    await uploader.uploadPending();
    expect(await s.imports.pendingCopies(), [sha256Of(triage)]);

    sent.clear();
    await uploader.uploadPending();
    expect(sent, isEmpty, reason: 'its row synced here, so asking again every pass finds the same');
  });

  test('a copy whose row has not synced does not hold up the ones after it', () async {
    final waiting = await imported(_file, synced: false);
    await imported(_adif('K1ABC'));
    server = (_) => http.Response('', 200);

    await uploader.uploadPending();

    expect(await s.imports.pendingCopies(), [sha256Of(waiting)]);
  });

  test('a copy that fails stays, waits before it is sent again, and holds up none after it', () async {
    final failing = await imported(_file);
    final next = await imported(_adif('K1ABC'));
    server = (r) => r.url.path.contains(failing.draft!.uuid) ? http.Response('', 503) : http.Response('', 200);

    await uploader.uploadPending();
    expect(await s.imports.pendingCopies(), [sha256Of(failing)]);
    expect(sent.where((r) => r.url.path.contains(next.draft!.uuid)), isNotEmpty);

    sent.clear();
    await uploader.uploadPending();
    expect(sent, isEmpty, reason: 'sent again at once, it fails again at once, every round');
  });

  test('a copy stays when no transport names its request, for a later round', () async {
    final noTransport = await makeHaLoServices();
    await noTransport.settings.setExperimentEnabled(kImportVaultExperiment, true);
    s = noTransport.services;
    await imported(_file);

    await ImportCopyUploader(
      imports: s.imports,
      requests: ImportCopyRequests(extensions: s.extensions),
      enabled: () => true,
    ).uploadPending();

    expect(await s.imports.pendingCopies(), hasLength(1));
  });

  // Kept, it would be sent again, and refused again, every round.
  test('a copy the service will never take is dropped, and said', () async {
    final backend = FakeErrorReportingBackend();
    await withErrorHooks(backend: backend, () async {
      final kept = await imported(_file);
      await imported(_adif('K1ABC'));
      server = (r) => switch (r.method) {
        'HEAD' => http.Response('', 404),
        _ when r.url.path.contains(kept.draft!.uuid) => http.Response('{"error":"mismatch"}', 422),
        _ => http.Response('', 200),
      };

      await uploader.uploadPending();

      expect(await s.imports.pendingCopies(), isEmpty);
      expect(backend.exceptions.map((e) => e.error), [isA<ImportCopyLost>()]);
    });
  });

  // A device below `manage` does not import files to keep. Sending each copy
  // to learn that costs a whole upload per file, for every file it imports;
  // and a level the account chose is no defect to report.
  test('a device the service takes no copies from drops them all, and sends none after', () async {
    final backend = FakeErrorReportingBackend();
    await withErrorHooks(backend: backend, () async {
      await imported(_file);
      await imported(_adif('K1ABC'));
      server = (r) => r.method == 'HEAD' ? http.Response('', 404) : http.Response('{"error":"Forbidden"}', 403);

      await uploader.uploadPending();
      expect(methods(), ['HEAD', 'PUT']);
      expect(await s.imports.pendingCopies(), isEmpty);

      sent.clear();
      await imported(_adif('W9XYZ'));
      await uploader.uploadPending();
      expect(sent, isEmpty);
      expect(await s.imports.pendingCopies(), isEmpty);
      expect(backend.exceptions, isEmpty);
    });
  });

  test('a refusal that is not the service\'s own keeps the copy, and waits', () async {
    for (final status in [403, 413, 422]) {
      await s.imports.clearAll();
      final triage = await imported(_adif('K$status'));
      sent.clear();
      server = (r) => r.method == 'HEAD' ? http.Response('', 404) : http.Response('<html>Request blocked</html>', status);

      await uploader.uploadPending();
      expect(methods(), ['HEAD', 'PUT'], reason: 'HTTP $status');
      expect(await s.imports.pendingCopies(), [sha256Of(triage)], reason: 'HTTP $status');

      sent.clear();
      await uploader.uploadPending();
      expect(sent, isEmpty, reason: 'HTTP $status');
    }
  });

  test('nothing goes up where import history is not kept, but copies whose file is gone still leave', () async {
    final gone = await imported(_file);
    final kept = await imported(_adif('K1ABC'));
    await (s.db.update(s.db.importFiles)..where((f) => f.uuid.equals(gone.draft!.uuid))).write(const ImportFilesCompanion(deleted: Value(true)));
    await s.settings.setExperimentEnabled(kImportVaultExperiment, false);
    server = (_) => http.Response('', 404);

    await uploader.uploadPending();

    expect(sent, isEmpty);
    expect(await s.imports.pendingCopies(), [sha256Of(kept)]);
  });

  test("the log replaced with another account's takes its copies with it", () async {
    await imported(_file);
    await s.imports.clearAll();
    expect(await s.imports.pendingCopies(), isEmpty);
  });

  test("the file an earlier import read comes back from the copy kept here, or else the service's", () async {
    final triage = await imported(_file);
    final earlier = (await s.db.select(s.db.importFiles).get()).single;
    expect((await importCopyOf(s.imports, requests, earlier)).bytes, _file);
    expect(sent, isEmpty, reason: 'the copy kept here is the same file');

    await s.imports.dropCopy(sha256Of(triage));
    server = (_) => http.Response.bytes(gzipImportCopy(_file), 200);
    expect((await importCopyOf(s.imports, requests, earlier)).bytes, _file);
    expect(sent.single.method, 'GET');
  });

  // "Could not be downloaded" for a copy that does not exist reads as worth
  // trying again; and a failing endpoint said only on screen is never seen.
  test('a download tells a copy the service does not hold from one it could not bring', () async {
    final triage = await imported(_file);
    await s.imports.dropCopy(sha256Of(triage));
    final earlier = (await s.db.select(s.db.importFiles).get()).single;

    server = (_) => http.Response('{"error":"No copy of this file is held"}', 404);
    expect(await importCopyOf(s.imports, requests, earlier), (bytes: null, noneKept: true));

    server = (_) => http.Response('<html>Not Found</html>', 404);
    await expectLater(importCopyOf(s.imports, requests, earlier), throwsA(isA<ImportCopyRefused>()));

    server = (_) => http.Response('', 500);
    await expectLater(importCopyOf(s.imports, requests, earlier), throwsA(isA<ImportCopyRefused>()));
  });
}
