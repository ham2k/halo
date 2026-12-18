// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `host.logQso`: an extension logging a contact on its own, as the Signals
// pane does on a 73. A logged contact is in the operator's log, so the
// grant the operator agreed to at install must hold at the call, and what
// reaches the operation must be a contact the log can hold.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart' show QsoChangeSource, nowMillis, qsoHistoryKey;
import 'package:halo_extension_host/halo_extension_host.dart' show ExtensionHostException;
import 'package:ham2k_logger/services/extensions/extension_info.dart';

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final logged = <({Map<String, dynamic> qso, String? operationUuid, String? set})>[];

  ExtensionServiceWithFakeHost harness({bool logWrite = true, bool draftWrite = false, bool front = true}) {
    final extensions = ExtensionServiceWithFakeHost(FakeExtensionHost({}));
    final infos = [
      ExtensionInfo(
        key: 'k1abc-ftx',
        file: 'k1abc-ftx.js',
        name: 'FTx',
        core: false,
        source: ExtensionSource.installed,
        requiresLogWrite: logWrite,
        requiresDraftWrite: draftWrite,
      ),
    ];
    extensions.debugSetAvailableExtensions(infos);
    extensions.radioCalls.allow(infos);
    extensions.onLogQso = front
        ? (qso, operationUuid, {set}) async {
            logged.add((qso: qso, operationUuid: operationUuid, set: set));
            return true;
          }
        : null;
    addTearDown(extensions.bandAnnotations.dispose);
    addTearDown(extensions.spotMarks.dispose);
    logged.clear();
    return extensions;
  }

  Future<dynamic> call(ExtensionServiceWithFakeHost extensions, Map<String, dynamic> rest) =>
      extensions.debugHandleHostCall('logQso', {'ns': 'k1abc-ftx', 'extensionKey': 'k1abc-ftx', ...rest});

  // The draft grant lets an extension fill the fields the operator then
  // logs; it is not consent to writing the log without them.
  test('is refused without requiresLogWrite, and logs nothing', () async {
    final extensions = harness(logWrite: false, draftWrite: true);
    await expectLater(
      call(extensions, {
        'qso': {
          'their': {'call': 'K1ABC'},
        },
      }),
      throwsA(isA<ExtensionHostException>().having((e) => '$e', 'message', contains('requiresLogWrite'))),
    );
    expect(logged, isEmpty);
  });

  // A contact with no start would sort nowhere in the log, and a frequency
  // logged moves no radio, so it needs no radio grant.
  test('logs the contact in the operation named, timed now when it gives no start', () async {
    final extensions = harness();
    final before = nowMillis();
    expect(
      await call(extensions, {
        'qso': {
          'their': {'call': 'K1ABC', 'sent': '-12', 'grid': 'FN42'},
          'our': {'sent': '-08'},
          'freq': 14074.0,
          'mode': 'FT8',
        },
        'operationUuid': 'op-1',
      }),
      {'logged': true},
    );
    final qso = logged.single.qso;
    expect(logged.single.operationUuid, 'op-1');
    expect(qso['startAtMillis'], inInclusiveRange(before, nowMillis()));
    expect(qso['their'], containsPair('call', 'K1ABC'));
    expect(qso['freq'], 14074.0);
    // Logged with no operator at the Log button, it says whose it is: with
    // no history it would read as one the operator logged.
    expect(qso[qsoHistoryKey], [QsoChangeSource.extension('k1abc-ftx').pendingOrigin()]);

    logged.clear();
    await call(extensions, {
      'qso': {
        'their': {'call': 'K1ABC'},
        'startAtMillis': 1700000000000,
      },
    });
    expect(logged.single.qso['startAtMillis'], 1700000000000, reason: 'a start the extension gives is kept');
  });

  test('a contact with no call, or a field of the wrong kind, is refused at the call and logs nothing', () async {
    final extensions = harness();
    for (final qso in <Object?>[
      {'mode': 'FT8'},
      {
        'their': {'call': '  '},
      },
      {
        'their': {'call': 'K1ABC'},
        'notes': 42,
      },
      'K1ABC',
    ]) {
      await expectLater(call(extensions, {'qso': qso}), throwsA(isA<FormatException>()), reason: '$qso');
    }
    expect(logged, isEmpty);
  });

  // A set dropped on the way logs radio B's contact as the keyboard's set's.
  test('carries the logging set named; one that is neither A nor B is refused and logs nothing', () async {
    final extensions = harness();
    final qso = {
      'their': {'call': '9A1A'},
    };
    await call(extensions, {'qso': qso, 'set': 'B'});
    expect(logged.single.set, 'B');
    await expectLater(call(extensions, {'qso': qso, 'set': 'C'}), throwsFormatException);
    expect(logged, hasLength(1));
  });

  // Nothing to log into must read as not logged: an extension told it was
  // would tell its operator the contact is in the log.
  test('with no operation in front, nothing is logged and the extension hears so', () async {
    expect(
      await call(harness(front: false), {
        'qso': {
          'their': {'call': 'K1ABC'},
        },
      }),
      {'logged': false},
    );
  });
}
