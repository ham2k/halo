// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A program's edits and deletes following a contact it sent
// (`host.captures.replace` / `delete`): into the waiting list, and into the
// log once the contact is there, without undoing what the operator did to
// it since.

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ham2k_logger/services/inbound_qso_listener_service.dart';
import 'package:ham2k_logger/services/lookup_queue_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';

const _source = 'integration:ham2k-n1mm-integration:n1mm';
const _key = 'n1mm:a1b2c3';

/// This device, whose contacts join the receiving operation on their own.
const _here = '10.0.0.1';

Map<String, dynamic> _contact(String call, {int startAtMillis = 1000, String band = '20m'}) => {
  'their': {'call': call},
  'startAtMillis': startAtMillis,
  'band': band,
  'mode': 'CW',
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HaLoDatabase db;
  late OperationsRepository operations;
  late QsosRepository qsos;
  late InboundQsoListenerService listener;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    db = HaLoDatabase(NativeDatabase.memory());
    operations = OperationsRepository(db);
    qsos = QsosRepository(db);
    final prefs = await SharedPreferences.getInstance();
    listener = InboundQsoListenerService(
      settings: SettingsService(prefs),
      captures: InboundCaptureRepository(db),
      qsos: qsos,
      operations: operations,
      isOwnAddress: (address) async => address == _here,
      lookupQueue: LookupQueueService(
        lookup: (call, {required qso, required operation, bool online = true, bool recentContext = false}) async => null,
        qsos: qsos,
        operations: operations,
        statusBar: StatusBarService(prefs),
      ),
    );
  });

  tearDown(() async {
    listener.dispose();
    await db.close();
  });

  Future<List<Qso>> logged(String operationUuid) => qsos.forOperation(operationUuid, includeDeleted: true);

  test('a contact still waiting takes the edit, and a delete drops it', () async {
    expect(await listener.captureFromListener(_source, _contact('K3TN'), dedupeKey: _key, sender: '10.0.0.5'), isNull);
    expect(await listener.replaceFromListener(_source, _key, _contact('W1AW'), sender: '10.0.0.5'), isTrue);
    final rows = await db.select(db.inboundCaptures).get();
    expect((rows.single.qso['their'] as Map)['call'], 'W1AW', reason: 'the operator adds what the program says now, not the typo it fixed');

    expect(await listener.deleteFromListener(_source, _key, sender: '10.0.0.5'), isTrue);
    expect(await listener.captures.watchPending().first, isEmpty);

    // A second listener on the port, or the app's own beside an extension,
    // sends the same contact again after the delete.
    await listener.captureFromListener(_source, _contact('K3TN'), dedupeKey: _key, sender: '10.0.0.5');
    expect(await listener.captures.watchPending().first, isEmpty, reason: 'a contact the program deleted must not come back');
  });

  test('a contact no sender vouches for waits for the operator', () async {
    final op = await operations.create(stationCall: 'KI2D');
    await listener.startAdding(_source, _here, op.uuid);
    await listener.captureFromListener(_source, _contact('K3TN'), dedupeKey: _key);
    expect(await logged(op.uuid), isEmpty, reason: 'nothing says it came from this device');
    expect(await listener.captures.watchPending().first, hasLength(1));
  });

  test('an edit to a logged contact changes what the program changed and keeps what the operator added', () async {
    final op = await operations.create(stationCall: 'KI2D');
    await listener.startAdding(_source, _here, op.uuid);
    await listener.captureFromListener(_source, _contact('K3TN'), dedupeKey: _key, sender: _here);
    final added = (await logged(op.uuid)).single;
    await qsos.update(Qso(uuid: added.uuid, operationUuid: op.uuid, data: {...added.data, 'notes': 'nice fist'}));

    expect(await listener.replaceFromListener(_source, _key, _contact('W1AW', band: '40m'), sender: _here), isTrue);
    final edited = (await logged(op.uuid)).single;
    expect(edited.uuid, added.uuid, reason: 'the edit reaches the QSO the capture became, not a new one');
    expect((edited.data['their'] as Map)['call'], 'W1AW');
    expect(edited.data['band'], '40m');
    expect(edited.data['notes'], 'nice fist', reason: 'an edit made in the other program must not undo one made here');
    expect((edited.data['our'] as Map)['call'], 'KI2D', reason: 'it is logged as the operation logs it, as the first copy was');
    // Named as the program's change: under the operator's name, the edit
    // would read as one made here.
    expect(qsoHistoryOf(edited.data).last, containsPair('source', _source));
    expect((qsoHistoryOf(edited.data).last['previous'] as Map)['their'], {'call': 'K3TN'});
  });

  test('a delete of a logged contact deletes it from the log, and a late copy of it is not captured again', () async {
    final op = await operations.create(stationCall: 'KI2D');
    await listener.startAdding(_source, _here, op.uuid);
    await listener.captureFromListener(_source, _contact('K3TN'), dedupeKey: _key, sender: _here);

    expect(await listener.deleteFromListener(_source, _key, sender: _here), isTrue);
    expect((await logged(op.uuid)).single.deleted, isTrue, reason: 'soft-deleted, so the operator can undo it');
    expect(qsoHistoryOf((await logged(op.uuid)).single.data).last, {
      'atMillis': (await logged(op.uuid)).single.updatedAtMillis,
      'source': _source,
      'previous': {'deleted': false},
    });

    await listener.captureFromListener(_source, _contact('K3TN'), dedupeKey: _key, sender: _here);
    expect(await logged(op.uuid), hasLength(1));
    expect((await logged(op.uuid)).single.deleted, isTrue);
  });

  test("an edit names only its own listener's contacts", () async {
    await listener.captureFromListener('integration:k1abc-other:n1mm', _contact('K3TN'), dedupeKey: _key);
    expect(await listener.replaceFromListener(_source, _key, _contact('W1AW')), isFalse);
    expect(await listener.deleteFromListener(_source, _key), isFalse);
    expect(await listener.replaceFromListener(_source, 'n1mm:never-heard', _contact('W1AW')), isFalse);
    final rows = await db.select(db.inboundCaptures).get();
    expect((rows.single.qso['their'] as Map)['call'], 'K3TN');
  });

  test("an edit that changes the call drops what a lookup found for the old one, and one that keeps it keeps it", () async {
    final op = await operations.create(stationCall: 'KI2D');
    await listener.startAdding(_source, _here, op.uuid);
    await listener.captureFromListener(_source, _contact('K3TN'), dedupeKey: _key, sender: _here);
    final added = (await logged(op.uuid)).single;
    final found = {
      ...added.data,
      'their': {
        ...(added.data['their'] as Map),
        'guess': {'name': 'Kathy'},
        'lookups': [
          {'source': 'qrz', 'name': 'Kathy'},
        ],
      },
    };
    await qsos.update(Qso(uuid: added.uuid, operationUuid: op.uuid, data: found));

    await listener.replaceFromListener(_source, _key, _contact('K3TN', band: '40m'), sender: _here);
    expect(((await logged(op.uuid)).single.data['their'] as Map)['guess'], {'name': 'Kathy'});

    await listener.replaceFromListener(_source, _key, _contact('W1AW', band: '40m'), sender: _here);
    final their = (await logged(op.uuid)).single.data['their'] as Map;
    // Kept, W1AW would be logged under K3TN's name and location.
    expect(their.containsKey('guess'), isFalse);
    expect(their.containsKey('lookups'), isFalse);
  });

  test('an edit or delete arriving while its contact is being logged waits for it', () async {
    final op = await operations.create(stationCall: 'KI2D');
    await listener.startAdding(_source, _here, op.uuid);
    final adding = listener.captureFromListener(_source, _contact('K3TN'), dedupeKey: _key, sender: _here);
    expect(await listener.replaceFromListener(_source, _key, _contact('W1AW'), sender: _here), isTrue);
    await adding;
    expect(((await logged(op.uuid)).single.data['their'] as Map)['call'], 'W1AW', reason: 'the log must not keep the typo the program fixed');

    const other = 'n1mm:d4e5f6';
    final adding2 = listener.captureFromListener(_source, _contact('N0CALL', startAtMillis: 2000), dedupeKey: other, sender: _here);
    expect(await listener.deleteFromListener(_source, other, sender: _here), isTrue);
    await adding2;
    final deleted = (await logged(op.uuid)).where((qso) => qso.theirCall == 'N0CALL');
    expect(deleted.single.deleted, isTrue, reason: 'a contact the program deleted must not stay in the log');
  });

  // N1MM's ID for a contact goes out with it: any computer on the network can
  // send an edit that names it.
  test('a contact in the log follows the computer it came from, and another only once that is switched on', () async {
    final op = await operations.create(stationCall: 'KI2D');
    await listener.startAdding(_source, _here, op.uuid);
    await listener.captureFromListener(_source, _contact('K3TN'), dedupeKey: _key, sender: _here);
    Future<Qso> contact() async => (await logged(op.uuid)).single;

    for (final sender in ['10.0.0.66', null]) {
      expect(await listener.replaceFromListener(_source, _key, _contact('N0BAD'), sender: sender), isFalse);
      expect(await listener.deleteFromListener(_source, _key, sender: sender), isFalse);
    }
    expect((await contact()).theirCall, 'K3TN');
    expect((await contact()).deleted, isFalse, reason: 'a computer the operator never switched on took a contact out of the log');

    // The second computer of a multi-operator station edits what the first
    // logged, and N1MM broadcasts that from the second.
    await listener.startAdding(_source, '10.0.0.66', op.uuid);
    expect(await listener.replaceFromListener(_source, _key, _contact('W1AW'), sender: '10.0.0.66'), isTrue);
    expect((await contact()).theirCall, 'W1AW');

    await listener.stopAdding(_source, '10.0.0.66');
    await listener.stopAdding(_source, _here);
    expect(await listener.deleteFromListener(_source, _key, sender: '10.0.0.66'), isFalse);
    expect(
      await listener.deleteFromListener(_source, _key, sender: _here),
      isTrue,
      reason: 'its own computer needs no switch: the operator has the contact from it',
    );
  });

  test('a contact still waiting is not changed or dropped by another sender', () async {
    await listener.captureFromListener(_source, _contact('K3TN'), dedupeKey: _key, sender: '10.0.0.5');
    expect(await listener.replaceFromListener(_source, _key, _contact('N0BAD'), sender: '10.0.0.66'), isFalse);
    expect(await listener.deleteFromListener(_source, _key, sender: '10.0.0.66'), isFalse);
    final waiting = (await listener.captures.watchPending().first).single;
    expect((waiting.qso['their'] as Map)['call'], 'K3TN', reason: 'the operator would add it believing it came from 10.0.0.5');
  });

  test("an extension follows the edits of a contact the app's own listener for its protocol captured", () async {
    await listener.captureIncoming(source: n1mmSource, dedupeKey: _key, qso: _contact('K3TN'), sender: '10.0.0.5');
    Future<bool> edit([Set<String> following = const {}]) =>
        listener.replaceFromListener(_source, _key, _contact('W1AW'), following: following, sender: '10.0.0.5');
    expect(await edit(), isFalse, reason: 'it may not listen to N1MM');
    expect(await edit({'wsjtx'}), isFalse);
    expect(await edit({'n1mm'}), isTrue);
    expect(await listener.deleteFromListener(_source, _key, following: {'n1mm'}, sender: '10.0.0.5'), isTrue);
  });

  // Chasing has no operation: what a sender switched on there sends joins
  // the loose log as a contact logged by hand in Chasing would, under the
  // chasing station and location. Looked up as an operation by its marker,
  // it would land in a log nothing shows, under no station.
  test('a contact added to Chasing joins its log with the chasing station and location, and its edits follow it there', () async {
    await listener.settings.setLayoutData(LayoutKeys.chaseOptions, {
      'stations': {
        listener.settings.activeProfileId: {'stationCall': 'N0CHS'},
      },
      'location': {'grid': 'FN20', 'gridSource': 'manual'},
    });
    await listener.startAdding(_source, _here, InboundCaptureRepository.chasing);
    await listener.captureFromListener(_source, _contact('K3TN'), dedupeKey: _key, sender: _here);

    final added = (await logged('')).single;
    expect((added.data['our'] as Map)['call'], 'N0CHS');
    expect((added.data['our'] as Map)['grid'], 'FN20');
    expect((await db.select(db.inboundCaptures).get()).single.addedToOperation, InboundCaptureRepository.chasing);

    // The program's edit names its own station, and the chasing station has
    // moved since: read through anything but the stand-in, the edit would
    // carry KI2D into the log.
    await listener.settings.setLayoutData(LayoutKeys.chaseOptions, {
      'stations': {
        listener.settings.activeProfileId: {'stationCall': 'N0NEW'},
      },
      'location': {'grid': 'FN20', 'gridSource': 'manual'},
    });
    expect(
      await listener.replaceFromListener(_source, _key, {
        ..._contact('W1AW'),
        'our': {'call': 'KI2D'},
      }, sender: _here),
      isTrue,
    );
    final edited = (await logged('')).single;
    expect((edited.data['their'] as Map)['call'], 'W1AW');
    expect((edited.data['our'] as Map)['call'], 'N0CHS', reason: 'an edit keeps the station the contact was logged under');
  });
}
