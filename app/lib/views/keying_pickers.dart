// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What keys CW and what plays phone messages, as pickers — on the Station
// panel's keying lines and atop each keyer's message editor, so the choice
// is made the same way wherever the operator meets it.

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';

import '../services/cat/equipment.dart';
import '../services/halo_services.dart';
import '../services/peer/peer_station_radios.dart';
import '../services/settings_service.dart';
import 'station_panel.dart' show addKeyFromPicker;
import 'station_rows.dart';
import 'voice_messages_dialog.dart' show peerDeviceLabel, showComputerVoiceSettingsDialog;

/// What can key the app's messages: a keyer, or a radio whose CAT can. A
/// paddle on the desk keys nothing here; it is the logged key's
/// ([loggedKeyNodes]).
List<EquipmentNode> keyNodes(HaLoServices services) => services.cat.keyerCandidates;

/// What a key picker's "Add New…" adds: [keyNodes]' kinds.
const keyingCategories = {kCategoryKeyer, kCategoryTransceiver};

/// The keys a contact can log as its `key`: the paddles on the desk.
List<EquipmentNode> loggedKeyNodes(HaLoServices services) => [
  for (final node in services.cat.nodes)
    if (services.cat.typeFor(node)?.category == kCategoryKey) node,
];

/// The key in use. [filled] for a picker on a dialog's band. Shown and not
/// offered in kiosk mode, as [phoneKeyingParts] is: the station's equipment is
/// the owner's, and no reset puts it back (docs/design/kiosk.md § The keyers).
Widget cwKeyPicker(BuildContext context, HaLoServices services, {required List<EquipmentNode> keys, required String label, bool filled = false}) {
  final st = context.t.settings.station;
  final cat = services.cat;
  // The peer whose radio drives the VFO, when one does: its own key is
  // what keys for this operator unless they pick otherwise (HALO-585).
  final peer = cat.followedPeerRadio;
  return DesignationDropdown(
    key: ValueKey('${cat.designatedFor(kCategoryKey)}:${cat.peerKeyIsInUse}'),
    label: label,
    nodes: keys,
    filled: filled,
    // The peer's key is a default, so nothing is stored for it — and a
    // picker reading the stored value alone would say None while F1 keys
    // over the link.
    selected: peer != null && cat.peerKeyIsInUse && cat.peerOffersCwKeying ? peerRadioValue(peer) : cat.designatedFor(kCategoryKey),
    // A radio in this list is its keyer, not the radio.
    displayName: (node) => cat.typeFor(node)?.category == kCategoryTransceiver ? st.keyViaRadio(radio: cat.displayNameFor(node)) : cat.displayNameFor(node),
    noneLabel: st.noneSelected,
    // The peer whose radio drives the VFO keys for this operator unless
    // they say otherwise — offered here so saying otherwise can be undone.
    // Only while it OFFERS keying: a device that keys nothing is not a key.
    extras: [
      if (peer != null && cat.peerOffersCwKeying)
        (value: peerRadioValue(peer), label: st.keyOnDevice(device: peer.deviceName.isEmpty ? peer.deviceId : peer.deviceName)),
    ],
    onChanged: services.kiosk.active ? null : (uuid) => unawaited(cat.setDesignated(kCategoryKey, uuid)),
    onAdd: services.kiosk.active ? null : () => addKeyFromPicker(context, services),
  );
}

/// The CW keyer's options: not built yet, so offered disabled.
Widget cwKeyingOptionsButton(BuildContext context) =>
    IconButton(icon: Icon(MdiIcons.tune, semanticLabel: context.t.settings.station.cwKeyingOptions), onPressed: null);

/// Where [radio]'s (`A` or `B`) phone messages come from — none, its own
/// memories where it has some, or recordings on this computer where this
/// device can play them — and, beside it while the computer plays them, the
/// button to its sound devices and delays. A source that is not on offer
/// here reads as None, not as a choice the menu cannot show. A peer's radio
/// plays what its own station picked, so the pick is shown and not offered.
/// Under SO2R each radio's pick is its own, and the label says whose, unless
/// [namesRadio] is false for a line already under its set's radio.
({Widget picker, List<Widget> controls}) phoneKeyingParts(
  BuildContext context,
  HaLoServices services, {
  String radio = 'A',
  bool filled = false,
  bool namesRadio = true,
}) {
  final st = context.t.settings.station;
  final cat = services.cat;
  final keyer = cat.keyer(radio);
  final node = keyer.voiceKeyingNode;
  final local = keyer.voiceMessagesAreLocal;
  final kiosk = services.kiosk.active;
  final offersRadio = local && keyer.offersVoiceMemories;
  final offersComputer = local && cat.computerVoiceAudio != null;
  final offersWords = offersComputer && services.settings.experimentEnabled('words') /* stored key, see experiments.yaml */;
  final so2r = services.settings.experimentEnabled('so2r') /* stored key, see experiments.yaml */;
  final shown = switch (keyer.voiceKeyingSource) {
    _ when !local => VoiceKeyingSource.radio,
    VoiceKeyingSource.radio when offersRadio => VoiceKeyingSource.radio,
    VoiceKeyingSource.words when offersWords => VoiceKeyingSource.words,
    // Without the experiment, words picked play as the audio they come with.
    VoiceKeyingSource.computer || VoiceKeyingSource.words when offersComputer => VoiceKeyingSource.computer,
    _ => VoiceKeyingSource.none,
  };
  final radioName = !local ? peerDeviceLabel(cat.followedPeerRadio) : (node == null ? null : cat.displayNameFor(node));
  final decoration = poloFieldDecoration(context, so2r && namesRadio ? st.so2rRadioName(radio: radio, name: st.phoneKeying) : st.phoneKeying);
  return (
    picker: DropdownButtonFormField<VoiceKeyingSource>(
      key: ValueKey('phoneKeying:$radio:$shown:$local'),
      isExpanded: true,
      initialValue: shown,
      icon: dropdownTrailingIcon,
      decoration: filled ? haloFilledDecoration(decoration, Theme.of(context).colorScheme.surface) : decoration,
      menuMaxHeight: dropdownMenuMaxHeight(context),
      items: [
        if (local) DropdownMenuItem(value: VoiceKeyingSource.none, child: Text(st.phoneKeyingNone)),
        if ((offersRadio || !local) && radioName != null)
          DropdownMenuItem(
            value: VoiceKeyingSource.radio,
            child: Text(st.phoneKeyingRadio(radio: radioName), overflow: TextOverflow.ellipsis),
          ),
        if (offersComputer) DropdownMenuItem(value: VoiceKeyingSource.computer, child: Text(st.phoneKeyingComputer)),
        if (offersWords) DropdownMenuItem(value: VoiceKeyingSource.words, child: Text(st.phoneKeyingComputerWords)),
      ],
      onChanged: !local || kiosk ? null : (source) => source == null ? null : unawaited(keyer.selectVoiceKeyingSource(source)),
    ),
    controls: [
      if (shown.fromComputer && !kiosk)
        IconButton(
          icon: Icon(MdiIcons.tune, semanticLabel: st.computerVoiceSettings),
          onPressed: node == null ? null : () => showComputerVoiceSettingsDialog(context, services, radio: radio),
        ),
    ],
  );
}
