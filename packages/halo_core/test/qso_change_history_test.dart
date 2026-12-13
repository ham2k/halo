// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A contact's history (docs/design/data-model.md § A contact's history). What
// it promises the operator: a contact that came from elsewhere says so, and a
// change can be told apart from the value it replaced — so a lost value can
// be found again, and later undone. A rule that slips either loses that value
// silently or buries it under entries that say nothing.

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

const _operator = QsoChangeSource('halo:ab34f098:KI2D');
const _minute = 60 * 1000;
const _hour = 60 * _minute;

Map<String, dynamic> _contact({Map<String, dynamic> their = const {}, Map<String, dynamic> extra = const {}}) => {
  'band': '20m',
  'mode': 'CW',
  'startAtMillis': 1000,
  'their': {'call': 'W1AW', ...their},
  ...extra,
};

void main() {
  group('what a change replaced', () {
    test('our and their are recorded field by field, so a correction to one field does not copy the whole party', () {
      final previous = qsoChangePrevious(_contact(their: {'name': 'John Dee', 'state': 'CT'}), _contact(their: {'name': 'John Doe', 'state': 'CT'}));
      expect(previous, {
        'their': {'name': 'John Dee'},
      });
    });

    test('a field that had no value is recorded as null, so an import that only filled gaps can still be undone', () {
      final previous = qsoChangePrevious(_contact(), _contact(their: {'state': 'CT'}, extra: {'notes': 'nice'}));
      expect(previous, {
        'notes': null,
        'their': {'state': null},
      });
    });

    test('an empty string is no value: an editor writing "" where a field was absent changed nothing', () {
      expect(qsoChangePrevious(_contact(), _contact(their: {'name': ''}, extra: {'notes': ''})), isNull);
    });

    test('guess fields are tracked one by one, the raw lookup records are not', () {
      final previous = qsoChangePrevious(
        _contact(
          their: {
            'guess': {'name': 'JOHN DEE', 'grid': 'FN31'},
            'lookups': [
              {'source': 'qrz', 'name': 'JOHN DEE'},
            ],
          },
        ),
        _contact(
          their: {
            'guess': {'name': 'JOHN DEE', 'grid': 'FN20'},
            'lookups': [
              {'source': 'qrz', 'name': 'JOHN DEE', 'grid': 'FN20'},
            ],
          },
        ),
      );
      expect(previous, {
        'their': {
          'guess': {'grid': 'FN31'},
        },
      });
    });

    test('bookkeeping is not a change: stamps, transfer records and the history itself', () {
      final before = _contact(extra: {'updatedAtMillis': 1, 'syncedAtMillis': 1, 'updatedOnDeviceId': 'aaaa'});
      final after = _contact(
        extra: {
          'updatedAtMillis': 2,
          'syncedAtMillis': 2,
          'updatedOnDeviceId': 'bbbb',
          qsoTransferKey: {
            'qrz:ki2d': {'id': '123'},
          },
          qsoHistoryKey: [
            {'atMillis': 1, 'source': 'n1mm'},
          ],
        },
      );
      expect(qsoChangePrevious(before, after), isNull);
    });

    test('refs are one value: half a ref list cannot be restored on its own', () {
      final previous = qsoChangePrevious(
        _contact(
          extra: {
            'refs': [
              {'type': 'potaActivation', 'ref': 'US-0001'},
            ],
          },
        ),
        _contact(
          extra: {
            'refs': [
              {'type': 'potaActivation', 'ref': 'US-0002'},
            ],
          },
        ),
      );
      expect(previous, {
        'refs': [
          {'type': 'potaActivation', 'ref': 'US-0001'},
        ],
      });
    });

    test('a lookup within twelve hours of the contact being logged records nothing', () {
      // The guess a contact is logged with, offline or partial, is settled by
      // the lookups that follow: an entry for each would mark nearly every
      // contact. Logged is when it happened or, for one that arrived from
      // elsewhere, when it arrived.
      Map<String, dynamic> withGuess(String name, {Map<String, dynamic> extra = const {}}) => _contact(
        their: {
          'guess': {'name': name},
        },
        extra: extra,
      );
      Map<String, dynamic> looked(Map<String, dynamic> before, int atMillis) => withQsoChange(
        before: before,
        after: {
          ...before,
          'their': {
            'call': 'W1AW',
            'guess': {'name': 'JOHN DOE'},
          },
        },
        source: QsoChangeSource.lookup,
        atMillis: atMillis,
      );
      expect(looked(withGuess('JOHN'), 1000 + 11 * _hour).containsKey(qsoHistoryKey), isFalse);
      expect(qsoHistoryOf(looked(withGuess('JOHN'), 1000 + 12 * _hour)).single['source'], 'lookup');
      final imported = withGuess(
        'JOHN',
        extra: {
          qsoHistoryKey: [
            {'atMillis': 100 * _hour, 'source': 'import:qson'},
          ],
        },
      );
      expect(qsoHistoryOf(looked(imported, 101 * _hour)), hasLength(1), reason: 'imported an hour ago: the lookup records nothing');
      expect(qsoHistoryOf(looked(imported, 113 * _hour)), hasLength(2));
      // A copy of a log keeps the history it carries, its own origin first:
      // the import that brought it here is the latest origin.
      final reimported = withGuess(
        'JOHN',
        extra: {
          qsoHistoryKey: [
            {'atMillis': 0, 'source': 'n1mm'},
            {'atMillis': 100 * _hour, 'source': 'import:qson'},
          ],
        },
      );
      expect(qsoHistoryOf(looked(reimported, 101 * _hour)), hasLength(2));
      // A paper log typed in today: when it happened is long past, when it
      // was logged is now.
      final typedLate = withGuess('JOHN', extra: {'createdAtMillis': 100 * _hour});
      expect(looked(typedLate, 101 * _hour).containsKey(qsoHistoryKey), isFalse);
      // A creation stamp that is not a number falls back to when it
      // happened, rather than to the epoch, where every lookup records.
      final garbled = withGuess('JOHN', extra: {'createdAtMillis': 'soon', 'startAtMillis': 100 * _hour});
      expect(looked(garbled, 101 * _hour).containsKey(qsoHistoryKey), isFalse);
    });

    test('a lookup filling a guess that was empty records nothing, replacing one does', () {
      const later = 1000 + 13 * _hour;
      final empty = _contact();
      final filled = _contact(
        their: {
          'guess': {'name': 'JOHN DEE'},
        },
      );
      final replaced = _contact(
        their: {
          'guess': {'name': 'JOHN DOE'},
        },
      );
      expect(withQsoChange(before: empty, after: filled, source: QsoChangeSource.lookup, atMillis: later)[qsoHistoryKey], isNull);
      expect(qsoHistoryOf(withQsoChange(before: filled, after: replaced, source: QsoChangeSource.lookup, atMillis: later)), [
        {
          'atMillis': later,
          'source': 'lookup',
          'previous': {
            'their': {
              'guess': {'name': 'JOHN DEE'},
            },
          },
        },
      ]);
    });
  });

  group('entries', () {
    test('a change appends an entry after the stored ones, naming its source and file', () {
      final before = _contact(
        their: {'name': 'John Dee'},
        extra: {
          qsoHistoryKey: [
            {'atMillis': 5, 'source': 'n1mm'},
          ],
        },
      );
      final after = _contact(their: {'name': 'John Doe'});
      final result = withQsoChange(
        before: before,
        after: after,
        source: QsoChangeSource.import('adif', file: 'log.adi'),
        atMillis: 10,
      );
      expect(qsoHistoryOf(result), [
        {'atMillis': 5, 'source': 'n1mm'},
        {
          'atMillis': 10,
          'source': 'import:adif',
          'file': 'log.adi',
          'previous': {
            'their': {'name': 'John Dee'},
          },
        },
      ]);
    });

    test('a write without a source keeps the stored history its own copy lacks', () {
      // The caller's copy predates the entry; writing it as given would
      // erase the record of a change nobody undid.
      final stored = _contact(
        extra: {
          qsoHistoryKey: [
            {'atMillis': 5, 'source': 'n1mm'},
          ],
        },
      );
      final result = withQsoChange(
        before: stored,
        after: _contact(their: {'name': 'John'}),
        atMillis: 10,
      );
      expect(qsoHistoryOf(result), [
        {'atMillis': 5, 'source': 'n1mm'},
      ]);
    });

    test('repeated edits from one source within the window fold into one entry keeping the oldest value', () {
      final v1 = _contact(their: {'name': 'Jon'});
      final v2 = withQsoChange(
        before: v1,
        after: _contact(their: {'name': 'John'}),
        source: _operator,
        atMillis: 0,
      );
      final v3 = withQsoChange(
        before: v2,
        after: {
          ...v2,
          'their': {'call': 'W1AW', 'name': 'John Dee'},
          'notes': 'park',
        },
        source: _operator,
        atMillis: 9 * _minute,
      );
      expect(qsoHistoryOf(v3), [
        {
          'atMillis': 0,
          'source': _operator.source,
          'previous': {
            'their': {'name': 'Jon'},
            'notes': null,
          },
        },
      ]);
    });

    test('an edit set back within the window leaves no entry behind', () {
      final v1 = _contact(their: {'name': 'Jon'});
      final v2 = withQsoChange(
        before: v1,
        after: _contact(their: {'name': 'John'}),
        source: _operator,
        atMillis: 0,
      );
      final v3 = withQsoChange(
        before: v2,
        after: {
          ...v2,
          'their': {'call': 'W1AW', 'name': 'Jon'},
        },
        source: _operator,
        atMillis: _minute,
      );
      expect(v3.containsKey(qsoHistoryKey), isFalse);
    });

    test('two imports of one file each keep their own entry, naming their own import', () {
      // The entry is the contact's link to the file row that changed it
      // (imports.md §1). Folded together, the second import's file row would
      // name changes the contact no longer says it made.
      final v1 = _contact(their: {'name': 'Jon'});
      final first = QsoChangeSource.import('adif', file: 'log.adi', importFile: 'file-1');
      final second = QsoChangeSource.import('adif', file: 'log.adi', importFile: 'file-2');
      final v2 = withQsoChange(
        before: v1,
        after: _contact(their: {'name': 'John'}),
        source: first,
        atMillis: _minute,
      );
      final v3 = withQsoChange(before: v2, after: {...v2, 'notes': 'a'}, source: second, atMillis: 2 * _minute);
      expect([for (final entry in qsoHistoryOf(v3)) entry['importFile']], ['file-1', 'file-2']);
      expect(qsoHistoryOf(withQsoOrigin(_contact(), first, atMillis: 0)).single['importFile'], 'file-1');
    });

    test('no fold past the window, across sources, or into an origin entry', () {
      final v1 = _contact(
        their: {'name': 'Jon'},
        extra: {
          qsoHistoryKey: [
            {'atMillis': 0, 'source': 'halo:ab34f098:KI2D'},
          ],
        },
      );
      // An origin from the same source string still says where the contact
      // came from; folding into it would turn that into a change.
      final v2 = withQsoChange(before: v1, after: {...v1, 'notes': 'a'}, source: _operator, atMillis: _minute);
      final v3 = withQsoChange(before: v2, after: {...v2, 'notes': 'b'}, source: QsoChangeSource.import('adif'), atMillis: 2 * _minute);
      final v4 = withQsoChange(before: v3, after: {...v3, 'notes': 'c'}, source: _operator, atMillis: 3 * _minute);
      final v5 = withQsoChange(before: v4, after: {...v4, 'notes': 'd'}, source: _operator, atMillis: 14 * _minute);
      expect(
        [for (final entry in qsoHistoryOf(v5)) (entry['atMillis'], (entry['previous'] as Map?)?['notes'])],
        [(0, null), (_minute, null), (2 * _minute, 'a'), (3 * _minute, 'b'), (14 * _minute, 'c')],
      );
    });

    test('a delete records that the contact was not deleted, and one taken back within the window leaves nothing', () {
      Qso at(Map<String, dynamic> data, int atMillis, {required bool deleted}) =>
          Qso(uuid: 'q', operationUuid: 'op', data: {...data, 'updatedAtMillis': atMillis}, deleted: deleted);
      final deleted = qsoDataWithDeletion(at(_contact(), _minute, deleted: false), deleted: true, source: _operator);
      expect(qsoHistoryOf(deleted).single, {
        'atMillis': _minute,
        'source': 'halo:ab34f098:KI2D',
        'previous': {'deleted': false},
      });
      final restored = qsoDataWithDeletion(at(deleted, 2 * _minute, deleted: true), deleted: false, source: _operator);
      expect(restored.containsKey(qsoHistoryKey), isFalse);
      final restoredLater = qsoDataWithDeletion(at(deleted, 20 * _minute, deleted: true), deleted: false, source: _operator);
      expect(
        [for (final entry in qsoHistoryOf(restoredLater)) entry['previous']],
        [
          {'deleted': false},
          {'deleted': true},
        ],
      );
    });

    test('a delete folding into an edit keeps what the edit replaced, a filled field too', () {
      // Checked against the contact as the delete leaves it, not the flag
      // alone: a field the edit filled reads as back where it started.
      final edited = withQsoChange(before: _contact(), after: {..._contact(), 'notes': 'x'}, source: _operator, atMillis: _minute);
      final deleted = qsoDataWithDeletion(
        Qso(uuid: 'q', operationUuid: 'op', data: {...edited, 'updatedAtMillis': 2 * _minute}),
        deleted: true,
        source: _operator,
      );
      expect(qsoHistoryOf(deleted).single['previous'], {'notes': null, 'deleted': false});
    });

    test('a delete records nothing for a marker, a contact already deleted, or a write without a source', () {
      final contact = Qso(uuid: 'q', operationUuid: 'op', data: {..._contact(), 'updatedAtMillis': _minute});
      expect(qsoDataWithDeletion(contact, deleted: true, source: null).containsKey(qsoHistoryKey), isFalse);
      final gone = Qso(uuid: 'q', operationUuid: 'op', data: contact.data, deleted: true);
      expect(qsoDataWithDeletion(gone, deleted: true, source: _operator).containsKey(qsoHistoryKey), isFalse);
      final marker = Qso(uuid: 'q', operationUuid: 'op', data: {...contact.data, 'band': 'event'});
      expect(qsoDataWithDeletion(marker, deleted: true, source: _operator).containsKey(qsoHistoryKey), isFalse);
    });

    test('an origin goes after the history a copy already carries', () {
      final copy = _contact(
        extra: {
          qsoHistoryKey: [
            {'atMillis': 5, 'source': 'n1mm'},
          ],
        },
      );
      expect(qsoHistoryOf(withQsoOrigin(copy, QsoChangeSource.import('qson', file: 'op.qson'), atMillis: 10)), [
        {'atMillis': 5, 'source': 'n1mm'},
        {'atMillis': 10, 'source': 'import:qson', 'file': 'op.qson'},
      ]);
    });

    test('an entry a file holds with its time as a string keeps that time, and sorts by it', () {
      // Read as pending, the file's origin would be re-dated to the import.
      final copy = _contact(
        extra: {
          qsoHistoryKey: [
            {'atMillis': '5', 'source': 'n1mm'},
          ],
        },
      );
      final history = qsoHistoryOf(withQsoOrigin(copy, QsoChangeSource.import('qson'), atMillis: 10));
      expect(history.first, {'atMillis': '5', 'source': 'n1mm'});
      expect(mergeQsoHistories([history.last], [history.first]).first['source'], 'n1mm');
    });

    test('a link names the calling app when it says who it is', () {
      expect(QsoChangeSource.link(from: 'hunter://done').source, 'link:hunter://done');
      expect(QsoChangeSource.link(from: ' ').source, 'link');
      // The rest of a callback URL can carry a session, into a history that
      // syncs and exports.
      expect(QsoChangeSource.link(from: 'https://hunter.example/cb?session=abc123').source, 'link:https://hunter.example');
      expect(QsoChangeSource.link(from: 'not a url').source, 'link');
    });

    test('an operator source names the device by the eight characters PoLo uses, and the operator when there is one', () {
      expect(QsoChangeSource.operator(deviceId: 'ab34f098-1111-4222-8333-444455556666', operator: 'KI2D').source, 'halo:ab34f098:KI2D');
      expect(QsoChangeSource.operator(deviceId: 'ab34f098-1111-4222-8333-444455556666').source, 'halo:ab34f098');
    });
  });

  group('combining two copies', () {
    test('entries from both sides survive, once each, oldest first', () {
      final merged = mergeQsoHistories(
        [
          {'atMillis': 5, 'source': 'n1mm'},
          {
            'atMillis': 20,
            'source': 'lookup',
            'previous': {'notes': 'x'},
          },
        ],
        [
          {'atMillis': 5, 'source': 'n1mm'},
          {
            'atMillis': 10,
            'source': 'halo:ab34f098',
            'previous': {'notes': null},
          },
        ],
      );
      expect([for (final entry in merged) entry['atMillis']], [5, 10, 20]);
    });

    test('two imports at one revision are two entries, one per import file', () {
      // Two devices importing one file stamp their own file rows; one entry
      // kept for both would drop the link to the other's.
      final merged = mergeQsoHistories(
        [
          {'atMillis': 10, 'source': 'import:adif', 'file': 'log.adi', 'importFile': 'file-1'},
        ],
        [
          {'atMillis': 10, 'source': 'import:adif', 'file': 'log.adi', 'importFile': 'file-2'},
        ],
      );
      expect([for (final entry in merged) entry['importFile']], unorderedEquals(['file-1', 'file-2']));
    });

    test('one entry is one entry whether its time was written as an integer or a float', () {
      // Told apart, both copies stay and their previous values never combine.
      final merged = mergeQsoHistories(
        [
          {
            'atMillis': 10,
            'source': 'lookup',
            'previous': {'notes': 'x'},
          },
        ],
        [
          {
            'atMillis': 10.0,
            'source': 'lookup',
            'previous': {'freq': 7000},
          },
        ],
      );
      expect(merged.single['previous'], {'notes': 'x', 'freq': 7000});
    });

    test('entries at the same time keep their order, however many there are', () {
      // Swapped, the latest entry, the one a change folds into, would depend
      // on the sort; past 31 entries List.sort no longer keeps ties in place.
      final entries = [
        for (var i = 0; i < 40; i++) {'atMillis': 5, 'source': 's$i'},
      ];
      expect([for (final entry in mergeQsoHistories(entries, const [])) entry['source']], [for (var i = 0; i < 40; i++) 's$i']);
    });

    test('one entry folded on one side and not the other keeps every field either recorded', () {
      final merged = mergeQsoHistories(
        [
          {
            'atMillis': 5,
            'source': 'halo:ab34f098',
            'previous': {
              'their': {'name': 'Jon'},
            },
          },
        ],
        [
          {
            'atMillis': 5,
            'source': 'halo:ab34f098',
            'previous': {
              'their': {'name': 'Jon', 'state': null},
              'notes': null,
            },
          },
        ],
      );
      expect(merged, [
        {
          'atMillis': 5,
          'source': 'halo:ab34f098',
          'previous': {
            'their': {'name': 'Jon', 'state': null},
            'notes': null,
          },
        },
      ]);
    });

    test('an import merge keeps the stored history when the file record carries none', () {
      final stored = _contact(
        extra: {
          qsoHistoryKey: [
            {'atMillis': 5, 'source': 'n1mm'},
          ],
        },
      );
      final fromFile = _contact(
        extra: {
          qsoHistoryKey: [
            {'atMillis': 7, 'source': 'import:qson'},
          ],
        },
      );
      expect([for (final entry in qsoHistoryOf(mergeQsos(stored, fromFile))) entry['atMillis']], [5, 7]);
    });

    test('an edit saved over a concurrent revision keeps the entry that revision brought', () {
      final base = _contact(their: {'name': 'Jon'});
      final current = {
        ...base,
        'notes': 'from lookup',
        qsoHistoryKey: [
          {
            'atMillis': 5,
            'source': 'lookup',
            'previous': {'notes': null},
          },
        ],
      };
      final edited = _contact(their: {'name': 'John'});
      final merged = mergeConcurrentEdit(base: base, current: current, edited: edited);
      expect(qsoHistoryOf(merged), hasLength(1));
      expect((merged['their'] as Map)['name'], 'John');
    });
  });

  group('the repository', () {
    late HaLoDatabase db;
    late QsosRepository qsos;
    late List<String> editedIn;

    setUp(() {
      db = HaLoDatabase(NativeDatabase.memory());
      editedIn = [];
      qsos = QsosRepository(
        db,
        editorSource: (operationUuid) async {
          editedIn.add(operationUuid);
          return _operator;
        },
      );
    });
    tearDown(() => db.close());

    Future<Map<String, dynamic>> stored(String uuid) async => (await qsos.get(uuid))!.data;

    test('a contact is stamped with when it was first written, unless a copy brings its own', () async {
      // The lookup quiet window counts from it: a back-dated contact typed in
      // today was logged today, on the clock revisions are stamped by.
      final typed = await qsos.add('op', _contact());
      expect((await stored(typed.uuid))['createdAtMillis'], typed.updatedAtMillis);
      await qsos.writeBatch(
        operationUuid: 'op',
        inserts: [
          {..._contact(), 'uuid': 'copied', 'createdAtMillis': 5},
        ],
        updates: const [],
      );
      expect((await stored('copied'))['createdAtMillis'], 5);
    });

    test('a contact the operator logs has no history; one from an integration starts with its origin', () async {
      final logged = await qsos.add('op', _contact());
      final captured = await qsos.add('op', _contact(), origin: const QsoChangeSource('n1mm'));
      expect((await stored(logged.uuid)).containsKey(qsoHistoryKey), isFalse);
      final origin = qsoHistoryOf(await stored(captured.uuid)).single;
      expect(origin['source'], 'n1mm');
      // The entry is the revision that wrote it.
      expect(origin['atMillis'], (await stored(captured.uuid))['updatedAtMillis']);
    });

    test('a contact composed from another app\'s link is logged with its origin stamped by the write', () async {
      // The entry rode the logging fields with no time of its own; left
      // unstamped it could never be told apart, merged, or ordered.
      final qso = await qsos.add('op', {
        ..._contact(),
        qsoHistoryKey: [QsoChangeSource.link(from: 'hunter://').pendingOrigin()],
      });
      final data = await stored(qso.uuid);
      expect(qsoHistoryOf(data), [
        {'atMillis': data['updatedAtMillis'], 'source': 'link:hunter://'},
      ]);
    });

    test('a linked origin goes only on a contact with a call the link named', () async {
      // The link's fields outlive its call: a contact the operator typed
      // over them is not the other app's.
      final origin = QsoChangeSource.link(from: 'hunter://').pendingOrigin(forCalls: ['W1AW', 'K1ABC']);
      final named = await qsos.add('op', {
        ..._contact(their: {'call': 'k1abc'}),
        qsoHistoryKey: [origin],
      });
      final typed = await qsos.add('op', {
        ..._contact(their: {'call': 'N0CALL'}),
        qsoHistoryKey: [origin],
      });
      expect(qsoHistoryOf(await stored(named.uuid)).single, {'atMillis': named.updatedAtMillis, 'source': 'link:hunter://'});
      expect((await stored(typed.uuid)).containsKey(qsoHistoryKey), isFalse);
    });

    test("an operator edit records what it replaced, under the editing device and the contact's operation", () async {
      final qso = await qsos.add('op', _contact(their: {'name': 'Jon'}));
      await qsos.update(
        Qso(
          uuid: qso.uuid,
          operationUuid: 'op',
          data: _contact(their: {'name': 'John'}),
        ),
        basedOn: qso,
      );
      expect(editedIn, ['op']);
      expect(
        qsoHistoryOf(await stored(qso.uuid)).single,
        containsPair('previous', {
          'their': {'name': 'Jon'},
        }),
      );
    });

    test('a write that is not the operator, with no source, adds nothing and erases nothing', () async {
      final qso = await qsos.add('op', _contact(), origin: const QsoChangeSource('n1mm'));
      // The caller's copy carries no history: a bookkeeping write that wrote
      // it as given would erase the origin.
      await qsos.update(
        Qso(
          uuid: qso.uuid,
          operationUuid: 'op',
          data: _contact(their: {'name': 'John'}),
        ),
        operatorEdit: false,
      );
      expect(editedIn, isEmpty);
      expect(qsoHistoryOf(await stored(qso.uuid)).map((e) => e['source']), ['n1mm']);
    });

    test('a stored contact that cannot be read is reported when a write replaces it', () async {
      // Replaced silently, the contact it held is gone with nothing saying so.
      final reported = <String>[];
      onUnreadableQsoRow = (row) => reported.add('${row.uuid} ${row.problem.name}');
      addTearDown(() => onUnreadableQsoRow = null);
      Future<void> insert(String uuid, String data) => db.into(db.qsos).insert(QsosCompanion.insert(uuid: uuid, operation: 'op', data: Value(data)));
      await insert('corrupt', '{"their": {"call"');
      await insert('not-a-map', '[]');
      for (final uuid in ['corrupt', 'not-a-map']) {
        await qsos.update(
          Qso(uuid: uuid, operationUuid: 'op', data: _contact()),
          operatorEdit: false,
          source: QsoChangeSource.lookup,
        );
      }
      expect(reported, ['corrupt notJson', 'not-a-map notAnObject']);
      expect((await stored('corrupt'))['their'], {'call': 'W1AW'});
    });

    test('deleting a contact records it under the operator, or the source given, and restoring it right away takes it back', () async {
      final qso = await qsos.add('op', _contact(), origin: const QsoChangeSource('n1mm'));
      await qsos.softDelete(qso);
      expect(editedIn, ['op']);
      expect((await qsos.get(qso.uuid))!.deleted, isTrue);
      final history = qsoHistoryOf(await stored(qso.uuid));
      expect(history.map((e) => e['source']), ['n1mm', 'halo:ab34f098:KI2D']);
      expect(history.last['previous'], {'deleted': false});
      await qsos.undelete(qso);
      expect(qsoHistoryOf(await stored(qso.uuid)).map((e) => e['source']), ['n1mm']);
      await qsos.softDelete(qso, source: const QsoChangeSource('n1mm'));
      expect(qsoHistoryOf(await stored(qso.uuid)).last, containsPair('source', 'n1mm'));
    });

    test('timeline markers keep no history', () async {
      final marker = await qsos.addEvent('op', kind: 'break', atMillis: 1000);
      await qsos.update(Qso(uuid: marker.uuid, operationUuid: 'op', data: {...marker.data, 'startAtMillis': 2000}));
      expect((await stored(marker.uuid)).containsKey(qsoHistoryKey), isFalse);
      // An import inserts a file's markers beside its contacts, under the same source.
      await qsos.writeBatch(
        operationUuid: 'op',
        inserts: [
          {
            ...marker.data,
            'uuid': 'imported-marker',
            qsoHistoryKey: [
              {'source': 'n1mm'},
            ],
          },
        ],
        updates: const [],
        source: QsoChangeSource.import('qson'),
      );
      expect((await stored('imported-marker')).containsKey(qsoHistoryKey), isFalse);
    });

    test('an import names itself on what it adds and on what it merges into, with or without plan snapshots', () async {
      final existing = await qsos.add('op', _contact(their: {'name': 'Jon'}));
      final source = QsoChangeSource.import('adif', file: 'log.adi');
      await qsos.writeBatch(
        operationUuid: 'op',
        inserts: [
          _contact(their: {'call': 'K1ABC'}),
        ],
        updates: [
          Qso(
            uuid: existing.uuid,
            operationUuid: 'op',
            data: _contact(their: {'name': 'Jon', 'state': 'CT'}),
          ),
        ],
        source: source,
      );
      final all = await qsos.forOperation('op');
      final added = all.firstWhere((q) => q.uuid != existing.uuid);
      expect(qsoHistoryOf(added.data).single, allOf(containsPair('source', 'import:adif'), containsPair('file', 'log.adi')));
      expect(qsoHistoryOf(await stored(existing.uuid)).single['previous'], {
        'their': {'state': null},
      });
    });

    test('a batch without a source records nothing', () async {
      final existing = await qsos.add('op', _contact());
      await qsos.writeBatch(
        operationUuid: 'op',
        inserts: [
          _contact(their: {'call': 'K1ABC'}),
        ],
        updates: [
          Qso(
            uuid: existing.uuid,
            operationUuid: 'op',
            data: _contact(their: {'operatorCall': 'KI2D'}),
          ),
        ],
      );
      for (final qso in await qsos.forOperation('op')) {
        expect(qso.data.containsKey(qsoHistoryKey), isFalse);
      }
    });
  });

  group('what a merge would change', () {
    // An import's summary lists what it overwrites, because replacing a
    // value is the only part of a merge the operator can lose anything to.
    // Counting a fill as a replacement buries the real ones; missing a nested
    // field hides the commonest overwrite, a name or a park.
    test('a value replaced is listed by its path with both values, and a field filled is only counted', () {
      final changes = qsoMergeChanges(
        _contact(their: {'name': 'Hiram'}, extra: {'notes': 'rig A'}),
        _contact(their: {'name': 'Hyrum', 'state': 'CT'}, extra: {'notes': 'rig B', 'power': '5'}),
      );
      expect(changes.replaced, unorderedEquals([(field: 'their.name', was: 'Hiram', now: 'Hyrum'), (field: 'notes', was: 'rig A', now: 'rig B')]));
      expect(changes.filled, 2);
    });

    test('a park or a key added beside the ones logged is a fill, but one dropped or changed is a replacement', () {
      const park = {'type': 'pota', 'ref': 'US-1234'};
      const other = {'type': 'pota', 'ref': 'US-5678'};
      final added = qsoMergeChanges(
        _contact(
          extra: {
            'refs': [park],
            'qsl': {'sent': 'Y'},
          },
        ),
        _contact(
          extra: {
            'refs': [park, other],
            'qsl': {'sent': 'Y', 'rcvd': 'Y'},
          },
        ),
      );
      expect(added.replaced, isEmpty);
      expect(added.filled, 2);
      final swapped = qsoMergeChanges(
        _contact(
          extra: {
            'refs': [park],
          },
        ),
        _contact(
          extra: {
            'refs': [other],
          },
        ),
      );
      expect(swapped.replaced.map((change) => change.field), ['refs']);
    });

    test('a value the merge clears is a replacement, and a merge that changes nothing reports nothing', () {
      final cleared = qsoMergeChanges(_contact(extra: {'notes': 'rig A'}), _contact());
      expect(cleared.replaced, [(field: 'notes', was: 'rig A', now: null)]);
      final same = qsoMergeChanges(_contact(their: {'name': 'Hiram'}), _contact(their: {'name': 'Hiram'}));
      expect(same.replaced, isEmpty);
      expect(same.filled, 0);
    });
  });
}
