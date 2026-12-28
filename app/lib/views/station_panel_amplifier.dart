// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What an amplifier reports, in words (docs/design/cat.md § Amplifiers).

part of 'station_panel.dart';

/// What an amplifier reports, in a line: its alarm when one has tripped,
/// else operate or standby, band, antenna, its [level] where it has one, its
/// output while on the air, its temperature, and what it warns of.
String _amplifierSummary(Translations$settings$station$en st, AmplifierStatus status, {required bool level}) {
  if (status.alarm case final alarm?) return st.amplifierAlarmLine(alarm: amplifierAlarmText(st, alarm));
  return [
    status.operate ? st.amplifierOperate : st.amplifierStandby,
    status.band ?? st.amplifierNoBand,
    if (status.antenna case final port?) st.amplifierAntenna(port: port),
    if (level)
      switch (status.level) {
        AmplifierLevel.low => st.amplifierLevelLow,
        AmplifierLevel.mid => st.amplifierLevelMid,
        AmplifierLevel.high => st.amplifierLevelHigh,
      },
    if (status.transmitting) st.amplifierOnAir(watts: status.outputWatts, swr: status.antennaSwr.toStringAsFixed(2)),
    st.amplifierTemperature(degrees: status.temperature),
    if (status.warning case final warning?) _amplifierWarningText(st, warning),
  ].join(', ');
}

String _amplifierWarningText(Translations$settings$station$en st, AmplifierWarning warning) {
  final w = st.amplifierWarnings;
  return switch (warning) {
    AmplifierWarning.amplifierAlarm => w.amplifierAlarm,
    AmplifierWarning.noAntenna => w.noAntenna,
    AmplifierWarning.antennaSwr => w.antennaSwr,
    AmplifierWarning.noBand => w.noBand,
    AmplifierWarning.powerLimit => w.powerLimit,
    AmplifierWarning.overheating => w.overheating,
    AmplifierWarning.tunerUnavailable => w.tunerUnavailable,
    AmplifierWarning.tuningWithoutPower => w.tuningWithoutPower,
    AmplifierWarning.tunerBypassed => w.tunerBypassed,
    AmplifierWarning.heldByRemote => w.heldByRemote,
    AmplifierWarning.combinerOverheating => w.combinerOverheating,
    AmplifierWarning.combinerFault => w.combinerFault,
    AmplifierWarning.other => w.generic,
  };
}
