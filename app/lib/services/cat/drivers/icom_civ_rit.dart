// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// RIT and ∆TX (XIT) over CI-V, command 0x21 as the IC-7300, IC-705 and IC-7610 CI-V references
// give it and hamlib's `icom_get_rit_new`/`icom_set_rit_new` send it: sub-command 0x00 the one
// offset both share, 0x01 the RIT switch, 0x02 the ∆TX switch. CI-V announces none of them, so
// they are read on the state poll. An older radio refuses 0x21 and has no clarifiers here.

part of 'icom_civ_driver.dart';

/// Reads or sets the clarifiers by sub-command: [civRitOffset], [civRitSwitch], [civXitSwitch].
const civRitCommand = 0x21;
const civRitOffset = 0x00, civRitSwitch = 0x01, civXitSwitch = 0x02;

/// 0x21 0x00's data: the offset's four BCD digits, least-significant pair first as a frequency's
/// are (10 Hz and 1 Hz, then 1 kHz and 100 Hz), and a sign byte, 0x00 up or 0x01 down.
List<int> encodeCivRitOffset(int hz) {
  final digits = hz.abs().clamp(0, RitXit.maxHz).toString().padLeft(4, '0');
  return [(int.parse(digits[2]) << 4) | int.parse(digits[3]), (int.parse(digits[0]) << 4) | int.parse(digits[1]), hz < 0 ? 0x01 : 0x00];
}

/// The inverse of [encodeCivRitOffset]; null for anything that is not two valid-BCD bytes and a sign.
int? decodeCivRitOffset(List<int> data) {
  if (data.length != 3 || data[2] > 0x01) return null;
  final magnitude = decodeBcdFrequency(data.sublist(0, 2));
  if (magnitude == null) return null;
  return data[2] == 0x01 ? -magnitude : magnitude;
}

mixin _CivRit implements RitXitSession {
  EquipmentSink get _sink;
  int get radioAddress;
  int get controllerAddress;
  bool get _transmittingNow;
  void _send(List<int> frame);
  void _poll(List<int> frame);
  Queue<List<int>> get _outbox;
  List<int>? get _onWire;

  /// The offset and RIT switch stand or fall together: a radio with one has the other. ∆TX is
  /// its own, since a radio may have RIT and no ∆TX; without it XIT reads off and is never set.
  late final _ritSupport = OptionalRead(_sink, 'radio has no RIT (0x21 refused or unanswered); not asked again', onGiveUp: _reportRitXit);
  late final _xitSupport = OptionalRead(_sink, 'radio has no ∆TX (0x21 0x02 refused or unanswered); XIT is not offered', onGiveUp: _reportRitXit);

  late final List<OptionalRead> _ritReads = [_ritSupport, _xitSupport];

  late final List<int> _ritOffsetRead = buildCivFrame(to: radioAddress, from: controllerAddress, command: civRitCommand, data: const [civRitOffset]);
  late final List<int> _ritSwitchRead = buildCivFrame(to: radioAddress, from: controllerAddress, command: civRitCommand, data: const [civRitSwitch]);
  late final List<int> _xitSwitchRead = buildCivFrame(to: radioAddress, from: controllerAddress, command: civRitCommand, data: const [civXitSwitch]);

  OptionalRead? _ritReadFor(List<int> frame) => listEquals(frame, _ritOffsetRead) || listEquals(frame, _ritSwitchRead)
      ? _ritSupport
      : listEquals(frame, _xitSwitchRead)
      ? _xitSupport
      : null;

  /// Answers to a 0x21 read that was on the wire when a set went out: what the radio had before it.
  int _ritAnswersToSkip = 0;

  /// What the radio last said of each; null until it has.
  int? _ritOffsetHz;
  bool? _ritOn, _xitOn;

  /// On the state poll, never on the air: a radio busy transmitting is not asked what it would
  /// do on receive.
  void _requestRit() {
    if (_transmittingNow || !_ritSupport.available) return;
    _poll(_ritOffsetRead);
    _poll(_ritSwitchRead);
    if (_xitSupport.available) _poll(_xitSwitchRead);
  }

  /// A 0x21 answer.
  void _ritAnswered(List<int> data) {
    if (data.isEmpty) return;
    if (_ritAnswersToSkip > 0) {
      _ritAnswersToSkip--;
      return;
    }
    switch (data[0]) {
      case civRitOffset:
        final hz = decodeCivRitOffset(data.sublist(1));
        if (hz == null) return;
        _ritSupport.reset();
        _ritOffsetHz = hz;
      case civRitSwitch || civXitSwitch when data.length == 2 && data[1] <= 0x01:
        if (data[0] == civRitSwitch) {
          _ritSupport.reset();
          _ritOn = data[1] == 0x01;
        } else {
          _xitSupport.reset();
          _xitOn = data[1] == 0x01;
        }
      default:
        return;
    }
    _reportRitXit();
  }

  /// One offset for both, as Icom keeps it. Null once the radio has no RIT, or until it has said
  /// the offset and the RIT switch, and the ∆TX switch unless it has none.
  RitXit? get _ritXitNow {
    final hz = _ritOffsetHz, rit = _ritOn, xit = _xitSupport.available ? _xitOn : false;
    if (!_ritSupport.available || hz == null || rit == null || xit == null) return null;
    return RitXit(rit: rit, xit: xit, ritHz: hz, xitHz: hz, shared: true, xitSwitches: _xitSupport.available);
  }

  /// What [_reportRitXit] last said, and whether it has said anything — null is itself an answer.
  RitXit? _ritXitReport;
  bool _ritXitReported = false;

  /// Only on a change: the state poll restates them every few seconds.
  void _reportRitXit() {
    final ritXit = _ritXitNow;
    if (ritXit == null && !_ritXitReported) return;
    if (_ritXitReported && ritXit == _ritXitReport) return;
    _ritXitReported = true;
    _ritXitReport = ritXit;
    if (_sink case final RitXitSink sink) sink.reportRitXit(ritXit);
  }

  /// The last set's `refused`, until a NAK answers one of its frames.
  void Function()? _ritXitRefused;

  /// The frames the last set sent, by identity: a 0x21 set from the raw console or an extension
  /// is a frame of its own, and its NAK is not the app's set refused.
  final _ritXitSetFrames = <List<int>>[];

  void _sendRitXitSet(List<int> data) {
    final frame = buildCivFrame(to: radioAddress, from: controllerAddress, command: civRitCommand, data: data);
    _ritXitSetFrames.add(frame);
    _send(frame);
  }

  /// A NAK while [frame] was on the wire: one of the last set's is the radio refusing it.
  void _ritNakked(List<int> frame) {
    if (!_ritXitSetFrames.any((sent) => identical(sent, frame))) return;
    final refused = _ritXitRefused;
    _ritXitRefused = null;
    refused?.call();
  }

  /// Only what differs, each a set the radio answers with a bare ACK or a NAK, so taken as set at
  /// once; the next state poll reads back what it took.
  @override
  void setRitXit(RitXit ritXit, {void Function()? refused}) {
    final now = _ritXitNow;
    if (now == null) return;
    _ritXitRefused = refused;
    _ritXitSetFrames.clear();
    // A read queued ahead of the set, or on the wire, answers with what the radio had before it:
    // heard after the set's report, it would undo it, and a held key's next step would be worked
    // from there. Dropped reads are asked again on the next state poll.
    _outbox.removeWhere((frame) => _ritReadFor(frame) != null);
    if (_onWire case final frame? when _ritReadFor(frame) != null) _ritAnswersToSkip = 1;
    final hz = ritXit.ritHz == now.ritHz ? ritXit.xitHz : ritXit.ritHz;
    if (hz != now.ritHz) {
      _sendRitXitSet([civRitOffset, ...encodeCivRitOffset(hz)]);
      _ritOffsetHz = hz.clamp(-RitXit.maxHz, RitXit.maxHz);
    }
    if (ritXit.rit != now.rit) {
      _sendRitXitSet([civRitSwitch, ritXit.rit ? 0x01 : 0x00]);
      _ritOn = ritXit.rit;
    }
    if (ritXit.xit != now.xit && _xitSupport.available) {
      _sendRitXitSet([civXitSwitch, ritXit.xit ? 0x01 : 0x00]);
      _xitOn = ritXit.xit;
    }
    _reportRitXit();
  }
}
