// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A shared operation's join code and its members, on the owner's devices
// and an active manager's (docs/design/shared-operations.md §7.1, §7.2):
// the requests to decide, the members with their levels, and, for the owner,
// the devices removed. The Sharing panel takes its place.

import 'dart:async';

import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/error_reporting_service.dart';
import '../../services/halo_services.dart';
import '../../services/shared_operations_service.dart';

Future<void> showJoinCodeDialog(BuildContext context, HaLoServices services, String operationUuid) => showHaloDialog<void>(
  context: context,
  builder: (_) => JoinCodeDialog(services: services, operationUuid: operationUuid),
);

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
  /// Opened once: a drift query stream made in `build` is cancelled and
  /// opened again on every rebuild of the route.
  late final Stream<List<SharedOperationRow>> _rows = widget.services.sharedOperations.watchShared();
  late final Stream<List<Map<String, dynamic>>> _members = widget.services.sharedOperations.watchMembers(widget.operationUuid);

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
    final theme = Theme.of(context);
    final quiet = theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    return StreamBuilder<List<SharedOperationRow>>(
      stream: _rows,
      builder: (context, snapshot) {
        final row = snapshot.data?.where((r) => r.uuid == widget.operationUuid).firstOrNull;
        final code = row?.code;
        return HaloDialog(
          title: Text(t.joinCode),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (code != null)
                SelectableText(code.length == 6 ? '${code.substring(0, 3)} ${code.substring(3)}' : code, style: haloMonoStyle(context, fontSize: 36))
              else if (row != null)
                Text(t.joinCodeWaiting),
              if (code != null && row?.pendingSharing != null) Text(t.joinCodeNotSynced, style: quiet),
              const SizedBox(height: Space.md),
              Text(t.joinCodeHint),
              if (row != null && row.state == 'shared' && (row.role == 'owner' || isActiveManager(row)))
                StreamBuilder<List<Map<String, dynamic>>>(
                  stream: _members,
                  builder: (context, members) => _MemberLists(
                    rows: members.data ?? const [],
                    owner: row.role == 'owner',
                    decide: (deviceTag, fields) => unawaited(
                      widget.services
                          .decideMember(widget.operationUuid, deviceTag, fields)
                          .then(_tellRefused, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:decide')),
                    ),
                  ),
                ),
            ],
          ),
          secondary: row?.role == 'owner' && row?.state == 'shared' && code != null
              ? TextButton(
                  onPressed: () => unawaited(
                    widget.services
                        .rotateJoinCode(widget.operationUuid)
                        .then((_) {}, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:rotate')),
                  ),
                  child: Text(t.newJoinCode),
                )
              : null,
          cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.done)),
        );
      },
    );
  }
}

/// The requests, members and (for the owner) removed devices, each with the
/// controls this device may use on it: the owner every level, a manager the
/// levels below `manage` on rows below it (§2).
class _MemberLists extends StatelessWidget {
  const _MemberLists({required this.rows, required this.owner, required this.decide});

  final List<Map<String, dynamic>> rows;
  final bool owner;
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

    // The controls on a line of their own under the label: five buttons do
    // not fit beside a callsign in a phone's dialog, and a ListTile's
    // trailing slot is too short to wrap into, so the ones past its edge
    // would paint over the next row and take no tap.
    Widget row(Map<String, dynamic> member, List<Widget> controls) {
      final call = member['call'] as String?;
      final name = member['deviceName'] as String?;
      final note = member['note'] as String?;
      final deviceTag = '${member['deviceTag']}';
      final details = [if (call != null) ?name, ?note];
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: Space.xs),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(call ?? name ?? deviceTag.substring(0, deviceTag.length < 8 ? deviceTag.length : 8), style: Theme.of(context).textTheme.titleSmall),
            if (details.isNotEmpty) Text(details.join(' · '), style: Theme.of(context).textTheme.bodySmall),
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
          SectionHeader(t.sharingRequests),
          for (final request in requests)
            row(request, [
              for (final level in grantable)
                TextButton(onPressed: () => decide(tag(request), {'status': 'active', 'level': level}), child: Text(levelName(level))),
              TextButton(onPressed: () => decide(tag(request), {'status': 'declined'}), child: Text(t.sharingDecline)),
            ]),
        ],
        if (members.isNotEmpty) ...[
          SectionHeader(t.sharingMembers),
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
                TextButton(onPressed: () => decide(tag(member), {'removed': true}), child: Text(t.sharingRemove)),
              ] else
                Text(levelName('manage')),
            ]),
        ],
        if (owner && removed.isNotEmpty) ...[
          SectionHeader(t.sharingRemoved),
          for (final gone in removed)
            row(gone, [
              PopupMenuButton<String>(
                onSelected: (level) => decide(tag(gone), {'removed': false, 'status': 'active', 'level': level}),
                itemBuilder: (_) => [for (final level in _levels) PopupMenuItem(value: level, child: Text(levelName(level)))],
                child: Padding(padding: const EdgeInsets.all(Space.sm), child: Text(t.sharingLetBackIn)),
              ),
            ]),
        ],
      ],
    );
  }
}
