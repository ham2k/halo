// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The station and location the Chasing view logs from, kept in its options
// (`LayoutKeys.chaseOptions`), and the stand-in operation that carries them:
// read by the view for what the operator logs, and by the captured QSOs for
// what another program logs while its contacts are added to Chasing.

import 'package:halo_core/halo_core.dart';

import 'integration_service.dart';
import 'settings_service.dart';

/// The location keys the Chasing view keeps, in the shape the location
/// editor returns and an operation stores. The first four are one statement
/// about one place (docs/design/locations.md) and are only ever written
/// together.
const _chaseLocationPlaceKeys = ['grid', 'gridSource', 'lat', 'lon'];
const chaseLocationKeys = [..._chaseLocationPlaceKeys, 'state', 'county'];

/// [qso] carrying the chasing [location] on its own side — `our.grid`,
/// `our.lat`/`lon` and the rest — for a contact that has no operation to
/// inherit one from.
///
/// Only a NEW contact, the rule [qsoWithOperator] keeps: re-saving an edit
/// to an earlier one must not move it to wherever the operator is now. Nor
/// over a grid the contact already states — the Edit QSO pane's Our grid,
/// typed for this one contact, which always brings its own pair. And
/// the place is written whole or not at all — a grid stamped beside a
/// coordinate it did not come with is outranked by that coordinate
/// everywhere it is read.
Map<String, dynamic> qsoWithChaseLocation(Map<String, dynamic> qso, Map<String, dynamic> location) {
  if (qso['band'] == 'event') return qso;
  if ((asQsonString(qso['uuid']) ?? '').isNotEmpty) return qso;
  bool present(String key) => location[key] != null && location[key] != '';
  final hasPlace = present('grid') || (present('lat') && present('lon'));
  if (!hasPlace && !present('state') && !present('county')) return qso;
  final our = {...?asQsonMap(qso['our'])};
  if (hasPlace && our['grid'] == null) {
    for (final key in _chaseLocationPlaceKeys) {
      present(key) ? our[key] = location[key] : our.remove(key);
    }
  }
  for (final key in const ['state', 'county']) {
    if (present(key)) our[key] = location[key];
  }
  return {...qso, 'our': our};
}

/// The ids of the integrations switched on for Chasing.
List<String> chaseIntegrationsOn(SettingsService settings) => [
  ...?asQsonList(settings.layoutData(LayoutKeys.chaseOptions)?[IntegrationService.localDataKey])?.whereType<String>(),
];

/// The uuid of Chasing's stand-in: none, so a contact lands with no
/// operation. Also what the CAT service holds as the operation in front
/// while Chasing is ([CatService.frontOperation]).
const chasingStandInUuid = '';

/// The stand-in operation Chasing logs and renders against: no uuid — so a
/// contact lands with no operation — and the chasing station of the active
/// profile and the chasing location, read afresh each time so a change to
/// either reaches the next contact. Its data holds the location under
/// [chaseLocationKeys], and its local data Chasing's integrations.
Operation chasingStandIn(SettingsService settings) {
  final options = settings.layoutData(LayoutKeys.chaseOptions) ?? const {};
  final station = asQsonMap(asQsonMap(options['stations'])?[settings.activeProfileId]) ?? const {};
  final location = asQsonMap(options['location']) ?? const {};
  final stationCall = (asQsonString(station['stationCall']) ?? '').trim();
  final operatorCall = (asQsonString(station['operatorCall']) ?? '').trim();
  return Operation(
    uuid: chasingStandInUuid,
    data: {
      'stationCall': stationCall.isNotEmpty ? stationCall : settings.activeProfile.operatorCall,
      if (operatorCall.isNotEmpty) operatorCallKey: operatorCall,
      for (final key in chaseLocationKeys)
        if (location[key] != null) key: location[key],
    },
    localData: {IntegrationService.localDataKey: chaseIntegrationsOn(settings)},
  );
}
