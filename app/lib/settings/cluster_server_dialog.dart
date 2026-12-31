// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Select Server dialog, opened from the DX Cluster section's Cluster
// Server row: one of the known servers, or any other by server and port
// (docs/design/cluster.md § Choosing a node).

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';

import '../services/cluster/cluster_service.dart';
import '../services/cluster/cluster_settings.dart';
import '../services/error_reporting_service.dart';
import '../services/settings_service.dart';
import '../tools/distance_format.dart';

bool _isOther(SettingsService settings) => settings.settingValue(ClusterSettings.group, ClusterSettings.nodeKey) == ClusterSettings.custom;

String _storedHost(SettingsService settings) => '${settings.settingValue(ClusterSettings.group, ClusterSettings.customHostKey) ?? ''}'.trim();

int? _storedPort(SettingsService settings) {
  final raw = settings.settingValue(ClusterSettings.group, ClusterSettings.customPortKey);
  return raw is num ? raw.toInt() : int.tryParse('${raw ?? ''}');
}

/// The server the settings name, as the section's row says it.
String clusterServerText(SettingsService settings) {
  final node = ClusterSettings.node(settings);
  if (!_isOther(settings)) return '${node.name} · ${node.address} · ${node.description}';
  // Another server with no host yet posts to the default one; saying so is
  // the only place the operator learns it.
  if (_storedHost(settings).isEmpty) return t.settings.cluster.serverOtherIncomplete(node: node.name);
  return node.address;
}

/// A known node as the picker lists it: its call in bold with where it is
/// across from it, and the program it runs below in a smaller face, with
/// [measures] across from that.
class ClusterNodeLabel extends StatelessWidget {
  const ClusterNodeLabel(this.node, {super.key, this.measures});

  final ClusterNode node;

  /// How far away it is and how it answered a ping, whichever are known.
  final String? measures;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(node.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(width: Space.md),
            Expanded(
              child: Text(node.location ?? '', textAlign: TextAlign.end, maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
        DefaultTextStyle.merge(
          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          child: Row(
            children: [
              Expanded(child: Text(node.software ?? '')),
              if (measures != null) Text(measures!),
            ],
          ),
        ),
      ],
    );
  }
}

/// The server settings as declared fields, so SET and SHOW reach them; the
/// section lists none of them (the dialog edits them). The address is
/// `formOnly` (settings_registry.dart): the app connects to whatever it
/// names, the local network included, so only the operator gives it one.
List<Map<String, dynamic>> clusterServerElements(SettingsService settings) {
  final s = t.settings.cluster;
  return [
    {
      'type': 'field',
      'fieldType': 'select',
      'key': ClusterSettings.nodeKey,
      'label': s.server,
      'value': _isOther(settings) ? ClusterSettings.custom : ClusterSettings.node(settings).name,
      'options': [
        for (final known in knownClusterNodes) {'label': '${known.name} · ${known.description}', 'value': known.name},
        {'label': s.serverOther, 'value': ClusterSettings.custom},
      ],
    },
    {'type': 'field', 'fieldType': 'text', 'key': ClusterSettings.customHostKey, 'label': s.customHost, 'value': _storedHost(settings), 'formOnly': true},
    {'type': 'field', 'fieldType': 'number', 'key': ClusterSettings.customPortKey, 'label': s.customPort, 'value': _storedPort(settings), 'formOnly': true},
  ];
}

Future<void> commitClusterServerSetting(SettingsService settings, String key, dynamic value) async {
  switch (key) {
    case ClusterSettings.customPortKey:
      final port = value is num ? value.toInt() : int.tryParse('${value ?? ''}'.trim());
      await settings.setSettingValue(ClusterSettings.group, key, port);
    case ClusterSettings.nodeKey || ClusterSettings.customHostKey:
      await settings.setSettingValue(ClusterSettings.group, key, value is String ? value.trim() : value);
  }
}

const double _checkWidth = 24;

enum _SortBy { name, distance, ping }

class ClusterServerDialog extends StatefulWidget {
  final SettingsService settings;

  const ClusterServerDialog({super.key, required this.settings, required this.cluster});

  /// What pings the nodes.
  final ClusterService cluster;

  @override
  State<ClusterServerDialog> createState() => _ClusterServerDialogState();
}

class _ClusterServerDialogState extends State<ClusterServerDialog> {
  late bool _other = _isOther(widget.settings);
  late final _host = TextEditingController(text: _storedHost(widget.settings));
  late final _port = TextEditingController(text: _storedPort(widget.settings)?.toString() ?? '');
  final _hostFocus = FocusNode();

  /// How the rows are ordered: by distance when the operator's location is
  /// known as the dialog opens, by name otherwise.
  _SortBy _sortBy = _SortBy.name;

  /// The rows' order, changed only by the operator's choice or by the answer
  /// that choice waits for, so a row is not pulled from under a click.
  late List<ClusterNode> _order = _sorted();

  /// False until the quick location answer is in: the rows wait for it,
  /// hidden, rather than reorder once shown.
  bool _ready = false;

  /// Where the operator is; null until known, or for good when unknown.
  GridLocation? _here;

  /// Each node's answer to the last ping: absent until it answers, null when
  /// it did not.
  final _pings = <ClusterNode, Duration?>{};
  bool _pinging = false;

  @override
  void initState() {
    super.initState();
    unawaited(_locate());
  }

  Future<void> _locate() async {
    final here = await _located(widget.cluster.operatorLocation, limit: const Duration(seconds: 2));
    if (!mounted) return;
    setState(() {
      _ready = true;
      _here = here;
      if (here != null) {
        _sortBy = _SortBy.distance;
        _order = _sorted();
      }
    });
    if (here != null) return;
    // Seconds, perhaps: the distances fill in, and Distance can be picked,
    // but no row moves for it.
    final looked = await _located(widget.cluster.operatorLocationLookup);
    if (mounted && looked != null) setState(() => _here = looked);
  }

  /// [find]'s answer, or null without one: past [limit], or failing — a
  /// failure reported, not left to escape unhandled.
  Future<GridLocation?> _located(Future<GridLocation?> Function()? find, {Duration? limit}) async {
    if (find == null) return null;
    // Declared, not inferred from [find]: one that only throws is a
    // Future<Never>, whose timeout cannot take a null.
    Future<GridLocation?> answer() async => find();
    try {
      return await (limit == null ? answer() : answer().timeout(limit, onTimeout: () => null));
    } catch (error, stack) {
      ErrorReportingService.report(error, stack, context: 'cluster:operatorLocation');
      return null;
    }
  }

  void _sortTo(_SortBy sortBy) {
    if (sortBy != _SortBy.ping) {
      setState(() {
        _sortBy = sortBy;
        _order = _sorted();
      });
      return;
    }
    // The rows hold their order until the run's answers are in; picking Ping
    // time again during a run is that same run.
    setState(() => _sortBy = sortBy);
    if (!_pinging) unawaited(_ping());
  }

  /// Pings every node at once; the rows take the ping order once every node
  /// has answered or given up.
  Future<void> _ping() async {
    setState(() {
      _pinging = true;
      _pings.clear();
    });
    await Future.wait([
      for (final node in knownClusterNodes)
        widget.cluster.ping(node).then((elapsed) {
          if (mounted) setState(() => _pings[node] = elapsed);
        }),
    ]);
    if (!mounted) return;
    setState(() {
      _pinging = false;
      if (_sortBy == _SortBy.ping) _order = _sorted();
    });
  }

  /// [knownClusterNodes] by [_sortBy]; what has no answer to sort by — no
  /// ping back, an operator nowhere known — goes last, in the list's order.
  List<ClusterNode> _sorted() {
    if (_sortBy == _SortBy.name) return [...knownClusterNodes]..sort((a, b) => a.name.compareTo(b.name));
    final keys = {for (final node in knownClusterNodes) node: _sortBy == _SortBy.distance ? _distanceKm(node) : _pings[node]?.inMicroseconds};
    final index = {for (final (i, node) in knownClusterNodes.indexed) node: i};
    // The list's own order breaks ties, since List.sort is not stable.
    return [...knownClusterNodes]..sort((a, b) {
      final ka = keys[a], kb = keys[b];
      if ((ka == null) != (kb == null)) return ka == null ? 1 : -1;
      final byKey = ka == null ? 0 : ka.compareTo(kb!);
      return byKey != 0 ? byKey : index[a]!.compareTo(index[b]!);
    });
  }

  double? _distanceKm(ClusterNode node) {
    final here = _here, there = node.position;
    return here == null || there == null ? null : distanceOnEarthKm(here, there);
  }

  /// The row's distance and its ping, whichever are known.
  String? _measures(ClusterNode node) {
    final s = context.t.settings.cluster;
    final km = _distanceKm(node);
    final elapsed = _pings[node];
    final parts = [if (km != null) _distanceText(km), if (_pings.containsKey(node)) elapsed == null ? s.pingNone : s.pingTime(ms: elapsed.inMilliseconds)];
    return parts.isEmpty ? null : parts.join(' · ');
  }

  /// Rounded: the operator's location may be no finer than their state.
  String _distanceText(double km) {
    final miles = widget.settings.distanceUnits == DistanceUnits.miles;
    return fmtDistance(approxRoundedKm(km, miles: miles), miles: miles);
  }

  void _pick(ClusterNode node) {
    _other = false;
    unawaited(widget.settings.setSettingValue(ClusterSettings.group, ClusterSettings.nodeKey, node.name));
    Navigator.pop(context);
  }

  void _pickOther() {
    setState(() => _other = true);
    WidgetsBinding.instance.addPostFrameCallback((_) => _hostFocus.requestFocus());
  }

  /// What was typed for another server, kept by every way out of the dialog
  /// — Done, Escape, a tap outside — since none of them means discard it.
  /// With no server typed, the previous choice stands: another server with
  /// no host would quietly post to the default.
  Future<void> _commitOther(SettingsService settings, String host, String port) async {
    if (host.isEmpty) return;
    // One write, so the service sees one change, to the whole address: a
    // picked node is dialled at once, and host then port as two writes would
    // dial the new host at the old port first.
    await settings.updateSettingsGroup(ClusterSettings.group, {
      ClusterSettings.customHostKey: host,
      ClusterSettings.customPortKey: int.tryParse(port),
      ClusterSettings.nodeKey: ClusterSettings.custom,
    });
  }

  @override
  void dispose() {
    if (_other) unawaited(_commitOther(widget.settings, _host.text.trim(), _port.text.trim()));
    _host.dispose();
    _port.dispose();
    _hostFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = context.t.settings.cluster;
    final current = ClusterSettings.node(widget.settings);
    void done() => Navigator.pop(context);
    // Pinging connects to every node, so not with Connect to cluster off.
    final pings = widget.cluster.supported && ClusterSettings.connects(widget.settings);
    // Every row keeps the check's room, so the calls line up whichever is picked.
    Widget check(bool picked) => SizedBox(width: _checkWidth, child: picked ? const Icon(MdiIcons.check) : null);
    final small = Theme.of(context).textTheme.bodyMedium;
    return HaloDialog(
      title: Row(
        children: [
          Expanded(child: Text(s.selectServer)),
          Text(s.sortBy, style: small),
          const SizedBox(width: Space.sm),
          DropdownButtonHideUnderline(
            child: DropdownButton<_SortBy>(
              isDense: true,
              value: _sortBy,
              style: small,
              icon: dropdownTrailingIcon,
              items: [
                DropdownMenuItem(value: _SortBy.name, child: Text(s.sortName)),
                // Until the operator's location is known, or for good when it cannot be.
                DropdownMenuItem(value: _SortBy.distance, enabled: _here != null, child: Text(s.sortDistance)),
                // Pinging connects to every node, so not with Connect to cluster
                // off. Listed even then: the choice may be the one in effect.
                DropdownMenuItem(value: _SortBy.ping, enabled: pings, child: Text(s.sortPing)),
              ],
              onChanged: (value) => value == null ? null : _sortTo(value),
            ),
          ),
        ],
      ),
      // Edge to edge, as the app's other select dialogs are.
      contentPadding: EdgeInsets.zero,
      // Hidden, holding its place, until the rows' first order is known.
      content: Visibility(
        visible: _ready,
        maintainSize: true,
        maintainAnimation: true,
        maintainState: true,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final node in _order)
              ListTile(
                key: ValueKey(node.name),
                leading: check(!_other && node == current),
                minLeadingWidth: _checkWidth,
                title: ClusterNodeLabel(node, measures: _measures(node)),
                onTap: () => _pick(node),
                mouseCursor: SystemMouseCursors.click,
              ),
            ListTile(
              leading: check(_other),
              minLeadingWidth: _checkWidth,
              title: Text(s.serverOther),
              onTap: _pickOther,
              mouseCursor: SystemMouseCursors.click,
            ),
            if (_other)
              Padding(
                padding: const EdgeInsets.fromLTRB(Space.xl, Space.xs, Space.xl, Space.md),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: TextField(
                        controller: _host,
                        focusNode: _hostFocus,
                        autocorrect: false,
                        keyboardType: TextInputType.url,
                        decoration: poloFieldDecoration(context, s.customHost, hintText: 'dxc.example.net'),
                        onSubmitted: (_) => done(),
                      ),
                    ),
                    const SizedBox(width: Space.md),
                    Expanded(
                      child: TextField(
                        controller: _port,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(5)],
                        decoration: poloFieldDecoration(context, s.customPort, hintText: '23'),
                        onSubmitted: (_) => done(),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
      cancel: TextButton(onPressed: done, child: Text(context.t.common.done)),
    );
  }
}
