// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Following GPS — docs/design/locations.md, "Following GPS". A device that
// follows stamps each contact it logs with its live fix, and moves the
// operation when the fix leaves the operation's square.

import '../ham/grid.dart';
import 'models.dart';
import 'qson_values.dart';
import 'segments.dart';

/// The operation `localData` key saying this device follows its GPS. Local,
/// never synced: the device that moves is the one with the receiver, and a
/// second device following the same operation would move it to wherever
/// that device is.
const followGpsKey = 'followGps';

/// Whether this device follows its GPS for [operation]: asked to, and the
/// operation's location is still a fix. A location stated any other way —
/// a park, a typed grid, on this device or another — ends following, since
/// it says where the station is and following would move it away.
bool followsGps(Operation operation) => operation.localData[followGpsKey] == true && operation.data['gridSource'] == gpsGridSource;

/// [qso] stamped with [fix] as where it was made — `our.grid`/`lat`/`lon`,
/// stored the way an operation stores one ([gpsLocationData]).
///
/// A new contact only: an edit keeps where it was made. An event row is no
/// contact, and a contact that already states a place of its own (an Our
/// grid typed for it) keeps that.
Map<String, dynamic> qsoWithFix(Map<String, dynamic> qso, GridLocation fix) {
  if (qso['band'] == 'event') return qso;
  if ((asQsonString(qso['uuid']) ?? '').isNotEmpty) return qso;
  final our = {...?asQsonMap(qso['our'])};
  if (_statesPlace(our)) return qso;
  final data = gpsLocationData(fix);
  return {
    ...qso,
    'our': {...our, 'grid': data['grid'], 'lat': data['lat'], 'lon': data['lon']},
  };
}

/// The writes that pin every contact WITHOUT a place of its own to where its
/// segment says it was made, before the operation's location moves.
///
/// A contact with no `our` location is placed by its operation (its
/// segment's, after a `break`), so moving the operation would move every
/// such contact with it. This stamps them with what their segment says
/// today. `grid`/`lat`/`lon` travel as one group, as a segment's stamp does
/// on export (`ExportService._stampSegment`): a coordinate outranks a grid,
/// and mixing them would state a place neither source claims. A contact
/// whose segment has no location is left alone — there is nothing to pin.
List<Qso> freezeLocationsUpdates(Map<String, dynamic> operationData, List<Qso> qsos) {
  final segmented = SegmentedOperation.from(operation: operationData, qsos: qsos);
  final updates = <Qso>[];
  for (final qso in qsos) {
    if (!qso.isRealContact) continue;
    final our = asQsonMap(qso.data['our']) ?? const <String, dynamic>{};
    if (_statesPlace(our)) continue;
    final at = segmented.effectiveAt(qso.startAtMillis);
    final place = {
      for (final key in const ['grid', 'lat', 'lon'])
        if (at[key] != null) key: at[key],
    };
    if (place.isEmpty) continue;
    updates.add(
      Qso(
        uuid: qso.uuid,
        operationUuid: qso.operationUuid,
        data: {
          ...qso.data,
          'our': {...our, ...place},
        },
      ),
    );
  }
  return updates;
}

bool _statesPlace(Map<String, dynamic> our) => our['grid'] != null || our['lat'] != null || our['lon'] != null;
