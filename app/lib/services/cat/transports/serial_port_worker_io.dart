// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The isolate that holds a desktop serial port from open to close
// (docs/design/cat.md § A port that stops answering).
//
// Every libserialport call that touches an open port is synchronous FFI, and
// on Windows any of them can block for good against a driver that has
// wedged — a USB bridge that stops taking data, an adapter gone with its
// handle still open. On the isolate that pumps the UI that is a frozen app:
// no drawing, no input, no CAT server. So the open, the reads, the writes and
// the close run here instead, and the calling isolate only ever waits on a
// message, with a limit on every wait. What a worker that never answers costs
// is one blocked thread, not the app.
//
// The reads are here too, rather than on an isolate of their own, so that
// nothing else ever holds the port's native handle: a reader elsewhere can
// still be polling it when the close frees it.

import 'dart:async';
import 'dart:io' show OSError;
import 'dart:isolate';

import 'package:flutter/foundation.dart';

import '../os_error_detail_io.dart';
import '../transport.dart';
import 'serial_transport_io.dart' show SerialPortUnavailable;

/// What opening a port needs: the port and the settings it is opened with.
typedef SerialOpenRequest = ({String name, int baudRate, int stopBits, bool rtsHigh, bool dtrHigh, bool manageLines});

/// An open port, as the worker uses it.
abstract interface class SerialPortDevice {
  /// Whatever the port has received, without waiting: empty when nothing has
  /// arrived. Throws when the port fails — an adapter unplugged surfaces here.
  Uint8List read();

  /// Writes [bytes], waiting at most [timeout], and returns how many the port
  /// took: fewer than asked means it stopped taking them. Throws when the port
  /// fails.
  int write(Uint8List bytes, Duration timeout);

  /// Drives DTR to [high] while the port is open. Throws what the port said
  /// when it refused.
  void setDtr(bool high);

  void close();
}

/// Opens the port [request] names, on the worker isolate. Throws
/// [SerialPortUnavailable] when it cannot. Sent to the worker, so it must be
/// a top-level function, or a closure over nothing but sendable values.
typedef SerialPortOpener = SerialPortDevice Function(SerialOpenRequest request);

/// The longest an open may take. Generous, because opening a paired radio's
/// Bluetooth serial port connects to the radio first.
const serialOpenTimeout = Duration(seconds: 15);

/// The longest the worker waits for one write. A CAT command is tens of
/// bytes, a few milliseconds even at 4800 baud, so a port that has not taken
/// it in this long has stopped taking data.
const serialWriteTimeout = Duration(seconds: 2);

/// How long the worker may go without answering while writes are waiting.
/// Longer than [serialWriteTimeout], so it is the worker that is stuck, not
/// the write running out its time.
const serialStallTimeout = Duration(seconds: 5);

/// How long [SerialPortWorker.close] waits for the worker to end. A close
/// that takes longer is not marked stuck — a Bluetooth link can take a while
/// to come down — but the next open of the port waits for it.
const serialCloseTimeout = Duration(seconds: 3);

/// How often the worker looks for received bytes. Between looks it takes the
/// writes queued for it, so this is also the most a write waits behind the
/// reads.
const _readPoll = Duration(milliseconds: 10);

const _close = 'close';

/// One worker isolate, from its spawn until it has ended. Whether its port is
/// stuck belongs to the worker, not to the port's name: a stuck worker that
/// finally ends clears its own mark and never another's.
class _Worker {
  final String portName;

  /// The port, under whichever of its names it was opened by.
  final String port;

  /// Set when the worker has stopped answering. Cleared only by its ending.
  var stuck = false;

  /// Set when its owner has let go — a cancelled or timed-out open, or a
  /// close — while it may still hold the port.
  var released = false;

  final ended = Completer<void>();

  _Worker(this.portName) : port = _samePort(portName);
}

/// macOS lists every serial device twice, as `/dev/tty.X` and `/dev/cu.X`,
/// and either opens it.
String _samePort(String name) => name.replaceFirst('/dev/tty.', '/dev/cu.');

/// One open port, held by its own isolate.
class SerialPortWorker {
  /// Every worker that has not yet ended, open or not, owned or abandoned.
  static final _running = <_Worker>{};

  /// Whether a port's worker is still running — still opening, still closing,
  /// or stuck in its driver. The VM waits for every isolate to end before the
  /// process can, so a quit that leaves one has to end the process itself.
  static bool get anyRunning => _running.isNotEmpty;

  @visibleForTesting
  static bool get anyStuck => _running.any((w) => w.stuck);

  @visibleForTesting
  static void debugReset() => _running.clear();

  final _Worker _worker;

  String get portName => _worker.portName;

  /// What the port receives, until the port fails or is closed.
  Stream<Uint8List> get data => _data.stream;
  final _data = StreamController<Uint8List>();

  /// Called once, with the reason, when the port stops taking writes or the
  /// worker stops answering. The owner closes the connection.
  final void Function(String reason) onFailure;

  final SendPort _commands;
  final Duration _stallTimeout;
  final Duration _closeTimeout;

  var _unanswered = 0;

  /// [setDtr] calls the worker has not answered yet, oldest first: the
  /// worker answers its commands in the order they were sent.
  final _dtrPending = <Completer<bool>>[];
  Timer? _stall;
  var _failed = false;
  Future<void>? _closing;
  final _ended = Completer<void>();

  SerialPortWorker._(this._worker, this._commands, this.onFailure, this._stallTimeout, this._closeTimeout);

  /// Opens [request]'s port on a new worker. Throws [SerialPortUnavailable]
  /// when the port cannot be opened, is held by a stuck worker, or does not
  /// open within [openTimeout]; throws [CatCancelledException] when [cancel]
  /// fires first.
  static Future<SerialPortWorker> open(
    SerialOpenRequest request, {
    required SerialPortOpener opener,
    required void Function(String reason) onFailure,
    CatCancelToken? cancel,
    Duration openTimeout = serialOpenTimeout,
    Duration writeTimeout = serialWriteTimeout,
    Duration stallTimeout = serialStallTimeout,
    Duration closeTimeout = serialCloseTimeout,
  }) async {
    final name = request.name;
    final entry = _Worker(name);
    // A worker its owner has let go of may still hold the port. An open
    // beside it fails as busy, or blocks a second thread on the same driver,
    // so it is waited for — as long as an open may take, after which it is
    // as stuck as any other.
    for (final earlier in _running.where((w) => w.port == entry.port && w.released && !w.stuck).toList()) {
      final ended = await Future.any<bool?>([
        earlier.ended.future.then((_) => true),
        if (cancel != null) cancel.whenCancelled.then((_) => false),
      ]).timeout(openTimeout, onTimeout: () => null);
      if (ended == false) throw const CatCancelledException();
      if (ended == null) earlier.stuck = true;
    }
    // Another open would only block a second thread on the same driver.
    if (_running.any((w) => w.port == entry.port && w.stuck)) {
      throw SerialPortUnavailable(name, 'its earlier worker is stuck in the driver', failure: SerialFailure.stuck);
    }

    final replies = ReceivePort('serial $name');
    final opened = Completer<Object?>();
    SerialPortWorker? worker;

    replies.listen((message) {
      // The isolate's exit notice, which follows its last message. Whatever
      // ended it — a close, a failed open, an uncaught error — it holds no
      // port any more.
      if (message == null) {
        _running.remove(entry);
        entry.ended.complete();
        replies.close();
        if (!opened.isCompleted) opened.complete('the port worker ended without opening the port');
        return worker?._onEnded();
      }
      if (worker != null) return worker._reply(message);
      switch (message) {
        case ('opened', final SendPort commands):
          // The caller stopped waiting: a port opened after that belongs to
          // nobody.
          if (entry.released) return commands.send(_close);
          if (!opened.isCompleted) opened.complete(commands);
        case ('failed', final Object error):
          if (!opened.isCompleted) opened.complete(error);
      }
    });

    _running.add(entry);
    try {
      await Isolate.spawn(
        _workerMain,
        (opener: opener, request: request, writeTimeout: writeTimeout, stallTimeout: stallTimeout, replies: replies.sendPort),
        onExit: replies.sendPort,
        debugName: 'serial $name',
      );
    } catch (e) {
      _running.remove(entry);
      replies.close();
      throw SerialPortUnavailable(name, 'could not start the port worker: $e');
    }

    // Runs whether or not the caller is still waiting: a cancelled open
    // still holds a thread, and one that has not answered by the deadline is
    // as stuck as any other.
    final deadline = Timer(openTimeout, () {
      if (opened.isCompleted) return;
      entry.stuck = true;
      entry.released = true;
      opened.complete(SerialPortUnavailable(name, 'did not open within ${openTimeout.inSeconds}s', failure: SerialFailure.stuck));
    });

    final outcome = await Future.any([opened.future, if (cancel != null) cancel.whenCancelled.then((_) => const CatCancelledException())]);
    switch (outcome) {
      case final SendPort commands:
        deadline.cancel();
        return worker = SerialPortWorker._(entry, commands, onFailure, stallTimeout, closeTimeout);
      case CatCancelledException():
        entry.released = true;
        throw outcome;
      case SerialPortUnavailable():
        throw outcome;
      default:
        throw SerialPortUnavailable(name, '$outcome');
    }
  }

  /// Queues [bytes] for the port, in order. Never blocks the caller.
  void write(Uint8List bytes) {
    if (_closing != null || _failed) return;
    _commands.send(bytes);
    if (_unanswered++ == 0) _armStall();
  }

  /// Drives DTR to [high], in order with the writes. False when the port is
  /// closed or fails before the worker answers; throws what the port said
  /// when it refused the change.
  Future<bool> setDtr(bool high) {
    if (_closing != null || _failed) return Future.value(false);
    final done = Completer<bool>();
    _dtrPending.add(done);
    _commands.send(('dtr', high));
    if (_unanswered++ == 0) _armStall();
    return done.future;
  }

  /// Releases the port. Completes once the worker has ended, or after the
  /// close timeout, leaving the next open of the port to wait for it.
  Future<void> close() => _closing ??= () async {
    _stall?.cancel();
    _abandonDtr();
    unawaited(_data.close());
    _worker.released = true;
    _commands.send(_close);
    try {
      await _ended.future.timeout(_closeTimeout);
    } on TimeoutException {
      debugPrint('[cat] serial $portName: the port did not close within ${_closeTimeout.inMilliseconds}ms; leaving it to its worker');
    }
  }();

  void _armStall() {
    _stall?.cancel();
    _stall = Timer(_stallTimeout, () {
      _worker.stuck = true;
      _fail('the port stopped responding: no write finished in ${_stallTimeout.inSeconds}s');
    });
  }

  /// One command answered: the stall clock restarts for the next, or stops.
  void _answered() {
    // Past a close or a failure nothing is waiting on the worker: a stall
    // timer armed now would mark stuck a worker that is only closing slowly.
    if (_closing != null || _failed) return;
    _unanswered--;
    if (_unanswered > 0) {
      _armStall();
    } else {
      _stall?.cancel();
    }
  }

  /// A port that is gone has no lines to set.
  void _abandonDtr() {
    for (final pending in _dtrPending) {
      pending.complete(false);
    }
    _dtrPending.clear();
  }

  void _reply(Object? message) {
    switch (message) {
      case ('data', final Uint8List bytes):
        if (!_data.isClosed) _data.add(bytes);
      case ('readFailed', final Object error):
        _fail('read error: ${osErrorDetail(error) ?? error}');
      case ('wrote', final int written, final int asked):
        _answered();
        if (written < asked) _fail('the port stopped taking data: $written of $asked bytes written');
      case ('writeFailed', final String error):
        _answered();
        _fail('write failed: $error');
      case ('dtr', final Object? error):
        _answered();
        if (_dtrPending.isEmpty) return;
        final done = _dtrPending.removeAt(0);
        error == null ? done.complete(true) : done.completeError(error, StackTrace.current);
    }
  }

  void _onEnded() {
    _stall?.cancel();
    unawaited(_data.close());
    if (!_ended.isCompleted) _ended.complete();
    _fail('the port worker ended');
  }

  void _fail(String reason) {
    _abandonDtr();
    if (_failed || _closing != null) return;
    _failed = true;
    onFailure(reason);
  }
}

typedef _WorkerSetup = ({SerialPortOpener opener, SerialOpenRequest request, Duration writeTimeout, Duration stallTimeout, SendPort replies});

void _workerMain(_WorkerSetup setup) {
  final SerialPortDevice device;
  try {
    device = setup.opener(setup.request);
  } catch (e) {
    Isolate.exit(setup.replies, ('failed', e is SerialPortUnavailable ? e : '$e'));
  }
  final commands = ReceivePort();
  setup.replies.send(('opened', commands.sendPort));
  // Once the port has stopped taking data, the commands queued behind the one
  // that found out are answered at once instead of each waiting out its
  // timeout: the close is queued behind them too, and would outlast its own.
  //
  // A command that held the thread nearly as long as the owner waits for an
  // answer breaks the port too, even when it finished: by then the owner has
  // declared the connection dead and drops whatever it would have sent next.
  // The commands queued behind it are a prefix of what the driver meant —
  // a PTT key whose release never comes, a DTR raise nothing lowers — so
  // they never reach the port. The margin is for the owner's timer, which
  // also counts the time the command spent queued.
  var broken = false;
  final abandonedAfter = setup.stallTimeout * 0.8;
  final running = Stopwatch();

  void handle(Object? message) {
    if (message is Uint8List) {
      if (broken) return setup.replies.send(('wrote', 0, message.length));
      try {
        final written = device.write(message, setup.writeTimeout);
        broken = written < message.length;
        setup.replies.send(('wrote', written, message.length));
      } catch (e) {
        broken = true;
        setup.replies.send(('writeFailed', '$e'));
      }
    } else if (message case ('dtr', final bool high)) {
      if (broken) return setup.replies.send(('dtr', 'the port stopped taking data'));
      try {
        device.setDtr(high);
        setup.replies.send(('dtr', null));
      } catch (e) {
        setup.replies.send(('dtr', e is OSError ? e : '$e'));
      }
    } else if (message == _close) {
      try {
        device.close();
      } catch (e) {
        // Already gone: an unplugged adapter takes the handle with it.
        debugPrint('[cat] serial ${setup.request.name}: teardown: $e');
      }
      commands.close();
      Isolate.exit();
    }
  }

  commands.listen((message) {
    running
      ..reset()
      ..start();
    handle(message);
    if (running.elapsed >= abandonedAfter) broken = true;
  });
  unawaited(_readLoop(device, setup.replies));
}

/// Looks for received bytes until the port fails; the close ends it with the
/// isolate. Each wait between looks is where the queued writes run.
Future<void> _readLoop(SerialPortDevice device, SendPort replies) async {
  while (true) {
    try {
      final bytes = device.read();
      if (bytes.isNotEmpty) replies.send(('data', bytes));
    } catch (e) {
      // The OS's words, or only the kind of failure: a message of our own
      // can name the port, and the port carries the adapter's serial number.
      replies.send(('readFailed', e is OSError ? e : '${e.runtimeType}'));
      return;
    }
    await Future<void>.delayed(_readPoll);
  }
}
