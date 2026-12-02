// Copyright ©️ 2026 Robert Jackson <me@rwjblue.com>
// SPDX-License-Identifier: MPL-2.0

part of 'kenwood_driver.dart';

/// The KAT4 controls of the session that owns the CAT link. [startK4Tune]'s
/// and [stopK4Tune]'s owner tells the two secure receivers on one link apart.
extension K4Tuning on KenwoodSession {
  void _setK4Tuner(bool inline) {
    if (_started && !_transmitting && !_keyedByUs) _k4Tuner?.setInline(inline);
  }

  void startK4Tune(Object owner) {
    final transmitting = remote ? _remoteTransmitting : _telemetry.known;
    if (!_started || transmitting != false || _keyedByUs) return;
    _k4Tuner?.start(owner);
  }

  void stopK4Tune(Object owner) => _k4Tuner?.stop(owner);

  /// A tune HaLo started, or the radio reads as running: the transmitter is
  /// taken, though the secure link may not have said so yet.
  bool get k4Tuning => _k4Tuner?.busy ?? false;
}

/// The built-in KAT4 and the transmitter's TUNE state are shared by both receivers.
/// See the AT and TU commands in Elecraft's K4 Programmer's Reference.
class _K4Tuner {
  _K4Tuner(this.sink, this.send, {required this.remote});

  final EquipmentSink sink;
  final void Function(String) send;
  final bool remote;

  int? _mode, _tune;

  /// The mode last written and not yet read back. [_mode] keeps what the
  /// radio last reported meanwhile; clearing it would report no tuner.
  int? _modeWritten;
  TunerStatus? _reported;
  int _pollsToSkip = 0;
  Object? _owner;
  bool _stopRequested = false;
  Timer? _confirmation;

  /// Reads and tune commands are numbered as they go out, the order the
  /// radio takes them in; a clock that steps would misorder them.
  int _sent = 0, _commandSent = 0;

  /// The TU reads still unanswered, oldest first. TU replies carry no request
  /// ID, so each answers the oldest read. One unanswered for
  /// [_readLostMillis] is taken as lost, or it would hold back the
  /// confirmation of every later tune.
  final _reads = <({int number, int at})>[];
  static const _readLostMillis = 10000;
  static const _confirmWithin = Duration(seconds: 3);

  bool get canStart => _installed;
  bool get busy => _owner != null || _tune == 3 || _tune == 4;
  bool get _installed => _mode == 1 || _mode == 2;

  /// The secure link leaves out this client's own changes, its own TUNE
  /// keying the transmitter included, so there a tune's reads ask for the
  /// transmit state too: without it, the tune's power and SWR are dropped.
  String get _tuneRead => remote ? 'TU;TQ;' : 'TU;';

  void poll() {
    if (_pollsToSkip-- > 0) return;
    _pollsToSkip = kenwoodTunerReadEvery - 1;
    if (_owner == null) _read(_mode != 0 ? 'AT;TU;' : 'TU;');
  }

  void _read(String command) {
    final now = realNowMillis();
    _forgetLostReads(now);
    _reads.add((number: ++_sent, at: now));
    send(command);
  }

  void _forgetLostReads(int now) => _reads.removeWhere((read) => now - read.at >= _readLostMillis);

  void setInline(bool inline) {
    final mode = inline ? 2 : 1;
    if (!_installed || (_modeWritten ?? _mode) == mode || _owner != null || (_tune ?? 0) != 0) return;
    _writeMode(mode);
  }

  void _writeMode(int mode) {
    _modeWritten = mode;
    send('AT$mode;AT;');
  }

  /// A tune is the KAT4's, so from Bypass it puts the tuner in AUTO first,
  /// as the other Kenwoods' tune puts their tuner in line.
  void start(Object owner) {
    if (!_installed || _tune != 0 || _owner != null) return;
    _owner = owner;
    if ((_modeWritten ?? _mode) != 2) _writeMode(2);
    _commandTune('TU3;');
  }

  /// Sent on every stop, and again at disconnect while the tune is still
  /// HaLo's: a TU0 the radio dropped or refused leaves the carrier on.
  void stop(Object owner) {
    if (!identical(_owner, owner)) return;
    _stopRequested = true;
    _commandTune('TU0;');
  }

  /// Read back at once, as the other Kenwoods' tune is: the secure link never
  /// reports this client's own change, and a tune shorter than
  /// [_confirmWithin] would otherwise never show as one.
  void _commandTune(String command) {
    _confirmation?.cancel();
    _confirmation = null;
    _commandSent = ++_sent;
    send(command);
    _read(_tuneRead);
    _keepChecking();
  }

  /// The radio pushes TU on changes, but a missed push would leave a tune,
  /// and the transmissions classed by it, running until disconnect. So a
  /// requested or reported tune is read again until it reads idle.
  void _keepChecking() {
    if (_owner != null || (_tune ?? 0) != 0) {
      _confirmation ??= Timer.periodic(_confirmWithin, (_) => _read(_tuneRead));
    } else {
      _confirmation?.cancel();
      _confirmation = null;
    }
  }

  void close() {
    if (_owner != null) send('TU0;');
    _confirmation?.cancel();
    _confirmation = null;
    _mode = _tune = _modeWritten = null;
    _clearOwner();
    _reported = null;
    _pollsToSkip = 0;
    _reads.clear();
    _noted.clear();
  }

  /// Each noted once per connection: an unreadable reply leaves the tuner
  /// controls missing or stale, and a TU3 the radio never shows taking ends
  /// in silence; nothing else says so.
  final _noted = <String>{};

  void _note(String kind, String note) {
    if (_noted.add(kind)) sink.reportDiagnostic(note);
  }

  void heard(String command, String params) => command == 'AT' ? _heardMode(params) : _heardTune(params);

  void _heardMode(String params) {
    if (params != '0' && params != '1' && params != '2') return _note('AT', 'K4 AT reply not a tuner mode: "$params"');
    _mode = int.parse(params);
    _modeWritten = null;
    if (_mode == 0) _clearOwner();
    _report();
  }

  void _heardTune(String params) {
    final tune = params.length == 1 ? int.tryParse(params) : null;
    if (tune == null || tune < 0 || tune > 4) return _note('TU', 'K4 TU reply not a tune state: "$params"');
    final previous = _tune;
    final wasTuning = previous == 3 || previous == 4;
    final wasCarrier = previous == 1 || previous == 2;
    final now = realNowMillis();
    _forgetLostReads(now);
    // The radio pushes TU only when it changes, so a repeat of the state last
    // heard answers a read, as does the first, to the read at connecting. A
    // change may be a push: paired with a read, it would leave that read's own
    // reply, perhaps from before a tune command, to answer one sent after it.
    final answered = (tune == previous || previous == null) && _reads.isNotEmpty ? _reads.removeAt(0) : null;
    // The read sent with a command may be answered before the radio acts on
    // it, so an idle reply settles the command only from the read after.
    final confirmsIdle = _stopRequested || (answered != null && answered.number > _commandSent + 1);
    _tune = tune;
    if (_owner != null && tune != 3 && tune != 4 && (tune != 0 || wasTuning || confirmsIdle)) {
      if (tune == 0 && !wasTuning && !_stopRequested) _note('TU3', 'K4 TU3 never read as tuning');
      _clearOwner();
    }
    _keepChecking();
    final carrier = tune == 1 || tune == 2;
    if (carrier != wasCarrier) {
      if (sink case final TuneCarrierSink reporter) reporter.reportTuneCarrier(carrier);
    }
    _report();
  }

  void _clearOwner() {
    _owner = null;
    _stopRequested = false;
    _keepChecking();
  }

  void _report() {
    final status = switch ((_mode, _tune)) {
      (0, _) => null,
      (_, 3 || 4) => TunerStatus.tuning,
      (1, _) => TunerStatus.bypassed,
      (2, _) => TunerStatus.inline,
      _ => null,
    };
    if (status == _reported) return;
    _reported = status;
    if (sink case final TunerSink reporter) reporter.reportTuner(status);
  }
}
