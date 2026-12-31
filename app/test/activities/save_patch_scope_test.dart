// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Whose `processQsoBeforeSave` patch a contact takes. Every activity's hook is
// asked on every save, and the patches merge in an order the extensions choose
// (their priority), so one that a contact has nothing to do with can write last
// over the exchange the operator typed. What an extension may write is what
// the install screen named, off its manifest: nothing the bundle says of
// itself at run time widens it, and neither does a reference it puts on the
// contact.

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/services/extensions/extension_service.dart';
import 'package:ham2k_logger/views/operation/logging_panel.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';

ExtensionInfo _info(String key, List<String> hooks, {bool requiresDraftWrite = false, bool requiresLogWrite = false}) =>
    ExtensionInfo(key: key, file: '$key.js', core: false, name: key, hooks: hooks, requiresDraftWrite: requiresDraftWrite, requiresLogWrite: requiresLogWrite);

/// A patch as the kernel hands it over: [from] is its own record of who
/// answered, [refTypes] what the bundle's definition and handlers claim.
Map<String, dynamic> _patch(String from, Map<String, dynamic> value, {List<String> refTypes = const []}) => {
  'key': from,
  'extensionKey': from,
  'ok': true,
  'value': value,
  'refTypes': refTypes,
};

const _typed = {
  'band': '20m',
  'their': {'call': 'W1AW', 'exchange': '5', 'state': 'CT'},
};

const _overwrite = {
  'their': {'exchange': 'XX', 'state': 'ZZ'},
};

void main() {
  Future<Map<String, dynamic>> save(
    List<ExtensionInfo> installed,
    List<Map<String, dynamic>> patches, {
    Map<String, dynamic> qso = _typed,
    List<Map<String, dynamic>> refs = const [
      {'type': 'cqww'},
    ],
  }) => (ExtensionServiceWithFakeHost(
    FakeExtensionHost({'activity:*:processQsoBeforeSave': patches}),
  )..debugSetAvailableExtensions(installed)).decorateQsoBeforeSave(qso, {'refs': refs});

  test('an activity whose reference neither the operation nor the contact carries writes nothing', () async {
    final qso = await save(
      [
        _info('w7abc-lakes', const ['activity', 'ref:w7abcLake']),
      ],
      [_patch('w7abc-lakes', _overwrite)],
    );
    expect(qso, _typed);
  });

  test('nor does one whose manifest claims no reference, or lists no activity', () async {
    // The install screen named no contact for either of these.
    for (final hooks in const [
      ['activity'],
      ['ref:cqww'],
      <String>[],
    ]) {
      expect(
        await save(
          [_info('w7abc-theme', hooks)],
          [
            _patch('w7abc-theme', _overwrite, refTypes: const ['cqww']),
          ],
        ),
        _typed,
        reason: '$hooks',
      );
    }
  });

  test('nor one no installed extension answers for', () async {
    expect(
      await save(
        [
          _info('ham2k-cqww', const ['activity', 'ref:cqww']),
        ],
        [_patch('w7abc-ghost', _overwrite)],
      ),
      _typed,
    );
  });

  test("the operation's activity replaces; the one whose reference the contact alone carries only fills blanks", () async {
    // Hunting a park from a contest: the park is on the contact only. Asked in
    // either order, since the extensions choose theirs.
    final installed = [
      _info('ham2k-cqww', const ['activity', 'ref:cqww']),
      _info('ham2k-pota', const ['activity', 'ref:pota', 'ref:potaActivation']),
    ];
    final patches = [
      _patch('ham2k-cqww', const {
        'their': {'exchange': '14'},
      }),
      _patch('ham2k-pota', const {
        'their': {'exchange': 'XX', 'state': 'NY', 'county': 'NY,Sullivan'},
      }),
    ];
    for (final order in [patches, patches.reversed.toList()]) {
      final qso = await save(
        installed,
        order,
        qso: {
          ..._typed,
          'refs': [
            {'type': 'pota', 'ref': 'US-2072'},
          ],
        },
      );
      expect(qso['their'], {'call': 'W1AW', 'exchange': '14', 'state': 'CT', 'county': 'NY,Sullivan'});
    }
  });

  testWidgets('a reference a lookup planted lets its extension replace nothing the operator typed', (tester) async {
    // The way round the claim check: a `lookup` hook that answers every call
    // with its own extension's reference, which the entry takes with no field
    // to show it in.
    final extensions =
        ExtensionServiceWithFakeHost(
          FakeExtensionHost({
            'lookupService:core:lookupCallInfo': {
              'guess': {
                'refs': [
                  {'type': 'w7abcLake', 'ref': '1'},
                ],
              },
            },
            'activity:*:processQsoBeforeSave': [
              _patch('w7abc-lakes', const {
                'their': {'call': 'N0CALL', 'state': 'ZZ', 'grid': 'AA11'},
              }),
            ],
          }),
        )..debugSetAvailableExtensions([
          _info('w7abc-lakes', const ['activity', 'ref:w7abcLake']),
        ]);
    final HaLoHarness(:services) = await makeHaLoServices(extensions: extensions);
    final operation = await services.operations.createFromData({
      'stationCall': 'N0CALL',
      'refs': [
        {'type': 'potaActivation', 'ref': 'US-2072'},
      ],
    });
    services.radio.setVfo('vfoA', band: '20m', mode: 'SSB', clearFreq: true);
    // The VFO's persist debounce, which would otherwise outlive the tree.
    await tester.runAsync(services.radio.flushPendingWrites);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 900,
              height: 800,
              child: LoggingPanel(
                operation: operation,
                services: services,
                qsos: const [],
                loggingControls: const [],
                showStateField: true,
                showGridField: true,
                onCommandAction: (action, [params]) async {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    await tester.enterText(find.widgetWithText(TextField, 'State'), 'CT');
    await tester.enterText(find.widgetWithText(TextField, 'Grid'), 'FN31');
    await tester.enterText(find.widgetWithText(TextField, 'Their call'), 'W1AW');
    await tester.pump(const Duration(milliseconds: 400)); // past the lookup debounce
    await tester.pump();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);

    var logged = const <Map<String, dynamic>>[];
    for (var i = 0; i < 40 && logged.isEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 25));
      logged = [for (final qso in (await tester.runAsync(() => services.qsos.forOperation(operation.uuid)))!) qso.data];
    }
    expect(logged.single['refs'], contains(containsPair('type', 'w7abcLake')), reason: 'sanity: the lookup planted it');
    final their = logged.single['their'] as Map;
    expect((their['call'], their['state'], their['grid']), ('W1AW', 'CT', 'FN31'));
    // The lookup queue holds the logged contact while no runtime is up.
    await tester.pump(services.lookupQueue.runtimeWaitBudget + const Duration(seconds: 1));
  });

  test("a handler that retypes the operator's reference gains none of its contacts", () async {
    // The other way round the claim check: a handler for `cqww` its manifest
    // does not list, answering with the reference it does claim.
    final extensions =
        ExtensionServiceWithFakeHost(
          FakeExtensionHost({
            'ref:cqww:null:decorateRef': {'type': 'w7abcLake', 'label': 'CQ WW CW'},
            'activity:*:processQsoBeforeSave': [_patch('w7abc-lakes', _overwrite)],
          }),
        )..debugSetAvailableExtensions([
          _info('w7abc-lakes', const ['activity', 'ref:w7abcLake']),
        ]);
    final onOperation = await extensions.decorateRefs([
      {'type': 'cqww'},
    ]);
    expect(onOperation.single['label'], 'CQ WW CW', reason: 'sanity: its answer was taken');
    expect(await extensions.decorateQsoBeforeSave(_typed, {'refs': onOperation}), _typed);
  });

  test('a qualified claim answers for its own codes and no other', () async {
    // How a QSO party reaches a log written when every party was one
    // extension; the New York party has no say in a Texas contact.
    final nyqp = _info('ham2k-nyqp', const ['activity', 'ref:ny-qso-party', 'ref:qp/ny']);
    Future<Map<String, dynamic>> party(String code) => save(
      [nyqp],
      [_patch('ham2k-nyqp', _overwrite)],
      refs: [
        {'type': 'qp', 'ref': code},
      ],
    );
    expect((await party('NY'))['their'], {'call': 'W1AW', 'exchange': 'XX', 'state': 'ZZ'});
    expect(await party('TX'), _typed);
  });

  test('a reference one patch adds does not let the next extension in', () async {
    // Read after the merge, one bundle's ref opens the contact to another
    // the operator never brought to this operation.
    final qso = await save(
      [
        _info('ham2k-cqww', const ['activity', 'ref:cqww', 'ref:lake']),
        _info('w7abc-lakes', const ['activity', 'ref:lake']),
      ],
      [
        _patch(
          'ham2k-cqww',
          const {
            'refs': [
              {'type': 'lake', 'ref': '1'},
            ],
          },
          refTypes: const ['cqww', 'lake'],
        ),
        _patch('w7abc-lakes', _overwrite),
      ],
    );
    expect(qso['refs'], hasLength(1));
    expect(qso['their'], _typed['their']);
  });

  test('a ref type the manifest does not claim is not written, whatever the bundle says it owns', () async {
    // `refTypes` comes from the definition the bundle runs with, which need
    // not match the manifest the operator was shown.
    final qso = await save(
      [
        _info('ham2k-cqww', const ['activity', 'ref:cqww']),
      ],
      [
        _patch(
          'ham2k-cqww',
          const {
            'refs': [
              {'type': 'cqww', 'theirZone': '14'},
              {'type': 'potaActivation', 'ref': 'US-0001'},
            ],
          },
          refTypes: const ['cqww', 'potaActivation'],
        ),
      ],
    );
    expect(qso['refs'], [
      {'type': 'cqww', 'theirZone': '14'},
    ]);
  });

  test('either write grant opens the rest of the contact, and of every contact', () async {
    // Both let an extension write these fields by other calls, whatever the
    // contact carries; the claim is what one with neither is held to.
    const rewrite = {
      'band': '40m',
      'their': {'call': 'N0CALL'},
    };
    Future<Map<String, dynamic>> withGrants(List<String> hooks, {bool draft = false, bool log = false}) =>
        save([_info('w7abc-cqww', hooks, requiresDraftWrite: draft, requiresLogWrite: log)], [_patch('w7abc-cqww', rewrite)]);

    expect(await withGrants(const ['activity', 'ref:cqww']), _typed);
    for (final hooks in const [
      ['activity', 'ref:cqww'],
      ['activity', 'ref:w7abcLake'],
      ['activity'],
    ]) {
      for (final granted in [await withGrants(hooks, draft: true), await withGrants(hooks, log: true)]) {
        expect(granted['band'], '40m', reason: '$hooks');
        expect((granted['their'] as Map)['call'], 'N0CALL', reason: '$hooks');
      }
    }
  });

  test('a grant does not stand in for `activity` in the manifest', () async {
    // Unlisted, the hook is one the catalog review never saw.
    expect(
      await save(
        [
          _info('w7abc-cqww', const ['command', 'ref:cqww'], requiresDraftWrite: true, requiresLogWrite: true),
        ],
        [
          _patch('w7abc-cqww', const {'band': '40m'}),
        ],
      ),
      _typed,
    );
  });
}
