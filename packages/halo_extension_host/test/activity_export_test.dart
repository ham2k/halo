// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Activate two references at once and most programs are owed two logs, one
// claiming each (docs/design/activities.md §3.2); WWFF, through the SDK's
// `activityExportHook`, is the one pre-loaded here. POTA is the exception: its
// uploader reads the park fields as lists, so it is owed ONE file naming every
// park. This is a different axis from nfer_export_test.dart's split: that one
// multiplies RECORDS within a file by the parks the other station was at; this
// one multiplies FILES by the references you were at.
//
// Driven through the real runtime with both bundles, because the whole
// mechanism is `exportKey` round-tripping through the core and the activity
// delegating back to the `adif` extension inside the same kernel — a stub would
// prove neither.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_extension_host/halo_extension_host.dart';

import 'support/bundles.dart';

/// An extension whose `adifFields` answers every contact with [fields] (a JS
/// array literal), or throws when [fields] is null.
String _fieldsExtension(String key, {String? fields}) =>
    '''
__halo.defineExtension({
  key: '$key',
  name: '$key',
  version: '0.0.1',
  adifFieldsScope: 'always',
  onActivation: function (api) {
    api.registerHook('adifFields', { key: '$key', hook: {
      fieldsForOneQSO: async function () { ${fields == null ? "throw new Error('its table could not be read')" : 'return $fields'} },
    }})
  },
})
''';

void main() {
  requireBundles();

  Map<String, dynamic> operation(List<String> parks) => {
    'uuid': 'op',
    'stationCall': 'N0DEV',
    'title': 'Park run',
    'refs': [
      for (final park in parks) {'type': 'potaActivation', 'ref': park},
    ],
  };

  final qsos = [
    for (var i = 0; i < 3; i++)
      {
        'uuid': 'q$i',
        'our': {'call': 'N0DEV', 'sent': '59'},
        'their': {'call': 'W${i}ABC', 'sent': '59'},
        'band': '20m',
        'mode': 'SSB',
        'startAtMillis': DateTime.utc(2026, 7, 1, 12, i).millisecondsSinceEpoch,
      },
  ];

  Map<String, dynamic> wwffOperation(List<String> refs) => {
    ...operation(const []),
    'refs': [
      for (final ref in refs) {'type': 'wwffActivation', 'ref': ref},
    ],
  };

  Future<ExtensionHost> startHost() => sharedHost(['adif', 'ham2k-pota'], onHostCall: nullHostCall);
  // The WWFF tests share the host the mixed POTA and WWFF tests start, not
  // a host of their own: each kernel costs seconds to start.
  Future<ExtensionHost> startWwffHost() => sharedHost(['adif', 'ham2k-pota', 'ham2k-wwff'], onHostCall: nullHostCall);

  test('activating two references offers one export per reference', () async {
    final host = await startWwffHost();
    final options =
        (await host.invokeHook(
                  'export',
                  key: 'ham2k-wwff',
                  method: 'suggestExportOptions',
                  args: {
                    'operation': wwffOperation(['KFF-0001', 'KFF-0002']),
                    'qsos': qsos,
                  },
                  timeout: const Duration(seconds: 20),
                )
                as List)
            .cast<Map>();

    expect(options.length, 2);
    // The FORMAT leads the label: a reference activated on a contest weekend
    // offers several files for it, and the reference alone said nothing about
    // which of them a row was.
    expect(options.map((o) => o['label']), ['ADIF for WWFF KFF-0001', 'ADIF for WWFF KFF-0002']);
    // A stable kind groups the logs; distinct keys keep each one selectable.
    expect(options.map((o) => o['exportType']), ['wwffActivation-adif', 'wwffActivation-adif']);
    expect(options.map((o) => o['exportKey']), ['ham2k-wwff-adif:KFF-0001', 'ham2k-wwff-adif:KFF-0002']);
    // Distinct filenames, so two selected exports don't collide on disk.
    expect(options[0]['filename'], isNot(options[1]['filename']));
    // Declared so the core slices to segments where WWFF was actually running.
    expect(options.every((o) => o['refType'] == 'wwffActivation'), isTrue);
    // And which reference, so each file holds only that reference's segments.
    // Without it every reference's file is the whole log.
    expect(options.map((o) => o['ref']), ['KFF-0001', 'KFF-0002']);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('activating two parks offers POTA one file for both', () async {
    final host = await startHost();
    final options =
        (await host.invokeHook(
                  'export',
                  key: 'ham2k-pota',
                  method: 'suggestExportOptions',
                  args: {
                    'operation': operation(['US-0001', 'US-0002']),
                    'qsos': qsos,
                  },
                  timeout: const Duration(seconds: 20),
                )
                as List)
            .cast<Map>();

    // A file per park submits every contact once per park.
    expect(options.length, 1);
    expect(options.single['label'], 'ADIF for POTA US-0001, US-0002');
    expect(options.single['exportKey'], 'ham2k-pota-adif');
    // No `ref`, and a joined `templateData.ref` that names no single park:
    // either one naming a park would slice the file down to that park's
    // segments while its name claims both.
    expect(options.single['ref'], isNull);
    expect((options.single['templateData'] as Map)['ref'], 'US-0001,US-0002');
    expect(options.single['refType'], 'potaActivation');
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a per-park export requires a valid instance key', () async {
    final host = await startWwffHost();
    for (final key in [null, 'wwffActivation-adif', 'ham2k-sota-adif:KFF-0001']) {
      await expectLater(
        host.invokeHook(
          'export',
          key: 'ham2k-wwff',
          method: 'generateExport',
          args: {
            'operation': wwffOperation(['KFF-0001']),
            'qsos': qsos,
            'exportType': 'wwffActivation-adif',
            'exportKey': ?key,
          },
          timeout: const Duration(seconds: 20),
        ),
        throwsA(anything),
      );
    }
  });

  test('each file claims only its own reference', () async {
    final host = await startWwffHost();

    Future<String> generate(String exportKey) async {
      final result =
          await host.invokeHook(
                'export',
                key: 'ham2k-wwff',
                method: 'generateExport',
                args: {
                  'operation': wwffOperation(['KFF-0001', 'KFF-0002']),
                  'qsos': qsos,
                  'exportType': 'wwffActivation-adif',
                  'exportKey': exportKey,
                },
                timeout: const Duration(seconds: 20),
              )
              as Map;
      return result['content'] as String;
    }

    final first = await generate('ham2k-wwff-adif:KFF-0001');
    final second = await generate('ham2k-wwff-adif:KFF-0002');

    // Each file names its own reference and does NOT mention the other — that is
    // what makes it separately submittable.
    expect(first, contains('<MY_WWFF_REF:8>KFF-0001'));
    expect(first, isNot(contains('KFF-0002')));
    expect(second, contains('<MY_WWFF_REF:8>KFF-0002'));
    expect(second, isNot(contains('KFF-0001')));

    // Same contacts in both: you submit the whole log to each reference.
    for (final content in [first, second]) {
      expect('<EOR>'.allMatches(content).length, 3);
    }
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('POTA\'s one file names every park on every record', () async {
    final host = await startHost();
    final result =
        await host.invokeHook(
              'export',
              key: 'ham2k-pota',
              method: 'generateExport',
              args: {
                'operation': operation(['US-0001', 'US-0002']),
                'qsos': qsos,
                'exportType': 'potaActivation-adif',
                'exportKey': 'ham2k-pota-adif',
              },
              timeout: const Duration(seconds: 20),
            )
            as Map;
    final content = result['content'] as String;

    // Each contact once, claiming both parks: a record per park would submit
    // the contact to POTA once per park.
    expect('<EOR>'.allMatches(content).length, 3);
    expect('<MY_POTA_REF:15>US-0001,US-0002'.allMatches(content).length, 3);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('each file still claims only its own reference on a segmented log', () async {
    // The generator hands `adifFields` each contact's SEGMENT operation
    // (`ExportRequest.segments`), so filtering the base operation's refs down
    // to the one reference is not enough: a two-fer with one break anywhere in the
    // log — a grid change, a contest ending — would otherwise put the other
    // reference onto every record of this file.
    final host = await startWwffHost();
    final base = wwffOperation(['KFF-0001', 'KFF-0002']);
    final segments = [
      {'fromMillis': -1, 'operation': base},
      {
        'fromMillis': qsos[1]['startAtMillis'],
        'operation': {...base, 'grid': 'FN20aa'},
      },
    ];
    final result =
        await host.invokeHook(
              'export',
              key: 'ham2k-wwff',
              method: 'generateExport',
              args: {'operation': base, 'qsos': qsos, 'segments': segments, 'exportType': 'wwffActivation-adif', 'exportKey': 'ham2k-wwff-adif:KFF-0002'},
              timeout: const Duration(seconds: 20),
            )
            as Map;
    final content = result['content'] as String;

    expect('<MY_WWFF_REF:8>KFF-0002'.allMatches(content).length, 3, reason: 'every record, in both segments');
    expect(content, isNot(contains('KFF-0001')));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // A file uploaded to POTA is POTA's log. Activate a park that is also a
  // WWFF area and an export that asks every `adifFields` hook writes both
  // programs' MY_SIG pairs into every record — two SIG claims in one file,
  // leaving the receiving program to guess which is its. The core exporter
  // asks the hook whose export this IS and no other (`ExportRequest.
  // mainHandler`, app-polo's main handler).
  test('a POTA file carries no other program\'s fields, activated or hunted', () async {
    final host = await sharedHost(['adif', 'ham2k-pota', 'ham2k-wwff'], onHostCall: nullHostCall);
    final result =
        await host.invokeHook(
              'export',
              key: 'ham2k-pota',
              method: 'generateExport',
              args: {
                'operation': {
                  ...operation(['US-0001']),
                  'refs': [
                    {'type': 'potaActivation', 'ref': 'US-0001'},
                    {'type': 'wwffActivation', 'ref': 'KFF-0787'},
                  ],
                },
                'qsos': [
                  {
                    ...qsos.first,
                    'refs': [
                      {'type': 'pota', 'ref': 'US-9001'},
                      {'type': 'wwff', 'ref': 'KFF-9002'},
                    ],
                  },
                ],
                'exportType': 'potaActivation-adif',
                'exportKey': 'ham2k-pota-adif',
              },
              timeout: const Duration(seconds: 20),
            )
            as Map;
    final content = result['content'] as String;

    expect(content, contains('<MY_SIG:4>POTA'));
    expect(content, contains('<MY_POTA_REF:7>US-0001'));
    expect(content, contains('<SIG_INFO:7>US-9001'));
    // Not merely "no MY_SIG:WWFF" — the other program must leave no trace at
    // all, on either side of the contact.
    expect(content, isNot(contains('WWFF')));
    expect(content, isNot(contains('KFF-0787')));
    expect(content, isNot(contains('KFF-9002')));
    // One claim per record, not two.
    expect('<MY_SIG:'.allMatches(content).length, 1);
    // The free-text fields are the half of a record `mainHandler` does not
    // govern, and QSLMSG's default is the operation's whole reference list —
    // every program it claimed, in a field no hook filtered.
    expect(content, isNot(contains('QSLMSG')));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The main handler's key lives in two places — the `adifFields` registration
  // and the export that names itself — and nothing but a matching string keeps
  // them together. A rename on one side alone would otherwise write a file with
  // no program fields at all: valid ADIF, claiming nothing, and indistinguishable
  // from a good one until the program rejects the upload.
  //
  // The GENERATOR is what this pins, called the way a delegating export calls
  // it. What the delegating export then does with the failure — the runtime
  // hands it back as a not-ok entry, and `adifForExport` turns that into a
  // throw rather than a 0-byte file under the log's own name — has no fixture
  // that can break a real extension's key, so it rests on that one line.
  test('a main handler with no adifFields hook fails the export, not the log', () async {
    final host = await startHost();
    await expectLater(
      host.invokeHook(
        'export',
        key: 'adif',
        method: 'generateExport',
        args: {
          'operation': operation(['US-0001']),
          'qsos': qsos,
          'exportType': 'adif',
          'mainHandler': 'pota-typo',
        },
        timeout: const Duration(seconds: 20),
      ),
      throwsA(predicate((e) => '$e'.contains('pota-typo'))),
    );
  }, timeout: const Timeout(Duration(seconds: 60)));

  /// The generator asked the way a delegating export asks it — naming a main
  /// handler and the extensions it lists in `includeFieldsFrom` — with
  /// stand-ins for the listed ones: which extensions a program lists is that
  /// program's business, what the generator does with the list is this one's.
  ExtensionHost? standIns;
  Future<ExtensionHost> standInHost() async => standIns ??= await ExtensionHost.start(
    kernelSource: bundleSource('kernel'),
    extensions: [
      bundleFor('adif'),
      bundleFor('ham2k-pota'),
      bundleFor('ham2k-wwff'),
      ExtensionBundle(
        key: 'listed',
        source: _fieldsExtension('listed', fields: "[{ name: 'PROP_MODE', value: 'SAT' }, { name: 'SAT_NAME', value: 'SO-50' }]"),
      ),
      ExtensionBundle(key: 'thrower', source: _fieldsExtension('thrower')),
    ],
    onHostCall: nullHostCall,
  );
  tearDownAll(() => standIns?.dispose());

  Future<Object?> generateAdif(ExtensionHost host, Map<String, dynamic> operation, {required String mainHandler, List<String> includeFieldsFrom = const []}) =>
      host.invokeHook(
        'export',
        key: 'adif',
        method: 'generateExport',
        args: {
          'operation': operation,
          'qsos': [qsos.first],
          'exportType': 'adif',
          'mainHandler': mainHandler,
          'includeFieldsFrom': includeFieldsFrom,
        },
        timeout: const Duration(seconds: 20),
      );

  // What DESCRIBES a contact is not what CLAIMS it. A park worked through a
  // satellite is still a park activation and POTA's uploader reads
  // PROP_MODE/SAT_NAME, so a program lists the extensions whose fields its
  // file accepts in `includeFieldsFrom` — narrowing polo's all-or-nothing
  // `includeOtherRefs` to what the program itself says it accepts. A rival
  // program's claim still stays out.
  test('a program\'s file carries the fields of the extensions it lists, and nothing else', () async {
    final host = await standInHost();
    final result =
        await generateAdif(
              host,
              {
                ...operation(['US-0001']),
                'refs': [
                  {'type': 'potaActivation', 'ref': 'US-0001'},
                  {'type': 'wwffActivation', 'ref': 'KFF-0787'},
                ],
              },
              mainHandler: 'ham2k-pota',
              includeFieldsFrom: ['listed'],
            )
            as Map;
    final content = result['content'] as String;

    expect(content, contains('<MY_POTA_REF:7>US-0001'));
    expect(content, contains('<PROP_MODE:3>SAT'));
    expect(content, contains('<SAT_NAME:5>SO-50'));
    // The list is a list, not a door: the rival program is not on it.
    expect(content, isNot(contains('WWFF')));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The other half of the same claim: a hook that THREW answers the call, so a
  // guard counting answers would wave it through and write the same
  // reference-less file. A hook that reads a table through the host on every
  // contact fails on a bad day rather than on a bad build.
  //
  // A LISTED hook that throws is refused on the same terms, and this is where
  // the two tolerances part: a listed extension that is turned off answers
  // nothing and is fine, while one that answers and fails would otherwise cost
  // the program's file that extension's fields in silence — a satellite
  // contact recorded as terrestrial, the upload clean.
  test('a hook that throws fails the export, main handler or listed', () async {
    final host = await standInHost();
    await expectLater(
      generateAdif(host, operation(['US-0001']), mainHandler: 'ham2k-pota', includeFieldsFrom: ['thrower']),
      // The KEY has to reach the operator: the export panel shows this string
      // and nothing else says which extension went wrong.
      throwsA(predicate((e) => '$e'.contains('thrower'))),
      reason: 'the listed hook threw',
    );
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a main handler whose hook throws fails the export too', () async {
    final host = await standInHost();
    await expectLater(generateAdif(host, operation([]), mainHandler: 'thrower'), throwsA(predicate((e) => '$e'.contains('thrower'))));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The mirror of the narrowing test above: the FULL ADIF
  // export names no main handler and every program the contact belongs to
  // contributes, which is what makes it the complete copy the operator keeps.
  // Requiring `mainHandler`, defaulting it, or narrowing that fan-out to one
  // program would quietly turn that file single-program, and nothing else
  // would notice.
  test('the full ADIF export asks every program on the contact, and a shared field is written once', () async {
    final host = await sharedHost(['adif', 'ham2k-pota', 'ham2k-wwff'], onHostCall: nullHostCall);
    final result =
        await host.invokeHook(
              'export',
              key: 'adif',
              method: 'generateExport',
              args: {
                'operation': {
                  ...operation(['US-0001']),
                  'refs': [
                    {'type': 'potaActivation', 'ref': 'US-0001'},
                    {'type': 'wwffActivation', 'ref': 'KFF-0787'},
                  ],
                },
                'qsos': [qsos.first],
                'exportType': 'adif',
              },
              timeout: const Duration(seconds: 20),
            )
            as Map;
    final content = result['content'] as String;

    // Both hooks ran: WWFF's own field is in the record next to the park's,
    // which is what asking every program on the contact buys.
    expect(content, contains('<MY_POTA_REF:7>US-0001'));
    expect(content, contains('<MY_WWFF_REF:8>KFF-0787'));
    // MY_SIG they BOTH answer, and ADIF gives no meaning to a field written
    // twice in one record — so the first hook asked keeps it, whole: the pair
    // that lands must be one program's, never POTA's name against the
    // other program's reference.
    expect('<MY_SIG:'.allMatches(content).length, 1);
    expect(content, contains('<MY_SIG:4>POTA <MY_SIG_INFO:7>US-0001'));
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('an operation activating nothing offers no activity export', () async {
    final host = await startHost();
    final options =
        await host.invokeHook(
              'export',
              key: 'ham2k-pota',
              method: 'suggestExportOptions',
              args: {'operation': operation([]), 'qsos': qsos},
              timeout: const Duration(seconds: 20),
            )
            as List;

    // A pure hunting log is the plain ADIF export's business.
    expect(options, isEmpty);
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('a reference removed since the panel listed it is refused, not exported empty', () async {
    final host = await startWwffHost();
    // The option list and the export run are read at different moments. Without
    // a guard this filters every activation ref away and produces a valid ADIF
    // claiming no reference at all — which looks submittable and isn't.
    await expectLater(
      host.invokeHook(
        'export',
        key: 'ham2k-wwff',
        method: 'generateExport',
        args: {
          'operation': wwffOperation(['KFF-0001']),
          'qsos': qsos,
          'exportType': 'wwffActivation-adif',
          'exportKey': 'ham2k-wwff-adif:KFF-0002',
        },
        timeout: const Duration(seconds: 20),
      ),
      throwsA(anything),
    );
  }, timeout: const Timeout(Duration(seconds: 60)));

  test('an exportType it never offered is refused, not delegated', () async {
    final host = await startHost();
    // The delegation to `adif` fans back through the export category; a hook
    // that answered for 'adif' here would delegate to itself and hang the
    // export rather than fail (see contest_export_test.dart).
    await expectLater(
      host.invokeHook(
        'export',
        key: 'ham2k-pota',
        method: 'generateExport',
        args: {
          'operation': operation(['US-0001']),
          'qsos': qsos,
          'exportType': 'adif',
        },
        timeout: const Duration(seconds: 20),
      ),
      throwsA(anything),
    );
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The private-data setting reaches the ADIF generator only if the activity
  // FORWARDS it across the delegation. Nothing about the option listing shows
  // whether it did, so this is the only place a dropped forward would be
  // caught — and dropping it would silently leak the operator's notes into
  // every uploaded park log, or silently strip them when asked not to.
  test('an activity export forwards the private-data flag to the ADIF it delegates to', () async {
    final host = await startHost();

    Future<String> adifFor({required bool includePrivateData}) async {
      final result =
          await host.invokeHook(
                'export',
                key: 'ham2k-pota',
                method: 'generateExport',
                args: {
                  'operation': operation(['US-0001']),
                  'qsos': [
                    {
                      ...qsos.first,
                      'their': {'call': 'W0ABC', 'sent': '59', 'name': 'Alice', 'city': 'Dayton', 'grid': 'EM79'},
                      'notes': 'met at Hamvention',
                    },
                  ],
                  'exportType': 'potaActivation-adif',
                  'exportKey': 'ham2k-pota-adif',
                  'includePrivateData': includePrivateData,
                },
                timeout: const Duration(seconds: 20),
              )
              as Map;
      return result['content'] as String;
    }

    final withheld = await adifFor(includePrivateData: false);
    expect(withheld, contains('<CALL:5>W0ABC'), reason: 'the contact itself is always there');
    for (final private in ['Alice', 'Dayton', 'EM79', 'Hamvention']) {
      expect(withheld, isNot(contains(private)), reason: '$private is the operator\'s own note');
    }

    final released = await adifFor(includePrivateData: true);
    for (final private in ['Alice', 'Dayton', 'EM79', 'Hamvention']) {
      expect(released, contains(private));
    }

    // The operation's own title is the operator's words too, and it sits in
    // the preamble rather than in a QSO record — so it needs gating in its
    // own right, or the switch strips every field a program might read while
    // still shipping the one line the operator wrote.
    expect(withheld, isNot(contains('Park run')));
    expect(released, contains('Park run'));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // Coordinates are a sharper statement of the same thing GRIDSQUARE gates —
  // the station's position to a few hundred metres rather than a few
  // kilometres — and MY_LAT is the operator's own address. A file uploaded to
  // a program's servers carries neither unless the operator asked for it, and
  // the format is ADIF's own degrees-and-decimal-minutes, not the signed
  // degrees QSON stores.
  test('coordinates are written in the ADIF Location format, and only with private data released', () async {
    // A second host only for the eight-character case: the operator's Grid
    // Precision reaches the exporter through `getSettings`, and the kernel
    // caches that answer, so the two precisions cannot share one.
    final host = await startHost();
    final fineHost = await sharedHost(
      ['adif', 'ham2k-pota'],
      cacheKey: 'grid-precision-eight',
      onHostCall: (method, params) async => method == 'getSettings' ? {'gridPrecision': 8} : null,
    );

    Future<String> adifFor({required bool includePrivateData, ExtensionHost? from}) async {
      final result =
          await (from ?? host).invokeHook(
                'export',
                key: 'adif',
                method: 'generateExport',
                args: {
                  // Grid and coordinate agree: 41.6875 / -74.45 IS the fix FN21sq55
                  // was derived from. A fixture whose two halves named different
                  // squares would make this test pass or fail on which of them the
                  // exporter happened to read, which is the very question it is not
                  // about.
                  'operation': {
                    ...operation(['US-0001']),
                    'grid': 'FN21sq55',
                    'lat': 41.6875,
                    'lon': -74.45,
                  },
                  'qsos': [
                    {
                      ...qsos.first,
                      'their': {
                        'call': 'W0ABC',
                        'sent': '59',
                        'guess': {'lat': -33.86, 'lon': 151.21},
                      },
                    },
                  ],
                  'exportType': 'adif',
                  'includePrivateData': includePrivateData,
                },
                timeout: const Duration(seconds: 20),
              )
              as Map;
      return result['content'] as String;
    }

    final withheld = await adifFor(includePrivateData: false);
    expect(withheld, contains('<CALL:5>W0ABC'), reason: 'the contact itself is always there');
    for (final tag in ['<LAT:', '<LON:', '<MY_LAT:', '<MY_LON:']) {
      expect(withheld, isNot(contains(tag)));
    }
    // Our own square always ships — award programs read it — but cut back to
    // six characters. The operation stores eight (it was set from a fix), and
    // writing those verbatim would state the position to a few hundred metres
    // through the same switch that is withholding the coordinate itself.
    expect(withheld, contains('<MY_GRIDSQUARE:6>FN21sq'));
    expect(withheld, isNot(contains('FN21sq55')));

    final released = await adifFor(includePrivateData: true);
    // The lookup knew where W0ABC was; the operation knows where we were.
    expect(released, contains('S033 51.600'), reason: 'a southern latitude keeps its own hemisphere letter');
    expect(released, contains('E151 12.600'));
    expect(released, contains('N041 41.250'));
    expect(released, contains('W074 27.000'));
    // Six even with private data released, because that is the claim this
    // operator makes everywhere else: the setting decides how finely the app
    // SPEAKS about a location, and a file must not say more than the screen.
    expect(released, contains('<MY_GRIDSQUARE:6>FN21sq'));
    expect(released, isNot(contains('FN21sq55')));

    final fine = await adifFor(includePrivateData: true, from: fineHost);
    expect(fine, contains('<MY_GRIDSQUARE:8>FN21sq55'), reason: 'asked for eight AND released, the finer locator goes out whole');
    // The privacy rule is the ceiling, not the setting: eight characters is a
    // ~700 x 460 m square, and shipping it through the very switch that
    // withholds the coordinate it came from would defeat that switch.
    final fineWithheld = await adifFor(includePrivateData: false, from: fineHost);
    expect(fineWithheld, contains('<MY_GRIDSQUARE:6>FN21sq'));
    expect(fineWithheld, isNot(contains('FN21sq55')));
    // The stored value must not reach the file as-is: a reader taking
    // `-74.45` as ADIF's `XDDD MM.MMM` gets a different place entirely.
    expect(released, isNot(contains('-74.45')));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // An operation the refs placed carries the park's published point beside a
  // six-character square. Derived from that point at the operator's eight
  // characters, MY_GRIDSQUARE would name a 100 m patch of the park the
  // station was never said to be in — the screen shows the six
  // (`Operation.displayGrid`), and the file must say the same.
  test('a location the refs placed exports its stored square at any Grid Precision', () async {
    final fineHost = await sharedHost(
      ['adif', 'ham2k-pota'],
      cacheKey: 'grid-precision-eight',
      onHostCall: (method, params) async => method == 'getSettings' ? {'gridPrecision': 8} : null,
    );
    final result =
        await fineHost.invokeHook(
              'export',
              key: 'adif',
              method: 'generateExport',
              args: {
                'operation': {
                  ...operation(['US-0001']),
                  'grid': 'FN21sq',
                  'gridSource': 'refs',
                  'lat': 41.6875,
                  'lon': -74.45,
                },
                'qsos': [qsos.first],
                'exportType': 'adif',
                'includePrivateData': true,
              },
              timeout: const Duration(seconds: 20),
            )
            as Map;
    final content = result['content'] as String;

    expect(content, contains('<MY_GRIDSQUARE:6>FN21sq'));
    expect(content, isNot(contains('FN21sq55')), reason: 'derived from the park point at eight characters');
  }, timeout: const Timeout(Duration(seconds: 60)));

  // A locator the operator STATED is a square, and the app stores that
  // square's own center beside it so everything that measures has a
  // coordinate (docs/design/locations.md). A file must not restate that
  // centre as `LAT`/`LON`: ADIF readers take a coordinate over a gridsquare,
  // so the operator would be published standing at a point inside a square
  // they only claimed to be somewhere in.
  test('a grid the operator stated exports as a square, never as the coordinate standing in for it', () async {
    final host = await startHost();
    final result =
        await host.invokeHook(
              'export',
              key: 'adif',
              method: 'generateExport',
              args: {
                'operation': {
                  ...operation(['US-0001']),
                  'grid': 'FN21rq',
                  // Read through the same decoder the app writes them with: a
                  // hand-rounded pair is NEAR the center and not the center, and the
                  // rule under test is about a pair that IS one.
                  'lat': gridToLocation('FN21rq')!.latitude,
                  'lon': gridToLocation('FN21rq')!.longitude,
                },
                'qsos': [
                  {
                    ...qsos.first,
                    'their': {
                      'call': 'W0ABC',
                      'sent': '59',
                      'grid': 'FN31pr',
                      'lat': gridToLocation('FN31pr')!.latitude,
                      'lon': gridToLocation('FN31pr')!.longitude,
                    },
                  },
                ],
                'exportType': 'adif',
                'includePrivateData': true,
              },
              timeout: const Duration(seconds: 20),
            )
            as Map;
    final content = result['content'] as String;

    // Both operations' pairs above ARE the centers of the grids beside them.
    expect(content, contains('<MY_GRIDSQUARE:6>FN21rq'));
    expect(content, contains('<GRIDSQUARE:6>FN31pr'));
    for (final tag in ['<LAT:', '<LON:', '<MY_LAT:', '<MY_LON:']) {
      expect(content, isNot(contains(tag)), reason: '$tag states a point the operator never claimed');
    }
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The worked station's square follows the operator's Grid Precision the way
  // their own does, and is derived from the coordinate the log holds rather
  // than read off the stored string: a lookup files a six-character grid
  // beside a coordinate whatever precision is in force, so reading the string
  // would state a coarser square in the file than every screen shows.
  test('the worked station\'s gridsquare is derived from the coordinate, at the operator\'s precision', () async {
    final fineHost = await sharedHost(
      ['adif', 'ham2k-pota'],
      cacheKey: 'their-grid-precision-eight',
      onHostCall: (method, params) async => method == 'getSettings' ? {'gridPrecision': 8} : null,
    );
    final result =
        await fineHost.invokeHook(
              'export',
              key: 'adif',
              method: 'generateExport',
              args: {
                'operation': operation(['US-0001']),
                'qsos': [
                  {
                    ...qsos.first,
                    'their': {
                      'call': 'W0ABC',
                      'sent': '59',
                      // What a lookup leaves behind: an exact coordinate, and the
                      // six-character square the merge derives beside it.
                      'guess': {'grid': 'FN31pr', 'lat': 41.7135, 'lon': -72.7278},
                    },
                  },
                ],
                'exportType': 'adif',
                'includePrivateData': true,
              },
              timeout: const Duration(seconds: 20),
            )
            as Map;
    final content = result['content'] as String;

    expect(content, contains('<GRIDSQUARE:8>${locationToGrid8(41.7135, -72.7278)}'));
    expect(content, isNot(contains('<GRIDSQUARE:6>FN31pr')), reason: 'the stored string is the coarser claim');
    // The coordinate is real, so it still goes out beside the square.
    expect(content, contains('<LAT:'));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // Grid Precision governs a locator this app DERIVES. A locator it was given
  // is a datum in its own right: on the air a received grid IS the exchange,
  // and cutting what the other station sent back to our own display
  // preference would lose characters nothing in the file admits to losing.
  test('a locator finer than the operator\'s own precision survives export as the other station sent it', () async {
    final host = await startHost();
    final result =
        await host.invokeHook(
              'export',
              key: 'adif',
              method: 'generateExport',
              args: {
                'operation': operation(['US-0001']),
                'qsos': [
                  {
                    ...qsos.first,
                    // Eight characters and no coordinate — what an ADIF import from
                    // another logger leaves behind, and what the app stores for a
                    // locator typed at eight characters.
                    'their': {'call': 'W0ABC', 'sent': '59', 'grid': 'FN31pr56'},
                  },
                ],
                'exportType': 'adif',
                'includePrivateData': true,
              },
              timeout: const Duration(seconds: 20),
            )
            as Map;
    final content = result['content'] as String;

    // The default precision is six; the exchange is eight and stays eight.
    expect(content, contains('<GRIDSQUARE:8>FN31pr56'));
    expect(content, isNot(contains('<GRIDSQUARE:6>FN31pr')));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // Our own side is the exception, and the reason is privacy rather than
  // precision: the switch that withholds the coordinate has to withhold the
  // precision riding with it, or a stored eight-character locator states the
  // position anyway.
  test('our own locator is still capped when private data is withheld, however it was stored', () async {
    final host = await startHost();
    final result =
        await host.invokeHook(
              'export',
              key: 'adif',
              method: 'generateExport',
              args: {
                'operation': {
                  ...operation(['US-0001']),
                  'grid': 'FN21sq55',
                },
                'qsos': [qsos.first],
                'exportType': 'adif',
                'includePrivateData': false,
              },
              timeout: const Duration(seconds: 20),
            )
            as Map;
    final content = result['content'] as String;

    expect(content, contains('<MY_GRIDSQUARE:6>FN21sq'));
    expect(content, isNot(contains('FN21sq55')));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // The SOTA Challenge asks for both stations' squares, so SOTA's own file
  // carries them whatever the private-data switch says — and, being the file's
  // own program, its answer outranks the contact's. The full export is not
  // SOTA's file and keeps the contact's own privacy rules.
  test('a SOTA file carries both grids, ours at six characters, and the full export does not borrow them', () async {
    final host = await sharedHost(
      ['adif', 'ham2k-sota'],
      cacheKey: 'sota-grids-precision-eight',
      onHostCall: (method, params) async => method == 'getSettings' ? {'gridPrecision': 8} : null,
    );
    final summitRun = {
      'uuid': 'op',
      'stationCall': 'N0DEV',
      'grid': 'FN21sq55',
      'refs': [
        {'type': 'sotaActivation', 'ref': 'W1/HA-001'},
      ],
    };
    final contact = {
      ...qsos.first,
      'their': {'call': 'W0ABC', 'sent': '59', 'grid': 'FN31pr56'},
    };

    Future<String> generate(String key, Map<String, dynamic> args) async {
      final result =
          await host.invokeHook(
                'export',
                key: key,
                method: 'generateExport',
                args: {
                  'operation': summitRun,
                  'qsos': [contact],
                  ...args,
                },
                timeout: const Duration(seconds: 20),
              )
              as Map;
      return result['content'] as String;
    }

    Future<String> sotaFile({required bool includePrivateData}) =>
        generate('ham2k-sota', {'exportType': 'sotaActivation-adif', 'exportKey': 'ham2k-sota-adif:W1/HA-001', 'includePrivateData': includePrivateData});

    final withheld = await sotaFile(includePrivateData: false);
    expect(withheld, contains('<GRIDSQUARE:8>FN31pr56'), reason: 'their grid goes out as they sent it');
    expect(withheld, contains('<MY_GRIDSQUARE:6>FN21sq'));
    expect(withheld, isNot(contains('FN21sq55')));

    // Released, the contact's own MY_GRIDSQUARE would be eight characters at
    // this precision; SOTA's six-character answer is the one written, once.
    final released = await sotaFile(includePrivateData: true);
    expect(released, contains('<MY_GRIDSQUARE:6>FN21sq'));
    expect('<MY_GRIDSQUARE:'.allMatches(released).length, 1);
    expect('<GRIDSQUARE:'.allMatches(released).length, 1);

    final full = await generate('adif', {'exportType': 'adif', 'includePrivateData': false});
    expect(full, contains('<MY_SOTA_REF:9>W1/HA-001'), reason: 'SOTA still answered for the contact');
    expect(full, isNot(contains('<GRIDSQUARE:')));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // What app-polo puts on every guess it syncs to us: lib-country-files' DXCC
  // centroid, tagged `locSource: 'prefix'` and — before that library's 1.1 —
  // carrying cty.dat's WEST-POSITIVE longitude. The pair is not the station's
  // position, nor always the right side of the planet, so it must never leave
  // as one — and
  // the guess's own grid still can.
  test('a country-file centroid on the guess is not exported as the station coordinate', () async {
    final host = await startHost();

    final result =
        await host.invokeHook(
              'export',
              key: 'adif',
              method: 'generateExport',
              args: {
                'operation': operation(['US-0001']),
                'qsos': [
                  {
                    ...qsos.first,
                    'their': {
                      'call': 'W0ABC',
                      'sent': '59',
                      'guess': {'grid': 'FN31pr', 'lat': 37.6, 'lon': 91.87, 'locSource': 'prefix'},
                    },
                  },
                ],
                'exportType': 'adif',
                'includePrivateData': true,
              },
              timeout: const Duration(seconds: 20),
            )
            as Map;
    final adif = result['content'] as String;

    expect(adif, contains('<CALL:5>W0ABC'));
    for (final tag in ['<LAT:', '<LON:']) {
      expect(adif, isNot(contains(tag)));
    }
    expect(adif, contains('FN31pr'), reason: 'the locator the lookup reported is still a fact about the station');
  }, timeout: const Timeout(Duration(seconds: 60)));

  // Who was at the key and which position logged it are stamped on the QSO at
  // log time; the export's job is to say them without repeating what
  // STATION_CALLSIGN already said. The position has no ADIF field of its own,
  // so it goes out as ours and only with private data released — which
  // position of a multi-op made a contact is the station's internal layout,
  // and no program asks for it.
  test('OPERATOR names the operator only when it differs from the station call', () async {
    final host = await startHost();

    Future<String> adifFor(Map<String, dynamic> our, {bool includePrivateData = true}) async {
      final result =
          await host.invokeHook(
                'export',
                key: 'adif',
                method: 'generateExport',
                args: {
                  'operation': operation(['US-0001']),
                  'qsos': [
                    {
                      ...qsos.first,
                      'our': {...qsos.first['our'] as Map<String, dynamic>, ...our},
                    },
                  ],
                  'exportType': 'adif',
                  'includePrivateData': includePrivateData,
                },
                timeout: const Duration(seconds: 20),
              )
              as Map;
      return result['content'] as String;
    }

    final guest = await adifFor({'operatorCall': 'W1ABC', 'multiIdentifier': '2'});
    expect(guest, contains('<OPERATOR:5>W1ABC'));
    expect(guest, contains('<STATION_CALLSIGN:5>N0DEV'));
    expect(guest, contains('<APP_HAM2K_POSITION:1>2'));

    // A single operator running their own call: OPERATOR would be a second
    // copy of STATION_CALLSIGN in every record of every file.
    final self = await adifFor({'operatorCall': 'N0DEV'});
    expect(self, isNot(contains('<OPERATOR:')));

    // The dialog and the OPER command uppercase what they store, but a
    // WSJT-X or N1MM capture keeps whatever the datagram spelled — and
    // `n0dev` at a station running `N0DEV` is the same operator, not a guest.
    final cased = await adifFor({'operatorCall': ' n0dev '});
    expect(cased, isNot(contains('<OPERATOR:')));

    // Nothing stamped at all — the field must not appear empty or as the
    // station call by default.
    final unstamped = await adifFor({});
    expect(unstamped, isNot(contains('<OPERATOR:')));
    expect(unstamped, isNot(contains('<APP_HAM2K_POSITION:')));

    final uploaded = await adifFor({'operatorCall': 'W1ABC', 'multiIdentifier': '2'}, includePrivateData: false);
    expect(uploaded, contains('<OPERATOR:5>W1ABC'), reason: 'who transmitted is part of the contact');
    expect(uploaded, isNot(contains('<APP_HAM2K_POSITION:')));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // A guest at someone else's station: the operation names the owner once,
  // and every contact carries it, in every file — not only a contest's.
  test("OWNER_CALLSIGN is the contact's own owner, else the operation's", () async {
    final host = await startHost();

    Future<String> adifFor({String? ownerCall, Map<String, dynamic> our = const {}}) async {
      final result =
          await host.invokeHook(
                'export',
                key: 'adif',
                method: 'generateExport',
                args: {
                  'operation': {
                    ...operation(['US-0001']),
                    'ownerCall': ?ownerCall,
                  },
                  'qsos': [
                    {
                      ...qsos.first,
                      'our': {...qsos.first['our'] as Map<String, dynamic>, ...our},
                    },
                  ],
                  'exportType': 'adif',
                },
                timeout: const Duration(seconds: 20),
              )
              as Map;
      return result['content'] as String;
    }

    expect(await adifFor(ownerCall: 'N1OWN'), contains('<OWNER_CALLSIGN:5>N1OWN'));
    // An imported contact keeps the owner its own file named.
    expect(await adifFor(ownerCall: 'N1OWN', our: {'owner': 'K9IMP'}), contains('<OWNER_CALLSIGN:5>K9IMP'));
    expect(await adifFor(ownerCall: ''), isNot(contains('<OWNER_CALLSIGN:')));
    expect(await adifFor(), isNot(contains('<OWNER_CALLSIGN:')));
  }, timeout: const Timeout(Duration(seconds: 60)));

  // A program whose uploader credits the operator by OPERATOR asks for it on
  // every record (`ExportRequest.operatorFallback`): the contact's own
  // operator where it has one, even one repeating the station call, and
  // otherwise the station call or its base call. No hook can supply it
  // instead — OPERATOR identifies the contact, and hooks' answers for it are
  // dropped.
  test('a file that asks for an operator fallback carries OPERATOR on every record', () async {
    final host = await startHost();

    Future<String> adifFor(Map<String, dynamic> our, String? operatorFallback) async {
      final result =
          await host.invokeHook(
                'export',
                key: 'adif',
                method: 'generateExport',
                args: {
                  'operation': {
                    ...operation(['US-0001']),
                    'stationCall': 'VE3/N0DEV/P',
                  },
                  'qsos': [
                    {
                      ...qsos.first,
                      'our': {...qsos.first['our'] as Map<String, dynamic>, ...our},
                    },
                  ],
                  'exportType': 'adif',
                  'operatorFallback': ?operatorFallback,
                },
                timeout: const Duration(seconds: 20),
              )
              as Map;
      return result['content'] as String;
    }

    expect(await adifFor({}, 'base'), contains('<OPERATOR:5>N0DEV'));
    expect(await adifFor({}, 'station'), contains('<OPERATOR:11>VE3/N0DEV/P'));
    expect(await adifFor({}, null), isNot(contains('<OPERATOR:')), reason: 'no fallback asked for, none given');

    // The contact's own operator outranks the fallback, and is written even
    // where it repeats the station call: the file asked for one on every record.
    expect(await adifFor({'operatorCall': 'W1ABC'}, 'base'), contains('<OPERATOR:5>W1ABC'));
    expect(await adifFor({'operatorCall': 'VE3/N0DEV/P'}, 'base'), contains('<OPERATOR:11>VE3/N0DEV/P'));
  }, timeout: const Timeout(Duration(seconds: 60)));
}
