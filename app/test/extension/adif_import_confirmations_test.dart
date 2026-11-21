// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Confirmations from real loggers' files, read through the REAL runtime: the
// parser maps none, so the core ADIF extension's `import` interpreter is all
// that stands between a LoTW download and a log that says nothing was ever
// confirmed. The interpreter's rules are tested with the extension; what only
// this can catch is the crossing: the fields it declares reaching it, the
// file's header reaching it, and its answer landing on the right contact.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/services/adif_import_service.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/shipped_extensions.dart';

const _probe = '''
  globalThis.__halo.defineExtension({ key: 'probe', name: 'probe', version: '0.0.1', onActivation() {} });
''';

int _at(String iso) => DateTime.parse(iso).millisecondsSinceEpoch;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ExtensionService extensions;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    extensions = ExtensionService()..settings = await SettingsService.load();
    prepareExtensionServiceForTest(extensions);
    await extensions.setDevBundles({
      'probe': (source: _probe, info: const ExtensionInfo(key: 'probe', file: 'probe.js', source: ExtensionSource.dev, core: true, name: 'probe')),
    });
  });

  Future<List<Map<String, dynamic>?>> confirmationsIn(AdifLog log, String filename) async {
    final outcome = await AdifImportService(extensions.host).applyHooks(log.qsos, headers: log.headers, filename: filename);
    expect(outcome.degraded, isFalse, reason: 'failed: ${outcome.failedHooks}');
    return [for (final record in outcome.records) record.qso['qsl'] as Map<String, dynamic>?];
  }

  Future<List<Map<String, dynamic>?>> confirmationsOf(String sample) => confirmationsIn(
    parseAdifLog(const Utf8Decoder(allowMalformed: true).convert(File('../packages/halo_core/test/adif/samples/$sample').readAsBytesSync())),
    sample,
  );

  test("a LoTW download is confirmed on LoTW by LoTW's own stamp, and invents no paper card", () async {
    final qsl = await confirmationsOf('ki2d-lotw.adi');
    expect(qsl[5]!['lotw'], {'received': true, 'receivedOn': _at('2021-07-06T12:59:09Z'), 'sentOn': _at('2021-07-06T12:59:09Z')});
    expect(qsl[5]!['received'], isTrue);
    for (final confirmed in qsl) {
      expect(confirmed?.containsKey('qsl') ?? false, isFalse);
    }
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a LoTW download missing its header still invents no paper card, on any record', () async {
    const body = '<CALL:4>W1AW<QSO_DATE:8>20250201<QSL_RCVD:1>Y<QSLRDATE:8>20250201<EOR>';
    final qsl = await confirmationsIn(parseAdifLog('<ADIF_VER:5>3.1.4<PROGRAMID:4>LoTW\n$body$body'), 'lotw.adi');
    expect(qsl, [null, null]);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a QRZ download keeps its own, LoTW and paper confirmations apart', () async {
    // QRZ re-exports LoTW's dates alongside its own and the paper card's, so
    // this file is what proves the blocks are independent rather than one
    // winning.
    final qsl = await confirmationsOf('ki2d-qrz.adi');
    expect(qsl[5]!['qrz'], {'received': true, 'receivedOn': _at('2021-05-09T00:00:00Z'), 'id': '629033963'});
    expect(qsl[5]!['lotw'], {'received': true, 'receivedOn': _at('2021-05-10T00:00:00Z'), 'sentOn': _at('2021-05-10T00:00:00Z')});
    expect(qsl[5]!['qsl'], {'received': true, 'receivedOn': _at('2021-05-22T00:00:00Z'), 'sentOn': _at('2021-05-25T00:00:00Z')});
  }, timeout: const Timeout(Duration(seconds: 60)));

  test("every Club Log record is confirmed, its V's included", () async {
    final qsl = await confirmationsOf('ki2d-clublog.adi');
    expect(qsl, hasLength(14));
    expect(qsl.every((confirmed) => confirmed?['received'] == true), isTrue);
    expect((qsl[5]!['qsl'] as Map)['receivedOn'], _at('2020-09-04T00:00:00Z'));
  }, timeout: const Timeout(Duration(seconds: 60)));

  test("every LoTW confirmation in Station Master Pro's file keeps its date, in either shape it writes", () async {
    final lotw = [for (final confirmed in await confirmationsOf('ve9cf-smp.adi')) ?confirmed?['lotw'] as Map?];
    expect(lotw, isNotEmpty);
    expect(lotw.where((confirmation) => confirmation['receivedOn'] == null), isEmpty);
  }, timeout: const Timeout(Duration(seconds: 60)));
}
