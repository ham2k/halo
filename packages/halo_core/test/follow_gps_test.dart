// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Following GPS (docs/design/locations.md, "Following GPS"). A contact with
// no place of its own is placed by its operation, so the operation moving
// moves it too: the traps are a contact left unpinned before a move, and one
// whose own recorded place gets overwritten.

import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

const _fix = GridLocation(41.71234, -72.72781);

Qso _qso(String uuid, {int at = 1000, Map<String, dynamic>? our, String band = '20m', bool deleted = false, Map<String, dynamic>? event}) =>
    Qso(uuid: uuid, operationUuid: 'op', data: {'startAtMillis': at, 'band': band, 'our': ?our, 'event': ?event}, deleted: deleted);

void main() {
  group('followsGps', () {
    Operation op({Object? follow, String? source}) => Operation(uuid: 'op', data: {'gridSource': ?source}, localData: {followGpsKey: ?follow});

    test('needs both the device asking and a GPS location', () {
      expect(followsGps(op(follow: true, source: gpsGridSource)), isTrue);
      expect(followsGps(op(follow: true, source: refsGridSource)), isFalse, reason: 'a park someone picked says where the station is');
      expect(followsGps(op(follow: true, source: 'manual')), isFalse);
      expect(followsGps(op(source: gpsGridSource)), isFalse);
      expect(
        followsGps(op(follow: 'true', source: gpsGridSource)),
        isFalse,
        reason: 'only the flag this app writes',
      );
    });
  });

  group('qsoWithFix', () {
    test('stamps a new contact with the fix as an operation stores one', () {
      final stamped = qsoWithFix({
        'band': '20m',
        'their': {'call': 'K1ABC'},
      }, _fix);
      final data = gpsLocationData(_fix);
      expect(stamped['our'], {'grid': data['grid'], 'lat': data['lat'], 'lon': data['lon']});
    });

    test('keeps the rest of our side', () {
      final stamped = qsoWithFix({
        'band': '20m',
        'our': {'call': 'N0DEV'},
      }, _fix);
      expect((stamped['our'] as Map)['call'], 'N0DEV');
    });

    test('leaves a contact that states its own place', () {
      final typed = {
        'band': '20m',
        'our': {'grid': 'FN42'},
      };
      expect(qsoWithFix(typed, _fix), same(typed), reason: 'an Our grid typed for this contact stands');
    });

    test('leaves an edit and an event alone', () {
      final edit = {'uuid': 'q1', 'band': '20m'};
      expect(qsoWithFix(edit, _fix), same(edit), reason: 'an edit keeps where it was made, wherever the station is now');
      final event = {'band': 'event'};
      expect(qsoWithFix(event, _fix), same(event));
    });
  });

  group('freezeLocationsUpdates', () {
    final operation = {'grid': 'FN31pr', 'gridSource': gpsGridSource, 'lat': 41.7, 'lon': -72.7};

    test('pins each unplaced contact to where the operation is', () {
      final updates = freezeLocationsUpdates(operation, [_qso('a'), _qso('b')]);
      expect(updates.map((q) => q.uuid), ['a', 'b']);
      expect(updates.first.data['our'], {'grid': 'FN31pr', 'lat': 41.7, 'lon': -72.7});
    });

    test('never touches a contact with a place of its own, even a grid alone', () {
      final updates = freezeLocationsUpdates(operation, [
        _qso('grid', our: {'grid': 'FN42'}),
        _qso('pair', our: {'lat': 40.0, 'lon': -73.0}),
      ]);
      expect(updates, isEmpty, reason: 'filling the missing half would state a place neither source claims');
    });

    test('skips events, deleted contacts, and an operation with no location', () {
      expect(freezeLocationsUpdates(operation, [_qso('e', band: 'event'), _qso('d', deleted: true)]), isEmpty);
      expect(freezeLocationsUpdates({'gridSource': gpsGridSource}, [_qso('a')]), isEmpty);
    });

    // A rover's break restates the location for the stretch after it: a
    // contact there was made at the break's square, not the base operation's.
    test('pins a contact after a break to its segment\'s location', () {
      final breakRow = _qso(
        'brk',
        at: 2000,
        band: 'event',
        event: {
          'event': 'break',
          'operation': {'grid': 'FN42ab', 'lat': 42.0, 'lon': -71.9},
        },
      );
      final updates = freezeLocationsUpdates(operation, [_qso('before', at: 1000), breakRow, _qso('after', at: 3000)]);
      final byUuid = {for (final q in updates) q.uuid: q.data['our']};
      expect(byUuid['before'], {'grid': 'FN31pr', 'lat': 41.7, 'lon': -72.7});
      expect(byUuid['after'], {'grid': 'FN42ab', 'lat': 42.0, 'lon': -71.9});
    });
  });
}
