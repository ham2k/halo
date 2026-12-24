// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// RIT and XIT over Yaesu CAT: the line's one clarifier offset, which the RX clarifier (RIT) and
// the TX clarifier (XIT) share, read from the `IF` status packet — at every state poll, since
// Auto-Information is not documented to announce a clarifier turned on the radio — and set with
// `RC`/`RU`/`RD` and the switches [yaesuClarifierConfigKey] pins. The commands per radio are
// hamlib's `newcat` table's; none has been sent to a radio.

part of 'ft891_driver.dart';

/// What a radio's CAT can switch of its clarifiers, pinned by its catalogue entry: `rtxt`, RIT with
/// `RT` and XIT with `XT`; `rt`, RIT alone (the FT-450's); `cf`, both in one `CF` (the FT-710's);
/// anything else, neither — the FT-891's, whose CAT moves the offset but switches nothing, and a
/// radio the catalogue does not know.
const yaesuClarifierConfigKey = 'yaesuClarifier';

mixin _YaesuClarifier implements RitXitSession {
  EquipmentSink get _sink;
  Map<String, dynamic> get _config;
  int get _frequencyDigits;
  void _send(String command);
  void _report(VfoReading reading);

  /// The same bookkeeping as the volume's: a `?;` names no command.
  late final _clarifierRead = OptionalRead(_sink, 'radio refuses IF; RIT and XIT not asked again', onGiveUp: () => _reportRitXit(null));

  /// What was last reported, and whether anything has been.
  RitXit? _ritXitShown;
  bool _ritXitReported = false;

  /// `IF;` reads sent and not yet answered, and how many of those answers came from before a set:
  /// the radio answers in turn, so a read asked before a set answers after it with the old
  /// clarifier. Taken, it would pull the offset back, and a held key's next step would start
  /// there. Counted from each poll: a read never answered is not carried past it.
  int _clarifierReadsOut = 0, _clarifierAnswersToSkip = 0;

  void _readClarifier() {
    if (!_clarifierRead.judge()) return;
    _clarifierRead.sent();
    _clarifierReadsOut = 1;
    _clarifierAnswersToSkip = 0;
    _send('IF;');
  }

  /// The `IF` packet, whether answering [_readClarifier] or pushed by Auto-Information: the
  /// frequency and mode it carries, and the clarifier.
  void _informationAnswered(String params) {
    final info = parseInformationParams(params, digits: _frequencyDigits);
    if (info != null && (info.freqHz != null || info.mode != null)) {
      _report(VfoReading(freqKHz: info.freqHz == null ? null : info.freqHz! / 1000, mode: info.mode));
    }
    final clarifier = parseClarifierParams(params, digits: _frequencyDigits);
    if (_clarifierReadsOut > 0) _clarifierReadsOut--;
    if (_clarifierAnswersToSkip > 0) {
      _clarifierAnswersToSkip--;
      return;
    }
    if (clarifier == null || !_clarifierRead.available) return;
    _clarifierRead.reset();
    _reportRitXit(_ritXitOf(clarifier.rx, clarifier.tx, clarifier.offsetHz));
  }

  /// The one offset, and which switches this radio's CAT throws ([yaesuClarifierConfigKey]).
  RitXit _ritXitOf(bool rit, bool xit, int offsetHz) {
    final switches = _config[yaesuClarifierConfigKey];
    return RitXit(
      rit: rit,
      xit: xit,
      ritHz: offsetHz,
      xitHz: offsetHz,
      shared: true,
      ritSwitches: switches == 'rtxt' || switches == 'rt' || switches == 'cf',
      xitSwitches: switches == 'rtxt' || switches == 'cf',
    );
  }

  void _reportRitXit(RitXit? ritXit) {
    if (_ritXitReported && ritXit == _ritXitShown) return;
    _ritXitReported = true;
    _ritXitShown = ritXit;
    if (_sink case final RitXitSink sink) sink.reportRitXit(ritXit);
  }

  /// Only what differs from the last read, and only the switches this radio's CAT has: a switch it
  /// cannot throw stays as the radio said. Reported as sent at once — the radio answers a set with
  /// nothing — and the next poll reads back what it took.
  @override
  void setRitXit(RitXit ritXit) {
    final now = _ritXitShown;
    if (now == null) return;
    _clarifierAnswersToSkip = _clarifierReadsOut;
    var rit = now.rit, xit = now.xit;
    final switches = _config[yaesuClarifierConfigKey];
    if (switches == 'cf' && (ritXit.rit != now.rit || ritXit.xit != now.xit)) {
      _send(buildSetClarifierSwitchesCommand(rx: rit = ritXit.rit, tx: xit = ritXit.xit));
    }
    if ((switches == 'rtxt' || switches == 'rt') && ritXit.rit != now.rit) _send(buildSetRxClarifierCommand(rit = ritXit.rit));
    if (switches == 'rtxt' && ritXit.xit != now.xit) _send(buildSetTxClarifierCommand(xit = ritXit.xit));
    // One offset: RIT's, which [RitXit.copyWith] keeps equal to XIT's on a radio with one.
    final offset = ritXit.ritHz.clamp(-9999, 9999);
    if (offset != now.ritHz) buildSetClarifierOffsetCommands(offset).forEach(_send);
    _reportRitXit(_ritXitOf(rit, xit, offset));
  }
}
