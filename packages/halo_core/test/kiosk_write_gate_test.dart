// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The write gate in kiosk mode (docs/design/kiosk.md). Whoever walks up to a
// kiosk may log under their own call and change what they logged, and nothing
// else. The traps: an edit that renames the contact to the visitor's own call
// and so permits itself; a kiosk that also stops the app's own work, so that
// contacts logged there never get their lookups; and a visitor's operator call
// written into the owner's operation, where every other device reads it.

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:halo_core/halo_core.dart';
import 'package:test/test.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late HaLoDatabase db;
  late QsosRepository qsos;
  late OperationsRepository operations;
  late Operation operation;
  KioskLock? lock;

  setUp(() async {
    lock = null;
    db = HaLoDatabase(NativeDatabase.memory())..kioskLock = () => lock;
    operations = OperationsRepository(db);
    qsos = QsosRepository(db);
    operation = await operations.createFromData({'stationCall': 'K2HRC', 'operatorCall': 'KI2D'});
  });
  tearDown(() => db.close());

  Future<Qso> logged(String theirCall, {String? operatorCall}) => qsos.add(operation.uuid, {
    'their': {'call': theirCall},
    'our': {'call': 'K2HRC', 'operatorCall': ?operatorCall},
    'band': '20m',
    'mode': 'SSB',
  });

  Qso edited(Qso qso, {String? operatorCall}) => Qso(
    uuid: qso.uuid,
    operationUuid: qso.operationUuid,
    data: {
      ...qso.data,
      'notes': 'changed',
      if (operatorCall != null) 'our': {...qso.data['our'] as Map, 'operatorCall': operatorCall},
    },
  );

  void kiosk({bool canLog = true, String? operationUuid}) => lock = KioskLock(operationUuid: operationUuid ?? operation.uuid, canLog: canLog);

  Matcher refused(WriteRefusalKind kind) => throwsA(isA<WriteRefused>().having((r) => r.kind, 'kind', kind));

  test('an operator changes and deletes their own contacts, and nobody else\'s', () async {
    final theirs = await logged('W1AW', operatorCall: 'KI2D');
    kiosk();
    await operations.setOperatorCall(operation.uuid, 'N2YZ');
    final own = await logged('K1ABC', operatorCall: 'N2YZ');

    await qsos.update(edited(own));
    await qsos.softDelete(own);
    await qsos.undelete(own);

    await expectLater(qsos.update(edited(theirs)), refused(WriteRefusalKind.notOwnCall));
    await expectLater(qsos.softDelete(theirs), refused(WriteRefusalKind.notOwnCall));
    expect((await qsos.get(theirs.uuid))!.data['notes'], isNull);
  });

  test('an edit that takes the contact over is judged on the contact as stored', () async {
    final theirs = await logged('W1AW', operatorCall: 'KI2D');
    kiosk();
    await operations.setOperatorCall(operation.uuid, 'N2YZ');
    await expectLater(qsos.update(edited(theirs, operatorCall: 'N2YZ')), refused(WriteRefusalKind.notOwnCall));
  });

  test('a contact naming no operator is the station call\'s own', () async {
    final unnamed = await logged('W1AW');
    kiosk();
    await expectLater(qsos.update(edited(unnamed)), refused(WriteRefusalKind.notOwnCall));
    await operations.setOperatorCall(operation.uuid, 'K2HRC');
    await qsos.update(edited(unnamed));
  });

  test('a viewer logs nothing', () async {
    final own = await logged('W1AW', operatorCall: 'KI2D');
    kiosk(canLog: false);
    await expectLater(logged('K1ABC', operatorCall: 'KI2D'), refused(WriteRefusalKind.kioskViewOnly));
    await expectLater(qsos.update(edited(own)), refused(WriteRefusalKind.kioskViewOnly));
  });

  test('nothing is logged into an operation the kiosk is not showing', () async {
    kiosk(operationUuid: 'another');
    await expectLater(logged('K1ABC', operatorCall: 'KI2D'), refused(WriteRefusalKind.kiosk));
  });

  test('a note goes in, a break does not', () async {
    kiosk();
    await qsos.addEvent(operation.uuid, kind: 'note', atMillis: 1000);
    await expectLater(qsos.addEvent(operation.uuid, kind: 'break', atMillis: 1000), refused(WriteRefusalKind.kiosk));
  });

  // The rows name no operator, so held to the operator call they would be
  // the station's, and refused to the visitor who just added them.
  test('a note or to-do can be changed and deleted by a visitor with a call of their own', () async {
    kiosk();
    await operations.setOperatorCall(operation.uuid, 'N2YZ');
    for (final kind in ['note', 'todo']) {
      final added = await qsos.addEvent(operation.uuid, kind: kind, atMillis: 1000);
      await qsos.update(edited(added));
      expect((await qsos.get(added.uuid))!.data['notes'], 'changed', reason: kind);
      await qsos.softDelete(added);
      kiosk(canLog: false);
      await expectLater(qsos.undelete(added), refused(WriteRefusalKind.kioskViewOnly), reason: kind);
      kiosk();
    }
  });

  test('the app\'s own writes go on: a lookup, and a listener\'s contact on a viewing kiosk', () async {
    final theirs = await logged('W1AW', operatorCall: 'KI2D');
    kiosk(canLog: false);
    await qsos.update(edited(theirs), operatorEdit: false, source: QsoChangeSource.lookup);
    await qsos.add(operation.uuid, {
      'their': {'call': 'K1ABC'},
    }, origin: const QsoChangeSource('wsjtx'));
    expect((await qsos.get(theirs.uuid))!.data['notes'], 'changed');
  });

  test('the operator call stays on this device, over the operation\'s own', () async {
    kiosk();
    expect(await operations.setOperatorCall(operation.uuid, 'N2YZ'), isFalse);
    final stored = (await operations.get(operation.uuid))!;
    expect(operatorCallFor(stored), 'N2YZ');
    expect(stored.data['operatorCall'], 'KI2D');
  });

  test('the operation itself cannot be deleted, and the app may still save it', () async {
    kiosk();
    await expectLater(operations.softDelete(operation.uuid), refused(WriteRefusalKind.kiosk));
    await operations.saveData(Operation(uuid: operation.uuid, data: {...operation.data, 'grid': 'FN31'}));
    expect((await operations.get(operation.uuid))!.grid, 'FN31');
  });
}
