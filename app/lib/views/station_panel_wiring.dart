// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Picking, in a device's editor, an antenna or a port that is connected somewhere else already:
// one cable goes to one place, so the pick moves it, and the operator is asked first
// (docs/design/cat.md § The antenna graph).

part of 'station_panel.dart';

/// Whether the editor field [key] says what is connected to what, or which rotator turns what:
/// the fields whose pick can take something from another device.
bool _movesWiring(String key) =>
    isSwitchAntennaNodeConfigKey(key) || isSwitchPortFeedsConfigKey(key) || key == antennaRotatorConfigKey || key == rotatorAntennasConfigKey;

/// The fields [after] has other than [before] had them, one it no longer has as empty.
Map<String, dynamic> _wiringFieldsMoved(Map<String, Object> before, Map<String, Object> after) => {
  for (final key in {...before.keys, ...after.keys})
    if (!const DeepCollectionEquality().equals(before[key], after[key])) key: after[key] ?? '',
};

extension _WiringMoves on StationPanel {
  Map<String, Object> _wiringFieldsNow(EquipmentNode node) => {..._cat.wiringFormValues(node), ..._cat.rotationFormValues(node)};

  /// The Wiring fields of [form] whose antenna or port was connected elsewhere since the wiring was
  /// [before], as empty: a pick of [node]'s not stored yet, which another device's editor, not
  /// knowing of it, has taken since.
  Map<String, dynamic> _picksTaken(EquipmentNode node, Map<String, dynamic> form, List<WiringEdge> before) {
    final since = _cat.wiringNow.edges.toSet().difference(before.toSet());
    return {
      for (final MapEntry(:key, :value) in form.entries)
        if (_cat.edgesTakenBy(node, key, value, form).any(since.contains)) key: '',
    };
  }

  /// Asks before [node]'s field [key], set to [value], takes anything from where it is connected
  /// now, [form] being the editor's values. Null when the operator cancels; else the fields of
  /// [form] the move leaves empty, none when it takes nothing and nothing was asked.
  Future<Map<String, dynamic>?> _confirmMove(BuildContext context, EquipmentNode node, String key, Object? value, Map<String, dynamic> form) async {
    final st = context.t.settings.station;
    final edges = _cat.edgesTakenBy(node, key, value, form);
    final rotations = _cat.rotationsTakenBy(node, key, value);
    if (edges.isEmpty && rotations.isEmpty) return const {};
    final feedsJack = isSwitchPortFeedsConfigKey(key);
    final names = <String>{};
    final lines = <String>[];
    void line(String name, String Function(String name) text) {
      names.add(name);
      lines.add(text(name));
    }

    for (final edge in edges) {
      final feed = _cat.wiringFeedLabel('${edge.fedBy}');
      // A radio port's field names the jack, which is what something else feeds; every other field
      // names the feed, which is what goes somewhere else.
      if (feedsJack && '${edge.port}' == value) {
        line(_wiringPortLabel(edge.port), (name) => st.wiringMoveMessage(name: name, place: feed));
      } else {
        line(feed, (name) => st.wiringMoveMessage(name: name, place: _wiringPortLabel(edge.port)));
      }
    }
    for (final MapEntry(key: antenna, value: rotator) in rotations.entries) {
      line(_cat.wiringFeedLabel(antenna), (name) => st.rotatorMoveMessage(name: name, rotator: _cat.wiringFeedLabel(rotator)));
    }
    final move = await showHaloDialog<bool>(
      context: context,
      builder: (context) => HaloDialog(
        title: Text(st.wiringMoveTitle(name: names.join(', '))),
        content: Text(lines.join('\n\n')),
        cancel: TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(context.t.common.cancel)),
        actions: [FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(st.wiringMove))],
      ),
    );
    if (move != true) return null;
    return {
      for (final field in _cat.wiringFieldsOf(node, edges, {...form}..remove(key)))
        if (field != key) field: '',
    };
  }

  /// A port as the operator knows it: a radio's jack by its name, a switch's or an amplifier's by
  /// its number.
  String _wiringPortLabel(CapabilityAddress port) =>
      port.key == radioSwitchKey ? _cat.wiringFeedLabel('$port') : '${_cat.wiringDeviceName(port)} · ${t.settings.station.switchPortNumber(port: port.port!)}';
}
