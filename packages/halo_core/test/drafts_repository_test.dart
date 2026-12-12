// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The unfinished contact a logging panel keeps through a crash. What matters
// is that the right one comes back, once, and that an old one does not: a
// station from yesterday restored into the call field gets logged by an
// operator who never looked at it.

import 'dart:convert';

import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

void main() {
  late HaLoDatabase db;
  late DraftsRepository drafts;

  setUp(() {
    db = HaLoDatabase(NativeDatabase.memory());
    drafts = DraftsRepository(db);
  });
  tearDown(() => db.close());

  Map<String, dynamic> draft(String call) => {
    'their': {'call': call},
    'notes': 'pileup',
  };

  Future<void> saveAged(String operation, Duration age) => db
      .into(db.drafts)
      .insert(
        DraftsCompanion.insert(operation: operation, radioSet: 'A', data: jsonEncode(draft('W1AW')), updatedAtMillis: realNowMillis() - age.inMilliseconds),
      );

  test('a saved draft comes back for its own operation and set', () async {
    await drafts.save('op1', 'A', draft('W1AW'));
    await drafts.save('op1', 'B', draft('K1ABC'));
    await drafts.save('op2', 'A', draft('N0DEV'));

    expect(await drafts.load('op1', 'B'), draft('K1ABC'));
    expect(await drafts.load('op1', 'A'), draft('W1AW'));
  });

  test('a later save replaces the earlier one', () async {
    await drafts.save('op1', 'A', draft('W1AW'));
    await drafts.save('op1', 'A', draft('W1AX'));
    expect(await drafts.load('op1', 'A'), draft('W1AX'));
  });

  test('reading it leaves it in place, for a restore that never lands', () async {
    // An app that crashes again while opening the operation must find the
    // draft on the next launch too.
    await drafts.save('op1', 'A', draft('W1AW'));
    await drafts.load('op1', 'A');
    expect(await drafts.load('op1', 'A'), draft('W1AW'));
  });

  test('a cleared draft does not come back', () async {
    await drafts.save('op1', 'A', draft('W1AW'));
    await drafts.clear('op1', 'A');
    expect(await drafts.load('op1', 'A'), isNull);
  });

  test('a draft within the hour comes back; an older one is dropped', () async {
    await saveAged('fresh', const Duration(minutes: 59));
    await saveAged('stale', const Duration(minutes: 61));
    expect(await drafts.load('fresh', 'A'), isNotNull);
    expect(await drafts.load('stale', 'A'), isNull);
    expect([for (final row in await db.select(db.drafts).get()) row.operation], ['fresh'], reason: 'the stale one is dropped, not left to linger');
  });

  test('a stamp from the future is not trusted', () async {
    await saveAged('future', const Duration(hours: -2));
    expect(await drafts.load('future', 'A'), isNull);
  });

  test('a save drops drafts too old to restore, for operations never opened again', () async {
    await saveAged('abandoned', const Duration(hours: 2));
    await drafts.save('op1', 'A', draft('W1AW'));
    expect([for (final row in await db.select(db.drafts).get()) row.operation], ['op1']);
  });

  test('a stamp a little ahead of the clock is trusted', () async {
    // A device without a real-time clock comes back from a crash a few
    // seconds behind where it was.
    await saveAged('behind', const Duration(seconds: -30));
    expect(await drafts.load('behind', 'A'), isNotNull);
  });
}
