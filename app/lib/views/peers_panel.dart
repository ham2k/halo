// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Peer Devices settings panel (HALO-310): this device's name, the
// switches that decide whether it goes anywhere, and one list of every
// device this operator can reach — linked or merely on the network.
//
// Its own panel rather than rows inside Sync: that one is entirely about the
// LoFi cloud account (email identity, server-side counts, connection
// requests), and "device" there means a client registered to an account.
// Here it means a box on this network. Conflating the two would make both
// harder to reason about.

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

import 'package:halo_i18n/halo_i18n.dart';
import '../services/halo_services.dart';
import '../services/error_reporting_service.dart';
import '../services/peer/ble/peer_ble_transport.dart';
import '../services/peer/peer_beacon_types.dart' show isTypeablePeerHost;
import '../services/peer/peer_service.dart';
import 'peer_pairing_dialog.dart';
import 'peer_screen_sources.dart';

class PeersPanel extends StatefulWidget {
  final HaLoServices services;

  const PeersPanel({super.key, required this.services});

  @override
  State<PeersPanel> createState() => _PeersPanelState();
}

class _PeersPanelState extends State<PeersPanel> {
  late final TextEditingController _nameController;
  late final FocusNode _nameFocus;
  PeerService get _peers => widget.services.peerService;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.services.settings.peerDeviceName);
    // Committing on focus loss as well as on submit: a name typed and then
    // tapped away from would otherwise be discarded without a word, which
    // reads as the field not persisting at all.
    _nameFocus = FocusNode()
      ..addListener(() {
        if (!_nameFocus.hasFocus) _commitName(_nameController.text);
      });
    _peers.addListener(_onPeersChanged);
    widget.services.settings.addListener(_onSettingsChanged);
  }

  @override
  void dispose() {
    _peers.removeListener(_onPeersChanged);
    widget.services.settings.removeListener(_onSettingsChanged);
    _nameFocus.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _commitName(String value) {
    final settings = widget.services.settings;
    final trimmed = value.trim();
    if (trimmed == settings.peerDeviceName) return;
    unawaited(
      settings.setPeerDeviceName(trimmed).then((_) {
        // A cleared field falls back to the derived default name — put that
        // name INTO the field, or it would sit blank while the network
        // broadcasts the fallback, and every later blur would re-commit ''
        // forever (empty never compares equal to the computed getter).
        if (trimmed.isEmpty && mounted) {
          _nameController.text = settings.peerDeviceName;
        }
        // Re-applies the name to the running service — beacons and future
        // sessions carry it from here; without this the network keeps the old
        // name until something else happens to reconcile.
        widget.services.updatePeerSharing();
      }),
    );
  }

  void _onSettingsChanged() {
    if (mounted) setState(() {});
  }

  void _onPeersChanged() {
    if (!mounted) return;
    setState(() {});
  }

  Future<bool> _confirm(String title, String body, String action) async {
    final confirmed = await showHaloDialog<bool>(
      context: context,
      builder: (dialogContext) => HaloDialog(
        title: Text(title),
        content: Text(body),
        cancel: TextButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(dialogContext.t.common.cancel)),
        actions: [FilledButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text(action))],
      ),
    );
    return confirmed == true;
  }

  Future<void> _remove(String deviceId, String name) async {
    final t = context.t.settings.peers;
    if (!await _confirm(t.removeTitle(name: name), t.removeBody, t.remove)) return;
    await _peers.removeFromGroup(deviceId);
  }

  Future<void> _leave(String groupId, String name) async {
    final t = context.t.settings.peers;
    if (!await _confirm(t.leaveTitle(name: name), t.leaveBody, t.leave)) return;
    await _peers.leaveGroup(groupId);
  }

  Future<void> _addAddress() async {
    final host = await showHaloDialog<String>(context: context, builder: (_) => const _AddAddressDialog());
    final trimmed = host?.trim() ?? '';
    final settings = widget.services.settings;
    if (trimmed.isEmpty || settings.peerTypedAddresses.contains(trimmed)) return;
    await settings.setPeerTypedAddresses([...settings.peerTypedAddresses, trimmed]);
    widget.services.updatePeerSharing();
  }

  Future<void> _removeAddress(String host) async {
    final settings = widget.services.settings;
    await settings.setPeerTypedAddresses([...settings.peerTypedAddresses.where((h) => h != host)]);
    widget.services.updatePeerSharing();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.peers;
    final settings = widget.services.settings;
    final enabled = settings.peerSyncEnabled;

    return SectionedListView(
      children: [
        // The name leads: it is what every other device calls this one, so
        // it is the first thing worth getting right — the switches below it
        // only decide whether that name goes anywhere.
        SectionHeader(t.thisDevice),
        Padding(
          // The list's OWN inset, read from the ambient ListTileTheme rather
          // than guessed at — a hard-coded number drifts out of line with
          // every row around it the moment the theme's changes.
          padding: (ListTileTheme.of(context).contentPadding ?? EdgeInsets.zero).add(const EdgeInsets.symmetric(vertical: Space.md)),
          child: TextField(
            controller: _nameController,
            focusNode: _nameFocus,
            decoration: InputDecoration(labelText: t.deviceName, helperText: t.deviceNameHint, helperMaxLines: 2, border: const OutlineInputBorder()),
            // On submit and focus loss rather than on every keystroke: this
            // name is broadcast, and re-announcing on each character typed
            // would be noise on the network and a jittery name on every
            // peer.
            onSubmitted: _commitName,
          ),
        ),
        SwitchListTile(
          title: Text(t.enable),
          subtitle: Text(t.enableDescription),
          value: enabled,
          onChanged: (value) async {
            await settings.setPeerSyncEnabled(value);
            // The switch alone is not enough: the service also has to be told
            // which operation (if any) is open, which only HaLoServices knows.
            widget.services.updatePeerSharing();
          },
        ),
        // Its own opt-in under the master switch: Bluetooth pops an OS
        // permission prompt and holds a radio, which "connect to other
        // devices" alone never implied. Absent entirely where no BLE
        // transport exists (web) — a switch that silently does nothing
        // would read as the feature being broken.
        if (enabled && _peers.bleAvailable)
          SwitchListTile(
            title: Text(t.bleEnable),
            subtitle: Text(t.bleDescription),
            value: settings.peerBleEnabled,
            onChanged: (value) async {
              await settings.setPeerBleEnabled(value);
              widget.services.updatePeerSharing();
            },
          ),
        // Only the negative. A radio that is doing its job says so by peers
        // appearing in the list below; a row confirming it is on adds a line
        // to every healthy panel to tell the operator nothing is wrong.
        if (enabled)
          if (_peers.bleError case final problem?)
            ListTile(
              leading: Icon(MdiIcons.alertCircleOutline, color: Theme.of(context).colorScheme.error),
              title: Text(t.bleProblem(error: problem)),
            ),
        if (_peers.error case final problem?)
          ListTile(
            leading: Icon(MdiIcons.alertCircleOutline, color: Theme.of(context).colorScheme.error),
            title: Text(t.problem(error: problem)),
          ),
        // The Your Devices band belongs to [_DeviceList] along with the
        // Nearby one: both name rows the stream decides, and a band pins
        // only over rows its own list holds. Which makes it slivers, so the
        // list above is told rather than left to guess.
        SectionedSlivers(
          slivers: [
            _DeviceList(
              services: widget.services,
              onRemove: _remove,
              onLeave: _leave,
              // Add and Join, on a device asking or not: either tap is this
              // operator's answer, so it answers a waiting question, or dials
              // and asks the far operator, with no prompt of its own on top.
              onAllow: _peers.requestLink,
            ),
          ],
        ),
        // For a device no beacon reaches, across a VPN or on another
        // network (docs/design/peer-network.md §4.3). Below the devices it
        // finds: an address leads to one of them.
        if (enabled) ...[
          SectionHeader(t.byAddress),
          for (final host in settings.peerTypedAddresses)
            ListTile(
              leading: const Icon(MdiIcons.ipNetworkOutline),
              title: Text(host),
              subtitle: Text(switch (_peers.peerAtAddress(host)) {
                _ when _peers.isThisDeviceAddress(host) => t.addressThisDevice,
                final runtime? => t.addressFound(device: peerDisplayName(null, runtime, runtime.beacon.deviceId)),
                null => t.addressNotFound,
              }),
              trailing: TextButton(onPressed: () => _removeAddress(host), child: Text(t.removeAddress)),
            ),
          ListTile(leading: const Icon(MdiIcons.plus), title: Text(t.addAddress), onTap: _addAddress),
        ],
        // Last, past the devices: it is a section in its own right rather
        // than a sub-switch of the master one, and everything above it is
        // about reaching the other devices at all.
        if (enabled && settings.experimentEnabled('remote') /* stored key, see experiments.yaml */ )
          SectionedSlivers(slivers: [PeerScreenSources(services: widget.services)]),
      ],
    );
  }
}

/// What a list shows when the guest lists themselves could not be read.
///
/// Never the empty-state text: "no devices linked yet" is a positive claim,
/// and telling an operator whose devices ARE linked to go and link them —
/// over a database fault nothing reported — sends them to fix the wrong
/// thing.
Widget _listProblem(BuildContext context, Object problem) => ListTile(
  leading: Icon(MdiIcons.alertCircleOutline, color: Theme.of(context).colorScheme.error),
  title: Text(context.t.settings.peers.deviceListProblem(error: '$problem')),
);

/// The guest lists' rows, with a failure reported once when it happens.
///
/// The report belongs here rather than in the builder that renders it: a
/// StreamBuilder holds an error snapshot until the next event, and these
/// panels rebuild on every beacon — reporting from `build` would upload the
/// same fault several times a second.
Stream<List<PeerGuestRow>> _reportingGuestStream(PeerService peers) => peers.groups.watchAll().transform(
  StreamTransformer<List<PeerGuestRow>, List<PeerGuestRow>>.fromHandlers(
    handleError: (error, stack, sink) {
      ErrorReportingService.report(error, stack, context: 'PeersPanel:guestStream');
      sink.addError(error, stack);
    },
  ),
);

/// A present device's own beacon wins; the guest row is the fallback for one
/// that is not on the network. The row's name follows the device's hellos
/// (`PeerGroupStore.rename`), but only once a link to it is up.
String peerDisplayName(PeerGuestRow? row, PeerRuntime? runtime, String deviceId) {
  final beaconName = runtime?.beacon.deviceName ?? '';
  if (beaconName.isNotEmpty) return beaconName;
  if (row != null && row.name.isNotEmpty) return row.name;
  return shortPeerDeviceId(deviceId);
}

/// The devices in a group with this one by their account (peer-network.md
/// §5.2), less any also a guest, which list once, as a guest. They have no
/// Remove: signing out is what takes them out.
List<String> _accountOnly(PeerService peers, Iterable<String> guests) {
  final guestIds = guests.toSet();
  return [
    for (final id in peers.accountDeviceIds)
      if (!guestIds.contains(id)) id,
  ];
}

/// The active guests the lists put in a group with this device, one row per
/// device, from [rows].
Map<String, PeerGuestRow> _guestsOf(PeerService peers, List<PeerGuestRow> rows) {
  final mine = PeerGroupStore.groupsOf(rows, peers.localDeviceId, peers.localAccountTag?.call());
  return {
    for (final row in rows)
      if (row.deviceId != peers.localDeviceId && row.status == PeerGuestStatus.active && mine.contains(row.groupId)) row.deviceId: row,
  };
}

/// This device's own place in each group it is a guest of, for Leave: every
/// group it is active in but its own account's.
List<PeerGuestRow> _membershipsOf(PeerService peers, List<PeerGuestRow> rows) => [
  for (final row in rows)
    if (row.deviceId == peers.localDeviceId && row.status == PeerGuestStatus.active && row.groupId != peers.localAccountTag?.call()) row,
];

String _accountDeviceName(PeerService peers, String deviceId) => peers.nameOf(deviceId) ?? shortPeerDeviceId(deviceId);

/// The devices on the network that this operator has no group with.
///
/// A device in a group that is also beaconing belongs to that section, which
/// carries its live status — listing it here as well would show one box as
/// two.
List<String> unlinkedPeerDeviceIds(Set<String> linked, Iterable<String> present) => [
  for (final id in present)
    if (!linked.contains(id)) id,
];

String _statusLabel(BuildContext context, PeerRuntime? runtime, {bool present = false}) {
  final t = context.t.settings.peers;
  final session = runtime?.session;
  final name = runtime?.beacon.deviceName ?? '';
  String asking(PeerSession session) => '$name ${session.peerAsks ? t.asksToJoin : t.offersToAdd}'.trim();
  final waiting = session != null && (session.awaitingAnswer || session.localTrusts);
  // A session carrying a shared log by membership reads connected or
  // syncing, except while a group question is open over it, one way or the
  // other.
  final label = session != null && session.admitted && !session.established && (session.asksToPair || waiting)
      ? (session.asksToPair ? asking(session) : t.waitingForThem)
      : switch (runtime?.session?.state) {
          // Live and established-but-idle read the same: the link is UP either
          // way, and reading the idle one as "Not connected" would tell the
          // operator their working pair is broken. Whether the two ends have the
          // same operation open is the operation's business, not this list's.
          PeerSessionState.live || PeerSessionState.connected => t.connected,
          PeerSessionState.syncing => t.syncing,
          PeerSessionState.handshaking => t.connecting,
          // Asking this operator, or waiting on the far one. A peer asked
          // about a recovery instead (shared-operations.md §6.6) is asking
          // nothing here, and carries nothing until it has the operation
          // open: "Connected" would read as the log arriving.
          // Met and asked nothing either way: the row's Add and Join are the
          // next step, and "Waiting" would claim a request nobody made.
          PeerSessionState.needsPairing =>
            session!.asksToPair
                ? asking(session)
                : waiting
                ? t.waitingForThem
                : t.notAdded,
          // An Add or Join tapped and still dialling, or retrying a dial that failed:
          // "Not connected" under it would read as the tap having done nothing.
          _ =>
            runtime?.linkRequested == true
                ? t.connecting
                // Here with no link of its own, heard through the devices
                // between: "Not connected" would read as a fault to fix.
                : present || runtime?.indirect == true
                ? t.linkedIndirectly
                : t.notConnected,
        };
  // Which pipe carries the pair matters in the field: "connected via
  // Bluetooth" at a WiFi-less park is working as intended, the same words
  // at home mean the LAN path is broken.
  if (runtime?.session?.link is PeerBleLink && runtime?.session?.state != PeerSessionState.closed) {
    return '$label · ${t.viaBluetooth}';
  }
  return label;
}

/// The app's established "is it connected" affordance — a small filled
/// circle with a semantics label, never a tooltip (a source-scanning test
/// forbids those outright).
Widget _statusDot(BuildContext context, PeerRuntime? runtime, {bool present = false}) {
  final theme = Theme.of(context);
  final live = runtime?.session?.state == PeerSessionState.live || runtime?.session?.state == PeerSessionState.connected;
  final busy = runtime?.session?.state == PeerSessionState.syncing || runtime?.session?.state == PeerSessionState.handshaking;
  final color = live
      ? HaloTokens.fromTheme(theme)['connected']
      : runtime?.session == null && (present || runtime?.indirect == true)
      ? HaloTokens.fromTheme(theme)['connected'].withValues(alpha: 0.4)
      : busy
      ? HaloTokens.fromTheme(theme)['pending']
      : theme.disabledColor;
  return Semantics(
    label: _statusLabel(context, runtime, present: present),
    child: Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    ),
  );
}

/// One list for every device this operator has a relationship with — the
/// ones in a group with this device, and the ones on the network right now.
///
/// Two sections would put a linked device that is also present into both,
/// with nothing saying they are the same box; the operator's question is
/// "which of my devices can I reach", and that is one question.
///
/// The group half comes straight off the guest lists' own stream so an
/// approval or a removal happening anywhere (including from the prompt above,
/// or on another device) is reflected without this panel having to be told.
class _DeviceList extends StatefulWidget {
  final HaLoServices services;
  final Future<void> Function(String deviceId, String name) onRemove;
  final Future<void> Function(String groupId, String name) onLeave;
  final void Function(String deviceId, {bool join}) onAllow;

  const _DeviceList({required this.services, required this.onRemove, required this.onLeave, required this.onAllow});

  @override
  State<_DeviceList> createState() => _DeviceListState();
}

class _DeviceListState extends State<_DeviceList> {
  /// Subscribed once, not rebuilt.
  ///
  /// A drift query stream created inside `build()` is a new subscription on
  /// every rebuild — the old one is cancelled and re-opened each time the
  /// panel repaints, which this panel does on every beacon. Besides the
  /// wasted queries, each cancel schedules drift's own teardown timer, which
  /// is enough to make a widget test fail with "A Timer is still pending".
  late final Stream<List<PeerGuestRow>> _guestRows = _reportingGuestStream(widget.services.peerService);

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.peers;
    final service = widget.services.peerService;
    return StreamBuilder<List<PeerGuestRow>>(
      stream: _guestRows,
      builder: (context, snapshot) {
        final rows = snapshot.data ?? const <PeerGuestRow>[];
        final guests = _guestsOf(service, rows);
        final memberships = _membershipsOf(service, rows);
        final peers = service.peers;
        final account = _accountOnly(service, guests.keys);
        final nearby = unlinkedPeerDeviceIds({...guests.keys, ...account}, peers.keys);
        // Its own sections, cut here rather than by the list above: the
        // Nearby band names rows this widget builds, and a band the host
        // cannot see would leave them under the band before it.
        return SliverMainAxisGroup(
          slivers: sectionSlivers(context, [
            SectionHeader(t.yourDevices),
            // Above the rows, not instead of them: a fault reading the lists
            // must not take away the button that answers a device asking
            // right now.
            if (snapshot.error case final problem?) _listProblem(context, problem),
            // This device's own place in a group it is a guest of, first:
            // it says whose devices the rows below are.
            for (final row in memberships)
              ListTile(
                leading: const Icon(MdiIcons.accountGroupOutline),
                title: Text(row.approvedBy == service.localDeviceId ? t.ownGroup : t.guestOf(name: row.approvedByName)),
                trailing: TextButton(onPressed: () => unawaited(widget.onLeave(row.groupId, row.approvedByName)), child: Text(t.leave)),
              ),
            // Keyed on the group rows alone. A stranger beaconing nearby is
            // not evidence that this operator has added anything, and hiding
            // the guidance because one appeared leaves them with no way to
            // find out how.
            if (guests.isEmpty && account.isEmpty && memberships.isEmpty)
              // Not while the first query is still in flight: "no devices
              // added yet" is a positive claim, and devices that ARE in a
              // group would carry it for the first frames.
              if (snapshot.connectionState != ConnectionState.waiting) ListTile(title: Text(t.noDevicesYet)) else const SizedBox.shrink(),
            for (final row in guests.values)
              _DeviceRow(
                deviceId: row.deviceId,
                name: peerDisplayName(row, peers[row.deviceId], row.deviceId),
                runtime: peers[row.deviceId],
                linked: true,
                present: service.isPresent(row.deviceId),
                addedBy: row.approvedByName,
                // Removed, one on this account is in the group again by its
                // hello: only signing out takes it out.
                onRemove: service.accountDeviceIds.contains(row.deviceId) ? null : widget.onRemove,
                onAllow: widget.onAllow,
              ),
            for (final id in account)
              _DeviceRow(deviceId: id, name: _accountDeviceName(service, id), runtime: peers[id], linked: true, present: service.isPresent(id)),
            if (nearby.isNotEmpty) ...[
              SectionHeader(t.nearby),
              for (final id in nearby)
                _DeviceRow(
                  deviceId: id,
                  name: peerDisplayName(null, peers[id], id),
                  runtime: peers[id],
                  linked: false,
                  mayAdd: service.mayApprove,
                  onAllow: widget.onAllow,
                ),
            ],
            // Devices another device listed, that this one has neither
            // heard nor linked yet (docs/design/peer-network.md §4.5): it is
            // dialling them, and a link that comes up moves each above.
            // Not a device in a group away from here, which its own row
            // above already shows: one box must not read as two.
            if ([
                  for (final lead in service.leads)
                    if (!guests.containsKey(lead.deviceId)) lead,
                ]
                case final leads when leads.isNotEmpty) ...[
              SectionHeader(t.heardOf),
              for (final lead in leads)
                ListTile(
                  leading: _statusDot(context, null),
                  title: Text(lead.deviceName, overflow: TextOverflow.ellipsis),
                  subtitle: Text(t.heardThrough(device: lead.viaName)),
                ),
            ],
          ]),
        );
      },
    );
  }
}

/// One device's row. Every action is optional: read-only surfaces outside
/// Settings show the same device in the same shape, and a Remove button on a
/// list embedded in the logging screen would put a destructive action a
/// mis-tap away from the log.
class _DeviceRow extends StatelessWidget {
  final String deviceId;
  final String name;
  final PeerRuntime? runtime;
  final bool linked;

  /// Here, linked or heard through other devices (`PeerService.isPresent`).
  final bool present;

  /// Who approved it, for a guest.
  final String? addedBy;

  /// This device may offer it a place (Add): false on a guest of an
  /// account's group, which approves nobody.
  final bool mayAdd;
  final Future<void> Function(String deviceId, String name)? onRemove;
  final void Function(String deviceId, {bool join})? onAllow;

  const _DeviceRow({
    required this.deviceId,
    required this.name,
    required this.runtime,
    required this.linked,
    this.present = false,
    this.addedBy,
    this.mayAdd = true,
    this.onRemove,
    this.onAllow,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.peers;
    final session = runtime?.session;
    // Asking us right now, and this operator has not answered. Only for the
    // device this row names: a dial to its address that another device
    // answered is filed here too, and a yes does not go to that one.
    final asking = onAllow != null && session?.asksToPair == true && session?.peer?.deviceId == deviceId;
    // Present and in no group with this device, with no request in flight —
    // the operator starts one. Without this a device removed while it keeps
    // beaconing is an inert row forever: nothing re-dials a peer that has
    // not moved, and nothing sweeps one still being heard.
    // Not while a grouped session is up, or a tap is still dialling: either
    // already is the link a tap would ask for. Nor, with no session up, for
    // a device known only from a link it opened, which left no address to
    // dial.
    final canAsk =
        onAllow != null &&
        !linked &&
        !asking &&
        runtime != null &&
        !runtime!.linkRequested &&
        // Up but carrying only a shared operation's log, by membership: a
        // tap asks the far operator over the link that is already there.
        (session?.pairable == true && session?.peer?.deviceId == deviceId ||
            !runtime!.isConnected && runtime!.beacon.address != null && runtime!.beacon.port != 0);
    final status = _statusLabel(context, runtime, present: present);
    final offered = session?.peerOffer != null;
    return ListTile(
      leading: _statusDot(context, runtime, present: present),
      title: Row(
        children: [
          Expanded(child: Text(name, overflow: TextOverflow.ellipsis)),
          const SizedBox(width: Space.md),
          // Right-aligned on the name's own line rather than under it: it is
          // an identifier to check at a glance, not a second label, and a
          // column of ids reads as a column.
          Text(shortPeerDeviceId(deviceId), style: haloMonoStyle(context, fontSize: 10).copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        ],
      ),
      subtitle: Text(addedBy == null ? status : '${t.guestAddedBy(name: addedBy!)} · $status'),
      trailing: asking
          ? FilledButton(
              onPressed: () => onAllow!(deviceId, join: offered),
              child: Text(offered ? t.join : t.add),
            )
          : canAsk
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextButton(onPressed: () => onAllow!(deviceId, join: true), child: Text(t.join)),
                if (mayAdd) TextButton(onPressed: () => onAllow!(deviceId), child: Text(t.add)),
              ],
            )
          : (linked && onRemove != null)
          ? IconButton(
              icon: Icon(MdiIcons.close, semanticLabel: t.remove),
              onPressed: () => unawaited(onRemove!(deviceId, name)),
            )
          : null,
    );
  }
}

/// The devices in a group with this one and how each is doing, read-only,
/// for surfaces outside the Settings panel.
///
/// Those only, unlike the panel's list: this answers "are my own devices
/// with me", which is a question an operator asks mid-operation. Adding a
/// stranger's beacon is a decision that belongs to Settings, where the
/// warning about who can ask is on screen.
class LinkedDevicesList extends StatefulWidget {
  final HaLoServices services;

  const LinkedDevicesList({super.key, required this.services});

  @override
  State<LinkedDevicesList> createState() => _LinkedDevicesListState();
}

class _LinkedDevicesListState extends State<LinkedDevicesList> {
  /// Subscribed once — see [_DeviceListState._guestRows] for why a drift
  /// stream must not be created inside `build()`.
  late final Stream<List<PeerGuestRow>> _guestRows = _reportingGuestStream(widget.services.peerService);

  PeerService get _peers => widget.services.peerService;

  @override
  void initState() {
    super.initState();
    // Its own listener: this list is built inside a dialog, so no parent
    // rebuild reaches it when a peer connects or drops.
    _peers.addListener(_onPeersChanged);
  }

  @override
  void dispose() {
    _peers.removeListener(_onPeersChanged);
    super.dispose();
  }

  void _onPeersChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.peers;
    return StreamBuilder<List<PeerGuestRow>>(
      stream: _guestRows,
      builder: (context, snapshot) {
        final guests = _guestsOf(_peers, snapshot.data ?? const <PeerGuestRow>[]);
        final peers = _peers.peers;
        final account = _accountOnly(_peers, guests.keys);
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (snapshot.error case final problem?) _listProblem(context, problem),
            if (guests.isEmpty && account.isEmpty && snapshot.connectionState != ConnectionState.waiting) ListTile(title: Text(t.noDevicesYet)),
            for (final row in guests.values)
              _DeviceRow(
                deviceId: row.deviceId,
                name: peerDisplayName(row, peers[row.deviceId], row.deviceId),
                runtime: peers[row.deviceId],
                linked: true,
                present: _peers.isPresent(row.deviceId),
                addedBy: row.approvedByName,
              ),
            for (final id in account)
              _DeviceRow(deviceId: id, name: _accountDeviceName(_peers, id), runtime: peers[id], linked: true, present: _peers.isPresent(id)),
          ],
        );
      },
    );
  }
}

/// Asks for an address or hostname, and pops with what was typed.
class _AddAddressDialog extends StatefulWidget {
  const _AddAddressDialog();

  @override
  State<_AddAddressDialog> createState() => _AddAddressDialogState();
}

class _AddAddressDialogState extends State<_AddAddressDialog> {
  final _controller = TextEditingController();
  bool _invalid = false;

  /// Pops with the text only when it is something the peer layer can
  /// reach; otherwise says why, rather than keeping an address that would
  /// read "Not found yet" forever.
  void _submit() {
    final text = _controller.text.trim();
    if (!isTypeablePeerHost(text)) {
      setState(() => _invalid = true);
      return;
    }
    Navigator.of(context).pop(text);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.settings.peers;
    return HaloDialog(
      title: Text(t.addAddressTitle),
      content: TextField(
        controller: _controller,
        autofocus: true,
        autocorrect: false,
        keyboardType: TextInputType.url,
        decoration: InputDecoration(
          labelText: t.addressLabel,
          helperText: t.addressHint,
          helperMaxLines: 3,
          errorText: _invalid ? t.addressInvalid : null,
          errorMaxLines: 3,
          border: const OutlineInputBorder(),
        ),
        onChanged: (_) {
          if (_invalid) setState(() => _invalid = false);
        },
        onSubmitted: (_) => _submit(),
      ),
      cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.cancel)),
      actions: [FilledButton(onPressed: _submit, child: Text(t.addAddressButton))],
    );
  }
}
