// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which station calls a contact was made under. On an operation run under
// several calls, who is present changes as the operation goes on, and each
// call's submission has to hold exactly the contacts made while it was on
// the air — so a contact records the calls as it is logged, and nothing
// that changes the operation afterwards may move the contacts behind it.

import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

void main() {
  Operation operation(String calls, {List<String>? off}) => Operation(uuid: 'op', data: {'stationCall': calls, stationCallsOffKey: ?off});

  Qso contact(String uuid, {List<String>? calls, String ourCall = 'N0A', int at = 1000}) => Qso(
    uuid: uuid,
    operationUuid: 'op',
    data: {
      'their': {'call': 'W1AW'},
      'our': {'call': ourCall, ourStationCallsKey: ?calls},
      'band': '20m',
      'startAtMillis': at,
    },
  );

  group('onAirStationCalls', () {
    test('leaves out the calls marked off', () {
      expect(onAirStationCalls(operation('N0A, N0B, N0C', off: ['N0B'])), ['N0A', 'N0C']);
    });

    test('puts every call back on the air rather than none', () {
      // A stale off-list synced from a device that saw a different list must
      // not leave the next contact belonging to no submission at all.
      expect(onAirStationCalls(operation('N0A, N0B', off: ['N0A', 'N0B'])), ['N0A', 'N0B']);
    });
  });

  group('qsoWithStationCalls', () {
    test('stamps a new contact with the calls on the air, first of them as our call', () {
      final stamped = qsoWithStationCalls({'band': '20m'}, operation('N0A, N0B', off: ['N0A']));
      expect(stamped['our'], {
        'call': 'N0B',
        ourStationCallsKey: ['N0B'],
      });
    });

    test('keeps the station call another program logged under, first and listed even when unchecked here', () {
      // WSJT-X ran as N0B: its contact is N0B's, whatever HaLo's checkboxes
      // say — they do not govern the other program. Restamped to N0A it would
      // leave N0B's submission.
      final stamped = qsoWithStationCalls({
        'band': '20m',
        'our': {'call': 'N0B'},
      }, operation('N0A, N0B, N0C', off: ['N0B']));
      expect(stamped['our'], {
        'call': 'N0B',
        ourStationCallsKey: ['N0B', 'N0A', 'N0C'],
      });
    });

    test('leaves a contact timed in a stretch run under other calls to that stretch', () {
      // Back-dated past a break that changed the calls: today's on-air set
      // says nothing about it, and stamped with it the contact would leave
      // the submissions of the calls it was made under.
      final qso = {'band': '20m'};
      expect(qsoWithStationCalls(qso, operation('N0C, N0D'), segment: {'stationCall': 'N0A, N0B'}), same(qso));
      expect(stationCallsOfOur(asQsonMap(qsoWithStationCalls(qso, operation('N0C, N0D'), segment: {'stationCall': 'N0C,N0D'})['our'])), ['N0C', 'N0D']);
    });

    test("leaves a contact naming another station's call alone", () {
      // Not one of the operation's calls: the import panels flag it, and a
      // stamp would hide it under ours.
      final qso = {
        'band': '20m',
        'our': {'call': 'W9XYZ'},
      };
      expect(qsoWithStationCalls(qso, operation('N0A, N0B')), same(qso));
    });

    test('leaves a one-call operation alone', () {
      // Its segment's call already says everything; a list would copy
      // our.call onto every contact of every ordinary log.
      final qso = {
        'band': '20m',
        'our': <String, dynamic>{'call': 'N0A'},
      };
      expect(qsoWithStationCalls(qso, operation('N0A')), same(qso));
    });

    test('never re-stamps a saved contact', () {
      // Re-saving an old contact to fix a typo must not hand it to whoever
      // is on the air now.
      final qso = {
        'uuid': 'q1',
        'band': '20m',
        'our': <String, dynamic>{'call': 'N0A'},
      };
      expect(qsoWithStationCalls(qso, operation('N0A, N0B', off: ['N0A'])), same(qso));
    });

    test('keeps calls a contact already names', () {
      final stamped = qsoWithStationCalls({
        'band': '20m',
        'our': {
          'call': 'N0A',
          ourStationCallsKey: ['N0A'],
        },
      }, operation('N0A, N0B'));
      expect(stationCallsOfOur(asQsonMap(stamped['our'])), ['N0A']);
    });

    test('reaches every contact logged through qsoWithOperator', () {
      // The one stamp every logging path already applies; a path that
      // stamped the operator and not the calls would file its contacts
      // under every call on the list.
      final stamped = qsoWithOperator({'band': '20m'}, operation('N0A, N0B', off: ['N0B']));
      expect(stationCallsOfOur(asQsonMap(stamped['our'])), ['N0A']);
    });
  });

  group('contactUsesStationCall', () {
    final segmented = SegmentedOperation.from(operation: operation('N0A, N0B').data, qsos: const []);

    test('a listed contact belongs only to the calls it lists', () {
      final qso = contact('q1', calls: ['N0A']);
      expect(contactUsesStationCall(qso, segmented, 'N0A'), isTrue);
      expect(contactUsesStationCall(qso, segmented, 'N0B'), isFalse, reason: 'N0B was off the air when it was made');
    });

    test('an unlisted contact belongs to every call of its segment', () {
      final qso = contact('q1');
      expect(contactUsesStationCall(qso, segmented, 'N0A'), isTrue);
      expect(contactUsesStationCall(qso, segmented, 'N0B'), isTrue);
    });
  });

  test('allStationCallsOf keeps a call taken off the list while contacts still name it', () {
    // Without it, removing N0B would drop N0B's submission without a word.
    final segmented = SegmentedOperation.from(operation: operation('N0A').data, qsos: const []);
    expect(
      allStationCallsOf(segmented, [
        contact('q1', calls: ['N0A', 'N0B']),
      ]),
      ['N0A', 'N0B'],
    );
  });

  group('freezeStationCallsUpdates', () {
    test('pins unlisted contacts to the calls they were made under', () {
      final updates = freezeStationCallsUpdates(operation('N0A').data, [
        contact('q1'),
        contact('q2', calls: ['N0A']),
      ]);
      expect(updates.map((qso) => qso.uuid), ['q1'], reason: 'a listed contact is never rewritten');
      expect(stationCallsOfOur(asQsonMap(updates.single.data['our'])), ['N0A']);
    });
  });

  group('respreadStationCallsUpdates', () {
    test('a corrected call replaces the typo only where it was', () {
      final updates = respreadStationCallsUpdates(
        [
          contact('typo', calls: ['N0A', 'N0BB'], ourCall: 'N0A'),
          contact('without', calls: ['N0A'], ourCall: 'N0A'),
        ],
        removed: {'N0BB'},
        added: ['N0B'],
        fromMillis: 0,
      );
      expect(
        {for (final qso in updates) qso.uuid: stationCallsOfOur(asQsonMap(qso.data['our']))},
        {
          'typo': ['N0A', 'N0B'],
        },
        reason: 'a contact made while the call was off does not gain it',
      );
    });

    test('a corrected first call stays first, and our.call names it', () {
      // Appended instead, the contact's our.call would become the second call
      // while the contacts listing nothing are restamped to the corrected
      // first — one operation split across two calls in the Logs view.
      final updates = respreadStationCallsUpdates(
        [
          contact('q1', calls: ['K1ABX', 'N0B'], ourCall: 'K1ABX'),
        ],
        removed: {'K1ABX'},
        added: ['K1ABC'],
        fromMillis: 0,
      );
      expect(stationCallsOfOur(asQsonMap(updates.single.data['our'])), ['K1ABC', 'N0B']);
      expect(updates.single.ourCall, 'K1ABC');
    });

    test('a call added outright joins every listed contact', () {
      final updates = respreadStationCallsUpdates(
        [
          contact('q1', calls: ['N0A']),
        ],
        removed: const {},
        added: ['N0C'],
        fromMillis: 0,
      );
      expect(stationCallsOfOur(asQsonMap(updates.single.data['our'])), ['N0A', 'N0C']);
    });

    test('a contact left with no call goes back to following its segment', () {
      final updates = respreadStationCallsUpdates(
        [
          contact('q1', calls: ['N0B'], ourCall: 'N0B'),
        ],
        removed: {'N0B'},
        added: const [],
        fromMillis: 0,
      );
      expect(stationCallsOfOur(asQsonMap(updates.single.data['our'])), isNull);
    });

    test('an earlier segment is left as it was', () {
      expect(
        respreadStationCallsUpdates(
          [
            contact('q1', calls: ['N0B'], at: 500),
          ],
          removed: {'N0B'},
          added: ['N0C'],
          fromMillis: 1000,
        ),
        isEmpty,
      );
    });
  });

  test('withStationCallsOff leaves the station call exactly as stored', () {
    // Respaced, it reads as a changed segment and the save restamps the log.
    final data = withStationCallsOff({'stationCall': 'N0A,N0B'}, {'N0B'});
    expect(data['stationCall'], 'N0A,N0B');
    expect(data[stationCallsOffKey], ['N0B']);
  });

  group('withStationCalls', () {
    test('keeps only off-marks for calls still listed', () {
      // A call removed while off and typed back later must join on the air.
      final data = withStationCalls(operation('N0A, N0B, N0C', off: ['N0B', 'N0C']).data, ['N0A', 'N0C', 'N0D']);
      expect(Operation(uuid: 'op', data: data).stationCalls, ['N0A', 'N0C', 'N0D']);
      expect(data[stationCallsOffKey], ['N0C']);
    });

    test('drops the off-list for a single call', () {
      expect(withStationCalls(operation('N0A, N0B', off: ['N0B']).data, ['N0A']).containsKey(stationCallsOffKey), isFalse);
    });

    // In one `stationCall`, app-polo would read the list as a single call
    // named "K8ERS, W8BKS, N0ABC": no files for W8BKS or N0ABC, and that
    // string as STATION_CALLSIGN in K8ERS's.
    test("writes an operation app-polo made back in app-polo's shape", () {
      final data = withStationCalls(_polo, ['K8ERS', 'W8BKS', 'N0ABC']);
      expect(data, containsPair('stationCall', 'K8ERS'));
      expect(data, containsPair('stationCallPlusArray', ['W8BKS', 'N0ABC']));
      expect(data, containsPair('stationCallPlus', 'K8ERS+2'), reason: 'app-polo titles the operation from it');
      expect(Operation(uuid: 'op', data: data).stationCalls, ['K8ERS', 'W8BKS', 'N0ABC']);

      final one = withStationCalls(_polo, ['K8ERS']);
      expect(one, containsPair('stationCallPlusArray', null), reason: 'null, not absent, so a call taken off stays off on every device');
      expect(Operation(uuid: 'op', data: one).stationCalls, ['K8ERS']);
      expect(withStationCalls(one, ['K8ERS', 'W8BKS']), containsPair('stationCallPlusArray', ['W8BKS']), reason: 'still app-polo\'s with one call');
    });

    test("writes HaLo's own several calls in app-polo's shape too", () {
      // An operation made here syncs to app-polo just the same, and the
      // joined field is the same malformed call there.
      final data = withStationCalls(operation('N0A, N0B').data, ['N0A', 'N0B', 'N0C']);
      expect(data, containsPair('stationCall', 'N0A'));
      expect(data, containsPair('stationCallPlusArray', ['N0B', 'N0C']));
      expect(data, containsPair('allStationCalls', 'N0A, N0B, N0C'));
      expect(data, containsPair('stationCallPlus', 'N0A+2'));
      expect(Operation(uuid: 'op', data: data).stationCalls, ['N0A', 'N0B', 'N0C']);
    });

    test('reads an entry holding a space as two calls, as app-polo does', () {
      // Kept whole, "W1AW K1ABC" would be the first call, which app-polo's
      // shape cannot hold: read back, the list would lose N0DEV.
      final data = withStationCalls(operation('N0DEV').data, ['W1AW K1ABC', 'N0DEV']);
      expect(data['stationCall'], 'W1AW');
      expect(Operation(uuid: 'op', data: data).stationCalls, ['W1AW', 'K1ABC', 'N0DEV']);
      expect(splitStationCalls('W1AW K1ABC,N0DEV'), ['W1AW', 'K1ABC', 'N0DEV']);
    });

    test("leaves one call alone in `stationCall`, without app-polo's keys", () {
      // Written on every single-call operation, the keys would put the
      // shape's guard in front of every reader for nothing.
      final data = withStationCalls(operation('N0A, N0B').data, ['N0A']);
      expect(data['stationCall'], 'N0A');
      expect(data.keys.toSet().intersection(poloStationCallKeys.toSet()), isEmpty);
    });
  });

  // An operation app-polo made reaches HaLo with its first call in
  // `stationCall` and the others beside it. Read as `stationCall` alone, the
  // other calls owe no files, and the first call's files carry the contacts
  // the operators made with each other as QSOs with itself.
  group("app-polo's several calls", () {
    // A hook splitting `stationCall` would see the first call alone, and one
    // reading both shapes would count the others twice.
    test('reach a hook in the one field, without the keys beside it', () {
      final data = withJoinedStationCalls(_polo);
      expect(data['stationCall'], 'K8ERS, W8BKS');
      expect(data.keys.toSet().intersection(poloStationCallKeys.toSet()), isEmpty);
      expect(withJoinedStationCalls(operation('N0A,N0B').data)['stationCall'], 'N0A,N0B', reason: 'a joined field is passed as stored');
    });

    test('are read as the operation\'s calls, the first one first', () {
      final operation = Operation(uuid: 'op', data: _polo);
      expect(operation.stationCalls, ['K8ERS', 'W8BKS']);
      expect(operation.stationCall, 'K8ERS, W8BKS', reason: 'the field as HaLo writes it, for every reader of the raw string');
    });

    test('give way to a segment run under a call of its own', () {
      // The segment inherits the base operation's other keys; reading them
      // under its own call would hand that stretch to calls not on the air.
      final segmented = SegmentedOperation.from(
        operation: _polo,
        qsos: [
          Qso(
            uuid: 'b',
            operationUuid: 'op',
            data: {
              'band': 'event',
              'startAtMillis': 2000,
              'event': {
                'event': 'break',
                'operation': {'stationCall': 'N0X'},
              },
            },
          ),
        ],
      );
      expect(segmented.allStationCalls, ['K8ERS', 'W8BKS', 'N0X']);
      expect(segmented.segmentUses(3000, 'W8BKS'), isFalse);
      expect(segmented.segmentUses(1000, 'W8BKS'), isTrue);
    });

    test('stay with the segment opened under them when the operation moves on', () {
      // app-polo merges a segment row over the operation, so the row states
      // them in its shape: a joined list there is one malformed call in its
      // Cabrillo. Restating only the first, the segment would read the
      // others off the base, which lists the calls on the air NOW.
      final override = segmentOverrideOf(_polo);
      expect(override['stationCall'], 'K8ERS');
      expect(override['stationCallPlusArray'], ['W8BKS']);
      final later = {
        ..._polo,
        'stationCallPlusArray': ['N0ABC'],
        'allStationCalls': 'K8ERS, N0ABC',
        'stationCallPlus': 'K8ERS+1',
      };
      final segmented = SegmentedOperation.from(operation: later, qsos: [_break(2000, override)]);
      expect(segmented.segmentUses(3000, 'W8BKS'), isTrue, reason: 'W8BKS was on the air in that stretch');
      expect(segmented.segmentUses(3000, 'N0ABC'), isFalse, reason: 'N0ABC joined after it');
    });

    test("take the others off the operation in a segment that names its first call alone", () {
      // Older builds restate only `stationCall` on an app-polo operation, and
      // devices still running them keep writing such rows. Read as the whole
      // list, every stretch after one would drop W8BKS from its files.
      final segmented = SegmentedOperation.from(
        operation: _polo,
        qsos: [
          _break(2000, {'stationCall': 'K8ERS'}),
        ],
      );
      expect(segmented.segmentUses(3000, 'W8BKS'), isTrue);
    });

    group('sealing a segment row', () {
      test("states app-polo's keys absent on a row naming one call, when the operation moves", () {
        expect(withCallsSealed({'stationCall': 'K8ERS'}, bare: true), {'stationCall': 'K8ERS', for (final key in poloStationCallKeys) key: null});
        // On an operation already in the shape, such a row means the first
        // call of the base's list: sealed, its stretch would lose the others.
        expect(withCallsSealed({'stationCall': 'K8ERS'}, bare: false), {'stationCall': 'K8ERS'});
      });

      test("puts a row naming several calls in app-polo's shape, whether or not the operation moves", () {
        // app-polo merges the row over the operation, and reads the joined
        // list as one call for that stretch.
        final sealed = {
          'stationCall': 'K8ERS',
          'stationCallPlusArray': ['W8BKS'],
          'allStationCalls': 'K8ERS, W8BKS',
          'stationCallPlus': 'K8ERS+1',
        };
        expect(withCallsSealed({'stationCall': 'K8ERS, W8BKS'}, bare: false), sealed);
        expect(withCallsSealed({'stationCall': 'K8ERS, W8BKS', for (final key in poloStationCallKeys) key: null}, bare: true), sealed);
        expect(withCallsSealed(sealed, bare: true), same(sealed));
      });

      test('counts an operation app-polo keeps under one call as not yet in its shape', () {
        // Its rows were written under one call; a second one joining would
        // reach them unless the move seals them.
        const one = {'stationCall': 'K8ERS', 'allStationCalls': 'K8ERS', 'stationCallPlus': 'K8ERS'};
        expect(movesIntoPoloShape(one, _polo), isTrue);
        expect(
          movesIntoPoloShape(_polo, {
            ..._polo,
            'stationCallPlusArray': ['W8BKS', 'N0ABC'],
          }),
          isFalse,
        );
      });
    });

    // An extension reads `stationCall` alone: handed app-polo's shape, it
    // sees the first call, so a panel lists one station and a scorer counts
    // the other operators' contacts as a guest's.
    test('reach every hook joined, in the operation and in each segment', () {
      final args = {
        'operation': _polo,
        'segments': [
          {'fromMillis': 0, 'operation': _polo},
        ],
      };
      final handed = operationArgsForExtensions(args, (_) => false);
      expect((handed['operation'] as Map)['stationCall'], 'K8ERS, W8BKS');
      expect((handed['segments'] as List).single['operation']['stationCall'], 'K8ERS, W8BKS');
      final halo = operation('N0A,N0B').data;
      final joined = {
        'operation': halo,
        'segments': [
          {'fromMillis': 0, 'operation': halo},
          {
            'fromMillis': 1000,
            'operation': {...halo, ...segmentOverrideOf(halo)},
          },
        ],
      };
      // A segment row states app-polo's keys as nulls; read as app-polo's
      // shape, HaLo's own calls would be rebuilt on every hook call.
      expect(identical(operationArgsForExtensions(joined, (_) => false), joined), isTrue, reason: 'the filter runs on every hook call');
    });
  });
}

Qso _break(int at, Map<String, dynamic> override) => Qso(
  uuid: 'b$at',
  operationUuid: 'op',
  data: {
    'band': 'event',
    'startAtMillis': at,
    'event': {'event': 'break', 'operation': override},
  },
);

/// An operation as app-polo stores two station calls.
const _polo = <String, dynamic>{
  'stationCall': 'K8ERS',
  'stationCallPlusArray': ['W8BKS'],
  'allStationCalls': 'K8ERS,W8BKS',
  'stationCallPlus': 'K8ERS+1',
};
