// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Speaks flrig's XML-RPC protocol: HTTP/1.1 POSTs over one persistent TCP
// connection to an flrig instance the operator already runs, which drives
// the radio itself — the flrig sibling of the rigctld driver.
//
// flrig pushes nothing, so this driver is poll-driven on the same
// AdaptivePoller cadence as rigctld and the FT-891. But the wire rules are
// the opposite of rigctld's: an XML-RPC response carries no method name,
// and flrig's server (XMLRPC++ 0.8) keeps the connection alive yet DROPS a
// request that arrives before the previous response went out. Both facts
// point at the same discipline — exactly one request outstanding, the rest
// queued, answers correlated to questions by order. A second request on
// the wire wouldn't just risk desync, it would simply never be answered.
//
// Wire shapes, captured against flrig 2.0.12:
//   rig.get_vfo        → <value>14070000</value>          (Hz, as text)
//   rig.get_mode       → <value>USB</value>
//   rig.get_power      → <value><i4>0</i4></value>        (watts)
//   rig.get_ptt        → <value><i4>0</i4></value>
//   rig.get_pwrmeter   → <value>0</value>
//   rig.get_swrmeter   → <value>0</value>
//   rig.set_frequency  → <value><i4>1</i4></value>        (double param, Hz)
//   rig.set_mode       → <value></value>                  (string param)
//   unknown method     → HTTP 200 with a <fault> struct
// The Content-length header is spelled lowercase-l; parse it blind to case.
// The power, PTT and meter shapes come from an flrig with no rig behind it,
// which answers 0 to each; what they read with a rig keyed, and whether
// set_power takes the double it is sent, are not captured.

import 'dart:convert';
import 'dart:typed_data';

import '../adaptive_poller.dart';
import '../telemetry_poller.dart';
import 'poll_config.dart';
import 'telemetry_config.dart';
import '../driver.dart';
import '../equipment.dart';

/// App mode names → flrig's spellings, where they differ. flrig reports
/// whatever names the rig's own table uses — pinned against a live
/// IC-705's `rig.get_modes` (LSB USB AM FM CW CW-R RTTY RTTY-R LSB-D
/// USB-D AM-D FM-D DV WFM): CW-R already matches the app's spelling, and
/// names with no app equivalent (DV, WFM, AM-D) pass through in both
/// directions, the way the rigctld driver passes Hamlib tokens.
///
/// These are the spellings a set falls back to when the rig's own list is
/// not known; with it, [flrigModeForRig] picks from the list instead.
const flrigModesByAppMode = <String, String>{'DATA-USB': 'USB-D', 'DATA-LSB': 'LSB-D', 'DATA-FM': 'FM-D', 'RTTY-LSB': 'RTTY', 'RTTY-USB': 'RTTY-R'};

/// flrig's spellings → app mode names. More than one spelling per mode: a
/// Yaesu's table names its sides with a suffix — CW-U and CW-L, as an FTDX10
/// behind flrig reports them; its DATA and RTTY by the same scheme, not yet
/// seen on a radio — and an unmapped name reaches the app as a mode of its
/// own, never matching the operation's.
const appModesByFlrigMode = <String, String>{
  'USB-D': 'DATA-USB',
  'LSB-D': 'DATA-LSB',
  'FM-D': 'DATA-FM',
  // Plain RTTY is the conventional (LSB) side, mirroring the rigctld map.
  'RTTY': 'RTTY-LSB',
  'RTTY-R': 'RTTY-USB',
  // A Yaesu's CW is on the upper side (its mode 3), CW-L the reverse.
  'CW-U': 'CW',
  'CW-L': 'CW-R',
  'DATA-U': 'DATA-USB',
  'DATA-L': 'DATA-LSB',
  'RTTY-L': 'RTTY-LSB',
  'RTTY-U': 'RTTY-USB',
};

String flrigModeForAppMode(String mode) => flrigModesByAppMode[mode.toUpperCase()] ?? mode.toUpperCase();

String appModeForFlrigMode(String name) => appModesByFlrigMode[name.toUpperCase()] ?? name.toUpperCase();

/// What to send flrig for [mode]: the first name in the rig's own list that
/// reads back as [mode], so a set never names a mode the rig lacks — a Yaesu
/// has no plain CW, an IC-705 no CW-U. The usual spelling when the list is
/// unknown or has no such name.
String flrigModeForRig(String mode, List<String>? rigModes) {
  final wanted = mode.toUpperCase();
  for (final name in rigModes ?? const <String>[]) {
    if (appModeForFlrigMode(name) == wanted) return name;
  }
  return flrigModeForAppMode(mode);
}

class FlrigDriver extends EquipmentDriver {
  const FlrigDriver();

  /// flrig's own default XML-RPC port.
  static const defaultPort = 12345;

  @override
  String get key => 'flrig';

  @override
  String get name => 'flrig';

  @override
  List<String> settableModes(Map<String, dynamic> config) => radioModeOrder(['LSB', 'USB', 'CW', 'CW-R', 'AM', 'FM', ...flrigModesByAppMode.keys]);

  /// Everything flrig publishes a meter method for. Its power meter answers
  /// watts outright and its SWR a ratio, so this is the one driver here
  /// converting nothing on the way up. No ALC or supply voltage: flrig
  /// 2.0.12 has no method for either (`system.listMethods` offers none, and
  /// asking faults).
  @override
  Set<RadioMeter> get telemetryMeters => const {RadioMeter.powerOut, RadioMeter.swr};

  /// The meter cadence, and nothing else: where flrig is and which port it
  /// listens on are the TCP transport's questions.
  @override
  List<Map<String, dynamic>> configElements({Map<String, dynamic> overrides = const {}, Map<String, dynamic> restrictions = const {}}) => [
    telemetryConfigElement(),
    pollConfigElement(),
  ];

  @override
  String? validateField(String key, dynamic value, Map<String, dynamic> config) => switch (key) {
    telemetryIntervalConfigKey => validateTelemetryInterval(value),
    pollIntervalConfigKey => validatePollInterval(value),
    _ => null,
  };

  @override
  EquipmentSession createSession(EquipmentSink sink, Map<String, dynamic> config) => FlrigSession(sink, config);
}

/// What kind of answer the outstanding request will produce — the only
/// correlation an XML-RPC response offers is "it answers the oldest
/// unanswered question".
enum _Ask { frequency, mode, modes, setMode, power, volume, split, vfoB, transmitting, meterPower, meterSwr, ptt, ignored, raw }

/// An XML-RPC scalar: bare text, which the spec reads as a string, or text
/// inside one type element. flrig sends both — `rig.get_vfo` answers bare,
/// `rig.get_power` and `rig.get_ptt` as `<i4>` — so a parse that reads only
/// the bare form loses every typed answer without a trace.
final _scalar = RegExp(r'<value>(?:<(i4|int|double|string|boolean)>([^<]*)</\1>|([^<]*))</value>');

class FlrigSession implements ReadBackSession, SplitRefusingSession, PttSession, RawCommandSession, ReceiveLevelSession, RadioVolumeSession {
  final EquipmentSink _sink;

  FlrigSession(this._sink, [this._config = const {}]);

  late final AdaptivePoller _poller = AdaptivePoller(onPoll: _requestFrequencyAndMode, slow: idlePollIntervalFor(_config));

  /// Watches for the operator to key the rig, and reads its meters while
  /// they hold it. Separate from [_poller], which follows the opposite rule
  /// — see telemetry_poller.dart.
  ///
  /// No baud rate anywhere: this is an XML-RPC server over TCP, so both
  /// cadences fall back to the flat default rather than a budget computed
  /// from a wire nobody measured.
  late final TelemetryPoller _telemetry = TelemetryPoller(
    onPoll: _pollTelemetry,
    idleInterval: telemetryIntervalFor(_config, cycleBytes: 0),
    txInterval: telemetryIntervalFor(_config, cycleBytes: 0),
  );

  final Map<String, dynamic> _config;

  /// What was last reported upward, so a repeat can be told from a move —
  /// the poller's fast/slow choice rides on this, same as the FT-891's.
  VfoReading? _lastReported;

  /// Bytes of the response currently being received.
  final _buffer = <int>[];

  /// Requests not yet on the wire, oldest first. A [_Ask.setMode] entry
  /// holds the app's mode rather than a request: it is spelled as it goes
  /// out, once the `rig.get_modes` queued ahead of it has been answered.
  final _queue = <(_Ask, String)>[];

  /// The one request on the wire, or null. Never more than one: flrig
  /// drops — not defers — a request that arrives mid-response.
  _Ask? _outstanding;

  /// The rig's own mode names, as `rig.get_modes` listed them — asked for
  /// ahead of a set rather than at connect, so a session that only reads
  /// spends no round-trip on it. Null until a list arrives, and again once
  /// the rig reports a mode the list lacks: flrig was switched to another
  /// rig. A fault or an empty list is asked again on the next set, since
  /// flrig with no rig behind it yet has nothing to list.
  List<String>? _rigModes;

  /// Far past any real flrig header (~120 bytes); reached only when the
  /// peer isn't speaking HTTP at all.
  static const _maxUnframedBytes = 8192;

  /// Far past any real answer, a list of modes included.
  static const _maxBodyBytes = 1 << 20;

  /// The cadence the poller has settled on — for tests, which otherwise
  /// could only infer it from timing.
  Duration get pollInterval => _poller.interval;

  void _call(_Ask ask, String method, [String params = '']) {
    _queue.add((ask, _httpRequest(method, params)));
    _pump();
  }

  /// An extension's raw XML-RPC call, as given (`<?xml …?><methodCall>…`),
  /// posted like the driver's own and queued behind them — flrig drops a
  /// request that arrives mid-response. Its answer is the response's body.
  @override
  int sendRaw(List<int> bytes, {void Function(List<int> answer)? onAnswer}) {
    final body = utf8.decode(bytes, allowMalformed: true);
    if (body.trim().isEmpty) throw const FormatException('no call');
    _rawAnswers.add(onAnswer ?? (_) {});
    _queue.add((_Ask.raw, _post(body)));
    _pump();
    return 1;
  }

  /// Who waits for each raw call's answer, in the order queued.
  final _rawAnswers = <void Function(List<int> answer)>[];

  /// Hands the raw call on the wire its answer — nothing, for a response lost.
  /// None is waiting after [teardown], which leaves the call outstanding.
  void _answerRaw(List<int> answer) {
    if (_outstanding == _Ask.raw && _rawAnswers.isNotEmpty) _rawAnswers.removeAt(0)(answer);
  }

  void _pump() {
    if (_outstanding != null || _queue.isEmpty) return;
    final (ask, request) = _queue.removeAt(0);
    _outstanding = ask;
    _sink.send(utf8.encode(ask == _Ask.setMode ? _setModeRequest(request) : request));
  }

  static String _httpRequest(String method, String params) =>
      _post('<?xml version="1.0"?><methodCall><methodName>$method</methodName><params>$params</params></methodCall>');

  /// Content-Length counts bytes, which a raw call may spell in more than ASCII.
  static String _post(String body) =>
      'POST /RPC2 HTTP/1.1\r\n'
      'Host: flrig\r\n'
      'Content-Type: text/xml\r\n'
      'Content-Length: ${utf8.encode(body).length}\r\n'
      '\r\n'
      '$body';

  void _requestFrequencyAndMode() {
    // A backed-up queue means flrig is answering slower than the poll
    // cadence; asking again would only deepen the backlog it's behind on.
    //
    // The QUEUE alone, not the outstanding request: the TX watch runs many
    // times faster than this poll and leaves a `get_ptt` in flight most of
    // the time, so waiting for an idle socket would starve the state poll
    // outright — the radio's frequency would stop updating, with nothing to
    // point at but a driver that had gone quiet. One request in flight and
    // an empty queue is the normal state of a healthy session, not a
    // backlog.
    if (_queue.isNotEmpty) return;
    _call(_Ask.frequency, 'rig.get_vfo');
    _call(_Ask.mode, 'rig.get_mode');
    _call(_Ask.power, 'rig.get_power');
    // The radio's volume knob, 0–100, which flrig reads from the radio: a turn of it shows at the next
    // poll. An flrig that faults it is not asked again.
    if (!_volumeFaulted) _call(_Ask.volume, 'rig.get_volume');
    if (_splitFaulted) return;
    _call(_Ask.split, 'rig.get_split');
    // VFO B is where a split transmits; asked only while split.
    if (_split == true) _call(_Ask.vfoB, 'rig.get_vfoB');
  }

  /// An flrig without `rig.get_split` faults it: never asked again on this connection, and never
  /// reported, so the app keeps whatever split it has.
  bool _splitFaulted = false;

  @override
  bool get splitRefused => _splitFaulted;
  bool? _split;
  double? _vfoBKHz;

  /// One turn of the telemetry cadence.
  ///
  /// Skipped while anything is still WAITING, so an flrig that has gone
  /// slow cannot accumulate a queue of meter reads whose answers are stale
  /// before they arrive — the same protection [_requestFrequencyAndMode]
  /// gives itself, against a cadence several times faster.
  ///
  /// It does NOT wait for the outstanding request to be answered, unlike
  /// that one. The burst that matters most is fired from inside the
  /// handling of a response — the PTT answer that says the rig has just
  /// been keyed — and at that moment the request being answered is still
  /// the outstanding one. Guarding on it would drop the meter read for
  /// every transmission, at the exact moment there was finally something to
  /// measure, and the queue exists so a request can wait its turn.
  void _pollTelemetry(bool transmitting) {
    if (_queue.isNotEmpty) return;
    if (!transmitting) {
      _call(_Ask.transmitting, 'rig.get_ptt');
      return;
    }
    // Only the meters flrig has a method for: every request here waits its
    // turn on a one-at-a-time connection, so asking for one flrig lacks
    // costs a round-trip per cycle and answers nothing. What each meter
    // ANSWERS IN while keyed is not captured, and is handled at the parse.
    _call(_Ask.transmitting, 'rig.get_ptt');
    _call(_Ask.meterPower, 'rig.get_pwrmeter');
    _call(_Ask.meterSwr, 'rig.get_swrmeter');
  }

  @override
  void handleData(Uint8List chunk) {
    _buffer.addAll(chunk);
    // Consume as many complete responses as the buffer holds — TCP chunks
    // align with nothing.
    while (true) {
      final text = ascii.decode(_buffer, allowInvalid: true);
      final headerEnd = text.indexOf('\r\n\r\n');
      if (headerEnd < 0) {
        // Only flrig's own framing ever completes a header. A non-flrig
        // service on the configured port (rigctld and Flex both stream
        // newline-framed text with no blank line) would otherwise grow
        // this buffer without bound, re-decoded in full on every chunk.
        if (_buffer.length > _maxUnframedBytes) {
          _buffer.clear();
          _answerRaw(const []);
          _outstanding = null;
          _pump();
        }
        return;
      }
      final lengthMatch = RegExp(r'^content-length:\s*(\d+)', caseSensitive: false, multiLine: true).firstMatch(text.substring(0, headerEnd));
      // A response with no length can never be completed reliably, and one
      // that names more than flrig would send may never be; drop the
      // connection's worth of buffer rather than guess. Pumping here
      // can collide with that response's still-inbound body — flrig then
      // drops the pumped request — which costs one answer, re-asked by
      // the next poll.
      final bodyLength = int.tryParse(lengthMatch?.group(1) ?? '');
      if (bodyLength == null || bodyLength > _maxBodyBytes) {
        _buffer.clear();
        _answerRaw(const []);
        _outstanding = null;
        _pump();
        return;
      }
      final bodyStart = headerEnd + 4;
      if (_buffer.length < bodyStart + bodyLength) return;
      final body = _buffer.sublist(bodyStart, bodyStart + bodyLength);
      _answerRaw(body);
      _handleResponse(ascii.decode(body, allowInvalid: true));
      _buffer.removeRange(0, bodyStart + bodyLength);
      _outstanding = null;
      _pump();
    }
  }

  void _handleResponse(String body) {
    final ask = _outstanding;
    if (ask == null) return;
    if (ask == _Ask.modes) {
      final names = body.contains('<fault>')
          ? const <String>[]
          : [
              for (final match in _scalar.allMatches(body))
                if ((match.group(2) ?? match.group(3))?.trim() case final name? when name.isNotEmpty) name,
            ];
      _rigModes = names.isEmpty ? null : names;
      return;
    }
    // Deferring the state poll is for what flrig volunteers about the RADIO,
    // never for an answer to a question of our own — and the TX watch asks
    // one several times a second. Counted as data, those re-arm the poll
    // timer before it can ever fire, leaving the frequency to arrive only on
    // AdaptivePoller's 9-second staleness ceiling.
    if (ask == _Ask.frequency || ask == _Ask.mode || ask == _Ask.power) _poller.noteData();
    // A fault answers the question with nothing; the next poll re-asks.
    if (body.contains('<fault>')) {
      if (ask == _Ask.split) _splitFaulted = true;
      if (ask == _Ask.volume && !_volumeFaulted) {
        _volumeFaulted = true;
        _sink.reportDiagnostic('flrig faulted rig.get_volume: the radio volume is not read again on this connection');
        if (_sink case final RadioVolumeSink sink) sink.reportRadioVolume(RadioVolume.volume, null);
      }
      return;
    }
    final match = _scalar.firstMatch(body);
    final value = (match?.group(2) ?? match?.group(3))?.trim();
    if (value == null || value.isEmpty) return;
    switch (ask) {
      case _Ask.frequency:
        final hz = double.tryParse(value);
        // flrig reports Hz; everything above here speaks kHz.
        if (hz != null && hz > 0) {
          _report(VfoReading(freqKHz: double.parse((hz / 1000).toStringAsFixed(3))));
        }
      case _Ask.mode:
        final rigModes = _rigModes;
        if (rigModes != null && !rigModes.any((name) => name.toUpperCase() == value.toUpperCase())) _rigModes = null;
        _report(VfoReading(mode: appModeForFlrigMode(value)));
      case _Ask.power:
        // flrig answers 0 with no rig behind it. No rig is set to 0 W, and
        // passing it on would reset the operator's power on every poll.
        final watts = double.tryParse(value);
        if (watts != null && watts > 0) _sink.reportPower(watts);
      case _Ask.volume:
        if (int.tryParse(value) case final volume?) _reportVolume(volume.clamp(0, 100) / 100);
      case _Ask.split:
        final split = int.tryParse(value);
        if (split == null) return;
        final went = split != 0 && _split != true;
        _split = split != 0;
        if (went) _call(_Ask.vfoB, 'rig.get_vfoB');
        _report(VfoReading(split: _split, txFreqKHz: _split! ? _vfoBKHz : null));
      case _Ask.vfoB:
        final hz = double.tryParse(value);
        if (hz == null || hz <= 0) return;
        _vfoBKHz = double.parse((hz / 1000).toStringAsFixed(3));
        if (_split == true) _report(VfoReading(split: true, txFreqKHz: _vfoBKHz));
      case _Ask.transmitting:
        // "1" transmitting, "0" receiving. Anything else — an flrig that
        // does not implement it — is left as "nobody knows" rather than
        // read as receiving, which is what keeps the antenna gate honest.
        final ptt = int.tryParse(value);
        if (ptt != null) _noteTransmitting(ptt != 0);
      case _Ask.meterPower:
        // Read as WATTS, which is the assumption most likely to be right —
        // flrig owns the radio's own calibration and its power display is in
        // watts — and the one that is wrong in a visible way if it is not: a
        // 100 W rig reading 35 would show 35 W beside a bar drawn against
        // the power the operator set, which is a disagreement they can see.
        final watts = double.tryParse(value);
        if (watts != null) _sink.reportMeter(RadioMeter.powerOut, watts);
      case _Ask.meterSwr:
        final swr = double.tryParse(value);
        if (swr != null && swr >= 1) _sink.reportMeter(RadioMeter.swr, swr);
      case _Ask.modes:
      case _Ask.setMode:
      case _Ask.ptt:
      case _Ask.ignored:
      case _Ask.raw:
        break;
    }
  }

  /// The server answered the TX watch: tell the app, and move the cadence.
  /// Deduped here, not left to CatService — see IcomCivSession._noteTransmitting.
  void _noteTransmitting(bool transmitting) {
    if (_telemetry.noteTransmitting(transmitting)) _sink.reportTransmitting(transmitting);
  }

  /// Reports upward, and tells the poller whether the radio is moving.
  void _report(VfoReading reading) {
    final merged = VfoReading(freqKHz: reading.freqKHz ?? _lastReported?.freqKHz, mode: reading.mode ?? _lastReported?.mode);
    // The FIRST reading is the answer to the question startUpdates just
    // asked, not the radio moving — see Ft891Session._report.
    final first = _lastReported == null;
    if (merged != _lastReported) {
      _lastReported = merged;
      if (!first) _poller.noteChange();
    }
    _sink.report(reading);
  }

  @override
  void readBack() => _poller.pollNow();

  @override
  void setFrequency(double freqKHz) => _call(_Ask.ignored, 'rig.set_frequency', '<param><value><double>${(freqKHz * 1000).round()}</double></value></param>');

  /// In its place in the queue, not held back for the list: CatService sends
  /// frequency, mode, frequency on a band change, and a mode arriving last
  /// lands the frequency against the wrong one.
  @override
  void setMode(String mode) {
    final asked = _outstanding == _Ask.modes || _queue.any((entry) => entry.$1 == _Ask.modes);
    if (_rigModes == null && !asked) _queue.add((_Ask.modes, _httpRequest('rig.get_modes', '')));
    _queue.add((_Ask.setMode, mode));
    _pump();
  }

  String _setModeRequest(String mode) => _httpRequest('rig.set_mode', '<param><value>${flrigModeForRig(mode, _rigModes)}</value></param>');

  /// VFO B to [txFreqKHz], then split on; off, split alone. Read back behind, in the queue's order.
  @override
  void setSplit(double? txFreqKHz) {
    if (txFreqKHz != null) {
      // Taken as where the other VFO is: the split flag's read-back, answered before the other VFO
      // is read again, would report the old one and move the app's transmit side back.
      _vfoBKHz = txFreqKHz;
      _call(_Ask.ignored, 'rig.set_vfoB', '<param><value><double>${(txFreqKHz * 1000).round()}</double></value></param>');
    }
    _call(_Ask.ignored, 'rig.set_split', '<param><value><i4>${txFreqKHz == null ? 0 : 1}</i4></value></param>');
    _call(_Ask.split, 'rig.get_split');
  }

  /// VFO B's mode, by the rig's own name for it, as [setMode] picks one.
  @override
  void setSplitMode(String mode) => _call(_Ask.ignored, 'rig.set_modeB', '<param><value>${flrigModeForRig(mode, _rigModes)}</value></param>');

  @override
  void setPower(num watts) => _call(_Ask.ignored, 'rig.set_power', '<param><value><double>$watts</double></value></param>');

  /// flrig's volume and RF gain, each 0–100 whatever the rig behind it
  /// counts in; it has no mute of its own.
  @override
  ReceiveLevels get receiveLevels => (af: true, rf: true, mute: false);

  @override
  void setAfGain(double level) => setRadioVolume(RadioVolume.volume, level);

  bool _volumeFaulted = false;
  double? _volumeShown;

  /// Only on a change: the poll restates it every few seconds.
  void _reportVolume(double level) {
    if (level == _volumeShown) return;
    _volumeShown = level;
    if (_sink case final RadioVolumeSink sink) sink.reportRadioVolume(RadioVolume.volume, level);
  }

  /// Reported as set at once, or a drag snaps back to the last poll's answer.
  @override
  void setRadioVolume(RadioVolume output, double level) {
    if (output != RadioVolume.volume) return;
    final volume = receiveLevelOn(level, 100);
    _call(_Ask.ignored, 'rig.set_volume', '<param><value><i4>$volume</i4></value></param>');
    _reportVolume(volume / 100);
  }

  @override
  void setRfGain(double level) => _call(_Ask.ignored, 'rig.set_rfgain', '<param><value><i4>${receiveLevelOn(level, 100)}</i4></value></param>');

  @override
  void setMute(bool muted) {}

  /// Whether the app keyed the radio, so [teardown] can unkey it.
  bool _keyedByUs = false;

  static String _pttRequest(bool on) => _httpRequest('rig.set_ptt', '<param><value><i4>${on ? 1 : 0}</i4></value></param>');

  /// At the head of the queue, not the tail: behind a TX watch and two meter
  /// reads an unkey waits a round-trip per request while the transmitter
  /// stays on. A set still queued goes with it — left behind this one it
  /// would go out after it, and undo it.
  @override
  void setPtt(bool on) {
    // Set before a key and cleared only after an unkey: either one that
    // throws leaves [teardown] an unkey to send.
    _keyedByUs |= on;
    _queue.removeWhere((entry) => entry.$1 == _Ask.ptt);
    _queue.insert(0, (_Ask.ptt, _pttRequest(on)));
    _pump();
    _keyedByUs = on;
  }

  @override
  void startUpdates() {
    _buffer.clear();
    _queue.clear();
    _rawAnswers.clear();
    _outstanding = null;
    // flrig may have been switched to another rig since it was answered.
    _rigModes = null;
    _requestFrequencyAndMode();
    _poller.start();
    _telemetry.start();
  }

  @override
  void stopUpdates() {
    _poller.stop();
    _telemetry.stop();
  }

  /// The poller's CURRENT cadence, not its floor: it runs fast while the
  /// dial is moving and eases off when it isn't, and a caller asking "how
  /// long until I'd hear about a change" wants whichever is in force now.
  @override
  Duration? get expectedUpdateInterval => _poller.interval;

  @override
  void teardown() {
    if (_keyedByUs) {
      // Straight to the wire, ahead of the queue: the connection is closing,
      // and nothing else will unkey this radio. flrig drops a request that
      // lands mid-response, so this can be lost to one in flight — there is
      // no later moment to send it at.
      _keyedByUs = false;
      _sink.send(ascii.encode(_pttRequest(false)));
    }
    // A key still queued must not follow the unkey out, should one more
    // response arrive and pump it.
    _queue.clear();
    _rawAnswers.clear();
    // flrig holds no per-client state; stopping the poll is the farewell.
    stopUpdates();
    _telemetry.dispose();
  }
}
