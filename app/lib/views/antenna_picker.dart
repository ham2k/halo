// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// ANT, TX and RX typed into the call field, and the keys bound to them: the antenna of the set the
// operator is in, picked from a list, by name, or by stepping through the list
// (docs/design/cat.md § The antenna graph).

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';

import '../config/navigation.dart' show navigatorKey;
import '../services/cat/cat_service.dart';
import '../services/cat/equipment.dart';
import '../services/cat/station_positions.dart' show kSlotReceiveAntenna;
import '../services/halo_services.dart';
import 'station_rows.dart' show StationPill;

/// An antenna's route from [radio]'s set as its pill reads, "ANT1 → Port 2", by the labels the
/// operator gave the ports; null where the wiring does not reach it.
String? antennaRouteLabel(CatService cat, EquipmentNode node, {String? radio, bool receive = false}) {
  final st = t.settings.station;
  return switch (cat.antennaRoute(node.uuid, radio: radio, receive: receive)) {
    final hops? when hops.isNotEmpty => [for (final hop in hops) hop.label ?? st.switchPortNumber(port: hop.port)].join(' → '),
    _ => null,
  };
}

/// What the operator calls the antenna pick of [radio]'s set: TX and RX where it receives apart,
/// Antenna where one antenna does both; Radio B's named for it.
String antennaPickLabel(CatService cat, {String? radio, bool receive = false}) {
  final st = t.settings.station;
  final apart = cat.receivesApart(radio: radio);
  return switch ((receive, apart, radio == null)) {
    (true, _, true) => st.receiveAntenna,
    (true, _, false) => st.radioBReceiveAntenna,
    (false, true, true) => st.transmitAntenna,
    (false, true, false) => st.radioBTransmitAntenna,
    (false, false, true) => st.antennaInUse,
    (false, false, false) => st.radioBAntenna,
  };
}

/// The antenna in [antennas] whose name is most like [query], or null for none like it at all: the
/// name itself, then one starting with it, then one with a word starting with it, then one holding
/// it, then one holding its letters in order. Case, spaces and punctuation aside, so "hex" finds
/// "Hexbeam" and "dxc" finds "DX Commander". Ties go to the first listed.
EquipmentNode? closestAntenna(List<EquipmentNode> antennas, String query, String Function(EquipmentNode node) nameOf) {
  String squeeze(String text) => text.toLowerCase().replaceAll(RegExp(r'[^\p{L}\p{N}]', unicode: true), '');
  final wanted = squeeze(query);
  if (wanted.isEmpty) return null;
  int? rank(String name) {
    final squeezed = squeeze(name);
    if (squeezed == wanted) return 0;
    if (squeezed.startsWith(wanted)) return 1;
    if (name.toLowerCase().split(RegExp(r'[^\p{L}\p{N}]+', unicode: true)).any((word) => word.startsWith(wanted))) return 2;
    if (squeezed.contains(wanted)) return 3;
    var at = 0;
    for (final char in squeezed.split('')) {
      if (at < wanted.length && char == wanted[at]) at++;
    }
    return at == wanted.length ? 4 : null;
  }

  EquipmentNode? best;
  int? bestRank;
  for (final antenna in antennas) {
    final found = rank(nameOf(antenna));
    if (found != null && (bestRank == null || found < bestRank)) (best, bestRank) = (antenna, found);
  }
  return best;
}

/// `setAntenna`: with `name`, the antenna most like it; with `step` `next` or `prev`, the one after
/// or before the set's in the list; with neither, the picker. `side` `rx` is the receive antenna,
/// anything else the transmit one, the antenna a contact credits. Always for the set the operator
/// is in, among [CatService.antennaChoices]: those the wiring reaches, on the set's band.
CommandActionOutcome? antennaCommandAction(HaLoServices services, Map<String, dynamic>? params) {
  final cat = services.cat;
  final commands = t.commands;
  final radio = cat.operatorSetRadio;
  if (cat.operatorRadio == 'B' && radio == null) return (text: commands.antennaNoRadioB, failed: true);
  final receive = params?['side'] == 'rx';
  if (receive && !cat.receivesApart(radio: radio)) return (text: commands.antennaNoReceive, failed: true);
  final name = params?['name'];
  final step = params?['step'];
  if (name is! String && step is! String) {
    final context = navigatorKey.currentContext;
    if (context != null) unawaited(showAntennaPicker(context, services, receive: receive));
    return null;
  }
  final choices = cat.antennaChoices(radio: radio, receive: receive);
  if (choices.isEmpty) return (text: commands.antennaNoneHere, failed: true);
  final EquipmentNode? picked;
  if (name is String) {
    picked = closestAntenna(choices, name, cat.displayNameFor);
    if (picked == null) return (text: commands.antennaNoMatch(name: name), failed: true);
  } else {
    // The receive ring is the picker's list: "Same as transmit" (null) first, and the antenna
    // transmit is on left out, since it reads back as "Same as transmit" and a step onto it would
    // stall there.
    final tx = cat.antennaInUse(radio: radio);
    final ring = <EquipmentNode?>[
      if (receive) null,
      for (final node in choices)
        if (!receive || node.uuid != tx) node,
    ];
    final current = receive ? cat.receiveAntennaInUse(radio: radio) : tx;
    final at = ring.indexWhere((node) => node?.uuid == current);
    final back = step == 'prev';
    picked = ring[at < 0 ? (back ? ring.length - 1 : 0) : (at + (back ? -1 : 1)) % ring.length];
  }
  unawaited(cat.setDesignated(receive ? kSlotReceiveAntenna : kCategoryAntenna, picked?.uuid, radio: radio));
  return (
    text: commands.antennaPicked(
      label: antennaPickLabel(cat, radio: radio, receive: receive),
      name: picked == null ? t.settings.station.receiveAntennaSameAsTransmit : cat.displayNameFor(picked),
    ),
    failed: false,
  );
}

/// The antennas the set the operator is in can be on now, each with its route, the one in use
/// marked; a tap picks it. With [receive], its receive antenna's, "Same as transmit" first.
Future<void> showAntennaPicker(BuildContext context, HaLoServices services, {bool receive = false}) {
  final cat = services.cat;
  final radio = cat.operatorSetRadio;
  final slot = receive ? kSlotReceiveAntenna : kCategoryAntenna;
  final current = receive ? cat.receiveAntennaInUse(radio: radio) : cat.antennaInUse(radio: radio);
  final choices = cat.antennaChoices(radio: radio, receive: receive);
  final scheme = Theme.of(context).colorScheme;
  Widget option(BuildContext dialogContext, String? uuid, Widget title, {String? route}) => ListTile(
    key: ValueKey('antenna-pick:${uuid ?? ''}'),
    leading: Icon(uuid == current ? MdiIcons.radioboxMarked : MdiIcons.radioboxBlank),
    title: title,
    trailing: route == null ? null : StationPill(label: route, background: scheme.surfaceContainerHighest, foreground: scheme.onSurfaceVariant),
    onTap: () {
      Navigator.of(dialogContext).pop();
      unawaited(cat.setDesignated(slot, uuid, radio: radio));
    },
  );
  return showHaloDialog<void>(
    context: context,
    builder: (dialogContext) => SimpleDialog(
      title: Text(antennaPickLabel(cat, radio: radio, receive: receive)),
      children: [
        if (receive) option(dialogContext, null, Text(t.settings.station.receiveAntennaSameAsTransmit)),
        for (final node in choices)
          option(
            dialogContext,
            node.uuid,
            Text(cat.displayNameFor(node)),
            route: antennaRouteLabel(cat, node, radio: radio, receive: receive),
          ),
        if (choices.isEmpty) Padding(padding: const EdgeInsets.all(Space.lg), child: Text(t.commands.antennaNoneHere)),
      ],
    ),
  );
}
