// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A shared operation as a member's device sees it
// (docs/design/shared-operations.md §7.6): what it is, this device's part in
// it, who runs it, and the options a member has, among them leaving.

import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/halo_services.dart';
import '../../services/kiosk/kiosk_mode.dart';
import '../../services/shared_operations_service.dart';
import 'join_code_dialog.dart' show LeaveSharedOperationTile, SharingDeviceNameTile, sharingDeviceTile, sharingLevelName;

Future<void> showMemberSharingDialog(BuildContext context, HaLoServices services, String operationUuid) async {
  if (refusedInKiosk()) return;
  await showModalPane<void>(
    context,
    title: context.t.activitiesView.sharedOperation,
    closeLabel: context.t.common.close,
    // Edge to edge, as the Sharing pane is: the bands run to the pane's sides.
    scrollable: false,
    builder: (_) => SettingsList(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: Space.xl),
        child: MemberSharingDialog(services: services, operationUuid: operationUuid),
      ),
    ),
  );
}

class MemberSharingDialog extends StatefulWidget {
  const MemberSharingDialog({super.key, required this.services, required this.operationUuid});

  final HaLoServices services;
  final String operationUuid;

  @override
  State<MemberSharingDialog> createState() => _MemberSharingDialogState();
}

class _MemberSharingDialogState extends State<MemberSharingDialog> {
  /// Opened once: a drift query stream made in `build` is cancelled and
  /// opened again on every rebuild of the route.
  late final Stream<List<SharedOperationRow>> _rows = widget.services.sharedOperations.watchShared();
  late final Stream<List<Map<String, dynamic>>> _members = widget.services.sharedOperations.watchMembers(widget.operationUuid);
  late final Stream<Operation?> _operation = widget.services.operations.watchOperation(widget.operationUuid);

  @override
  Widget build(BuildContext context) {
    final t = context.t.activitiesView;
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    return StreamBuilder<List<SharedOperationRow>>(
      stream: _rows,
      builder: (context, rows) {
        final row = rows.data?.where((r) => r.uuid == widget.operationUuid).firstOrNull;
        final level = row?.level;
        final part = row == null
            ? null
            : row.status == 'pending'
            ? t.sharingWaiting
            : level == null
            ? null
            : t.sharingYourRole(role: sharingLevelName(context, level));
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CategoryBand(t.sharingOperationBand),
            StreamBuilder<Operation?>(
              stream: _operation,
              builder: (context, operation) {
                final record = operation.data;
                final station = record?.stationCall ?? '';
                final title = record == null ? null : shareTitleOf(record);
                final name = [if (station.isNotEmpty) station, if (title != null && title != station) title].join(' ');
                return ListTile(
                  title: Text(
                    name,
                    style: haloMonoStyle(context, fontSize: theme.textTheme.titleMedium?.fontSize, fontWeight: FontWeight.bold),
                  ),
                  subtitle: part == null
                      ? null
                      : InlineMarkdownText(
                          part,
                          style: const TextStyle(fontFamilyFallback: [emojiFontFamily]),
                          overflow: TextOverflow.visible,
                        ),
                );
              },
            ),
            CategoryBand(t.sharingOwner),
            ListTile(
              title: Text(
                row?.ownerCall ?? '',
                style: haloMonoStyle(context, fontSize: theme.textTheme.titleMedium?.fontSize, fontWeight: FontWeight.bold),
              ),
            ),
            CategoryBand(t.sharingManagers),
            StreamBuilder<List<Map<String, dynamic>>>(
              stream: _members,
              builder: (context, members) {
                final managers = [
                  for (final member in members.data ?? const <Map<String, dynamic>>[])
                    if (memberGrants(member) && member['level'] == 'manage') member,
                ];
                if (managers.isEmpty) return ListTile(title: Text(t.sharingNoManagers, style: muted));
                return Column(children: [for (final manager in managers) sharingDeviceTile(context, manager, const [])]);
              },
            ),
            CategoryBand(t.sharingOptions),
            SharingDeviceNameTile(services: widget.services),
            LeaveSharedOperationTile(services: widget.services, operationUuid: widget.operationUuid),
          ],
        );
      },
    );
  }
}
