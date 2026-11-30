// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Neither N1MM's broadcast nor WSJT-X's protocol says who sent a datagram,
// and anyone on the network can send one. Added on arrival, a stranger's
// datagram would be a contact in the operator's log, synced to their account
// and looked up online, with nobody having seen it: so no sender's contacts
// are added until the operator switches that sender on, for one listener in
// one operation, and only until they move on to a new one or it falls quiet.

import 'dart:async';
import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ham2k_logger/services/extensions/extension_info.dart';
import 'package:ham2k_logger/services/extensions/retired_listeners.dart' show listenerIdOf;
import 'package:ham2k_logger/services/inbound_qso_listener_service.dart';
import 'package:ham2k_logger/services/lookup_queue_service.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';

import '../support/halo_test_support.dart';

const _thisDevice = '192.168.1.10';
const _otherDevice = '192.168.1.20';
const _source = 'integration:ham2k-wsjtx-integration:wsjtx';
const _n1mm = 'integration:ham2k-n1mm-integration:n1mm';
const _programs = {_source: 'WSJT-X', _n1mm: 'N1MM+'};

/// Holds each add until [hold] completes, for what the operator does while
/// a contact is being added.
class _HeldQsos extends QsosRepository {
  _HeldQsos(super.db);

  Completer<void>? hold;
  final adding = Completer<void>();

  @override
  Future<Qso> add(String operationUuid, Map<String, dynamic> qsoData, {List<SequenceDescriptor> serialSequences = const [], QsoChangeSource? origin}) async {
    if (!adding.isCompleted) adding.complete();
    await hold?.future;
    return super.add(operationUuid, qsoData, serialSequences: serialSequences, origin: origin);
  }
}

/// One extension, `Club Logger Extension` or `Club` for short, offering
/// one listener while [offering] says so.
class _ClubListener extends ExtensionServiceWithFakeHost {
  _ClubListener(bool Function() offering)
    : super(
        FakeExtensionHost({
          'integration:*:getIntegrations': (Object? _) => [
            {
              'key': 'k1abc',
              'extensionKey': 'k1abc',
              'ok': true,
              'value': [
                if (offering()) {'key': 'hears', 'title': 'Club Logger', 'listener': true},
              ],
            },
          ],
        }),
      );

  @override
  List<ExtensionInfo> get availableExtensions => [
    ExtensionInfo(
      key: 'k1abc',
      file: 'k1abc.js',
      source: ExtensionSource.dev,
      core: false,
      name: 'Club Logger Extension',
      shortName: 'Club',
      hooks: const ['integration'],
    ),
  ];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HaLoDatabase db;
  late OperationsRepository operations;
  late _HeldQsos qsos;
  late SettingsService settings;
  late StatusBarService statusBar;
  late InboundQsoListenerService listener;
  late Operation op;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    db = HaLoDatabase(NativeDatabase.memory());
    operations = OperationsRepository(db);
    qsos = _HeldQsos(db);
    final prefs = await SharedPreferences.getInstance();
    settings = SettingsService(prefs);
    statusBar = StatusBarService(prefs);
    listener = InboundQsoListenerService(
      settings: settings,
      captures: InboundCaptureRepository(db),
      qsos: qsos,
      operations: operations,
      lookupQueue: LookupQueueService(
        lookup: (call, {required qso, required operation, bool online = true, bool recentContext = false}) async => null,
        qsos: qsos,
        operations: operations,
        statusBar: statusBar,
      ),
      statusBar: statusBar,
      isOwnAddress: (address) async => address == _thisDevice,
      programName: (listener) => settings.listenerIntegrationsOn.contains(listener) ? _programs[listener] : null,
    );
    await settings.setListenerIntegrationOn(_source, true);
    await settings.setListenerIntegrationOn(_n1mm, true);
    op = await operations.create(stationCall: 'KI2D');
  });

  tearDown(() async {
    listener.dispose();
    await db.close();
  });

  Future<void> arrive(String call, String? sender, {String source = _source}) => listener.captureIncoming(
    source: source,
    dedupeKey: call,
    qso: {
      'their': {'call': call},
      'band': '20m',
      'mode': 'FT8',
    },
    sender: sender,
  );

  Future<List<String>> logged() async => [for (final q in await qsos.watchForOperation(op.uuid).first) (q.data['their'] as Map)['call'] as String];

  /// What the footer says of the contacts waiting, once the database has
  /// told the listener; null when it says nothing.
  Future<String?> waitingStatus() async {
    await pumpEventQueue();
    return statusBar.items.where((item) => item.key == 'inboundQsos:waiting').singleOrNull?.text;
  }

  test('no contact is added until its sender is switched on, not even this device\'s', () async {
    await arrive('W1AW', _thisDevice);
    expect(await logged(), isEmpty);
    expect(await waitingStatus(), '1 new QSO from WSJT-X');
  });

  test("a switched-on sender's contacts are added as they arrive, and only that sender's", () async {
    await listener.startAdding(_source, _thisDevice, op.uuid);
    await arrive('W1AW', _thisDevice);
    await arrive('K3TN', _otherDevice);
    expect(await logged(), ['W1AW']);
    final waiting = await listener.captures.watchPending().first;
    expect([for (final row in waiting) row.sender], [_otherDevice]);
    expect(await waitingStatus(), '1 new QSO from WSJT-X', reason: 'one being added is not waiting');
  });

  // N1MM and WSJT-X often run on one computer: switching one on there must
  // not add what the other logs.
  test("a sender switched on for one listener is not for another", () async {
    await listener.startAdding(_source, _thisDevice, op.uuid);
    await arrive('K3TN', _thisDevice, source: _n1mm);
    expect(await logged(), isEmpty);
    await arrive('W1AW', _thisDevice, source: wsjtxSource);
    expect(await logged(), ['W1AW'], reason: "the app's own WSJT-X listener's contacts count as its extension's");
  });

  test('the switch outlasts the session, until the operator switches it off', () async {
    await listener.startAdding(_source, _otherDevice, op.uuid);
    expect([for (final adding in settings.inboundAdding) adding.sender], [_otherDevice], reason: 'kept, not for this session alone');

    await listener.stopAdding(_source, _otherDevice);
    await arrive('W1AW', _otherDevice);
    expect(await logged(), isEmpty, reason: 'switched off, so it waits again');
  });

  // The operator moving on to a new operation must not have the last one's
  // senders keep filling a log they have left.
  test('a new operation switches every sender off', () async {
    await listener.startAdding(_source, _thisDevice, op.uuid);
    await operations.create(stationCall: 'KI2D');
    await pumpEventQueue();
    await arrive('W1AW', _thisDevice);
    expect(await logged(), isEmpty);
    expect(listener.addingTo(_source, _thisDevice), isNull);
  });

  // The service is lazy, and hears an operation created only once it
  // exists: one created at boot, before a contact or the panel touched it,
  // would leave the last session's senders filling a log the operator has
  // left.
  test('a new operation switches senders off when nothing has touched the listener since boot', () async {
    final h = await makeHaLoServices();
    final left = await h.services.operations.create(stationCall: 'KI2D');
    await h.settings.setInboundAdding(listenerIdOf(_source), _otherDevice, (operation: left.uuid, lastMillis: realNowMillis()));
    h.services.maybeStartInboundQsoListener();
    // A closure: a tear-off would build the service here, before the boot
    // had any say.
    addTearDown(() => h.services.inboundQsos.dispose());
    await h.services.operations.create(stationCall: 'KI2D');
    await pumpEventQueue();
    expect(h.settings.inboundAdding, isEmpty);
  });

  // What the app itself names each program, not the stand-in the tests
  // above give the service. What the extensions offer arrives after the
  // first count, and changes under it: a count that did not follow would
  // keep naming what they offered before.
  test("the footer names each program by its extension's short name, and follows what the extensions offer", () async {
    var offering = true;
    final h = await makeHaLoServices(extensions: _ClubListener(() => offering));
    const club = 'integration:k1abc:hears';
    await h.settings.setListenerIntegrationOn(club, true);
    for (final (call, source) in [('W1AW', club), ('K3TN', 'n1mm'), ('N2XYZ', 'integration:k2def:hears')]) {
      await h.services.inboundCaptures.capture(
        source: source,
        dedupeKey: call,
        qsoData: {
          'their': {'call': call},
        },
        sender: _otherDevice,
      );
    }
    h.services.maybeStartInboundQsoListener();
    addTearDown(() => h.services.inboundQsos.dispose());
    Future<String?> footer() async {
      for (var i = 0; i < 20 && !h.services.integrations.catalogRead; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      await pumpEventQueue();
      return h.services.statusBar.items.where((item) => item.key == 'inboundQsos:waiting').singleOrNull?.text;
    }

    expect(
      await footer(),
      '3 new QSOs from Club, N1MM Logger+ & k2def',
      reason: 'an extension gone is named by its key, a program the app listened for by its own name',
    );

    await h.services.integrations.setListenerOn(h.services.integrations.listeners.single, false);
    expect(await footer(), '2 new QSOs from N1MM Logger+ & k2def');

    offering = false;
    await h.services.integrations.refresh();
    expect(await footer(), '3 new QSOs from Club, N1MM Logger+ & k2def', reason: 'a listener no longer offered has no switch to be off');
  });

  // Read as each contact arrives: an entry this build cannot read must not
  // switch every other sender off, and be written back over them.
  test('an unreadable switch is skipped, and the others stay on', () async {
    await settings.prefs.setString(
      'inboundAdding',
      jsonEncode([
        {'listener': listenerIdOf(_source), 'sender': 42, 'operation': op.uuid, 'lastMillis': realNowMillis()},
        {'listener': listenerIdOf(_source), 'sender': _thisDevice, 'operation': op.uuid, 'lastMillis': realNowMillis()},
      ]),
    );
    expect(listener.addingTo(_source, _thisDevice), op.uuid);
  });

  test('a deleted operation switches its senders off', () async {
    await listener.startAdding(_source, _thisDevice, op.uuid);
    await operations.softDelete(op.uuid);
    await pumpEventQueue();
    expect(listener.addingTo(_source, _thisDevice), isNull);
  });

  // Measured from the last contact added, not from the switch: a sender
  // heard all evening stays on, one quiet since the afternoon does not.
  test('a sender quiet for six hours is switched off; each contact added keeps it on', () async {
    final hours = const Duration(hours: 1).inMilliseconds;
    await settings.setInboundAdding(_source, _thisDevice, (operation: op.uuid, lastMillis: realNowMillis() - 5 * hours));
    await arrive('W1AW', _thisDevice);
    expect(await logged(), ['W1AW']);
    expect(settings.inboundAdding.single.lastMillis, greaterThan(realNowMillis() - hours), reason: 'the contact added restarts the six hours');

    await settings.setInboundAdding(_source, _thisDevice, (operation: op.uuid, lastMillis: realNowMillis() - 7 * hours));
    await arrive('K3TN', _thisDevice);
    expect(await logged(), ['W1AW']);
    expect(await waitingStatus(), isNotNull);
  });

  test('contacts that say nothing of their sender have a switch of their own', () async {
    await listener.startAdding(_source, _thisDevice, op.uuid);
    await arrive('W1AW', null);
    expect(await logged(), isEmpty, reason: 'nothing says it came from this device');
    expect(await waitingStatus(), '1 new QSO from WSJT-X');

    await listener.startAdding(_source, null, op.uuid);
    await arrive('K3TN', null);
    expect(await logged(), ['K3TN']);
  });

  test("another device's contact waits and says where from", () async {
    await arrive('W1AW', _otherDevice);
    expect(await logged(), isEmpty);
    final waiting = await db.select(db.inboundCaptures).get();
    expect(waiting.single.addedToOperation, isNull);
    expect(waiting.single.sender, _otherDevice);
  });

  // The stored row is the capture: a copy that arrives from this device is
  // the same row, and adding it would log what the other device sent.
  test("a copy from this device of another's waiting contact still waits", () async {
    await listener.startAdding(_source, _thisDevice, op.uuid);
    await arrive('W1AW', _otherDevice);
    await arrive('W1AW', _thisDevice);
    expect(await logged(), isEmpty);
  });

  test('the footer counts the contacts waiting from every program, and goes once none wait', () async {
    await arrive('W1AW', _otherDevice);
    await arrive('K3TN', '192.168.1.30', source: _n1mm);
    await arrive('N2XYZ', _otherDevice);
    expect(await waitingStatus(), '3 new QSOs from WSJT-X & N1MM+');

    final waiting = await db.select(db.inboundCaptures).get();
    await listener.addToOperation(op.uuid, [...waiting.where((row) => row.sender == _otherDevice)]);
    expect(await waitingStatus(), '1 new QSO from N1MM+');

    await listener.addToOperation(op.uuid, await listener.captures.watchPending().first);
    expect(await waitingStatus(), isNull);
  });

  // The add that was under way finishes, and would put the switch back as
  // it ends: the operator's Stop undone, the sender filling the operation
  // for another six hours.
  test('Stop while a contact is being added stays stopped', () async {
    await listener.startAdding(_source, _otherDevice, op.uuid);
    qsos.hold = Completer<void>();
    final arriving = arrive('W1AW', _otherDevice);
    await qsos.adding.future;
    await listener.stopAdding(_source, _otherDevice);
    qsos.hold!.complete();
    await arriving;
    expect(await logged(), ['W1AW'], reason: 'the contact already on its way is added');
    expect(settings.inboundAdding, isEmpty);
  });

  // A contact a switched-on sender could not add stays, for the operator to
  // add from the Integrations dialog: left out of the count as one about to
  // be added, nothing would say it is there.
  test('a contact its sender could not add counts as waiting', () async {
    await listener.startAdding(_source, _otherDevice, op.uuid);
    AppClock.instance.travel(delta: const Duration(days: 1));
    addTearDown(AppClock.instance.reset);
    await arrive('W1AW', _otherDevice);
    expect(await logged(), isEmpty, reason: 'a travelled clock may not write to a real operation');
    expect(await waitingStatus(), '1 new QSO from WSJT-X');
  });

  // The Integrations dialog hides what a switched-off listener heard: a
  // count of contacts the operator cannot find there would send them
  // looking.
  test("a switched-off listener's contacts leave the count", () async {
    await arrive('W1AW', _otherDevice);
    await arrive('K3TN', _otherDevice, source: _n1mm);
    await settings.setListenerIntegrationOn(_n1mm, false);
    expect(await waitingStatus(), '1 new QSO from WSJT-X');
  });

  // The panel's rows are a snapshot until the database says they were added,
  // so a second tap on Add hands over the same rows again.
  test('the same waiting contacts handed over twice are logged once', () async {
    await arrive('W1AW', _otherDevice);
    final waiting = await db.select(db.inboundCaptures).get();
    await Future.wait([listener.addToOperation(op.uuid, waiting), listener.addToOperation(op.uuid, waiting)]);
    expect(await logged(), ['W1AW']);
    await listener.addToOperation(op.uuid, waiting);
    expect(await logged(), ['W1AW'], reason: 'nor again once added, from the same stale rows');
  });

  // A computer that leaves the network, or gets another address, keeps
  // its row for good were the addresses heard only ever added to: the
  // panel fills with switches for programs nobody can reach.
  test('an address heard nothing from for the lapse is dropped, and one still talking stays', () async {
    final quick = InboundQsoListenerService(
      settings: settings,
      captures: InboundCaptureRepository(db),
      qsos: qsos,
      operations: operations,
      lookupQueue: LookupQueueService(
        lookup: (call, {required qso, required operation, bool online = true, bool recentContext = false}) async => null,
        qsos: qsos,
        operations: operations,
        statusBar: statusBar,
      ),
      heardLapse: const Duration(milliseconds: 300),
    );
    addTearDown(quick.dispose);
    var told = 0;
    quick.addListener(() => told++);

    quick.heardFrom('ham2k-n1mm-integration', _otherDevice);
    quick.heardFrom('ham2k-n1mm-integration', '192.168.1.30');
    for (var i = 0; i < 12; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
      quick.heardFrom('ham2k-n1mm-integration', '192.168.1.30');
    }
    expect(quick.heard.keys, ['192.168.1.30']);
    expect(told, 3, reason: 'two addresses heard, then one dropped');
  });

  // The address alone says nothing to an operator with three computers in
  // the shack; the name each gave the network does. Looked up once: every
  // rebuild of the panel asks.
  test("an address's computer name is looked up once, and its listeners told when it arrives", () async {
    final asked = <String>[];
    listener.lookUpName = (address) async {
      asked.add(address);
      return address == _otherDevice ? 'mochima' : null;
    };
    var told = 0;
    listener.addListener(() => told++);

    expect(listener.computerNameOf(_otherDevice), isNull, reason: 'not known until the lookup answers');
    expect(listener.computerNameOf('192.168.1.30'), isNull);
    await pumpEventQueue();
    expect(listener.computerNameOf(_otherDevice), 'mochima');
    expect(listener.computerNameOf('192.168.1.30'), isNull);
    expect(asked, [_otherDevice, '192.168.1.30']);
    expect(told, 1, reason: 'an address with no name changes nothing');
  });
}
