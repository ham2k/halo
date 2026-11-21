// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A Flex drawing another radio's band with a slice of HaLo's own station. The slice is the
// operator's radio as much as the band scope's: one taken from under a position would retune what
// they log on, one opened and never closed holds one of the few the radio has, and one left muted
// is a receiver gone quiet with no word why.

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/cat_service.dart';

class _Station implements FlexFollowHost {
  /// HaLo's own slices, by id, with their letters; [loggedOn] are a position's.
  final slices = <String, String>{};
  final loggedOn = <String>{};
  final mutes = <String, bool>{};
  final live = <String>{};
  final tunes = <String, double>{};
  final closed = <String>[];
  int? left = 4;
  int opens = 0;

  /// What the next open answers, the letter the radio gives; null when it refuses.
  String? opensAs = 'C';

  /// Held until completed, when set: an open the radio has not answered yet.
  Completer<void>? holdOpen;

  /// Each connect asked for; [connectWorks] false, none comes up.
  final connects = <String>[];
  bool connectWorks = true;

  /// Connects asked for that are still under way: neither up nor to be asked again.
  final connecting = <String>{};
  bool connectHangs = false;

  /// Thrown by the next open, when set.
  Object? openThrows;

  /// False: the radio does not take a close, and the slice stays open.
  bool closeWorks = true;

  /// Every mute sent, in order.
  final muteSent = <(String, bool)>[];

  @override
  List<({String id, String letter})> ownSlices() => [for (final MapEntry(key: id, value: letter) in slices.entries) (id: id, letter: letter)];

  @override
  int? slicesLeft() => left;

  @override
  Future<String?> openSlice() async {
    opens++;
    await holdOpen?.future;
    if (openThrows case final error?) throw error;
    final letter = opensAs;
    if (letter == null) return null;
    final id = 'own-$letter';
    slices[id] = letter;
    live.add(id);
    return id;
  }

  @override
  Future<bool> closeSlice(String id) async {
    closed.add(id);
    if (!closeWorks) return false;
    slices.remove(id);
    return true;
  }

  @override
  bool stillFree(String id) => slices.containsKey(id) && !loggedOn.contains(id);

  @override
  bool ready(String id) => live.contains(id);

  @override
  bool reconnectable(String id) => !live.contains(id) && !connecting.contains(id);

  @override
  void connect(String id) {
    connects.add(id);
    if (connectHangs) {
      connecting.add(id);
    } else if (connectWorks) {
      live.add(id);
    }
  }

  @override
  bool? muted(String id) => mutes[id];

  /// Mutes owed to slices let go while not ready.
  final owed = <String, bool>{};

  @override
  void oweMute(String id, bool muted) => owed[id] = muted;

  @override
  bool? takeOwedMute(String id) => owed.remove(id);

  @override
  void setMuted(String id, bool muted) {
    mutes[id] = muted;
    muteSent.add((id, muted));
  }

  @override
  void tune(String id, double hz) => tunes[id] = hz;
}

void main() {
  late _Station station;
  late FlexScopeFollower follower;
  late int told;

  void start() {
    told = 0;
    follower = FlexScopeFollower(station, onChanged: () => told++, release: const Duration(seconds: 30));
  }

  setUp(() {
    station = _Station();
    start();
  });

  tearDown(() => follower.dispose());

  test('with the radio full, takes the highest-lettered slice no position logs on, mutes it and tunes it to the dial', () {
    station.left = 0;
    // D before B before A: A is the slice a station opens first, the one an operator logs on.
    station.slices.addAll({'own-A': 'A', 'own-B': 'B', 'own-D': 'D'});
    station.loggedOn.add('own-D');
    station.live.addAll(station.slices.keys);
    follower.settle(14074000);
    expect(follower.slice, 'own-B');
    expect(station.mutes['own-B'], isTrue, reason: 'like an SDR, it shows the band and makes no sound');
    expect(station.tunes['own-B'], 14074000);
    expect(told, greaterThan(0), reason: 'displays waiting for a slice are told one is taken');
    expect(station.opens, 0, reason: 'with no room left, a slice the station has is used');
    station.tunes.clear();
    follower.settle(14074000);
    expect(station.tunes, isEmpty, reason: 'the same dial is not sent again at every change');
    follower.settle(7030000);
    expect(station.tunes['own-B'], 7030000, reason: 'it follows the dial onto any band');
  });

  // A slice of HaLo's that no position logs on may still be in use: an extension's panel can be
  // watching a band with it, and a follower taking it would fight that panel for its dial.
  test('with room on the radio it opens a slice of its own rather than take one it finds free', () async {
    station.slices.addAll({'own-A': 'A', 'own-B': 'B'});
    station.live.addAll(station.slices.keys);
    follower.settle(14074000);
    await pumpEventQueue();
    expect(station.opens, 1);
    expect(follower.slice, 'own-C');
    follower.settle(14074000);
    expect(station.tunes.keys, ['own-C'], reason: 'the slices it found are left where they are');
  });

  // Just after a launch none of HaLo's slices is connected and the radio has not said whether it
  // has room: a slice found free taken then is the very one an extension's panel may be tuning.
  test('with the room on the radio not yet known, it connects a slice to ask, and takes nothing until told', () async {
    station.left = null;
    station.connectHangs = true;
    station.slices.addAll({'own-A': 'A', 'own-B': 'B'});
    follower.settle(14074000);
    await pumpEventQueue();
    expect(station.connects, ['own-A'], reason: 'the lowest-lettered, connected to hear, never tuned');
    expect((follower.slice, station.opens), (null, 0));
    expect(station.tunes, isEmpty);
    follower.settle(14074000);
    expect(station.connects, ['own-A'], reason: 'asked once, not at every change');

    station.connecting.clear();
    station.live.add('own-A');
    station.left = 3;
    follower.settle(14074000);
    await pumpEventQueue();
    expect((station.opens, follower.slice), (1, 'own-C'), reason: 'told there is room, it opens one of its own');
  });

  test('a radio that never says how many slices it has is waited for only until the open wait is over', () {
    fakeAsync((async) {
      station.left = null;
      station.connectHangs = true;
      station.slices.addAll({'own-A': 'A', 'own-B': 'B'});
      follower.settle(14074000);
      async.elapse(const Duration(seconds: 29));
      follower.settle(14074000);
      expect(follower.slice, isNull);
      async.elapse(const Duration(seconds: 1));
      follower.settle(14074000);
      expect(follower.slice, 'own-B', reason: 'a slice found free, rather than none at all');
    });
  });

  test('with none free it opens one, and with none left on the radio says so and opens none', () async {
    station.slices['own-A'] = 'A';
    station.loggedOn.add('own-A');
    station.live.add('own-A');
    follower.settle(14074000);
    await pumpEventQueue();
    expect(station.opens, 1);
    expect(follower.slice, 'own-C');
    expect(told, greaterThan(0), reason: 'the drawing slice changed under displays waiting for it');
    follower.settle(14074000);
    expect(station.tunes['own-C'], 14074000);

    station = _Station()..left = 0;
    start();
    follower.settle(14074000);
    expect((station.opens, follower.noSlice, follower.slice), (0, true, null));

    station = _Station()..opensAs = null;
    start();
    follower.settle(14074000);
    await pumpEventQueue();
    expect((station.opens, follower.noSlice), (1, true), reason: 'a refused open says so too');
  });

  test('a slice it found is let go with its mute as it was; one it opened is closed', () {
    fakeAsync((async) {
      station.left = 0;
      station.slices['own-B'] = 'B';
      station.live.add('own-B');
      station.mutes['own-B'] = true;
      follower.settle(14074000);
      follower.settle(null);
      async.elapse(const Duration(seconds: 29));
      expect(follower.slice, 'own-B', reason: 'a display hidden and shown again keeps it');
      follower.settle(14074000);
      async.elapse(const Duration(minutes: 1));
      expect(follower.slice, 'own-B');
      follower.settle(null);
      async.elapse(const Duration(seconds: 30));
      expect(follower.slice, isNull);
      expect(station.mutes['own-B'], isTrue, reason: 'muted before, muted after');
      expect(station.closed, isEmpty, reason: 'not ours to close: it was open before');

      station.mutes['own-B'] = false;
      follower.settle(14074000);
      follower.settle(null);
      async.elapse(const Duration(seconds: 30));
      expect(station.mutes['own-B'], isFalse, reason: 'heard before, heard after');

      station.left = 1;
      station.loggedOn.add('own-B');
      follower.settle(14074000);
      async.flushMicrotasks();
      expect(follower.slice, 'own-C');
      follower.settle(null);
      async.elapse(const Duration(seconds: 30));
      expect(station.closed, ['own-C'], reason: 'opened for this, it would otherwise hold one of the few the radio has');
    });
  });

  test('a slice a position starts logging on is handed back unmuted, never closed, and another taken', () async {
    station.left = 0;
    station.slices['own-B'] = 'B';
    station.live.add('own-B');
    station.mutes['own-B'] = false;
    follower.settle(14074000);
    expect(station.mutes['own-B'], isTrue);
    station.left = 1;
    station.loggedOn.add('own-B');
    follower.settle(14074000);
    await pumpEventQueue();
    expect(station.mutes['own-B'], isFalse, reason: "now the operator's radio, heard as it was");
    expect(station.closed, isEmpty);
    expect(follower.slice, 'own-C');
  });

  test('a slice opened after it was let go is closed rather than kept', () async {
    follower.settle(14074000);
    follower.dispose();
    await pumpEventQueue();
    expect(station.closed, ['own-C'], reason: 'nothing would ever close it');
  });

  // Closed under the operator, the slice they log on would vanish mid-QSO.
  test('a slice it opened that a set has taken by the time it is let go is handed back, never closed', () {
    fakeAsync((async) {
      follower.settle(14074000);
      async.flushMicrotasks();
      follower.settle(14074000);
      expect(follower.slice, 'own-C');
      follower.settle(null);
      station.loggedOn.add('own-C');
      async.elapse(const Duration(seconds: 30));
      expect(station.closed, isEmpty);
      expect(station.mutes['own-C'], isFalse, reason: "the operator's now, and heard");
    });
  });

  // Asked again at every change, each VFO report would be a connect, a stored entry and a command.
  test('a radio that would open no slice is asked again only after a wait', () {
    fakeAsync((async) {
      station.opensAs = null;
      follower.settle(14074000);
      async.flushMicrotasks();
      follower.settle(14074100);
      follower.settle(14074200);
      async.flushMicrotasks();
      expect(station.opens, 1);
      final before = told;
      async.elapse(const Duration(seconds: 30));
      expect(told, greaterThan(before), reason: 'told, so the station settles it again');
      station.opensAs = 'C';
      follower.settle(14074000);
      async.flushMicrotasks();
      expect((station.opens, follower.slice), (2, 'own-C'));
    });
  });

  // The slice being opened turns up as a free one before the open answers: taken then as found,
  // it would never be closed, or be closed under its own follower.
  test('while an open is under way no slice is taken, and the opened one is the one that follows', () async {
    station.holdOpen = Completer();
    follower.settle(14074000);
    station.slices['own-C'] = 'C';
    station.live.add('own-C');
    follower.settle(14074000);
    expect(follower.slice, isNull);
    station.holdOpen!.complete();
    await pumpEventQueue();
    expect(follower.slice, 'own-C');
    expect(station.closed, isEmpty);
    follower.settle(null);
    follower.dispose();
  });

  // Stuck as opening, it would never open, take or let go again, and the pane would wait for good.
  test('an open that fails is reported, and asked again after the wait', () {
    fakeAsync((async) {
      station.openThrows = StateError('prefs');
      follower.settle(14074000);
      async.flushMicrotasks();
      follower.settle(14074000);
      async.flushMicrotasks();
      expect((station.opens, follower.noSlice), (1, true));
      station.openThrows = null;
      async.elapse(const Duration(seconds: 30));
      follower.settle(14074000);
      async.flushMicrotasks();
      expect((station.opens, follower.slice), (2, 'own-C'));
    });
  });

  // Connected only as it is taken, a slice on a Flex that was off would wait for good.
  test('a slice whose connect failed is connected again after the wait, not at every change', () {
    fakeAsync((async) {
      station.left = 0;
      station
        ..slices['own-B'] = 'B'
        ..connectWorks = false;
      follower.settle(14074000);
      follower.settle(14074100);
      expect(station.connects, ['own-B']);
      async.elapse(const Duration(seconds: 30));
      station.connectWorks = true;
      follower.settle(14074000);
      expect(station.connects, ['own-B', 'own-B']);
      follower.settle(14074000);
      expect(station.mutes['own-B'], isTrue);
    });
  });

  // Closed as the app quits, over a connection closing too, it would stay open, muted, and be kept
  // at the next launch as one found: muted for good once the operator logs on it.
  test('as the station closes, a slice it opened is left open and unmuted', () async {
    follower.settle(14074000);
    await pumpEventQueue();
    follower.settle(14074000);
    expect(station.mutes['own-C'], isTrue);
    follower.dispose();
    expect(station.closed, isEmpty);
    expect(station.mutes['own-C'], isFalse);
  });

  // A slice that drops comes back as the radio kept it: maybe heard, and on another frequency.
  test('a slice that reconnects is muted and tuned again, its earlier mute still the one owed back', () {
    station.left = 0;
    station.slices['own-B'] = 'B';
    station.live.add('own-B');
    station.mutes['own-B'] = false;
    follower.settle(14074000);
    station.live.remove('own-B');
    follower.settle(14074000);
    station
      ..live.add('own-B')
      ..mutes['own-B'] = true
      ..tunes.clear()
      ..muteSent.clear();
    follower.settle(14074000);
    expect(station.muteSent, [('own-B', true)]);
    expect(station.tunes['own-B'], 14074000);
    follower.dispose();
    expect(station.mutes['own-B'], isFalse, reason: 'heard before HaLo first took it');
  });

  // Closed muted, a slice the radio would not close stays muted for good: found later, its mute
  // reads as the operator's.
  test('a slice it opened is unmuted before it is closed', () {
    fakeAsync((async) {
      station.closeWorks = false;
      follower.settle(14074000);
      async.flushMicrotasks();
      follower.settle(14074000);
      expect(station.mutes['own-C'], isTrue);
      follower.settle(null);
      async.elapse(const Duration(seconds: 30));
      expect(station.closed, ['own-C']);
      expect(station.mutes['own-C'], isFalse);
    });
  });

  // Dropped while waiting, its wait would go with it, and a pane shown again would open at once.
  test('a follower waiting to ask the radio again is not idle until the wait is over', () {
    fakeAsync((async) {
      station.opensAs = null;
      follower.settle(14074000);
      async.flushMicrotasks();
      expect(follower.idle, isFalse);
      async.elapse(const Duration(seconds: 30));
      expect(follower.idle, isTrue);
    });
  });

  // Let go while it cannot be told, a slice would stay muted, and read as muted by the next to take
  // it: handed back muted for good once the operator logs on it.
  test('a slice let go while it cannot be told is owed its mute, which the next to take it keeps', () {
    station.left = 0;
    station
      ..slices['own-B'] = 'B'
      ..live.add('own-B')
      ..mutes['own-B'] = false;
    follower.settle(14074000);
    expect(station.mutes['own-B'], isTrue);
    station
      ..live.remove('own-B')
      ..loggedOn.add('own-B')
      ..muteSent.clear();
    follower.settle(14074000);
    expect(station.muteSent, isEmpty, reason: 'not ready: a mute sent now is dropped');
    expect(station.owed, {'own-B': false});
    station
      ..loggedOn.remove('own-B')
      ..live.add('own-B');
    start();
    follower.settle(14074000);
    expect(station.owed, isEmpty);
    follower.dispose();
    expect(station.mutes['own-B'], isFalse, reason: 'the mute it had before HaLo first took it, not HaLo\'s own');
  });

  // Said as a radio with none left, a refusal sends the operator closing slices that would not help.
  test('says whether the radio had no slice left or would not open one', () async {
    station.left = 0;
    follower.settle(14074000);
    expect((follower.noSlice, follower.radioFull), (true, true));
    station = _Station()..opensAs = null;
    start();
    follower.settle(14074000);
    await pumpEventQueue();
    expect((follower.noSlice, follower.radioFull), (true, false));
  });
}
