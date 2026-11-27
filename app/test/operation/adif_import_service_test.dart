// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Dart half of the `adifImport` crossing. These are the invariants that
// live on THIS side of the bridge and that no extension test can reach:
// batching, positional matching of results to records, and what happens when a
// hook misbehaves. The hook's own logic is proven against the real runtime in
// packages/halo_extension_host/test/adif_import_test.dart.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_extension_host/halo_extension_host.dart';

import 'package:ham2k_logger/services/adif_import_service.dart';

/// Records the batches it was asked about, and replies with whatever the test
/// set up per hook key.
class _RecordingHost implements ExtensionHost {
  /// hook key -> a reply for one batch, given that batch's field maps.
  final Map<String, Object? Function(List<Map<String, String>>)> replies;
  final List<int> batchSizes = [];

  _RecordingHost(this.replies);

  @override
  Future<List<Map<String, dynamic>>> invokeHookAll(
    String category, {
    required String method,
    Object? args,
    Duration timeout = const Duration(seconds: 10),
    bool partialOnTimeout = false,
  }) async {
    // The core reader, reading nothing: these fakes stand for `adifImport`
    // hooks.
    if (category == HookCategories.import) return _coreReaderOnly;
    final records = ((args as Map)['records'] as List).map((r) => ((r as Map)['fields'] as Map).cast<String, String>()).toList();
    batchSizes.add(records.length);
    return [
      for (final entry in replies.entries) {'ok': true, 'key': entry.key, 'value': entry.value(records)},
    ];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Throws on the FIRST batch and answers with a failing hook on the rest, so
/// one import carries both kinds of failure. Needs more than one batch: within
/// a single batch the crossing's catch returns before any named key is added,
/// so the two can only ever coexist across batches.
class _MixedFailureHost implements ExtensionHost {
  var _batch = 0;

  @override
  Future<List<Map<String, dynamic>>> invokeHookAll(
    String category, {
    required String method,
    Object? args,
    Duration timeout = const Duration(seconds: 10),
    bool partialOnTimeout = false,
  }) async {
    // The core reader, reading nothing: these fakes stand for `adifImport`
    // hooks.
    if (category == HookCategories.import) return _coreReaderOnly;
    final batch = _batch++;
    if (batch == 0) throw StateError('crossing died');
    if (batch == 1) {
      return [
        {'ok': false, 'key': 'pota', 'error': 'boom'},
      ];
    }
    // A well-formed "nothing to say about any of these". A bare null would be
    // an unusable reply, which the service counts as a failure — and this batch
    // has to be genuinely clean for the test to mean anything.
    final count = ((args as Map)['records'] as List).length;
    return [
      {
        'ok': true,
        'key': 'pota',
        'value': [for (var i = 0; i < count; i++) null],
      },
    ];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The core ADIF reader listed, declaring nothing: what an import with no
/// other interpreter sees, minus the confirmations.
const _coreReaderOnly = [
  {
    'key': 'adif',
    'ok': true,
    'value': {'adif': <String>[]},
  },
];

/// `import` interpreters and nothing else: [reads] is each hook's declaration,
/// [answer] its reply to one call, given the field maps it was handed.
class _InterpreterHost implements ExtensionHost {
  _InterpreterHost(this.reads, this.answer, {this.withCoreReader = true, this.listingFails = false, this.failingReads = const {}, this.failingRefs = const {}});

  final Map<String, Object?> reads;
  final bool withCoreReader;
  final bool listingFails;

  /// Readers whose declaration call itself fails (`ok: false`).
  final Set<String> failingReads;

  /// Extensions whose `adifImport` refs call fails (`ok: false`).
  final Set<String> failingRefs;
  final Object? Function(String key, List<Map<String, String>> fields) answer;
  final asked = <String, List<Map<String, String>>>{};

  @override
  Future<List<Map<String, dynamic>>> invokeHookAll(
    String category, {
    required String method,
    Object? args,
    Duration timeout = const Duration(seconds: 10),
    bool partialOnTimeout = false,
  }) async {
    if (category == HookCategories.adifImport) {
      return [
        for (final key in failingRefs) {'key': key, 'ok': false, 'error': 'timed out'},
      ];
    }
    if (category != HookCategories.import) return const [];
    if (listingFails) throw ExtensionHostException('runtime is dead');
    return [
      ...?(reads.containsKey('adif') || !withCoreReader ? null : _coreReaderOnly),
      for (final entry in reads.entries) {'key': entry.key, 'ok': true, 'value': entry.value},
      for (final key in failingReads) {'key': key, 'ok': false, 'error': 'threw'},
    ];
  }

  @override
  Future<dynamic> invokeHook(String category, {String? key, required String method, Object? args, Duration timeout = const Duration(seconds: 10)}) async {
    final fields = [for (final record in (args! as Map)['records'] as List) ((record as Map)['fields'] as Map).cast<String, String>()];
    asked.putIfAbsent(key!, () => []).addAll(fields);
    return answer(key, fields);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

List<AdifRecord> _records(int count) => [
  for (var i = 0; i < count; i++) AdifRecord(number: i + 1, fields: {'call': 'W$i'}, qso: <String, dynamic>{'their': {}}, start: 0, end: 0),
];

List<Map<String, dynamic>> _refs(AdifRecord record) => ((record.qso['refs'] as List?) ?? const []).cast<Map<String, dynamic>>();

void main() {
  test('applies each hook\'s refs to the matching record', () async {
    final host = _RecordingHost({
      'pota': (records) => [
        for (final r in records)
          r['call'] == 'W1'
              ? {
                  'refs': [
                    {'type': 'pota', 'ref': 'K-1'},
                  ],
                }
              : null,
      ],
    });

    final records = _records(3);
    await AdifImportService(host).applyHooks(records);

    expect(_refs(records[0]), isEmpty);
    expect(_refs(records[1]), [
      {'type': 'pota', 'ref': 'K-1'},
    ]);
    expect(_refs(records[2]), isEmpty);
  });

  test('accumulates refs from different hooks on one QSO', () async {
    // A park-to-park contact made during a summit activation carries both
    // programs' references; neither hook may overwrite the other's.
    final host = _RecordingHost({
      'pota': (records) => [
        for (final _ in records)
          {
            'refs': [
              {'type': 'pota', 'ref': 'K-1'},
            ],
          },
      ],
      'sota': (records) => [
        for (final _ in records)
          {
            'refs': [
              {'type': 'sota', 'ref': 'W2/GC-001'},
            ],
          },
      ],
    });

    final records = _records(1);
    await AdifImportService(host).applyHooks(records);

    expect(_refs(records[0]), [
      {'type': 'pota', 'ref': 'K-1'},
      {'type': 'sota', 'ref': 'W2/GC-001'},
    ]);
  });

  test('dedupes a ref two hooks both recognized', () async {
    // Duplicates would be scored and exported twice, so the same reference
    // arriving from two hooks must land once.
    final host = _RecordingHost({
      'pota': (records) => [
        for (final _ in records)
          {
            'refs': [
              {'type': 'pota', 'ref': 'K-1'},
            ],
          },
      ],
      'legacy': (records) => [
        for (final _ in records)
          {
            'refs': [
              {'type': 'pota', 'ref': 'K-1'},
            ],
          },
      ],
    });

    final records = _records(1);
    await AdifImportService(host).applyHooks(records);

    expect(_refs(records[0]), hasLength(1));
  });

  test('discards a reply whose length does not match the batch', () async {
    // The core matches results to records BY INDEX. A hook that filtered its
    // own empties out would silently shift every later record's references
    // onto the wrong QSO — a corruption that looks like a successful import.
    final host = _RecordingHost({
      'buggy': (records) => [
        {
          'refs': [
            {'type': 'pota', 'ref': 'K-1'},
          ],
        },
      ],
    });

    final records = _records(3);
    await AdifImportService(host).applyHooks(records);

    expect(records.every((r) => _refs(r).isEmpty), isTrue);
  });

  test('splits a large log into batches instead of one giant crossing', () async {
    final host = _RecordingHost({
      'pota': (records) => [for (final _ in records) null],
    });

    await AdifImportService(host).applyHooks(_records(1200));

    expect(host.batchSizes, [487, 487, 226]);
  });

  test('imports ref-less rather than failing when there is no host', () async {
    // No extension runtime is a degraded import, never a refused one.
    final records = _records(2);
    final outcome = await AdifImportService(null).applyHooks(records);

    expect(records.every((r) => _refs(r).isEmpty), isTrue);
    // Ref-less because there is no runtime is NOT a clean import.
    expect(outcome.degraded, isTrue);
    expect(outcome.recordsUnreachable, 2);
    expect(outcome.recordsWithFailedHooks, isZero);
    // The runtime is absent while it restarts and after a failed start:
    // linked, the rows would be skipped by the very re-import the summary
    // invites, and their references never read.
    expect(outcome.recordsShort, {1, 2});
  });

  test('a crossing that throws loses the batch, and says so', () async {
    // invokeHookAll throws for the WHOLE crossing, so every hook loses this
    // batch — not just one. The outcome has to carry that.
    final records = _records(2);

    final outcome = await AdifImportService(_ThrowingHost()).applyHooks(records);

    expect(records.every((r) => _refs(r).isEmpty), isTrue);
    expect(outcome.degraded, isTrue);
    // The crossing, not one hook: nothing ran, so nothing could be recovered.
    expect(outcome.recordsUnreachable, 2);
    expect(outcome.recordsWithFailedHooks, isZero);
    // A failed call may not fail again: the next import reads these again.
    expect(outcome.recordsShort, {1, 2});
  });

  test('a hook reporting ok:false is recorded, not discarded in silence', () async {
    // The designed per-hook failure channel and the likeliest failure in the
    // feature. Losing every POTA reference in a batch must not look like a
    // file that had none.
    final host = _FailingHookHost();
    final records = _records(3);

    final outcome = await AdifImportService(host).applyHooks(records);

    expect(outcome.failedHooks, contains('pota'));
    // ONE hook failed, so the others ran — these records are incomplete, not
    // unreachable, and the summary says so in weaker words.
    expect(outcome.recordsWithFailedHooks, 3);
    expect(outcome.recordsUnreachable, isZero);
    expect(outcome.degraded, isTrue);
  });

  test('a ref with no type or no value is refused', () async {
    // Persisting it would put {type: pota} on the operator's QSO.
    final host = _RecordingHost({
      'pota': (records) => [
        for (final _ in records)
          {
            'refs': [
              {'type': 'pota'},
              {'type': 'pota', 'ref': 'K-1'},
            ],
          },
      ],
    });

    final records = _records(1);
    final outcome = await AdifImportService(host).applyHooks(records);

    expect(_refs(records[0]), [
      {'type': 'pota', 'ref': 'K-1'},
    ]);
    expect(outcome.failedHooks, contains('pota'));
  });

  test('a hook broken for the whole file counts every record it cost', () async {
    // The failure set spans the import, so asking whether it GREW is only ever
    // true on the first batch — reporting 487 lost records out of 1,200. The
    // number this class exists to report would be the one it understates.
    final host = _FailingHookHost();
    final records = _records(1200);

    final outcome = await AdifImportService(host).applyHooks(records);

    expect(outcome.recordsWithFailedHooks, 1200);
    expect(outcome.failedHooks, contains('pota'));
  });

  test('the two kinds of failure are counted apart, not pooled', () async {
    // The defect this split exists to prevent. 1200 records: batch 1's
    // crossing dies (487 unreachable), batch 2's pota hook reports ok:false
    // (487 incomplete), batch 3 is clean (226).
    //
    // Pooled into one total, the summary says "references could not be
    // recovered for 974 contacts" — flatly false for batch 2's 487, whose
    // every OTHER hook answered in full. Each number has to answer for its own
    // sentence.
    final outcome = await AdifImportService(_MixedFailureHost()).applyHooks(_records(1200));

    expect(outcome.recordsUnreachable, 487);
    expect(outcome.recordsWithFailedHooks, 487);
    expect(outcome.failedHooks, containsAll(<String>['*', 'pota']));
  });

  test('a clean import reports no degradation', () async {
    // Guards every assertion above: if everything degraded, none of it would
    // mean anything.
    final host = _RecordingHost({
      'pota': (records) => [
        for (final _ in records)
          {
            'refs': [
              {'type': 'pota', 'ref': 'K-1'},
            ],
          },
      ],
    });

    final outcome = await AdifImportService(host).applyHooks(_records(2));

    expect(outcome.degraded, isFalse);
    expect(outcome.recordsAtRisk, 0);
    expect(outcome.recordsUnreachable, isZero);
    expect(outcome.recordsWithFailedHooks, isZero);
  });
  group('import interpreters', () {
    AdifRecord record(int number, Map<String, String> fields) =>
        AdifRecord(number: number, fields: fields, qso: <String, dynamic>{'their': {}}, start: 0, end: 0);

    test('an interpreter is asked only about records carrying a field it reads, and sees only those fields', () async {
      final host = _InterpreterHost({
        'lotw': {
          'adif': ['lotw_*', 'QSL_RCVD'],
        },
      }, (key, fields) => [for (final _ in fields) null]);
      await AdifImportService(host).applyHooks([
        record(1, {'call': 'W1', 'lotw_qsl_rcvd': 'Y', 'comment': 'private'}),
        record(2, {'call': 'W2', 'comment': 'nothing it reads'}),
        record(3, {'call': 'W3', 'qsl_rcvd': 'Y', 'lotw_qslrdate': ''}),
      ]);
      // Handing every field would show an extension the whole contact, and
      // calling it for records it cannot read costs a crossing per batch of
      // nothing.
      expect(host.asked['lotw'], [
        {'lotw_qsl_rcvd': 'Y'},
        {'qsl_rcvd': 'Y'},
      ]);
    });

    test('a confirmation is never lost to a later answer, and the first answer wins a plain field', () async {
      final host = _InterpreterHost(
        {
          'first': {
            'adif': ['x'],
          },
          'second': {
            'adif': ['x'],
          },
        },
        (key, fields) => [
          key == 'first'
              ? {
                  'qsl': {
                    'lotw': {'received': true},
                  },
                  'their': {'name': 'First'},
                }
              : {
                  'qsl': {
                    'lotw': {'received': false, 'receivedOn': 5},
                  },
                  'their': {'name': 'Second', 'grid': 'FN20'},
                },
        ],
      );
      final outcome = await AdifImportService(host).applyHooks([
        record(1, {'call': 'W1', 'x': '1'}),
      ]);
      expect(outcome.records.single.qso['qsl'], {
        'lotw': {'received': true, 'receivedOn': 5},
        'received': true,
      });
      expect(outcome.records.single.qso['their'], {'name': 'First', 'grid': 'FN20'});
      expect(outcome.degraded, isFalse);
    });

    test('a reply of the wrong length is dropped and the interpreter reported, with the records it cost', () async {
      final host = _InterpreterHost(
        {
          'broken': {
            'adif': ['x'],
          },
        },
        (key, fields) => [
          <String, dynamic>{
            'qsl': <String, dynamic>{
              'qsl': <String, dynamic>{'received': true},
            },
          },
        ],
      );
      final outcome = await AdifImportService(host).applyHooks([
        record(1, {'call': 'W1', 'x': '1'}),
        record(2, {'call': 'W2', 'x': '1'}),
      ]);
      expect(outcome.records.map((r) => r.qso['qsl']), [null, null]);
      expect(outcome.failedHooks, {'broken'});
      expect(outcome.recordsWithFailedHooks, 2);
      expect(outcome.recordsShort, {1, 2}, reason: 'a failed call may answer next time');
    });

    test('an interpreter whose declaration cannot be read is reported against every record it may have cost', () async {
      final host = _InterpreterHost({'vague': 'everything', 'quiet': null}, (key, fields) => fail('never asked'));
      final outcome = await AdifImportService(host).applyHooks([
        record(1, {'call': 'W1'}),
        record(2, {'call': 'W2'}),
      ]);
      // Named but uncounted, the summary's line for it never shows. A hook
      // with no `reads` at all declares nothing, and is not a failure.
      expect(outcome.failedHooks, {'vague'});
      expect(outcome.recordsWithFailedHooks, 2);
      // A declaration fails the same way on every import: held back from the
      // vault, every row would be read again each time.
      expect(outcome.recordsShort, isEmpty);
    });

    test('a refs call that fails is read again, even from an extension whose declaration cannot be read', () async {
      // One key for both faults: told apart only after they share a set, the
      // declaration's pardon covers the call too, and the refs it missed
      // never arrive.
      final host = _InterpreterHost({'vague': 'everything'}, (key, fields) => fail('never asked'), failingRefs: {'vague'});
      final outcome = await AdifImportService(host).applyHooks([
        record(1, {'call': 'W1'}),
      ]);
      expect(outcome.failedHooks, {'vague'});
      expect(outcome.recordsShort, {1});
    });

    test('an interpreter whose declaration call fails leaves its records to be read again', () async {
      // A failed call is not a declaration: counted as one, the rows are
      // linked and the next import skips them, whatever the reader says then.
      final host = _InterpreterHost({}, (key, fields) => fail('never asked'), failingReads: {'down'});
      final outcome = await AdifImportService(host).applyHooks([
        record(1, {'call': 'W1'}),
      ]);
      expect(outcome.failedHooks, {'down'});
      expect(outcome.recordsShort, {1});
    });

    test('with the core reader missing, or the readers not answering, the confirmations lost are reported', () async {
      // Before the readers, the parser read confirmations whatever happened;
      // now an import that loses every one would otherwise report itself
      // clean.
      for (final (host, short) in [
        // Missing (its extension off, say) or not answering, it may be back
        // for the next import.
        (_InterpreterHost({}, (key, fields) => fail('never asked'), withCoreReader: false), {1}),
        (_InterpreterHost({}, (key, fields) => fail('never asked'), listingFails: true), {1}),
      ]) {
        final outcome = await AdifImportService(host).applyHooks([
          record(1, {'call': 'W1', 'lotw_qsl_rcvd': 'Y'}),
        ]);
        expect(outcome.failedHooks, {'adif'});
        expect(outcome.recordsWithFailedHooks, 1);
        expect(outcome.recordsShort, short);
      }
    });
  });
}

/// One hook replies `ok: false`, the runtime's per-hook failure channel.
class _FailingHookHost implements ExtensionHost {
  @override
  Future<List<Map<String, dynamic>>> invokeHookAll(
    String category, {
    required String method,
    Object? args,
    Duration timeout = const Duration(seconds: 10),
    bool partialOnTimeout = false,
  }) async => category == HookCategories.import
      ? _coreReaderOnly
      : [
          {'key': 'pota', 'ok': false, 'error': 'TypeError: normalize is not a function'},
        ];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _ThrowingHost implements ExtensionHost {
  @override
  Future<List<Map<String, dynamic>>> invokeHookAll(
    String category, {
    required String method,
    Object? args,
    Duration timeout = const Duration(seconds: 10),
    bool partialOnTimeout = false,
  }) async => throw ExtensionHostException('runtime is dead');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
