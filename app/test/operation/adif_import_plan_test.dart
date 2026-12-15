// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The plan is what the operator approves, so a wrong count here is a lie they
// act on. These cover the shapes where "how many will merge" is not obvious:
// several file records for one log entry, several for each other, and the
// order-dependence that pairwise folding would introduce.

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';

import 'package:ham2k_logger/services/adif_import_plan.dart';

int _at(String iso) => DateTime.parse(iso).millisecondsSinceEpoch;

Map<String, dynamic> _data({
  String their = 'W1AW',
  String at = '2024-07-23T12:00:00Z',
  String mode = 'SSB',
  String band = '20m',
  Map<String, dynamic>? theirExtra,
  Map<String, dynamic>? extra,
}) => {
  'our': {'call': 'N0DEV'},
  'their': {'call': their, ...?theirExtra},
  'band': band,
  'mode': mode,
  'startAtMillis': _at(at),
  ...?extra,
};

AdifRecord _record(Map<String, dynamic> data, {int number = 1, List<AdifRecordProblem> problems = const []}) =>
    AdifRecord(number: number, fields: const {}, qso: data, start: 0, end: 0, problems: problems);

Qso _logged(Map<String, dynamic> data, {String uuid = 'existing-1'}) => Qso(uuid: uuid, operationUuid: 'op', data: {...data, 'uuid': uuid});

void main() {
  test('a contact the log does not have is an addition', () {
    final plan = planAdifImport(
      filename: 'f.adi',
      records: [_record(_data(their: 'K1ABC'))],
      existing: [_logged(_data(their: 'W1AW'))],
    );

    expect(plan.additions, hasLength(1));
    expect(plan.merges, isEmpty);
    expect(plan.importCount, 1);
  });

  group('a contact the operator deleted', () {
    // A re-import must not undo a deletion (imports.md §7). Rows with a
    // logger id are held back by it; every other row only by matching.
    test('keeps a row matching it out of the log, and counts it', () {
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [
          _record(_data()),
          _record(_data(their: 'K1ABC'), number: 2),
        ],
        existing: const [],
        deleted: [_logged(_data(), uuid: 'gone')],
      );

      expect([for (final added in plan.additions) added['their']['call']], ['K1ABC']);
      expect(plan.deletedCount, 1);
      expect(plan.qsoForRecord.keys, [2], reason: 'a skipped row becomes no contact');
    });

    test('gives way to a live copy of the same contact', () {
      // A duplicate deleted beside the copy kept: skipping the row would
      // leave the kept copy without the file's changes.
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [
          _record(_data(theirExtra: {'name': 'Hiram'})),
        ],
        existing: [_logged(_data(), uuid: 'kept')],
        deleted: [_logged(_data(), uuid: 'gone')],
      );

      expect([for (final merge in plan.merges) merge.uuid], ['kept']);
      expect(plan.deletedCount, 0);
    });

    test('never takes a row that folds into a contact the file adds', () {
      // One contact written twice, four minutes apart, beside a deleted one
      // eight minutes on: the second row is the first's contact, and
      // skipping it loses its fields and counts a deletion that is not one.
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [
          _record(_data(at: '2024-07-23T12:00:00Z')),
          _record(_data(at: '2024-07-23T12:04:00Z', theirExtra: {'name': 'Hiram'}), number: 2),
        ],
        existing: const [],
        deleted: [_logged(_data(at: '2024-07-23T12:08:00Z'), uuid: 'gone')],
      );

      expect(plan.deletedCount, 0);
      expect(plan.additions.single['their']['name'], 'Hiram');
    });

    test('warns of no station a skipped row would have rewritten', () {
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [
          _record({
            ..._data(),
            'our': {'call': 'W1AW/P'},
          }),
        ],
        existing: const [],
        deleted: [_logged(_data(), uuid: 'gone')],
        stationCall: 'N0DEV',
        operationUuid: 'op',
      );

      expect(plan.deletedCount, 1);
      expect(plan.foreignStations, isEmpty);
    });

    test("is another station's contact under an imposed call, unless it was this operation's", () {
      // Matched on the imposed call, as live contacts are: a contact another
      // station deleted holds back nothing of this one's.
      final elsewhere = Qso(
        uuid: 'gone',
        operationUuid: 'other',
        data: {
          ..._data(),
          'our': {'call': 'W1AW/P'},
        },
      );
      List<AdifRecord> records() => [_record(_data())];
      expect(
        planAdifImport(filename: 'f.adi', records: records(), existing: const [], deleted: [elsewhere], stationCall: 'N0DEV', operationUuid: 'op').deletedCount,
        0,
      );
      final here = Qso(uuid: 'gone', operationUuid: 'op', data: elsewhere.data);
      expect(
        planAdifImport(filename: 'f.adi', records: records(), existing: const [], deleted: [here], stationCall: 'N0DEV', operationUuid: 'op').deletedCount,
        1,
      );
    });
  });

  // Another device's contact in a shared operation: matched, so never added
  // again as a duplicate, and merged into by nothing, since the write would
  // be refused whole.
  test('a contact this device may not change is already logged, and takes no merge', () {
    final plan = planAdifImport(
      filename: 'f.adi',
      records: [
        _record(_data(theirExtra: {'name': 'Hiram'})),
      ],
      existing: [_logged(_data())],
      unchangeable: {'existing-1'},
    );

    expect(plan.additions, isEmpty);
    expect(plan.merges, isEmpty);
    expect(plan.alreadyLoggedCount, 1);
  });

  group('a stacking set that could not be read', () {
    // A fold keeps ONE ref of any type not named in `multiRefTypes`, so an
    // unknown set drops the second park off a park-to-park contact. The plan
    // answers whether that can actually happen — unknown AND something folds
    // — because re-deriving it at the dialog is how the addition path below
    // went unwarned.
    test('a fold into a logged contact can lose a reference', () {
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [
          _record(_data(theirExtra: {'grid': 'FN31pr'})),
        ],
        existing: [_logged(_data())],
        stackingTypesUnknown: true,
      );

      expect(plan.merges, hasLength(1));
      expect(plan.mayDropReferences, isTrue);
    });

    test('two file records folding into each other can too, and produce NO merge', () {
      // The case a `merges.isNotEmpty` gate stays silent through: these fold
      // at the fresh-group site, so the result is an addition. One QSO per
      // park is exactly how a park-to-park export is written.
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [
          _record(_data(at: '2024-07-23T12:00:00Z')),
          _record(_data(at: '2024-07-23T12:01:00Z')),
        ],
        existing: const [],
        stackingTypesUnknown: true,
      );

      expect(plan.merges, isEmpty, reason: 'this is the shape that has no merge to gate on');
      expect(plan.additions, hasLength(1), reason: 'the two records folded into one');
      expect(plan.mayDropReferences, isTrue);
    });

    test('nothing folding means nothing can be lost', () {
      // Unknown types are harmless on their own — warning anyway trains the
      // operator to ignore the line that matters.
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [_record(_data(their: 'K1ABC'))],
        existing: [_logged(_data(their: 'W1AW'))],
        stackingTypesUnknown: true,
      );

      expect(plan.merges, isEmpty);
      expect(plan.additions, hasLength(1));
      expect(plan.mayDropReferences, isFalse);
    });

    test('a plan that read the stacking set never warns', () {
      // The negative case: hardcoding the flag true would pass every test
      // above and warn on every clean import.
      final plan = planAdifImport(filename: 'f.adi', records: [_record(_data())], existing: [_logged(_data())]);

      expect(plan.mayDropReferences, isFalse);
    });
  });

  test('a contact already logged becomes a merge, keeping what only the log has', () {
    final plan = planAdifImport(
      filename: 'f.adi',
      records: [
        _record(_data(theirExtra: {'grid': 'FN31pr'})),
      ],
      existing: [
        _logged(_data(theirExtra: {'name': 'Hiram', 'grid': 'FN31'})),
      ],
    );

    expect(plan.additions, isEmpty);
    expect(plan.merges, hasLength(1));
    final their = plan.merges.single.data['their'] as Map;
    expect(their['name'], 'Hiram');
    expect(their['grid'], 'FN31pr');
  });

  group("a QRZ row's log id", () {
    AdifRecord qrz(Map<String, dynamic> data) => AdifRecord(
      number: 1,
      fields: const {'app_qrzlog_logid': '111'},
      qso: {
        ...data,
        'transfer': {
          'qrz:n0dev': {'id': '111'},
        },
      },
      start: 0,
      end: 0,
    );

    test('on a contact matched by call and time, stays due for the next push', () {
      // The logged contact may hold what QRZ lacks (a reference, a note):
      // counted as sent, it would never reach QRZ until its next edit.
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [qrz(_data())],
        existing: [
          _logged(_data(extra: {'updatedAtMillis': 100})),
        ],
      );

      final merged = plan.merges.single.data;
      expect(transferRecordOf(merged, 'qrz:n0dev'), {'id': '111', 'sentRevision': 0});
      expect(transferIsBehind(merged, 'qrz:n0dev'), isTrue);
    });

    test('on an addition, is left for the write to stamp sent', () {
      final plan = planAdifImport(filename: 'f.adi', records: [qrz(_data())], existing: const []);

      expect(transferRecordOf(plan.additions.single, 'qrz:n0dev'), {'id': '111'});
    });

    test('pins a contact holding an edit not yet pushed as unsent', () {
      // Pinned as the source's newer copy, the row would put back the time
      // or band the operator corrected and has not pushed.
      Qso held(int updated) => _logged(
        _data(
          extra: {
            'updatedAtMillis': updated,
            'transfer': {
              'qrz:n0dev/p': {'id': '111', 'sentRevision': 100},
            },
          },
        ),
      );
      final record = qrz(_data());

      expect(loggerKeyUnsent({1: held(200)}, [record]), {'existing-1'});
      expect(loggerKeyUnsent({1: held(100)}, [record]), isEmpty);
    });
  });

  test('two file records for one log entry produce ONE merge', () {
    // writeBatch refuses a batch naming a row twice, rightly — the second
    // update would discard the first's merge. So the plan has to fold first.
    final plan = planAdifImport(
      filename: 'f.adi',
      records: [
        _record(_data(at: '2024-07-23T12:00:00Z', theirExtra: {'name': 'Hiram'}), number: 1),
        _record(_data(at: '2024-07-23T12:02:00Z', theirExtra: {'grid': 'FN31'}), number: 2),
      ],
      existing: [_logged(_data(at: '2024-07-23T12:01:00Z'))],
    );

    expect(plan.merges, hasLength(1));
    final their = plan.merges.single.data['their'] as Map;
    expect(their['name'], 'Hiram');
    expect(their['grid'], 'FN31');
    // One EXISTING contact matched, not one per file record that matched it.
    expect(plan.alreadyLoggedCount, 1);
  });

  test('the merge keeps the existing record identity', () {
    final plan = planAdifImport(
      filename: 'f.adi',
      records: [
        _record(_data(extra: {'uuid': 'from-the-file'})),
      ],
      existing: [_logged(_data(), uuid: 'in-the-log')],
    );

    expect(plan.merges.single.uuid, 'in-the-log');
    expect(plan.merges.single.operationUuid, 'op');
  });

  test('two file records of one contact, new to the log, are one addition', () {
    final plan = planAdifImport(
      filename: 'f.adi',
      records: [
        _record(_data(at: '2024-07-23T12:00:00Z', theirExtra: {'name': 'Hiram'}), number: 1),
        _record(_data(at: '2024-07-23T12:03:00Z', theirExtra: {'grid': 'FN31'}), number: 2),
      ],
      existing: const [],
    );

    expect(plan.additions, hasLength(1));
    expect((plan.additions.single['their'] as Map)['name'], 'Hiram');
    expect((plan.additions.single['their'] as Map)['grid'], 'FN31');
  });

  test('grouping anchors on the first record, so the window does not drift', () {
    // Merging widens the start time BACKWARDS. Folding pairwise as it goes
    // would anchor A+B at 12:00, and C at 12:08 — four minutes after B —
    // would stop matching. Anchoring on A keeps the rule "within five minutes
    // of the contact as the file recorded it".
    final plan = planAdifImport(
      filename: 'f.adi',
      records: [
        _record(_data(at: '2024-07-23T12:00:00Z'), number: 1),
        _record(_data(at: '2024-07-23T12:04:00Z'), number: 2),
        _record(_data(at: '2024-07-23T12:08:00Z'), number: 3),
      ],
      existing: const [],
    );

    // A and B are one contact; C is more than five minutes from A, so it is
    // its own. The point is that this answer does not change with visit order.
    expect(plan.additions, hasLength(2));
  });

  test('records the parser rejected are reported, not imported', () {
    final plan = planAdifImport(
      filename: 'f.adi',
      records: const [],
      existing: const [],
      unusable: [
        _record(_data(), problems: [AdifRecordProblem.noCallsign]),
      ],
    );

    expect(plan.importCount, 0);
    expect(plan.isEmpty, isTrue);
    expect(plan.unusable, hasLength(1));
  });

  test('an imported record with a problem is flagged but still imported', () {
    // suspectFieldLength, not noTimestamp: a dateless record is refused
    // outright now, so it can never reach `flagged`.
    final plan = planAdifImport(
      filename: 'f.adi',
      records: [
        _record(_data(), problems: [AdifRecordProblem.suspectFieldLength]),
      ],
      existing: const [],
    );

    expect(plan.additions, hasLength(1));
    expect(plan.flagged, hasLength(1));
  });

  test('a failed reference hook rides along on the plan', () {
    final plan = planAdifImport(filename: 'f.adi', records: [_record(_data())], existing: const [], failedHooks: {'pota'}, recordsWithFailedHooks: 1);

    expect(plan.failedHooks, contains('pota'));
    expect(plan.recordsWithFailedHooks, 1);
  });

  test('one program failing is not the runtime failing', () {
    // The distinction the summary's wording rests on. A named hook failing
    // leaves every other program's references intact, so the plan must not
    // report it the way it reports a batch that never ran at all.
    final named = planAdifImport(filename: 'f.adi', records: [_record(_data())], existing: const [], failedHooks: {'pota'}, recordsWithFailedHooks: 1);

    expect(named.refsUnavailable, isFalse);
  });

  test("the runtime never running is flagged by the '*' sentinel", () {
    final dead = planAdifImport(filename: 'f.adi', records: [_record(_data())], existing: const [], failedHooks: {'*'}, recordsUnreachable: 1);

    expect(dead.refsUnavailable, isTrue);
  });

  test('planning does not touch the log records it planned against', () {
    // The dialog shows both the plan and the operation underneath it.
    final logged = _logged(_data(theirExtra: {'name': 'Hiram'}));

    planAdifImport(
      filename: 'f.adi',
      records: [
        _record(_data(theirExtra: {'grid': 'FN31'})),
      ],
      existing: [logged],
    );

    expect((logged.data['their'] as Map).containsKey('grid'), isFalse);
  });

  test('a record matches the NEAREST logged contact, not the first in range', () {
    // Two real contacts with one station four minutes apart. Scanning in list
    // order, the 12:04 record also matches the 12:00 row — still inside the
    // window — so both would fold into one, mashing two distinct contacts
    // together and leaving the other row untouched.
    final plan = planAdifImport(
      filename: 'f.adi',
      records: [
        _record(_data(at: '2024-07-23T12:00:00Z', theirExtra: {'name': 'Hiram'}), number: 1),
        _record(_data(at: '2024-07-23T12:04:00Z', theirExtra: {'name': 'Grace'}), number: 2),
      ],
      existing: [
        _logged(_data(at: '2024-07-23T12:00:00Z'), uuid: 'first'),
        _logged(_data(at: '2024-07-23T12:04:00Z'), uuid: 'second'),
      ],
    );

    expect(plan.merges.map((m) => m.uuid).toSet(), {'first', 'second'});
    expect(plan.additions, isEmpty);
    // Each landed on its own contact, not both on the first.
    final byUuid = {for (final m in plan.merges) m.uuid: (m.data['their'] as Map)['name']};
    expect(byUuid, {'first': 'Hiram', 'second': 'Grace'});
  });

  test('re-importing an unchanged file produces no merges at all', () {
    // writeBatch re-stamps updatedAtMillis and clears `synced`, so a no-op
    // merge would push a whole operation back through sync and make every
    // other device see those contacts as newer revisions.
    final logged = _logged(_data(theirExtra: {'name': 'Hiram'}));

    final plan = planAdifImport(filename: 'f.adi', records: [_record(logged.data)], existing: [logged]);

    expect(plan.merges, isEmpty);
    expect(plan.additions, isEmpty);
    expect(plan.isEmpty, isTrue);
    // The one thing that tells an operator "this file is already in your
    // log" rather than "nothing in it was recognized" — merges alone can't,
    // since a no-op merge is deliberately dropped above.
    expect(plan.alreadyLoggedCount, 1);
  });

  group('records that cannot be imported', () {
    test('a dateless contact is refused, not stamped with today', () {
      // writeBatch would default startAtMillis to `now`. A fabricated
      // timestamp is wrong data that looks right: it sorts among the wrong
      // contacts, and because it can never match it duplicates on every
      // re-import.
      final undated = Map<String, dynamic>.from(_data())..remove('startAtMillis');

      final plan = planAdifImport(filename: 'f.adi', records: [_record(undated)], existing: const []);

      expect(plan.additions, isEmpty);
      expect(plan.undated, hasLength(1));
      expect(plan.isEmpty, isTrue);
    });

    test('the two kinds of refusal stay apart', () {
      // The operator is told WHY. Reporting a dateless record as "no callsign"
      // sends them looking for a defect that is not there.
      final undated = Map<String, dynamic>.from(_data())..remove('startAtMillis');

      final plan = planAdifImport(
        filename: 'f.adi',
        records: [_record(undated)],
        existing: const [],
        unusable: [
          _record(_data(), problems: [AdifRecordProblem.noCallsign]),
        ],
      );

      expect(plan.unusable, hasLength(1));
      expect(plan.undated, hasLength(1));
      expect(plan.refusedCount, 2);
    });

    test('a non-numeric timestamp is refused too, not stamped with today', () {
      // Testing for null alone lets '' or 'unknown' through: it matches
      // nothing during planning and writeBatch then defaults it to now.
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [
          _record({..._data(), 'startAtMillis': 'unknown'}),
        ],
        existing: const [],
      );

      expect(plan.additions, isEmpty);
      expect(plan.undated, hasLength(1));
    });
  });

  group('imposing the operation station call', () {
    Map<String, dynamic> from(String our, {String at = '2024-07-23T12:00:00Z', String? name}) => {
      ..._data(at: at, theirExtra: name == null ? null : {'name': name}),
      'our': {'call': our},
    };

    test('an addition is rewritten to the operation station', () {
      final plan = planAdifImport(filename: 'f.adi', records: [_record(from('W1AW/P'))], existing: const [], stationCall: 'KI2D');

      expect((plan.additions.single['our'] as Map)['call'], 'KI2D');
    });

    test('a foreign call still matches a logged contact', () {
      // Without taking our.call out of the comparison, the file's own call
      // would make every record look like a different contact and the whole
      // file would import as duplicates.
      final plan = planAdifImport(
        filename: 'f.adi',
        // The file contributes a name, so the merge has content — an
        // otherwise-identical record is now correctly skipped as a no-op.
        records: [_record(from('W1AW/P', name: 'Hiram'))],
        existing: [_logged(from('KI2D'))],
        stationCall: 'KI2D',
      );

      expect(plan.merges, hasLength(1));
      expect(plan.additions, isEmpty);
      expect(((plan.merges.single.data['our']) as Map)['call'], 'KI2D');
    });

    test('the warning lists what the file said, in order, once each', () {
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [
          _record(from('W1AW'), number: 1),
          _record(from('W1AW/P', at: '2024-07-23T13:00:00Z'), number: 2),
          _record(from('W1AW', at: '2024-07-23T14:00:00Z'), number: 3),
          _record(from('KI2D', at: '2024-07-23T15:00:00Z'), number: 4),
        ],
        existing: const [],
        stationCall: 'KI2D',
      );

      expect(plan.foreignStations, ['W1AW', 'W1AW/P']);
      expect(plan.stationCall, 'KI2D');
    });

    test('a logged contact nothing merges into is NOT warned about', () {
      // Merging is what rewrites an existing call. Scanning the whole log
      // would warn about contacts this import never touches — here the file is
      // all-new, so nothing logged changes.
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [_record(from('KI2D', at: '2024-07-23T18:00:00Z'))],
        existing: [_logged(from('W1AW/P'))],
        stationCall: 'KI2D',
      );

      expect(plan.merges, isEmpty);
      expect(plan.foreignStations, isEmpty);
    });

    test('a contact logged under another station is a different contact', () {
      // One contact is station call, their call, band, mode and time
      // (imports.md §6). Ignoring the call once the match spans the account
      // would fold this row into another station's contact and rewrite it
      // to this operation's call.
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [_record(from('KI2D', name: 'Hiram'))],
        existing: [_logged(from('W1AW/P'))],
        stationCall: 'KI2D',
      );

      expect(plan.merges, isEmpty);
      expect(plan.additions, hasLength(1));
      expect(plan.foreignStations, isEmpty);
    });

    test('a logged contact with no station call still matches, and takes the imposed one', () {
      final logged = {..._data(), 'our': <String, dynamic>{}};
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [_record(from('W1AW/P', name: 'Hiram'))],
        existing: [_logged(logged)],
        stationCall: 'KI2D',
      );

      expect(plan.merges, hasLength(1));
      expect((plan.merges.single.data['our'] as Map)['call'], 'KI2D');
    });

    test("a contact in the target operation matches whatever call it was logged under", () {
      // The operation runs as N0DEV/P but holds a contact logged as N0DEV.
      // Comparing the imposed call against it would add the operation's own
      // contact to it a second time; a contact elsewhere under N0DEV is
      // another station's, and stays apart.
      List<Qso> loggedIn(String operationUuid) => [
        Qso(uuid: 'existing-1', operationUuid: operationUuid, data: {...from('N0DEV'), 'uuid': 'existing-1'}),
      ];
      AdifImportPlan importInto(String target, List<Qso> existing) => planAdifImport(
        filename: 'f.adi',
        records: [_record(from('N0DEV/P', name: 'Hiram'))],
        existing: existing,
        stationCall: 'N0DEV/P',
        operationUuid: target,
      );

      final here = importInto('op', loggedIn('op'));
      expect(here.merges, hasLength(1));
      expect(here.additions, isEmpty);
      expect((here.merges.single.data['our'] as Map)['call'], 'N0DEV/P');
      // Its call is rewritten, which the summary has to say.
      expect(here.foreignStations, ['N0DEV']);

      final elsewhere = importInto('op', loggedIn('another-op'));
      expect(elsewhere.merges, isEmpty);
      expect(elsewhere.additions, hasLength(1));
    });

    test('a file already under the operation station warns about nothing', () {
      final plan = planAdifImport(filename: 'f.adi', records: [_record(from('KI2D'))], existing: const [], stationCall: 'KI2D');

      expect(plan.foreignStations, isEmpty);
    });

    test('a record whose callsign is not a string does not throw', () {
      // Bucketing reads their.call directly. A hard cast would fail the whole
      // import on a record the matcher would simply not match.
      final odd = {
        ..._data(),
        'their': {'call': 42},
      };

      final plan = planAdifImport(filename: 'f.adi', records: [_record(odd)], existing: const []);

      expect(plan.additions, hasLength(1));
    });

    test('without a station call the file keeps its own', () {
      // The other importers this will serve — a whole-history import for
      // worked-before detection — must not rewrite anything.
      final plan = planAdifImport(filename: 'f.adi', records: [_record(from('W1AW/P'))], existing: const []);

      expect((plan.additions.single['our'] as Map)['call'], 'W1AW/P');
      expect(plan.foreignStations, isEmpty);
    });
  });

  group('operation-level references', () {
    Map<String, dynamic> hunting(String park, {required String at}) => {
      ..._data(at: at),
      'refs': [
        {'type': 'potaActivation', 'ref': 'K-0001', 'for': 'operation'},
        {'type': 'pota', 'ref': park},
      ],
    };

    test('a tagged reference is lifted off the contacts', () {
      // ADIF writes the activation onto all 200 records of a park activation
      // because it has nowhere else to put it. The adifImport hook tags it as
      // the operation's, and this is where it gets moved.
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [
          _record(hunting('K-100', at: '2024-07-23T12:00:00Z'), number: 1),
          _record(hunting('K-200', at: '2024-07-23T13:00:00Z'), number: 2),
        ],
        existing: const [],
      );

      expect(plan.hoistedOperationRefs, [
        {'type': 'potaActivation', 'ref': 'K-0001'},
      ]);
      for (final addition in plan.additions) {
        final refs = (addition['refs'] as List).cast<Map>();
        expect(refs.map((r) => r['type']), everyElement('pota'));
      }
    });

    test('the operation keeps its own activity setup', () {
      // Reported, not applied. The operator chose what this operation is; a
      // file dropped in later does not get to redefine it.
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [
          _record(hunting('K-100', at: '2024-07-23T12:00:00Z'), number: 1),
          _record(hunting('K-200', at: '2024-07-23T13:00:00Z'), number: 2),
        ],
        existing: const [],
      );

      // Nothing on the plan asks the caller to touch the operation's refs.
      expect(plan.hoistedOperationRefs, isNotEmpty);
      expect(plan.additions.every((q) => (q['refs'] as List).length == 1), isTrue);
    });

    test('a merge does not carry an operation reference onto a logged contact', () {
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [
          _record(hunting('K-100', at: '2024-07-23T12:00:00Z'), number: 1),
          _record(hunting('K-200', at: '2024-07-23T13:00:00Z'), number: 2),
        ],
        existing: [_logged(_data(at: '2024-07-23T12:01:00Z'))],
      );

      final merged = plan.merges.single;
      final types = (merged.data['refs'] as List).cast<Map>().map((r) => r['type']);
      expect(types, isNot(contains('potaActivation')));
    });
  });

  test('stacking declarations reach the merge', () {
    final plan = planAdifImport(
      filename: 'f.adi',
      records: [
        _record(
          _data(
            extra: {
              'refs': [
                {'type': 'pota', 'ref': 'K-2'},
              ],
            },
          ),
        ),
      ],
      existing: [
        _logged(
          _data(
            extra: {
              'refs': [
                {'type': 'pota', 'ref': 'K-1'},
              ],
            },
          ),
        ),
      ],
      multiRefTypes: {'pota'},
    );

    expect(plan.merges.single.refs, hasLength(2));
  });

  group('which contact each record became', () {
    // The Logs view counts a file's unique contacts from this: a record
    // naming the wrong one, or none, reads as a repeat that is not, or hides
    // one that is.
    test('a merge, a no-op match, a fold and an addition each name theirs', () {
      final plan = planAdifImport(
        filename: 'f.adi',
        records: [
          _record(_data(their: 'W1AW', theirExtra: {'name': 'Hiram'}), number: 1),
          _record(_data(their: 'K1AB'), number: 2),
          _record(_data(their: 'N0NEW'), number: 3),
          _record(_data(their: 'N0NEW', at: '2024-07-23T12:02:00Z', theirExtra: {'name': 'Ann'}), number: 4),
        ],
        existing: [
          _logged(_data(their: 'W1AW'), uuid: 'w1aw'),
          _logged(_data(their: 'K1AB'), uuid: 'k1ab'),
        ],
      );

      final added = plan.additions.single['uuid'] as String;
      expect(plan.qsoForRecord, {1: 'w1aw', 2: 'k1ab', 3: added, 4: added});
    });

    test('a refused record names none', () {
      final undated = Map<String, dynamic>.from(_data())..remove('startAtMillis');
      final plan = planAdifImport(filename: 'f.adi', records: [_record(undated)], existing: const []);

      expect(plan.qsoForRecord, isEmpty);
    });
  });

  test('a pinned record merges into its contact even when the matcher would not', () {
    // A changed row found by its logger key (imports.md §3): its band was
    // corrected, so call-band-mode-time matching no longer finds it.
    final plan = planAdifImport(
      filename: 'f.adi',
      records: [_record(_data(their: 'W1AW', band: '40m'), number: 7)],
      existing: const [],
      pinned: {7: _logged(_data(their: 'W1AW'), uuid: 'w1aw')},
    );

    expect(plan.additions, isEmpty);
    expect(plan.merges.single.data['band'], '40m');
    expect(plan.qsoForRecord, {7: 'w1aw'});
  });

  test("a pinned record's times replace its contact's", () {
    // The row's start was corrected in the logger. Merging widens times to
    // cover both records, which would leave one contact spanning the old
    // time and the new.
    final plan = planAdifImport(
      filename: 'f.adi',
      records: [
        _record(_data(at: '2024-07-23T13:00:00Z', extra: {'endAtMillis': _at('2024-07-23T13:02:00Z')}), number: 7),
      ],
      existing: const [],
      pinned: {
        7: _logged(_data(extra: {'endAtMillis': _at('2024-07-23T12:05:00Z')}), uuid: 'w1aw'),
      },
    );

    expect(plan.merges.single.data['startAtMillis'], _at('2024-07-23T13:00:00Z'));
    expect(plan.merges.single.data['endAtMillis'], _at('2024-07-23T13:02:00Z'));
  });

  // A hook's answer crosses the extension host, which can hand back a whole
  // number as a double; written as it came, an end read as `int` throws.
  test("a pinned record's end is read as its start is", () {
    final plan = planAdifImport(
      filename: 'f.adi',
      records: [
        _record(_data(at: '2024-07-23T13:00:00Z', extra: {'endAtMillis': _at('2024-07-23T13:02:00Z').toDouble()}), number: 7),
      ],
      existing: const [],
      pinned: {7: _logged(_data(), uuid: 'w1aw')},
    );

    expect(plan.merges.single.data['endAtMillis'], isA<int>());
    expect(plan.merges.single.data['endAtMillis'], _at('2024-07-23T13:02:00Z'));
  });

  test('a pinned record with no end drops the end that went with the old time', () {
    // Corrected two hours earlier, with no end of its own: kept, the old end
    // would stretch the contact from 12:00 to 14:02.
    final plan = planAdifImport(
      filename: 'f.adi',
      records: [_record(_data(at: '2024-07-23T12:00:00Z'), number: 7)],
      existing: const [],
      pinned: {
        7: _logged(
          _data(at: '2024-07-23T14:00:00Z', extra: {'endAtMillis': _at('2024-07-23T14:02:00Z')}),
          uuid: 'w1aw',
        ),
      },
    );

    expect(plan.merges.single.data['startAtMillis'], _at('2024-07-23T12:00:00Z'));
    expect(plan.merges.single.data.containsKey('endAtMillis'), isFalse);
  });

  test('a pinned record with no end, at the same start, keeps the end', () {
    // A pull's ADIF often carries no TIME_OFF. Dropped, the end would go
    // on every pull, and the merge would re-sync a contact nothing changed.
    final logged = _logged(
      _data(at: '2024-07-23T14:00:00Z', extra: {'endAtMillis': _at('2024-07-23T14:02:00Z')}),
      uuid: 'w1aw',
    );
    final plan = planAdifImport(
      filename: 'f.adi',
      records: [_record(_data(at: '2024-07-23T14:00:00Z'), number: 7)],
      existing: const [],
      pinned: {7: logged},
    );

    expect(plan.merges, isEmpty, reason: 'nothing about the contact changed');
    expect(plan.qsoForRecord, {7: 'w1aw'});
  });

  group('logger-key pins', () {
    // The logger key names a contact logged as W1AW/P; imported into an
    // operation running as N0DEV, the merge would stamp N0DEV on it.
    final theirs = Qso(
      uuid: 'other',
      operationUuid: 'elsewhere',
      data: {
        ..._data(their: 'K1AB'),
        'our': {'call': 'W1AW/P'},
        'uuid': 'other',
      },
    );
    final record = _record(_data(their: 'K1AB', band: '40m'), number: 7);
    ImportTriage pinning(Qso qso) =>
        ImportTriage(draft: null, toPlan: [record], unusable: const [], pinned: {7: qso.uuid}, pinnedQsos: [qso], deletedContacts: const {});

    test("never take over another station's contact", () {
      expect(loggerKeyPins(pinning(theirs), [record], stationCall: 'N0DEV', operationUuid: 'op'), isEmpty);
    });

    test('take a contact of the operation imported into, whatever call it was logged under', () {
      final here = Qso(uuid: 'other', operationUuid: 'op', data: theirs.data);
      expect(loggerKeyPins(pinning(here), [record], stationCall: 'N0DEV', operationUuid: 'op'), {7: here});
    });

    test("take a contact of the record's own station", () {
      final ours = Qso(
        uuid: 'mine',
        operationUuid: 'elsewhere',
        data: {
          ..._data(their: 'K1AB'),
          'uuid': 'mine',
        },
      );
      expect(loggerKeyPins(pinning(ours), [record]), {7: ours});
    });
  });

  group('paced', () {
    // A whole-log file the log already holds is a merge per row, run on the
    // UI isolate: planned in one task, it freezes the window with the import
    // dialog's bars stuck on their last values. The rows must take several
    // pause budgets to plan even on a fast machine, or there is no pause to
    // see.
    const rows = 60000;
    Map<String, dynamic> row(int i) => _data(
      their: 'K${i}X',
      at: DateTime.utc(2024).add(Duration(minutes: i)).toIso8601String(),
    );
    final records = [
      for (var i = 0; i < rows; i++) _record({...row(i), 'notes': 'from the file'}, number: i + 1),
    ];
    final existing = [for (var i = 0; i < rows; i++) _logged(row(i), uuid: 'u$i')];

    test('gives the event loop turns while it plans, and reports how far it got', () async {
      var turns = 0;
      final timer = Timer.periodic(Duration.zero, (_) => turns++);
      final shares = <double>[];
      await planAdifImportPaced(filename: 'f.adi', records: records, existing: existing, onProgress: shares.add);
      timer.cancel();

      expect(turns, greaterThan(0));
      expect(shares.length, greaterThan(2));
      expect(shares, orderedEquals([...shares]..sort()), reason: 'the bar never goes back');
      expect(shares.last, 1);
    });

    test('plans what the plain call plans', () async {
      final plain = planAdifImport(filename: 'f.adi', records: records, existing: existing);
      final paced = await planAdifImportPaced(filename: 'f.adi', records: records, existing: existing);
      expect([for (final q in paced.merges) q.data], [for (final q in plain.merges) q.data]);
      expect(paced.merges, hasLength(rows));
      expect(paced.qsoForRecord, plain.qsoForRecord);
    });
  });
}
