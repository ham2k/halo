// Copyright ©️ 2026 Robert Jackson <me@rwjblue.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/driver.dart';
import 'package:ham2k_logger/services/cat/drivers/cw_send_queue.dart';
import 'package:ham2k_logger/services/cat/drivers/k4_remote_codec.dart';
import 'package:ham2k_logger/services/cat/drivers/k4_shared_session.dart';
import 'package:ham2k_logger/services/cat/drivers/kenwood_driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';
import 'package:ham2k_logger/services/cat/equipment_registry.dart';

import '../support/fake_clock.dart';

class _Sink implements EquipmentSink, TunerSink, TuneCarrierSink {
  final commands = <String>[];
  final tuner = <TunerStatus?>[];
  final tuneCarrier = <bool>[];
  final diagnostics = <String?>[];
  final transmitting = <bool>[];

  @override
  void send(List<int> bytes) {
    commands.addAll(ascii.decode(bytes).split(';').where((command) => command.isNotEmpty));
  }

  @override
  void reportTuner(TunerStatus? status) => tuner.add(status);
  @override
  void reportTuneCarrier(bool on) => tuneCarrier.add(on);
  @override
  void report(VfoReading reading) {}
  @override
  void reportPower(num watts) {}
  @override
  void reportTransmitting(bool on) => transmitting.add(on);
  @override
  void reportMeter(RadioMeter meter, num value) {}
  @override
  void reportKeyerSpeed(int wpm) {}
  @override
  void reportCwProgress(CwSendProgress? progress) {}
  @override
  void reportVoiceActivity(VoiceActivity? activity) {}
  @override
  void reportVoiceMemories(List<VoiceMemory> memories) {}
  @override
  void reportChannels(List<EquipmentChannel> channels) {}
  @override
  void reportSwitchState(List<SwitchAntenna> antennas, List<SwitchPort> ports) {}
  @override
  void reportProblem(String? message) {}
  @override
  void reportDiagnostic(String? note) => diagnostics.add(note);
  @override
  void reportAlive() {}
}

Uint8List _wire(String text) => Uint8List.fromList(ascii.encode(text));

// K31 IF layout, with the transmit flag immediately before the mode.
String _info({bool tx = false, String frequency = '00014074000'}) => 'IF$frequency     +000000 00${tx ? 1 : 0}2000001 ;';

KenwoodSession _local(String variant, _Sink sink) {
  final type = EquipmentRegistry().typeFor(variant)!;
  return type.driver.createSession(sink, type.driverConfig({...type.defaultConfig, 'host': '192.0.2.4'})) as KenwoodSession;
}

void main() {
  setUp(followFakeClock);

  for (final variant in ['k4-serial', 'k4-tcp']) {
    test('$variant verifies the KAT4 and receive state before transmitting', () {
      fakeAsync((_) {
        final sink = _Sink();
        final session = _local(variant, sink)..startUpdates();
        expect(sink.commands, containsAllInOrder(['AT', 'TU']));
        sink.commands.clear();
        session.handleData(_wire('AT0;TU0;'));
        session.setTuner(inline: true);
        session.startTune();
        expect(session.canStartTune, isFalse);
        expect(sink.commands, isEmpty);

        session.handleData(_wire('AT1;'));
        expect(sink.tuner, [TunerStatus.bypassed]);
        session.setTuner(inline: true);
        expect(sink.commands, ['AT2', 'AT'], reason: 'switching in the tuner does not key the radio');
        sink.commands.clear();
        session.handleData(_wire('AT2;'));
        session.startTune();
        expect(sink.commands, isEmpty, reason: 'receive has not been confirmed');

        session.handleData(_wire(_info(tx: true)));
        sink.commands.clear();
        session.startTune();
        expect(sink.commands, isEmpty, reason: 'do not start over another transmission');

        session.handleData(_wire(_info()));
        sink.commands.clear();
        session.startTune();
        session.startTune();
        expect(sink.commands, ['TU3', 'TU'], reason: 'a second press must not trigger an extended search');
        session.handleData(_wire('TU3;'));
        expect(sink.tuner.last, TunerStatus.tuning);
        expect(sink.tuneCarrier, isEmpty);
        session.stopTune();
        expect(sink.commands, ['TU3', 'TU', 'TU0', 'TU']);
        session.handleData(_wire('TU0;'));
        expect(sink.tuner.last, TunerStatus.inline);
        session.teardown();
        expect(sink.commands.where((c) => c == 'TU0'), hasLength(1));
      });
    });
  }

  test('band and antenna changes preserve the last reported ATU mode', () {
    fakeAsync((_) {
      final sink = _Sink();
      final session = _local('k4-serial', sink)..startUpdates();
      session.handleData(_wire('${_info()}AT2;TU0;AN1;'));
      sink.commands.clear();
      session.handleData(_wire('AN2;AN2;'));
      expect(session.canStartTune, isTrue);
      session.handleData(_wire(_info(frequency: '00007045000')));
      session.setFrequency(14045);
      expect(sink.commands, isNot(contains('AT')));
      expect(session.canStartTune, isTrue);
      expect(sink.tuner, [TunerStatus.inline]);
      session.handleData(_wire('AT1;'));
      expect(sink.tuner.last, TunerStatus.bypassed);
      expect(session.canStartTune, isTrue, reason: 'a tune from Bypass puts the KAT4 in AUTO first');
      session.teardown();
    });
  });

  test('a missing tune report does not release the app’s stop on disconnect', () {
    fakeAsync((async) {
      final sink = _Sink();
      final session = _local('k4-serial', sink)..startUpdates();
      session.handleData(_wire('${_info()}AT2;TU0;'));
      sink.commands.clear();
      session.startTune();
      async.elapse(const Duration(seconds: 3));
      expect(sink.commands.where((c) => c.startsWith('TU')), ['TU3', 'TU', 'TU']);
      session.teardown();
      expect(sink.commands.where((c) => c.startsWith('TU')), ['TU3', 'TU', 'TU', 'TU0']);
      expect(async.pendingTimers, isEmpty);
    });
  });

  test('an idle reply to a read before the tune leaves Stop able to abort it', () {
    fakeAsync((async) {
      final sink = _Sink();
      final session = _local('k4-serial', sink)..startUpdates();
      session.handleData(_wire('${_info()}AT2;TU0;'));
      sink.commands.clear();
      async.elapse(const Duration(seconds: 15));
      expect(sink.commands, contains('TU'), reason: 'a status read must be in flight before starting the tune');
      sink.commands.clear();
      session.startTune();
      async.elapse(const Duration(seconds: 3));
      expect(sink.commands.where((command) => command.startsWith('TU')), ['TU3', 'TU', 'TU']);
      // The old idle reply arrives after the confirmation reads are already in flight.
      session.handleData(_wire('TU0;TU3;'));
      expect(sink.tuner.last, TunerStatus.tuning);
      session.stopTune();
      expect(sink.commands.where((command) => command.startsWith('TU')), [
        'TU3',
        'TU',
        'TU',
        'TU0',
        'TU',
      ], reason: 'the delayed idle answer must not release the tune owner');
      session.handleData(_wire('TU0;'));
      expect(sink.tuner.last, TunerStatus.inline);
      session.teardown();
      expect(sink.commands.where((command) => command == 'TU0'), hasLength(1));
      expect(async.pendingTimers, isEmpty);
    });
  });

  test('the secure link keeps checking a tune until a missed completion is recovered', () {
    fakeAsync((async) {
      final link = _Sink(), sink = _Sink();
      final owner = K4SharedSession(send: link.send, pan: const Stream<K4RemotePanPacket>.empty(), config: {});
      final session = owner.attach(sink, receiver: 'main') as AntennaTunerSession;
      session.startUpdates();
      owner.handleData(_wire('RX;AT2;TU0;'));
      link.commands.clear();
      session.startTune();
      expect(link.commands, ['TU3', 'TU', 'TQ'], reason: 'AI4 reports neither this client’s tune nor its keying');
      owner.handleData(_wire('TU3;TQ1;'));
      expect(sink.tuner.last, TunerStatus.tuning);
      expect(sink.transmitting.last, isTrue, reason: 'unread, the tune’s power and SWR are dropped as received');
      async.elapse(const Duration(seconds: 3));
      expect(link.commands, ['TU3', 'TU', 'TQ', 'TU', 'TQ']);
      owner.handleData(_wire('TU3;TQ1;'));
      async.elapse(const Duration(seconds: 3));
      expect(link.commands, hasLength(7), reason: 'a tune still running at a read needs another completion check');
      owner.handleData(_wire('TU0;TQ0;'));
      expect(sink.tuner.last, TunerStatus.inline);
      expect(sink.transmitting.last, isFalse);
      session.stopTune();
      async.elapse(const Duration(minutes: 1));
      expect(link.commands, hasLength(7), reason: 'completion releases the owner and stops status reads');
      expect(sink.diagnostics, isEmpty);
      owner.teardown();
      expect(link.commands.where((command) => command == 'TU0'), isEmpty);
      expect(async.pendingTimers, isEmpty);
    });
  });

  test('secure receivers share tuner state while only the initiator can stop an app tune', () {
    fakeAsync((async) {
      final link = _Sink(), mainSink = _Sink(), subSink = _Sink();
      final owner = K4SharedSession(send: link.send, pan: const Stream<K4RemotePanPacket>.empty(), config: {});
      final main = owner.attach(mainSink, receiver: 'main') as AntennaTunerSession;
      final sub = owner.attach(subSink, receiver: 'sub') as AntennaTunerSession;
      main.startUpdates();
      owner.handleData(_wire('RX;AT2;TU0;'));
      sub.startUpdates();
      expect(link.commands.where((c) => c == 'AT'), hasLength(1));
      expect(mainSink.tuner, [TunerStatus.inline]);
      expect(subSink.tuner, [TunerStatus.inline], reason: 'the second facade gets the current tuner state');
      owner.handleData(_wire('FA00014045000;FA00007045000;AN2;'));
      expect(link.commands.where((c) => c == 'AT'), hasLength(1));
      expect(main.canStartTune, isTrue);
      expect(sub.canStartTune, isTrue);
      owner.handleData(_wire('AT1;'));
      expect(mainSink.tuner.last, TunerStatus.bypassed);
      expect(subSink.tuner.last, TunerStatus.bypassed);
      owner.handleData(_wire('AT2;'));
      owner.handleData(_wire('TU2;TU0;'));
      expect(mainSink.tuneCarrier, [true, false]);
      expect(subSink.tuneCarrier, [true, false]);
      link.commands.clear();
      sub.startTune();
      main.startTune();
      owner.handleData(_wire('TU3;'));
      expect(mainSink.tuner.last, TunerStatus.tuning);
      expect(subSink.tuner.last, TunerStatus.tuning);
      main.stopTune();
      main.teardown();
      expect(link.commands, ['TU3', 'TU', 'TQ'], reason: 'disconnecting the sibling leaves the initiator’s tune alone');
      sub.teardown();
      expect(link.commands.where((command) => command.startsWith('TU')), [
        'TU3',
        'TU',
        'TU0',
        'TU',
      ], reason: 'the initiator’s own disconnect stops its tune while the link stays up');
      owner.teardown();
      expect(link.commands.where((command) => command == 'TU0'), hasLength(2), reason: 'a stop not yet confirmed goes again');
      expect(async.pendingTimers, isEmpty);
    });
  });

  test('a secure tune waits for a known receive state and never starts over the app’s own key', () {
    fakeAsync((_) {
      final link = _Sink(), mainSink = _Sink(), subSink = _Sink();
      final owner = K4SharedSession(send: link.send, pan: const Stream<K4RemotePanPacket>.empty(), config: {});
      final main = owner.attach(mainSink, receiver: 'main') as AntennaTunerSession;
      final sub = owner.attach(subSink, receiver: 'sub') as PttSession;
      main.startUpdates();
      sub.startUpdates();
      owner.handleData(_wire('AT2;TU0;'));
      link.commands.clear();
      main.startTune();
      expect(link.commands, isEmpty, reason: 'before the first RX or TX the radio may already be transmitting');
      owner.handleData(_wire('RX;'));
      sub.setPtt(true);
      link.commands.clear();
      main.startTune();
      expect(link.commands.where((command) => command.startsWith('TU')), isEmpty, reason: 'the other receiver holds the key');
      owner.teardown();
    });
  });

  test('a missed end of a front-panel tune is read back instead of lasting the connection', () {
    fakeAsync((async) {
      final link = _Sink(), sink = _Sink();
      final owner = K4SharedSession(send: link.send, pan: const Stream<K4RemotePanPacket>.empty(), config: {});
      final session = owner.attach(sink, receiver: 'main') as AntennaTunerSession;
      session.startUpdates();
      owner.handleData(_wire('RX;AT2;TU0;TU2;'));
      link.commands.clear();
      async.elapse(const Duration(seconds: 3));
      expect(link.commands, ['TU', 'TQ'], reason: 'a stuck tune carrier would class every later over as a tune and hide high SWR');
      owner.handleData(_wire('TU0;'));
      expect(sink.tuneCarrier, [true, false]);
      async.elapse(const Duration(minutes: 1));
      expect(link.commands, ['TU', 'TQ'], reason: 'an idle tuner is not read again');
      owner.teardown();
    });
  });

  test('reads that went unanswered do not hold a later ignored tune, which is noted', () {
    fakeAsync((async) {
      final link = _Sink(), sink = _Sink();
      final owner = K4SharedSession(send: link.send, pan: const Stream<K4RemotePanPacket>.empty(), config: {});
      final session = owner.attach(sink, receiver: 'main') as AntennaTunerSession;
      session.startUpdates();
      owner.handleData(_wire('RX;AT2;TU0;'));
      session.startTune();
      async.elapse(const Duration(seconds: 9));
      owner.handleData(_wire('TU3;TU0;'));
      expect(sink.diagnostics, isEmpty, reason: 'a tune seen running is no failed start');
      async.elapse(const Duration(seconds: 10));
      link.commands.clear();
      session.startTune();
      async.elapse(const Duration(seconds: 3));
      expect(link.commands, ['TU3', 'TU', 'TQ', 'TU', 'TQ']);
      owner.handleData(_wire('TU0;TU0;'));
      expect(sink.diagnostics, ['K4 TU3 never read as tuning']);
      session.startTune();
      expect(
        link.commands.where((command) => command == 'TU3'),
        hasLength(2),
        reason: 'a read whose answer never came must not keep the ignored tune owned past the next read’s answer',
      );
      owner.teardown();
    });
  });

  test('a tuner reply HaLo cannot read is noted once per connection', () {
    fakeAsync((_) {
      final sink = _Sink();
      final session = _local('k4-serial', sink)..startUpdates();
      session.handleData(_wire('${_info()}AT3;AT12;TU12;TU5;AT2;TU0;'));
      expect(sink.diagnostics, ['K4 AT reply not a tuner mode: "3"', 'K4 TU reply not a tune state: "12"']);
      expect(sink.tuner.last, TunerStatus.inline, reason: 'a readable reply after an unreadable one still counts');
      session.handleData(_wire('AT3;TU5;'));
      expect(sink.diagnostics, hasLength(2), reason: 'a repeat every poll would flood the readout');
      session.stopUpdates();
      session.startUpdates();
      session.handleData(_wire('AT3;'));
      expect(sink.diagnostics, hasLength(3), reason: 'a new connection may be a radio in another CAT mode');
      session.teardown();
    });
  });

  test('ordinary tune and a front-panel ATU tune never become app-owned', () {
    fakeAsync((async) {
      final sink = _Sink();
      final session = _local('k4-serial', sink)..startUpdates();
      session.handleData(_wire('${_info()}AT2;TU1;TU2;'));
      expect(sink.tuneCarrier, [true]);
      expect(sink.tuner.last, TunerStatus.inline, reason: 'a TUNE carrier is not an ATU search');
      sink.commands.clear();
      session.startTune();
      session.stopTune();
      session.handleData(_wire('TU0;TU4;'));
      expect(sink.tuneCarrier, [true, false]);
      expect(sink.tuner.last, TunerStatus.tuning);
      session.startTune();
      session.stopTune();
      session.teardown();
      expect(sink.commands.where((c) => c == 'TU0' || c == 'TU3'), isEmpty, reason: 'Stop and teardown leave the front panel alone');
      expect(async.pendingTimers, isEmpty, reason: 'the read-back of a tune still running at disconnect must not outlive the session');
    });
  });

  test('a tune the radio ignores is let go at the read after the one sent with it', () {
    fakeAsync((async) {
      final link = _Sink(), sink = _Sink();
      final owner = K4SharedSession(send: link.send, pan: const Stream<K4RemotePanPacket>.empty(), config: {});
      final session = owner.attach(sink, receiver: 'main') as AntennaTunerSession;
      session.startUpdates();
      owner.handleData(_wire('RX;AT2;TU0;'));
      link.commands.clear();
      session.startTune();
      owner.handleData(_wire('TU0;'));
      session.startTune();
      expect(
        link.commands.where((command) => command == 'TU3'),
        hasLength(1),
        reason: 'answered before the radio acts on TU3, it would drop a tune about to run',
      );
      async.elapse(const Duration(seconds: 3));
      owner.handleData(_wire('TU0;'));
      expect(sink.diagnostics, ['K4 TU3 never read as tuning']);
      session.startTune();
      expect(link.commands.where((command) => command == 'TU3'), hasLength(2));
      owner.teardown();
    });
  });

  test('a tune from Bypass puts the KAT4 in AUTO first', () {
    fakeAsync((_) {
      final sink = _Sink();
      final session = _local('k4-serial', sink)..startUpdates();
      session.handleData(_wire('${_info()}AT1;TU0;'));
      sink.commands.clear();
      expect(session.canStartTune, isTrue, reason: 'false would tell an extension that in line is the tune, and AT2 transmits nothing');
      session.startTune();
      expect(sink.commands, ['AT2', 'AT', 'TU3', 'TU'], reason: 'in Bypass the KAT4 has nothing to tune');
      session.handleData(_wire('AT2;TU3;'));
      expect(sink.tuner.last, TunerStatus.tuning);
      session.teardown();
    });
  });

  test('an Auto/Bypass switch keeps the tuner reported until the radio answers', () {
    fakeAsync((_) {
      final sink = _Sink();
      final session = _local('k4-serial', sink)..startUpdates();
      session.handleData(_wire('${_info()}AT1;TU0;'));
      session.setTuner(inline: true);
      session.handleData(_wire('TU1;TU0;'));
      expect(sink.tuner, [TunerStatus.bypassed], reason: 'a null report takes the tuner control off the panel');
      session.setTuner(inline: true);
      expect(sink.commands.where((command) => command == 'AT2'), hasLength(1), reason: 'the switch is already on its way');
      session.handleData(_wire('AT2;'));
      expect(sink.tuner, [TunerStatus.bypassed, TunerStatus.inline]);
      session.teardown();
    });
  });

  test('every stop goes out while the tune is still the app’s', () {
    fakeAsync((_) {
      final sink = _Sink();
      final session = _local('k4-serial', sink)..startUpdates();
      session.handleData(_wire('${_info()}AT2;TU0;'));
      session.startTune();
      session.handleData(_wire('TU3;'));
      session.stopTune();
      session.handleData(_wire('TU3;'));
      session.stopTune();
      session.teardown();
      expect(sink.commands.where((command) => command == 'TU0'), hasLength(3), reason: 'a TU0 the radio dropped or refused leaves the carrier on');
    });
  });

  test('a push that takes a read’s place does not let that read’s late idle answer release a new tune', () {
    fakeAsync((async) {
      final sink = _Sink();
      final session = _local('k4-serial', sink)..startUpdates();
      session.handleData(_wire('${_info()}AT2;TU0;'));
      sink.commands.clear();
      async.elapse(const Duration(seconds: 15));
      expect(sink.commands, contains('TU'), reason: 'a status read must be in flight');
      // A front-panel TUNE starts and ends before that read is answered.
      session.handleData(_wire('TU1;TU0;'));
      session.startTune();
      session.handleData(_wire('TU0;'));
      sink.commands.clear();
      session.stopTune();
      expect(sink.commands, contains('TU0'), reason: 'paired with the push’s read, the old answer would end ownership of a tune still starting');
      expect(sink.diagnostics, isEmpty);
      session.teardown();
    });
  });

  test('a tuner report before the session starts leaves no read running', () {
    fakeAsync((async) {
      final sink = _Sink();
      final session = _local('k4-serial', sink);
      session.handleData(_wire('AT2;TU1;'));
      expect(sink.tuneCarrier, isEmpty);
      session.teardown();
      expect(async.pendingTimers, isEmpty, reason: 'a session torn down unstarted never closes its tuner');
    });
  });
}
