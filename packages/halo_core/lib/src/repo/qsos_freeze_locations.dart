// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Pinning contacts to where they were made before an operation moves —
// docs/design/locations.md, "Following GPS".

import '../models/follow_gps.dart';
import 'qsos_repository.dart';

extension QsosFreezeLocations on QsosRepository {
  /// Stamps every contact of [operationUuid] that records no place of its
  /// own with where its segment says it was made ([freezeLocationsUpdates]),
  /// read off [operationData] as it stands BEFORE the location moves. Returns
  /// how many were written.
  ///
  /// Not a change to the log the lifecycle follows: each contact states what
  /// was already true of it, and an export of the log reads the same before
  /// and after — reopening a processed operation over it would mark uploads
  /// stale that are not.
  Future<int> freezeLocations(String operationUuid, Map<String, dynamic> operationData) async {
    final log = await forOperation(operationUuid);
    final updates = freezeLocationsUpdates(operationData, log);
    if (updates.isEmpty) return 0;
    final frozen = {for (final qso in updates) qso.uuid};
    return writeBatch(
      operationUuid: operationUuid,
      followLifecycle: false,
      updates: updates,
      updateBases: {
        for (final qso in log)
          if (frozen.contains(qso.uuid)) qso.uuid: qso,
      },
    );
  }
}
