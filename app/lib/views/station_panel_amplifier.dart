// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An amplifier's editor: what it reports, its front-panel keys, and Power On
// and Off (docs/design/cat.md § Amplifiers). Commands only — nothing here is
// saved with the form.

part of 'station_panel.dart';

extension _AmplifierEditor on StationPanel {
  /// The Current State section for a saved amplifier: its report, its keys,
  /// and Power On and Off, with Connect above it as a rotator's has.
  ///
  /// Shown while disconnected too, its keys greyed, for the rotator's reason:
  /// controls that vanish leave nothing saying how to get them back. Power
  /// On stays live while the amplifier is silent, since an amplifier that is
  /// off is exactly one that does not answer.
  List<Map<String, dynamic>> _amplifierCurrentState(BuildContext context, EquipmentNode? node) {
    if (node == null) return const [];
    final st = context.t.settings.station;
    final state = _cat.stateFor(node.uuid);
    final connected = state.status == EquipmentStatus.connected;
    final live = connected && !state.stale;
    final status = live ? state.amplifier : null;
    final keys = _cat.typeFor(node)?.driver.amplifierKeys ?? const {...AmplifierKey.values};
    Map<String, dynamic> key(AmplifierKey key, String label) => {'type': 'action', 'key': _amplifierKeyAction(key), 'label': label, 'disabled': status == null};
    // Only the keys this amplifier has, in the panel's order.
    List<Map<String, dynamic>> row(List<(AmplifierKey, String)> entries) => [
      for (final (k, label) in entries)
        if (keys.contains(k)) key(k, label),
    ];
    return [
      {
        'type': 'header',
        'style': 'category',
        'title': !connected
            ? st.amplifierDisconnected
            : !live
            ? st.amplifierOff
            : status == null
            ? st.amplifierWaiting
            // The model leads, since one catalogue entry covers several: it
            // says which amplifier answered.
            : st.amplifierModelLine(
                model: status.modelName ?? status.model,
                reading: _amplifierSummary(st, status, level: keys.contains(AmplifierKey.level)),
              ),
      },
      if (_cat.amplifierHeldOn(node.uuid)) {'type': 'markdown', 'text': st.amplifierHeldOn},
      {
        'type': 'row',
        'elements': row([
          (AmplifierKey.operate, status?.operate == true ? st.amplifierKeyStandby : st.amplifierKeyOperate),
          (AmplifierKey.tune, st.amplifierKeyTune),
          (AmplifierKey.antenna, st.amplifierKeyAntenna),
          (AmplifierKey.level, st.amplifierKeyLevel),
        ]),
      },
      {
        'type': 'row',
        'elements': row([
          (AmplifierKey.input, st.amplifierKeyInput),
          (AmplifierKey.bandDown, st.amplifierKeyBandDown),
          (AmplifierKey.bandUp, st.amplifierKeyBandUp),
        ]),
      },
      {
        'type': 'row',
        'elements': [
          {'type': 'action', 'key': _amplifierPowerOnAction, 'label': st.amplifierPowerOn, 'disabled': !connected || !_cat.canPowerAmplifier(node.uuid)},
          {'type': 'action', 'key': _amplifierPowerOffAction, 'label': st.amplifierPowerOff, 'disabled': !connected},
        ],
      },
    ];
  }

  /// Runs one of the amplifier's keys or its power for [node]. Null for any
  /// other action.
  Future<FormActionResult?> _runAmplifierAction(BuildContext context, EquipmentNode? node, String actionKey) async {
    if (node == null) return null;
    final st = context.t.settings.station;
    if (actionKey == _amplifierPowerOnAction || actionKey == _amplifierPowerOffAction) {
      final why = await _cat.setAmplifierPower(node.uuid, on: actionKey == _amplifierPowerOnAction, told: true);
      final held = _cat.nodeFor(node.uuid)?.config[serialDtrHighConfigKey];
      return FormActionResult(
        message: switch (why) {
          null => null,
          'disconnected' => st.amplifierPowerDisconnected,
          'unsupported' => st.amplifierPowerUnsupported,
          _ => st.amplifierPowerFailed,
        },
        // The stored hold, into the form: the editor opened with the one
        // before, and a Save would otherwise write that back — after Off,
        // switching the amplifier on at every connect.
        fieldUpdates: held is bool ? {serialDtrHighConfigKey: held} : null,
      );
    }
    final key = AmplifierKey.values.where((key) => _amplifierKeyAction(key) == actionKey).firstOrNull;
    if (key == null) return null;
    _cat.pressAmplifierKey(node.uuid, key);
    return const FormActionResult();
  }
}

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

String _amplifierKeyAction(AmplifierKey key) => 'amplifierKey.${key.name}';
const _amplifierPowerOnAction = 'amplifierPowerOn';
const _amplifierPowerOffAction = 'amplifierPowerOff';
