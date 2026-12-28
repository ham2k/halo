// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Listener integrations (docs/extensions/integrations.md#listeners): told
// through their hook's `listen` whether to listen, app-wide, never per
// operation; and `host.captures`, which lands what they hear in the captured
// QSOs only for the caller's own listeners, switched on, under
// `requiresCapture`.

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_extension_host/halo_extension_host.dart';
import 'package:ham2k_logger/services/extensions/capture_host_calls.dart';
import 'package:ham2k_logger/services/extensions/extension_info.dart';
import 'package:ham2k_logger/services/integration_service.dart';
import 'package:ham2k_logger/services/panel_service.dart';
import 'package:ham2k_logger/services/watcher_service.dart';

class _Told {
  final String hookKey;
  final String integrationKey;
  final bool on;
  final Map<String, dynamic> config;
  _Told(this.hookKey, this.integrationKey, this.on, this.config);

  @override
  String toString() => '$integrationKey ${on ? 'on' : 'off'} ${config['port']}';
}

class _FakeExtensions implements IntegrationExtensionSource {
  List<Map<String, dynamic>> entries;
  final told = <_Told>[];
  final observed = <String>[];
  final config = <String, Map<String, dynamic>>{};
  Object? failWith;
  Completer<void>? gate;
  int configReads = 0;

  /// Panel keys whose settings throw as they are read.
  final unreadable = <String>{};

  _FakeExtensions(this.entries);

  @override
  final ValueNotifier<int> runtimeGeneration = ValueNotifier(0);

  @override
  Future<List<Map<String, dynamic>>?> getExtensionIntegrations() async => entries;

  @override
  Future<bool> observeIntegration({required String hookKey, required String integrationKey, required Map<String, dynamic> args}) async {
    observed.add(integrationKey);
    return true;
  }

  @override
  Future<({bool called, String? line})> describeIntegration({
    required String hookKey,
    required String integrationKey,
    required Map<String, dynamic> args,
  }) async => (called: true, line: null);

  @override
  Future<bool> listenIntegration({required String hookKey, required String integrationKey, required Map<String, dynamic> args}) async {
    told.add(_Told(hookKey, integrationKey, args['on'] as bool, (args['config'] as Map).cast<String, dynamic>()));
    await gate?.future;
    if (failWith != null) throw failWith!;
    return true;
  }

  @override
  Future<Map<String, dynamic>> readPanelConfig({required String panelKey, required List<Map<String, dynamic>> fields}) async {
    configReads++;
    if (unreadable.contains(panelKey)) throw StateError('unreadable');
    return {...?config[panelKey]};
  }

  @override
  bool canReadRadio(String? hookKey) => false;
}

class _FakeSwitches extends ChangeNotifier implements ListenerSwitches {
  final on = <String>{};

  @override
  Listenable get changes => this;

  @override
  bool isOn(String id) => on.contains(id);

  @override
  bool listens(String id) => isOn(id);

  @override
  Future<void> setOn(String id, bool value) async {
    value ? on.add(id) : on.remove(id);
    notifyListeners();
  }
}

Map<String, dynamic> _listener(String key, {String hookKey = 'ham2k-listen'}) => {'hookKey': hookKey, 'key': key, 'title': key, 'listener': true};

const _n1mm = 'integration:ham2k-listen:n1mm';

Future<void> _settle() => Future<void>.delayed(Duration.zero).then((_) => Future<void>.delayed(Duration.zero));

void main() {
  late _FakeExtensions extensions;
  late _FakeSwitches switches;

  Future<IntegrationService> start(List<Map<String, dynamic>> entries, {Object? failWith}) async {
    extensions = _FakeExtensions(entries)..failWith = failWith;
    final service = IntegrationService(extensions, writeLocalData: (_, _) async {}, listenerSwitches: switches);
    await service.refresh();
    await _settle();
    return service;
  }

  setUp(() => switches = _FakeSwitches());

  test('a listener switched on is told to listen with its settings; one never switched on is never called', () async {
    switches.on.add(_n1mm);
    final service = await start([_listener('n1mm'), _listener('wsjtx')]);
    expect(extensions.told.map((t) => '$t'), ['n1mm on null']);

    extensions.config[_n1mm] = {'port': 12061};
    service.configChanged(service.listeners.first);
    await _settle();
    expect(extensions.told.map((t) => '$t').last, 'n1mm on 12061', reason: 'its settings moved: it opens on the new port');
    service.dispose();
  });

  test('a listener switched off is told off, and switched back on is told on', () async {
    switches.on.add(_n1mm);
    final service = await start([_listener('n1mm')]);
    await switches.setOn(_n1mm, false);
    await _settle();
    await switches.setOn(_n1mm, true);
    await _settle();
    expect(extensions.told.map((t) => '$t'), ['n1mm on null', 'n1mm off null', 'n1mm on null']);

    switches.notifyListeners();
    await _settle();
    expect(extensions.told, hasLength(3), reason: 'every setting ticks the settings; only a listener whose state moved is called');
    service.dispose();
  });

  test('a new runtime listens to nothing, so it is told again', () async {
    switches.on.add(_n1mm);
    final service = await start([_listener('n1mm')]);
    extensions.runtimeGeneration.value++;
    await _settle();
    expect(extensions.told.map((t) => '$t'), ['n1mm on null', 'n1mm on null']);
    service.dispose();
  });

  test('a runtime restarting while a listener is told still has it told', () async {
    switches.on.add(_n1mm);
    extensions = _FakeExtensions([_listener('n1mm')])..gate = Completer<void>();
    final service = IntegrationService(extensions, writeLocalData: (_, _) async {}, listenerSwitches: switches);
    await service.refresh();
    await _settle();
    expect(extensions.told, hasLength(1));

    extensions.runtimeGeneration.value++;
    await service.refresh();
    extensions.gate!.complete();
    await _settle();
    // Recorded as told by the old runtime, the new one would never be told,
    // and would capture nothing until the operator flicked its switch.
    expect(extensions.told.map((t) => '$t'), ['n1mm on null', 'n1mm on null']);
    service.dispose();
  });

  test('an operation opening or a catalog refresh that changes no listener reads no settings', () async {
    switches.on.add(_n1mm);
    final service = await start([_listener('n1mm')]);
    final reads = extensions.configReads;
    await service.refresh();
    service.openFeed().update(
      PanelRenderContext(
        operation: Operation(uuid: 'op-1', data: const {}),
      ),
    );
    await _settle();
    expect(extensions.configReads, reads, reason: 'each read is a call into the extension runtime');
    expect(extensions.told, hasLength(1));
    service.dispose();
  });

  // Told once another is, a listener whose settings could not be read
  // would look like one already listening: the next setting to move must
  // ask it again, or it hears nothing all session with its switch on.
  test('a listener whose settings could not be read is asked again as the settings next move', () async {
    const wsjtx = 'integration:ham2k-listen:wsjtx';
    switches.on.addAll([_n1mm, wsjtx]);
    extensions = _FakeExtensions([_listener('n1mm'), _listener('wsjtx')])..unreadable.add(wsjtx);
    final service = IntegrationService(extensions, writeLocalData: (_, _) async {}, listenerSwitches: switches);
    await service.refresh();
    await _settle();
    expect(extensions.told.map((t) => '$t'), ['n1mm on null']);

    extensions.unreadable.clear();
    switches.notifyListeners();
    await _settle();
    expect(extensions.told.map((t) => '$t'), ['n1mm on null', 'wsjtx on null']);
    service.dispose();
  });

  test('a listener is never observed, even where an operation names it', () async {
    final service = await start([_listener('n1mm')]);
    final operation = Operation(
      uuid: 'op-1',
      data: const {},
      localData: const {
        IntegrationService.localDataKey: [_n1mm],
      },
    );
    expect(IntegrationService.isOnIn(service.listeners.single, operation), isFalse);
    service.openFeed().update(PanelRenderContext(operation: operation));
    await _settle();
    expect(extensions.observed, isEmpty, reason: 'a listener has no operation to be handed');
    service.dispose();
  });

  test('a status an earlier start reported is dropped as it is told again', () async {
    switches.on.add(_n1mm);
    final service = await start([_listener('n1mm')]);
    final listener = service.listeners.single;
    service.setListenerError(listener, 'port taken');
    expect(service.listenerErrors[_n1mm], 'port taken');

    await switches.setOn(_n1mm, false);
    await _settle();
    expect(service.listenerErrors[_n1mm], isNull);
    service.dispose();
  });

  test('a listen that throws is not called again until its switch or settings move', () async {
    switches.on.add(_n1mm);
    final service = await start([_listener('n1mm')], failWith: StateError('boom'));
    switches.notifyListeners();
    extensions.entries = [_listener('n1mm')];
    await service.refresh();
    await _settle();
    expect(extensions.told, hasLength(1), reason: 'a hook that throws on every call throws on a retry too');
    expect(service.listenerErrors[_n1mm], contains('boom'), reason: 'its row must not look healthy while it listens to nothing');
    await switches.setOn(_n1mm, false);
    await _settle();
    expect(extensions.told.map((t) => '$t').last, 'n1mm off null');
    service.dispose();
  });

  group('host.captures', () {
    ExtensionInfo info(String key, {bool capture = true}) => ExtensionInfo(key: key, file: '$key.js', core: false, name: key, requiresCapture: capture);

    late List<String> captured;
    late List<String> statuses;
    late CaptureHostCalls calls;
    late _Sink sink;

    setUp(() {
      captured = [];
      statuses = [];
      sink = _Sink(captured, statuses);
      calls = CaptureHostCalls(supported: true)
        ..sink = sink
        ..allow([info('ham2k-listen'), info('w1aw-spy', capture: false), info('k1abc-other')]);
    });

    final qso = {
      'their': {'call': 'W1AW'},
      'startAtMillis': 1000,
    };

    test('a contact from the caller\'s own listener, switched on, is captured with its sender', () async {
      await calls.handle('captureAdd', {'extensionKey': 'ham2k-listen', 'integrationKey': 'n1mm', 'qso': qso, 'sender': '10.0.0.5'});
      expect(captured, ['integration:ham2k-listen:n1mm W1AW 10.0.0.5']);
    });

    test('without requiresCapture, through another bundle\'s listener, or switched off, it is refused', () async {
      Future<void> add(String extensionKey, String key) => calls.handle('captureAdd', {'extensionKey': extensionKey, 'integrationKey': key, 'qso': qso});
      await expectLater(add('w1aw-spy', 'n1mm'), throwsA(isA<ExtensionHostException>()));
      await expectLater(add('k1abc-other', 'n1mm'), throwsA(isA<ExtensionHostException>()), reason: 'its contacts would be listed as another extension\'s');
      sink.on = false;
      await expectLater(add('ham2k-listen', 'n1mm'), throwsA(isA<ExtensionHostException>()));
      expect(captured, isEmpty);
    });

    test("an edit or delete reaches the caller's own listener by its key, and says whether it found the contact", () async {
      Future<dynamic> call(String method, Map<String, dynamic> extra) =>
          calls.handle(method, {'extensionKey': 'ham2k-listen', 'integrationKey': 'n1mm', ...extra});
      expect(await call('captureReplace', {'dedupeKey': 'known', 'qso': qso}), isTrue);
      expect(await call('captureDelete', {'dedupeKey': 'gone'}), isFalse);
      await expectLater(call('captureDelete', {}), throwsA(isA<ExtensionHostException>()), reason: 'a delete with no key would name no contact');
      await expectLater(
        call('captureReplace', {
          'dedupeKey': 'known',
          'qso': {
            'their': {'call': 'W1AW'},
          },
        }),
        throwsA(isA<ExtensionHostException>()),
        reason: 'an edit is held to what a capture is: a contact with no start time cannot be logged',
      );
      await expectLater(
        calls.handle('captureDelete', {'extensionKey': 'k1abc-other', 'integrationKey': 'n1mm', 'dedupeKey': 'known'}),
        throwsA(isA<ExtensionHostException>()),
        reason: "another bundle's listener's contacts are not its to delete",
      );
      expect(captured, ['replace known W1AW', 'delete gone']);
    });

    test('an edit carries the protocols its bundle may listen to, and only those', () async {
      calls.allow([
        ExtensionInfo(
          key: 'ham2k-listen',
          file: 'ham2k-listen.js',
          core: false,
          name: 'ham2k-listen',
          requiresCapture: true,
          protocols: const {
            'n1mm': ['listen'],
            'pstrotator': ['transmit'],
          },
        ),
      ]);
      await calls.handle('captureReplace', {'extensionKey': 'ham2k-listen', 'integrationKey': 'n1mm', 'dedupeKey': 'known', 'qso': qso});
      await calls.handle('captureDelete', {'extensionKey': 'ham2k-listen', 'integrationKey': 'n1mm', 'dedupeKey': 'known'});
      // Following a protocol it may only send would let it edit contacts it
      // could never have heard.
      expect(captured, ['replace known W1AW following n1mm', 'delete known following n1mm']);
    });

    test('an edit carries the sender the kernel stamped, never one the caller names', () async {
      Future<dynamic> call(String method, Map<String, dynamic> extra) =>
          calls.handle(method, {'extensionKey': 'ham2k-listen', 'integrationKey': 'n1mm', 'dedupeKey': 'known', ...extra});
      await call('captureReplace', {'qso': qso, 'heardFrom': '10.0.0.5'});
      await call('captureDelete', {'heardFrom': '10.0.0.5'});
      await call('captureDelete', {'sender': '10.0.0.5'});
      expect(captured, ['replace known W1AW from 10.0.0.5', 'delete known from 10.0.0.5', 'delete known']);
    });

    // A status without `error` says nothing: taken as null, it would clear
    // the error the row shows.
    test('a status clears an error only when it names one', () async {
      await calls.handle('captureStatus', {'extensionKey': 'ham2k-listen', 'integrationKey': 'n1mm'});
      await calls.handle('captureStatus', {'extensionKey': 'ham2k-listen', 'integrationKey': 'n1mm', 'error': 'port taken'});
      await calls.handle('captureStatus', {'extensionKey': 'ham2k-listen', 'integrationKey': 'n1mm', 'error': null});
      expect(statuses, ['port taken', 'null']);
    });

    test('the web build has no listening', () async {
      final web = CaptureHostCalls(supported: false)
        ..sink = sink
        ..allow([info('ham2k-listen')]);
      await expectLater(
        web.handle('captureAdd', {'extensionKey': 'ham2k-listen', 'integrationKey': 'n1mm', 'qso': qso}),
        throwsA(isA<ExtensionHostException>()),
      );
    });
  });
}

class _Sink implements CaptureSink {
  final List<String> captured;
  final List<String> statuses;
  bool on = true;
  _Sink(this.captured, this.statuses);

  @override
  Iterable<WatcherDefinition> get listeners => [
    const WatcherDefinition(kind: 'integration', hookKey: 'ham2k-listen', key: 'n1mm', title: 'N1MM', listener: true),
  ];

  @override
  bool listens(WatcherDefinition listener) => on;

  @override
  Future<String?> capture(WatcherDefinition listener, Map<String, dynamic> qso, {String? dedupeKey, String? sender}) async {
    captured.add('${listener.id} ${(qso['their'] as Map)['call']} $sender');
    return null;
  }

  @override
  Future<bool> replace(WatcherDefinition listener, String dedupeKey, Map<String, dynamic> qso, {Set<String> following = const {}, String? sender}) async {
    captured.add('replace $dedupeKey ${(qso['their'] as Map)['call']}${_with(following, sender)}');
    return dedupeKey == 'known';
  }

  @override
  Future<bool> delete(WatcherDefinition listener, String dedupeKey, {Set<String> following = const {}, String? sender}) async {
    captured.add('delete $dedupeKey${_with(following, sender)}');
    return dedupeKey == 'known';
  }

  static String _with(Set<String> following, String? sender) =>
      [if (following.isNotEmpty) ' following ${following.join(',')}', if (sender != null) ' from $sender'].join();

  @override
  void status(WatcherDefinition listener, {String? error}) => statuses.add('$error');
}
