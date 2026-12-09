// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A shared operation's join code and its members, on the owner's devices
// and an active manager's (docs/design/shared-operations.md §7.1, §7.2):
// the requests to decide, the members with their levels, and, for the owner,
// the devices removed. The Sharing panel takes its place.

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/error_reporting_service.dart';
import '../../services/halo_services.dart';
import '../../services/shared_operations_service.dart';

Future<void> showJoinCodeDialog(BuildContext context, HaLoServices services, String operationUuid) => showModalPane<void>(
  context,
  title: context.t.activitiesView.sharedOperation,
  closeLabel: context.t.common.close,
  // Edge to edge, as a list dialog is: the bands run to the pane's sides,
  // and the code, the switch and the member rows take the settings row
  // inset from the SettingsList instead. The pane's own scroll view would
  // pad them all into a gutter.
  scrollable: false,
  builder: (_) => SettingsList(
    child: SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: Space.xl),
      child: JoinCodeDialog(services: services, operationUuid: operationUuid),
    ),
  ),
);

/// The operation whose sharing dialog is open, if any: a request it shows
/// needs no notice as well.
String? joinCodeDialogOpenFor;

/// The code in large characters, grouped in threes as it is read aloud
/// (`K7Q 2XM`), and New Code. It follows the row live: LoFi may answer a
/// start with a code of its own (§5.1), another of the owner's devices may
/// rotate it, and the "not synced" mark goes once LoFi holds the change.
class JoinCodeDialog extends StatefulWidget {
  const JoinCodeDialog({super.key, required this.services, required this.operationUuid});

  final HaLoServices services;
  final String operationUuid;

  @override
  State<JoinCodeDialog> createState() => _JoinCodeDialogState();
}

class _JoinCodeDialogState extends State<JoinCodeDialog> {
  @override
  void initState() {
    super.initState();
    joinCodeDialogOpenFor = widget.operationUuid;
  }

  @override
  void dispose() {
    if (joinCodeDialogOpenFor == widget.operationUuid) joinCodeDialogOpenFor = null;
    super.dispose();
  }

  /// Opened once: a drift query stream made in `build` is cancelled and
  /// opened again on every rebuild of the route.
  late final Stream<List<SharedOperationRow>> _rows = widget.services.sharedOperations.watchShared();
  late final Stream<List<Map<String, dynamic>>> _members = widget.services.sharedOperations.watchMembers(widget.operationUuid);
  late final Stream<Operation?> _operation = widget.services.operations.watchOperation(widget.operationUuid);

  Future<void> _copy(String code) async {
    await Clipboard.setData(ClipboardData(text: code));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(haloSnackBar(context.t.activitiesView.copiedJoinCode));
  }

  /// A decision the rules refused leaves the row as it was: the picker
  /// snaps back, or the request stays, and this says why.
  void _tellRefused(Map<String, String> refused) {
    if (refused.isEmpty || !mounted) return;
    final t = context.t.activitiesView;
    widget.services.statusBar.showNotice(
      key: 'sharing:refused',
      icon: 'alert-circle',
      title: t.sharingRefusedTitle,
      text: t.sharingRefusedText,
      persist: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.activitiesView;
    return StreamBuilder<List<SharedOperationRow>>(
      stream: _rows,
      builder: (context, snapshot) {
        final row = snapshot.data?.where((r) => r.uuid == widget.operationUuid).firstOrNull;
        final code = row?.code;
        // Text that is not a row takes the rows' inset, as CategoryBand's
        // title does, so the bands, the code and the rows line up.
        final inset = (ListTileTheme.of(context).contentPadding ?? EdgeInsets.zero).resolve(Directionality.of(context));
        Widget padded(Widget child) => Padding(
          padding: EdgeInsets.only(left: inset.left, right: inset.right),
          child: child,
        );
        final decides = row != null && row.state == 'shared' && (row.role == 'owner' || isActiveManager(row));
        final membersHeading = [
          CategoryBand(t.sharingMembers),
          if (row?.role == 'owner' && row?.state == 'shared')
            StreamBuilder<Operation?>(
              stream: _operation,
              builder: (context, operation) {
                final on = asQsonMap(operation.data?.data['sharing'])?['autoAdmit'] == 'watch';
                return SwitchListTile(
                  title: Text(t.sharingAutoAdmit),
                  subtitle: Text(on ? t.sharingAutoAdmitOn : t.sharingAutoAdmitOff),
                  value: on,
                  onChanged: operation.data == null
                      ? null
                      : (on) => unawaited(
                          widget.services
                              .setAutoAdmit(widget.operationUuid, on: on)
                              .then((_) {}, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:auto-admit')),
                        ),
                );
              },
            ),
        ];
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CategoryBand(t.joinCode),
            if (code != null)
              padded(
                Row(
                  children: [
                    // The gap between the halves is a space at half the
                    // size: a full monospaced space reads as two codes.
                    InkWell(
                      onTap: () => unawaited(_copy(code)),
                      child: Text.rich(
                        TextSpan(
                          children: code.length == 6
                              ? [
                                  TextSpan(text: code.substring(0, 3)),
                                  const TextSpan(text: ' ', style: TextStyle(fontSize: 16.5)),
                                  TextSpan(text: code.substring(3)),
                                ]
                              : [TextSpan(text: code)],
                        ),
                        style: haloMonoStyle(context, fontSize: 33.5),
                      ),
                    ),
                    IconButton(
                      icon: Icon(MdiIcons.contentCopy, semanticLabel: t.copyJoinCode),
                      onPressed: () => unawaited(_copy(code)),
                    ),
                    if (row != null) _NotSyncedMark(since: _pendingSince(row), label: t.joinCodeNotSynced),
                    const Spacer(),
                    if (row?.role == 'owner' && row?.state == 'shared')
                      IconButton(
                        icon: Icon(MdiIcons.refresh, semanticLabel: t.newJoinCode),
                        onPressed: () => unawaited(
                          widget.services
                              .rotateJoinCode(widget.operationUuid)
                              .then((_) {}, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:rotate')),
                        ),
                      ),
                  ],
                ),
              )
            else if (row != null)
              padded(Text(t.joinCodeWaiting)),
            padded(Text(t.joinCodeHint)),
            const SizedBox(height: Space.md),
            if (decides)
              StreamBuilder<List<Map<String, dynamic>>>(
                stream: _members,
                builder: (context, members) => _MemberLists(
                  rows: members.data ?? const [],
                  owner: row.role == 'owner',
                  membersHeading: membersHeading,
                  decide: (deviceTag, fields) => unawaited(
                    widget.services
                        .decideMember(widget.operationUuid, deviceTag, fields)
                        .then(_tellRefused, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:decide')),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// When the code change still waiting for LoFi was made, on the real clock;
/// null when there is none. An auto-admit switch alone leaves the code LoFi
/// hands out as it was.
int? _pendingSince(SharedOperationRow row) {
  final pending = pendingSharingOf(row);
  return pending == null || pending.call == 'autoAdmit' ? null : pending.at;
}

/// An offline mark beside the code once a change has waited [overdue] for
/// LoFi. LoFi takes one within a second or two when it can be reached, so a
/// mark from the first moment would flash on every New Code; past this, the
/// code shown is likely not the one LoFi hands out, and a JOIN through LoFi
/// elsewhere fails.
class _NotSyncedMark extends StatefulWidget {
  const _NotSyncedMark({required this.since, required this.label});

  static const overdue = Duration(seconds: 5);

  final int? since;
  final String label;

  @override
  State<_NotSyncedMark> createState() => _NotSyncedMarkState();
}

class _NotSyncedMarkState extends State<_NotSyncedMark> {
  Timer? _timer;
  var _shown = false;

  @override
  void initState() {
    super.initState();
    _watch();
  }

  @override
  void didUpdateWidget(_NotSyncedMark old) {
    super.didUpdateWidget(old);
    if (old.since != widget.since) _watch();
  }

  // The timer's firing is what shows the mark, not a second clock read: a
  // timer fires late but never early (docs/design/time.md §7).
  void _watch() {
    _timer?.cancel();
    final since = widget.since;
    final left = since == null ? null : _NotSyncedMark.overdue - Duration(milliseconds: realNowMillis() - since);
    _shown = left != null && left <= Duration.zero;
    _timer = left != null && left > Duration.zero ? Timer(left, () => setState(() => _shown = true)) : null;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _shown
      ? Padding(
          padding: const EdgeInsets.symmetric(horizontal: Space.sm),
          child: Icon(MdiIcons.cloudOffOutline, semanticLabel: widget.label, color: Theme.of(context).colorScheme.onSurfaceVariant),
        )
      : const SizedBox.shrink();
}

/// The requests, members and (for the owner) removed devices, each with the
/// controls this device may use on it: the owner every level, a manager the
/// levels below `manage` on rows below it (§2).
class _MemberLists extends StatelessWidget {
  const _MemberLists({required this.rows, required this.owner, required this.membersHeading, required this.decide});

  final List<Map<String, dynamic>> rows;
  final bool owner;

  /// The Members band and what sits under it before the rows, below the
  /// Requests band: requests come first, as what waits on the operator.
  final List<Widget> membersHeading;
  final void Function(String deviceTag, Map<String, Object?> fields) decide;

  static const _levels = ['watch', 'log', 'edit', 'manage'];

  @override
  Widget build(BuildContext context) {
    final t = context.t.activitiesView;
    final grantable = owner ? _levels : _levels.take(3).toList();
    String levelName(String level) => switch (level) {
      'watch' => t.sharingViewer,
      'log' => t.sharingLogger,
      'edit' => t.sharingEditor,
      _ => t.sharingManager,
    };
    final requests = [
      for (final r in rows)
        if (r['status'] == 'pending' && r['removed'] != true) r,
    ];
    final members = [
      for (final r in rows)
        if (memberGrants(r)) r,
    ];
    final removed = [
      for (final r in rows)
        if (r['removed'] == true) r,
    ];

    final inset = (ListTileTheme.of(context).contentPadding ?? EdgeInsets.zero).resolve(Directionality.of(context));

    // A request's controls go on a line of their own under the label: five
    // buttons do not fit beside a callsign in a phone's dialog, and a
    // ListTile's trailing slot is too short to wrap into, so the ones past
    // its edge would paint over the next row and take no tap. A member's
    // two fit [beside] it, at the end of the row.
    Widget row(Map<String, dynamic> member, List<Widget> controls, {bool beside = false}) {
      final call = member['call'] as String?;
      final name = member['deviceName'] as String?;
      final note = member['note'] as String?;
      final deviceTag = '${member['deviceTag']}';
      // The tag's first 8 characters tell apart two devices under one call
      // and one name, as two browsers of the same operator's are.
      final id = deviceTag.substring(0, deviceTag.length < 8 ? deviceTag.length : 8);
      final device = name == null ? t.sharingDevice(id: id) : t.sharingDeviceNamed(id: id, name: name);
      final label = [
        Text(call ?? name ?? device, style: Theme.of(context).textTheme.titleSmall),
        Text([device, ?note].join(' · '), style: Theme.of(context).textTheme.bodySmall),
      ];
      // Indented under the band's title, so the devices read as its list.
      return Padding(
        padding: EdgeInsets.fromLTRB(inset.left + Space.xl, Space.xs, inset.right, Space.xs),
        child: beside
            ? Row(
                children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: label),
                  ),
                  ...controls,
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...label,
                  if (controls.isNotEmpty) Wrap(spacing: Space.xs, crossAxisAlignment: WrapCrossAlignment.center, children: controls),
                ],
              ),
      );
    }

    String tag(Map<String, dynamic> member) => '${member['deviceTag']}';
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (requests.isNotEmpty) ...[
          CategoryBand(t.sharingRequests),
          for (final request in requests)
            row(request, [
              for (final level in grantable)
                TextButton(onPressed: () => decide(tag(request), {'status': 'active', 'level': level}), child: Text(levelName(level))),
              TextButton(onPressed: () => decide(tag(request), {'status': 'declined'}), child: Text(t.sharingDecline)),
            ]),
        ],
        ...membersHeading,
        for (final member in members)
          row(member, [
            // A manager's row is the owner's to change.
            if (owner || member['level'] != 'manage') ...[
              DropdownButton<String>(
                value: member['level'] as String?,
                items: [for (final level in grantable) DropdownMenuItem(value: level, child: Text(levelName(level)))],
                onChanged: (level) {
                  if (level != null && level != member['level']) decide(tag(member), {'level': level});
                },
              ),
              IconButton(
                icon: Icon(MdiIcons.trashCanOutline, semanticLabel: t.sharingRemove),
                onPressed: () => decide(tag(member), {'removed': true}),
              ),
            ] else
              Text(levelName('manage')),
          ], beside: true),
        if (owner && removed.isNotEmpty) ...[
          SectionHeader(t.sharingRemoved),
          for (final gone in removed)
            row(gone, [
              PopupMenuButton<String>(
                onSelected: (level) => decide(tag(gone), {'removed': false, 'status': 'active', 'level': level}),
                itemBuilder: (_) => [for (final level in _levels) PopupMenuItem(value: level, child: Text(levelName(level)))],
                child: Padding(padding: const EdgeInsets.all(Space.sm), child: Text(t.sharingLetBackIn)),
              ),
            ], beside: true),
        ],
      ],
    );
  }
}
