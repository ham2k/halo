// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Everything the station is made of, in a pane of its own behind the Station page's Equipment
// Inventory row: the page is what is in use, and every picker on it adds what it lists.

part of 'station_panel.dart';

extension _Inventory on StationPanel {
  /// The inventory's pane, with Add in its header: adding is what it is for.
  Future<void> _showInventory(BuildContext context) {
    final st = context.t.settings.station;
    return showModalPane<void>(
      context,
      title: st.equipmentInventory,
      scrollable: false,
      closeLabel: context.t.common.done,
      headerActions: [
        Builder(
          builder: (paneContext) =>
              FilledButton.icon(icon: const Icon(MdiIcons.plus, size: 18), label: Text(st.add), onPressed: () => _addEquipment(paneContext)),
        ),
      ],
      // Full height: the list changes size as a search narrows it, and a card that shrank with it
      // would move the search field out from under the operator's typing.
      fillHeight: true,
      builder: (paneContext) => _InventoryPane(panel: this),
    );
  }

  /// The inventory's rows, under a heading per kind, narrowed to what [query] matches: a device by
  /// its name or how it is connected, a peer's radio by its name or its device's. Every heading
  /// stays open: the pane is the whole list, and a search is how it is narrowed.
  List<Widget> _inventoryRows(BuildContext context, String query) {
    final st = context.t.settings.station;
    bool matches(List<String> words) => query.isEmpty || matchesWordStart(words.join(' ').toLowerCase(), query);
    final nodes = [
      for (final node in _cat.nodes)
        if (matches([_displayName(node), connectionTextFor(context, _cat.typeFor(node), node.config), _cat.typeFor(node)?.model.name ?? ''])) node,
    ];
    final selection = switch (_cat.radio1) {
      PeerRadio(:final selection) => selection,
      _ => null,
    };
    final allPeerRadios = services.peerRemoteRadios.all;
    final peerRadios = [
      for (final peer in allPeerRadios)
        if (matches([peer.radio.name, peer.deviceName])) peer,
    ];
    final absentSelection = selection != null && !allPeerRadios.any((r) => selection.matches(r.deviceId, r.radio.id)) ? selection : null;
    // Keep nullable peer field reads outside the inventory loop. Dart
    // 3.12.2 AOT hoists radioName.isEmpty above the null guard when this
    // row is built inside that loop, crashing macOS release builds with
    // a local radio selected. See docs/quirks.md.
    final absentPeerRow = absentSelection == null || !matches([absentSelection.radioName, absentSelection.radioId, absentSelection.deviceName])
        ? null
        : TransceiverRow(
            name: absentSelection.radioName.isEmpty ? absentSelection.radioId : absentSelection.radioName,
            connection: st.peerRadioNotAvailable,
            connectionIcon: MdiIcons.lan,
            selected: true,
            unavailable: true,
            onEdit: () => showPeerRadioElsewhere(
              context,
              radio: absentSelection.radioName.isEmpty ? absentSelection.radioId : absentSelection.radioName,
              device: absentSelection.deviceName.isEmpty ? absentSelection.deviceId : absentSelection.deviceName,
            ),
          );
    return [
      if (_cat.nodes.isEmpty)
        ListTile(title: Text(st.none))
      else if (nodes.isEmpty && peerRadios.isEmpty && absentPeerRow == null)
        ListTile(title: Text(st.inventoryNoMatches)),
      // Under the category, one section per kind — a shack's radios
      // are not a list its antennas belong in. A section with nothing
      // in it is absent rather than empty: an operator with no
      // antennas configured is not owed a heading saying so.
      for (final section in _inventorySections(
        context,
        nodes,
        peerRadios: peerRadios.length + (absentPeerRow == null ? 0 : 1),
        searching: query.isNotEmpty,
      )) ...[
        SectionHeader(section.title),
        for (final node in section.nodes)
          if (section.category == kCategoryTransceiver && _cat.typeFor(node) != null)
            // No channel beside the name: the row is the device, a K4
            // with both its receivers or a Flex with all its slices,
            // and which one a set logs from is picked, not listed.
            // It is in use, and reads as, whichever entry set A logs
            // from: a Flex on slice B is not offered its slice A.
            TransceiverRow(
              name: _displayName(node),
              connection: connectionTextFor(context, _cat.typeFor(node), node.config),
              transportType: _cat.typeFor(node),
              selected: inStation(_cat, node.uuid),
              onEdit: () => _editEquipment(context, node),
              state: _cat.stateFor(_inventoryEntryOf(node)),
              unconfigured: _cat.typeFor(node)?.isUnconfigured(node.config) ?? false,
            )
          else
            EquipmentTile(
              node: node,
              type: _cat.typeFor(node),
              state: _cat.stateFor(node.uuid),
              displayName: _displayName(node),
              isMainVfo: _cat.isRadio1(node.uuid),
              onEdit: () => _editEquipment(context, node),
              onRemoveUnknown: () => _removeEquipment(context, node),
              onConnect: () => _cat.connect(node.uuid),
              onDisconnect: () => _cat.disconnect(node.uuid),
              plug: false,
              inStation: inStation(_cat, node.uuid),
              so2rAudio: _cat.so2rSwitch == node.uuid ? _cat.so2rAudio.value : null,
            ),
        // A peer's radio is picked from the same list as this
        // device's own: it drives the same one `vfoA`, so a second
        // control for it would offer two answers to one question.
        if (section.category == kCategoryTransceiver) ...[
          for (final peer in peerRadios)
            TransceiverRow(
              name: peer.radio.name,
              connection: st.peerRadioOnDevice(device: peer.deviceName),
              connectionIcon: MdiIcons.lan,
              selected: selection?.matches(peer.deviceId, peer.radio.id) ?? false,
              onEdit: () => showPeerRadioElsewhere(context, radio: peer.radio.name, device: peer.deviceName),
            ),
          ?absentPeerRow,
        ],
      ],
    ];
  }
}

/// The inventory pane's body: a search field over the list, which owns the field's controller.
class _InventoryPane extends StatefulWidget {
  final StationPanel panel;

  const _InventoryPane({required this.panel});

  @override
  State<_InventoryPane> createState() => _InventoryPaneState();
}

class _InventoryPaneState extends State<_InventoryPane> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final panel = widget.panel;
    final query = _search.text.trim().toLowerCase();
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(8));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(Space.xxl, Space.lg, Space.xxl, 0),
          child: TextField(
            // Per docs/design/user-interface.md: focusing a field must not select what is in it.
            selectAllOnFocus: false,
            controller: _search,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              isDense: true,
              prefixIcon: const Icon(MdiIcons.magnify, size: 18),
              suffixIcon: query.isEmpty
                  ? null
                  : IconButton(
                      icon: Icon(MdiIcons.close, size: 18, semanticLabel: context.t.formChrome.clear),
                      onPressed: () => setState(_search.clear),
                    ),
              hintText: context.t.settings.station.searchHint,
              border: border,
              enabledBorder: border,
              focusedBorder: haloFocusedBorder(border, context),
            ),
          ),
        ),
        Expanded(
          // Rows inset from the card's edges as a form pane's are: the row theme carries the inset,
          // so a heading's band still runs edge to edge.
          child: ListTileTheme.merge(
            contentPadding: const EdgeInsets.symmetric(horizontal: Space.xxl),
            child: ListenableBuilder(
              listenable: Listenable.merge([panel._cat, panel.services.peerRemoteRadios, panel._cat.so2rAudio]),
              builder: (context, _) => SectionedListView(
                padding: const EdgeInsets.symmetric(vertical: Space.lg),
                children: panel._inventoryRows(context, query),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
