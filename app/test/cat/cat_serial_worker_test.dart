// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A desktop serial port held by its own isolate, so a driver that stops
// answering costs a thread and not the app (docs/design/cat.md § A port that
// stops answering).
//
// The stand-in ports below block the way a wedged driver does: `sleep` holds
// the worker's thread exactly as a write that never returns from FFI would.
// Each behaves as the end of its name says.

import 'dart:async';
import 'dart:io' show Directory, File, FileMode, FileSystemException, OSError, sleep;
import 'dart:isolate';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/transport.dart';
import 'package:ham2k_logger/services/cat/transports/serial_port_worker_io.dart';
import 'package:ham2k_logger/services/cat/transports/serial_transport_io.dart' show SerialPortUnavailable;

import '../support/wait_for.dart';

/// Every limit the worker is given here, unless a test asks for [_patient]
/// as its open limit. Generous next to the stand-ins'
/// own delays, so a loaded machine does not trip one by accident.
const _limit = Duration(milliseconds: 600);

/// The open limit for a test whose port must open even though a stand-in
/// spends hundreds of milliseconds of it. Under [_limit], a loaded machine
/// that is slow to spawn the worker or deliver its reply runs the open past
/// its deadline, and the worker is refused as stuck. Only a test that waits
/// out its deadline pays for the limit, so this costs a passing run nothing.
const _patient = Duration(seconds: 10);

/// How long a stand-in's blocked call holds its thread before it returns.
const _wedge = Duration(seconds: 3);

class _FakeDevice implements SerialPortDevice {
  final String name;

  _FakeDevice(this.name);

  /// What an `echo` port has taken and not yet handed back.
  final _echo = <int>[];

  /// Whether a `wedged-once` port has had its one long write.
  var _wedgedOnce = false;

  /// What a `wedged-once` port carried out, kept in a file beside it: the
  /// device lives on the worker, and outlasts the connection that could
  /// have reported it.
  void _record(String what) => File('$name.log').writeAsStringSync('$what\n', mode: FileMode.append);

  @override
  Uint8List read() {
    if (name.endsWith('unplugged')) throw const OSError('Device not configured', 6);
    final bytes = Uint8List.fromList(_echo);
    _echo.clear();
    return bytes;
  }

  @override
  int write(Uint8List bytes, Duration timeout) {
    if (name.endsWith('echo')) _echo.addAll(bytes);
    if (name.endsWith('short')) {
      // A port that stopped taking data: each write runs out its timeout.
      if (name.endsWith('slow-short')) sleep(const Duration(milliseconds: 150));
      return 0;
    }
    if (name.endsWith('wedged-write')) sleep(_wedge);
    if (name.endsWith('wedged-once')) {
      if (!_wedgedOnce) sleep(_wedge);
      _wedgedOnce = true;
      _record('write ${bytes.first}');
    }
    return bytes.length;
  }

  /// An `echo` port hands each change back as a marker byte, so the order
  /// it reached the port in shows among the echoed writes.
  @override
  void setDtr(bool high) {
    if (name.endsWith('dtr-refused')) throw const OSError('Inappropriate ioctl for device', 25);
    if (name.endsWith('wedged-dtr')) sleep(_wedge);
    if (name.endsWith('wedged-once')) _record('dtr $high');
    if (name.endsWith('echo')) _echo.add(high ? 0xD1 : 0xD0);
  }

  @override
  void close() {
    if (name.endsWith('wedged-close')) sleep(_wedge);
    if (name.endsWith('slow-close')) sleep(_limit + const Duration(milliseconds: 300));
    if (name.endsWith('exclusive')) File('$name.lock').deleteSync();
  }
}

SerialPortDevice _open(SerialOpenRequest request) {
  final name = request.name;
  if (name.endsWith('busy')) throw SerialPortUnavailable(name, 'Device or resource busy', failure: SerialFailure.busy);
  if (name.endsWith('dies')) Isolate.exit();
  if (name.endsWith('slow-open')) sleep(const Duration(milliseconds: 100));
  if (name.endsWith('wedged-open')) sleep(_wedge);
  if (name.endsWith('exclusive')) {
    // As an OS holds a port: one handle at a time, and a second open is
    // refused as busy.
    try {
      File('$name.lock').createSync(exclusive: true);
    } on FileSystemException {
      throw SerialPortUnavailable(name, 'Device or resource busy', failure: SerialFailure.busy);
    }
    sleep(const Duration(milliseconds: 300));
  }
  return _FakeDevice(name);
}

SerialOpenRequest _request(String name) => (name: name, baudRate: 115200, stopBits: 1, rtsHigh: false, dtrHigh: false, manageLines: true);

Future<SerialPortWorker> _openWorker(String name, {void Function(String reason)? onFailure, CatCancelToken? cancel, Duration openTimeout = _limit}) =>
    SerialPortWorker.open(
      _request(name),
      opener: _open,
      onFailure: onFailure ?? (_) {},
      cancel: cancel,
      openTimeout: openTimeout,
      writeTimeout: const Duration(milliseconds: 100),
      stallTimeout: _limit,
      closeTimeout: _limit,
    );

Matcher _refusedAs(SerialFailure failure) => throwsA(isA<SerialPortUnavailable>().having((e) => e.failure, 'failure', failure));

void main() {
  setUp(SerialPortWorker.debugReset);

  test('a write the driver never finishes leaves the calling isolate running, ends the connection, and refuses the port', () async {
    // A write that blocks the isolate pumping the UI is a frozen app. Move
    // the write back onto the caller and the ticks stop, the stall timer
    // cannot fire, and every expectation below fails.
    var ticks = 0;
    final ticker = Timer.periodic(const Duration(milliseconds: 20), (_) => ticks++);
    addTearDown(ticker.cancel);

    final failed = Completer<String>();
    final worker = await _openWorker('/dev/tty.wedged-write', onFailure: failed.complete);
    final before = ticks;
    worker.write(Uint8List.fromList([0xFE, 0xFE, 0x94, 0xE0, 0x03, 0xFD]));

    final reason = await failed.future.timeout(const Duration(seconds: 2));
    expect(reason, contains('stopped responding'));
    expect(ticks - before, greaterThan(5), reason: 'the caller kept running timers while the worker was blocked');
    expect(SerialPortWorker.anyStuck, isTrue);

    // Another open would block a second thread on the same driver — under
    // the port's other macOS name too.
    final refusedAt = DateTime.timestamp();
    await expectLater(_openWorker('/dev/cu.wedged-write'), _refusedAs(SerialFailure.stuck));
    expect(DateTime.timestamp().difference(refusedAt), lessThan(_limit));

    // The close is queued behind the stuck write, so it gives up on time
    // rather than waiting for the driver.
    final closeStarted = DateTime.timestamp();
    await worker.close();
    expect(DateTime.timestamp().difference(closeStarted), lessThan(_wedge));

    // The driver lets go in the end; the worker closes the port and ends
    // then, and the port can be opened again.
    await waitFor('the stuck worker ends', () => !SerialPortWorker.anyRunning);
    final again = await _openWorker('/dev/cu.wedged-write');
    await again.close();
  });

  test('commands queued behind a write that outlasted the stall never reach the port, even once the driver lets go', () async {
    // The connection is declared dead at the stall, and what the driver sends
    // after that is dropped. Carry out what was queued before it and the
    // radio gets half a sequence: a PTT key whose release never comes, a DTR
    // raise nothing lowers.
    final dir = Directory.systemTemp.createTempSync('halo-serial-');
    addTearDown(() => dir.deleteSync(recursive: true));
    final port = '${dir.path}/wedged-once';
    final failed = Completer<String>();
    final worker = await _openWorker(port, onFailure: failed.complete);
    worker.write(Uint8List.fromList([1]));
    worker.write(Uint8List.fromList([2]));
    final raised = worker.setDtr(true);
    expect(await failed.future.timeout(const Duration(seconds: 2)), contains('stopped responding'));
    expect(await raised, isFalse);
    await worker.close();
    await waitFor('the driver lets go and the worker ends', () => !SerialPortWorker.anyRunning);
    expect(File('$port.log').readAsLinesSync(), ['write 1']);
  });

  test('what the port receives reaches the caller, with the writes taken in between', () async {
    // Reads and writes share the worker. A read loop that never let the
    // worker's queue run would leave every write waiting, and nothing would
    // come back.
    final worker = await _openWorker('echo');
    final received = <int>[];
    worker.data.listen(received.addAll);
    for (var i = 0; i < 5; i++) {
      worker.write(Uint8List.fromList([i, i]));
    }
    await waitFor('the echo comes back', () => received.length == 10);
    expect(received, [0, 0, 1, 1, 2, 2, 3, 3, 4, 4]);
    await worker.close();
    expect(SerialPortWorker.anyRunning, isFalse);
  });

  test('a DTR change reaches the port in order with the writes around it', () async {
    // An SPE Expert is switched on by holding DTR high between status polls.
    // A change that overtook the writes queued before it, or ran on the
    // calling isolate beside them, would reach the amplifier out of turn.
    final worker = await _openWorker('echo');
    final received = <int>[];
    worker.data.listen(received.addAll);
    worker.write(Uint8List.fromList([1]));
    final raised = worker.setDtr(true);
    worker.write(Uint8List.fromList([2]));
    expect(await raised, isTrue);
    await waitFor('the echo comes back', () => received.length == 3);
    expect(received, [1, 0xD1, 2]);
    await worker.close();
    expect(await worker.setDtr(false), isFalse, reason: 'a closed port has no lines to set');
  });

  test("a DTR change the port refuses throws the system's words and leaves the connection up", () async {
    // The amplifier's Power On reports the refusal itself; a refused line is
    // not a port that stopped answering, so CAT must not reconnect over it.
    var failures = 0;
    final worker = await _openWorker('dtr-refused', onFailure: (_) => failures++);
    await expectLater(worker.setDtr(true), throwsA(isA<OSError>().having((e) => e.message, 'message', 'Inappropriate ioctl for device')));
    await Future<void>.delayed(_limit * 2);
    expect(failures, 0);
    await worker.close();
  });

  test('a DTR change the driver never finishes ends the connection and answers false', () async {
    // The line change is the same synchronous FFI as a write, and blocks the
    // same way. Left to the caller to wait on, Power On would hang for good.
    final failed = Completer<String>();
    final worker = await _openWorker('wedged-dtr', onFailure: failed.complete);
    final raised = worker.setDtr(true);
    expect(await failed.future.timeout(const Duration(seconds: 2)), contains('stopped responding'));
    expect(await raised.timeout(const Duration(milliseconds: 100)), isFalse);
    expect(SerialPortWorker.anyStuck, isTrue);
    await worker.close();
    await waitFor('the worker ends', () => !SerialPortWorker.anyRunning);
  });

  test("a read that fails ends the connection with the system's words", () async {
    // An adapter unplugged mid-session surfaces as a failed read; the words
    // are what DEVLOGCAT records to tell it from a driver that wedged.
    final failed = Completer<String>();
    final worker = await _openWorker('unplugged', onFailure: failed.complete);
    expect(await failed.future.timeout(const Duration(seconds: 2)), allOf(contains('read error'), contains('Device not configured')));
    expect(SerialPortWorker.anyStuck, isFalse);
    await worker.close();
    expect(SerialPortWorker.anyRunning, isFalse);
  });

  test('a port that stops taking data ends the connection without marking it stuck', () async {
    // A short write is the driver answering — with a timeout. The worker is
    // fine, so a reconnect may try the port again at once.
    final failed = Completer<String>();
    final worker = await _openWorker('short', onFailure: failed.complete);
    worker.write(Uint8List.fromList([1, 2, 3]));
    expect(await failed.future.timeout(const Duration(seconds: 2)), contains('stopped taking data'));
    expect(SerialPortWorker.anyStuck, isFalse);
    await worker.close();
    expect(SerialPortWorker.anyStuck, isFalse);
  });

  test('the writes queued behind one the port refused do not hold up the close', () async {
    // A poll timer keeps queueing while the first write runs out its
    // timeout. Let the worker try each of them in turn and the close behind
    // them outlasts its limit, holding up the reconnect for a port that is
    // merely full.
    final failed = Completer<String>();
    final worker = await _openWorker('slow-short', onFailure: failed.complete);
    for (var i = 0; i < 10; i++) {
      worker.write(Uint8List.fromList([i]));
    }
    await failed.future.timeout(const Duration(seconds: 2));
    await worker.close();
    expect(SerialPortWorker.anyRunning, isFalse);
  });

  test('writes the port takes raise nothing, and the close ends the worker', () async {
    var failures = 0;
    final worker = await _openWorker('fine', onFailure: (_) => failures++);
    for (var i = 0; i < 20; i++) {
      worker.write(Uint8List.fromList([i]));
    }
    // Longer than the stall timeout: acknowledged writes must not trip it.
    await Future<void>.delayed(_limit * 2);
    expect(failures, 0);
    await worker.close();
    expect(SerialPortWorker.anyRunning, isFalse);
  });

  test('an open that never returns is refused on time, and the late port is closed', () async {
    await expectLater(_openWorker('wedged-open'), _refusedAs(SerialFailure.stuck));
    expect(SerialPortWorker.anyStuck, isTrue);
    // Opened after the caller gave up: nobody owns it, so the worker closes it
    // and ends, and only then is the port free to try again.
    await waitFor('the late port is closed', () => !SerialPortWorker.anyRunning);
  });

  test('a close that outlasts its limit is not stuck: the next open waits for it', () async {
    // A Bluetooth link can take seconds to come down. Mark that stuck and
    // the operator is told to replug a wireless radio whose port frees
    // itself a moment later.
    final worker = await _openWorker('slow-close');
    await worker.close();
    expect(SerialPortWorker.anyStuck, isFalse);
    expect(SerialPortWorker.anyRunning, isTrue, reason: 'what the quit reads: a close still running holds the process');
    final again = await _openWorker('slow-close', openTimeout: _patient);
    await again.close();
    await waitFor('the second close finishes', () => !SerialPortWorker.anyRunning);
  });

  test('a close that never finishes is stuck once the next open has waited as long as an open may take', () async {
    final worker = await _openWorker('wedged-close');
    await worker.close();
    await expectLater(_openWorker('wedged-close'), _refusedAs(SerialFailure.stuck));
    expect(SerialPortWorker.anyStuck, isTrue);
    await waitFor('the close finishes', () => !SerialPortWorker.anyRunning);
  });

  test("an open the system refuses keeps the system's reason and kind", () async {
    // CatService reads the kind to word the row ("in use by another program")
    // and the lines refusal to stop retrying; a worker that flattened it to
    // text would lose both.
    await expectLater(
      _openWorker('busy'),
      throwsA(
        isA<SerialPortUnavailable>().having((e) => e.failure, 'failure', SerialFailure.busy).having((e) => e.reason, 'reason', 'Device or resource busy'),
      ),
    );
    expect(SerialPortWorker.anyStuck, isFalse);
  });

  test('a worker that dies while opening fails the open at once, not at the deadline', () async {
    // Without the exit notice, a dead worker looks exactly like one blocked
    // in its driver: the open waits out its limit and the port is refused as
    // stuck for good, since nothing will ever end it.
    final started = DateTime.timestamp();
    await expectLater(_openWorker('dies'), _refusedAs(SerialFailure.other));
    expect(DateTime.timestamp().difference(started), lessThan(_limit));
    expect(SerialPortWorker.anyStuck, isFalse);
    expect(SerialPortWorker.anyRunning, isFalse);
  });

  test('a cancel while opening is a cancel, and the port the worker opens anyway is closed', () async {
    // Drop the close sent to a port that arrives after the cancel and the
    // worker holds it for good: every later connect finds it busy.
    final cancel = CatCancelToken();
    final opening = _openWorker('slow-open', cancel: cancel);
    cancel.cancel();
    await expectLater(opening, throwsA(isA<CatCancelledException>()));
    await waitFor('the late port is closed', () => !SerialPortWorker.anyRunning);
    expect(SerialPortWorker.anyStuck, isFalse);
  });

  test('a connect that replaces a cancelled one waits for its port instead of finding it busy', () async {
    // A cancel is how a newer connect replaces this one, and the cancelled
    // worker goes on opening the port. Open beside it and the newer connect
    // fails as "in use by another program" — or, on a wedged driver, blocks
    // a second thread on it.
    final dir = Directory.systemTemp.createTempSync('halo-serial-');
    addTearDown(() => dir.deleteSync(recursive: true));
    final port = '${dir.path}/exclusive';
    final cancel = CatCancelToken();
    final first = _openWorker(port, cancel: cancel, openTimeout: _patient);
    cancel.cancel();
    await expectLater(first, throwsA(isA<CatCancelledException>()));
    final second = await _openWorker(port, openTimeout: _patient);
    await second.close();
    expect(SerialPortWorker.anyRunning, isFalse);
  });

  test('a cancelled open that never returns is still held to its deadline', () async {
    // Forgive the worker for being cancelled and the connect that replaces
    // it blocks a second thread on the same driver.
    final cancel = CatCancelToken();
    final opening = _openWorker('wedged-open', cancel: cancel);
    cancel.cancel();
    await expectLater(opening, throwsA(isA<CatCancelledException>()));
    await waitFor('the deadline passes', () => SerialPortWorker.anyStuck);
    await expectLater(_openWorker('wedged-open'), _refusedAs(SerialFailure.stuck));
    await waitFor('the worker ends', () => !SerialPortWorker.anyRunning);
  });
}
