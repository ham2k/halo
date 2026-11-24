// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A park across several states asks which one the station is in, and the
// answer is the operation's state too. `refsFollowOperationState` keeps the
// two telling one story. The traps: a second park of a two-fer, or a state
// typed on the Location screen, leaving a park naming a state the station has
// left — and POTA then crediting that park's activation to it; the rule
// overwriting an answer the operator gave on purpose; and a malformed field
// from an extension or synced data throwing instead of being ignored.

import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

Map<String, dynamic> _park(String ref, {String? state, List<String> choices = const ['NY', 'PA']}) => {
  'type': 'potaActivation',
  'ref': ref,
  'locationChoices': choices,
  'state': ?state,
};

List<Object?> _states(Map<String, dynamic> data) => [for (final ref in data['refs'] as List) (ref as Map)['state']];

void main() {
  group('refsFollowOperationState', () {
    test('a park still asking takes the operation\'s state when it is one of its choices', () {
      final after = {
        'state': 'NY',
        'refs': [_park('US-4556')],
      };
      expect(refsFollowOperationState(null, after), isTrue);
      expect(_states(after), ['NY']);
    });

    test('a state the park does not list leaves it asking', () {
      final after = {
        'state': 'CT',
        'refs': [_park('US-4556')],
      };
      expect(refsFollowOperationState(null, after), isFalse);
      expect(_states(after), [null]);
    });

    test('when the operation moves, the parks that answered with the old state move with it', () {
      final before = {'state': 'NY'};
      final after = {
        'state': 'PA',
        'refs': [_park('US-4556', state: 'PA'), _park('US-4557', state: 'NY')],
      };
      expect(refsFollowOperationState(before, after), isTrue);
      expect(_states(after), ['PA', 'PA']);
    });

    test('a park answered with some other state keeps the operator\'s answer', () {
      // Only an answer that agreed with the operation is known to have meant
      // "where the operation is"; any other was picked for that park.
      final before = {'state': 'NY'};
      final after = {
        'state': 'PA',
        'refs': [
          _park('US-4556', state: 'VT', choices: ['VT', 'PA']),
        ],
      };
      expect(refsFollowOperationState(before, after), isFalse);
      expect(_states(after), ['VT']);
    });

    test('a park that cannot follow the move keeps its answer rather than losing it', () {
      final before = {'state': 'NY'};
      final after = {
        'state': 'CT',
        'refs': [_park('US-4556', state: 'NY')],
      };
      expect(refsFollowOperationState(before, after), isFalse);
      expect(_states(after), ['NY']);
    });

    test('parks that followed GPS ask again while the refined state is unknown', () {
      final before = {'state': 'NY', 'gpsState': 'NY'};
      final pending = <String, dynamic>{
        'refs': [
          _park('US-4556', state: 'NY'),
          _park('US-4557', state: 'VT', choices: ['NY', 'VT']),
        ],
      };
      expect(refsFollowOperationState(before, pending), isTrue);
      expect(_states(pending), [null, 'VT']);
      final refined = {...pending, 'state': 'PA', 'gpsState': 'PA'};
      expect(refsFollowOperationState(pending, refined), isTrue);
      expect(_states(refined), ['PA', 'VT']);
    });

    test('codes match whatever their case, and the park keeps its own spelling', () {
      final after = {
        'state': 'NY',
        'refs': [
          _park('US-4556', choices: ['Ny', 'Pa']),
        ],
      };
      refsFollowOperationState(null, after);
      expect(_states(after), ['Ny']);
    });

    test('choices that are not a list of codes are no choices, and nothing throws', () {
      final after = {
        'state': 'NY',
        'refs': [
          {'type': 'potaActivation', 'ref': 'US-4556', 'locationChoices': 'NY,PA'},
          'not a ref',
        ],
      };
      expect(refsFollowOperationState(null, after), isFalse);
    });
  });

  group('OperationsRepository.saveData', () {
    late HaLoDatabase db;
    tearDown(() async => db.close());

    // Refs reach an operation from the Maps tab, a deep link and an import as
    // well as the setup sheet, and a state is set from more places than one:
    // the save is where none of them can skip the rule.
    test('fills a park from the operation\'s state on any save', () async {
      db = HaLoDatabase(NativeDatabase.memory());
      final operations = OperationsRepository(db);
      final op = await operations.create(stationCall: 'N0DEV');
      await operations.saveData(
        Operation(
          uuid: op.uuid,
          data: {
            ...op.data,
            'state': 'PA',
            'refs': [_park('US-4556')],
          },
        ),
      );
      expect(_states((await operations.get(op.uuid))!.data), ['PA']);
    });
  });
}
