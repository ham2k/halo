// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A Kenwood-protocol radio's RIT and XIT: read from the `IF` every poll already asks, so they
// cost no read of their own, and set with `RT`/`XT` and the one offset they share — `RO` outright
// on Elecraft's radios, `RC` and a step elsewhere. Not a TX-500's, whose LAB599 CAT reference
// has none of these commands, nor a K4 whose session is shared, which K4SharedSession reads.

part of 'kenwood_driver.dart';

mixin _KenwoodRitXit {
  EquipmentSink get _sink;
  bool get isK4;
  bool get remote;
  bool get _k3;
  bool get _lab599;
  KenwoodMonitorDialect? get _monitorDialect;
  KenwoodPassbandDialect? get passbandDialect;
  void _send(String command);

  /// Not on the generic Elecraft entry: it may be a K2, whose `RU`/`RD` step by the radio's own
  /// increment, taking no amount, and which has no `RO` — an offset sent either way lands somewhere
  /// other than shown. A K3, KX2, KX3 or K4 picked by name has them.
  bool get _ritXitRead => !_lab599 && !(isK4 && remote) && !(passbandDialect == KenwoodPassbandDialect.elecraft && !_ritXitOffsetOutright);

  /// What the radio last said, or what was last sent: the base [setRitXit] diffs against.
  RitXit? _ritXit;

  /// `IF` answers still to pass over after a set: one asked for before it may answer after it,
  /// with the clarifiers as they were.
  int _ritXitInfosToSkip = 0;

  void _resetRitXit() {
    _ritXit = null;
    _ritXitInfosToSkip = 0;
  }

  /// Elecraft's radios set the offset outright with `RO`; Kenwood's step it from zero.
  bool get _ritXitOffsetOutright => isK4 || _k3 || _monitorDialect == KenwoodMonitorDialect.elecraft;

  /// From every `IF` answer, at the mode position the session has learned — a K4's is fixed by its
  /// K31 layout. Nothing until that position is known, rather than characters read from the wrong
  /// place.
  void _ritXitFromInfo(String params, int? learnedModeOffset) {
    if (!_ritXitRead) return;
    final modeOffset = isK4 ? (parseK4Info(params) == null ? null : k4InfoModeOffset) : learnedModeOffset;
    if (modeOffset == null) return;
    final read = parseKenwoodInfoRitXitBeforeMode(params, modeOffset);
    if (read == null) return;
    if (_ritXitInfosToSkip > 0) {
      _ritXitInfosToSkip--;
      return;
    }
    _reportRitXit(RitXit(rit: read.rit, xit: read.xit, ritHz: read.offsetHz, xitHz: read.offsetHz, shared: true));
  }

  void _reportRitXit(RitXit ritXit) {
    if (ritXit == _ritXit) return;
    _ritXit = ritXit;
    if (_sink case final RitXitSink sink) sink.reportRitXit(ritXit);
  }

  /// Only what differs from what the radio last said. Taken as set: a Kenwood acknowledges
  /// nothing, and the next `IF` corrects a command the radio refused.
  void setRitXit(RitXit ritXit) {
    final now = _ritXit;
    if (!_ritXitRead || now == null) return;
    final offset = ritXit.rit == now.rit && ritXit.ritHz == now.ritHz ? ritXit.xitHz : ritXit.ritHz;
    final commands = [
      if (offset != now.ritHz)
        if (_ritXitOffsetOutright)
          buildElecraftSetRitXitOffsetCommand(offset)
        else ...[
          kenwoodClearRitXitCommand,
          ?buildKenwoodStepRitXitCommand(offset, fourDigits: _monitorDialect == KenwoodMonitorDialect.ts890 || _monitorDialect == KenwoodMonitorDialect.ts990),
        ],
      if (ritXit.rit != now.rit) buildKenwoodSetRitCommand(ritXit.rit),
      if (ritXit.xit != now.xit) buildKenwoodSetXitCommand(ritXit.xit),
    ];
    if (commands.isEmpty) return;
    commands.forEach(_send);
    _ritXitInfosToSkip = 1;
    _reportRitXit(RitXit(rit: ritXit.rit, xit: ritXit.xit, ritHz: offset, xitHz: offset, shared: true));
  }
}
