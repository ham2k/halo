// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A made-up year of contacts, so every Wrapped slide can be seen without a
// real log (WRAPPEDDEMO, developer mode only). app-polo's demoWrappedData,
// with the same stations, bands and seed.

import '../models/models.dart';

const _stations = [
  ('K1ABC', 'FN42', 'K', 'NA'),
  ('W5XYZ', 'EM12', 'K', 'NA'),
  ('VE3AAA', 'FN03', 'VE', 'NA'),
  ('G4ABC', 'IO91', 'G', 'EU'),
  ('DL1XX', 'JO62', 'DL', 'EU'),
  ('JA1ZZZ', 'PM95', 'JA', 'AS'),
  ('VK2DEF', 'QF56', 'VK', 'OC'),
  ('LU1AA', 'GF05', 'LU', 'SA'),
  ('EA8ZZ', 'IL18', 'EA8', 'AF'),
  ('ZL1BB', 'RF72', 'ZL', 'OC'),
  ('KH6CC', 'BL11', 'KH6', 'OC'),
  ('PY2XX', 'GG66', 'PY', 'SA'),
  ('N0QQ', 'EN34', 'K', 'NA'),
  ('KX4YZ', 'EL96', 'K', 'NA'),
  ('W7MTN', 'DN31', 'K', 'NA'),
  ('XE1AB', 'EK09', 'XE', 'NA'),
];

/// The demo's entities by name, as a lookup would have stored them.
const _entityNames = {
  'K': 'United States',
  'VE': 'Canada',
  'G': 'England',
  'DL': 'Germany',
  'JA': 'Japan',
  'VK': 'Australia',
  'LU': 'Argentina',
  'EA8': 'Canary Islands',
  'ZL': 'New Zealand',
  'KH6': 'Hawaii',
  'PY': 'Brazil',
  'XE': 'Mexico',
  'F': 'France',
  'I': 'Italy',
  'SP': 'Poland',
  'OH': 'Finland',
  'EA': 'Spain',
  'ZS': 'South Africa',
  'HL': 'South Korea',
  'UA': 'European Russia',
  'CE': 'Chile',
  'TI': 'Costa Rica',
};
const _bands = ['20m', '20m', '20m', '40m', '40m', '15m', '10m', '17m'];
const _modes = ['SSB', 'CW', 'CW', 'FT8'];

/// Where on each band the demo's CW, FT8 and SSB contacts happen, in kHz.
const _demoFreqs = {
  '20m': {'CW': 14020, 'FT8': 14074, 'SSB': 14240},
  '40m': {'CW': 7025, 'FT8': 7074, 'SSB': 7180},
  '17m': {'CW': 18075, 'FT8': 18100, 'SSB': 18130},
  '15m': {'CW': 21025, 'FT8': 21074, 'SSB': 21280},
  '10m': {'CW': 28030, 'FT8': 28074, 'SSB': 28400},
};
const _parks = ['US-1234', 'US-1234', 'US-0890', 'US-4567'];
const _summits = ['W7W/LC-001', 'W7W/KG-042'];

/// One-off stations from all over, so the map fills in and calls end in most letters.
const _faraway = [
  ('W', 'EM', 'K', 'NA'),
  ('K', 'DM', 'K', 'NA'),
  ('N', 'EN', 'K', 'NA'),
  ('VE', 'FN', 'VE', 'NA'),
  ('F', 'JN', 'F', 'EU'),
  ('I', 'JN', 'I', 'EU'),
  ('SP', 'KO', 'SP', 'EU'),
  ('OH', 'KP', 'OH', 'EU'),
  ('EA', 'IN', 'EA', 'EU'),
  ('JA', 'QM', 'JA', 'AS'),
  ('VK', 'QF', 'VK', 'OC'),
  ('ZS', 'KG', 'ZS', 'AF'),
  ('PY', 'GG', 'PY', 'SA'),
  ('LU', 'GF', 'LU', 'SA'),
  ('HL', 'PM', 'HL', 'AS'),
  ('UA', 'KO', 'UA', 'EU'),
  ('CE', 'FF', 'CE', 'SA'),
  ('TI', 'EJ', 'TI', 'NA'),
];

/// The demo's contacts, its operations' data by uuid, and the entities
/// "worked before" it, for [year].
({List<Qso> qsos, Map<String, Map<String, dynamic>> operations, List<String> priorEntities}) demoWrappedData(int year) {
  var seed = 7;
  double random() {
    seed = (seed * 16807) % 2147483647;
    return (seed - 1) / 2147483646;
  }

  T pick<T>(List<T> list) => list[(random() * list.length).floor()];

  (String, String, String, String) farawayStation() {
    final (prefix, field, entity, continent) = pick(_faraway);
    final suffix = String.fromCharCodes(List.generate(1 + (random() * 3).floor(), (_) => 65 + (random() * 26).floor()));
    final square = '${(random() * 10).floor()}${(random() * 10).floor()}';
    return ('$prefix${1 + (random() * 9).floor()}$suffix', '$field$square', entity, continent);
  }

  final operations = <String, Map<String, dynamic>>{};
  final qsos = <Qso>[];
  for (var op = 0; op < 40; op++) {
    final uuid = 'demo-$op';
    final refs = op % 3 == 0
        ? [
            {'type': 'potaActivation', 'ref': pick(_parks)},
          ]
        : op % 7 == 1
        ? [
            {'type': 'sotaActivation', 'ref': pick(_summits)},
          ]
        : <Map<String, String>>[];
    final grid = refs.isEmpty ? 'FN31' : (refs.first['type'] == 'sotaActivation' ? 'CN87' : 'FN32');
    operations[uuid] = {'uuid': uuid, 'grid': grid, 'refs': refs};
    var millis = DateTime.utc(year).millisecondsSinceEpoch + (random() * 360).floor() * 86400000 + (12 + (random() * 10).floor()) * 3600000;
    final count = 10 + (random() * 40).floor();
    for (var i = 0; i < count; i++) {
      final (call, theirGrid, entity, continent) = random() < 0.6 ? pick(_stations) : farawayStation();
      millis += (1 + (random() * 6).floor()) * 60000;
      final band = pick(_bands);
      final mode = pick(_modes);
      // Spread around each mode's spot without drawing on `random`, so the rest of the demo stays put.
      final freq = _demoFreqs[band]![mode]! + ((i * 37 + op * 11) % 60) * (mode == 'FT8' ? 0.05 : (mode == 'CW' ? 0.5 : 1));
      final hunts = random() < 0.15
          ? [
              {'type': 'pota', 'ref': random() < 0.3 ? 'US-0001' : 'US-${(random() * 9000).floor() + 1000}'},
            ]
          : random() < 0.04
          ? [
              {'type': 'sota', 'ref': pick(_summits)},
            ]
          : const <Map<String, String>>[];
      qsos.add(
        Qso(
          uuid: '$uuid-$i',
          operationUuid: uuid,
          data: {
            'startAtMillis': millis,
            'band': band,
            'mode': mode,
            'freq': freq,
            'our': {'call': op % 5 == 0 ? 'N0CALL/P' : 'N0CALL'},
            'their': {
              'call': call,
              'grid': theirGrid,
              'guess': {'entityPrefix': entity, 'entityName': _entityNames[entity], 'continent': continent},
            },
            'refs': hunts,
          },
        ),
      );
    }
  }
  return (qsos: qsos, operations: operations, priorEntities: const ['K', 'VE', 'G', 'DL']);
}
