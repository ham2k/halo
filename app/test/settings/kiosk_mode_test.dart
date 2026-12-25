// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Kiosk mode as this device keeps it (docs/design/kiosk.md). The traps: a
// kiosk, or a visitor's settings, still there after the app was closed; a PIN
// that can be read in the preferences, or guessed at any speed; a visitor's
// changes left behind in the owner's settings, or the owner's own wound back
// with them; a wait after wrong PINs that moving the clock ends; a hold on the
// screen that outlives the kiosk, or that never took with nobody told; and a
// right PIN that something else failing turns into a wrong one.

import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/config/experiments.dart' show kSettingsExperiment;
import 'package:ham2k_logger/services/extensions/retired_listeners.dart' show listenerIdOf;
import 'package:ham2k_logger/services/halo_services.dart';
import 'package:ham2k_logger/services/kiosk/kiosk_mode.dart';
import 'package:ham2k_logger/services/kiosk/kiosk_settings_snapshot.dart';
import 'package:ham2k_logger/services/kiosk/stored_kiosk.dart';
import 'package:ham2k_logger/services/manual_time_settings.dart' show manualTimeKey;
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

import '../support/halo_test_support.dart';

/// A stopwatch that reads what the test says has passed.
class _Passed extends Fake implements Stopwatch {
  _Passed(this.elapsed);

  @override
  Duration elapsed;

  @override
  void reset() => elapsed = Duration.zero;
}

/// The stored preferences, with some keys the device will not write.
class _Disk extends SharedPreferencesStorePlatform {
  _Disk.refusing(this.refuses, this.fails) : inner = SharedPreferencesStorePlatform.instance {
    SharedPreferencesStorePlatform.instance = this;
    addTearDown(restore);
  }

  final SharedPreferencesStorePlatform inner;
  final bool Function(String key) refuses;
  final Future<bool> Function() fails;

  void restore() => SharedPreferencesStorePlatform.instance = inner;

  @override
  Future<bool> clear() => inner.clear();

  /// A list as a device hands it back, of anything.
  @override
  Future<Map<String, Object>> getAll() async => {
    for (final MapEntry(:key, :value) in (await inner.getAll()).entries) key: value is List ? List<Object?>.of(value) : value,
  };
  @override
  Future<bool> remove(String key) => refuses(key) ? fails() : inner.remove(key);
  @override
  Future<bool> setValue(String valueType, String key, Object value) => refuses(key) ? fails() : inner.setValue(valueType, key, value);
}

class _LocalDataAfter extends OperationsRepository {
  _LocalDataAfter(super.db, this.before);

  final Future<void> Function() before;

  @override
  Future<void> updateLocalData(String uuid, Map<String, dynamic> patch) async {
    await before();
    await super.updateLocalData(uuid, patch);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HaLoServices services;
  late SettingsService settings;
  late Operation operation;
  KioskMode kiosk() => services.kiosk;

  setUp(() async {
    final harness = await makeHaLoServices();
    services = harness.services;
    settings = harness.settings;
    await settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    operation = await services.operations.create(stationCall: 'N0DEV');
  });

  Future<void> start({bool canLog = true}) => kiosk().start(pin: '2468', operationUuid: operation.uuid, canLog: canLog);

  /// Another kiosk over the same preferences, for what the services' own
  /// cannot be given.
  KioskMode another({OperationsRepository? operations, Future<void> Function(bool keep)? keepOnScreen, Future<void> Function()? restored}) {
    final again = KioskMode(
      settings: settings,
      operations: operations ?? services.operations,
      statusBar: services.statusBar,
      keepOnScreen: keepOnScreen,
      onSettingsRestored: restored,
    );
    addTearDown(again.dispose);
    return again;
  }

  /// The app closed as it stands, with no goodbye, and opened again as far as
  /// its settings: what the rest of a launch reads.
  Future<SettingsService> reopened() async {
    await settings.prefs.reload();
    return settings = await SettingsService.load();
  }

  /// And with its services up.
  Future<KioskMode> relaunched({OperationsRepository? operations, Future<void> Function(bool keep)? keepOnScreen}) async {
    await reopened();
    final again = another(operations: operations, keepOnScreen: keepOnScreen);
    await again.closedEnded;
    return again;
  }

  bool told(String text) => services.statusBar.activeNotices.any((notice) => notice.text == text);

  /// As if [time] had passed since the last wrong PIN.
  void pass(Duration time) => kiosk().sinceTry = _Passed(time);

  test('closing the app ends the kiosk: the next launch is open, with nothing left of it', () async {
    await services.operations.setOperatorCall(operation.uuid, 'KI2D');
    await kiosk().start(pin: '2468', operationUuid: operation.uuid, canLog: false, keepOnScreen: true);
    await services.operations.setOperatorCall(operation.uuid, 'W1AW');
    final asked = <bool>[];
    final again = await relaunched(keepOnScreen: (keep) async => asked.add(keep));
    expect(again.active, isFalse);
    expect(inKioskMode, isFalse);
    expect(asked, isEmpty, reason: 'the owner\'s app is held on screen');
    expect(operatorCallFor((await services.operations.get(operation.uuid))!), 'KI2D');
    expect(settings.prefs.getKeys().where((key) => key.toLowerCase().contains('kiosk')), isEmpty);
    expect(told(t.kiosk.notRestored), isFalse);
  });

  // Put back any later, the first frame draws the visitor's theme and layout,
  // and a boot step that rewrites a setting is undone.
  for (final layered in [false, true]) {
    test('the settings a launch loads are already the owner\'s${layered ? ', in the layered store too' : ''}', () async {
      await settings.setExperimentEnabled(kSettingsExperiment, layered);
      await settings.setLayoutData('op', {'whose': 'mine'});
      await settings.updateSettingsGroup('theme', {'mode': 'dark'});
      await start();
      await settings.setLayoutData('op', {'whose': 'theirs'});
      await settings.updateSettingsGroup('theme', {'mode': 'light'});
      await settings.prefs.setString('settingsPanel.clock', '{"zone":"UTC"}');
      final loaded = await reopened();
      expect(loaded.layoutData('op'), {'whose': 'mine'});
      expect(loaded.settingsGroup('theme')['mode'], 'dark');
      expect(loaded.prefs.containsKey('settingsPanel.clock'), isFalse);
    });
  }

  test('what the owner changes after a kiosk, left or closed, is theirs at the next launch', () async {
    await settings.prefs.setString('layout', 'before');
    await start();
    await kiosk().unlock('2468');
    await settings.prefs.setString('layout', 'after the PIN');
    await relaunched();
    expect(settings.prefs.getString('layout'), 'after the PIN');

    await kiosk().start(pin: '2468', operationUuid: operation.uuid, canLog: true);
    // The first launch ends before it opens the log.
    await reopened();
    await settings.prefs.setString('layout', 'after closing');
    await relaunched();
    expect(settings.prefs.getString('layout'), 'after closing');
    expect(told(t.kiosk.notRestored), isFalse);
  });

  // Read as an empty copy, it would take every setting of the owner's away.
  test('a stored kiosk that cannot be read leaves the settings as they are, and says so once', () async {
    await settings.prefs.setString('layout', 'mine');
    for (final stored in ['{"operation":"${operation.uuid}"}', '{"operation":7,"settings":[]}', 'nonsense']) {
      await settings.prefs.setString(StoredKiosk.prefsKey, stored);
      final again = await relaunched();
      expect(again.active, isFalse, reason: stored);
      expect(settings.prefs.getString('layout'), 'mine', reason: stored);
      expect(told(t.kiosk.notRestored), isTrue, reason: stored);
      services.statusBar.dismissNotice('kiosk:restore');
      await relaunched();
      expect(told(t.kiosk.notRestored), isFalse, reason: '$stored, told again');
    }
  });

  test('a device that keeps none of it still starts, and says the settings are not back', () async {
    bool ours(String key) => key.endsWith(StoredKiosk.prefsKey) || KioskSettingsSnapshot.covers(key.replaceFirst('flutter.', ''));
    await settings.prefs.setString('layout', 'mine');
    for (final fails in <Future<bool> Function()>[() async => false, () async => throw StateError('no')]) {
      await kiosk().start(pin: '2468', operationUuid: operation.uuid, canLog: true);
      await settings.prefs.setString('layout', 'theirs');
      final disk = _Disk.refusing(ours, fails);
      final again = await relaunched();
      expect(again.active, isFalse);
      expect(told(t.kiosk.notRestored), isTrue);
      disk.restore();
      services.statusBar.dismissNotice('kiosk:restore');
      await kiosk().end();
    }
  });

  // The launch still ending the last one would forget the new one's settings.
  test('a kiosk started at once after a launch keeps its own settings to go back to', () async {
    await start();
    await reopened();
    await settings.prefs.setString('layout', 'mine');
    final log = Completer<void>();
    final again = another(operations: _LocalDataAfter(services.db, () => log.future));
    final started = again.start(pin: '1357', operationUuid: operation.uuid, canLog: true);
    await pumpEventQueue();
    log.complete();
    await started;
    await again.closedEnded;
    await settings.prefs.setString('layout', 'theirs');
    await relaunched();
    expect(settings.prefs.getString('layout'), 'mine');
  });

  test('the PIN itself is nowhere in the preferences', () async {
    await start();
    for (final key in settings.prefs.getKeys()) {
      expect('${settings.prefs.get(key)}', isNot(contains('2468')), reason: key);
    }
  });

  test('a PIN too short, or of anything but digits, starts nothing', () async {
    for (final pin in ['', '123', '12a4', '١٢٣٤']) {
      await expectLater(
        kiosk().start(pin: pin, operationUuid: operation.uuid, canLog: true),
        throwsArgumentError,
        reason: pin,
      );
    }
    expect(kiosk().active, isFalse);
  });

  test('the fifth wrong PIN makes the next wait, the right one with it', () async {
    await start();
    for (var i = 0; i < 4; i++) {
      expect((await kiosk().unlock('0000')).wait, Duration.zero);
    }
    expect((await kiosk().unlock('0000')).wait, greaterThan(const Duration(seconds: 25)));
    // Looked at all the same, a guess would be answered however it was told.
    expect((await kiosk().unlock('2468')).unlocked, isFalse);

    pass(const Duration(seconds: 31));
    expect((await kiosk().unlock('0000')).wait, greaterThan(const Duration(seconds: 55)), reason: 'each one after doubles it');
    pass(const Duration(seconds: 59));
    expect((await kiosk().unlock('2468')).unlocked, isFalse);
    pass(const Duration(seconds: 61));
    expect((await kiosk().unlock('2468')).unlocked, isTrue);

    // The next kiosk owes nothing for this one's tries.
    await start();
    expect((await kiosk().unlock('0000')).wait, Duration.zero);
  });

  // Whoever is at the device may be able to reach its clock, and each skipped
  // wait is another guess at four digits.
  test('the device\'s clock moved, on or back, neither ends the wait nor stretches it', () async {
    AppClock.followZoneClock = true;
    addTearDown(() => AppClock.followZoneClock = false);
    await start();
    for (var i = 0; i < 5; i++) {
      await kiosk().unlock('0000');
    }
    for (final moved in [const Duration(days: 1), const Duration(days: -1)]) {
      await withClock(Clock.fixed(clock.now().add(moved)), () async {
        expect(kiosk().waitBeforeTry, greaterThan(const Duration(seconds: 25)), reason: '$moved');
        expect(kiosk().waitBeforeTry, lessThanOrEqualTo(KioskMode.waitAfterFailures(5)), reason: '$moved');
        expect((await kiosk().unlock('2468')).unlocked, isFalse, reason: '$moved');
      });
    }
  });

  test('leaving puts the settings back: what was changed, what was added, and what was taken away', () async {
    await settings.prefs.setString('settings.theme', '{"mode":"dark"}');
    await settings.prefs.setString('layout', '{"mine":true}');
    await start();
    await settings.prefs.setString('settings.theme', '{"mode":"light"}');
    await settings.prefs.remove('layout');
    await settings.prefs.setString('settingsPanel.clock', '{"zone":"UTC"}');
    await kiosk().unlock('2468');
    expect(settings.prefs.getString('settings.theme'), '{"mode":"dark"}');
    expect(settings.prefs.getString('layout'), '{"mine":true}');
    expect(settings.prefs.containsKey('settingsPanel.clock'), isFalse);
  });

  // Layered or not, a store keeps what it read, and that copy is what the
  // next build draws: asked of the service, not the preferences.
  for (final layered in [false, true]) {
    test('a reset reaches settings already read${layered ? ', in the layered store too' : ''}', () async {
      await settings.setExperimentEnabled(kSettingsExperiment, layered);
      await settings.setLayoutData('op', {'whose': 'mine'});
      await settings.updateSettingsGroup('theme', {'mode': 'dark'});
      await start();
      await settings.setLayoutData('op', {'whose': 'theirs'});
      await settings.updateSettingsGroup('theme', {'mode': 'light'});
      await kiosk().resetSettings();
      expect(settings.layoutData('op'), {'whose': 'mine'});
      expect(settings.settingsGroup('theme')['mode'], 'dark');
    });
  }

  test('what the device itself moves meanwhile is never wound back', () async {
    await settings.prefs.setString('somethingSyncKeeps', 'before');
    await start();
    await settings.prefs.setString('somethingSyncKeeps', 'after');
    await kiosk().unlock('2468');
    expect(settings.prefs.getString('somethingSyncKeeps'), 'after');
  });

  // What Enter keys follows a copy of these made once: left as the visitor
  // had it, Enter in the owner's log goes on keying their transmitter.
  test('Enter Sends Messages and Run or S&P go back where they are used, not only where they are stored', () async {
    expect(services.cat.enterSends.value, (on: false, running: false));
    await start();
    services.cat.setEnterSends(on: true, running: true);
    services.cat.runningB.value = true;
    await pumpEventQueue();
    await kiosk().resetSettings();
    expect(services.cat.enterSends.value, (on: false, running: false));
    expect(services.cat.runningB.value, isFalse);
  });

  test("a decoder's sensitivity goes back where it is used, not only where it is stored", () async {
    services.modems.setMinSnr('cw', 12);
    await pumpEventQueue();
    await start();
    services.modems.setMinSnr('cw', 40);
    await pumpEventQueue();
    await kiosk().resetSettings();
    expect(services.modems.minSnr('cw'), 12);
  });

  // The device hands a list back as one of anything. Skipped on the way back,
  // it would stay the visitor's with nobody told.
  test('a setting that is a list goes back too', () async {
    await settings.prefs.setStringList('settings.order', ['a', 'b']);
    // Read from the device, as at a launch, not from what was just written.
    final disk = _Disk.refusing((_) => false, () async => false);
    await settings.prefs.reload();
    disk.restore();
    expect(settings.prefs.get('settings.order'), isNot(isA<List<String>>()), reason: 'the case under test');
    await start();
    await settings.prefs.setStringList('settings.order', ['b']);
    await kiosk().resetSettings();
    expect(settings.prefs.getStringList('settings.order'), ['a', 'b']);
    expect(told(t.kiosk.notRestored), isFalse);

    await settings.prefs.setStringList('settings.order', ['b']);
    await reopened();
    expect(settings.prefs.getStringList('settings.order'), ['a', 'b']);
  });

  test('a setting of a type the device does not store is told, not passed over', () async {
    await expectLater(
      const KioskSettingsSnapshot({
        'layout': {'a': 1},
      }).restore(settings.prefs),
      throwsStateError,
    );
  });

  // Left as the visitor set it, the owner's next contacts are logged at a time
  // that is not now.
  group('a time set by hand', () {
    Future<Object?> time() async => (await services.operations.get(operation.uuid))!.localData[manualTimeKey];
    Future<void> set(int? millis) => services.operations.updateLocalData(operation.uuid, {manualTimeKey: millis});

    for (final (name, own) in [('none', null), ('their own', 1700000000000)]) {
      test('gives way to the owner\'s, $name, at a reset, on leaving, and after the app was closed', () async {
        await set(own);
        await start();
        await set(1600000000000);
        await services.operations.setOperatorCall(operation.uuid, 'W1AW');
        await kiosk().resetSettings();
        expect(await time(), own, reason: 'reset');
        expect(operatorCallFor((await services.operations.get(operation.uuid))!), 'W1AW');

        await set(1600000000000);
        await kiosk().unlock('2468');
        expect(await time(), own, reason: 'left');

        await start();
        await set(1600000000000);
        await relaunched();
        expect(await time(), own, reason: 'closed');
      });
    }

    // The logging fields read it once, as they are built: put back any later,
    // they go on with the visitor's.
    test('is back before the view is built again', () async {
      await start();
      await set(1600000000000);
      final epoch = kiosk().epoch;
      Future<Object?>? read;
      kiosk().addListener(() {
        if (kiosk().epoch != epoch) read ??= time();
      });
      await kiosk().resetSettings();
      expect(read, isNotNull);
      expect(await read, isNull);
    });
  });

  group('a sender whose contacts are added as they arrive', () {
    final listener = listenerIdOf('wsjtx');
    const sender = '192.168.1.20';
    const hour = 3600 * 1000;
    String? addingTo() => services.inboundQsos.addingTo(listener, sender);
    Future<void> switchedOn({required int hoursAgo}) =>
        settings.setInboundAdding(listener, sender, (operation: operation.uuid, lastMillis: realNowMillis() - hoursAgo * hour));

    // The copy's time is the kiosk's start: with it, a busy day's contacts
    // would stop at the first reset six hours in.
    test('goes on being added after a reset, however long ago the kiosk started', () async {
      await switchedOn(hoursAgo: 7);
      await start();
      await switchedOn(hoursAgo: 0);
      await kiosk().resetSettings();
      expect(addingTo(), operation.uuid);
    });

    test('is added again after a reset, a visitor having stopped it', () async {
      await switchedOn(hoursAgo: 1);
      await start();
      await services.inboundQsos.stopAdding(listener, sender);
      expect(addingTo(), isNull);
      await kiosk().resetSettings();
      expect(addingTo(), operation.uuid);
    });

    // As idle as it was when the kiosk started, whatever the hour: its
    // contacts may have come all day until it was stopped, but one the owner
    // had let lapse was not on.
    test('is added again after a reset, stopped late in a long day, unless it was off to begin with', () async {
      AppClock.followZoneClock = true;
      addTearDown(() => AppClock.followZoneClock = false);
      for (final (idleHours, again) in [(1, true), (7, false)]) {
        await switchedOn(hoursAgo: idleHours);
        await start();
        await withClock(Clock.fixed(clock.now().add(const Duration(hours: 8))), () async {
          await services.inboundQsos.stopAdding(listener, sender);
          await kiosk().resetSettings();
          expect(addingTo(), again ? operation.uuid : isNull, reason: 'idle for $idleHours h as it started');
        });
        await kiosk().end();
      }
    });

    test('goes on being added after the app was closed, however long ago the kiosk started', () async {
      await switchedOn(hoursAgo: 7);
      await start();
      await switchedOn(hoursAgo: 0);
      final last = settings.inboundAdding.single.lastMillis;
      expect((await reopened()).inboundAdding.single.lastMillis, last);
    });

    test('is not once the owner is back, a visitor having started it', () async {
      await start();
      await switchedOn(hoursAgo: 0);
      await kiosk().unlock('2468');
      expect(addingTo(), isNull);
    });
  });

  test('a reset puts the settings back and stays locked, whoever is at the key still named', () async {
    await settings.prefs.setString('layout', 'mine');
    await start();
    await settings.prefs.setString('layout', 'theirs');
    await services.operations.setOperatorCall(operation.uuid, 'W1AW');
    final epoch = kiosk().epoch;
    await kiosk().resetSettings();
    expect(kiosk().active, isTrue);
    expect(settings.prefs.getString('layout'), 'mine');
    expect(kiosk().epoch, isNot(epoch), reason: 'the view is not built again over the layout put back');
    expect(operatorCallFor((await services.operations.get(operation.uuid))!), 'W1AW');
  });

  test('the app is held on screen for as long as the kiosk lasts, a reset and a wrong PIN included', () async {
    final asked = <bool>[];
    final held = another(keepOnScreen: (keep) async => asked.add(keep));
    expect(asked, isEmpty);
    await held.start(pin: '2468', operationUuid: operation.uuid, canLog: true, keepOnScreen: true);
    await held.resetSettings();
    await held.unlock('0000');
    expect(held.keptOnScreen, isTrue);
    expect(asked, [true]);
    await held.unlock('2468');
    expect(held.keptOnScreen, isFalse);
    expect(asked, [true, false]);
  });

  test('a hold the platform refuses is told to the owner, and the kiosk starts', () async {
    final launched = another(keepOnScreen: (keep) async => throw PlatformException(code: 'refused'));
    await launched.start(pin: '2468', operationUuid: operation.uuid, canLog: true, keepOnScreen: true);
    await pumpEventQueue();
    expect(launched.active, isTrue);
    expect(told(t.kiosk.notKeptOnScreen), isTrue);
    await launched.end();
    expect(told(t.kiosk.notKeptOnScreen), isFalse, reason: 'there is nothing left to leave');
  });

  // Left to fail the try, the owner's own PIN leaves them locked out, with no other way in.
  test('the right PIN unlocks though the settings will not go back, and says so', () async {
    final asked = <bool>[];
    final launched = another(keepOnScreen: (keep) async => asked.add(keep), restored: () async => throw StateError('no'));
    await launched.start(pin: '2468', operationUuid: operation.uuid, canLog: true, keepOnScreen: true);
    expect((await launched.unlock('2468')).unlocked, isTrue);
    expect(launched.active, isFalse);
    expect(asked, [true, false]);
    expect(told(t.kiosk.notRestored), isTrue);
  });

  // Linux, Windows and Android answer false for a write that failed, and throw nothing.
  test('a setting the device does not keep holds up none of the others, nor what is read again, and is told', () async {
    await settings.prefs.setString('layout', 'mine');
    await settings.prefs.setString('spottingFilters', '{}');
    var read = 0;
    final launched = another(restored: () async => read++);
    await launched.start(pin: '2468', operationUuid: operation.uuid, canLog: true);
    await settings.prefs.setString('layout', 'theirs');
    await settings.prefs.setString('spottingFilters', '{"bandFilter":"any"}');
    for (final fails in <Future<bool> Function()>[() async => false, () async => throw StateError('no')]) {
      final disk = _Disk.refusing((key) => key == 'flutter.layout', fails);
      await launched.resetSettings();
      disk.restore();
      expect((await disk.inner.getAll())['flutter.spottingFilters'], '{}');
      expect(told(t.kiosk.notRestored), isTrue);
      services.statusBar.dismissNotice('kiosk:restore');
      await settings.prefs.setString('layout', 'theirs');
      await settings.prefs.setString('spottingFilters', '{"bandFilter":"any"}');
    }
    expect(read, 2);
  });

  test('the right PIN unlocks though the device cannot forget the kiosk', () async {
    await start();
    final disk = _Disk.refusing((key) => key == 'flutter.${StoredKiosk.prefsKey}', () async => false);
    expect((await kiosk().unlock('2468')).unlocked, isTrue);
    disk.restore();
    expect(kiosk().active, isFalse);
  });

  test('an operator call that will not go back keeps nobody in, and is told', () async {
    final launched = another(operations: _LocalDataAfter(services.db, () async => throw StateError('no')));
    await launched.start(pin: '2468', operationUuid: operation.uuid, canLog: true);
    expect((await launched.unlock('2468')).unlocked, isTrue);
    expect(launched.active, isFalse);
    expect(told(t.kiosk.notRestored), isTrue);

    services.statusBar.dismissNotice('kiosk:restore');
    await start();
    await relaunched(operations: _LocalDataAfter(services.db, () async => throw StateError('no')));
    expect(told(t.kiosk.notRestored), isTrue);
  });

  // Buttons are not stored: judged by them, an offer from an earlier launch is a visitor's to
  // read, and to dismiss, in the next kiosk.
  test('a notice held for the owner is still held after a restart', () async {
    services.statusBar
      ..showNotice(
        key: 'offer',
        text: 'Sync needs you',
        actions: [StatusBarAction(label: 'Open Settings', onTap: () {})],
      )
      ..showNotice(key: 'plain', text: 'By the way')
      ..showNotice(
        key: 'failed',
        text: 'It failed',
        inKiosk: true,
        actions: [StatusBarAction(label: 'Copy details', onTap: () {})],
      );
    await pumpEventQueue();
    final restarted = StatusBarService(settings.prefs);
    addTearDown(restarted.dispose);
    expect({for (final notice in restarted.activeNotices) notice.key: notice.inKiosk}, {'offer': false, 'plain': true, 'failed': true});
  });

  test('a reset that fails part of the way still builds the view again, and says so', () async {
    final launched = another(restored: () async => throw StateError('no'));
    await launched.start(pin: '2468', operationUuid: operation.uuid, canLog: true);
    final epoch = launched.epoch;
    await launched.resetSettings();
    expect(launched.active, isTrue);
    expect(launched.epoch, isNot(epoch));
    expect(told(t.kiosk.notRestored), isTrue);
  });

  test('a kiosk started without the hold never touches the screen', () async {
    final asked = <bool>[];
    final loose = another(keepOnScreen: (keep) async => asked.add(keep));
    await loose.start(pin: '2468', operationUuid: operation.uuid, canLog: true);
    await loose.unlock('2468');
    expect(asked, isEmpty);
  });

  test('a visitor\'s operator call is kept off the record, and goes when they do', () async {
    await services.operations.setOperatorCall(operation.uuid, 'KI2D');
    await start();
    await services.operations.setOperatorCall(operation.uuid, 'W1AW');
    final during = (await services.operations.get(operation.uuid))!;
    expect(operatorCallFor(during), 'W1AW');
    expect(during.data.toString(), isNot(contains('W1AW')));
    await kiosk().unlock('2468');
    expect(operatorCallFor((await services.operations.get(operation.uuid))!), 'KI2D');
  });
}
