// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The one row every device in Station Configuration is drawn as — in the
// station, the inventory and the pickers alike — and what it says about each
// kind of device while connected.

import 'package:material_ui/material_ui.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:halo_i18n/halo_i18n.dart';
import '../services/cat/cat_service.dart';
import '../services/cat/equipment.dart';
import '../services/cat/equipment_registry.dart';
import 'equipment_glyphs.dart';
import 'station_panel.dart' show equipmentStatusLabel;
import 'station_rows.dart' show rowButtonOverhang;

/// How a device's link reads on its row: its transport glyph and connection details take its
/// colour, green while up, red while it failed, and the row's own grey otherwise.
enum DeviceLink { idle, up, failed }

/// [state]'s link, as its row colours it. A radio connected but no longer answering has failed:
/// what the row shows of it may be minutes old.
DeviceLink deviceLinkOf(EquipmentState? state, {String? category}) {
  if (state == null) return DeviceLink.idle;
  if (deviceTrouble(state) != null) return DeviceLink.failed;
  return switch (state.status) {
    EquipmentStatus.error => DeviceLink.failed,
    // One that is only switched off is no failure.
    EquipmentStatus.connected when state.stale && category == kCategoryAmplifier => DeviceLink.idle,
    // An amplifier's alarm is the amplifier refusing to amplify: a failure, however well the link is.
    EquipmentStatus.connected => state.stale || state.amplifier?.alarm != null ? DeviceLink.failed : DeviceLink.up,
    _ => DeviceLink.idle,
  };
}

/// What went wrong with [state]'s device, as its row says it: the failure to connect, or what
/// the device cannot honour while connected (a slice the radio is not running, audio it cannot
/// play). Null while nothing is wrong.
String? deviceTrouble(EquipmentState state) {
  if (state.status == EquipmentStatus.error) return state.error ?? state.problem;
  return state.problem ?? (state.status == EquipmentStatus.connected ? state.audioProblem : null);
}

Color deviceLinkColor(ThemeData theme, DeviceLink link) => switch (link) {
  DeviceLink.up => connectedGreen(theme),
  DeviceLink.failed => theme.colorScheme.error,
  DeviceLink.idle => theme.colorScheme.onSurfaceVariant,
};

/// One device's row: its glyph, then its name against how it is connected, over what it is
/// doing against where it is connected to. How it is connected and where take the link's colour
/// ([DeviceLink]); what it is doing is its [status] while connected, and why not when it failed.
///
/// Framing is the caller's: a station row's picker and plug sit out in its margins
/// ([CurrentRowFrame]), an inventory row has neither.
class DeviceRow extends StatelessWidget {
  final Widget leading;

  /// The name, with any pills beside it.
  final Widget name;

  /// The transport glyph, for equipment that has a transport type.
  final EquipmentType? transportType;

  /// The glyph where there is no [transportType] to draw one — a peer's radio, whose connection
  /// is the other device's.
  final IconData? transportIcon;

  /// Where it is connected to. Empty for none.
  final String details;

  /// Whether [details] is an address or port, clipped from the front where it does not fit
  /// ([AddressText]): the end is what tells two of a shack's devices apart.
  final bool detailsAreAddress;

  /// Whether the device has nowhere to connect to yet: said in [details]' place.
  final bool unconfigured;

  final DeviceLink link;

  /// What the device is doing, or why it is not: [deviceStatusLine].
  final Widget? status;

  final VoidCallback? onTap;
  final EdgeInsetsGeometry? contentPadding;
  final double? horizontalTitleGap;

  const DeviceRow({
    super.key,
    required this.leading,
    required this.name,
    this.transportType,
    this.transportIcon,
    required this.details,
    this.detailsAreAddress = false,
    this.unconfigured = false,
    this.link = DeviceLink.idle,
    this.status,
    this.onTap,
    this.contentPadding,
    this.horizontalTitleGap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = deviceLinkColor(theme, link);
    final small = theme.textTheme.bodySmall?.copyWith(color: color);
    final Widget? where = unconfigured
        ? Text(
            context.t.settings.station.notConfigured,
            textAlign: TextAlign.right,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant, fontStyle: FontStyle.italic),
          )
        : details.isEmpty
        ? null
        : detailsAreAddress
        ? AddressText(details, textAlign: TextAlign.right, style: small)
        : Text(details, textAlign: TextAlign.right, overflow: TextOverflow.ellipsis, style: small);
    // Keyed by the glyph, so a device whose link changes kind gets a fresh glyph rather than
    // an updated one: an Icon's glyph re-lays out under its own relayout boundary, and the
    // tile reads the title's baseline through it before that boundary's turn comes, which
    // trips Flutter's layout assertion.
    final transport = switch ((transportType, transportIcon)) {
      (final type?, _) => TransportIcons(key: ValueKey(type.key), types: [type], color: color),
      (null, final icon?) => Icon(icon, key: ValueKey(icon), size: 16, color: color),
      _ => null,
    };
    // spaceBetween with two Flexibles, not Expanded: a loose child that uses less than its share
    // leaves the slack at the END of the row, which would keep the details off the right edge.
    final second = status == null && where == null
        ? null
        : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(child: status ?? const SizedBox.shrink()),
              if (where != null)
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.only(left: Space.lg),
                    child: where,
                  ),
                ),
            ],
          );
    // The glyph's button overhang is the gap before the title, and the leading slot is the glyph's
    // own width: ListTile's defaults put the name 4px further in than on every other row.
    return ListTile(
      contentPadding: contentPadding,
      horizontalTitleGap: horizontalTitleGap ?? rowButtonOverhang,
      minLeadingWidth: 0,
      leading: leading,
      title: Row(
        children: [
          // Expanded, not a Flexible name beside a Spacer: the two would split the slack, and
          // whatever a short name leaves of its half lands before the glyph, keeping it off the
          // right edge.
          Expanded(child: name),
          if (transport != null) ...[const SizedBox(width: Space.lg), transport],
        ],
      ),
      // None rather than an empty line, so the name centres on the row.
      subtitle: second,
      onTap: onTap,
      mouseCursor: onTap == null ? null : SystemMouseCursors.click,
    );
  }
}

/// The name with its pills, as a [DeviceRow] leads with it: bold on every row, so a row reads as
/// its device first.
class DeviceName extends StatelessWidget {
  final String name;
  final List<Widget> pills;

  const DeviceName(this.name, {super.key, this.pills = const []});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Flexible(
        child: Text(
          name,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      for (final pill in pills) ...[
        const SizedBox(width: Space.md),
        // Flexible, because a pill has an intrinsic width and a non-flex child in a bounded Row
        // overflows rather than shrinking.
        Flexible(child: pill),
      ],
    ],
  );
}

/// What a connected device says it is doing, as every row draws it: bold, in the accent, and
/// dimmed once the device has stopped confirming it, as the last thing it said.
TextStyle? liveReadingStyle(BuildContext context, {bool stale = false}) {
  final theme = Theme.of(context);
  return theme.textTheme.bodyMedium?.copyWith(
    color: stale ? theme.colorScheme.onSurfaceVariant : HaloTokens.of(context)['accent'],
    fontWeight: FontWeight.w600,
  );
}

/// The left of a [DeviceRow]'s second line for [state]: why it failed, in red, taking two
/// lines, since these say what to do about it; that it stopped answering; that it is on its way
/// up or down; and while connected, [reading] — what it is doing — or, with nothing to read, that
/// it is connected, which the colour alone would say only to those who can see it. Null while
/// disconnected.
///
/// The failure is the row's to say: ErrorPolicy keeps an unreachable device off the screen
/// because its row says so.
Widget? deviceStatusLine(BuildContext context, EquipmentState state, {String? category, Widget? reading}) {
  final theme = Theme.of(context);
  final st = context.t.settings.station;
  final red = theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error);
  if (deviceTrouble(state) case final trouble?) return Text(trouble, maxLines: 2, overflow: TextOverflow.ellipsis, style: red);
  final grey = theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant);
  return switch (state.status) {
    EquipmentStatus.error => Text(st.statusError, overflow: TextOverflow.ellipsis, style: red),
    // An amplifier that has gone quiet has most often been switched off, which is no fault.
    EquipmentStatus.connected when state.stale && category == kCategoryAmplifier => Text(st.amplifierOff, overflow: TextOverflow.ellipsis, style: grey),
    EquipmentStatus.connected when state.stale => Text(st.statusStale, overflow: TextOverflow.ellipsis, style: red),
    EquipmentStatus.connected when state.amplifier?.alarm != null => Text(
      st.amplifierAlarmLine(alarm: amplifierAlarmText(st, state.amplifier!.alarm!)),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: red,
    ),
    EquipmentStatus.connected => reading ?? Text(st.statusConnected, overflow: TextOverflow.ellipsis, style: grey),
    EquipmentStatus.connecting || EquipmentStatus.disconnecting => Text(equipmentStatusLabel(context, state), overflow: TextOverflow.ellipsis, style: grey),
    _ => null,
  };
}

/// What a connected device of [category] is doing, in a few words: where a rotator points, which
/// antenna each of a switch's radio ports is on, an amplifier's operate or standby and band, a
/// GPS receiver's fix, what an SO2R box puts in the operator's ears ([so2rAudio]). Null for one
/// that has not said, and for kinds that have nothing to say. A radio's is its [RadioReading].
String? deviceReadingText(BuildContext context, String category, EquipmentState state, {So2rAudio? so2rAudio}) {
  final st = context.t.settings.station;
  switch (category) {
    case kCategoryRotator:
      final at = state.rotator;
      if (at == null) return null;
      return [
        st.rotatorAzimuthReadingShort(degrees: at.azimuth),
        if (at.elevation case final elevation?) st.rotatorElevationReadingShort(degrees: elevation),
      ].join(' · ');
    case kCategoryAntennaSwitch:
      final names = {for (final antenna in state.switchAntennas) antenna.key: antenna.name};
      final ports = [
        for (final port in state.switchPorts)
          st.switchPortReading(
            port: port.label,
            // None only for a port on nothing: a key the switch has not named yet is an antenna.
            antenna: switch (port.selectedAntennaKey) {
              null => st.switchNoAntenna,
              final key => names[key] ?? key,
            },
          ),
      ];
      return ports.isEmpty ? null : ports.join(' · ');
    case kCategoryAmplifier:
      final amp = state.amplifier;
      if (amp == null) return null;
      return [amp.operate ? st.amplifierOperate : st.amplifierStandby, amp.band ?? st.amplifierNoBand].join(' · ');
    case kCategoryGps:
      return switch (state.gps) {
        final gps? => gpsReadingText(context, gps),
        // No reading at all is not a search: a receiver without a fix still reports one every
        // second, so nothing yet is nothing heard — a firewall, a sender aimed elsewhere, a port
        // that is not NMEA.
        null => st.gpsWaiting,
      };
    case kCategorySo2rSwitch:
      return switch (so2rAudio) {
        null => null,
        final audio when audio.stereo => st.so2rHearingStereo(radio: audio.focus),
        final audio => st.so2rHearing(radio: audio.focus),
      };
  }
  return null;
}

/// A GPS receiver's fix, as its grid and satellites, or that it is still searching.
String gpsReadingText(BuildContext context, GpsReading gps) {
  final st = context.t.settings.station;
  final satellites = gps.satellites == null ? null : st.gpsSatellites(count: gps.satellites!);
  if (gps.hasFix) {
    final grid = gridForLocation(gps.latitude!, gps.longitude!);
    return satellites == null ? grid : st.gpsFix(grid: grid, satellites: satellites);
  }
  return satellites == null ? st.gpsSearching : st.gpsSearchingWith(satellites: satellites);
}

/// Whether [uuid] has a place in the station as it stands: a logging set's radio, a pick of
/// either set (antenna, key, scope), equipment the sets' antennas depend on, the SO2R box, the keyer in use, or where the location comes from. An inventory
/// row greys the glyph of everything else.
bool inStation(CatService cat, String uuid) {
  final node = cat.nodeFor(uuid);
  if (node == null) return false;
  final entries = cat.entriesOf(uuid);
  final radio2 = cat.radio2;
  if (entries.any((entry) => cat.isRadio1(entry) || entry == radio2)) return true;
  if (cat.typeFor(node)?.category case final category?) {
    if (cat.designatedFor(category) == uuid) return true;
    if (radio2 != null && cat.designatedFor(category, radio: radio2) == uuid) return true;
  }
  // The antennas the sets are on, which the wiring can say over a pick, and those they receive on.
  for (final radio in [null, ?radio2]) {
    if (cat.antennaInUse(radio: radio) == uuid || cat.receiveAntennaInUse(radio: radio) == uuid) return true;
  }
  return cat.antennaEquipmentInUse.contains(uuid) || cat.so2rSwitch == uuid || cat.designatedKeyerNode?.uuid == uuid || cat.gpsReceiver == uuid;
}

String amplifierAlarmText(Translations$settings$station$en st, AmplifierAlarm alarm) {
  final a = st.amplifierAlarms;
  return switch (alarm) {
    AmplifierAlarm.swr => a.swr,
    AmplifierAlarm.protection => a.protection,
    AmplifierAlarm.overdrive => a.overdrive,
    AmplifierAlarm.overheating => a.overheating,
    AmplifierAlarm.combinerFault => a.combinerFault,
    AmplifierAlarm.other => a.generic,
  };
}
