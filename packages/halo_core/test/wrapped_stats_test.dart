// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Wrapped's numbers, app-polo's computeWrappedStats spec: each is something an
// operator reads on a slide and shares, so a miscount is told to the world.

import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

int _at(String iso) => DateTime.parse(iso).millisecondsSinceEpoch;

Map<String, dynamic> _merge(Map<String, dynamic> base, Map<String, dynamic> extra) => {...base, ...extra};

Qso _qso(String iso, String? theirCall, [Map<String, dynamic> extra = const {}, String operation = 'op1']) {
  return Qso(
    uuid: '$iso-$theirCall',
    operationUuid: operation,
    deleted: extra['deleted'] == true,
    data: _merge({
      'startAtMillis': _at(iso),
      'band': '20m',
      'mode': 'SSB',
      'our': {'call': 'N0CALL'},
      'their': {'call': ?theirCall},
    }, extra),
  );
}

List<Qso> _many(int count, [Map<String, dynamic> extra = const {}]) => [
  for (var i = 0; i < count; i++) _qso('2026-03-01T${(10 + i ~/ 60).toString().padLeft(2, '0')}:${(i % 60).toString().padLeft(2, '0')}:00Z', 'K${i}AA', extra),
];

WrappedStats _compute(
  List<Qso> qsos, {
  Map<String, Map<String, dynamic>> operations = const {},
  Iterable<String> priorEntities = const [],
  int utcOffsetMinutes = 0,
}) => computeWrappedStats(qsos: qsos, year: 2026, operations: operations, priorEntities: priorEntities, utcOffsetMinutes: utcOffsetMinutes);

void main() {
  test("counts a UTC calendar year, so a New Year's Eve contact in the Americas belongs to the next year", () {
    final stats = _compute([
      _qso('2025-12-31T23:59:59Z', 'K1OLD'),
      _qso('2026-01-01T00:00:00Z', 'K1FIRST'), // Still Dec 31st evening on the US east coast
      _qso('2026-12-31T23:59:59Z', 'K1LAST'),
      _qso('2027-01-01T00:00:00Z', 'K1NEXT'),
    ]);
    expect(stats.qsoCount, 2);
    expect(stats.first?.call, 'K1FIRST');
    expect(stats.last?.call, 'K1LAST');
  });

  test('combines every call the operator used into one Wrapped', () {
    final stats = _compute([
      _qso('2026-02-01T10:00:00Z', 'K1A'),
      _qso('2026-02-01T10:01:00Z', 'K1B', {
        'our': {'call': 'N0CALL/P'},
      }),
      _qso('2026-02-01T10:02:00Z', 'K1C', {
        'our': {'call': 'N0CALL/P'},
      }),
    ]);
    expect(stats.qsoCount, 3);
    expect(stats.ourCalls, [(key: 'N0CALL/P', count: 2), (key: 'N0CALL', count: 1)]);
  });

  test('leaves deleted contacts out, since the operator removed them from their log', () {
    final stats = _compute([
      _qso('2026-02-01T10:00:00Z', 'K1A'),
      _qso('2026-02-01T10:01:00Z', 'K1B', {'deleted': true}),
    ]);
    expect(stats.qsoCount, 1);
  });

  test("leaves out start and break rows, which mark the log but aren't contacts", () {
    final stats = _compute([
      _qso('2026-05-01T10:00:00Z', 'K1A'),
      _qso('2026-05-01T10:05:00Z', null, {
        'band': 'event',
        'event': {'event': 'break'},
      }),
    ]);
    expect(stats.qsoCount, 1);
  });

  test("is only offered from $wrappedMinQsos contacts up, so a handful doesn't make a thin, sad deck", () {
    expect(_compute(_many(wrappedMinQsos - 1)).eligible, isFalse);
    expect(_compute(_many(wrappedMinQsos)).eligible, isTrue);
  });

  test('finds the best 60-minute rate across hour boundaries, not per clock hour', () {
    final stats = _compute([
      _qso('2026-05-01T10:40:00Z', 'K1A'),
      _qso('2026-05-01T10:50:00Z', 'K1B'),
      _qso('2026-05-01T11:10:00Z', 'K1C'),
      _qso('2026-05-01T11:39:00Z', 'K1D'),
      _qso('2026-05-01T11:45:00Z', 'K1E'),
    ]);
    expect(stats.bestHour, (count: 4, startAtMillis: _at('2026-05-01T10:40:00Z')));
  });

  test('counts time on the air only between contacts close together, not the days between operations', () {
    final stats = _compute([_qso('2026-05-01T10:00:00Z', 'K1A'), _qso('2026-05-01T10:20:00Z', 'K1B'), _qso('2026-05-03T10:00:00Z', 'K1C')]);
    expect(stats.onAirMinutes, 20);
  });

  test("places habits on the operator's own clock: 02:00Z is a 10pm session on the US east coast", () {
    final stats = _compute([_qso('2026-05-06T02:00:00Z', 'K1A')], utcOffsetMinutes: -4 * 60);
    expect(stats.hourOfWeek[2][22], 1); // Tuesday, 22:00 local
  });

  test("measures distance from the operation's grid when the contact has none of its own", () {
    final stats = _compute(
      [
        _qso('2026-05-01T10:00:00Z', 'G4ABC', {
          'their': {'call': 'G4ABC', 'grid': 'IO91'},
        }),
      ],
      operations: {
        'op1': {'grid': 'FN31'},
      },
    );
    expect(stats.distance.longest?.call, 'G4ABC');
    expect(stats.distance.totalKm, inInclusiveRange(5000, 6000));
  });

  test("measures from the operation's coordinate over its grid, which a coordinate outranks", () {
    // FN31's center is in Connecticut; the coordinate is in Hawaii.
    final stats = _compute(
      [
        _qso('2026-05-01T10:00:00Z', 'G4ABC', {
          'their': {'call': 'G4ABC', 'grid': 'IO91'},
        }),
      ],
      operations: {
        'op1': {'grid': 'FN31', 'lat': 21.3, 'lon': -157.8},
      },
    );
    expect(stats.distance.totalKm, greaterThan(11000));
  });

  test('calls an entity new only if it was never worked before this year', () {
    final stats = _compute(
      [
        _qso('2026-05-01T10:00:00Z', 'G4ABC', {
          'their': {
            'call': 'G4ABC',
            'guess': {'entityPrefix': 'G', 'continent': 'EU'},
          },
        }),
        _qso('2026-05-01T10:01:00Z', 'JA1ABC', {
          'their': {
            'call': 'JA1ABC',
            'guess': {'entityPrefix': 'JA', 'continent': 'AS', 'entityName': 'Japan'},
          },
        }),
      ],
      priorEntities: ['G'],
    );
    expect(stats.entityCount, 2);
    expect(stats.newEntities, ['JA']);
    expect(stats.continents, ['AS', 'EU']);
    expect(stats.entityNames, {'JA': 'Japan'});
  });

  test('counts hunts per program from the contacts, each reference once however often it was worked', () {
    final stats = _compute([
      _qso('2026-05-01T10:00:00Z', 'K1A', {
        'refs': [
          {'type': 'pota', 'ref': 'US-0001'},
        ],
      }),
      _qso('2026-05-02T10:00:00Z', 'K1B', {
        'refs': [
          {'type': 'pota', 'ref': 'US-0001'},
        ],
      }),
      _qso('2026-05-03T10:00:00Z', 'K1C', {
        'refs': [
          {'type': 'pota', 'ref': 'US-0002'},
          {'type': 'sota', 'ref': 'W7W/LC-001'},
        ],
      }),
    ]);
    expect(
      [for (final h in stats.hunted) (h.program, h.refCount, h.count, h.topRef, h.topRefCount)],
      [('pota', 2, 3, 'US-0001', 2), ('sota', 1, 1, 'W7W/LC-001', 1)],
    );
    // Most hunted first, for the slide's stamps
    expect(stats.hunted.first.topRefs, [(key: 'US-0001', count: 2), (key: 'US-0002', count: 1)]);
  });

  test("counts an N-fer as one hunted contact, so a 2-fer doesn't double the slide's \"in N QSOs\"", () {
    final twoFer = {
      'refs': [
        {'type': 'pota', 'ref': 'US-0001'},
        {'type': 'pota', 'ref': 'US-0002'},
      ],
    };
    final stats = _compute([_qso('2026-05-01T10:00:00Z', 'K1A', twoFer), _qso('2026-05-01T10:05:00Z', 'K1B', twoFer)]);
    expect([for (final h in stats.hunted) (h.program, h.refCount, h.count)], [('pota', 2, 2)]);
    // Each park still got both contacts
    expect(stats.hunted.first.topRefs, [(key: 'US-0001', count: 2), (key: 'US-0002', count: 2)]);
  });

  test("doesn't call a satellite or a custom reference a hunt, so working SO-50 isn't hunting", () {
    final stats = _compute([
      _qso('2026-05-01T10:00:00Z', 'K1A', {
        'refs': [
          {'type': 'satellite', 'ref': 'SO-50'},
        ],
      }),
      _qso('2026-05-02T10:00:00Z', 'K1B', {
        'refs': [
          {'type': 'custom', 'ref': 'MY-SPOT'},
        ],
      }),
    ]);
    expect(stats.hunted, isEmpty);
  });

  group('activations', () {
    Map<String, Map<String, dynamic>> park(String operation, [String ref = 'US-1234']) => {
      operation: {
        'refs': [
          {'type': 'potaActivation', 'ref': ref},
        ],
      },
    };
    List<Qso> contacts(int count, String iso, {String operation = 'op1', String Function(int i)? call, Map<String, dynamic> Function(int i)? extra}) => [
      for (var i = 0; i < count; i++)
        _qso(iso.replaceFirst('00:00Z', '${i.toString().padLeft(2, '0')}:00Z'), call?.call(i) ?? 'K${i}AA', extra?.call(i) ?? const {}, operation),
    ];
    List<({String program, int refCount, int count})> summaries(WrappedStats stats) => [
      for (final a in stats.activations) (program: a.program, refCount: a.refCount, count: a.count),
    ];

    test("only counts an activation once it reaches the program's threshold, so an attempt isn't claimed as a success", () {
      final stats = _compute(
        [...contacts(10, '2026-05-01T10:00:00Z'), ...contacts(9, '2026-06-01T10:00:00Z', operation: 'op2')],
        operations: {...park('op1'), ...park('op2', 'US-5678')},
      );
      expect(summaries(stats), [(program: 'pota', refCount: 1, count: 1)]);
      expect(stats.activations.single.topRef, 'US-1234');
    });

    test("needs a POTA activation's contacts on one UTC day, as POTA scores it, even when one operation runs past midnight", () {
      final stats = _compute([...contacts(6, '2026-05-01T23:00:00Z'), ...contacts(6, '2026-05-02T00:00:00Z')], operations: park('op1'));
      expect(stats.activations, isEmpty);
    });

    test("adds up a day's contacts at one park across operations, since restarting the log doesn't restart the activation", () {
      final stats = _compute(
        [...contacts(5, '2026-05-01T10:00:00Z'), ...contacts(5, '2026-05-01T14:00:00Z', operation: 'op2', call: (i) => 'K${i}AAX')],
        operations: {...park('op1'), ...park('op2')},
      );
      expect(summaries(stats), [(program: 'pota', refCount: 1, count: 1)]);
    });

    test("doesn't count dupes toward the threshold, but does count the same station on another band", () {
      final dupes = contacts(10, '2026-05-01T10:00:00Z', call: (_) => 'K1DUP');
      expect(_compute(dupes, operations: park('op1')).activations, isEmpty);
      const bands = ['20m', '40m', '15m', '10m', '17m', '30m', '12m', '6m', '80m', '60m'];
      final onBands = contacts(10, '2026-05-01T10:00:00Z', call: (_) => 'K1DUP', extra: (i) => {'band': bands[i]});
      expect(_compute(onBands, operations: park('op1')).activations, hasLength(1));
    });

    test('needs four different stations for SOTA, which counts stations rather than band contacts', () {
      final operations = {
        'op1': {
          'refs': [
            {'type': 'sotaActivation', 'ref': 'W7W/LC-001'},
          ],
        },
      };
      const bands = ['20m', '40m', '15m', '10m'];
      final sameStation = contacts(4, '2026-05-01T10:00:00Z', call: (_) => 'K1DUP', extra: (i) => {'band': bands[i]});
      expect(_compute(sameStation, operations: operations).activations, isEmpty);
      expect(_compute(contacts(4, '2026-05-01T10:00:00Z'), operations: operations).activations, hasLength(1));
    });

    test('credits each stop of a rover to the park it was at, not the park the operation ended at', () {
      // The operation itself only keeps its latest stop
      final operations = {
        'op1': {
          'grid': 'FN20',
          'refs': [
            {'type': 'potaActivation', 'ref': 'US-0002'},
          ],
        },
      };
      Qso stop(String iso, String ref, String grid) => _qso(iso, null, {
        'band': 'event',
        'event': {
          'event': 'break',
          'operation': {
            'grid': grid,
            'refs': [
              {'type': 'potaActivation', 'ref': ref},
            ],
          },
        },
      });
      final stats = _compute([
        // The first stop began the evening before, out of the year: it still says where these were
        stop('2025-12-31T22:00:00Z', 'US-0001', 'FN31'),
        ...contacts(10, '2026-01-01T10:00:00Z'),
        stop('2026-01-01T13:00:00Z', 'US-0002', 'FN20'),
        ...contacts(10, '2026-01-01T14:00:00Z'),
      ], operations: operations);
      expect(summaries(stats), [(program: 'pota', refCount: 2, count: 2)]);
      expect(stats.ourGridSquareCount, 2);
    });

    test('leaves out custom activations, which have no rules of their own to complete', () {
      final stats = _compute(
        contacts(20, '2026-05-01T10:00:00Z'),
        operations: {
          'op1': {
            'refs': [
              {'type': 'customActivation', 'ref': 'MY-SPOT'},
            ],
          },
        },
      );
      expect(stats.activations, isEmpty);
    });
  });

  test("finds the letters worked stations' own calls end in, ignoring portable prefixes and suffixes", () {
    final stats = _compute([
      _qso('2026-05-01T10:00:00Z', 'VE3/K1ABC'),
      _qso('2026-05-01T10:01:00Z', 'W1AW/P'),
      _qso('2026-05-01T10:02:00Z', 'N1XYW'),
      _qso('2026-05-01T10:03:00Z', 'N1XYW'),
    ]);
    // N1XYW was worked more than W1AW/P, so it's the one shown for W
    expect(stats.endings, {'C': 'VE3/K1ABC', 'W': 'N1XYW'});
  });

  test("adds modes up by family, so a phone operator's USB and LSB contacts count together", () {
    final stats = _compute([
      _qso('2026-05-01T10:00:00Z', 'K1A', {'mode': 'USB'}),
      _qso('2026-05-01T10:01:00Z', 'K1B', {'mode': 'LSB'}),
      _qso('2026-05-01T10:02:00Z', 'K1C', {'mode': 'SSB'}),
      _qso('2026-05-01T10:03:00Z', 'K1D', {'mode': 'FT8'}),
      _qso('2026-05-01T10:04:00Z', 'K1E', {'mode': 'FT4'}),
    ]);
    // FT8 and FT4 together outnumber any one phone mode, but not phone as a whole
    expect(stats.modeFamilies, [(key: 'Phone', count: 3), (key: 'Digital', count: 2)]);
  });

  test("maps where on each band contacts were made, to the kHz, for the bands slide's dial", () {
    final stats = _compute([
      _qso('2026-05-01T10:00:00Z', 'K1A', {'freq': 14074.2}),
      _qso('2026-05-01T10:01:00Z', 'K1B', {'freq': 14073.9}), // Same kHz once rounded
      _qso('2026-05-01T10:02:00Z', 'K1C', {'freq': 14250}),
      _qso('2026-05-01T10:03:00Z', 'K1D', {'band': '40m', 'freq': 7030}),
      _qso('2026-05-01T10:04:00Z', 'K1E'), // No frequency logged: counts for the band, but has no spot on it
    ]);
    expect(stats.bandFrequencies, {
      '20m': {14074: 2, 14250: 1},
      '40m': {7030: 1},
    });
    expect(stats.bands, [(key: '20m', count: 4), (key: '40m', count: 1)]);
  });

  test('counts stations worked only once, and four-character grid squares on both ends', () {
    final stats = _compute(
      [
        _qso('2026-05-01T10:00:00Z', 'K1A', {
          'their': {'call': 'K1A', 'grid': 'FN42ab'},
          'our': {'call': 'N0CALL', 'grid': 'FN31pr'},
        }),
        _qso('2026-05-01T10:01:00Z', 'K1A', {
          'their': {'call': 'K1A', 'grid': 'FN42'},
        }),
        _qso('2026-05-01T10:02:00Z', 'K1B', {
          'their': {'call': 'K1B', 'grid': 'FN31'},
        }),
      ],
      operations: {
        'op1': {'grid': 'FN20'},
      },
    );
    expect(stats.onceCalls, 1);
    expect(stats.gridSquareCount, 2);
    // Our own grid comes from the contact, or the operation when the contact has none
    expect(stats.ourGridSquareCount, 2);
  });

  test('counts grid squares found by a callsign lookup, since most operators never type one in', () {
    final stats = _compute([
      _qso('2026-05-01T10:00:00Z', 'K1A', {
        'their': {
          'call': 'K1A',
          'guess': {'grid': 'EM73'},
        },
      }),
    ]);
    expect(stats.gridSquareCount, 1);
  });

  test('names the field a square is in from where it is, not from its rounded map dot', () {
    // FM19's center is at 39.5°N, which rounds to 40°N, in FN's row
    final stats = _compute([
      _qso('2026-05-01T10:00:00Z', 'K1A', {
        'their': {'call': 'K1A', 'grid': 'FM19'},
      }),
    ]);
    expect(stats.fields, ['FM']);
  });

  test('counts the same in steps, reporting progress as it goes, so the screen can stay responsive', () async {
    final qsos = _many(600);
    final progress = <double>[];
    final gradual = await computeWrappedStatsGradually(qsos: qsos, year: 2026, utcOffsetMinutes: 0, onProgress: progress.add);
    final whole = _compute(qsos);
    expect(gradual?.qsoCount, whole.qsoCount);
    expect(gradual?.bestHour, whole.bestHour);
    expect(gradual?.topCalls, whole.topCalls);
    expect(gradual?.onAirMinutes, whole.onAirMinutes);
    expect(progress.length, greaterThan(1));
    expect(progress, [...progress]..sort());
    expect(progress.every((p) => p > 0 && p < 1), isTrue);
  });

  test('the demo year has something on every slide, so a designer sees them all', () {
    final demo = demoWrappedData(2026);
    final stats = computeWrappedStats(qsos: demo.qsos, year: 2026, operations: demo.operations, priorEntities: demo.priorEntities);
    expect(stats.eligible, isTrue);
    expect(stats.activations, isNotEmpty);
    expect(stats.hunted, isNotEmpty);
    expect(stats.newEntities, isNotEmpty);
    expect(stats.distance.totalKm, greaterThan(0));
    expect(stats.gridSquareCount, greaterThan(0));
    expect(stats.endings, isNotEmpty);
  });

  group('wrappedTimePersona', () {
    List<List<int>> grid(List<(int, int, int)> entries) {
      final hourOfWeek = List.generate(7, (_) => List.filled(24, 0));
      for (final (weekday, hour, count) in entries) {
        hourOfWeek[weekday][hour] += count;
      }
      return hourOfWeek;
    }

    test('calls late-evening operators night owls, even when midnight splits their sessions', () {
      expect(wrappedTimePersona(grid([(2, 23, 20), (3, 0, 20), (3, 15, 40)])), 'nightOwl');
    });

    test('prefers the time of day over the weekend, since a weekend night owl is still a night owl', () {
      expect(wrappedTimePersona(grid([(6, 22, 50), (0, 23, 50)])), 'nightOwl');
    });

    test('calls someone who mostly operates Saturday and Sunday afternoons a weekend warrior', () {
      expect(wrappedTimePersona(grid([(6, 15, 40), (0, 16, 30), (3, 18, 30)])), 'weekendWarrior');
    });

    test('falls back to anytime when no habit stands out, rather than forcing a label', () {
      expect(wrappedTimePersona(grid([(1, 10, 10), (2, 15, 10), (3, 18, 10), (4, 20, 10)])), 'anytime');
    });

    test('has nothing to say about an empty log', () {
      expect(wrappedTimePersona(grid([])), isNull);
    });
  });

  group('season', () {
    test('December looks back on the year ending, and January still on the one just ended', () {
      expect(currentWrappedYear(DateTime.utc(2026, 12, 1)), 2026);
      expect(currentWrappedYear(DateTime.utc(2027, 1, 31)), 2026);
      expect(inWrappedSeason(DateTime.utc(2027, 1, 31)), isTrue);
      expect(inWrappedSeason(DateTime.utc(2027, 2, 1)), isFalse);
      expect(inWrappedSeason(DateTime.utc(2026, 11, 30)), isFalse);
    });
  });
}
