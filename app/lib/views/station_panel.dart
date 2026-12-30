// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Station Configuration panel: the equipment the station is made of,
// and whether the app can currently talk to it (docs/design/cat.md).
//
// Hand-built rather than a declarative `fieldType: 'list'` — that field's
// `itemFields` is a static declaration and can't express a Connect button
// or a live status line. Individual editors DO go through the declarative
// path: `showFormPane` over the equipment type's own `configElements`, so a
// new type contributes its settings without touching this file.

import 'dart:async';
import 'dart:math' as math;

import 'package:collection/collection.dart' show DeepCollectionEquality, IterableExtension;

import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

import 'package:halo_i18n/halo_i18n.dart';
import '../services/halo_services.dart';
import 'add_equipment_dialog.dart';
import 'amplifier_hookup.dart';
import 'midi_controller_pane.dart';
import 'package:halo_audio/halo_audio.dart' show AudioChannel, AudioDevice;

import '../services/cat/antenna_graph.dart' show WiringEdge;
import '../services/cat/capability.dart';
import '../services/cat/cat_amplifier.dart';
import '../services/cat/driver.dart' show AmplifierKey, FullDuplexSession, KeyerPttSession;
import '../services/cat/equipment.dart';
import '../services/cat/telemetry_poller.dart';
import '../services/cat/transports/echocat_transport.dart';
import '../services/cat/transports/everyware_transport.dart' show EverywareDeviceTransport;
import '../services/cat/transports/none_transport.dart' show NoneTransport;
import '../services/cat/transports/placeholder_transport.dart' show PlaceholderTransport;
import '../services/cat/transports/serial_transport.dart' show SerialTransportConfig, serialDtrHighConfigKey, serialRtsHighConfigKey;
import '../services/cat/drivers/antenna_driver.dart' show antennaTypeFieldKey, rotatableAntennaTypes;
import '../services/cat/drivers/antenna_genius_driver.dart';
import '../services/cat/drivers/icom_civ_driver.dart' show civScopeAdjustApp, civScopeAdjustConfigKey, civScopeAdjustRadio, civScopeConfigKey;
import '../services/cat/drivers/flexradio_driver.dart' show FlexRadioDriver, flexOwnSliceOf, flexStationNameConfigKey;
import '../config/device_identity.dart' show resolvedDeviceIdentity;
import '../services/cat/drivers/rotator_config.dart';
import '../services/cat/drivers/everyware_codec.dart' show EverywareSwitchKind;
import '../services/cat/drivers/everyware_devices.dart'
    show everywareFollowConfigKey, everywareFollowRadioA, everywareFollowRadioB, everywareFollowRadioConfigKey;
import '../services/cat/drivers/everyware_server.dart';
import '../services/cat/equipment_registry.dart';
import '../services/cat/cat_service.dart';
import '../services/cat/radio_modes.dart';
import '../services/error_reporting_service.dart' show ErrorNotice, ErrorReportingService;
import '../services/audio/radio_audio.dart' show radioAudioAvailable;
import '../services/cat/station_positions.dart'
    show OperatorAudio, kSlotReceiveAntenna, kSlotSecondReceiver, kSlotSecondReceiverFollows, kFollowsNone, kFollowsRx, kFollowsTx;
import '../services/kiosk/kiosk_mode.dart' show refusedInKiosk;
import '../services/peer/peer_remote_radios.dart';
import '../services/peer/peer_station_radios.dart';
import '../services/settings_service.dart';
import 'device_row.dart';
import 'equipment_report.dart';
import 'keying_pickers.dart';
import 'so2r_switch_dialog.dart';
import 'antenna_picker.dart' show antennaRouteLabel;
import 'station_panel_audio.dart';
import 'station_rows.dart';
import 'settings_view.dart' show settingsGroupRows;
import '../settings/core_settings_groups.dart' show moreStationSettingsKey, stationConfigurationSectionKey;
import '../services/split_settings.dart';

part 'station_panel_amplifier.dart';
part 'station_panel_devices.dart';
part 'station_panel_annotations.dart';
part 'station_panel_sets.dart';
part 'station_panel_setup.dart';
part 'station_panel_wiring.dart';
part 'station_panel_everyware.dart';
part 'station_panel_save.dart';
part 'station_panel_receivers.dart';
part 'station_panel_add.dart';
part 'station_panel_inventory.dart';
part 'station_power_field.dart';

/// Shown as the HINT of a secret field whose value is already in the keychain,
/// never as its value: a hint cannot be submitted, cannot be revealed by the
/// field's show/hide eye, and leaves the field genuinely empty — which is what
/// CatService reads as "keep what is stored".
///
/// A fixed count, deliberately. Matching the real length would leak it.
const _storedSecretPlaceholder = '••••••••';

/// The equipment editor's Advanced Settings fold, inside Connection: the
/// link's own fields marked `'advanced': true` fold under it.
const _advancedDisclosureKey = 'advanced';

/// How often an open equipment editor looks again for serial ports — a
/// cable plugged in while the pane is open.
const _portRefresh = Duration(seconds: 3);

/// The inset the rows of this panel take: the ambient `ListTileTheme`, which
/// in the settings pane is the `SettingsList` one plus the pane's centring
/// offset, and which every `ListTile`, [SectionHeader] and [FormRenderer] row
/// here already reads for itself.
///
/// The hand-built rows below have to ask for it: one that names a spacing
/// rung instead spans the whole pane while the list rows above and below it
/// are centred in it.
///
/// Both hosts publish one — the Settings pane, and the compact dialog's
/// `SettingsList`. With none published it takes none, as [SectionHeader] and
/// [CategoryBand] do (docs/design/user-interface.md § Settings lists).
EdgeInsets _rowInset(BuildContext context) => (ListTileTheme.of(context).contentPadding ?? EdgeInsets.zero).resolve(Directionality.of(context));

/// What a piece of equipment is doing, in the panel's own vocabulary — shared
/// so the status bar's line and the panel's row cannot come to word the same
/// state differently.
String equipmentStatusLabel(BuildContext context, EquipmentState state) {
  final st = context.t.settings.station;
  return switch (state.status) {
    // Connected but silent is not the same as connected: the reading on
    // screen may be minutes old, which is the whole point of the panel's
    // own two-colour status.
    EquipmentStatus.connected => state.stale ? st.statusStale : st.statusConnected,
    EquipmentStatus.connecting => st.statusConnecting,
    EquipmentStatus.disconnecting => st.statusDisconnecting,
    EquipmentStatus.error => st.statusError,
    EquipmentStatus.disconnected => st.statusDisconnected,
  };
}

class StationPanel extends StatelessWidget {
  final HaLoServices services;

  /// The Radio control's quick-access dialog, as opposed to the full page
  /// under Settings: current configuration only, the inventory row for
  /// whichever rig is designated (not the whole catalogue), a Power field,
  /// and a footer offering the full page instead of Add Equipment/Other
  /// Options inline.
  final bool compact;

  /// Compact mode's way to the full page — required exactly when [compact]
  /// is true. A callback rather than a hardcoded `SettingsView` push, so the
  /// presenter decides how the page opens (station_config_dialog.dart closes
  /// its pane first).
  final VoidCallback? onMoreSettings;

  const StationPanel({super.key, required this.services, this.compact = false, this.onMoreSettings})
    : assert(!compact || onMoreSettings != null, 'compact mode needs onMoreSettings');

  CatService get _cat => services.cat;

  Future<void> _addEquipment(BuildContext context) async {
    final choice = await _showAddDialog(context, showDiscovery: _canDiscover);
    if (choice == null || !context.mounted) return;

    if (choice.discovered != null) {
      // Already has everything it needs — no form to fill in.
      await _cat.addDiscovered(choice.discovered!);
      return;
    }

    // A pane row that reports rather than offers (AddChoice.none) never pops
    // with itself, so this cannot fire today — but the type admits it, and a
    // bare `!` here would be a crash the day a new inert row forgets to
    // disable its own tap.
    final model = choice.model;
    if (model == null) return;
    final variants = _supportedVariants(model);
    if (variants.isEmpty) return;
    // Added at once and opened in its own pane: its fields are a device to
    // pick and controls to learn, neither of which a form before the node
    // exists can offer.
    if (model.category == kCategoryMidi) {
      final node = await _cat.addNode(typeKey: variants.first.key, name: _cat.suggestedNameFor(variants.first.key), config: const {});
      if (context.mounted) await _editMidiController(context, node);
      return;
    }
    // Added at once, under its suggested name and its pairing's prefill, and opened in the
    // editor, which saves as it is edited: there is no form before the device to fill in.
    // Removed in that editor, it gives back the picks it took: the operator was looking at a
    // model, and the radio they were working through comes back.
    final type = variants.first;
    final picks = _picks();
    final node = await _cat.addNode(typeKey: type.key, name: _cat.suggestedNameFor(type.key), config: type.defaultConfig);
    if (context.mounted && await _openEditor(context, model: model, type: type, node: node)) await _restorePicks(picks);
  }

  /// What a newly added device can take over ([CatService.addNode]): the radio in use, and that
  /// radio's antenna, keys and scope.
  ({MainVfo? radio1, Map<String, String?> designated}) _picks() => (
    radio1: _cat.radio1,
    designated: {
      for (final kind in const [kCategoryAntenna, kCategoryKey, kDesignationLoggedKey, kCapabilityScope]) kind: _cat.designatedFor(kind),
    },
  );

  /// Puts back what [picks] held where removing a device left it empty or on something else,
  /// for whatever is still in the station.
  Future<void> _restorePicks(({MainVfo? radio1, Map<String, String?> designated}) picks) async {
    final radio1 = picks.radio1;
    final gone = radio1 is LocalRadio && _cat.nodeFor(radio1.uuid) == null;
    if (_cat.radio1 == null && radio1 != null && !gone) await _cat.setRadio1(radio1);
    for (final MapEntry(key: kind, value: uuid) in picks.designated.entries) {
      if (uuid != null && _cat.nodeFor(uuid) != null && _cat.designatedFor(kind) != uuid) await _cat.setDesignated(kind, uuid);
    }
  }

  /// Only FlexRadio announces itself today, over a UDP broadcast the web
  /// build's transport can't open — starting discovery there would just
  /// bind a socket that never reports anything, and the Add pane
  /// would spin its "searching" state forever for no reason.
  bool get _canDiscover => _cat.registry.types.any((type) => type.discoverer != null && type.isSupportedOnThisPlatform);

  /// A Modal Pane, not a dialog card: the catalogue is a long list under
  /// pinned brand headers, and a header only earns its pin against the full
  /// height a pane gives it. `scrollable: false` because the pane scrolls
  /// nothing itself — the dialog's two flex regions manage their own.
  ///
  /// No "Done" button: a pane carries its own dismissal in the header, and
  /// there is never a choice to discard — every row here either pops with a
  /// pick or adds nothing.
  ///
  /// Discovery holds a bound UDP socket, so it runs only while the pane
  /// that shows its results is open — and the socket has to be released
  /// even if the pane throws, or `isDiscovering` stays true and every
  /// later Add silently reuses an orphaned subscription.
  Future<AddChoice?> _showAddDialog(
    BuildContext context, {
    required bool showDiscovery,
    Set<String>? categories,
    bool Function(EquipmentType type)? accepts,
  }) async {
    if (showDiscovery) _cat.startDiscovery();
    try {
      return await showModalPane<AddChoice>(
        context,
        title: context.t.settings.station.addTitle,
        scrollable: false,
        // Full height, always: the catalogue changes size as the operator works
        // it — a shelf folds open, a query narrows the list — and a card that
        // resized with it would walk every row under the pointer between one
        // keystroke and the next.
        fillHeight: true,
        closeLabel: context.t.common.done,
        builder: (context) => _addDialog(showDiscovery: showDiscovery, categories: categories, accepts: accepts),
      );
    } finally {
      if (showDiscovery) _cat.stopDiscovery();
    }
  }

  /// The Add Equipment pane's contents. A picker's [categories] list keys whatever the station
  /// tracks: the operator asking for one in a list has said they want it.
  AddEquipmentDialog _addDialog({required bool showDiscovery, Set<String>? categories, bool Function(EquipmentType type)? accepts}) => AddEquipmentDialog(
    cat: _cat,
    showDiscovery: showDiscovery,
    categories: categories,
    accepts: accepts,
    showKey: categories != null || services.settings.trackStationInfo && services.settings.stationInfoTrackedFields.contains('key'),
    showSdr: services.settings.experimentEnabled('fall') /* stored key, see experiments.yaml */,
    showSo2rSwitch: services.settings.experimentEnabled('so2r') /* stored key, see experiments.yaml */,
    showMidi: services.settings.experimentEnabled('midi') /* stored key, see experiments.yaml */,
    showDevelopmentTools: services.settings.developerMode,
    supportedVariants: _supportedVariants,
  );

  /// The inventory cut into its sections, in the order they are listed.
  ///
  /// Antenna switches, rotators and station controllers share Station Control,
  /// before the antennas they move; everything else that is not a radio or an
  /// antenna shares the last one: keys and keyers are each one or two nodes in
  /// a shack, and a heading apiece would be more heading than list.
  ///
  /// [peerRadios] is how many peers' radios the Transceivers section lists beside [nodes]'
  /// radios. [searching] drops that section too where it lists nothing: a heading over no rows
  /// would read as matches the search is not showing.
  List<({String title, String category, List<EquipmentNode> nodes})> _inventorySections(
    BuildContext context,
    List<EquipmentNode> nodes, {
    required int peerRadios,
    bool searching = false,
  }) {
    final st = context.t.settings.station;
    // A device is one row, however many receivers it has.
    List<EquipmentNode> inCategory(bool Function(String?) matches) => [
      for (final node in nodes)
        if (matches(_cat.typeFor(node)?.category) && _cat.deviceEntryFor(node.uuid) == node.uuid) node,
    ];

    // Station control is what moves the antennas: switches and rotators, and an Everyware server,
    // whose switches and rotors are listed under it.
    const control = {kCategoryAntennaSwitch, kCategoryRotator, kCategoryStationController};
    final transceivers = inCategory((category) => category == kCategoryTransceiver);
    final stationControl = _devicesUnderServers(inCategory(control.contains));
    final antennas = inCategory((category) => category == kCategoryAntenna);
    final other = inCategory((category) => category != kCategoryTransceiver && category != kCategoryAntenna && !control.contains(category));
    // Peers' radios count as Transceivers rows. That section shows unless a search leaves it
    // empty; the others only when they have something in them.
    final radios = transceivers.length + peerRadios;
    return [
      if (radios > 0 || !searching) (title: st.sectionTransceivers(count: radios), category: kCategoryTransceiver, nodes: transceivers),
      if (stationControl.isNotEmpty)
        (title: st.sectionStationControl(count: stationControl.length), category: kCategoryStationController, nodes: stationControl),
      if (antennas.isNotEmpty) (title: st.sectionAntennas(count: antennas.length), category: kCategoryAntenna, nodes: antennas),
      if (other.isNotEmpty) (title: st.sectionOtherEquipment(count: other.length), category: '', nodes: other),
    ];
  }

  /// See [EquipmentRegistry.offeredVariants].
  List<EquipmentType> _supportedVariants(EquipmentModel model, {EquipmentType? current}) => _cat.registry.offeredVariants(
    model,
    tx500Experiment: services.settings.experimentEnabled('500mp') /* stored key, see experiments.yaml */,
    current: current,
  );

  Future<void> _editEquipment(BuildContext context, EquipmentNode entry) async {
    // A device is edited as a whole, from its listed entry: a K4's Sub has no
    // name or settings of its own to edit.
    final node = _cat.nodeFor(_cat.deviceEntryFor(entry.uuid)) ?? entry;
    final type = _cat.typeFor(node);
    if (type == null) return;
    if (type.category == kCategoryMidi) return _editMidiController(context, node);

    await _openEditor(context, model: type.model, type: type, node: node);
  }

  /// The name field, how the radio is connected, and whatever that choice
  /// asks for, in one form that saves [node] as it is edited ([_saveEdited]),
  /// with Done rather than Cancel and Save. Completes once the editor and
  /// anything it started are done — a Remove's confirmation too — with whether
  /// [node] was removed in it.
  ///
  /// Every supported pairing's fields are rendered at once and narrowed with
  /// `visibleWhen`, rather than the form being rebuilt per transport. That is
  /// FormRenderer's own mechanism and it carries one contract with it (see
  /// its `_visibleElements` doc): a hidden field is still registered, still
  /// holds its value, and is still passed to the validator on submit. So
  /// everything below resolves the pairing from the `transport` value first
  /// and asks only that one — otherwise a serial port left over from a
  /// transport the operator switched away from would block the save.
  ///
  /// The upside of that same contract is what makes it worth it: switching
  /// transport and back keeps what was typed, with no state to thread.
  ///
  /// [addedOver] is the wiring from before [node] was added a moment ago from a picker
  /// ([_addFromList]): its editor offers Cancel and Save rather than Remove and Done, and Cancel —
  /// or any other way out but Save — removes it again, unasked, with the wiring put back. It still
  /// saves as it is edited, so a Connect in it reaches the device as it is on screen.
  Future<bool> _openEditor(
    BuildContext context, {
    required EquipmentModel model,
    required EquipmentType type,
    required EquipmentNode node,
    StationWiring? addedOver,
  }) async {
    final added = addedOver != null;
    final st = context.t.settings.station;
    final name = node.name;
    final config = node.config;
    final variants = _supportedVariants(model, current: type);
    // A model with one way in asks no question — the form is exactly what it
    // was before transports were selectable.
    final choosable = variants.length > 1;

    /// Which pairing the form is currently describing. Falls back to the one
    /// it opened on, so a missing or stale `transport` value can never leave
    /// this without a type to validate against.
    EquipmentType typeForState(Map<String, dynamic> state) {
      for (final candidate in variants) {
        if (candidate.transportKey == state['transport']) return candidate;
      }
      return type;
    }

    // Which secrets already exist — the keys only; the values stay in the
    // keychain and never enter this form. A stored password otherwise renders
    // as an empty box that looks like nothing was ever saved, and the obvious
    // fix (prefill it) is the one thing we must not do: the form's values are
    // written back on save, and a revealed secret field would show it.
    // A placeholder says "something is here" and costs nothing, because an
    // untouched field still submits empty, which CatService reads as
    // "unchanged".
    final storedSecrets = await _cat.storedSecretFields(node.uuid);
    if (!context.mounted) return false;

    // No-op for every transport except the web serial one, which uses this
    // to fetch and cache navigator.serial's already-granted device list
    // before configElements() (synchronous, so it can't await this itself)
    // reads it. Every offered pairing's transport gets prepared, not just
    // the selected one: they all render, so they all have to be ready before
    // the first build.
    Future<void> prepareVariants() async {
      for (final candidate in variants) {
        await candidate.transport.prepareConfigElements();
      }
    }

    await prepareVariants();
    if (!context.mounted) return false;
    // Fast enough that the status beside Connect and a rotator's readout keep
    // up — but rebuilds the connection's own fields, which enumerates serial
    // ports on the UI isolate, only every [_portRefresh] ([buildElements]'s `fresh`).
    const refreshEvery = _stateReadoutRefresh;
    final ticksPerPrepare = _portRefresh.inMilliseconds ~/ refreshEvery.inMilliseconds;
    var refreshTicks = 0;

    // The link's own rarely-touched fields — the serial lines, the USB
    // driver — belong with the connection they configure; the driver's —
    // the poll and meter cadences, a rotator's limits — with the rest. Told
    // apart by key, since the editor sees one merged list per pairing, and
    // by each transport's declared keys rather than its elements: building
    // those enumerates serial ports, and the form rebuilds every few seconds.
    final linkKeys = {for (final candidate in variants) ...candidate.transport.recognizedConfigKeys};
    final connects = choosable || linkKeys.isNotEmpty;
    // Saved equipment that opens a connection gets Connect under Connection —
    // an Everyware device too, which has no fields there of its own: its
    // Connect is its server's.
    final connectable = type.transportKey != NoneTransport.transportKey;

    // Reused whenever an action changes what's available to pick (a newly
    // granted USB device, say) — configElements() reflects the transport's
    // CURRENT state each time it's called, so rebuilding from it is enough;
    // nothing here needs to know what specifically changed.
    final audio = RadioAudioEditorFields(services, type.driver, config);

    List<Map<String, dynamic>>? connectionCache;
    // What the form last showed, which a save checks: one made as the pane closes has no live
    // context left to build the form again with.
    var shown = const <Map<String, dynamic>>[];
    List<Map<String, dynamic>> buildElements({bool fresh = true}) {
      if (fresh) connectionCache = null;
      final connection = connectionCache ??= [
        for (final candidate in variants)
          for (final element in _annotateChannels(candidate, node, context))
            // The switch's layout field is re-emitted under Wiring below,
            // where it belongs with the antenna links. Left here too it
            // would render twice, and FormRenderer would bind both boxes
            // to the one value.
            if (element['key'] != switchLayoutConfigKey)
              {
                ...element,
                if (storedSecrets.contains(element['key'])) 'placeholder': _storedSecretPlaceholder,
                // What a BLANK cadence field actually does, in the box where
                // the operator would otherwise assume 200. Per candidate, so
                // the serial pairing shows the number its baud rate can
                // afford and the network one beside it shows its own — the
                // whole reason the field is left blank by default is that
                // the answer is not the same on both.
                if (element['key'] == telemetryIntervalConfigKey)
                  // Through the TYPE, so the entry's own overrides and
                  // prefills are part of the question — the same reason
                  // telemetryMetersFor exists. Handed the node's raw stored
                  // map instead, a radio whose speed comes from its entry
                  // rather than from a box the operator touched computes as
                  // though the link had no stated speed at all.
                  'placeholder': '${candidate.defaultTelemetryIntervalFor(node.config).inMilliseconds}',
                // Only when there is a choice to hide behind: an unconditional
                // visibleWhen on a single-transport radio would depend on a
                // `transport` value no field sets. Beside the driver's own
                // condition, never over it: a rotator's elevation fields
                // hide for an az-only rotator on either transport.
                if (choosable)
                  'visibleWhen': [
                    ?element['visibleWhen'],
                    {'field': 'transport', 'equals': candidate.transportKey},
                  ],
              },
      ];
      // A pairing's troubleshooting notes (every note is collapsible
      // markdown, a registry test holds that): read only when something is
      // wrong, so they close the form rather than sit between the fields.
      bool isNote(Map<String, dynamic> element) => element['type'] == 'markdown' && element['collapsible'] == true;
      bool isAdvanced(Map<String, dynamic> element) => element['advanced'] == true && !isNote(element);
      bool isLinkAdvanced(Map<String, dynamic> element) => isAdvanced(element) && linkKeys.contains(element['key']);
      List<Map<String, dynamic>> addressRows(List<Map<String, dynamic>> rows) => _addressRows(rows, rotator: model.category == kCategoryRotator);
      return shown = [
        {'type': 'field', 'fieldType': 'text', 'key': 'name', 'label': st.name, 'description': st.nameDescription},
        // What the device is to the rest of the station, right under what it is called.
        ..._offersElements(context, node),
        // What the category itself asks first — an antenna's bands, a
        // receiver's radio — right under the name, ahead of Connection: an
        // antenna has no connection, and its bands are its main question.
        // Which of the operator's own enabled bands (Preferences → Bands)
        // this antenna covers. Lives here rather than in AntennaDriver's
        // own configElements(): a driver is pure data with no settings
        // access, and this list is exactly the operator's, not the
        // catalogue's.
        if (model.category == kCategoryAntenna)
          {
            'type': 'field',
            'fieldType': 'checkboxGroup',
            'key': 'bands',
            'label': st.antennaBands,
            'selectAll': true,
            'options': [
              for (final band in services.settings.enabledBands) {'value': band, 'label': band},
            ],
          },
        // The FILLED band: the editor's own top-level groups, with nothing
        // above them to say so (docs/design/user-interface.md § Settings
        // lists). Only for equipment that is connected at all — an antenna's
        // own fields are not a connection — and gone when the chosen pairing
        // asks nothing.
        if (connects || connectable) {'type': 'header', 'style': 'category', 'title': st.transport, 'hideWhenEmpty': true},
        if (choosable)
          {
            'type': 'field',
            'fieldType': 'segmented',
            'key': 'transport',
            // Announced, not drawn: the band above already shows it.
            'label': st.transport,
            'hideLabel': true,
            // The model's own ways in, then the placeholder, as segments;
            // the pairings derived for every model of its kind behind Other
            // (EquipmentModel.offersBehindOther).
            'options': [
              for (final candidate in variants)
                if (!model.offersBehindOther(candidate.variant)) {'value': candidate.transportKey, 'label': candidate.transportLabel},
            ],
            'moreOptions': [
              for (final candidate in variants)
                if (model.offersBehindOther(candidate.variant)) {'value': candidate.transportKey, 'label': candidate.transportLabel},
            ],
            'moreLabel': st.transportOther,
            // A pick joins the model's own ways in, ahead of "no control".
            'moreBefore': PlaceholderTransport.transportKey,
          },
        ...addressRows(connection.where((element) => !isAdvanced(element) && !isNote(element)).toList()),
        // Closed until asked for: holding a serial line high can key a
        // transmitter, and most operators never need to. FormRenderer hides
        // the fold whenever the chosen pairing has nothing in it, and opens
        // it on an error inside.
        {'type': 'disclosure', 'key': _advancedDisclosureKey, 'title': st.advancedSettings, 'elements': addressRows(connection.where(isLinkAdvanced).toList())},
        // Which of the radio's receivers each set on it is on, with the link it shares.
        if (model.category == kCategoryTransceiver) ..._receiverElements(context, node),
        if (connectable) ..._connectionRow(context, node),
        // Which of the operator's own antennas is on each of the switch's
        // antenna ports. Here rather than in the driver's own
        // configElements(): a driver is pure catalogue data with no access
        // to the station's inventory, and this list is the operator's
        // equipment, not the switch's.
        // What the switch is doing now, before how it is set up: an
        // operator opening this dialog mid-operation is looking for the
        // former, and the latter is answered once and rarely revisited.
        // Both bring their own bands, so they stand between Connection and
        // More rather than inside either.
        if (model.category == kCategoryAntennaSwitch) ...[..._switchCurrentState(context, node), ..._switchWiring(context, type, node)],
        if (model.category == kCategoryTransceiver) ..._radioJackWiring(context, node),
        if (model.category == kCategoryRotator) ...[..._rotatorCurrentState(context, node), ..._rotatorAntennas(context)],
        if (model.category == kCategoryAntenna) ..._antennaRotator(context),
        if (model.category == kCategoryAmplifier) ...[
          if (_cat.amplifierHeldOn(node.uuid)) {'type': 'markdown', 'text': st.amplifierHeldByDtr},
          if (type.driver.antennaPortCount > 0) ..._switchWiring(context, type, node),
        ],
        ..._everywareElements(context, model, node),
        // Everything else, last: the driver's rarely-touched fields — the
        // poll and meter cadences — and the pairing's troubleshooting
        // notes. Gone when the chosen pairing leaves nothing under it.
        {'type': 'header', 'style': 'category', 'title': st.moreBand, 'hideWhenEmpty': true},
        ...audio.more(context),
        ..._radioOwnSettings(context, type, node),
        ..._flexStationNameElements(context, model),
        ...addressRows(connection.where((element) => isAdvanced(element) && !isLinkAdvanced(element)).toList()),
        ...connection.where(isNote),
      ];
    }

    /// What [result] stores: its pairing, its name, and its settings.
    ({String typeKey, String name, Map<String, dynamic> config}) valuesFrom(Map<String, dynamic> result) => (
      typeKey: typeForState(result).key,
      name: (result['name'] as String? ?? '').trim(),
      // `transport` is the form's own discriminator, not a setting any
      // transport or driver reads — it leaves with the typeKey it chose.
      // Everything else stays, including fields belonging to a transport not
      // currently selected: switching back has to find them still there, and
      // `targetFor` narrows to what the connection actually needs anyway.
      // Merged over what was stored, not rebuilt from the form alone.
      // FormRenderer seeds its values from DECLARED FIELDS only, so a stored
      // key the form did not render is absent from `result` — and a wholesale
      // replace deletes it. That is reachable: an operator maps antennas to
      // all eight ports while the switch is disconnected, connects, and the
      // switch reports five of them as unwired, so those five link fields
      // stop rendering and Save silently drops the mapping.
      //
      // This is NOT the same as a field belonging to an unselected transport,
      // which the editor deliberately keeps: those DO render, hidden by
      // `visibleWhen`, so they are in `result` already.
      config: {
        // Under the stored values and the form's: a `devMode` field is not
        // rendered without developer mode, so it is absent from `result` —
        // and a key a validator requires (the placeholder's numbers) would
        // then be missing from a node added without it, which never connects.
        ...typeForState(result).defaultConfig,
        ...?_cat.nodeFor(node.uuid)?.config,
        for (final entry in result.entries)
          // The routing pickers are the switch's live state, not settings.
          // Storing one would put a stale claim about a relay into the
          // record, and the panel would then have two answers to which
          // antenna is live.
          // Nor are a rotator's target boxes, nor a Flex's Full Duplex: each is a command.
          // Nor an Everyware server's device switches: they fold into its list.
          if (entry.key != 'name' &&
              entry.key != 'transport' &&
              !isSwitchPortRoutingFormKey(entry.key) &&
              !isEditorCommandFormKey(entry.key) &&
              !isEverywareDeviceFormKey(entry.key))
            entry.key: entry.value,
        ...everywareDevicesFromForm(result),
      },
    );

    final initialState = <String, dynamic>{
      'name': name,
      // Every offered pairing's prefill, then the SELECTED one's on top:
      // two variants can name the same key, and the one the form actually
      // opens on is the one whose value belongs in the box. (A registry
      // self-check forbids them disagreeing at all, so this only decides
      // the order in which identical values land — it is the guard that
      // makes the merge safe, and this makes it correct anyway.)
      for (final candidate in variants) ...candidate.defaultConfig,
      ...type.defaultConfig,
      // A serial node's lines open where it connects them: a key it never
      // stored reads low at connect, so a prefill seeded here would tick a
      // box the connection ignores, and any save would then raise the line
      // — on a Digirig, keying the transmitter. Only a pairing that reads
      // the key: a placeholder or BLE node switched to serial here starts
      // from the prefill, as an added one does.
      if (type.transport is SerialTransportConfig) ...{serialRtsHighConfigKey: false, serialDtrHighConfigKey: false},
      ...config,
      ...everywareDeviceToggles(config),
      if (choosable) 'transport': type.transportKey,
      ...audio.initial,
      // Where each device port is pointing right now — live state, seeded
      // so the pickers open on the truth rather than blank. Last, so a key
      // collision could never let a stored value stand in for what the
      // switch just said.
      for (final port in _cat.stateFor(node.uuid).switchPorts) switchPortRoutingFormKey(port.key): ?port.selectedAntennaKey,
      // The wiring is the station's, not the node's: its fields open on the edges.
      ..._cat.wiringFormValues(node),
      ..._cat.rotationFormValues(node),
      ..._receiverFormValues(node),
    };

    // One save at a time, in the order the edits were made: each reads the node the last one wrote,
    // and is told the state the last one stored. A failing save leaves the chain able to run the next.
    var saving = Future<void>.value();
    var stored = initialState;
    // A reconnect runs beside the saves, never in their way: a connect that takes the login's whole
    // timeout must not hold the edits made meanwhile. One at a time, and edits made while one runs
    // ask for one more, not one each.
    Future<void>? relinking;
    var relinkAgain = false;
    var connectAfterPairing = false;
    // Set by Cancel on a device just added: what is still on its way to the node goes nowhere.
    var discarded = false;
    void relink({bool paired = false}) {
      if (discarded) return;
      connectAfterPairing = connectAfterPairing || paired;
      if (relinking != null) {
        relinkAgain = true;
        return;
      }
      final connectIfDisconnected = connectAfterPairing;
      connectAfterPairing = false;
      relinking = _relinkEdited(node.uuid, connectIfDisconnected: connectIfDisconnected).catchError(_editorSaveFailed).whenComplete(() {
        relinking = null;
        if (relinkAgain && !discarded) {
          relinkAgain = false;
          relink();
        }
      });
    }

    // What each Wiring field was last on with the operator's word: what a refused move goes back to.
    final settled = {...initialState};
    // The Wiring fields picked and not stored yet: a save that a failing field refuses keeps them.
    final picks = <String>{};
    // Null when the operator keeps things as they are, else this form's own fields the move empties.
    Future<Map<String, dynamic>?> settle(String key, dynamic value, Map<String, dynamic> values) async {
      final emptied = await _confirmMove(context, node, key, value, {...values});
      if (emptied == null) return null;
      settled.addAll({key: value, ...emptied});
      picks.add(key);
      return emptied;
    }

    void save(Map<String, dynamic> state) {
      // Autosaves carry the text typed into the form. Only submission redeems the link.
      final pairingValue = state[echocatPairingKey];
      final credentials = pairingValue is EchocatCredentials ? pairingValue : null;
      final next = state.containsKey(echocatPairingKey) ? ({...state}..remove(echocatPairingKey)) : state;
      if (credentials != null) {
        next[echocatPairingKey] = credentials.encode();
        next[echocatAddressKey] = credentials.address;
      }
      final picked = {...picks};
      saving = saving
          .then((_) async {
            if (discarded) return;
            final saved = await _saveEdited(
              node.uuid,
              typeForState(next),
              valuesFrom(next),
              next,
              stored,
              _fieldKeys(shown, developerMode: services.settings.developerMode).toList(),
              picked,
            );
            if (!saved.stored) return;
            stored = next;
            picks.removeAll(picked);
            if (credentials != null || saved.relink) relink(paired: credentials != null);
          })
          .catchError(_editorSaveFailed);
    }

    // Completes once a Remove's confirmation is answered: the pane is gone before it is asked.
    Future<bool>? removing;
    // Keep a successful redemption if another field needs correcting before Done.
    String? redeemedLink;
    EchocatCredentials? pairing;
    final done = await showFormPane(
      context,
      // The radio, not the pairing: how it is connected is a field inside the
      // form now, so putting it in the title too would contradict itself the
      // moment the operator changed it.
      formDefinition: {'title': model.name, 'elements': buildElements()},
      savesAsEdited: true,
      // The simulator knobs and the generic entries' keyer fields are
      // `devMode` elements: without this they never render, whatever the
      // setting says.
      developerMode: services.settings.developerMode,
      // Seeding every pairing up front is what makes switching transport
      // arrive at sensible defaults with no onChange plumbing — the fields of
      // a transport not currently chosen are inert until it is.
      initialState: initialState,
      // Runs per field on submit, so a bad address blocks the save and says
      // so on the address field rather than failing later at connect time.
      // Asks the pairing the form is currently on: a field belonging to a
      // transport the operator switched away from is not theirs to get right.
      validator: (key, value, values) async {
        final selected = typeForState(values);
        if (key == echocatPairingKey && selected.transport is EchocatTransportConfig) {
          final link = (value as String? ?? '').trim();
          if (link.isEmpty) return storedSecrets.contains(echocatPairingKey) ? null : st.echocatPairingRequired;
          return parseEchocatPairingLink(link) == null ? st.echocatInvalidLink : null;
        }
        return isSwitchPortRoutingFormKey(key) || isEditorCommandFormKey(key) ? null : _cat.validateEquipmentEditorField(selected, node, key, value, values);
      },
      transformer: (key, value, values) async {
        if (key != echocatPairingKey) return value;
        final transport = typeForState(values).transport;
        if (transport is! EchocatTransportConfig) return value;
        final link = (value as String? ?? '').trim();
        if (link.isEmpty) return '';
        if (link != redeemedLink) {
          pairing = await transport.pair(link);
          redeemedLink = link;
        }
        return pairing;
      },
      // A pairing's own field gets the companions its transport sets beside
      // it (a Bluetooth LE device's name). Routing a port is the one field
      // kind that acts as it is touched rather than on save: it is a command
      // to the switch, and an operator who cancels the pane has still moved
      // the relay. Returning no updates leaves the form's own value where the
      // operator put it; the switch's confirmation lands in the panel behind.
      // Then the edit is saved, with whatever it moved beside it.
      onChange: (key, value, values) async {
        if (_isReceiverFormKey(key)) return _receiverPicked(context, node, key, value);
        Future<Map<String, dynamic>?> changed() async {
          if (_radioOwnSettingChanged(node, key, value) case final updates?) return updates;
          if (!isSwitchPortRoutingFormKey(key)) return typeForState(values).fieldChanged(key, value, config: values);
          if (value is! String || value.isEmpty) return null;
          for (final port in _cat.stateFor(node.uuid).switchPorts) {
            if (switchPortRoutingFormKey(port.key) == key) _cat.selectAntenna(node.uuid, port.key, value);
          }
          return null;
        }

        final Map<String, dynamic>? updates;
        if (_movesWiring(key)) {
          updates = await settle(key, value, values);
          if (updates == null) return {key: settled[key]};
        } else {
          updates = await changed();
        }
        if (!isSwitchPortRoutingFormKey(key) && !isEditorCommandFormKey(key)) save({...values, key: value, ...?updates});
        return updates;
      },
      // A transport's own action — the web serial transport's "add a USB
      // device" option, so far, living inside the port field's own list —
      // CatService's layer speaks its own EquipmentActionResult rather
      // than importing halo_widgets, so this is the one place that
      // translates. A field an action fills in (a granted USB device, a new
      // antenna) is saved like a typed one.
      onAction: (actionKey, method, state) async {
        if (await _receiverActionPicked(context, node, actionKey, buildElements) case final picked?) return picked;
        if (!context.mounted) return null;
        if (_runRotatorAction(context, node, actionKey, state) case final rotated?) return rotated;
        final wiredBefore = _wiringFieldsNow(node);
        final edgesBefore = _cat.wiringNow.edges;
        if (await _runAddNewAction(context, actionKey, state, buildElements) case final added?) {
          // The new device's editor may have moved this one's wiring onto it: a field left showing
          // what it lost would take it back at the next save.
          final moved = {..._picksTaken(node, state, edgesBefore), ..._wiringFieldsMoved(wiredBefore, _wiringFieldsNow(node))};
          settled.addAll(moved);
          final updates = {...?added.fieldUpdates, ...moved};
          // Where the new device's editor connected this field itself, that is the pick: which of
          // its ports to use was chosen there, and the action only guesses the first.
          if (added.fieldUpdates?.entries.firstOrNull case MapEntry(
            :final key,
            :final value,
          ) when _movesWiring(key) && !(moved[key] is String && moved[key] != '')) {
            updates[key] = value;
            final emptied = context.mounted ? await settle(key, value, {...state, ...updates}) : null;
            updates.addAll(emptied ?? {key: settled[key]});
          }
          if (updates.isNotEmpty) save({...state, ...updates});
          return FormActionResult(message: added.message, fieldUpdates: updates, elements: added.elements);
        }
        final actionResult = await typeForState(state).runAction(actionKey, method, state);
        if (actionResult == null) return null;
        if (actionResult.fieldUpdates case final updates?) save({...state, ...updates});
        return FormActionResult(
          message: actionResult.message,
          fieldUpdates: actionResult.fieldUpdates,
          // A field changing might mean something newly exists to pick —
          // the granted device isn't in the ORIGINAL options at all, so
          // its own field alone isn't enough to make it selectable.
          elements: actionResult.fieldUpdates == null ? null : buildElements(),
        );
      },
      onDiscard: added ? () => discarded = true : null,
      // Closes the editor before confirming: the question is about the
      // equipment, and the pane left behind it would edit a node about to be gone.
      destructiveAction: added
          ? null
          : (
              label: st.remove,
              color: Theme.of(context).colorScheme.error,
              icon: MdiIcons.trashCanOutline,
              // showFormPane closes the pane before calling this, so all
              // that is left here is the confirmation.
              onPressed: () => removing = _removeEquipment(context, node),
            ),
      // Unlike Remove this does NOT close the editor — the report opens over
      // it (see showFormPane's secondaryAction). Of the device as stored now,
      // which is the editor's: it saves as it goes.
      secondaryAction: (
        label: st.report,
        onPressed: () {
          final current = _cat.nodeFor(node.uuid) ?? node;
          unawaited(
            showEquipmentReportDialog(context, services: services, node: current, type: _cat.typeFor(current) ?? type, state: _cat.stateFor(node.uuid)),
          );
        },
      ),
      // A USB cable plugged in while this pane is open should show up in the
      // port picker without closing and reopening the editor — that pause,
      // with the cable in hand, is exactly when the operator is looking at
      // this form. Every transport gets re-prepared and the whole element
      // list rebuilt, because the transport's own state is what
      // configElements() reads; showFormPane republishes only when the
      // result actually differs, so an untouched machine costs one
      // enumeration and no rebuild.
      refreshElements: (
        every: refreshEvery,
        build: () async {
          final portTick = ++refreshTicks % ticksPerPrepare == 0;
          if (portTick) await prepareVariants();
          return buildElements(fresh: portTick);
        },
      ),
    );
    // Done hands back the values it checked: saved too, in case the last edit was one a failing
    // field held back.
    if (done != null) save(done);
    await saving;
    if (discarded) {
      // Until none is running: a relink that was asked for again starts its next run as the
      // last one completes, and one connecting after the removal would bring the device back.
      for (var running = relinking; running != null; running = relinking) {
        await running;
      }
      await _cat.removeAdded(node.uuid, addedOver!);
      return true;
    }
    return await removing ?? false;
  }

  /// A MIDI controller's editor — see midi_controller_pane.dart for why it
  /// is not the equipment form. Remove closes the pane before confirming, as
  /// the form's own does.
  Future<void> _editMidiController(BuildContext context, EquipmentNode node) =>
      showMidiControllerPane(context, services: services, nodeUuid: node.uuid, onRemove: () => unawaited(_removeEquipment(context, node)));

  /// Whether [node] was removed: the operator confirms it first, under the name it has now.
  Future<bool> _removeEquipment(BuildContext context, EquipmentNode node) async {
    final st = context.t.settings.station;
    final confirmed = await showHaloDialog<bool>(
      context: context,
      builder: (context) => HaloDialog(
        title: Text(st.removeTitle(name: _displayName(_cat.nodeFor(node.uuid) ?? node))),
        content: Text(st.removeMessage),
        cancel: TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(context.t.common.cancel)),
        actions: [FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(st.remove))],
      ),
    );
    if (confirmed != true) return false;
    await _cat.removeNode(node.uuid);
    return true;
  }

  String _displayName(EquipmentNode node) => _cat.displayNameFor(node);

  @override
  Widget build(BuildContext context) {
    final content = _buildContent(context);
    if (!compact) return content;
    // The compact dialog's own footer, pinned under the scrolling content —
    // same shape as the Exports pane's (operation_export_panel.dart).
    return Column(
      children: [
        Expanded(child: content),
        _compactFooter(context),
      ],
    );
  }

  /// Stores [value] on [node], then reconnects it if it is connected: its
  /// session reads the setting when it starts, and a choice that waited for
  /// the next connect would leave HaLo driving the radio's front panel after
  /// the operator had told it to stop.
  Future<void> _applyScopeAdjust(EquipmentNode node, String value) async {
    final live = _cat.nodeFor(node.uuid) ?? node;
    await _cat.updateNode(live.copyWith(config: {...live.config, civScopeAdjustConfigKey: value}));
    if (_cat.stateFor(node.uuid).status != EquipmentStatus.connected) return;
    await _cat.disconnect(node.uuid);
    await _cat.connect(node.uuid);
  }

  /// The entry whose state [node]'s inventory row shows: the one a set logs from, A's before B's,
  /// and otherwise the one with most to say, as a K4 or Flex keeps a state per receiver and the
  /// one connected or failing may be any of them.
  String _inventoryEntryOf(EquipmentNode node) {
    final entries = _cat.entriesOf(node.uuid);
    final radio2 = _cat.radio2;
    if (entries.firstWhereOrNull(_cat.isRadio1) case final entry?) return entry;
    if (radio2 != null && entries.contains(radio2)) return radio2;
    int rank(String entry) => switch (deviceLinkOf(_cat.stateFor(entry))) {
      DeviceLink.failed => 0,
      DeviceLink.up => 1,
      DeviceLink.idle => _cat.stateFor(entry).status == EquipmentStatus.disconnected ? 3 : 2,
    };
    return entries.sortedBy<num>(rank).firstOrNull ?? node.uuid;
  }

  /// The dropdown's value for a peer radio. Namespaced because the list is
  /// shared with local nodes and both are keyed by a uuid — one that means
  /// "a node in THIS station" and one that does not.
  static String? _peerValue(PeerRadioSelection? selection) => selection == null ? null : peerRadioValue(selection);

  static PeerRadioSelection _selectionFor(PeerRemoteRadio peer) =>
      PeerRadioSelection(deviceId: peer.deviceId, radioId: peer.radio.id, deviceName: peer.deviceName, radioName: peer.radio.name);

  /// One list, because there is one main VFO — see `CatService.radio1`, the
  /// single slot both kinds of pick are written to.
  ///
  /// The pick is rebuilt from the VALUE rather than looked up in the current
  /// offers, and that is the whole point: a menu's items are captured when it
  /// opens, so the peer can be gone by the time the operator taps one. A
  /// lookup would then match nothing and this would return having done
  /// nothing — while the dropdown has already adopted the tapped value, which
  /// now names no item at all.
  Future<void> _onMainVfoPicked(String? value) async {
    final picked = peerRadioSelectionFromValue(value);
    if (picked == null) return _cat.setRadio1(value == null ? null : LocalRadio(value));
    // Names from the live offer when there is one, and otherwise from the
    // pick being replaced — which is the same radio when the operator has
    // simply re-tapped an entry that went unavailable under them.
    final offered = services.peerRemoteRadios.find(picked.deviceId, picked.radioId);
    final kept = switch (_cat.radio1) {
      PeerRadio(:final selection) when selection.matches(picked.deviceId, picked.radioId) => selection,
      _ => null,
    };
    return _cat.setRadio1(
      PeerRadio(
        PeerRadioSelection(
          deviceId: picked.deviceId,
          radioId: picked.radioId,
          deviceName: offered?.deviceName ?? kept?.deviceName ?? '',
          radioName: offered?.radio.name ?? kept?.radioName ?? '',
        ),
      ),
    );
  }

  /// The rig the logging panel follows, first in the panel. Picking another
  /// is this row's menu, or the icon on an inventory row.
  Widget _currentTransceiverRow(
    BuildContext context, {
    required String? localRadio1,
    required PeerRadioSelection? selection,
    required PeerRadioSelection? absentSelection,
  }) {
    final st = context.t.settings.station;
    return TransceiverMenu(
      rows: _transceiverChoices,
      builder: (context, toggle) {
        final picker = SizedBox.square(
          dimension: transceiverPickerWidth,
          child: IconButton(
            icon: Icon(MdiIcons.menuDown, semanticLabel: st.chooseTransceiver),
            onPressed: toggle,
          ),
        );
        if (selection != null) {
          return PeerVfoTile(
            selection: selection,
            available: absentSelection == null,
            picker: picker,
            onTap: () => showPeerRadioElsewhere(
              context,
              radio: selection.radioName.isEmpty ? selection.radioId : selection.radioName,
              device: selection.deviceName.isEmpty ? selection.deviceId : selection.deviceName,
            ),
          );
        }
        final node = localRadio1 == null ? null : _cat.nodeFor(localRadio1);
        final so2r = services.settings.experimentEnabled('so2r') /* stored key, see experiments.yaml */;
        if (node == null) {
          // Nothing to edit, so the whole row is the way to pick one.
          return CurrentRowFrame(
            leading: picker,
            child: ListTile(
              leading: const TransceiverGlyph.bare(inUse: false),
              title: Text(st.noTransceiverSelected),
              onTap: toggle,
              mouseCursor: SystemMouseCursors.click,
            ),
          );
        }
        return CurrentTransceiverTile(
          displayName: so2r ? st.so2rRadioName(radio: 'A', name: _displayName(node)) : _displayName(node),
          channel: _cat.channelNameFor(node),
          onCloseChannel: _cat.canCloseFlexSlice(node.uuid) ? () => _closeFlexSlice(context, node.uuid) : null,
          connection: connectionTextFor(context, _cat.typeFor(node), node.config),
          transportType: _cat.typeFor(node),
          state: _cat.stateFor(node.uuid),
          unconfigured: _cat.typeFor(node)?.isUnconfigured(node.config) ?? false,
          onEdit: () => _editEquipment(context, node),
          onConnect: () => _cat.connect(node.uuid),
          onDisconnect: () => _cat.disconnect(node.uuid),
          picker: picker,
        );
      },
    );
  }

  /// Every radio the main VFO could follow — this station's, the peers', and
  /// none — as the inventory's rows. A tap anywhere on a row picks it.
  List<Widget> _transceiverChoices(BuildContext context, VoidCallback close) {
    final st = context.t.settings.station;
    final selection = switch (_cat.radio1) {
      PeerRadio(:final selection) => selection,
      _ => null,
    };
    void pick(String? value) {
      close();
      unawaited(_onMainVfoPicked(value));
    }

    return [
      for (final device in _pickableRadios) _radioPickerRow(context, device, radioB: false, close: close),
      for (final peer in services.peerRemoteRadios.all)
        TransceiverRow(
          name: peer.radio.name,
          connection: st.peerRadioOnDevice(device: peer.deviceName),
          connectionIcon: MdiIcons.lan,
          selected: selection?.matches(peer.deviceId, peer.radio.id) ?? false,
          onSelect: () => pick(_peerValue(_selectionFor(peer))),
          onEdit: () => pick(_peerValue(_selectionFor(peer))),
        ),
      TransceiverRow(name: st.noTransceiver, connection: '', selected: _cat.radio1 == null, onSelect: () => pick(null), onEdit: () => pick(null)),
      _addRadioMenuRow(context, close, radioB: false),
    ];
  }

  Widget _buildContent(BuildContext context) {
    final st = context.t.settings.station;

    return ListenableBuilder(
      // Settings as well as CAT: the panel draws settings' choices too, and
      // listening to one left the other's changes invisible until something
      // else happened to rebuild this. The SO2R box's audio is its row's
      // reading, and changes without the service.
      listenable: Listenable.merge([_cat, services.settings, services.peerRemoteRadios, _cat.so2rAudio]),
      builder: (context, _) {
        final rowInset = _rowInset(context);
        final detailsInset = EdgeInsets.only(left: currentRowDetailsInset(context), right: rowInset.right);
        // The current rig's ground, half way back to the surface, so the rig
        // reads as the band's content rather than more heading — and its
        // details, under it, as the rig's.
        final rigGround = Color.lerp(Theme.of(context).colorScheme.surface, haloCategoryBandColor(context), 0.5)!;
        final nodes = _cat.nodes;
        final antennas = [
          for (final node in nodes)
            if (_cat.typeFor(node)?.category == kCategoryAntenna) node,
        ];
        // What keys the messages — a keyer, or a radio whose CAT can — and,
        // apart from it, the paddle a contact logs.
        final loggedKeys = loggedKeyNodes(services);
        // A peer's radio is picked from the same list as this device's own:
        // it drives the same one `vfoA`, so offering a second control for it
        // would be offering two answers to one question (HALO-416).
        final selection = switch (_cat.radio1) {
          PeerRadio(:final selection) => selection,
          _ => null,
        };
        final localRadio1 = switch (_cat.radio1) {
          LocalRadio(:final uuid) => uuid,
          _ => null,
        };
        final peerRadios = services.peerRemoteRadios.all;
        final so2r = services.settings.experimentEnabled('so2r') /* stored key, see experiments.yaml */;
        // A selection whose peer is not here stays SHOWN and selected, said
        // to be unavailable — dropping it would silently hand the VFO back
        // to a local radio the operator had deliberately stepped off, and
        // the pick is what re-engages by itself when the peer returns.
        final absentSelection = selection != null && !peerRadios.any((r) => selection.matches(r.deviceId, r.radio.id)) ? selection : null;

        final keyOutside = services.settings.trackStationInfo && services.settings.stationInfoTrackedFields.contains('key');
        final radio2 = so2r ? _cat.radio2 : null;
        // The station's, under both sets: where the station is.
        final operatorLines = [
          // On a Material of the ground's own colour, as Radio B's row is: the
          // block's ColoredBox would hide the tiles' ink.
          if (_cat.gpsReceiverNodes.isNotEmpty)
            Material(
              color: rigGround,
              child: Padding(
                padding: const EdgeInsets.only(bottom: Space.md),
                child: _gpsSourceRow(context),
              ),
            ),
        ];

        return StationExpansionScope(
          builder: (context, expanded, toggle) => SectionedListView(
            padding: const EdgeInsets.only(bottom: Space.md),
            children: [
              // What the station IS right now, one block per logging set: its
              // radio, then the antenna and key that go with it, then the
              // rest. Set A's radio rides IN the band, pinned with it:
              // it is what the category is about, and it stays in view while
              // the rest of the page scrolls under it.
              CategoryBand(
                st.currentConfiguration,
                below: Material(
                  color: rigGround,
                  child: _currentTransceiverRow(context, localRadio1: localRadio1, selection: selection, absentSelection: absentSelection),
                ),
              ),
              // Which key a QSO's captured station info should credit, on the
              // rig's ground under it, when the operator
              // tracks it, since then it changes as often as the antenna does.
              // The sets' antennas are picked under Radio Controls, in the
              // compact dialog, and nowhere on this page.
              if (keyOutside && loggedKeys.isNotEmpty)
                ColoredBox(
                  color: rigGround,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(detailsInset.left, Space.md, detailsInset.right, Space.md),
                    child: Column(
                      spacing: Space.md,
                      children: [
                        if (keyOutside && loggedKeys.isNotEmpty)
                          DesignationDropdown(
                            key: ValueKey('loggedKey:${_cat.designatedFor(kDesignationLoggedKey)}'),
                            label: st.loggedKey,
                            nodes: loggedKeys,
                            selected: _cat.designatedFor(kDesignationLoggedKey),
                            displayName: _displayName,
                            noneLabel: st.noneSelected,
                            onChanged: (uuid) => unawaited(_cat.setDesignated(kDesignationLoggedKey, uuid)),
                            onAdd: () => _addFromList(context, const {kCategoryKey}),
                          ),
                      ],
                    ),
                  ),
                ),
              // Set B's block. Slivers of its own, so it ends set A's fold
              // rather than folding with it.
              if (so2r)
                SectionedSlivers(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Material(
                        color: rigGround,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const SizedBox(height: Space.lg),
                            _radio2Row(context),
                            if (radio2 != null && keyOutside && loggedKeys.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: Space.md),
                                child: _radio2PickRow(context, kDesignationLoggedKey, loggedKeys, inset: detailsInset),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              // How the sets' radios are heard and keyed, after the radios and before what their
              // antennas depend on (docs/design/audio.md § 11.2).
              ?_audioSetupRow(context, ground: rigGround),
              ..._antennaSwitchRows(context, ground: rigGround),
              if (operatorLines.isNotEmpty)
                SectionedSlivers(
                  slivers: [
                    SliverToBoxAdapter(
                      child: ColoredBox(
                        color: rigGround,
                        child: Padding(
                          padding: const EdgeInsets.only(top: Space.lg),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: operatorLines),
                        ),
                      ),
                    ),
                  ],
                ),
              // Room at the foot of the rig's ground, before the inventory.
              SectionedSlivers(
                slivers: [
                  SliverToBoxAdapter(
                    child: ColoredBox(
                      color: rigGround,
                      child: const SizedBox(height: Space.lg),
                    ),
                  ),
                ],
              ),
              // What is in use, as quick-glance connect/status rows: the rig driving the main VFO
              // above, the SO2R switcher and the key when they are devices of their own. The whole
              // station is the inventory's pane, behind its row under CAT Control Preferences.
              if (compact) CategoryBand(st.equipmentInUse),
              if (compact) ...[
                // The SO2R switcher, when it is a device of its own.
                if (_cat.so2rSwitch case final uuid? when uuid != so2rSwitchRadios && uuid != so2rSwitchComputer)
                  if (_cat.nodeFor(uuid) case final node?)
                    EquipmentTile(
                      node: node,
                      type: _cat.typeFor(node),
                      state: _cat.stateFor(uuid),
                      so2rAudio: _cat.so2rAudio.value,
                      displayName: _displayName(node),
                      isMainVfo: false,
                      onEdit: () => _editEquipment(context, node),
                      onRemoveUnknown: () => _removeEquipment(context, node),
                      onConnect: () => _cat.connect(uuid),
                      onDisconnect: () => _cat.disconnect(uuid),
                    ),
                // And the keyer in use, when it is a device of its own: the
                // row above is where it gets connected, so a radio keying
                // through its own CAT session must not draw a second row.
                if (_cat.designatedKeyerNode case final keyer?)
                  if (!_cat.isRadio1(keyer.uuid))
                    EquipmentTile(
                      node: keyer,
                      type: _cat.typeFor(keyer),
                      state: _cat.stateFor(keyer.uuid),
                      displayName: _displayName(keyer),
                      isMainVfo: false,
                      onEdit: () => _editEquipment(context, keyer),
                      onRemoveUnknown: () => _removeEquipment(context, keyer),
                      onConnect: () => _cat.connect(keyer.uuid),
                      onDisconnect: () => _cat.disconnect(keyer.uuid),
                    ),
              ],
              // The antennas each set is on, where the operator changes them while logging.
              if (compact && antennas.isNotEmpty) ...[
                Padding(padding: EdgeInsets.fromLTRB(rowInset.left, Space.md, rowInset.right, Space.md), child: _antennaPickers(context, antennas)),
                if (radio2 != null) _antennaPickers(context, antennas, radio: radio2, inset: rowInset),
              ],
              // The mix's levels first, as Audio Mixing has them without its devices; then mode,
              // power and its amplifier, then split, a gap between each.
              if (compact && AudioMixingRow.shows(services)) ...[
                ...AudioMixingRow.details(context, services, inset: rowInset, pickers: false),
                const SizedBox(height: Space.md),
              ],
              if (compact) _powerField(context, inset: rowInset),
              if (compact)
                ?switch (_splitRow(context, inset: rowInset)) {
                  final row? => Padding(
                    padding: const EdgeInsets.only(top: Space.xl),
                    child: row,
                  ),
                  null => null,
                },
              if (!compact) ...[
                // Its own sliver, not a row: as a row it would belong to the
                // band above.
                const SectionedSlivers(
                  slivers: [SliverToBoxAdapter(child: SizedBox(height: Space.xl * 2))],
                ),
                // The CAT Control preferences, the same rows Application
                // Preferences shows, less its link back to this panel.
                CategoryBand(st.catControlPreferences),
                ListTile(
                  leading: Icon(MdiIcons.formatListBulleted),
                  // Bold, as every settings row's title is: it is one of CAT Control Preferences' rows.
                  title: Text(st.equipmentInventory, style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
                  subtitle: Text(st.equipmentInventoryDescription(count: _cat.nodes.where((node) => _cat.deviceEntryFor(node.uuid) == node.uuid).length)),
                  trailing: Icon(MdiIcons.chevronRight),
                  onTap: () => _showInventory(context),
                  mouseCursor: SystemMouseCursors.click,
                ),
                settingsGroupRows(services: services, groupKey: 'radio', excludeKeys: const {moreStationSettingsKey, stationConfigurationSectionKey}),
              ],
            ],
          ),
        );
      },
    );
  }

  /// Right after the current rig's row — the quick dialog's one write-in
  /// field among its pickers, though "write-in" undersells it once a rig is
  /// connected: a commit goes to the app's VFO ([Vfo.power]), which CAT
  /// forwards to radio1's session exactly as it forwards a typed frequency.
  /// The CAT reading, when there is one, still wins on the next external
  /// update — this only ever pushes a value.
  ///
  /// Sized to 4 digits (no legal amateur power runs to 5) rather than
  /// stretching the row, with "Watts" after it — baseline-aligned with the
  /// field's own text, not merely centered beside it — standing in for the
  /// unit label a bare number field doesn't carry. The mode comes before it, and an
  /// amplifier in line after, as the Power logging control shows it, wrapping where they don't fit.
  Widget _powerField(BuildContext context, {required EdgeInsets inset}) {
    final st = context.t.settings.station;
    final style = Theme.of(context).textTheme.titleMedium ?? const TextStyle();
    // 4 digits' width, plus poloFieldDecoration's own horizontal content
    // padding (theme.dart) and a small caret allowance — everything the
    // field needs beyond the glyphs themselves.
    final scale = MediaQuery.textScalerOf(context).scale(1.0);
    final fieldWidth = textWidth(context, '0000', style) + 8 * scale + 3 * scale;
    return Padding(
      padding: EdgeInsets.fromLTRB(inset.left, Space.md, inset.right, Space.md),
      child: _PowerField(
        power: _cat.displayedPower,
        label: st.trackFieldPower,
        wattsLabel: st.watts,
        width: fieldWidth,
        style: style,
        onCommit: (watts) => services.radio.setVfo('vfoA', power: watts, clearPower: watts == null),
        amplifier: amplifierHookup(_cat, _cat.amplifierInLine()),
        band: services.radio.vfoA.band,
        leading: _cat.radio1SettableModes.isEmpty ? null : RadioModeField(cat: _cat),
      ),
    );
  }

  /// Split for the current radio, where its driver sets it ([CatSplit.canSplit]): the switch, and
  /// which way a tune goes while split — Normal to the transmitter, Running to the receiver
  /// ([SplitSettings.splitRunning]); then Swap A/B to trade where it transmits and where it
  /// listens, and Copy A to B to put the transmitter where it listens (docs/design/cat.md § Split,
  /// and a second receiver). Each writes the app's VFO, which CAT forwards.
  Widget? _splitRow(BuildContext context, {required EdgeInsets inset}) {
    final uuid = _cat.localRadio1;
    if (uuid == null || !_cat.canSplit(uuid)) return null;
    final st = context.t.settings.station;
    final radio = services.radio, settings = services.settings;
    return ListenableBuilder(
      listenable: Listenable.merge([radio, settings]),
      builder: (context, _) {
        final vfo = radio.vfoA;
        final (rx, tx) = (vfo.freq, vfo.txFreq);
        final modes = [
          (running: false, short: st.splitNormal, long: st.splitNormalDetail),
          (running: true, short: st.splitRunning, long: st.splitRunningDetail),
        ];
        final valueStyle = Theme.of(context).textTheme.titleMedium ?? const TextStyle();
        double widest(Iterable<String> texts) => texts.map((text) => textWidth(context, text, valueStyle)).reduce(math.max);
        final fieldWidth = widest([st.splitMode, for (final m in modes) m.short]) + 16 + 32;
        final controls = <Widget>[
          // A switch has no baseline of its own: a line of the row's text centred on it gives it
          // one, so it sits centred on the words beside it rather than at the row's top.
          Stack(
            alignment: Alignment.center,
            children: [
              Switch(
                value: tx != null,
                onChanged: rx == null ? null : (on) => on ? radio.setVfo('vfoA', txFreq: rx) : radio.setVfo('vfoA', clearTxFreq: true),
              ),
              Text(' ', style: valueStyle),
            ],
          ),
          const SizedBox(width: Space.sm),
          Text(st.split, style: valueStyle),
          const SizedBox(width: Space.md),
          // As wide as its label or the longer name, plus the field's padding and the trailing
          // icon, as the radio's mode field is; its menu as wide as the longer explanation.
          SizedBox(
            width: fieldWidth,
            child: InputDecorator(
              decoration: poloFieldDecoration(context, st.splitMode),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<bool>(
                  isExpanded: true,
                  isDense: true,
                  value: settings.splitRunning,
                  icon: dropdownTrailingIcon,
                  menuWidth: widest([for (final m in modes) m.long]) + 48,
                  // Open, each says what it does; closed, only its name.
                  selectedItemBuilder: (context) => [for (final m in modes) Text(m.short)],
                  items: [for (final m in modes) DropdownMenuItem(value: m.running, child: Text(m.long))],
                  onChanged: (running) => running == null ? null : settings.setSplitRunning(running),
                ),
              ),
            ),
          ),
        ];
        final buttons = <Widget>[
          OutlinedButton(
            onPressed: rx == null || tx == null ? null : () => radio.setVfo('vfoA', freq: tx, txFreq: rx),
            child: Text(st.splitSwap),
          ),
          const SizedBox(width: Space.sm),
          OutlinedButton(
            onPressed: rx == null || tx == null || rx == tx ? null : () => radio.setVfo('vfoA', txFreq: rx),
            child: Text(st.splitCopy),
          ),
        ];
        // What one line needs: the switch at its tap target's width, the words and the field, and
        // each button's label with the button's own padding. Short of it, the buttons go under.
        final buttonStyle = Theme.of(context).textTheme.labelLarge ?? const TextStyle();
        final oneLine =
            kMinInteractiveDimension +
            Space.sm +
            textWidth(context, st.split, valueStyle) +
            Space.md +
            fieldWidth +
            Space.md +
            [st.splitSwap, st.splitCopy].map((label) => textWidth(context, label, buttonStyle) + 48).reduce((a, b) => a + b) +
            Space.sm;
        // On one baseline, the field's value, the buttons' labels and "Split" alike, as the power
        // field's "Watts" is.
        Widget line(List<Widget> children) => Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: children);
        return Padding(
          padding: EdgeInsets.fromLTRB(inset.left, 0, inset.right, Space.md),
          child: LayoutBuilder(
            builder: (context, constraints) => constraints.maxWidth >= oneLine
                ? line([...controls, const SizedBox(width: Space.md), ...buttons])
                : Column(crossAxisAlignment: CrossAxisAlignment.start, spacing: Space.sm, children: [line(controls), line(buttons)]),
          ),
        );
      },
    );
  }

  /// "More Settings" (leading) and "Done" (trailing) — [destructive] is used
  /// only for its LEADING position, the sole slot `haloDialogFooterRow`
  /// offers opposite the primary/cancel group; "More Settings" itself
  /// destroys nothing.
  Widget _compactFooter(BuildContext context) {
    final st = context.t.settings.station;
    return haloDialogFooterBand(
      context,
      destructive: TextButton(onPressed: onMoreSettings, child: Text(st.moreSettings)),
      cancel: TextButton(onPressed: () => Navigator.of(context).maybePop(), child: Text(context.t.common.done)),
    );
  }
}
