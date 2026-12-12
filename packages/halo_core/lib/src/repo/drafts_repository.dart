// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:convert';

import 'package:drift/drift.dart';

import '../app_clock.dart';
import '../db/database.dart';

/// The logging panels' unfinished contacts ([Drafts]).
class DraftsRepository {
  DraftsRepository(this.db);

  final HaLoDatabase db;

  /// How long a draft is worth restoring: long enough for a crash or a
  /// restart in the middle of a session, short enough that the station it
  /// was for is still likely to be there.
  static const restoreWithin = Duration(hours: 1);

  /// How far ahead of this device's clock a stamp may be and still be
  /// trusted: a device without a real-time clock comes back from the very
  /// crash this exists for a few seconds behind where it was.
  static const _clockSlack = Duration(minutes: 1);

  /// Keeps [data] as [operation]'s draft for [radioSet], replacing any.
  ///
  /// Drops every draft too old to restore on the way, so one left in an
  /// operation that is never opened again does not stay forever.
  Future<void> save(String operation, String radioSet, Map<String, dynamic> data) async {
    final now = realNowMillis();
    await db.transaction(() async {
      await (db.delete(db.drafts)..where((d) => d.updatedAtMillis.isSmallerThanValue(now - restoreWithin.inMilliseconds))).go();
      await db
          .into(db.drafts)
          .insertOnConflictUpdate(DraftsCompanion.insert(operation: operation, radioSet: radioSet, data: jsonEncode(data), updatedAtMillis: now));
    });
  }

  /// Forgets [operation]'s draft for [radioSet].
  Future<void> clear(String operation, String radioSet) async {
    await (db.delete(db.drafts)..where((d) => d.operation.equals(operation) & d.radioSet.equals(radioSet))).go();
  }

  /// [operation]'s draft for [radioSet], if one was saved within
  /// [restoreWithin]; an older one is dropped.
  ///
  /// Read, not taken: a restore can still fail to land — the panel closed,
  /// the set not shown, the app crashing again before the entry is written
  /// back — and the draft must outlive that. What replaces it is the next
  /// save or clear of the panel it was restored into.
  Future<Map<String, dynamic>?> load(String operation, String radioSet) async {
    final row = await (db.select(db.drafts)..where((d) => d.operation.equals(operation) & d.radioSet.equals(radioSet))).getSingleOrNull();
    if (row == null) return null;
    final age = realNowMillis() - row.updatedAtMillis;
    // A stamp far in the future was written under a wrong clock; it cannot
    // be judged, and a draft is not worth the risk of an old one coming back.
    if (age < -_clockSlack.inMilliseconds || age > restoreWithin.inMilliseconds) {
      // This row only: a save that landed since the read is newer, and is the
      // entry being typed now.
      await (db.delete(
        db.drafts,
      )..where((d) => d.operation.equals(operation) & d.radioSet.equals(radioSet) & d.updatedAtMillis.equals(row.updatedAtMillis))).go();
      return null;
    }
    try {
      final data = jsonDecode(row.data);
      return data is Map<String, dynamic> ? data : null;
    } on FormatException {
      return null;
    }
  }
}
