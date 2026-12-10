// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The write gate on a member's device (docs/design/shared-operations.md §2,
// §6.2). LoFi refuses what a level may not do, but only once the device is
// online, and by then the edit is made and shown: a device that writes what
// LoFi will refuse loses the operator's work at the next sync. The traps: a
// `log` member changing a contact it did not create, the owner's included
// (no `createdBy`); a manager closing the log, the owner's call; the app's
// own lifecycle writes on a member's device, which must be skipped rather
// than refused, since nobody asked for them; a device with no maker writing
// versions every receiver would take for the owner's; and the owner's own
// devices, which must meet no refusal at all.

import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

const _me = (deviceTag: 'a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1a1', accountTag: 'b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2b2');
const _other = 'c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late HaLoDatabase db;
  late QsosRepository qsos;
  late OperationsRepository operations;
  RecordMaker? maker;

  setUp(() {
    maker = _me;
    db = HaLoDatabase(NativeDatabase.memory())..recordMaker = () => maker;
    operations = OperationsRepository(db);
    qsos = QsosRepository(
      db,
      onLocalContact: (uuid, {required isNewContact, int? atMillis, bool bulk = false}) =>
          operations.followContact(uuid, isNewContact: isNewContact, atMillis: atMillis, bulk: bulk),
    );
  });
  tearDown(() => db.close());

  /// A shared operation this device holds as [role], at [level].
  Future<Operation> sharedOperation({
    String role = 'member',
    String? level,
    String status = 'active',
    String state = 'shared',
    bool removed = false,
    Map<String, dynamic> extra = const {},
  }) async {
    final operation = await operations.createFromData({
      ...extra,
      'stationCall': 'KI2D',
      'sharing': {'state': state, 'ownerTag': _me.accountTag},
    });
    await db
        .into(db.sharedOperations)
        .insert(
          SharedOperationsCompanion.insert(
            uuid: operation.uuid,
            role: role,
            state: state,
            learnedFrom: 'lofi',
            level: Value(level),
            status: Value(status),
            removed: Value(removed),
          ),
        );
    return operation;
  }

  /// A contact another device logged in [operation], as sync delivers it:
  /// [createdBy] null is the owner's.
  Future<Qso> received(Operation operation, String uuid, {String? createdBy = _other}) async {
    await qsos.mergeFromSync([
      {
        'uuid': uuid,
        'operation': operation.uuid,
        'their': {'call': 'W1AW'},
        'band': '20m',
        'createdBy': ?createdBy,
        'updatedAtMillis': 1000,
      },
    ]);
    return (await qsos.get(uuid))!;
  }

  Matcher refusedAs(WriteRefusalKind kind) => throwsA(isA<WriteRefused>().having((r) => r.kind, 'kind', kind));

  group('a viewer', () {
    test('writes nothing, not even a new contact', () async {
      final operation = await sharedOperation(level: 'watch');
      final theirs = await received(operation, 'q1');

      await expectLater(qsos.add(operation.uuid, {'band': '20m'}), refusedAs(WriteRefusalKind.viewOnly));
      await expectLater(
        qsos.update(Qso(uuid: 'q1', operationUuid: operation.uuid, data: {...theirs.data, 'band': '40m'})),
        refusedAs(WriteRefusalKind.viewOnly),
      );
      await expectLater(qsos.softDelete(theirs), refusedAs(WriteRefusalKind.viewOnly));
      expect(await qsos.forOperation(operation.uuid), hasLength(1));
    });
  });

  group('a logger', () {
    test('logs, and edits and deletes only what this device logged', () async {
      final operation = await sharedOperation(level: 'log');
      final mine = await qsos.add(operation.uuid, {'band': '20m'});
      final theirs = await received(operation, 'q1');
      final owners = await received(operation, 'q2', createdBy: null);

      await qsos.update(Qso(uuid: mine.uuid, operationUuid: operation.uuid, data: {...mine.data, 'band': '40m'}));
      expect((await qsos.get(mine.uuid))!.band, '40m');

      // Naming itself the creator in the edit is no way in: the STORED
      // creator decides.
      await expectLater(
        qsos.update(Qso(uuid: 'q1', operationUuid: operation.uuid, data: {...theirs.data, 'createdBy': _me.deviceTag, 'band': '40m'})),
        refusedAs(WriteRefusalKind.notOwnContact),
      );
      await expectLater(qsos.softDelete(owners), refusedAs(WriteRefusalKind.notOwnContact), reason: 'a contact with no createdBy is the owner\'s');
      expect((await qsos.get('q1'))!.band, '20m');

      await qsos.softDelete(mine);
      expect((await qsos.get(mine.uuid))!.deleted, isTrue);
    });

    test('changes none of another device\'s contacts in a batch, and adds no event its level does not hold', () async {
      final operation = await sharedOperation(level: 'log');
      final mine = await qsos.add(operation.uuid, {'band': '20m'});
      final theirs = await received(operation, 'q1');

      await expectLater(
        qsos.writeBatch(
          operationUuid: operation.uuid,
          updates: [
            Qso(uuid: mine.uuid, operationUuid: operation.uuid, data: {...mine.data, 'band': '40m'}),
            Qso(uuid: 'q1', operationUuid: operation.uuid, data: {...theirs.data, 'band': '40m'}),
          ],
        ),
        refusedAs(WriteRefusalKind.notOwnContact),
      );
      expect((await qsos.get(mine.uuid))!.band, '20m', reason: 'the whole batch is refused, not half of it');

      await expectLater(qsos.addEvent(operation.uuid, kind: 'break', atMillis: 1000), refusedAs(WriteRefusalKind.needsManage));
      await expectLater(qsos.addEvent(operation.uuid, kind: 'stop', atMillis: 1000), refusedAs(WriteRefusalKind.needsOwner));
      await qsos.addEvent(operation.uuid, kind: 'note', atMillis: 1000);
    });

    test('cannot change the operation record', () async {
      final operation = await sharedOperation(level: 'log');
      await expectLater(
        operations.saveData(Operation(uuid: operation.uuid, data: {...operation.data, 'userTitle': 'Mine now'})),
        refusedAs(WriteRefusalKind.needsManage),
      );
      await expectLater(operations.setStatus(operation.uuid, OperationStatus.paused), refusedAs(WriteRefusalKind.needsManage));
    });

    // `update` keeps the stored creator, so a contact brought in from
    // elsewhere is still another device's, which LoFi refuses from a logger.
    test('brings into the shared operation only a contact this device logged', () async {
      final logged = await sharedOperation(level: 'log');
      final own = await operations.create(stationCall: 'KI2D');
      await qsos.mergeFromSync([
        {'uuid': 'q1', 'operation': own.uuid, 'band': '20m', 'createdBy': _other, 'updatedAtMillis': 1000},
      ]);
      final theirs = (await qsos.get('q1'))!;
      final mine = await qsos.add(own.uuid, {'band': '40m'});

      await expectLater(qsos.update(Qso(uuid: 'q1', operationUuid: logged.uuid, data: theirs.data)), refusedAs(WriteRefusalKind.notOwnContact));
      await qsos.update(Qso(uuid: mine.uuid, operationUuid: logged.uuid, data: mine.data));
      expect((await qsos.get(mine.uuid))!.operationUuid, logged.uuid);
    });

    // A batch is planned against one operation; by the time it is written,
    // sync may have moved a contact it updates into another.
    test('changes no contact a batch finds in a shared operation, whatever operation the batch is for', () async {
      final watched = await sharedOperation(level: 'watch');
      final own = await operations.create(stationCall: 'KI2D');
      final theirs = await received(watched, 'q1');

      await expectLater(
        qsos.writeBatch(
          operationUuid: own.uuid,
          updates: [
            Qso(uuid: 'q1', operationUuid: own.uuid, data: {...theirs.data, 'band': '40m'}),
          ],
        ),
        refusedAs(WriteRefusalKind.viewOnly),
      );
      expect((await qsos.get('q1'))!.operationUuid, watched.uuid);
    });

    // An import or a pull matches the file against every contact, and one
    // match in a shared operation would otherwise refuse the whole write —
    // a pull then fails the same way on every retry.
    test('is told which matched contacts to leave alone, and only those', () async {
      final operation = await sharedOperation(level: 'log');
      final own = await operations.create(stationCall: 'KI2D');
      final mine = await qsos.add(operation.uuid, {'band': '20m'});
      final theirs = await received(operation, 'q1');
      final owners = await received(operation, 'q2', createdBy: null);
      final elsewhere = await qsos.add(own.uuid, {'band': '40m'});

      expect(await qsos.unchangeableHere([mine, theirs, owners, elsewhere], fromFile: false), {'q1', 'q2'});
    });

    test('cannot move a contact into an operation it only watches', () async {
      final logged = await sharedOperation(level: 'log');
      final watched = await sharedOperation(level: 'watch');
      final mine = await qsos.add(logged.uuid, {'band': '20m'});

      await expectLater(qsos.update(Qso(uuid: mine.uuid, operationUuid: watched.uuid, data: mine.data)), refusedAs(WriteRefusalKind.viewOnly));
      expect((await qsos.get(mine.uuid))!.operationUuid, logged.uuid);
    });
  });

  // LoFi refuses a logger's change to the record, so a seat operator written
  // there would be lost at the next sync. Promoted, the device writes the
  // seat, and its own word must go: left, it would outrank every later
  // change to the seat.
  test('a member below manage names its operator on this device, and a manager in the record', () async {
    final operation = await sharedOperation(level: 'log');

    expect(await operations.setOperatorCall(operation.uuid, 'K1ABC'), isFalse);
    var stored = (await operations.get(operation.uuid))!;
    expect(operatorCallFor(stored), 'K1ABC');
    expect(stored.data.containsKey(operatorCallKey), isFalse);

    await (db.update(db.sharedOperations)..where((s) => s.uuid.equals(operation.uuid))).write(const SharedOperationsCompanion(level: Value('manage')));
    expect(await operations.setOperatorCall(operation.uuid, 'K2DEF'), isTrue);
    stored = (await operations.get(operation.uuid))!;
    expect((stored.data[operatorCallKey], operatorCallFor(stored)), ('K2DEF', 'K2DEF'));
  });

  // A seat that does not exist yet is not an empty one: the legacy local
  // operator reads through it, so a blanked field must still write it.
  test('an operator cleared on a log from before the seat existed is written', () async {
    final operation = await operations.create(stationCall: 'KI2D');
    await operations.updateLocalData(operation.uuid, {operatorCallKey: 'W1OLD'});
    expect(operatorCallFor((await operations.get(operation.uuid))!), 'W1OLD');

    expect(await operations.setOperatorCall(operation.uuid, ''), isTrue);
    expect(operatorCallFor((await operations.get(operation.uuid))!), '');
  });

  test('an editor changes any contact, and still not the operation record', () async {
    final operation = await sharedOperation(level: 'edit');
    final owners = await received(operation, 'q1', createdBy: null);

    await qsos.update(Qso(uuid: 'q1', operationUuid: operation.uuid, data: {...owners.data, 'band': '40m'}));
    expect((await qsos.get('q1'))!.band, '40m');

    // The contacts' half of a call change runs first: refused only at the
    // record, every contact would already carry the new calls.
    await expectLater(qsos.freezeStationCalls(operation.uuid, {...operation.data, 'stationCall': 'KI2D, W1AW'}), refusedAs(WriteRefusalKind.needsManage));
    await expectLater(
      operations.saveData(Operation(uuid: operation.uuid, data: {...operation.data, 'userTitle': 'Ours'})),
      refusedAs(WriteRefusalKind.needsManage),
    );
  });

  test('a manager runs the operation, and only the owner ends it or deletes it', () async {
    final operation = await sharedOperation(level: 'manage');

    await operations.saveData(Operation(uuid: operation.uuid, data: {...operation.data, 'userTitle': 'Field Day'}));
    await operations.setStatus(operation.uuid, OperationStatus.active);
    await operations.setStatus(operation.uuid, OperationStatus.paused);
    await qsos.addEvent(operation.uuid, kind: 'break', atMillis: 1000);
    expect((await operations.get(operation.uuid))!.status, OperationStatus.paused);

    await expectLater(operations.setStatus(operation.uuid, OperationStatus.completed), refusedAs(WriteRefusalKind.needsOwner));
    await expectLater(qsos.addEvent(operation.uuid, kind: 'stop', atMillis: 2000), refusedAs(WriteRefusalKind.needsOwner));
    await expectLater(operations.softDelete(operation.uuid), refusedAs(WriteRefusalKind.needsOwner));
    expect((await operations.get(operation.uuid))!.deleted, isFalse);
  });

  test('a finished log is the owner\'s to reopen', () async {
    final operation = await sharedOperation(level: 'manage', extra: {'status': OperationStatus.completed});
    await expectLater(operations.setStatus(operation.uuid, OperationStatus.active), refusedAs(WriteRefusalKind.needsOwner));
    expect((await operations.get(operation.uuid))!.status, OperationStatus.completed);
  });

  // A manager's save restates the operation on its segment rows, the owner's
  // end of the log among them: refused there, the save itself would read as
  // refused after it was committed.
  test('the restating of segment rows a manager\'s save sets off leaves the end of the log alone', () async {
    final operation = await sharedOperation(role: 'owner');
    await qsos.addEvent(operation.uuid, kind: 'start', atMillis: 1000, operation: {'grid': 'FN31'});
    final stop = await qsos.addEvent(operation.uuid, kind: 'stop', atMillis: 2000, operation: {'grid': 'FN31'}, description: 'Finished at FN31');
    await (db.update(
      db.sharedOperations,
    )..where((s) => s.uuid.equals(operation.uuid))).write(const SharedOperationsCompanion(role: Value('member'), level: Value('manage')));

    await qsos.restampSegments(operation.uuid, {'grid': 'FN31'}, describe: (kind, override) async => 'Restated');
    await qsos.sealSegmentStationCalls(operation.uuid, bare: true, merged: false);
    expect((await qsos.get(stop.uuid))!.event?['description'], 'Finished at FN31');
  });

  test('a level this build does not know writes nothing', () {
    final row = SharedOperationRow(uuid: 'o', role: 'member', state: 'shared', learnedFrom: 'lofi', level: 'view', status: 'active', removed: false);
    expect(WritePolicy.forMember(memberAccessOf(row, _me))?.kind, WriteRefusalKind.viewOnly);
  });

  group('a member below manage', () {
    // A file imported anywhere, matched across the account, names its file
    // in every contact it merges into: into a shared operation below
    // `manage`, that is the import the operation's own menu refuses. A pull
    // stays as it was, merging into the contacts the level allows.
    test('merges a file into no contact of the operation, unlike a manager', () async {
      final edited = await sharedOperation(level: 'edit');
      final managed = await sharedOperation(level: 'manage');
      final own = await operations.create(stationCall: 'KI2D');
      final theirs = await received(edited, 'q1');
      final managers = await received(managed, 'q2');
      final elsewhere = await qsos.add(own.uuid, {'band': '40m'});

      expect(await qsos.unchangeableHere([theirs, managers, elsewhere], fromFile: false), isEmpty);
      expect(await qsos.unchangeableHere([theirs, managers, elsewhere], fromFile: true), {'q1'});
    });
  });

  group('a member that may write nothing', () {
    for (final (name, kind, membership) in [
      ('once the sharing ends', WriteRefusalKind.sharingEnded, (state: 'ended', status: 'active', removed: false)),
      ('while its request waits', WriteRefusalKind.notAdmitted, (state: 'shared', status: 'pending', removed: false)),
      ('once removed', WriteRefusalKind.notAdmitted, (state: 'shared', status: 'active', removed: true)),
    ]) {
      test(name, () async {
        final operation = await sharedOperation(level: 'manage', state: membership.state, status: membership.status, removed: membership.removed);
        await expectLater(qsos.add(operation.uuid, {'band': '20m'}), refusedAs(kind));
      });
    }

    // Written, its versions would carry no `changedBy`, which every receiver
    // reads as the owner's.
    test('while it has no maker', () async {
      final operation = await sharedOperation(level: 'manage');
      maker = null;
      await expectLater(qsos.add(operation.uuid, {'band': '20m'}), refusedAs(WriteRefusalKind.noMaker));
      expect(WritePolicy.forMember(memberAccessOf(await SharedOperationsRepository(db).get(operation.uuid), null))?.kind, WriteRefusalKind.noMaker);
    });
  });

  test('the owner\'s own devices meet no refusal, maker or not', () async {
    final operation = await sharedOperation(role: 'owner');
    maker = null;
    final owners = await qsos.add(operation.uuid, {'band': '20m'});
    await qsos.addEvent(operation.uuid, kind: 'stop', atMillis: 1000);
    await operations.setStatus(operation.uuid, OperationStatus.completed);
    await qsos.softDelete(owners);
    await operations.softDelete(operation.uuid);
  });

  group('the app\'s own lifecycle writes', () {
    // A refusal is for an operator who asked; these are the owner's device's
    // to make, and raised here they would put a notice in front of a logger
    // who only logged a contact.
    test('are skipped on a member\'s device, not refused', () async {
      final operation = await sharedOperation(level: 'manage');
      await operations.setStatus(operation.uuid, OperationStatus.paused);

      await qsos.add(operation.uuid, {'band': '20m'});
      expect((await operations.get(operation.uuid))!.status, OperationStatus.paused, reason: 'a contact reopens the log only on the owner\'s device');

      await operations.setStatus(operation.uuid, OperationStatus.active);
      expect(await operations.markExported(operation.uuid), isNull, reason: 'an export from a manager\'s device does not promote the log');
      expect((await operations.get(operation.uuid))!.status, OperationStatus.active);

      expect(await operations.inferStatus(operation.uuid, (_) => (status: OperationStatus.paused, atMillis: null)), isNull);
      expect((await operations.get(operation.uuid))!.status, OperationStatus.active);
    });

    test('still run on the owner\'s', () async {
      final operation = await sharedOperation(role: 'owner');
      await operations.setStatus(operation.uuid, OperationStatus.paused);
      await qsos.add(operation.uuid, {'band': '20m'});
      expect((await operations.get(operation.uuid))!.status, OperationStatus.active);
    });
  });

  // Twelve hours with nothing logged on one device says nothing about the
  // others, and a paused shared log locks out every logger who may not
  // reopen it.
  test('the silence pause does not run on a shared operation, on any device', () {
    final silent = nowMillis() - operationPauseAfterSilence.inMilliseconds - 1000;
    Operation active(Map<String, dynamic> extra) =>
        Operation(uuid: 'o', data: {'status': OperationStatus.active, 'statusAtMillis': silent, ...extra}, qsoCount: 1, startAtMillisMax: silent);

    expect(sweptStatusFor(active({}), nowMillis: nowMillis()), OperationStatus.paused);
    expect(
      sweptStatusFor(
        active({
          'sharing': {'state': 'shared'},
        }),
        nowMillis: nowMillis(),
      ),
      isNull,
    );
    expect(
      sweptStatusFor(
        active({
          'sharing': {'state': 'ended'},
        }),
        nowMillis: nowMillis(),
      ),
      OperationStatus.paused,
    );
    // Contacts synced into a log set up as `ready` derive its status again.
    expect(
      sweptStatusFor(
        active({
          'status': OperationStatus.ready,
          'sharing': {'state': 'shared'},
        }),
        nowMillis: nowMillis(),
      ),
      OperationStatus.active,
    );
  });
}
