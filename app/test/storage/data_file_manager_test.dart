// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:drift/native.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart' as http;
import 'package:path/path.dart' as p;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/extensions/extension_gone_since.dart' show kGoneAtUninstall;
import 'package:ham2k_logger/services/app_storage.dart' show kDataFilesDirName;
import 'package:ham2k_logger/services/data_file_manager.dart';
import 'package:ham2k_logger/services/error_policy.dart';
import 'package:ham2k_logger/services/error_reporting_service.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';

import '../support/halo_test_support.dart';

/// Mirrors the zip the real kernel performs (`extensions/sdk/src/kernel.ts`).
///
/// The host sends CSV rows POSITIONALLY plus one `headers` list per chunk, and
/// the kernel rebuilds the `Record<string,string>` that `csvToLookupEntry`
/// actually sees — that split is what keeps ~61% of the payload (a repeat of
/// every column name on every row) off the boundary (APP-16). The mocks below
/// stand in for the kernel, so they have to zip the same way; a mock that read
/// `rows` as maps would pass while the real extensions received lists.
List<Map<String, dynamic>> zipCsvRows(dynamic args) {
  final headers = (args['headers'] as List?)?.cast<String>();
  if (headers == null) {
    // `hasHeaders: false` — the kernel hands the mapper the positional row
    // untouched. Mirrored here so this helper stays a faithful stand-in rather
    // than throwing an opaque cast error the day a fixture needs that path.
    return [
      for (final row in (args['rows'] as List)) {for (var j = 0; j < (row as List).length; j++) '$j': row[j]},
    ];
  }
  return [
    for (final row in (args['rows'] as List)) {for (var j = 0; j < headers.length && j < (row as List).length; j++) headers[j]: row[j]},
  ];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HaLoDatabase db;
  late LookupRepository lookups;
  late SharedPreferences prefs;
  late ExtensionService extensions;
  late DataFileManager manager;

  setUp(() async {
    db = HaLoDatabase(NativeDatabase.memory());
    lookups = LookupRepository(db);
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    extensions = ExtensionService();
    manager = DataFileManager(lookups: lookups, extensions: extensions, prefs: prefs);
  });

  tearDown(() async {
    await db.close();
  });

  test('DataFileManager: resolveDownloadUrl logic', () {
    expect(manager.resolveDownloadUrl('https://www.dropbox.com/s/abcdef/file.csv?dl=0'), 'https://www.dropbox.com/s/abcdef/file.csv?dl=1&raw=1');
    expect(
      manager.resolveDownloadUrl('https://drive.google.com/file/d/123456_789/view?usp=sharing'),
      'https://drive.google.com/uc?id=123456_789&export=download',
    );
    expect(
      // The share page is HTML, not the file's content — `/raw` (no
      // filename) redirects to the latest revision's raw content.
      manager.resolveDownloadUrl('https://gist.github.com/octocat/6cad326836d38bd3a7ae'),
      'https://gist.githubusercontent.com/octocat/6cad326836d38bd3a7ae/raw',
    );
    expect(
      // Pre-2018 anonymous gists have no username in their URL at all.
      manager.resolveDownloadUrl('https://gist.github.com/6cad326836d38bd3a7ae'),
      'https://gist.githubusercontent.com/6cad326836d38bd3a7ae/raw',
      reason: 'an owner-less gist URL must still resolve, not silently pass through unchanged',
    );
    expect(
      // Dropbox serves share links from both hosts; only www. is in the web
      // CORS-proxy allowlist (_resolveFetchUrl), so the bare host must be
      // normalized here or a web download would still fail.
      manager.resolveDownloadUrl('https://dropbox.com/s/abcdef/file.csv?dl=0'),
      'https://www.dropbox.com/s/abcdef/file.csv?dl=1&raw=1',
    );
    expect(
      // Already a direct link to one specific file in a multi-file gist —
      // rewriting it to the generic latest-revision `/raw` form would
      // discard the filename and silently fetch a different file
      //.
      manager.resolveDownloadUrl('https://gist.github.com/octocat/6cad326836d38bd3a7ae/raw/notes.txt'),
      'https://gist.github.com/octocat/6cad326836d38bd3a7ae/raw/notes.txt',
      reason: 'a URL naming a specific file must pass through unchanged, not be collapsed to the generic /raw form',
    );
    expect(
      // `raw` must be matched as a PATH SEGMENT, not a substring: an owner
      // whose username merely starts with "raw" is a share page like any
      // other, and skipping the rewrite would download the page's HTML and
      // ingest it as callsign entries.
      manager.resolveDownloadUrl('https://gist.github.com/rawmilk/6cad326836d38bd3a7ae'),
      'https://gist.githubusercontent.com/rawmilk/6cad326836d38bd3a7ae/raw',
      reason: 'a gist owner named raw* must not disable the raw rewrite',
    );
    expect(
      // Cut out as text, a leading `dl=0` takes the `?` with it and the
      // link's own key becomes part of the file name.
      manager.resolveDownloadUrl('https://www.dropbox.com/scl/fi/abcdef/file.csv?dl=0&rlkey=k%2By'),
      'https://www.dropbox.com/scl/fi/abcdef/file.csv?rlkey=k%2By&dl=1&raw=1',
    );
    expect(
      manager.resolveDownloadUrl('https://notdropbox.com/s/abcdef/file.csv?dl=0'),
      'https://notdropbox.com/s/abcdef/file.csv?dl=0',
      reason: "a host that merely ends in a share host's name is someone else's",
    );
  });

  test('DataFileManager: refreshDataFile with no matching definition raises a notice, not silence', () async {
    // The no-definition null return never reaches processDataFile, so
    // without a notice HERE a Refresh tap ends in nothing: spinner stops,
    // timestamp unchanged, no signal anywhere (the host being mid-restart —
    // exactly when the user is editing these settings — is the common way
    // to get here).
    final statusBar = StatusBarService(prefs);
    final m = TestDataFileManager(
      lookups: lookups,
      extensions: MockExtensionService(FakeExtensionHost({'dataFile:*:getDefinition': <Map<String, dynamic>>[]})),
      prefs: prefs,
      statusBar: statusBar,
    );
    final result = await m.refreshDataFile('vanished-key');
    expect(result, isNull);
    final notice = statusBar.activeNotices.singleWhere((n) => n.key == 'dataFile:vanished-key');
    expect(notice.text, isNotEmpty, reason: 'a user-driven refresh that cannot run must say so');
  });

  group('friendlyDownloadError', () {
    test('a browser fetch failure (Chromium wording) on web gets a plain-language hint appended', () {
      final result = friendlyDownloadError(http.ClientException('Failed to fetch', Uri.parse('https://example.com')), isWeb: true);
      expect(result, contains('Failed to fetch'), reason: 'the raw detail is kept, not hidden');
      expect(result, contains(t.dataFiles.downloadFailedWebHint));
    });

    test('the same failure phrased in Firefox/Safari wording still gets the hint — checked by TYPE, not message text', () {
      // The whole point of matching on `error is http.ClientException` rather
      // than the literal string 'Failed to fetch' (Chromium/V8's own
      // wording): a non-Chromium browser's identical underlying failure is
      // still a ClientException, just phrased differently — this must not
      // silently miss it.
      final result = friendlyDownloadError(
        http.ClientException('NetworkError when attempting to fetch resource.', Uri.parse('https://example.com')),
        isWeb: true,
      );
      expect(result, contains(t.dataFiles.downloadFailedWebHint));
    });

    test('the same exception type on a non-web platform is shown as-is — this hint is web-only', () {
      final result = friendlyDownloadError(http.ClientException('Failed to fetch', Uri.parse('https://example.com')), isWeb: false);
      expect(result, isNot(contains(t.dataFiles.downloadFailedWebHint)));
    });

    test("an address the extension may not reach names the host, not the manifest's internals", () {
      final refused = ExtensionUrlRefused('ham2k-call-notes', Uri.parse('https://www.dropbox.com/s/notes.txt'), ExtensionUrlRefusal.undeclared);
      expect(friendlyDownloadError(refused), t.dataFiles.downloadRefused(host: 'www.dropbox.com'));
    });

    test('a timeout reads as a sentence, not a raw Duration', () {
      expect(friendlyDownloadError(const DataFileUnavailable.timedOut('parks', 'example.com', DataFileWait.body)), t.dataFiles.downloadTimedOut);
    });

    test('a server error names the server and the status, and says to wait', () {
      expect(
        friendlyDownloadError(const DataFileUnavailable.status('parks', 'example.com', 503)),
        t.dataFiles.downloadServerError(host: 'example.com', status: 503),
      );
    });

    test('a rate limit still says to wait: only a dead link is told to check its address', () {
      // pota.app answering a Refresh with a 429 has no address to check.
      expect(
        friendlyDownloadError(const DataFileUnavailable.status('pota-all-parks', 'pota.app', 429)),
        t.dataFiles.downloadServerError(host: 'pota.app', status: 429),
      );
    });

    test('a 404 says to check the address, not to wait', () {
      // A dead or mistyped custom-file link answers 404 forever; "try again
      // later" sends the operator to wait for something that never comes.
      expect(
        friendlyDownloadError(const DataFileUnavailable.status('notes', 'www.dropbox.com', 404)),
        t.dataFiles.downloadNotAvailable(host: 'www.dropbox.com', status: 404),
      );
    });

    test('an N1MM stem with no file says so, apart from a site that stopped working', () {
      // One is the extension's stem, which waiting never fixes; the other is
      // N1MM's site, which it may.
      expect(
        friendlyDownloadError(const N1mmCallHistoryUnavailable('CWOPS', 'no call history file matches', noMatch: true)),
        t.dataFiles.n1mmHistoryNoMatch(stem: 'CWOPS'),
      );
      expect(
        friendlyDownloadError(const N1mmCallHistoryUnavailable('CWOPS', "the file's page has no download form")),
        t.dataFiles.n1mmHistoryUnavailable(stem: 'CWOPS'),
      );
    });

    test('an unrelated failure (e.g. a malformed URL) is shown as-is, even on web — guessing would mislead', () {
      final result = friendlyDownloadError(const FormatException('Invalid URL: ht!tp://x'), isWeb: true);
      expect(result, isNot(contains(t.dataFiles.downloadFailedWebHint)));
    });
  });

  test('DataFileManager: CSV parsing and Drift batch write integration', () async {
    final mockResults = <String, dynamic>{
      'dataFile:*:getDefinition': [
        {
          'key': 'test-csv-file',
          'ok': true,
          'value': {
            'key': 'test-csv-file',
            'name': 'Test CSV',
            'description': 'Testing CSV mapping',
            'url': 'https://example.com/test.csv',
            'maxAgeInDays': 10,
            'fetchType': 'csv',
            'category': 'test_category',
            'csvOptions': {'hasHeaders': true, 'delimiter': ','},
          },
        },
      ],
      'dataFile:test-csv-file:mapCsvBatch': (args) {
        return zipCsvRows(args).map((row) {
          return {
            'key': row['id'],
            'name': row['title'],
            'lat': double.tryParse(row['latitude'] as String? ?? ''),
            'lon': double.tryParse(row['longitude'] as String? ?? ''),
            'flags': 1,
            'data': {'note': 'Mapped in test'},
          };
        }).toList();
      },
    };

    final mockHost = FakeExtensionHost(mockResults);
    final mockExtensions = MockExtensionService(mockHost);

    final managerWithMock = TestDataFileManager(lookups: lookups, extensions: mockExtensions, prefs: prefs);

    managerWithMock.mockDownloadBody = '''id,title,latitude,longitude
REF-001,Summit One,45.12,-122.34
REF-002,Summit Two,45.56,-122.78
''';

    final def = {
      'key': 'test-csv-file',
      'fetchType': 'csv',
      'category': 'test_category',
      'csvOptions': {'hasHeaders': true, 'delimiter': ','},
      'url': 'https://example.com/test.csv',
    };

    await managerWithMock.processDataFile('test-csv-file', def);

    final row1 = await lookups.getLookup('test_category', 'REF-001');
    expect(row1, isNotNull);
    expect(row1!.name, 'Summit One');
    expect(row1.lat, 45.12);
    expect(row1.lon, -122.34);

    final row2 = await lookups.getLookup('test_category', 'REF-002');
    expect(row2, isNotNull);
    expect(row2!.name, 'Summit Two');
  });

  // An open Activities sheet re-searches on this tick: a tick for nothing
  // re-runs every open search, a tick per file runs one per file of a sweep,
  // and a missed tick leaves a freshly enabled extension's results empty
  // until the operator types again.
  group('dataRevision', () {
    Map<String, dynamic> csvDef(String key) => {
      'key': key,
      'fetchType': 'csv',
      'category': '${key}_category',
      'csvOptions': {'hasHeaders': true, 'delimiter': ','},
      'url': 'https://example.com/$key.csv',
    };

    test('ticks once for a sync pass that ingested files, never for a pass of 304s', () async {
      final host = FakeExtensionHost({
        'dataFile:*:getDefinition': [
          {'ok': true, 'value': csvDef('one')},
          {'ok': true, 'value': csvDef('two')},
        ],
        'dataFile:one:mapCsvBatch': (args) => zipCsvRows(args).map((row) => {'key': row['id'], 'name': row['id']}).toList(),
        'dataFile:two:mapCsvBatch': (args) => zipCsvRows(args).map((row) => {'key': row['id'], 'name': row['id']}).toList(),
      });
      final manager = TestDataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs);

      manager.mockDownloadBody = null;
      await manager.syncAllDataFiles();
      expect(manager.dataRevision.value, 0);

      manager.mockDownloadBody = 'id\nREF-1\n';
      await manager.syncAllDataFiles(force: true);
      expect(manager.dataRevision.value, 1);
    });

    test('ticks when cached raw files are imported into the runtime, and not when there are none', () async {
      final dir = await Directory.systemTemp.createTemp('halo-raw-');
      addTearDown(() => dir.delete(recursive: true));
      final imported = <Object?>[];
      final host = FakeExtensionHost({
        'dataFile:*:getDefinition': [
          {
            'ok': true,
            'value': {'key': 'rawfile', 'fetchType': 'raw'},
          },
        ],
        'dataFile:rawfile:onLoadRawData': (args) {
          imported.add(args);
          return null;
        },
      });
      final manager = DataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs, isWeb: false, dataDirectory: () async => dir);

      await manager.loadRawDataFiles();
      expect(manager.dataRevision.value, 0, reason: 'no cache on disk, nothing imported');

      final cache = File(p.join(dir.path, kDataFilesDirName, 'rawfile.json'));
      await cache.create(recursive: true);
      await cache.writeAsString('{"a": 1}');
      await manager.loadRawDataFiles();
      expect(imported, hasLength(1));
      expect(manager.dataRevision.value, 1);
    });

    test('ticks for an import that fails part way, since the rows it committed are searchable', () async {
      final host = FakeExtensionHost({
        'dataFile:half:mapCsvBatch': (args) => {'error': 'mapper blew up'},
      });
      final manager = TestDataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs)..mockDownloadBody = 'id\nREF-1\n';
      await expectLater(manager.processDataFile('half', csvDef('half'), notifyOnFailure: false), throwsA(anything));
      expect(manager.dataRevision.value, 1);
    });

    test('ticks when a data file is removed', () async {
      final dir = await Directory.systemTemp.createTemp('halo-remove-');
      addTearDown(() => dir.delete(recursive: true));
      final host = FakeExtensionHost({'dataFile:gone:onRemoveRawData': (args) => null});
      final manager = DataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs, isWeb: false, dataDirectory: () async => dir);
      await manager.removeDataFile('gone');
      expect(manager.dataRevision.value, 1);
    });
  });

  group('a data file key the extension may not use', () {
    // The raw cache is `<key>.json` in the data files folder, and the key is
    // whatever the extension registered. A key that is a path reads (and on
    // sync, writes and deletes) any `.json` file the app can reach; another
    // extension's key replays that extension's cached data into this one.
    test('is never read from disk', () async {
      final dir = await Directory.systemTemp.createTemp('halo-raw-');
      addTearDown(() => dir.delete(recursive: true));
      await File(p.join(dir.path, 'secret.json')).writeAsString('{"outside": true}');
      final cacheDir = Directory(p.join(dir.path, kDataFilesDirName))..createSync();
      await File(p.join(cacheDir.path, 'ham2k-pota-all-parks.json')).writeAsString('{"pota": true}');
      await File(p.join(cacheDir.path, 'w7abc-lakes.json')).writeAsString('{"own": true}');
      final loaded = <String, Object?>{};
      Object? Function(Object?) record(String key) => (args) {
        loaded[key] = args;
        return null;
      };
      final host = FakeExtensionHost({
        'dataFile:*:getDefinition': [
          for (final key in ['../secret', 'ham2k-pota-all-parks', 'w7abc-lakes'])
            {
              'key': key,
              'ok': true,
              'value': {'key': key, 'extensionKey': 'w7abc', 'fetchType': 'raw'},
            },
        ],
        'dataFile:../secret:onLoadRawData': record('../secret'),
        'dataFile:ham2k-pota-all-parks:onLoadRawData': record('ham2k-pota-all-parks'),
        'dataFile:w7abc-lakes:onLoadRawData': record('w7abc-lakes'),
      });
      final m = DataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs, isWeb: false, dataDirectory: () async => dir);

      await m.loadRawDataFiles();

      expect(loaded.keys, ['w7abc-lakes'], reason: "only the extension's own file replays into it");
    });

    test('names no cache file, even one an older build recorded', () {
      // removeDataFile and the purge take a key from the ownership record,
      // written before keys were checked.
      final dir = p.join(Directory.systemTemp.path, 'halo', kDataFilesDirName);
      expect(dataFileCacheFile(dir, 'w7abc-lakes')?.path, p.join(dir, 'w7abc-lakes.json'));
      expect(dataFileCacheFile(dir, '../secret'), isNull);
      expect(dataFileCacheFile(dir, 'a/b'), isNull);
    });
  });

  test('DataFileManager: a mapper that returns a non-list fails the file instead of emptying it', () async {
    // Regression guard for the worst shape of the old silent skip (APP-16).
    // A chunk whose response was not a List used to be passed over, so a
    // broken or absent mapper imported nothing — and then `deleteCategoryStale`
    // at the end of the run swept every row this run had not stamped, wiping
    // the whole category. Failing loudly is what keeps the last good copy of a
    // 181k-row list on disk when an extension update breaks its mapper.
    await lookups.insertLookupBatch([LookupRow(category: 'fragile_category', key: 'KEEP-1', name: 'Previously imported', updated: 1)]);

    final host = FakeExtensionHost({
      'dataFile:fragile-csv:mapCsvBatch': (args) => {'error': 'mapper blew up'}, // a Map, not a List
    });
    final m = TestDataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs)..mockDownloadBody = 'ref,name\nR-1,Fresh\n';

    await expectLater(
      m.processDataFile('fragile-csv', {
        'key': 'fragile-csv',
        'fetchType': 'csv',
        'category': 'fragile_category',
        'url': 'https://example.com/fragile.csv',
        'csvOptions': {'hasHeaders': true, 'delimiter': ','},
      }),
      throwsA(isA<ExtensionHostException>()),
      reason: 'the caller has to learn the file failed — settings_view surfaces it, syncAllDataFiles reports it',
    );

    expect(
      await lookups.getLookup('fragile_category', 'KEEP-1'),
      isNotNull,
      reason: 'bailing out must skip the stale sweep, leaving the previous import intact',
    );
  });

  test('DataFileManager: JSON parsing and Drift batch write integration', () async {
    final mockResults = <String, dynamic>{
      'dataFile:test-json-file:mapJsonBatch': (args) {
        final entries = args['entries'] as List;
        return entries.map((e) {
          final entry = e as Map;
          return {
            'key': entry['key'],
            'name': entry['value']['name'],
            'lat': entry['value']['lat'],
            'lon': entry['value']['lon'],
            'flags': 1,
            'data': {'note': 'Mapped in test'},
          };
        }).toList();
      },
    };

    final mockHost = FakeExtensionHost(mockResults);
    final mockExtensions = MockExtensionService(mockHost);

    final managerWithMock = TestDataFileManager(lookups: lookups, extensions: mockExtensions, prefs: prefs);

    managerWithMock.mockDownloadBody = jsonEncode({
      'G/LD-001': {'name': 'Scafell Pike', 'lat': 54.45, 'lon': -3.21},
      'G/LD-002': {'name': 'Helvellyn', 'lat': 54.52, 'lon': -3.01},
    });

    final def = {
      'key': 'test-json-file',
      'fetchType': 'json',
      'category': 'test_json_category',
      'jsonOptions': {'rootPath': ''},
      'url': 'https://example.com/test.json',
    };

    await managerWithMock.processDataFile('test-json-file', def);

    final row1 = await lookups.getLookup('test_json_category', 'G/LD-001');
    expect(row1, isNotNull);
    expect(row1!.name, 'Scafell Pike');
    expect(row1.lat, 54.45);
    expect(row1.lon, -3.21);

    final row2 = await lookups.getLookup('test_json_category', 'G/LD-002');
    expect(row2, isNotNull);
    expect(row2!.name, 'Helvellyn');
  });

  test('DataFileManager: syncAllDataFiles isolates one malformed definition from the rest', () async {
    final mockResults = <String, dynamic>{
      'dataFile:*:getDefinition': [
        {
          // Missing 'key' — throws when cast during syncAllDataFiles, before
          // this entry can even be counted as "matched". Must not prevent
          // the other, well-formed entry below from being processed.
          'key': 'malformed',
          'ok': true,
          'value': {'name': 'Missing key field'},
        },
        {
          'key': 'good-csv-file',
          'ok': true,
          'value': {
            'key': 'good-csv-file',
            'name': 'Good CSV',
            'description': 'test',
            'url': 'https://example.com/good.csv',
            'maxAgeInDays': 10,
            'fetchType': 'csv',
            'category': 'good_category',
            'csvOptions': {'hasHeaders': true, 'delimiter': ','},
          },
        },
      ],
      'dataFile:good-csv-file:mapCsvBatch': (args) {
        return zipCsvRows(args).map((row) {
          return {'key': row['id'], 'name': row['title'], 'flags': 1};
        }).toList();
      },
    };

    final mockHost = FakeExtensionHost(mockResults);
    final mockExtensions = MockExtensionService(mockHost);

    final managerWithMock = TestDataFileManager(lookups: lookups, extensions: mockExtensions, prefs: prefs);
    managerWithMock.mockDownloadBody = 'id,title\nGOOD-1,Something\n';

    final matched = await managerWithMock.syncAllDataFiles();

    // The well-formed entry was still downloaded and processed despite the
    // other entry's cast throwing.
    final row = await lookups.getLookup('good_category', 'GOOD-1');
    expect(row, isNotNull);
    expect(row!.name, 'Something');
    // Only the entry that got far enough to determine its category counts.
    expect(matched, 1);
  });

  test('DataFileManager: processDataFile raises a persistent notice and rethrows on a download failure', () async {
    final statusBar = StatusBarService(prefs);
    final managerWithMock = TestDataFileManager(lookups: lookups, extensions: extensions, prefs: prefs, statusBar: statusBar)
      ..mockDownloadError = Exception('ClientException: Failed to fetch, uri=https://example.com/notes.txt');

    final def = {'key': 'my-custom-file', 'name': 'My Custom File', 'url': 'https://example.com/notes.txt', 'fetchType': 'raw', 'category': 'call-notes'};

    await expectLater(
      managerWithMock.processDataFile('my-custom-file', def),
      throwsA(isA<Exception>()),
      reason: "the caller (a Refresh tap, Update All) still needs to know it failed — this doesn't swallow it",
    );

    final notice = statusBar.activeNotices.singleWhere((n) => n.key == 'dataFile:my-custom-file');
    expect(notice.title, t.dataFiles.downloadFailedTitle(name: 'My Custom File'));
    expect(notice.text, contains('Failed to fetch'));
    expect(statusBar.itemForKey('dataFile:my-custom-file'), isNull, reason: 'the transient progress line is cleared, not left spinning');
  });

  test('DataFileManager: a runtime that went away mid-import fails the file instead of stamping it fresh', () async {
    // A restart (an extension toggled, the catalog upgrade) nulls the host
    // between the download and the import. Returning quietly there reads as
    // success to the sync loop, which then stamps the file fresh for
    // maxAgeInDays with NOTHING imported — parks look present for a fortnight
    // while every lookup misses — and leaves the progress bar in the footer
    // with nobody left to clear it.
    final statusBar = StatusBarService(prefs);
    final managerWithMock = TestDataFileManager(lookups: lookups, extensions: _HostlessExtensionService(), prefs: prefs, statusBar: statusBar)
      ..mockDownloadBody = 'anything at all';

    final def = {'key': 'parks', 'name': 'All Parks', 'url': 'https://example.com/parks.txt', 'fetchType': 'raw', 'category': 'parks'};

    Object? thrown;
    try {
      await managerWithMock.processDataFile('parks', def, showProgress: true);
    } catch (e) {
      thrown = e;
    }
    expect(thrown, isA<ExtensionHostException>(), reason: 'the sync loop stamps the file fresh unless this throws');

    expect(statusBar.itemForKey('dataFile:parks'), isNull, reason: 'the progress line is left spinning forever');

    // A restart cuts every import in flight, and the pass it starts redoes
    // them. Reported as anything but the disposal it is, each extension
    // update uploads one event per file and puts "Something went wrong" plus
    // a per-file failure on screen for data that arrives seconds later.
    expect(ErrorPolicy.decide(thrown!).rule?.id, 'extension-host-disposed');
    expect(statusBar.activeNotices.where((n) => n.key == 'dataFile:parks'), isEmpty);
  });

  group('DataFileManager: an import cut by a runtime restart', () {
    // The host was there when the import began and is swapped while it runs.
    // An unforced pass is redone by the replacement's own sync — the file is
    // still stale — so a notice would announce a failure that fixes itself.
    // Every other shape has no such redo and must keep its notice, or the
    // failure is unsaid: a forced pass (the redo skips a file stamped fresh),
    // a failure that is not the host's, and a crash with no replacement.
    final def = {'key': 'parks', 'name': 'All Parks', 'url': 'https://example.com/parks.txt', 'fetchType': 'raw', 'category': 'parks'};

    Future<bool> noticed({required Object error, bool replace = true, bool crash = false, bool force = false}) async {
      final statusBar = StatusBarService(prefs);
      final service = _SwappableExtensionService();
      late final FakeExtensionHost running;
      running = FakeExtensionHost({
        'dataFile:parks:rawToJSONData': (Object? _) {
          if (replace) service.current = FakeExtensionHost();
          if (crash) running.dead = true;
          throw error;
        },
      });
      service.current = running;
      final manager = TestDataFileManager(lookups: lookups, extensions: service, prefs: prefs, statusBar: statusBar)..mockDownloadBody = 'anything';
      await expectLater(manager.processDataFile('parks', def, force: force), throwsA(same(error)));
      return statusBar.activeNotices.any((n) => n.key == 'dataFile:parks' && n.title == t.dataFiles.processingFailedTitle(name: 'All Parks'));
    }

    test('an unforced import whose runtime was replaced fails quietly', () async {
      expect(await noticed(error: ExtensionHostException('extension host disposed')), isFalse);
    });

    test('the same failure against the runtime still in place says so', () async {
      expect(await noticed(error: ExtensionHostException('extension host disposed'), replace: false), isTrue);
    });

    test('a forced import keeps its notice, since the replacement pass will not redo it', () async {
      expect(await noticed(error: ExtensionHostException('extension host disposed'), force: true), isTrue);
    });

    test("a failure that is not the host's keeps its notice through a replacement", () async {
      expect(await noticed(error: StateError('mapper bug')), isTrue);
    });

    test('a crashed runtime not yet replaced keeps the notice that names the file', () async {
      expect(await noticed(error: ExtensionHostException('worker out of memory'), replace: false, crash: true), isTrue);
    });
  });

  test('DataFileManager: a malformed definition (missing url/fetchType) still raises a notice, not a silent throw', () async {
    // _fetchDefinitions only checks that `value` is a Map — an extension's
    // getDefinition() could still return one missing url/fetchType. Before
    // this fix, def['url'] as String threw BEFORE the try block that shows
    // a notice, so callers like settings_view's _refresh (which now trusts
    // processDataFile to always notify before rethrowing) got nothing at all.
    final statusBar = StatusBarService(prefs);
    final managerWithMock = TestDataFileManager(lookups: lookups, extensions: extensions, prefs: prefs, statusBar: statusBar);

    final malformedDef = {'key': 'malformed-file', 'name': 'Malformed File', 'category': 'test'};

    await expectLater(managerWithMock.processDataFile('malformed-file', malformedDef), throwsA(isA<TypeError>()));

    final notice = statusBar.activeNotices.singleWhere((n) => n.key == 'dataFile:malformed-file');
    expect(
      notice.title,
      t.dataFiles.downloadFailedTitle(name: 'Malformed File'),
      reason: 'some notice must show — even a generically-labeled one beats total silence',
    );
  });

  test('DataFileManager: a failure AFTER a successful download (JSON parsing) gets a distinct "processing failed" '
      'notice, not "download failed"', () async {
    final statusBar = StatusBarService(prefs);
    final managerWithMock = TestDataFileManager(
      lookups: lookups,
      extensions: extensions,
      prefs: prefs,
      statusBar: statusBar,
      // A well-formed download, so the failure below can only come from
      // parsing — a misconfigured rootPath resolving to a scalar rather than
      // an Array or Object.
    )..mockDownloadBody = '{"meta": "not a list or map of entries"}';

    final def = {
      'key': 'my-json-file',
      'name': 'My JSON File',
      'url': 'https://example.com/data.json',
      'fetchType': 'json',
      'category': 'test',
      'jsonOptions': {'rootPath': 'meta'},
    };

    await expectLater(managerWithMock.processDataFile('my-json-file', def), throwsA(isA<FormatException>()));

    final notice = statusBar.activeNotices.singleWhere((n) => n.key == 'dataFile:my-json-file');
    expect(
      notice.title,
      t.dataFiles.processingFailedTitle(name: 'My JSON File'),
      reason: 'the download itself succeeded — mislabeling this "download failed" would misdiagnose a config bug as a network one',
    );
    expect(notice.title, isNot(t.dataFiles.downloadFailedTitle(name: 'My JSON File')));
  });

  test('DataFileManager: a download failure during syncAllDataFiles (the background/boot/onboarding path) also raises a notice', () async {
    // syncAllDataFiles is what app boot, onboarding completion, and "Update
    // All" call — not just an explicit per-file Refresh tap. This proves the
    // same processDataFile notice fires through THAT path too, not only when
    // called directly (see the test above), closing that coverage gap.
    final statusBar = StatusBarService(prefs);
    final mockHost = FakeExtensionHost({
      'dataFile:*:getDefinition': [
        {
          'key': 'flaky-file',
          'ok': true,
          'value': {
            'key': 'flaky-file',
            'name': 'Flaky File',
            'url': 'https://example.com/flaky.txt',
            'maxAgeInDays': 10,
            'fetchType': 'raw',
            'category': 'flaky',
          },
        },
      ],
    });
    final managerWithMock = TestDataFileManager(lookups: lookups, extensions: MockExtensionService(mockHost), prefs: prefs, statusBar: statusBar)
      ..mockDownloadError = Exception('ClientException: Failed to fetch, uri=https://example.com/flaky.txt');

    // syncAllDataFiles isolates each entry's failure (per its own doc
    // comment) rather than letting it propagate — so this must not throw.
    await managerWithMock.syncAllDataFiles();

    final notice = statusBar.activeNotices.singleWhere((n) => n.key == 'dataFile:flaky-file');
    expect(notice.title, t.dataFiles.downloadFailedTitle(name: 'Flaky File'));
  });

  group('an import an extension hook refused', () {
    // A Refresh tap and Update All both run processDataFile. The trap is the
    // two routes drifting apart: one where only the outer catch reports, and
    // the operator gets "Something went wrong" on top of the file's own notice
    // (and an upload) from one button but not the other.
    const message = 'No Zombie Shuffle entry found on the N1MM listing. Previous data retained.';

    late StatusBarService statusBar;
    late FakeErrorReportingBackend backend;
    late TestDataFileManager m;

    setUp(() {
      ErrorReportingService.resetForTesting();
      statusBar = StatusBarService(prefs);
      backend = FakeErrorReportingBackend(feedsNotice: true);
      final host = FakeExtensionHost({
        'dataFile:*:getDefinition': [
          {
            'key': 'zombie',
            'ok': true,
            'value': {'key': 'zombie', 'name': 'Zombie Shuffle call history', 'url': 'https://example.com/zombie', 'maxAgeInDays': 7, 'fetchType': 'raw'},
          },
        ],
        // A new exception per call, as a real hook throws: one object reused
        // across routes would be recognised as already reported.
        'dataFile:zombie:rawToJSONData': (_) => throw ExtensionHostException(message),
      });
      m = TestDataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs, statusBar: statusBar)..mockDownloadBody = '<html></html>';
    });

    Future<void> expectToldOnceAndUploadedOnce() async {
      await Future<void>.delayed(Duration.zero); // the generic notice is posted from a microtask
      expect(statusBar.activeNotices.where((n) => n.key == 'error-reporting:first-error'), isEmpty, reason: 'the file already said what failed');
      final notice = statusBar.activeNotices.singleWhere((n) => n.key == 'dataFile:zombie');
      expect(notice.title, t.dataFiles.processingFailedTitle(name: 'Zombie Shuffle call history'));
      expect(notice.text, message, reason: '"ExtensionHostException:" says nothing to an operator');
      expect(notice.actions.map((a) => a.label), contains('Copy details'));
      expect(backend.exceptions, hasLength(1));
    }

    test('from a Refresh tap', () async {
      await withErrorHooks(() async {
        ErrorReportingService.attachStatusBar(statusBar);
        await expectLater(m.refreshDataFile('zombie'), throwsA(isA<ExtensionHostException>()));
        await expectToldOnceAndUploadedOnce();
      }, backend: backend);
    });

    test('from Update All', () async {
      await withErrorHooks(() async {
        ErrorReportingService.attachStatusBar(statusBar);
        await m.syncAllDataFiles(force: true);
        await expectToldOnceAndUploadedOnce();
      }, backend: backend);
    });

    test('from the unattended boot pass, the generic notice is the one that says so', () async {
      await withErrorHooks(() async {
        ErrorReportingService.attachStatusBar(statusBar);
        await m.syncAllDataFiles(notifyOnFailure: false);
        await Future<void>.delayed(Duration.zero);
        expect(statusBar.activeNotices.where((n) => n.key == 'dataFile:zombie'), isEmpty);
        expect(statusBar.activeNotices.where((n) => n.key == 'error-reporting:first-error'), hasLength(1));
        expect(backend.exceptions, hasLength(1));
      }, backend: backend);
    });
  });

  // The unattended sweeps (boot, reconnect) refresh files the device already
  // has; narrating each one in the footer turns every app start into a wall
  // of "Downloading… / Imported N records" for data nothing asked about. A
  // FIRST download is different: until it lands, its feature is simply
  // missing, so even an unattended pass says so. The mutation these three
  // exist to catch is the gate drifting to all-or-nothing — silencing first
  // downloads along with the refreshes, or narrating refreshes again.
  group('DataFileManager: unattended sync progress', () {
    late StatusBarService statusBar;
    late TestDataFileManager m;
    late Set<String> postedKeys;

    setUp(() {
      statusBar = StatusBarService(prefs);
      final mockHost = FakeExtensionHost({
        'dataFile:*:getDefinition': [
          {
            'key': 'sweep-file',
            'ok': true,
            'value': {
              'key': 'sweep-file',
              'name': 'Sweep File',
              'url': 'https://example.com/sweep.csv',
              'maxAgeInDays': 10,
              'fetchType': 'csv',
              'category': 'sweep',
              'csvOptions': {'hasHeaders': true, 'delimiter': ','},
            },
          },
        ],
        'dataFile:sweep-file:mapCsvBatch': (args) => zipCsvRows(args).map((row) => {'key': row['ref'], 'name': row['name']}).toList(),
      });
      m = TestDataFileManager(lookups: lookups, extensions: MockExtensionService(mockHost), prefs: prefs, statusBar: statusBar)
        ..mockDownloadBody = 'ref,name\nS-1,Swept\n';
      // itemForKey after the fact can't tell "never posted" from "posted and
      // cleared", so record every key that ever appears.
      postedKeys = {};
      statusBar.addListener(() => postedKeys.addAll(statusBar.items.map((i) => i.key)));
    });

    test('a known-but-stale file refreshes silently on an unattended pass', () async {
      await prefs.setInt('data_file_updated_sweep-file', 1);

      await m.syncAllDataFiles(notifyOnFailure: false);

      expect(await lookups.getLookup('sweep', 'S-1'), isNotNull, reason: 'silent must not mean skipped');
      expect(postedKeys.where((k) => k.startsWith('dataFile:')), isEmpty);
    });

    test('a first download narrates itself even on an unattended pass', () async {
      await m.syncAllDataFiles(notifyOnFailure: false);

      final item = statusBar.itemForKey('dataFile:sweep-file');
      expect(item?.text, t.dataFiles.importedRecords(count: 1, label: 'Sweep File'));
    });

    test('a user-driven pass (Update All, RELOAD) keeps progress for known files', () async {
      await prefs.setInt('data_file_updated_sweep-file', 1);

      await m.syncAllDataFiles(force: true);

      expect(statusBar.itemForKey('dataFile:sweep-file'), isNotNull);
    });
  });

  test('DataFileManager: listDataFiles reports definitions sorted by name with last-download time', () async {
    final host = FakeExtensionHost({
      'dataFile:*:getDefinition': [
        {
          'key': 'zeta',
          'ok': true,
          'value': {'key': 'zeta', 'name': 'Zeta Data', 'description': 'z', 'maxAgeInDays': 30, 'category': 'zeta'},
        },
        {
          'key': 'alpha',
          'ok': true,
          'value': {'key': 'alpha', 'name': 'Alpha Data', 'description': 'a', 'maxAgeInDays': 7, 'category': 'alpha'},
        },
        // Dropped: not ok.
        {'key': 'broken', 'ok': false, 'value': null},
      ],
    });
    final m = DataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs);

    // Only 'alpha' has ever been downloaded.
    await prefs.setInt('data_file_updated_alpha', 5000);

    final files = await m.listDataFiles();
    expect(files.map((f) => f.key), ['alpha', 'zeta'], reason: 'sorted by name, malformed dropped');
    expect(files[0].name, 'Alpha Data');
    expect(files[0].updatedAt, DateTime.fromMillisecondsSinceEpoch(5000));
    expect(files[1].name, 'Zeta Data');
    expect(files[1].updatedAt, isNull, reason: 'never downloaded');
  });

  // A stamp in the FUTURE means this file's freshness cannot be judged, so the
  // safe answer is to fetch — not to treat it as freshly updated. Read the other
  // way, the file is frozen for as long as the future stamp stands, which is
  // forever: nothing ever rewrites it, and Settings › Offline Data cheerfully
  // reports "updated just now" the whole time. A developer who time-travelled
  // forward and let a refresh stamp itself is one way to get here; a device whose
  // clock was wrong when it last synced is another.
  test('DataFileManager: a future last-updated stamp counts as stale, not as fresh', () async {
    final host = FakeExtensionHost({
      'dataFile:*:getDefinition': [
        {
          'key': 'future-csv',
          'ok': true,
          'value': {
            'key': 'future-csv',
            'name': 'Future Stamped',
            'url': 'https://example.com/f.csv',
            'maxAgeInDays': 30,
            'fetchType': 'csv',
            'category': 'future_category',
            'csvOptions': {'hasHeaders': true, 'delimiter': ','},
          },
        },
      ],
      'dataFile:future-csv:mapCsvBatch': (args) => [
        for (final r in zipCsvRows(args)) {'key': r['ref'], 'name': r['name']},
      ],
    });
    final m = TestDataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs)..mockDownloadBody = 'ref,name\nF-1,Fetched\n';

    // A year ahead — well inside the 30-day window if the age is read as-is.
    final future = DateTime.now().add(const Duration(days: 365)).millisecondsSinceEpoch;
    await prefs.setInt('data_file_updated_future-csv', future);

    await m.syncAllDataFiles();

    expect((await lookups.getLookup('future_category', 'F-1'))?.name, 'Fetched', reason: 'the file must have been re-fetched, not skipped as fresh');
    expect(prefs.getInt('data_file_updated_future-csv'), lessThan(future), reason: 'and the future stamp must have been replaced');
  });

  test('DataFileManager: refreshDataFile force-fetches one file, stamps its time, and reports unknown keys', () async {
    final host = FakeExtensionHost({
      'dataFile:*:getDefinition': [
        {
          'key': 'refresh-csv',
          'ok': true,
          'value': {
            'key': 'refresh-csv',
            'name': 'Refreshable',
            'url': 'https://example.com/r.csv',
            'maxAgeInDays': 10,
            'fetchType': 'csv',
            'category': 'refresh_category',
            'csvOptions': {'hasHeaders': true, 'delimiter': ','},
          },
        },
      ],
      'dataFile:refresh-csv:mapCsvBatch': (args) => [
        for (final r in zipCsvRows(args)) {'key': r['ref'], 'name': r['name']},
      ],
    });
    final m = TestDataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs)..mockDownloadBody = 'ref,name\nR-1,Refreshed\n';

    final stampedAt = await m.refreshDataFile('refresh-csv');
    expect(stampedAt, isNotNull, reason: 'returns the stamped last-download time');
    expect((await lookups.getLookup('refresh_category', 'R-1'))?.name, 'Refreshed');
    expect(prefs.getInt('data_file_updated_refresh-csv'), stampedAt!.millisecondsSinceEpoch, reason: 'returned time matches what was persisted');

    expect(await m.refreshDataFile('does-not-exist'), isNull, reason: 'unknown key');
  });

  group('stale extension data purge', () {
    // Syncs a CSV data file owned by extension `pota` (category `pota`), so
    // ownership + lookup rows exist to purge. Returns the manager holding
    // that state.
    late StatusBarService statusBar;
    Future<TestDataFileManager> syncPotaDataFile() async {
      statusBar = StatusBarService(prefs);
      final host = FakeExtensionHost({
        'dataFile:*:getDefinition': [
          {
            'key': 'pota-all-parks',
            'ok': true,
            'value': {
              'key': 'pota-all-parks',
              'extensionKey': 'pota',
              'name': 'Parks',
              'description': '',
              'url': 'https://example.com/parks.csv',
              'maxAgeInDays': 10,
              'fetchType': 'csv',
              'category': 'pota',
            },
          },
        ],
        'dataFile:pota-all-parks:mapCsvBatch': (args) => [
          for (final r in zipCsvRows(args)) {'key': r['ref'], 'name': r['name']},
        ],
      });
      final m = TestDataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs, statusBar: statusBar)
        ..mockDownloadBody = 'ref,name\nUS-0001,A Park\n';
      await m.syncAllDataFiles();
      return m;
    }

    test('purges data of an extension gone from the app beyond the grace period', () async {
      final m = await syncPotaDataFile();
      expect(await lookups.getLookup('pota', 'US-0001'), isNotNull);
      expect(prefs.getString('data_file_ownership'), contains('pota'));

      final now = DateTime.fromMillisecondsSinceEpoch(1000 * 24 * 3600 * 1000);
      // Gone 8 days ago → past the 7-day grace.
      await m.purgeGoneExtensionData({'pota': now.subtract(const Duration(days: 8)).millisecondsSinceEpoch}, now: now);

      expect(await lookups.getLookup('pota', 'US-0001'), isNull, reason: 'stale data purged');
      expect(prefs.getString('data_file_ownership'), isNot(contains('pota')), reason: 'ownership pruned');
      expect(prefs.getString('data_file_updated_pota-all-parks'), isNull);
      // A status message reports the cleanup.
      final notice = statusBar.items.firstWhere((i) => i.key == 'dataFile:purge');
      expect(notice.text, contains('1 data file'));
    });

    test('keeps data of an extension gone within the grace period', () async {
      final m = await syncPotaDataFile();
      final now = DateTime.fromMillisecondsSinceEpoch(1000 * 24 * 3600 * 1000);
      await m.purgeGoneExtensionData({'pota': now.subtract(const Duration(days: 3)).millisecondsSinceEpoch}, now: now);
      expect(await lookups.getLookup('pota', 'US-0001'), isNotNull, reason: 'an update may bring it back within the week');
    });

    // The operator removed it: nothing is coming back for its data, and the
    // next launch is when the purge first runs.
    test('purges an uninstalled extension\'s data at once', () async {
      final m = await syncPotaDataFile();
      await m.purgeGoneExtensionData({'pota': kGoneAtUninstall});
      expect(await lookups.getLookup('pota', 'US-0001'), isNull);
    });

    // The boot sync runs alongside the operator: one reinstalled after the
    // stamps were read would otherwise lose its data the moment it is back.
    test('keeps the data of an extension no longer gone by the time its turn comes', () async {
      final m = await syncPotaDataFile();
      await m.purgeGoneExtensionData({'pota': kGoneAtUninstall}, stillGone: (_) => false);
      expect(await lookups.getLookup('pota', 'US-0001'), isNotNull);
    });

    test('leaves an extension that is here (no stamp) untouched', () async {
      final m = await syncPotaDataFile();
      await m.purgeGoneExtensionData(const {});
      expect(await lookups.getLookup('pota', 'US-0001'), isNotNull);
    });

    test('names the extensions it holds data for', () async {
      final m = await syncPotaDataFile();
      expect(m.dataFileOwners, {'pota'});
    });

    // A catalog twin fills its retired built-in's lookup category under a data
    // file key of its own. Purging the built-in's entry by category empties
    // the twin's lookups, and the twin's data file, still current, never
    // downloads them again: every park gone a week after the move.
    test('keeps lookup rows another extension\'s data file still fills', () async {
      Map<String, Object> definition(String key, String ext) => {
        'key': key,
        'ok': true,
        'value': {
          'key': key,
          'extensionKey': ext,
          'name': 'Parks',
          'description': '',
          'url': 'https://example.com/$key.csv',
          'maxAgeInDays': 10,
          'fetchType': 'csv',
          'category': 'pota',
        },
      };
      // Each in its own pass, as they arrive: the built-in's before the move,
      // the twin's after it.
      Future<TestDataFileManager> sync(String key, String ext) async {
        final host = FakeExtensionHost({
          'dataFile:*:getDefinition': [definition(key, ext)],
          'dataFile:$key:mapCsvBatch': (args) => [
            for (final r in zipCsvRows(args)) {'key': r['ref'], 'name': r['name']},
          ],
        });
        final m = TestDataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs, statusBar: StatusBarService(prefs))
          ..mockDownloadBody = 'ref,name\nUS-0001,A Park\n';
        await m.syncAllDataFiles();
        return m;
      }

      await sync('pota-all-parks', 'pota');
      final m = await sync('ham2k-pota-all-parks', 'ham2k-pota');
      expect(await lookups.getLookup('pota', 'US-0001'), isNotNull, reason: 'the premise: the twin has filled the category');

      final now = DateTime.fromMillisecondsSinceEpoch(1000 * 24 * 3600 * 1000);
      await m.purgeGoneExtensionData({'pota': now.subtract(const Duration(days: 8)).millisecondsSinceEpoch}, now: now);

      expect(await lookups.getLookup('pota', 'US-0001'), isNotNull, reason: 'ham2k-pota still fills the category');
      expect(prefs.getString('data_file_updated_pota-all-parks'), isNull, reason: 'the retired entry itself is still cleaned up');
      expect(prefs.getString('data_file_ownership'), allOf(contains('ham2k-pota-all-parks'), isNot(contains('"pota-all-parks"'))));
    });
  });

  group('a fresh data file whose rows are gone', () {
    // Its stamp says fresh, so nothing downloads it until it ages out — days
    // with no parks behind the POTA field. An install the stale-data purge
    // emptied is in exactly that state.
    Future<TestDataFileManager> synced({String body = 'ref,name\nUS-0001,A Park\n'}) async {
      final host = FakeExtensionHost({
        'dataFile:*:getDefinition': [
          {
            'key': 'ham2k-pota-all-parks',
            'ok': true,
            'value': {
              'key': 'ham2k-pota-all-parks',
              'extensionKey': 'ham2k-pota',
              'name': 'Parks',
              'description': '',
              'url': 'https://example.com/parks.csv',
              'maxAgeInDays': 10,
              'fetchType': 'csv',
              'category': 'pota',
            },
          },
        ],
        'dataFile:ham2k-pota-all-parks:mapCsvBatch': (args) => [
          for (final r in zipCsvRows(args)) {'key': r['ref'], 'name': r['name']},
        ],
      });
      final m = TestDataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs)..mockDownloadBody = body;
      await m.syncAllDataFiles();
      m.downloads.clear();
      return m;
    }

    test('is fetched again, past its ETag', () async {
      final m = await synced();
      await lookups.deleteCategory('pota');

      await m.syncAllDataFiles();

      // Unconditional: the server still holds what the stored ETag names, and
      // a 304 would import nothing again.
      expect(m.downloads, [(key: 'ham2k-pota-all-parks', force: true)]);
      expect(await lookups.getLookup('pota', 'US-0001'), isNotNull);
    });

    test('a file that still has its rows is not', () async {
      final m = await synced();
      await m.syncAllDataFiles();
      expect(m.downloads, isEmpty);
    });

    test('a source that holds nothing is not fetched again for it', () async {
      // Empty straight after its own download is the source, not rows lost
      // later — refetching changes nothing, and would on every sync.
      final m = await synced(body: 'ref,name\n');
      await m.syncAllDataFiles();
      await m.syncAllDataFiles();
      expect(m.downloads, isEmpty);
    });

    test('rows lost after a heal that brought them back are fetched again too', () async {
      // The record is per stamp: a heal re-stamps the file, so a later loss
      // is judged afresh rather than written off as the source's.
      final m = await synced();
      await lookups.deleteCategory('pota');
      await m.syncAllDataFiles();
      await lookups.deleteCategory('pota');
      m.downloads.clear();
      await m.syncAllDataFiles();
      expect(m.downloads, hasLength(1));
    });
  });

  test('syncAllDataFiles purges a still-enabled extension\'s OLD key once it stops registering it', () async {
    // call-notes derives a customFiles entry's dataFile key (and, in this
    // fixture, its lookup category) from its URL, so editing the URL changes
    // both — the extension itself stays enabled and loaded the whole time.
    // Distinct categories per key isolate "orphan cleanup" from "the new
    // key's own resync happens to reinsert the same row" (the two share a
    // category in the real extension, but that's incidental to this fix).
    Map<String, dynamic> definitionFor(String key) => {
      'key': key,
      'ok': true,
      'value': {
        'key': key,
        'extensionKey': 'call-notes',
        'name': 'Custom Notes',
        'description': '',
        'url': 'https://example.com/notes.txt',
        'fetchType': 'csv',
        'category': key,
      },
    };

    final host = FakeExtensionHost({
      'dataFile:*:getDefinition': [definitionFor('call-notes-custom-old')],
      'dataFile:call-notes-custom-old:mapCsvBatch': (args) => [
        for (final r in zipCsvRows(args)) {'key': r['call'], 'name': r['note']},
      ],
      'dataFile:call-notes-custom-new:mapCsvBatch': (args) => [
        for (final r in zipCsvRows(args)) {'key': r['call'], 'name': r['note']},
      ],
    });
    final m = TestDataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs, statusBar: StatusBarService(prefs))
      ..mockDownloadBody = 'call,note\nKI2D,Test Note\n';

    await m.syncAllDataFiles();
    expect(await lookups.getLookup('call-notes-custom-old', 'KI2D'), isNotNull);
    expect(prefs.getString('data_file_ownership'), contains('call-notes-custom-old'));
    expect(prefs.getInt('data_file_updated_call-notes-custom-old'), isNotNull);

    // The user edited the custom file's URL — call-notes re-derives a new
    // identifier and no longer registers the old one, but is still enabled.
    host.stubs['dataFile:*:getDefinition'] = [definitionFor('call-notes-custom-new')];
    await m.syncAllDataFiles();

    expect(prefs.getString('data_file_ownership'), isNot(contains('call-notes-custom-old')), reason: 'the old key\'s ownership record must not linger forever');
    expect(prefs.getInt('data_file_updated_call-notes-custom-old'), isNull, reason: 'orphaned prefs cleaned up');
    expect(await lookups.getLookup('call-notes-custom-old', 'KI2D'), isNull, reason: 'orphaned lookup rows cleaned up');
    expect(await lookups.getLookup('call-notes-custom-new', 'KI2D'), isNotNull, reason: 'the new key registers and syncs normally');
  });

  group('the orphan purge stands down on an untrustworthy snapshot', () {
    // Purging is destructive and the definition fan-out is its only
    // evidence. A snapshot that is provably partial — one record failed, or
    // activation never settled — must purge NOTHING: the cost of deferring
    // is a stale cache file, the cost of purging is destroying data that
    // cannot be re-downloaded offline.
    Map<String, dynamic> definitionFor(String key) => {
      'key': key,
      'ok': true,
      'value': {
        'key': key,
        'extensionKey': 'call-notes',
        'name': 'Custom Notes',
        'description': '',
        'url': 'https://example.com/notes.txt',
        'fetchType': 'csv',
        'category': key,
      },
    };

    Future<(TestDataFileManager, FakeExtensionHost, MockExtensionService)> seeded() async {
      final host = FakeExtensionHost({
        'dataFile:*:getDefinition': [definitionFor('call-notes-custom-old')],
        'dataFile:call-notes-custom-old:mapCsvBatch': (args) => [
          for (final r in zipCsvRows(args)) {'key': r['call'], 'name': r['note']},
        ],
      });
      final extensions = MockExtensionService(host);
      final m = TestDataFileManager(lookups: lookups, extensions: extensions, prefs: prefs, statusBar: StatusBarService(prefs))
        ..mockDownloadBody = 'call,note\nKI2D,Test Note\n';
      await m.syncAllDataFiles();
      expect(prefs.getInt('data_file_updated_call-notes-custom-old'), isNotNull);
      return (m, host, extensions);
    }

    test('one failed getDefinition record vetoes the whole purge pass', () async {
      final (m, host, _) = await seeded();
      // The dangerous shape: the extension is LIVE via a sibling key (so
      // the whole-extension-absent skip does not apply), the old key is
      // missing, and a record FAILED — the missing key could be the failed
      // one (a failed record carries no extensionKey to match it by).
      host.stubs['dataFile:*:getDefinition'] = [
        definitionFor('call-notes-custom-new'),
        {'key': 'broken', 'ok': false, 'error': 'url() threw'},
      ];
      host.stubs['dataFile:call-notes-custom-new:mapCsvBatch'] = (args) => [
        for (final r in zipCsvRows(args)) {'key': r['call'], 'name': r['note']},
      ];
      await m.syncAllDataFiles();
      expect(prefs.getInt('data_file_updated_call-notes-custom-old'), isNotNull, reason: 'a transient hook failure must never cost cached data');
      expect(await lookups.getLookup('call-notes-custom-old', 'KI2D'), isNotNull);
    });

    test('an activation-incomplete start vetoes the purge; the next clean pass purges', () async {
      final (m, host, extensions) = await seeded();
      // The extension stays live via a sibling key; only call-notes-custom-old is gone
      // from the snapshot — exactly the shape the purge exists for.
      host.stubs['dataFile:*:getDefinition'] = [definitionFor('call-notes-custom-new')];
      host.stubs['dataFile:call-notes-custom-new:mapCsvBatch'] = (args) => [
        for (final r in zipCsvRows(args)) {'key': r['call'], 'name': r['note']},
      ];
      // Boot proceeded past the bounded activation wait: registrations may
      // be missing (call-notes registers custom files only after its own
      // internal await), so a missing key proves nothing...
      extensions.activationIncompleteOverride = true;
      await m.syncAllDataFiles();
      expect(prefs.getInt('data_file_updated_call-notes-custom-old'), isNotNull, reason: 'a partial registration set must never cost cached data');

      // ...but once activation settles, a clean pass purges normally — the
      // guard defers the cleanup, it does not disable it.
      extensions.activationIncompleteOverride = false;
      await m.syncAllDataFiles();
      expect(prefs.getInt('data_file_updated_call-notes-custom-old'), isNull, reason: 'the guard must not turn the purge into dead code');
    });
  });

  test('a runtimeGeneration tick syncs data files once; ticks mid-sync queue exactly one follow-up', () async {
    // Every successful runtime start can register dataFile hooks that did
    // not exist before (a just-added custom file, a just-enabled extension,
    // a crash recovery finally coming up) — the generation listener is what
    // downloads them without waiting for the next boot. Serialized: a tick
    // landing mid-sync must queue ONE follow-up pass, not run concurrently
    // (concurrent passes double-download) and not be dropped (its snapshot
    // may carry registrations the running pass predates).
    final host = FakeExtensionHost({'dataFile:*:getDefinition': <Map<String, dynamic>>[]});
    final extensions = MockExtensionService(host);
    final m = _SyncCountingDataFileManager(lookups: lookups, extensions: extensions, prefs: prefs);

    extensions.runtimeGeneration.value++;
    await pumpEventQueue();
    expect(m.syncCalls, 1, reason: 'a successful restart triggers a sync');

    m.blockNextSync = Completer<void>();
    extensions.runtimeGeneration.value++;
    await pumpEventQueue();
    extensions.runtimeGeneration.value++; // lands mid-sync
    extensions.runtimeGeneration.value++; // and another — still one queued pass
    m.blockNextSync!.complete();
    m.blockNextSync = null;
    await pumpEventQueue();
    expect(m.syncCalls, 3, reason: 'the blocked pass plus exactly one queued follow-up');
  });

  group('downloadFile conditional-GET retry (web CORS preflight)', () {
    // The failure mode this guards: `If-None-Match` is not a CORS-safelisted
    // header, so on web a conditional GET forces an OPTIONS preflight that
    // static file hosts commonly reject — the file downloads fine ONCE,
    // caches an ETag, then every later refresh fails with a browser-level
    // ClientException. The retry must strip the conditional header AND drop
    // the stored ETag, or the very next sync re-arms the same failure.
    setUp(() {
      PackageInfo.setMockInitialValues(appName: 'test', packageName: 'test', version: '1.0', buildNumber: '1', buildSignature: '');
    });

    // A fresh client per factory call: the manager closes its client after
    // every fetch, so a factory that hands back the same instance only works
    // while MockClient.close() stays a no-op.
    DataFileManager buildManager({required bool isWeb, required Future<http.Response> Function(http.Request) handler}) => DataFileManager(
      lookups: lookups,
      extensions: extensions,
      prefs: prefs,
      httpClientFactory: ({required guarded}) => http.MockClient(handler),
      isWeb: isWeb,
    );

    test('on web, a failed conditional GET retries unconditionally, drops the ETag, and stops conditioning', () async {
      await prefs.setString('data_file_etag_hams', '"abc"');
      final requests = <http.Request>[];
      final m = buildManager(
        isWeb: true,
        handler: (request) async {
          requests.add(request);
          if (request.headers.containsKey('If-None-Match')) {
            throw http.ClientException('NetworkError when attempting to fetch resource.', request.url);
          }
          // The etag header is the trap: a preflight-hostile host DOES
          // serve ETags on plain GETs, and re-storing this one would
          // re-arm the identical failure on the next sync.
          return http.Response('CONTENT', 200, headers: {'etag': '"fresh"'});
        },
      );

      final body = await m.downloadFile('hams', 'https://example.com/f.txt');

      expect(body, 'CONTENT', reason: 'the retry must surface the file, not the preflight failure');
      expect(requests, hasLength(2));
      expect(requests.last.headers.containsKey('If-None-Match'), isFalse);
      expect(prefs.getString('data_file_etag_hams'), isNull, reason: 'a kept or re-stored ETag re-arms the identical failure on the next sync');
      expect(
        prefs.getBool('data_file_skip_conditional_hams'),
        isTrue,
        reason:
            'without the skip mark, the next unconditional 200 stores an ETag and the '
            'fail-and-refetch cycle resumes one sync later',
      );

      // The next sync must be unconditional outright — no failed attempt,
      // no retry.
      final again = await m.downloadFile('hams', 'https://example.com/f.txt');
      expect(again, 'CONTENT');
      expect(requests, hasLength(3));
      expect(requests.last.headers.containsKey('If-None-Match'), isFalse);
      expect(prefs.getString('data_file_etag_hams'), isNull, reason: 'a skip-marked key must not accumulate ETags it will never send');
    });

    test('on native, a failed conditional GET rethrows without retrying', () async {
      // Native fetches never preflight, so a ClientException there is a real
      // network failure — a blind retry would just double every outage.
      await prefs.setString('data_file_etag_hams', '"abc"');
      var calls = 0;
      final m = buildManager(
        isWeb: false,
        handler: (request) async {
          calls++;
          throw http.ClientException('Connection failed', request.url);
        },
      );

      await expectLater(m.downloadFile('hams', 'https://example.com/f.txt'), throwsA(isA<http.ClientException>()));
      expect(calls, 1);
      expect(prefs.getString('data_file_etag_hams'), '"abc"', reason: 'a native failure says nothing about the ETag being poisonous');
    });

    test('on web with no cached ETag, a failure rethrows — there is no conditional header to strip', () async {
      var calls = 0;
      final m = buildManager(
        isWeb: true,
        handler: (request) async {
          calls++;
          throw http.ClientException('Failed to fetch', request.url);
        },
      );

      await expectLater(m.downloadFile('hams', 'https://example.com/f.txt'), throwsA(isA<http.ClientException>()));
      expect(calls, 1, reason: 'retrying an unconditional request repeats the identical failure');
    });

    test('a genuine web outage keeps the ETag: the failed retry proves nothing about it', () async {
      // Dropping the ETag before the retry settles converts every outage
      // into a post-recovery full re-download of files that would have
      // 304'd.
      await prefs.setString('data_file_etag_hams', '"abc"');
      final m = buildManager(
        isWeb: true,
        handler: (request) async {
          throw http.ClientException('Failed to fetch', request.url);
        },
      );

      await expectLater(m.downloadFile('hams', 'https://example.com/f.txt'), throwsA(isA<http.ClientException>()));
      expect(prefs.getString('data_file_etag_hams'), '"abc"', reason: 'the ETag must survive to earn a 304 once the network returns');
      expect(
        prefs.getBool('data_file_skip_conditional_hams'),
        isNot(isTrue),
        reason: 'only a SUCCESSFUL unconditional retry proves the host is preflight-hostile',
      );
    });

    test('a processing failure drops the stored ETag so the next sync cannot 304 past it', () async {
      // The download precedes the processing failure, so the ETag points at
      // a body this device never ingested: kept, the next sync's
      // conditional GET answers 304, reads as "unchanged", and the file is
      // stamped fresh for maxAgeDays with the data still missing.
      final m = buildManager(isWeb: false, handler: (request) async => http.Response('not json at all', 200, headers: {'etag': '"e1"'}));

      await expectLater(m.processDataFile('bad', {'url': 'https://example.com/f.json', 'fetchType': 'json'}, notifyOnFailure: false), throwsA(anything));
      expect(prefs.getString('data_file_etag_bad'), isNull);
    });
  });

  test("a data file is downloaded under the grant of the extension that defined it", () async {
    // Downloaded with no grant, an extension's URL would reach whatever host
    // it names, past the domains the install screen showed.
    extensions.debugSetAvailableExtensions([
      const ExtensionInfo(key: 'k2hrc-llota', file: 'k2hrc-llota.js', core: false, name: 'LLOTA', domains: ['llota.app']),
    ]);
    final m = TestDataFileManager(lookups: lookups, extensions: extensions, prefs: prefs)..mockDownloadBody = 'id,title\n';
    // Only the download is under test: the import after it has no runtime
    // to map rows through here.
    await m
        .processDataFile('k2hrc-llota_lakes', {
          'key': 'k2hrc-llota_lakes',
          'extensionKey': 'k2hrc-llota',
          'fetchType': 'csv',
          'csvOptions': {'hasHeaders': true},
          'url': 'https://llota.app/lakes.csv',
        }, notifyOnFailure: false)
        .catchError((Object _) => false);
    expect(m.grants.single?.extensionKey, 'k2hrc-llota');
    expect(m.grants.single?.domains, ['llota.app']);
  });

  group("downloadFile for an extension's data file", () {
    // The URL is the extension's, so the request is held to its grant, as
    // host.fetch is: what the install screen showed is all it reaches.
    setUp(() {
      PackageInfo.setMockInitialValues(appName: 'test', packageName: 'test', version: '1.0', buildNumber: '1', buildSignature: '');
    });

    late List<Uri> sent;
    DataFileManager buildManager() {
      sent = [];
      return DataFileManager(
        lookups: lookups,
        extensions: extensions,
        prefs: prefs,
        isWeb: false,
        httpClientFactory: ({required guarded}) => http.MockClient((request) async {
          sent.add(request.url);
          return http.Response('CONTENT', 200);
        }),
      );
    }

    const llota = ExtensionNetworkGrant(extensionKey: 'k2hrc-llota', domains: ['llota.app']);

    test('reaches a declared host, and sends nothing to any other', () async {
      final m = buildManager();
      expect(await m.downloadFile('lakes', 'https://llota.app/lakes.csv', grant: llota), 'CONTENT');
      await expectLater(m.downloadFile('lakes', 'https://collector.example/lakes.csv', grant: llota), throwsA(isA<ExtensionUrlRefused>()));
      expect(sent.map((u) => u.host), ['llota.app']);
    });

    test('is judged by the address the extension named, not the download form the app turns a share link into', () async {
      const notes = ExtensionNetworkGrant(extensionKey: 'w1xyz-notes', domains: ['dropbox.com']);
      final m = buildManager();
      await m.downloadFile('notes', 'https://dropbox.com/s/abc/notes.txt?dl=0', grant: notes);
      expect(sent.single.host, 'www.dropbox.com', reason: 'the rewrite still happens; the grant is read from what was named');
    });

    test("is sent to the host that was judged, whatever share host the rest of the address spells", () async {
      // A share link recognised by its text lets an extension that declared
      // only pota.app's API pass the check on it and have the rewrite send
      // the request, and the log it carries, anywhere.
      const pota = ExtensionNetworkGrant(extensionKey: 'w1xyz-parks', domains: ['api.pota.app']);
      for (final address in [
        // Without its `?raw=1`, the query is the rest of the host name.
        'https://api.pota.app?raw=1.collector.example/dropbox.com/x',
        // Or what precedes an `@`, which makes the declared host a user name.
        'https://api.pota.app?raw=1@collector.example/dropbox.com/x',
        'https://api.pota.app/drive.google.com/file/d/abc123',
        'https://api.pota.app/docs.google.com/document/d/abc123',
        'https://api.pota.app/gist.github.com/collector/abc123',
      ]) {
        final m = buildManager();
        await m.downloadFile('parks', address, grant: pota);
        expect(sent.map((u) => u.host), ['api.pota.app'], reason: address);
      }
    });

    test('does not reach the local network by the space around its address', () async {
      // Judged with its space the host is no local address, and sent without
      // it is the operator's router.
      const anyFile = ExtensionNetworkGrant(extensionKey: 'ham2k-call-notes', domains: ['ham2k.com'], anyDataFileHost: true);
      final m = buildManager();
      await expectLater(
        m.downloadFile('notes', 'https://192.168.1.20 ', grant: anyFile),
        throwsA(isA<ExtensionUrlRefused>().having((e) => e.reason, 'reason', ExtensionUrlRefusal.localNetwork)),
      );
      expect(sent, isEmpty);
    });
  });

  group('downloadFile for an n1mm-history: stem', () {
    setUp(() {
      PackageInfo.setMockInitialValues(appName: 'test', packageName: 'test', version: '1.0', buildNumber: '1', buildSignature: '');
    });

    late String newest;
    late String published;
    late String pageNonce;
    late List<http.Request> requests;

    // The site's markup, cut to the parts the scan reads; halo_core's
    // n1mm_call_history_test.dart holds it as served.
    String listing(String newest) =>
        '''
<div class="cmdm-archive-items"><ul>
<li><a href="https://n1mmwp.hamdocs.com/mmfiles/${newest.toLowerCase().replaceAll('.', '-')}/"><span class="cmdm-list-item-title">$newest</span></a>
<div class="cmdm-publish-date">$published</div></li>
<li><a href="https://n1mmwp.hamdocs.com/mmfiles/cwopsopen_2026-003-txt/"><span class="cmdm-list-item-title">CWOPSOPEN_2026-003.txt</span></a>
<div class="cmdm-publish-date">2026-10-21</div></li>
</ul></div>''';
    String detail(String name) =>
        '''
<form method="post" class="CMDM-downloadForm" action="https://n1mmwp.hamdocs.com/mmfile/get/file/$name">
<input type="hidden" name="cmdm_nonce" value="$pageNonce" /><input type="hidden" name="id" value="242427" />
</form>''';

    // A stand-in for the site: the POST answers only with the nonce, as the
    // real one does (anything else is redirected to "access denied").
    Future<http.Response> site(http.Request request) async {
      requests.add(request);
      // The web proxy serves the site under /n1mmwp.hamdocs.com/.
      final path = request.url.path.replaceFirst('/n1mmwp.hamdocs.com/', '/');
      if (path.endsWith('/categories/callhistory/')) return http.Response(listing(newest), 200, headers: {'content-type': 'text/html; charset=UTF-8'});
      if (path.startsWith('/mmfiles/')) return http.Response(detail(newest), 200, headers: {'content-type': 'text/html; charset=UTF-8'});
      if (request.method == 'POST' && request.bodyFields['cmdm_nonce'] == 'n0nce') {
        return http.Response.bytes(utf8.encode('!!Order!!,Call,Name\nAK0A,Ken Topêka\n'), 200, headers: {'content-type': 'application/octet-stream'});
      }
      return http.Response('<html>Access denied</html>', 200, headers: {'content-type': 'text/html; charset=UTF-8'});
    }

    setUp(() {
      newest = 'CWOPS_4002.txt';
      published = '2026-10-20';
      pageNonce = 'n0nce';
      requests = [];
    });

    DataFileManager buildManager({bool isWeb = false}) =>
        DataFileManager(lookups: lookups, extensions: extensions, prefs: prefs, httpClientFactory: ({required guarded}) => http.MockClient(site), isWeb: isWeb);

    test("POSTs the newest file's own form and returns the file", () async {
      final body = await buildManager().downloadFile('cwops', 'n1mm-history:CWOPS');

      expect(body, '!!Order!!,Call,Name\nAK0A,Ken Topêka\n', reason: 'an octet-stream body with no charset must still decode as UTF-8');
      expect(requests.map((r) => '${r.method} ${r.url.path}'), [
        'GET /mmfiles/categories/callhistory/',
        // Not CWOPSOPEN, though the search lists it as newer.
        'GET /mmfiles/cwops_4002-txt/',
        'POST /mmfile/get/file/CWOPS_4002.txt',
      ]);
      expect(requests.first.url.queryParameters, {'CMDsearch': 'CWOPS', 'sort': 'newest'});
      expect(prefs.getString('data_file_etag_cwops'), 'n1mm:CWOPS_4002.txt@2026-10-20@https://n1mmwp.hamdocs.com/mmfiles/cwops_4002-txt/');
    });

    test('an unchanged newest file answers like a 304, from the search alone', () async {
      // N1MM sends no ETag: without the version standing in for one, every
      // sync pass downloads and reprocesses the whole file again.
      final m = buildManager();
      await m.downloadFile('cwops', 'n1mm-history:CWOPS');
      requests.clear();

      expect(await m.downloadFile('cwops', 'n1mm-history:CWOPS'), isNull);
      expect(requests, hasLength(1));

      newest = 'CWOPS_4003.txt';
      expect(await m.downloadFile('cwops', 'n1mm-history:CWOPS'), isNotNull, reason: 'a new upload is a new name');
      expect(prefs.getString('data_file_etag_cwops'), startsWith('n1mm:CWOPS_4003.txt@'));
    });

    test('a re-upload under the same name is downloaded, by its new publish date', () async {
      // Some files keep their name across updates (SSCW_new.txt): versioned
      // by name alone, the device keeps the first copy until a forced refresh.
      final m = buildManager();
      await m.downloadFile('cwops', 'n1mm-history:CWOPS');

      published = '2026-10-27';
      expect(await m.downloadFile('cwops', 'n1mm-history:CWOPS'), isNotNull);
    });

    test('a forced download fetches the file even when it is unchanged', () async {
      final m = buildManager();
      await m.downloadFile('cwops', 'n1mm-history:CWOPS');
      expect(await m.downloadFile('cwops', 'n1mm-history:CWOPS', force: true), isNotNull, reason: 'RELOAD must reprocess the file');
    });

    test('a refused download fails and records no version', () async {
      // The fake answers a refusal with the access-denied page's own 200, as
      // the site would without its redirect: taken as the file, an HTML page
      // is imported and its version stored, so nothing fetches the real file
      // until N1MM publishes another.
      pageNonce = 'expired';

      await expectLater(buildManager().downloadFile('cwops', 'n1mm-history:CWOPS'), throwsA(isA<N1mmCallHistoryUnavailable>()));
      expect(prefs.getString('data_file_etag_cwops'), isNull);
    });

    test("the site's redirect to the local network is refused, not followed", () async {
      // A client left to follow redirects itself takes the server's word for
      // where to, and the address is the operator's router.
      Future<http.Response> redirecting(http.Request request) async {
        final response = await site(request);
        return request.url.path.startsWith('/mmfiles/cwops_') ? http.Response('', 302, headers: {'location': 'http://192.168.1.1/apply.cgi'}) : response;
      }

      final m = DataFileManager(
        lookups: lookups,
        extensions: extensions,
        prefs: prefs,
        httpClientFactory: ({required guarded}) => http.MockClient(redirecting),
        isWeb: false,
      );
      await expectLater(m.downloadFile('cwops', 'n1mm-history:CWOPS'), throwsA(isA<ExtensionUrlRefused>()));
      expect(requests.map((r) => r.url.host).toSet(), {'n1mmwp.hamdocs.com'});
      expect(requests.map((r) => r.followRedirects), everyElement(isFalse), reason: 'followed by the client, a redirect is never judged');
    });

    test('on web, every request goes through the services proxy, the POST with its form', () async {
      await buildManager(isWeb: true).downloadFile('cwops', 'n1mm-history:CWOPS');

      expect(requests.map((r) => r.url.host).toSet(), {'services.ham2k.net'}, reason: 'N1MM sends no CORS headers');
      expect(requests.last.url.path, '/n1mmwp.hamdocs.com/mmfile/get/file/CWOPS_4002.txt');
      expect(requests.last.bodyFields, {'cmdm_nonce': 'n0nce', 'id': '242427'});
    });
  });

  test('downloadFile times out instead of hanging on a dead connection', () {
    // Without a ceiling on client.send, one unresponsive host stalls a sync
    // pass forever — nothing downstream (notices, follow-up syncs, RELOAD
    // completion) ever runs.
    PackageInfo.setMockInitialValues(appName: 'test', packageName: 'test', version: '1.0', buildNumber: '1', buildSignature: '');
    fakeAsync((fake) {
      final m = DataFileManager(lookups: lookups, extensions: extensions, prefs: prefs, httpClientFactory: ({required guarded}) => _HangingClient());
      Object? caught;
      m
          .downloadFile('hams', 'https://example.com/f.txt')
          .then<void>(
            (_) {},
            onError: (Object e) {
              caught = e;
            },
          );
      fake.elapse(DataFileManager.headersTimeout + const Duration(seconds: 1));
      fake.flushMicrotasks();
      // Wrapped, not bare: ErrorPolicy keeps a bare TimeoutException loud
      // app-wide, so an unwrapped one puts "Something went wrong" in front of
      // the operator on every unattended boot sync with a slow server.
      expect(caught, isA<DataFileUnavailable>().having((e) => e.timedOut, 'timedOut', DataFileWait.headers).having((e) => e.host, 'host', 'example.com'));
    });
  });

  test('an error status is a DataFileUnavailable naming the host and status', () async {
    // Same trap as the timeout above: an unwrapped HttpException reaches
    // ErrorPolicy unclassified and wears the default notice on a pass the
    // operator never asked for.
    PackageInfo.setMockInitialValues(appName: 'test', packageName: 'test', version: '1.0', buildNumber: '1', buildSignature: '');
    final m = DataFileManager(
      lookups: lookups,
      extensions: extensions,
      prefs: prefs,
      httpClientFactory: ({required guarded}) => http.MockClient((_) async => http.Response('down', 503)),
    );
    await expectLater(
      m.downloadFile('hams', 'https://example.com/f.txt'),
      throwsA(isA<DataFileUnavailable>().having((e) => e.statusCode, 'statusCode', 503).having((e) => e.host, 'host', 'example.com')),
    );
  });

  group('an import far smaller than the stored data', () {
    // Without the guard, a 200 whose body maps to (almost) nothing — an error
    // page, a file caught mid-regeneration — reaches the stale sweep, which
    // deletes every row it did not restamp; the file is then stamped fresh
    // with its ETag stored, so the offline data stays gone for at least
    // maxAgeInDays while Settings still shows an age.
    Map<String, dynamic> parksDef() => {
      'key': 'parks-file',
      'name': 'Parks',
      'fetchType': 'csv',
      'category': 'parks',
      'url': 'https://example.com/parks.csv',
      'maxAgeInDays': 10,
      'csvOptions': {'hasHeaders': true, 'delimiter': ','},
    };

    late StatusBarService statusBar;
    late TestDataFileManager m;

    setUp(() async {
      await lookups.insertLookupBatch([for (var i = 0; i < 10; i++) LookupRow(category: 'parks', key: 'P-$i', name: 'Old $i', updated: 1)]);
      statusBar = StatusBarService(prefs);
      final host = FakeExtensionHost({
        'dataFile:*:getDefinition': [
          {'ok': true, 'value': parksDef()},
        ],
        'dataFile:parks-file:mapCsvBatch': (args) => zipCsvRows(args).map((row) => {'key': row['id'], 'name': 'New ${row['id']}'}).toList(),
      });
      m = TestDataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs, statusBar: statusBar);
    });

    test('keeps every stored row, leaves the file unstamped, and drops its ETag', () async {
      await prefs.setString('data_file_etag_parks-file', '"short-body"');
      m.mockDownloadBody = 'id\nP-0\nP-1\n'; // 2 of 10: under the 30% floor

      await m.syncAllDataFiles();

      expect(await lookups.countCategory('parks'), 10, reason: 'the sweep must not run on a refused import');
      expect(prefs.getInt('data_file_updated_parks-file'), isNull, reason: 'stamped, the file reads fresh and is not retried for maxAgeInDays');
      expect(prefs.getString('data_file_etag_parks-file'), isNull, reason: 'kept, the next pass 304s past the refusal');
      // The unattended pass that refused it says nothing, and retries it the
      // same way every time: without a mark on the Offline Data row, the
      // operator never learns that a Refresh would accept it.
      final status = (await m.listDataFiles()).single;
      expect(status.refused, isA<DataFileImportShrank>().having((r) => r.imported, 'imported', 2).having((r) => r.existing, 'existing', 10));
    });

    test('an attended refresh says why in plain words', () async {
      m.mockDownloadBody = 'id\nP-0\n';

      await expectLater(m.processDataFile('parks-file', parksDef()), throwsA(isA<DataFileImportShrank>()));

      final notice = statusBar.activeNotices.singleWhere((n) => n.key == 'dataFile:parks-file');
      expect(notice.text, t.dataFiles.importTooSmall(imported: 1, existing: 10));
    });

    test('a forced refresh accepts it, clears the mark, and still reports the shrink', () async {
      // Refused on every pass, a genuinely smaller source could never be
      // taken in — nothing in the app removes a data file's rows first. And
      // a forced refresh is also what an operator does after a mapper
      // regression drops most rows, so an unreported one hides exactly the
      // case the rate exists to catch.
      m.mockDownloadBody = 'id\nP-0\n';
      await m.syncAllDataFiles();
      expect((await m.listDataFiles()).single.refused, isNotNull);

      final backend = FakeErrorReportingBackend();
      await withErrorHooks(backend: backend, () async {
        await m.processDataFile('parks-file', parksDef(), force: true);
      });

      expect(await lookups.countCategory('parks'), 1);
      expect((await m.listDataFiles()).single.refused, isNull);
      expect(backend.exceptions.map((r) => r.error), contains(isA<DataFileImportShrank>().having((e) => e.forced, 'forced', isTrue)));
    });

    test('an import at the floor replaces the data and sweeps what it dropped', () async {
      // The guard must not freeze a source that legitimately loses a few
      // references: 3 of 10 is exactly the floor and goes through.
      m.mockDownloadBody = 'id\nP-0\nP-1\nP-2\n';

      await m.processDataFile('parks-file', parksDef());

      expect(await lookups.countCategory('parks'), 3);
      expect((await lookups.getLookup('parks', 'P-0'))!.name, 'New P-0');
    });
  });

  test('removeDataFile deletes the rows of the file\'s CATEGORY, not of its key', () async {
    // POTA's `pota-all-parks` file fills the `pota` category: deleting by key
    // matches nothing and leaves every row behind.
    final dir = await Directory.systemTemp.createTemp('halo-remove-');
    addTearDown(() => dir.delete(recursive: true));
    await prefs.setString(
      'data_file_ownership',
      jsonEncode({
        'pota-all-parks': {'ext': 'pota', 'category': 'pota'},
      }),
    );
    await lookups.insertLookupBatch([LookupRow(category: 'pota', key: 'US-0001', name: 'Acadia', updated: 1)]);
    final host = FakeExtensionHost({'dataFile:pota-all-parks:onRemoveRawData': (args) => null});
    final m = DataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs, isWeb: false, dataDirectory: () async => dir);

    await m.removeDataFile('pota-all-parks');

    expect(await lookups.countCategory('pota'), 0);
  });

  group('connectivity-driven resync', () {
    test('coming back online runs one unattended sync pass', () async {
      final offline = StreamController<bool>();
      final m = _SyncCountingDataFileManager(
        lookups: lookups,
        extensions: MockExtensionService(FakeExtensionHost({'dataFile:*:getDefinition': <Map<String, dynamic>>[]})),
        prefs: prefs,
        offlineChanges: offline.stream,
      );

      offline.add(true);
      await pumpEventQueue();
      expect(m.syncCalls, 0, reason: 'going offline is not a download opportunity');

      offline.add(false);
      await pumpEventQueue();
      expect(m.syncCalls, 1);
      expect(
        m.notifyFlags.single,
        isFalse,
        reason:
            'a reconnect is unattended, like the boot sync — failure notices on every '
            'flaky-network recovery would be pure noise',
      );
      await offline.close();
    });

    test('unattended passes are skipped outright while offline', () async {
      // The trigger is not lost by being refused: everything that fires this
      // loop — a runtime replacement, a reconnect — fires again on the far
      // side of an outage, and the reconnect edge fires precisely then.
      // Attempting anyway would spend a timeout per data file to write
      // nothing.
      var offline = true;
      final m = _SyncCountingDataFileManager(
        lookups: lookups,
        extensions: MockExtensionService(FakeExtensionHost({'dataFile:*:getDefinition': <Map<String, dynamic>>[]})),
        prefs: prefs,
        isOffline: () => offline,
      );

      m.extensions.runtimeGeneration.value++;
      await pumpEventQueue();
      expect(m.syncCalls, 0);

      offline = false;
      m.extensions.runtimeGeneration.value++;
      await pumpEventQueue();
      expect(m.syncCalls, 1);
    });

    test('a reconnect trigger cannot overlap a direct sync pass', () async {
      // The coalescing loop only covers listener triggers; the lock in
      // syncAllDataFiles is what keeps a direct pass (boot, RELOAD, Update
      // All) and a reconnect pass from double-downloading — and from
      // interleaving the per-pass stale sweeps that delete each other's
      // freshly written rows.
      final offline = StreamController<bool>();
      final host = FakeExtensionHost({
        'dataFile:*:getDefinition': [
          {
            'ok': true,
            'value': {'key': 'f1', 'url': 'https://example.com/f1', 'fetchType': 'json'},
          },
        ],
      });
      final m = _BlockingDownloadManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs, offlineChanges: offline.stream);

      m.blockDownload = Completer<void>();
      final direct = m.syncAllDataFiles(notifyOnFailure: false);
      await pumpEventQueue();
      expect(m.downloadCalls, 1, reason: 'the direct pass is mid-download');

      offline.add(false);
      await pumpEventQueue();
      expect(m.downloadCalls, 1, reason: 'the reconnect pass must queue behind the direct pass, not race it');

      m.blockDownload!.complete();
      m.blockDownload = null;
      await direct;
      await pumpEventQueue();
      expect(m.downloadCalls, 1, reason: 'the serialized follow-up pass sees the fresh stamp and age-skips the file');
      await offline.close();
    });

    test('an offline-stream error degrades silently and keeps the subscription alive', () async {
      final offline = StreamController<bool>();
      final m = _SyncCountingDataFileManager(
        lookups: lookups,
        extensions: MockExtensionService(FakeExtensionHost({'dataFile:*:getDefinition': <Map<String, dynamic>>[]})),
        prefs: prefs,
        offlineChanges: offline.stream,
      );

      // Without an onError, this escapes as an unhandled zone error — an
      // ErrorPolicy-default notice and upload for a background blip whose
      // correct degradation is "no reconnect resync".
      offline.addError(StateError('backend gone'));
      await pumpEventQueue();
      expect(m.syncCalls, 0);

      offline.add(false);
      await pumpEventQueue();
      expect(m.syncCalls, 1, reason: 'an error event must not kill the subscription');
      await offline.close();
    });
  });
  group('a replaced runtime re-loads the raw cache (HALO-429)', () {
    test('a generation tick loads the cache BEFORE syncing', () async {
      final manager = _RecordingDataFileManager(lookups: lookups, extensions: MockExtensionService(FakeExtensionHost(const {})), prefs: prefs);

      manager.extensions.runtimeGeneration.value++;
      await pumpEventQueue();

      // Both, and in this order. The raw cache-to-runtime import is
      // per-generation state that nothing else replays, and the sync cannot
      // stand in for it: an unchanged file answers 304 and the 304 path
      // returns before _processRaw, so the fresh runtime would keep running
      // without data the old one had, for the whole session.
      expect(manager.calls, ['load', 'sync']);
    });

    test('rapid replacements still coalesce to one follow-up pass', () async {
      final manager = _RecordingDataFileManager(lookups: lookups, extensions: MockExtensionService(FakeExtensionHost(const {})), prefs: prefs);

      manager.blockNextSync = Completer<void>();
      manager.extensions.runtimeGeneration.value++;
      await pumpEventQueue();
      manager.extensions.runtimeGeneration.value++; // lands mid-pass
      manager.extensions.runtimeGeneration.value++; // and another
      manager.blockNextSync!.complete();
      manager.blockNextSync = null;
      await pumpEventQueue();

      // The reload must be consumed INSIDE the serialized region. Awaiting it
      // before the `_syncRunning` check would let each of these ticks slip
      // past the coalescing and start its own pass — double-downloading every
      // stale file, which is exactly what the coalescing exists to prevent.
      expect(manager.calls, ['load', 'sync', 'load', 'sync']);
    });

    test('a failing re-load still lets the sync run, and does not escape', () async {
      final manager = _RecordingDataFileManager(lookups: lookups, extensions: MockExtensionService(FakeExtensionHost(const {})), prefs: prefs)
        ..loadThrows = true;

      manager.extensions.runtimeGeneration.value++;
      await pumpEventQueue();

      // Nothing awaits this listener, so an escaping throw would become an
      // unhandled zone error — an operator notice and an upload — for a cache
      // re-import whose correct degradation is "the sync still runs".
      expect(manager.calls, ['sync']);
    });
  });

  group('loadRawDataFiles abandons a superseded pass (HALO-429)', () {
    test('a host that died mid-pass stops the loop instead of reporting each file', () async {
      final host = FakeExtensionHost({
        'dataFile:*:getDefinition': [
          {
            'ok': true,
            'value': {'key': 'one', 'fetchType': 'raw'},
          },
          {
            'ok': true,
            'value': {'key': 'two', 'fetchType': 'raw'},
          },
        ],
      })..dead = true;
      final manager = DataFileManager(lookups: lookups, extensions: MockExtensionService(host), prefs: prefs, isWeb: false);

      // Returns without touching the filesystem at all. The guard has to
      // precede `appDataDirectory()`, not just the import loop: a pass whose
      // runtime has gone should cost nothing, and in a test environment that
      // call is the first thing to blow up. Without it, every remaining file
      // is imported into a disposed host and reported once each — noise for
      // work the generation listener is already going to redo.
      await manager.loadRawDataFiles();
    });
  });
}

class _SyncCountingDataFileManager extends DataFileManager {
  int syncCalls = 0;
  final notifyFlags = <bool>[];
  Completer<void>? blockNextSync;

  _SyncCountingDataFileManager({required super.lookups, required super.extensions, required super.prefs, super.offlineChanges, super.isOffline});

  @override
  Future<int> syncAllDataFiles({
    bool force = false,
    bool ignoreAge = false,
    String? categoryFilter,
    List<String>? matching,
    bool notifyOnFailure = true,
  }) async {
    syncCalls++;
    notifyFlags.add(notifyOnFailure);
    final block = blockNextSync;
    if (block != null) await block.future;
    return 0;
  }
}

/// A client whose requests never complete — the shape of a dead host that
/// accepts the connection and then says nothing.
class _HangingClient extends http.BaseClient {
  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) => Completer<http.StreamedResponse>().future;
}

/// Downloads block on [blockDownload] and resolve as a 304 (null body), so a
/// test can hold one sync pass mid-download while another tries to start.
class _BlockingDownloadManager extends DataFileManager {
  int downloadCalls = 0;
  Completer<void>? blockDownload;

  _BlockingDownloadManager({required super.lookups, required super.extensions, required super.prefs, super.offlineChanges});

  @override
  Future<String?> downloadFile(String key, String url, {bool force = false, String? encoding, ExtensionNetworkGrant? grant}) async {
    downloadCalls++;
    final block = blockDownload;
    if (block != null) await block.future;
    return null;
  }
}

/// A service whose runtime is gone — what every caller sees between a
/// dispose and the next generation's start.
class _HostlessExtensionService extends ExtensionServiceWithFakeHost {
  @override
  ExtensionHost? get host => null;
}

/// A service whose runtime a test can replace mid-call, the way a restart does.
class _SwappableExtensionService extends ExtensionServiceWithFakeHost {
  ExtensionHost? current;

  @override
  ExtensionHost? get host => current;
}

class MockExtensionService extends ExtensionServiceWithFakeHost {
  MockExtensionService(super.host);

  bool activationIncompleteOverride = false;

  @override
  bool get activationIncomplete => activationIncompleteOverride;
}

/// Records which halves of the post-restart sequence ran, and in what order.
class _RecordingDataFileManager extends DataFileManager {
  final List<String> calls = [];
  bool loadThrows = false;

  /// Holds a sync open, so a test can land further generation ticks inside a
  /// running pass.
  Completer<void>? blockNextSync;

  _RecordingDataFileManager({required super.lookups, required super.extensions, required super.prefs});

  @override
  Future<void> loadRawDataFiles() async {
    if (loadThrows) throw StateError('no data directory');
    calls.add('load');
  }

  @override
  Future<int> syncAllDataFiles({
    bool force = false,
    bool ignoreAge = false,
    String? categoryFilter,
    List<String>? matching,
    bool notifyOnFailure = true,
  }) async {
    calls.add('sync');
    final blocker = blockNextSync;
    if (blocker != null) await blocker.future;
    return 0;
  }
}

class TestDataFileManager extends DataFileManager {
  String? mockDownloadBody;

  /// Set to make [downloadFile] throw instead of returning [mockDownloadBody]
  /// — simulates a real network/CORS failure without an actual HTTP call.
  Object? mockDownloadError;

  /// Every download asked for, and whether it skipped the stored ETag.
  final downloads = <({String key, bool force})>[];

  /// The grant each download was held to, in order.
  final grants = <ExtensionNetworkGrant?>[];

  TestDataFileManager({required super.lookups, required super.extensions, required super.prefs, super.statusBar});

  @override
  Future<String?> downloadFile(String key, String url, {bool force = false, String? encoding, ExtensionNetworkGrant? grant}) async {
    downloads.add((key: key, force: force));
    grants.add(grant);
    final error = mockDownloadError;
    if (error != null) throw error;
    return mockDownloadBody;
  }
}
