// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The QSO edit pane's form reads a callsign lookup's guess for its entity line
// and its faint placeholders. Extensions assemble that guess and nothing
// enforces its types, so a cast on one wrong-typed field throws while the
// pane is built: the operator taps to edit a contact and no pane opens.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart' show locationForStatedGrid;
import 'package:halo_widgets/src/qso_edit_pane.dart'
    show
        buildQsoEditFormDefinition,
        dateFieldError,
        gridFieldError,
        ourGridOverrides,
        paneStartAtMillis,
        parseTypedDate,
        parseTypedTime,
        theirEntityDisplay,
        timeFieldError,
        typedStartAtMillis;

void main() {
  Map<String, dynamic> formFor(Map<String, dynamic> guess) => buildQsoEditFormDefinition(
    defaultOperatorCall: 'N0DEV',
    ourGridHint: null,
    defaultPosition: '',
    showPositionField: false,
    their: const {'call': 'W1AW'},
    guess: guess,
    rstPaneKeyOrder: const ['sent', 'rcvd'],
    rstPlaceholder: '59',
    powerShown: false,
    composing: false,
    currentMode: 'SSB',
  );

  Object? placeholderOf(Map<String, dynamic> form, String key) =>
      (form['elements'] as List).cast<Map<String, dynamic>>().firstWhere((e) => e['key'] == key)['placeholder'];

  test('a wrong-typed guess field leaves its placeholder empty, and the others filled', () {
    final form = formFor({
      'name': 7,
      'city': 'Newington',
      'state': true,
      'entityPrefix': 'K',
      'county': 3,
      'arrlSection': ['CT'],
    });
    expect(placeholderOf(form, 'theirName'), isNull);
    expect(placeholderOf(form, 'theirCity'), 'Newington');
    expect(placeholderOf(form, 'theirState'), isNull);
    expect(placeholderOf(form, 'theirCounty'), isNull);
    expect(placeholderOf(form, 'theirArrlSection'), isNull);
  });

  test('the entity line shows the name alone when the guessed prefix is the wrong type, and nothing for a wrong-typed name', () {
    expect(theirEntityDisplay(null, {'entityName': 'United States', 'entityPrefix': 291}), 'United States');
    expect(theirEntityDisplay(null, {'entityName': 291, 'entityPrefix': 'K'}), isNull);
  });

  group('ourGridOverrides', () {
    test('writes nothing for a field left as shown, whatever its case', () {
      // The uppercase formatter rewrites the whole field on any keystroke; a
      // case change read as an edit would pin the contact to its own
      // displayed square and drop the finer coordinate behind it.
      expect(ourGridOverrides('FN31PR', 'FN31pr'), isNull);
      expect(ourGridOverrides('', ''), isNull);
    });

    test('a typed locator brings its own center as the pair', () {
      final center = locationForStatedGrid('FN20aa')!;
      // `gridSource` goes too: left, a chase contact's `refs` would go on
      // telling ADIF the operator's square is a park's published one.
      expect(ourGridOverrides('fn20aa', 'FN31pr'), {'grid': 'FN20aa', 'gridSource': null, 'lat': center.latitude, 'lon': center.longitude});
    });

    test('emptied, all three go', () {
      // A grid cleared with its pair left behind would leave the contact
      // placed by a coordinate the operator just took away.
      expect(ourGridOverrides('  ', 'FN31pr'), {'grid': null, 'gridSource': null, 'lat': null, 'lon': null});
    });
  });

  test('a grid field refuses text that names no square, and nothing else', () {
    // An empty field clears the grid, which is the operator's to do; any
    // well-formed length and case is a square.
    for (final ok in ['', '  ', 'FN31', 'fn31pr', 'FN31PR', 'FN31pr44', 'FN31pr44ab']) {
      expect(gridFieldError(ok), isNull, reason: ok);
    }
    // Stored, each would be a square that names no place, and the pair
    // written with it would erase the coordinate the contact had.
    for (final bad in ['FN3', 'FN31p', 'FN31ZZ', 'HELLO', 'SS00']) {
      expect(gridFieldError(bad), 'Needs 4, 6, 8 or 10 characters, like FN31pr', reason: bad);
    }
  });

  test('a time reads with or without its colon, and three digits are always HMM', () {
    // Logs are typed from paper as 0802; 082 could be 08:02 or 08:20, and
    // 12:5 could be 12:05 or 12:50: a guess either way stamps the contact
    // wrong in silence. Seconds are read past, as the field always took them.
    final read = {
      for (final typed in ['08:02', '8:02', '0802', '802', ' 2359 ', '0000', '08:02:30', '12:5', '082', '2400', '1260', '12', '12:345', '1:2:3', '', 'abc'])
        typed: parseTypedTime(typed),
    };
    expect(read, {
      '08:02': (hour: 8, minute: 2),
      '8:02': (hour: 8, minute: 2),
      '0802': (hour: 8, minute: 2),
      '802': (hour: 8, minute: 2),
      ' 2359 ': (hour: 23, minute: 59),
      '0000': (hour: 0, minute: 0),
      '08:02:30': (hour: 8, minute: 2),
      '12:5': null,
      '082': null,
      '2400': null,
      '1260': null,
      '12': null,
      '12:345': null,
      '1:2:3': null,
      '': null,
      'abc': null,
    });
    expect((timeFieldError('0802'), timeFieldError('082')), (null, 'Not a time: type it like 0802 or 08:02'));
  });

  test('the pane stamps a colonless time it was given', () {
    final result = {'date': '2026-09-20', 'time': '802'};
    expect(paneStartAtMillis(result, '2026-09-20', '10:00'), DateTime.utc(2026, 9, 20, 8, 2).millisecondsSinceEpoch);
  });

  test('a date reads with or without its dashes, and a day the calendar lacks is refused, not rolled over', () {
    // DateTime.utc turns 2026-02-30 into March 2 without a word: a contact
    // stamped two days from where the operator put it. 0026 is a dropped
    // digit, not a year anyone logs in.
    final read = {
      for (final typed in [
        '2026-12-12',
        '20261212',
        '2026-2-3',
        ' 2024-02-29 ',
        '2026-02-29',
        '2026-02-30',
        '2026-13-01',
        '20260230',
        '12/12/2026',
        '261212',
        '0026-09-20',
        '',
      ])
        typed: parseTypedDate(typed),
    };
    expect(read, {
      '2026-12-12': (year: 2026, month: 12, day: 12),
      '20261212': (year: 2026, month: 12, day: 12),
      '2026-2-3': (year: 2026, month: 2, day: 3),
      ' 2024-02-29 ': (year: 2024, month: 2, day: 29),
      '2026-02-29': null,
      '2026-02-30': null,
      '2026-13-01': null,
      '20260230': null,
      '12/12/2026': null,
      '261212': null,
      '0026-09-20': null,
      '': null,
    });
    expect((dateFieldError('20261212'), dateFieldError('2026-02-30')), (null, 'Not a date: type it like 2026-12-12 or 20261212'));
  });

  test('a time still at the minute shown keeps its seconds, even under a new date; a new minute starts at :00', () {
    final before = DateTime.utc(2026, 9, 20, 10, 0, 37, 250).millisecondsSinceEpoch;
    expect(typedStartAtMillis('2026-09-21', '10:00', beforeMillis: before), DateTime.utc(2026, 9, 21, 10, 0, 37, 250).millisecondsSinceEpoch);
    expect(typedStartAtMillis('2026-09-20', '10:01', beforeMillis: before), DateTime.utc(2026, 9, 20, 10, 1).millisecondsSinceEpoch);
    expect(paneStartAtMillis({'date': '2026-02-30', 'time': '10:00'}, '2026-09-20', '10:00', beforeMillis: before), isNull);
  });

  test('Our grid hints the place the contact falls back to', () {
    final form = buildQsoEditFormDefinition(
      defaultOperatorCall: '',
      ourGridHint: 'FN31pr',
      defaultPosition: '',
      showPositionField: false,
      their: null,
      guess: null,
      rstPaneKeyOrder: const ['sent', 'rcvd'],
      rstPlaceholder: null,
      powerShown: false,
      composing: true,
      currentMode: 'SSB',
    );
    expect(placeholderOf(form, 'ourGrid'), 'FN31pr');
  });
}
