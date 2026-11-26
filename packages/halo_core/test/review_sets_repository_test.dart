// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A Review Set is what the operator is left holding after a push: which
// contacts did not go, and why. A retry that piles up a second set, a fixed
// contact that stays listed, or one operation's push wiping another's
// failures each leave the operator a list that no longer says what is wrong.

import 'package:clock/clock.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';
import 'support/fake_clock.dart';

const _source = 'transfer:qrz:ki2d';
final _start = DateTime.utc(2026, 11, 24, 12);

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late HaLoDatabase db;
  late ReviewSetsRepository repo;
  late int changes;

  setUp(() {
    followFakeClock();
    db = HaLoDatabase(NativeDatabase.memory());
    changes = 0;
    repo = ReviewSetsRepository(db, onChange: () => changes++);
  });
  tearDown(() => db.close());

  Future<T> at<T>(Duration offset, Future<T> Function() body) => withClock(Clock.fixed(_start.add(offset)), body);

  Future<List<ReviewSet>> live() => repo.watchLive().first;

  test('a source reporting again updates its one set rather than adding another', () async {
    await at(Duration.zero, () => repo.report(source: _source, title: 'QRZ', failed: {'q1': 'Bad grid', 'q2': 'No band'}));
    await at(const Duration(minutes: 5), () => repo.report(source: _source, title: 'QRZ', failed: {'q3': 'No mode'}));
    final sets = await at(const Duration(minutes: 5), live);
    expect(sets, hasLength(1));
    expect(sets.single.items.map((i) => i.qso), unorderedEquals(['q1', 'q2', 'q3']));
  });

  test('a contact that goes through leaves the set; contacts the push never touched stay', () async {
    await at(Duration.zero, () => repo.report(source: _source, title: 'QRZ', failed: {'a1': 'Bad grid', 'b1': 'No band'}));
    // A push of operation A: a1 went through, b1 (operation B's) was not part of it.
    final set = await at(const Duration(minutes: 1), () => repo.report(source: _source, title: 'QRZ', failed: {}, settled: ['a1']));
    expect(set!.items.map((i) => i.qso), ['b1']);
  });

  test('a set left with nothing in it is deleted, and a report with nothing to say writes nothing', () async {
    final none = await at(Duration.zero, () => repo.report(source: _source, title: 'QRZ', failed: {}, settled: ['q1']));
    expect(none, isNull);
    expect(changes, 0, reason: 'a push with no failures must not write a set, or every clean push leaves a row to sync');

    await at(Duration.zero, () => repo.report(source: _source, title: 'QRZ', failed: {'q1': 'Bad grid'}));
    await at(const Duration(minutes: 1), () => repo.report(source: _source, title: 'QRZ', failed: {}, settled: ['q1']));
    expect(await at(const Duration(minutes: 1), live), isEmpty);
    final stored = await repo.get(reviewSetUuid(_source));
    expect(stored!.deleted, isTrue, reason: 'a tombstone, so the deletion reaches other devices once sets sync');
  });

  test('a dismissed item stays dismissed while the source says the same, and comes back when it says something new', () async {
    final uuid = reviewSetUuid(_source);
    await at(Duration.zero, () => repo.report(source: _source, title: 'QRZ', failed: {'q1': 'Bad grid'}));
    await at(Duration.zero, () => repo.dismiss(uuid, 'q1'));
    await at(const Duration(minutes: 1), () => repo.report(source: _source, title: 'QRZ', failed: {'q1': 'Bad grid'}));
    final again = (await repo.get(uuid))!.items.single;
    expect(again.dismissed, isTrue);
    expect(
      again.atMillis,
      _start.add(const Duration(minutes: 1)).millisecondsSinceEpoch,
      reason: 'an edit pushed and refused again is not "edited since" the note',
    );
    await at(const Duration(minutes: 2), () => repo.report(source: _source, title: 'QRZ', failed: {'q1': 'Grid outside the US'}));
    final item = (await repo.get(uuid))!.items.single;
    expect(item.dismissed, isFalse);
    expect(item.message, 'Grid outside the US');
  });

  test('dismissing all sets every item aside and keeps the set, so each can come back', () async {
    final uuid = reviewSetUuid(_source);
    await at(Duration.zero, () => repo.report(source: _source, title: 'QRZ', failed: {'q1': 'Bad grid', 'q2': 'No band'}));
    await at(Duration.zero, () => repo.dismissAll(uuid));
    final set = (await at(Duration.zero, live)).single;
    expect(set.open, isEmpty);
    await at(Duration.zero, () => repo.dismiss(uuid, 'q2', dismissed: false));
    expect((await repo.get(uuid))!.open.map((i) => i.qso), ['q2']);
  });

  test('a set expires a week after its source last wrote to it, unless pinned', () async {
    final uuid = reviewSetUuid(_source);
    await at(Duration.zero, () => repo.report(source: _source, title: 'QRZ', failed: {'q1': 'Bad grid'}));
    // Another failure three days in moves the expiry along.
    await at(const Duration(days: 3), () => repo.report(source: _source, title: 'QRZ', failed: {'q2': 'No band'}));
    expect(await at(const Duration(days: 8), live), hasLength(1));
    expect(await at(const Duration(days: 10, minutes: 1), live), isEmpty, reason: 'expired sets drop out before the sweep reaches them');

    expect(await at(const Duration(days: 10, minutes: 1), repo.sweepExpired), 1);
    expect((await repo.get(uuid))!.deleted, isTrue);
  });

  test('a pinned set outlives its week, and stays pinned when its source reports again', () async {
    final uuid = reviewSetUuid(_source);
    await at(Duration.zero, () => repo.report(source: _source, title: 'QRZ', failed: {'q1': 'Bad grid'}));
    await at(Duration.zero, () => repo.setPinned(uuid, true));
    await at(const Duration(days: 1), () => repo.report(source: _source, title: 'QRZ', failed: {'q2': 'No band'}));
    expect(await at(const Duration(days: 30), repo.sweepExpired), 0);
    expect(await at(const Duration(days: 30), live), hasLength(1));

    await at(const Duration(days: 30), () => repo.setPinned(uuid, false));
    expect(await at(const Duration(days: 36), live), hasLength(1));
    expect(await at(const Duration(days: 38), live), isEmpty, reason: 'unpinning starts a fresh week, not the one long gone');
  });

  test('every write is a newer revision for sync, even from a clock reading behind the stored one', () async {
    final uuid = reviewSetUuid(_source);
    await at(const Duration(hours: 1), () => repo.report(source: _source, title: 'QRZ', failed: {'q1': 'Bad grid'}));
    final first = (await repo.get(uuid))!.updatedAtMillis;
    await at(Duration.zero, () => repo.dismiss(uuid, 'q1'));
    expect((await repo.get(uuid))!.updatedAtMillis, greaterThan(first));
    final row = await (db.select(db.reviewSets)).getSingle();
    expect(row.synced, isFalse);
  });

  test("a set's contacts read back whatever their number", () async {
    final qsos = QsosRepository(db);
    Map<String, dynamic> contact(String uuid) => {
      'uuid': uuid,
      'our': {'call': 'KI2D'},
      'their': {'call': 'N0CALL'},
      'band': '20m',
      'mode': 'CW',
      'startAtMillis': 1000,
    };
    final uuids = [for (var i = 0; i < 1200; i++) 'q$i'];
    await qsos.writeBatch(
      operationUuid: '',
      inserts: [
        for (final uuid in [...uuids, 'other']) contact(uuid),
      ],
    );
    // Past SQLite's bound-variable limit, where an IN list of variables fails.
    final read = await qsos.watchForUuids(uuids).first;
    expect(read.qsos, hasLength(1200));
  });
}
