// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The rows Station Configuration is built from — the current transceiver,
// the inventory's rows, and the small pieces they share. Split from
// station_panel.dart, which assembles them.

import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'equipment_glyphs.dart';
import '../services/cat/equipment.dart';
import '../services/cat/equipment_registry.dart';
import 'operation/radio/radio_faces.dart' show powerText;
import '../services/cat/transports/none_transport.dart';
import '../services/cat/transports/everyware_transport.dart' show EverywareDeviceTransport;
import '../services/cat/transports/serial_transport_config.dart';
import '../services/peer/peer_station_radios.dart';
import '../services/cat/cat_service.dart';
import '../services/cat/radio_modes.dart';
import 'device_row.dart';

/// Which of the panel's folding sections are open — the inventory's, and
/// the current transceiver's More details. Above the list rather than in each
/// header, because a [SectionHeader] must be a direct child of the
/// [SectionedListView] and so cannot hold state of its own. Everything starts
/// closed: the current transceiver above says what is in use, and the rest
/// is visited to change it.
class StationExpansionScope extends StatefulWidget {
  final Widget Function(BuildContext context, Set<String> expanded, void Function(String section) toggle) builder;

  const StationExpansionScope({super.key, required this.builder});

  @override
  State<StationExpansionScope> createState() => _StationExpansionScopeState();
}

class _StationExpansionScopeState extends State<StationExpansionScope> {
  final _expanded = <String>{};

  void _toggle(String section) => setState(() => _expanded.contains(section) ? _expanded.remove(section) : _expanded.add(section));

  @override
  Widget build(BuildContext context) => widget.builder(context, _expanded, _toggle);
}

/// The rig driving the main VFO, as a [DeviceRow] led by the glyph the
/// inventory gives it, with the picker and the plug out in the margins
/// ([CurrentRowFrame]).
class CurrentTransceiverTile extends StatelessWidget {
  final String displayName;

  /// Which receiver of its radio this is, as a pill beside the name, as the
  /// picker's rows show it ([TransceiverRow.channel]).
  final String? channel;

  /// Closes that receiver on the radio, from an X on its pill: a slice of
  /// HaLo's own on a Flex. Null for one HaLo does not own.
  final VoidCallback? onCloseChannel;
  final String connection;
  final EquipmentType? transportType;

  /// The way to pick a different radio — the picker's down arrow.
  final Widget? picker;
  final EquipmentState state;
  final bool unconfigured;
  final VoidCallback onEdit;
  final VoidCallback onConnect;
  final VoidCallback onDisconnect;

  /// See [TransceiverGlyph.category].
  final String category;

  /// What the equipment is doing, while connected, for equipment that is not
  /// a radio — a GPS receiver's fix. A radio's is its [RadioReading].
  final String? reading;

  const CurrentTransceiverTile({
    super.key,
    required this.displayName,
    this.channel,
    this.onCloseChannel,
    required this.connection,
    this.transportType,
    this.picker,
    required this.state,
    required this.unconfigured,
    required this.onEdit,
    required this.onConnect,
    required this.onDisconnect,
    this.category = kCategoryTransceiver,
    this.reading,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final connected = state.status == EquipmentStatus.connected;
    return CurrentRowFrame(
      leading: picker,
      // Connected, but the radio has stopped answering: the unplugged plug,
      // whose tap reconnects.
      trailing: RowPlug(
        connecting: state.status == EquipmentStatus.connecting,
        disconnecting: state.status == EquipmentStatus.disconnecting,
        connected: connected && !state.stale,
        onConnect: unconfigured ? null : onConnect,
        onDisconnect: onDisconnect,
      ),
      child: DeviceRow(
        leading: TransceiverGlyph.bare(inUse: true, category: category),
        name: DeviceName(
          displayName,
          pills: [
            if (channel case final channel?)
              StationPill(
                label: channel,
                background: theme.colorScheme.surfaceContainerHighest,
                foreground: theme.colorScheme.onSurfaceVariant,
                onClose: onCloseChannel,
                closeLabel: context.t.settings.station.flexCloseSlice,
              ),
          ],
        ),
        transportType: transportType,
        details: connection,
        unconfigured: unconfigured,
        link: deviceLinkOf(state, category: category),
        status: deviceStatusLine(
          context,
          state,
          category: category,
          reading: switch (reading) {
            final reading? => Text(
              reading,
              overflow: TextOverflow.ellipsis,
              style: liveReadingStyle(context, stale: state.stale),
            ),
            null => RadioReading(state: state),
          },
        ),
        onTap: onEdit,
      ),
    );
  }
}

/// One radio in the inventory or a picker, as a [DeviceRow]. In the
/// inventory its glyph says whether the station has it in a set; in a
/// picker, where a tap picks the radio, it is the button that picks it.
class TransceiverRow extends StatelessWidget {
  final String name;
  final String connection;
  final EquipmentType? transportType;

  /// The glyph where there is no [transportType] to draw one — a peer's
  /// radio, whose connection is the other device's.
  final IconData? connectionIcon;

  /// Which channel of a multi-channel radio this node is ("Slice B"). Two
  /// slices of one Flex share a name and an address, and this is all that
  /// tells their rows apart.
  final String? channel;

  /// Lit: in a picker, the radio picked; in the inventory, one of the
  /// station's sets has it.
  final bool selected;

  /// In a picker, what picking the radio from its glyph does. Null in the
  /// inventory, whose glyph only shows [selected].
  final VoidCallback? onSelect;
  final VoidCallback? onEdit;

  /// In a picker, the logging set this radio is ("A", "B"): its letter takes
  /// the radio glyph's place, so the list says which radio each set has.
  final String? set;

  /// See [TransceiverGlyph.category].
  final String category;

  /// What the glyph says to a screen reader, for a row that picks something
  /// other than the main VFO.
  final String? glyphLabel;

  /// The radio's live state: what it is doing, or why it is not, and the
  /// colour of its connection. None for a radio that is not this station's
  /// (a peer's) or no radio at all.
  final EquipmentState? state;

  /// Whether the radio has nowhere to connect to yet.
  final bool unconfigured;

  /// Whether the radio is picked but its peer is not offering it: its row reads as a failed link,
  /// as the station's row does ([PeerVfoTile]).
  final bool unavailable;

  const TransceiverRow({
    super.key,
    required this.name,
    required this.connection,
    this.transportType,
    this.channel,
    this.connectionIcon,
    required this.selected,
    this.onSelect,
    this.onEdit,
    this.state,
    this.unconfigured = false,
    this.unavailable = false,
    this.set,
    this.category = kCategoryTransceiver,
    this.glyphLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final st = context.t.settings.station;
    final inset = (ListTileTheme.of(context).contentPadding ?? EdgeInsets.zero).resolve(Directionality.of(context));
    final picks = onSelect != null;
    final live = state;
    return DeviceRow(
      // A picker's glyph button hangs into the margin, so the glyph sits on
      // the row's edge and the label right after it (see [TransceiverGlyph]).
      contentPadding: picks ? inset.copyWith(left: math.max(0.0, inset.left - rowButtonOverhang)) : null,
      horizontalTitleGap: picks ? 0 : null,
      leading: picks
          ? TransceiverGlyph(
              inUse: selected,
              set: set,
              category: category,
              semanticLabel: glyphLabel ?? (selected ? st.mainVfo : st.makeMainVfo(name: name)),
              onPressed: selected ? null : onSelect,
            )
          : TransceiverGlyph.bare(inUse: selected, category: category),
      name: DeviceName(
        name,
        pills: [
          if (channel case final channel?)
            StationPill(label: channel, background: theme.colorScheme.surfaceContainerHighest, foreground: theme.colorScheme.onSurfaceVariant),
        ],
      ),
      transportType: transportType,
      transportIcon: connectionIcon,
      details: connection,
      unconfigured: unconfigured,
      link: unavailable ? DeviceLink.failed : deviceLinkOf(live, category: category),
      status: live == null
          ? null
          : deviceStatusLine(
              context,
              live,
              category: category,
              reading: category == kCategoryTransceiver
                  ? RadioReading(state: live)
                  : switch (deviceReadingText(context, category, live)) {
                      final text? => Text(
                        text,
                        overflow: TextOverflow.ellipsis,
                        style: liveReadingStyle(context, stale: live.stale),
                      ),
                      null => null,
                    },
            ),
      onTap: onEdit,
    );
  }
}

/// A picker menu's last row, "Add New…": a device added on the spot, for the menu to pick.
class AddNewEquipmentRow extends StatelessWidget {
  final VoidCallback onTap;

  const AddNewEquipmentRow({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) => ListTile(
    horizontalTitleGap: rowButtonOverhang,
    minLeadingWidth: 0,
    leading: Icon(MdiIcons.plus),
    title: Text(context.t.settings.station.addNewEquipment),
    onTap: onTap,
    mouseCursor: SystemMouseCursors.click,
  );
}

/// The peer's radio driving `vfoA`, heading the panel in the Current
/// Transceiver band.
///
/// Deliberately not an [EquipmentTile]: there is no [EquipmentNode] behind
/// it and none of that row's controls apply — a peer's rig is connected,
/// edited and removed on the device it is plugged into.
class PeerVfoTile extends StatelessWidget {
  final PeerRadioSelection selection;

  /// Whether the peer is offering it right now. False keeps the row, saying
  /// so: the pick survives the peer walking away and re-engages by itself,
  /// so a row that vanished would read as a selection that had been dropped.
  final bool available;

  final Widget? picker;

  /// What a tap on the row does — it has nothing here to edit.
  final VoidCallback? onTap;

  const PeerVfoTile({super.key, required this.selection, required this.available, this.picker, this.onTap});

  @override
  Widget build(BuildContext context) {
    final st = context.t.settings.station;
    final theme = Theme.of(context);
    return CurrentRowFrame(
      leading: picker,
      child: DeviceRow(
        leading: const TransceiverGlyph.bare(inUse: true),
        name: DeviceName(
          // Falling back to the id like the dropdown does: a pick made as the
          // peer dropped is stored with empty names, and a row with a blank
          // title names nothing at all.
          selection.radioName.isEmpty ? selection.radioId : selection.radioName,
          pills: [
            // Always: a peer selection IS the main VFO, or it would not be
            // stored at all.
            StationPill(label: st.mainVfo, background: theme.colorScheme.secondaryContainer, foreground: theme.colorScheme.onSecondaryContainer),
          ],
        ),
        transportIcon: MdiIcons.lan,
        // Where it is, in the place a local row states its address: for a
        // peer's rig that is which device it is plugged into.
        details: st.peerRadioOnDevice(device: selection.deviceName.isEmpty ? selection.deviceId : selection.deviceName),
        link: available ? DeviceLink.up : DeviceLink.failed,
        status: available
            ? null
            : Text(
                st.peerRadioNotAvailable,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error),
              ),
        onTap: onTap,
      ),
    );
  }
}

/// Any other piece of equipment, as a [DeviceRow]: in the station, with its
/// plug ([plug]); in the inventory, without one, its glyph grey unless the
/// station has it in use ([inStation]).
class EquipmentTile extends StatelessWidget {
  final EquipmentNode node;
  final EquipmentType? type;
  final EquipmentState state;
  final String displayName;

  /// This is `radio1` — the node whose VFO is the logging panel's, shown
  /// to the operator as "Main VFO".
  final bool isMainVfo;

  final VoidCallback onEdit;

  /// Only reachable for a record whose type isn't in the catalogue — every
  /// other row removes from inside the editor.
  final VoidCallback onRemoveUnknown;
  final VoidCallback onConnect;
  final VoidCallback onDisconnect;

  /// Whether the row ends with its plug: in the station, not in the
  /// inventory, which shows how each device stands and leaves connecting to
  /// the station and the editor.
  final bool plug;

  /// Whether the station has this in use ([inStation]): its glyph is grey
  /// otherwise.
  final bool inStation;

  /// What the SO2R box puts in the operator's ears, for an SO2R box's row.
  final So2rAudio? so2rAudio;

  const EquipmentTile({
    super.key,
    required this.node,
    required this.type,
    required this.state,
    required this.displayName,
    required this.isMainVfo,
    required this.onEdit,
    required this.onRemoveUnknown,
    required this.onConnect,
    required this.onDisconnect,
    this.plug = true,
    this.inStation = true,
    this.so2rAudio,
  });

  @override
  Widget build(BuildContext context) {
    final st = context.t.settings.station;
    final theme = Theme.of(context);
    final resolvedType = type;

    // A record whose type isn't in the catalogue — written by a newer build,
    // or by a driver since removed. It stays listed and says so, rather than
    // silently disappearing along with the user's settings.
    if (resolvedType == null) {
      return ListTile(
        horizontalTitleGap: rowButtonOverhang,
        minLeadingWidth: 0,
        leading: Icon(MdiIcons.helpCircleOutline, color: theme.colorScheme.error),
        title: DeviceName(displayName),
        subtitle: Text(st.unknownType(typeKey: node.typeKey)),
        // An unrecognized type has no editor to put Remove inside, so this
        // row keeps its own — it is the only way to get rid of the record.
        trailing: IconButton(
          icon: Icon(MdiIcons.trashCanOutline, semanticLabel: st.remove),
          onPressed: onRemoveUnknown,
        ),
      );
    }

    final glyph = TransceiverGlyph.bare(inUse: inStation, category: resolvedType.category);
    final name = DeviceName(
      displayName,
      pills: [
        // Which channel of the radio this node is: a shack with two Flex
        // slices has two rows whose addresses are identical, and the slice is
        // the only thing telling them apart. Neutral rather than accented —
        // it names the node, it does not flag anything about it.
        if (resolvedType.describeChannel(node.config) case final channel?)
          StationPill(label: channel, background: theme.colorScheme.surfaceContainerHighest, foreground: theme.colorScheme.onSurfaceVariant),
        // Which radio drives the logging panel is part of what this
        // equipment IS, not what it is doing.
        if (isMainVfo) StationPill(label: st.mainVfo, background: theme.colorScheme.secondaryContainer, foreground: theme.colorScheme.onSecondaryContainer),
      ],
    );

    // Equipment with nothing to connect to — an antenna, a CW key: no plug,
    // no reading, no status, as every one of those describes a live session.
    //
    // Asked of the transport rather than the category: an antenna switch is
    // not a transceiver and does connect.
    if (resolvedType.transportKey == NoneTransport.transportKey) {
      return DeviceRow(leading: glyph, name: name, details: resolvedType.describeTarget(node.config), detailsAreAddress: true, onTap: onEdit);
    }

    final connected = state.status == EquipmentStatus.connected;
    final unconfigured = resolvedType.isUnconfigured(node.config);
    final inset = (ListTileTheme.of(context).contentPadding ?? EdgeInsets.zero).resolve(Directionality.of(context));
    final row = DeviceRow(
      // A device under an Everyware server sits under it, indented: it is
      // that server's, not equipment of its own standing. In the station its
      // label starts where the current radio's does, in the gutter's column.
      contentPadding: inset.copyWith(
        left: (plug ? currentRowGutters(context).left : inset.left) + (resolvedType.transportKey == EverywareDeviceTransport.transportKey ? Space.xl : 0),
        right: plug ? currentRowGutters(context).right : null,
      ),
      leading: glyph,
      name: name,
      transportType: resolvedType,
      details: resolvedType.describeTarget(node.config),
      detailsAreAddress: true,
      unconfigured: unconfigured,
      link: deviceLinkOf(state, category: resolvedType.category),
      status: deviceStatusLine(
        context,
        state,
        category: resolvedType.category,
        reading: resolvedType.category == kCategoryTransceiver
            ? RadioReading(state: state)
            : switch (deviceReadingText(context, resolvedType.category, state, so2rAudio: so2rAudio)) {
                final text? => Text(
                  text,
                  overflow: TextOverflow.ellipsis,
                  style: liveReadingStyle(context, stale: state.stale),
                ),
                null => null,
              },
      ),
      onTap: onEdit,
    );
    if (!plug) return row;
    return PluggedRow(
      // Disabled rather than hidden: the row keeps its shape, and the plug
      // says there is a connection here to make once it has somewhere to go.
      // Both directions take time and both deserve the spinner.
      plug: RowPlug(
        connecting: state.status == EquipmentStatus.connecting,
        disconnecting: state.status == EquipmentStatus.disconnecting,
        connected: connected && !state.stale,
        onConnect: unconfigured ? null : onConnect,
        onDisconnect: onDisconnect,
      ),
      child: row,
    );
  }
}

/// A connected radio's reading — mode, frequency and power, as one — on the
/// current transceiver's row and the inventory's. Dimmed once the radio has
/// stopped confirming it: the number is the last thing the radio said, and
/// how old it is matters as much as what it is.
class RadioReading extends StatelessWidget {
  final EquipmentState state;

  const RadioReading({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final style = liveReadingStyle(context, stale: state.stale);
    final power = state.power;
    return Row(
      children: [
        Flexible(
          child: VfoReadout(mode: state.vfo.mode, freqKHz: state.vfo.freqKHz, style: style),
        ),
        if (power != null) ...[const SizedBox(width: Space.lg), Text('${powerText(power)} ${context.t.operation.layout.panels.radioWatts}', style: style)],
      ],
    );
  }
}

/// A rig's mode and frequency, as it reports them. The frequency holds its
/// decimals while the dial turns ([FreqDecimalsHold]): this row is the app's
/// live view of where the rig is, and must not change width at every step.
class VfoReadout extends StatefulWidget {
  final String? mode;
  final double? freqKHz;
  final TextStyle? style;

  const VfoReadout({super.key, required this.mode, required this.freqKHz, required this.style});

  @override
  State<VfoReadout> createState() => _VfoReadoutState();
}

class _VfoReadoutState extends State<VfoReadout> {
  late final _hold = FreqDecimalsHold(onSettle: () => setState(() {}));

  @override
  void initState() {
    super.initState();
    if (widget.freqKHz case final khz?) _hold.note(khz);
  }

  @override
  void didUpdateWidget(VfoReadout oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.freqKHz case final khz?) _hold.note(khz);
  }

  @override
  void dispose() {
    _hold.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final freqKHz = widget.freqKHz;
    return Text(
      [?widget.mode, if (freqKHz != null) fmtFreq(freqKHz, minDecimals: _hold.decimals)].join('  '),
      overflow: TextOverflow.ellipsis,
      style: widget.style,
    );
  }
}

/// A small rounded label. Same shape as activity_rows.dart's `ActivityRowChip` —
/// nothing pill-like is exported from halo_widgets, and that chip says the
/// same kind of thing about a row. Plain logical
/// pixels: the Font Scale setting scales the whole UI from one root wrapper
/// (docs/design/ui-scaling.md).
class StationPill extends StatelessWidget {
  final String label;
  final Color background;
  final Color foreground;

  /// An X at the pill's end that closes what it names, [closeLabel] for a
  /// screen reader; none without it.
  final VoidCallback? onClose;
  final String? closeLabel;

  const StationPill({super.key, required this.label, required this.background, required this.foreground, this.onClose, this.closeLabel});

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelSmall?.copyWith(color: foreground);
    final text = Text(label, maxLines: 1, softWrap: false, overflow: TextOverflow.ellipsis, style: style);
    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(Space.md, Space.xxs, onClose == null ? Space.md : Space.xs, Space.xxs),
      decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(10)),
      child: switch (onClose) {
        null => text,
        final close => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(child: text),
            const SizedBox(width: Space.xs),
            Semantics(
              button: true,
              label: closeLabel,
              child: InkWell(
                onTap: close,
                customBorder: const CircleBorder(),
                child: Icon(MdiIcons.close, size: 14, color: foreground),
              ),
            ),
          ],
        ),
      },
    );
  }
}

/// The plug: pulled out (grey) or pushed in (green). Pressing it does the
/// other thing. A glyph rather than a "Not connected" label plus a Connect
/// button — two localized words' worth of row width to say what one glyph
/// says, on a row whose whole point is to show a live frequency.
class StationConnectionToggle extends StatelessWidget {
  final bool busy;

  /// The busy spinner is a connect under way, which a tap on it calls off
  /// through [onDisconnect] — an auto-reconnect burst against equipment that
  /// is not there otherwise runs its course with nothing to stop it.
  final bool connecting;
  final bool connected;
  final VoidCallback? onConnect;
  final VoidCallback onDisconnect;

  const StationConnectionToggle({
    super.key,
    required this.busy,
    this.connecting = false,
    required this.connected,
    required this.onConnect,
    required this.onDisconnect,
  });

  @override
  Widget build(BuildContext context) {
    final st = context.t.settings.station;
    final theme = Theme.of(context);

    if (busy && connecting) {
      return Semantics(
        button: true,
        label: st.stopConnecting,
        child: InkResponse(
          onTap: onDisconnect,
          child: const ExcludeSemantics(child: ConnectionBusySpinner()),
        ),
      );
    }
    if (busy) return const ConnectionBusySpinner();

    // No semantic "success" colour in the scheme, so it is spelled out here
    // rather than borrowed from `primary` (which is the app's accent and
    // says nothing about being connected). Two shades because one green
    // cannot carry both a light and a dark surface.
    return IconButton(
      icon: Icon(
        connected ? MdiIcons.powerPlug : MdiIcons.powerPlugOff,
        // The app has no hover tooltips, so the accessible name is the only
        // place this control is named.
        semanticLabel: connected ? st.disconnect : st.connect,
        color: connected ? connectedGreen(theme) : theme.colorScheme.onSurfaceVariant,
      ),
      onPressed: connected ? onDisconnect : onConnect,
    );
  }
}

/// Picks which node of a single-designation category (antenna, key) is "in
/// use" — the same shape as the main VFO dropdown above it, minus the tune
/// button since these nodes have nothing to connect.
class DesignationDropdown extends StatefulWidget {
  final String label;
  final List<EquipmentNode> nodes;
  final String? selected;
  final String Function(EquipmentNode node) displayName;
  final String noneLabel;

  /// Null where the pick is shown and not offered.
  final void Function(String? uuid)? onChanged;

  /// Picks that are not nodes of this station — the peer whose radio keys
  /// (HALO-585). Listed like the rest so an operator who pointed this radio
  /// at a local key has a way back to it; a menu whose default is missing
  /// from its own list is one that cannot be re-chosen.
  final List<({String value, String label})> extras;

  /// On a dialog's band, where a field takes the surface as its fill.
  final bool filled;

  /// A short word or two after a node's name in the open list, null for none: an antenna's route.
  /// The closed field shows the name alone.
  final String? Function(EquipmentNode node)? tag;

  /// Whether None is offered: not where something is always connected, as a switch always
  /// puts its radio port on some antenna.
  final bool allowNone;

  /// "Add New…" as the list's last row: adds a device and answers its id, which is then picked,
  /// or null when the operator backed out. Null for no such row.
  final Future<String?> Function()? onAdd;

  const DesignationDropdown({
    super.key,
    required this.label,
    required this.nodes,
    required this.selected,
    required this.displayName,
    required this.noneLabel,
    required this.onChanged,
    this.extras = const [],
    this.filled = false,
    this.tag,
    this.allowNone = true,
    this.onAdd,
  });

  @override
  State<DesignationDropdown> createState() => _DesignationDropdownState();
}

/// The value of [DesignationDropdown.onAdd]'s row: never a pick.
const _addNewValue = '\u0000add-new';

class _DesignationDropdownState extends State<DesignationDropdown> {
  /// Bumped to put the field back on what is picked: a dropdown keeps showing the row last tapped,
  /// and "Add New…" is not a pick.
  var _generation = 0;

  /// Picks what [onAdd] added through the [DesignationDropdown.onChanged] of when it was asked,
  /// mounted or not: callers key the dropdown on what is picked, and the add itself can change
  /// that, leaving this state disposed by the time the answer comes.
  Future<void> _add(Future<String?> Function() onAdd) async {
    final onChanged = widget.onChanged;
    setState(() => _generation++);
    if (await onAdd() case final added?) onChanged?.call(added);
  }

  /// The name, and the tag at the row's end, in grey: it says something about the row, and
  /// read at the name's weight it would compete with it.
  Widget _nodeItem(BuildContext context, EquipmentNode node) {
    final name = Text(widget.displayName(node), overflow: TextOverflow.ellipsis);
    final scheme = Theme.of(context).colorScheme;
    return switch (widget.tag?.call(node)) {
      final tag? => Row(
        spacing: Space.sm,
        children: [
          Expanded(child: name),
          StationPill(label: tag, background: scheme.surfaceContainerHighest, foreground: scheme.onSurfaceVariant),
        ],
      ),
      null => name,
    };
  }

  @override
  Widget build(BuildContext context) {
    final DesignationDropdown(:nodes, :selected, :extras, :allowNone, :noneLabel, :displayName, :filled, :label, :tag, :onAdd) = widget;
    final known = nodes.any((n) => n.uuid == selected) || extras.any((e) => e.value == selected);
    final decoration = poloFieldDecoration(context, label);
    final st = context.t.settings.station;
    return DropdownButtonFormField<String?>(
      key: ValueKey(_generation),
      isExpanded: true,
      initialValue: known ? selected : null,
      icon: dropdownTrailingIcon,
      decoration: filled ? haloFilledDecoration(decoration, Theme.of(context).colorScheme.surface) : decoration,
      menuMaxHeight: dropdownMenuMaxHeight(context),
      items: [
        if (allowNone) DropdownMenuItem<String?>(value: null, child: Text(noneLabel)),
        for (final node in nodes) DropdownMenuItem<String?>(value: node.uuid, child: _nodeItem(context, node)),
        for (final extra in extras)
          DropdownMenuItem<String?>(
            value: extra.value,
            child: Text(extra.label, overflow: TextOverflow.ellipsis),
          ),
        if (onAdd != null) DropdownMenuItem<String?>(value: _addNewValue, child: Text(st.addNewEquipment)),
      ],
      selectedItemBuilder: tag == null
          ? null
          : (context) => [
              if (allowNone) Text(noneLabel),
              for (final node in nodes) Text(displayName(node), overflow: TextOverflow.ellipsis),
              for (final extra in extras) Text(extra.label, overflow: TextOverflow.ellipsis),
              if (onAdd != null) Text(st.addNewEquipment),
            ],
      onChanged: switch (widget.onChanged) {
        null => null,
        final onChanged => (value) => value == _addNewValue && onAdd != null ? unawaited(_add(onAdd)) : onChanged(value),
      },
    );
  }
}

/// The transceiver glyph a radio's row leads with: accented on the radio in
/// use, and on an inventory row the way to make that radio the main VFO.
///
/// The glyph sits ON the row's leading edge, and its button's touch area
/// hangs [rowButtonOverhang] into the margin before it — a row leading with the button
/// takes that much off its leading inset and puts no gap of its own before
/// the title ([TransceiverRow]). [TransceiverGlyph.bare] is the glyph alone,
/// for a row with nothing to do on it, which leaves [rowButtonOverhang] before its
/// title instead ([CurrentRowFrame]): either way the label starts the same
/// distance from the glyph.
class TransceiverGlyph extends StatelessWidget {
  final bool inUse;
  final String? semanticLabel;
  final VoidCallback? onPressed;
  final bool _bare;

  /// The logging set the radio is, drawn as its lettered box in place of
  /// the radio, in the selected radio's color: a set's mark, whichever
  /// set's picker shows it.
  final String? set;

  /// What the row picks: a transceiver, or a GPS receiver on the Location
  /// From row, which is the same row with another glyph.
  final String category;

  const TransceiverGlyph({super.key, required this.inUse, this.semanticLabel, this.onPressed, this.set, this.category = kCategoryTransceiver}) : _bare = false;

  const TransceiverGlyph.bare({super.key, required this.inUse, this.category = kCategoryTransceiver})
    : semanticLabel = null,
      onPressed = null,
      set = null,
      _bare = true;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final box = switch (set) {
      'A' => MdiIcons.alphaABox,
      'B' => MdiIcons.alphaBBox,
      _ => null,
    };
    final Widget icon = switch (box) {
      final box? => Icon(box, size: _rowButtonIconSize, color: scheme.primary, semanticLabel: semanticLabel),
      null => Icon(
        iconForCategory(category),
        size: _rowButtonIconSize,
        color: inUse ? scheme.primary : scheme.onSurface.withValues(alpha: 0.38),
        semanticLabel: semanticLabel,
      ),
    };
    if (_bare) return icon;
    return SizedBox(
      width: _rowButtonWidth,
      child: IconButton(icon: icon, onPressed: onPressed),
    );
  }
}

const _rowButtonIconSize = 24.0;

/// A row-edge button's width, fixed whatever the platform's density makes of
/// an IconButton, so [rowButtonOverhang] is the same on every row.
const _rowButtonWidth = kMinInteractiveDimension;

/// How far the transceiver glyph's button reaches past its icon on each side.
/// An inventory row hangs that much of the button into its leading margin, so
/// the icon itself sits on the row's edge and the touch area keeps its full
/// size ([TransceiverGlyph]).
const rowButtonOverhang = (_rowButtonWidth - _rowButtonIconSize) / 2;

/// A row's plug, at a fixed width whatever the platform's density makes of
/// an IconButton, so plugs line up down the page in the trailing margin
/// ([PluggedRow], [CurrentRowFrame]).
class RowPlug extends StatelessWidget {
  /// Either draws the spinner. While connecting the spinner calls the
  /// attempt off ([StationConnectionToggle.connecting]) — but not when an
  /// entry of the same device is also disconnecting, where a tap would only
  /// queue a second disconnect behind the first.
  final bool connecting;
  final bool disconnecting;
  final bool connected;
  final VoidCallback? onConnect;
  final VoidCallback onDisconnect;

  const RowPlug({
    super.key,
    required this.connecting,
    required this.disconnecting,
    required this.connected,
    required this.onConnect,
    required this.onDisconnect,
  });

  @override
  Widget build(BuildContext context) => SizedBox(
    width: _rowButtonWidth,
    child: Center(
      child: StationConnectionToggle(
        busy: connecting || disconnecting,
        connecting: connecting && !disconnecting,
        connected: connected,
        onConnect: onConnect,
        onDisconnect: onDisconnect,
      ),
    ),
  );
}

/// An inventory row with its [plug] out in the trailing margin, exactly where
/// the current transceiver's sits ([currentRowGutters]), so every plug on the
/// page lines up. [child] is a [ListTile] spanning the whole row, whose
/// trailing inset is that margin ([currentRowGutters]): the plug is laid over
/// it, so the tile's hover and ink run edge to edge under the plug.
class PluggedRow extends StatelessWidget {
  final RowPlug plug;
  final Widget child;

  const PluggedRow({super.key, required this.plug, required this.child});

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      child,
      Positioned(
        right: 0,
        top: 0,
        bottom: 0,
        width: currentRowGutters(context).right,
        child: Align(alignment: Alignment.centerLeft, child: plug),
      ),
    ],
  );
}

/// Where the details under the current row start, from the leading edge:
/// a step in from its content column, so they read as the row's rather than
/// as more rows of the list.
double currentRowDetailsInset(BuildContext context) => currentRowGutters(context).left + Space.xxl;

/// How far the current row's content column sits in from each edge: the
/// row inset every other row uses, widened where it is too narrow to hold
/// the button that lives in it — the picker on the left, the plug on the
/// right. Widening narrows the content column rather than letting a button
/// overlap it.
EdgeInsets currentRowGutters(BuildContext context) {
  final inset = (ListTileTheme.of(context).contentPadding ?? EdgeInsets.zero).resolve(Directionality.of(context));
  return EdgeInsets.only(left: math.max(inset.left, transceiverPickerWidth), right: math.max(inset.right, kMinInteractiveDimension));
}

/// The current transceiver band's row: [child], a [ListTile] whose content
/// sits in the content column, with [leading] and [trailing] out in the margins
/// ([currentRowGutters]), each hugging the column's edge so they stay by the
/// row however wide a centred Settings pane makes its margins.
class CurrentRowFrame extends StatelessWidget {
  final Widget? leading;
  final Widget? trailing;
  final Widget child;

  const CurrentRowFrame({super.key, this.leading, this.trailing, required this.child});

  @override
  Widget build(BuildContext context) {
    final gutters = currentRowGutters(context);
    final inset = (ListTileTheme.of(context).contentPadding ?? EdgeInsets.zero).resolve(Directionality.of(context));
    return Stack(
      children: [
        // The tile spans the whole row, its gutters as its padding, so its
        // hover and ink run edge to edge under the buttons laid over them.
        // Its rows lead with a bare glyph: the button's overhang is the gap
        // before the title, so where the row inset is wide enough to hold the
        // buttons, labels line up with the inventory's. Where it is not, the
        // widened gutter moves this row's label in by the difference.
        ListTileTheme.merge(
          contentPadding: inset.copyWith(left: gutters.left, right: gutters.right),
          horizontalTitleGap: rowButtonOverhang,
          minLeadingWidth: 0,
          child: child,
        ),
        if (leading != null)
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: gutters.left,
            child: Align(alignment: Alignment.centerRight, child: leading),
          ),
        if (trailing != null)
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            width: gutters.right,
            child: Align(alignment: Alignment.centerLeft, child: trailing),
          ),
      ],
    );
  }
}

/// The current transceiver row's down-arrow button, fixed at this width
/// whatever the platform's visual density makes of an IconButton — the left
/// margin it sits in is widened to at least this ([currentRowGutters]).
const transceiverPickerWidth = kMinInteractiveDimension;

/// The current transceiver's picker: a menu that drops from under the row
/// and spans its width, the way the app's other dropdowns open, holding the
/// same rows the inventory draws. [builder] draws the row, handed the way to
/// open the menu; [rows] draws the menu, handed the way to close it.
class TransceiverMenu extends StatefulWidget {
  final Widget Function(BuildContext context, VoidCallback toggle) builder;
  final List<Widget> Function(BuildContext context, VoidCallback close) rows;

  const TransceiverMenu({super.key, required this.builder, required this.rows});

  @override
  State<TransceiverMenu> createState() => _TransceiverMenuState();
}

class _TransceiverMenuState extends State<TransceiverMenu> {
  final _controller = MenuController();

  /// How far the menu reaches past the content column on each side — room
  /// inside its edge before the rows' icons, which stay where the row above
  /// puts its own.
  static const _margin = Space.lg;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      // The current row's content column, not the pane: its gutters (which
      // on a wide Settings pane carry the centring) are taken off both sides,
      // and the menu stands [_margin] proud of what is left. Its rows take
      // just that margin as their own inset, so their glyphs and connection
      // icons line up with the row above.
      final inset = currentRowGutters(context);
      final width = (constraints.maxWidth - inset.horizontal + _margin * 2).clamp(0.0, constraints.maxWidth);
      final left = (inset.left - _margin).clamp(0.0, constraints.maxWidth - width);
      return MenuAnchor(
        controller: _controller,
        alignmentOffset: Offset(left, 0),
        style: const MenuStyle(padding: WidgetStatePropertyAll(EdgeInsets.zero)),
        menuChildren: [
          PlatformViewShield(
            child: SizedBox(
              width: width,
              child: ListTileTheme.merge(
                contentPadding: const EdgeInsets.symmetric(horizontal: _margin),
                child: Column(mainAxisSize: MainAxisSize.min, children: widget.rows(context, _controller.close)),
              ),
            ),
          ),
        ],
        builder: (context, controller, _) => widget.builder(context, () => controller.isOpen ? controller.close() : controller.open()),
      );
    },
  );
}

/// A peer's radio has nothing to edit here — its connection and settings
/// are the other device's — so a tap says where to go instead of doing
/// nothing, which would read as a row that is broken.
Future<void> showPeerRadioElsewhere(BuildContext context, {required String radio, required String device}) {
  final st = context.t.settings.station;
  return showHaloDialog<void>(
    context: context,
    builder: (context) => HaloDialog(
      title: Text(st.peerRadioElsewhereTitle(radio: radio)),
      content: Text(st.peerRadioElsewhereMessage(device: device)),
      cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.done)),
    ),
  );
}

/// Where a node is reached, as its row states it — the address, or that
/// there is none yet.
///
/// A serial port and its speed are capped at [_serialTargetMaxChars],
/// clipped from the front: a device path runs twice the length of an
/// `ip:port`, and these rows ellipsize from the END, which cuts away the tail
/// that tells two adapters apart (see [AddressText]). Only the transport's
/// half is clipped: what the driver adds after it (an Icom's " · CI-V 94")
/// would otherwise take the whole cap and leave no port at all.
String connectionTextFor(BuildContext context, EquipmentType? type, Map<String, dynamic> config) {
  if (type == null) return '';
  if (type.isUnconfigured(config)) return context.t.settings.station.notConfigured;
  final target = type.describeTarget(config);
  if (type.transport is! SerialTransportConfig) return target;
  final port = type.describeTransportTarget(config);
  if (port.length <= _serialTargetMaxChars || !target.startsWith(port)) return target;
  return '…${port.substring(port.length - _serialTargetMaxChars + 1)}${target.substring(port.length)}';
}

/// About the width of a short `ip:port` (`10.0.0.66:4992` is 16).
const _serialTargetMaxChars = 14;

/// The radio's own mode — DATA-USB, CW-R, whatever its driver can set — as
/// opposed to the contact's: picking one tells the radio and nothing else,
/// and its report decides what the logging panel shows. Offered only while
/// radio1 is this station's own and connected ([CatService.radio1SettableModes]).
class RadioModeField extends StatelessWidget {
  final CatService cat;

  const RadioModeField({super.key, required this.cat});

  @override
  Widget build(BuildContext context) {
    final modes = cat.radio1SettableModes;
    final uuid = cat.localRadio1;
    if (modes.isEmpty || uuid == null) return const SizedBox.shrink();
    final current = cat.stateFor(uuid).vfo.mode;
    final theme = Theme.of(context);
    final valueStyle = theme.textTheme.titleMedium ?? const TextStyle();
    final label = context.t.settings.station.radioMode;
    // The widest mode or the label, plus the field's content padding and the
    // dropdown's trailing icon.
    final widest = [label, ...modes].map((text) => textWidth(context, text, valueStyle)).reduce(math.max);
    return SizedBox(
      width: widest + 16 + 32,
      // Controlled by the radio's report, not by the pick: a form field would
      // keep showing a mode the radio refused, since nothing then changes to
      // rebuild it. Here the value IS the report, so a refused pick snaps back.
      child: InputDecorator(
        decoration: poloFieldDecoration(context, label),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            isExpanded: true,
            isDense: true,
            value: modes.contains(current) ? current : null,
            icon: dropdownTrailingIcon,
            menuMaxHeight: dropdownMenuMaxHeight(context),
            items: [for (final mode in modes) DropdownMenuItem<String>(value: mode, child: Text(mode))],
            onChanged: (mode) => mode == null ? null : cat.setRadio1Mode(mode),
          ),
        ),
      ),
    );
  }
}
