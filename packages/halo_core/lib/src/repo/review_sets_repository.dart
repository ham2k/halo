// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Review Sets: the only writer to the `review_sets` table
// (`models/review_set.dart`).
//
// Every stamp here reads the real clock (docs/design/time.md): a set's
// stamps and its expiry persist, and a set written while the app runs in
// the future would outlive the session that travelled.

import 'dart:convert';

import 'package:drift/drift.dart';

import '../app_clock.dart';
import '../db/database.dart';
import '../dev_log.dart';
import '../models/review_set.dart';
import 'repo_support.dart';

class ReviewSetsRepository {
  ReviewSetsRepository(this.db, {void Function()? onChange}) : onChange = outsideTransaction(onChange);

  final HaLoDatabase db;

  /// Fired after a write that leaves rows to push, like the other
  /// repositories'.
  final void Function()? onChange;

  /// The sets the operator can open, newest first: not deleted, and not
  /// expired by the time the query ran, whether or not the sweep has
  /// tombstoned them yet.
  Stream<List<ReviewSet>> watchLive() {
    final query = db.select(db.reviewSets)
      ..where((s) => s.deleted.equals(false))
      ..orderBy([(s) => OrderingTerm.desc(s.updatedAtMillis)]);
    return query.watch().map((rows) {
      final now = realNowMillis();
      return [
        for (final row in rows)
          if (_live(row, now)) _fromRow(row),
      ];
    });
  }

  /// The set [uuid], or null while it is deleted or expired.
  Stream<ReviewSet?> watch(String uuid) => (db.select(
    db.reviewSets,
  )..where((s) => s.uuid.equals(uuid))).watchSingleOrNull().map((row) => row != null && _live(row, realNowMillis()) ? _fromRow(row) : null);

  /// The set [uuid] as stored, deleted and expired ones included.
  Future<ReviewSet?> get(String uuid) async {
    final row = await (db.select(db.reviewSets)..where((s) => s.uuid.equals(uuid))).getSingleOrNull();
    return row == null ? null : _fromRow(row);
  }

  /// What [source] found this time: [failed], each contact's uuid with what
  /// was wrong with it, joins the set or replaces its note; each of
  /// [settled] leaves it. Contacts named in neither keep their items, so a
  /// push of one operation leaves another's failures to the same place
  /// where they were. A set with nothing left in it is deleted, and one
  /// that gains or keeps items lives [kReviewSetLifetime] from now unless
  /// pinned.
  ///
  /// Answers the set as written, or null when none is left.
  Future<ReviewSet?> report({required String source, required String title, required Map<String, String> failed, Iterable<String> settled = const []}) async {
    final uuid = reviewSetUuid(source);
    final result = await db.transaction(() async {
      final now = realNowMillis();
      final row = await (db.select(db.reviewSets)..where((s) => s.uuid.equals(uuid))).getSingleOrNull();
      final held = row == null || !_live(row, now) ? null : _fromRow(row);
      final leaving = {...settled, ...failed.keys};
      final items = [
        for (final item in held?.items ?? const <ReviewItem>[])
          if (!leaving.contains(item.qso)) item,
        for (final MapEntry(key: qso, value: message) in failed.entries)
          switch (held?.itemFor(qso)) {
            // Reported again: a dismissal of the same message holds, and
            // the stamp moves, so an edit made before this push no longer
            // reads as made since.
            final ReviewItem before when before.message == message => ReviewItem(
              qso: qso,
              message: message,
              fields: before.fields,
              dismissed: before.dismissed,
              atMillis: now,
            ),
            _ => ReviewItem(qso: qso, message: message, atMillis: now),
          },
      ];
      if (items.isEmpty) {
        if (held == null) return (written: false, set: null);
        await _write(_copy(held, deleted: true, updatedAtMillis: _stampOver(held, now)));
        return (written: true, set: null);
      }
      final set = ReviewSet(
        uuid: uuid,
        source: source,
        title: title,
        items: items,
        createdAtMillis: held?.createdAtMillis ?? now,
        updatedAtMillis: _stampOver(held, now),
        expiresAtMillis: held != null && held.pinned ? null : now + kReviewSetLifetime.inMilliseconds,
      );
      await _write(set);
      return (written: true, set: set);
    });
    if (result.written) onChange?.call();
    return result.set;
  }

  /// Sets [qso]'s item in set [uuid] aside, or brings it back.
  Future<void> dismiss(String uuid, String qso, {bool dismissed = true}) => _update(uuid, (set) {
    final item = set.itemFor(qso);
    if (item == null || item.dismissed == dismissed) return null;
    return _copy(set, items: [for (final each in set.items) each.qso == qso ? each.copyWith(dismissed: dismissed) : each]);
  });

  /// Sets every item in set [uuid] aside; each can still be brought back
  /// with [dismiss].
  Future<void> dismissAll(String uuid) => _update(uuid, (set) {
    if (set.open.isEmpty) return null;
    return _copy(set, items: [for (final item in set.items) item.dismissed ? item : item.copyWith(dismissed: true)]);
  });

  /// Pins set [uuid], or unpins it to expire [kReviewSetLifetime] from now.
  Future<void> setPinned(String uuid, bool pinned) => _update(uuid, (set) {
    if (set.pinned == pinned) return null;
    return _copy(set, expiresAtMillis: pinned ? null : realNowMillis() + kReviewSetLifetime.inMilliseconds, clearExpiry: pinned);
  });

  /// Deletes every set outright, for a log replaced by another account's:
  /// the contacts they name are gone, and the services' notes on them are
  /// the other account's. No tombstone, as for the contacts themselves.
  Future<void> clearAll() => db.delete(db.reviewSets).go();

  /// Tombstones every set whose expiry has passed, so the deletion is a
  /// write of its own that every device can agree on. Answers how many.
  Future<int> sweepExpired() async {
    final now = realNowMillis();
    final swept = await db.transaction(() async {
      final rows = await (db.select(
        db.reviewSets,
      )..where((s) => s.deleted.equals(false) & s.expiresAtMillis.isNotNull() & s.expiresAtMillis.isSmallerOrEqualValue(now))).get();
      for (final row in rows) {
        final set = _fromRow(row);
        await _write(_copy(set, deleted: true, updatedAtMillis: _stampOver(set, now)));
      }
      return rows.length;
    });
    if (swept > 0) onChange?.call();
    return swept;
  }

  /// Applies [change] to set [uuid] when it is live; a null answer writes
  /// nothing.
  Future<void> _update(String uuid, ReviewSet? Function(ReviewSet set) change) async {
    final written = await db.transaction(() async {
      final now = realNowMillis();
      final row = await (db.select(db.reviewSets)..where((s) => s.uuid.equals(uuid))).getSingleOrNull();
      if (row == null || !_live(row, now)) return false;
      final held = _fromRow(row);
      final next = change(held);
      if (next == null) return false;
      await _write(_copy(next, updatedAtMillis: _stampOver(held, now)));
      return true;
    });
    if (written) onChange?.call();
  }

  /// A stamp that moves past [held]'s even when the clock reads behind it,
  /// so the write is the newer revision wherever it goes.
  static int _stampOver(ReviewSet? held, int now) => held == null || now > held.updatedAtMillis ? now : held.updatedAtMillis + 1;

  static bool _live(ReviewSetRow row, int now) => !row.deleted && (row.expiresAtMillis == null || row.expiresAtMillis! > now);

  Future<void> _write(ReviewSet set) => db
      .into(db.reviewSets)
      .insertOnConflictUpdate(
        ReviewSetsCompanion.insert(
          uuid: set.uuid,
          source: set.source,
          data: Value(jsonEncode(set.dataJson())),
          expiresAtMillis: Value(set.expiresAtMillis),
          deleted: Value(set.deleted),
          synced: const Value(false),
          updatedAtMillis: Value(set.updatedAtMillis),
        ),
      );

  static ReviewSet _copy(ReviewSet set, {List<ReviewItem>? items, int? expiresAtMillis, bool clearExpiry = false, bool? deleted, int? updatedAtMillis}) =>
      ReviewSet(
        uuid: set.uuid,
        source: set.source,
        title: set.title,
        items: items ?? set.items,
        createdAtMillis: set.createdAtMillis,
        updatedAtMillis: updatedAtMillis ?? set.updatedAtMillis,
        expiresAtMillis: clearExpiry ? null : expiresAtMillis ?? set.expiresAtMillis,
        deleted: deleted ?? set.deleted,
      );

  static ReviewSet _fromRow(ReviewSetRow row) {
    final Object? decoded;
    try {
      decoded = jsonDecode(row.data);
    } on FormatException {
      // Not a set any writer of ours produced; it reads as an empty one the
      // operator can still see and delete.
      DevLog.instance.log('review-sets', {'unreadable': row.uuid});
      return ReviewSet(
        uuid: row.uuid,
        source: row.source,
        title: '',
        items: const [],
        createdAtMillis: 0,
        updatedAtMillis: row.updatedAtMillis ?? 0,
        expiresAtMillis: row.expiresAtMillis,
        deleted: row.deleted,
      );
    }
    final data = decoded is Map ? decoded : const <String, Object?>{};
    final title = data['title'];
    final created = data['createdAtMillis'];
    final items = data['items'];
    return ReviewSet(
      uuid: row.uuid,
      source: row.source,
      title: title is String ? title : '',
      items: [if (items is List) ...items.map(ReviewItem.fromJson).nonNulls],
      createdAtMillis: created is num ? created.toInt() : 0,
      updatedAtMillis: row.updatedAtMillis ?? 0,
      expiresAtMillis: row.expiresAtMillis,
      deleted: row.deleted,
    );
  }
}
