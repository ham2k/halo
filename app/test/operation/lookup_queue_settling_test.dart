// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The live rescore waits while an operation's contacts have lookups about to
// be written back to them (`OperationRuntimeState`), so the queue's account
// of that has to hold in both directions: a contact it says nothing about
// gets folded before its write and costs a pass over the whole log, and one
// it keeps saying is pending — held while offline, or long since written —
// holds every rescore of the operation back for the whole wait.

import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:ham2k_logger/services/lookup_queue_service.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late QsosRepository qsos;
  late OperationsRepository operations;
  late Operation operation;
  late Operation other;
  late Qso logged;
  late Completer<Map<String, dynamic>?> answer;
  var offline = false;

  Future<LookupQueueService> makeQueue() async => LookupQueueService(
    lookup: (call, {required qso, required operation, online = true, recentContext = false}) => answer.future,
    qsos: qsos,
    operations: operations,
    statusBar: StatusBarService(await SharedPreferences.getInstance()),
    isOffline: () => offline,
  );

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final db = HaLoDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    operations = OperationsRepository(db);
    qsos = QsosRepository(db);
    operation = await operations.create(stationCall: 'KI2D');
    other = await operations.create(stationCall: 'KI2D');
    logged = await qsos.add(operation.uuid, {
      'their': {'call': 'N0CALL'},
    });
    answer = Completer();
    offline = false;
  });

  test("a contact's operation is settling from its enqueue until its lookup is written back", () async {
    final queue = await makeQueue();
    expect(queue.settlingIn(operation.uuid), isFalse);

    queue.enqueue(logged);
    await pumpEventQueue();
    expect(queue.settlingIn(operation.uuid), isTrue, reason: 'the lookup is still out');
    expect(queue.settlingIn(other.uuid), isFalse, reason: 'another operation has nothing pending');

    answer.complete({
      'guess': {'name': 'Someone'},
    });
    await queue.idle;
    expect((await qsos.get(logged.uuid))?.data['their']['guess']?['name'], 'Someone', reason: 'the write has landed');
    expect(queue.settlingIn(operation.uuid), isFalse);
  });

  test('a lookup that answers nothing settles too', () async {
    final queue = await makeQueue();
    queue.enqueue(logged);
    answer.complete(null);
    await queue.idle;
    expect(queue.settlingIn(operation.uuid), isFalse);
  });

  // Offline the queue holds its entries until it is back, however long that
  // is: counted as settling, they would hold every rescore for the whole wait.
  test('nothing is settling while the app is offline', () async {
    final queue = await makeQueue();
    offline = true;
    queue.enqueue(logged);
    await pumpEventQueue();
    expect(queue.settlingIn(operation.uuid), isFalse);
  });
}
