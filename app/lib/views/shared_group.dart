// Home's Shared group (shared-operations.md §7.4): which operations it holds,
// what each says of its sharing, and the rows that have no operation behind
// them, a request still waiting and a share heard nearby.

import 'dart:async';

import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../services/command_actions.dart' show runCommandAction;
import '../services/error_reporting_service.dart';
import '../services/halo_services.dart';
import '../services/shared_operations_service.dart';
import 'operation/join_code_dialog.dart' show sharingLevelName;
import 'operation/share_menu_entry.dart' show sharedFromAccount;
import 'operation_dialogs.dart' show confirmSharingStep;

/// One row of the Shared group: an operation this device holds, a request
/// with no operation yet ([row] alone), or a share heard nearby ([nearby]).
typedef SharedGroupEntry = ({Operation? operation, SharedOperationRow? row, PeerShare? nearby});

/// Splits [operations] into the Shared group and the ordinary list. The group
/// takes the owner's operations while shared, and every operation this
/// device is a member of, whatever its status, until it is purged; then the
/// requests still waiting, and an active membership whose log has not
/// arrived; then [nearby] shares of operations this device neither holds nor
/// asked to join. An owner's operation whose sharing ended is ordinary again.
///
/// An operation with no row whose record says it is shared from
/// [accountTag], this device's account, is the owner's too: shared from
/// another of the owner's devices, it reaches this one by account sync well
/// before the sync pass that adopts it gives it a row, and a device signed
/// out of that account never gets one.
({List<SharedGroupEntry> group, List<Operation> rest}) splitSharedGroup(
  List<Operation> operations,
  List<SharedOperationRow> rows,
  List<PeerShare> nearby, {
  String? accountTag,
}) {
  final byUuid = {for (final row in rows) row.uuid: row};
  final group = <SharedGroupEntry>[];
  final rest = <Operation>[];
  final held = <String>{};
  for (final operation in operations) {
    held.add(operation.uuid);
    final row = byUuid[operation.uuid];
    final grouped = row != null ? row.role == 'member' || row.state == 'shared' : sharedFromAccount(operation, accountTag);
    if (grouped) {
      group.add((operation: operation, row: row, nearby: null));
    } else {
      rest.add(operation);
    }
  }
  for (final row in rows) {
    if (held.contains(row.uuid) || row.role != 'member' || row.removed || row.state != 'shared') continue;
    if (row.status == 'pending' || row.status == 'active') group.add((operation: null, row: row, nearby: null));
  }
  for (final share in nearby) {
    if (held.contains(share.operationUuid) || byUuid.containsKey(share.operationUuid)) continue;
    group.add((operation: null, row: null, nearby: share));
  }
  return (group: group, rest: rest);
}

/// What [entry] says of this device's part in the sharing, leading the
/// row's subtitle: the owner, a member's owner and level, a request
/// waiting, or a log on its way out (§6.7). The owner's call falls back to
/// the one the record carries, and is left out where neither names it.
String sharedStatusText(BuildContext context, SharedGroupEntry entry) {
  final t = context.t.home.shared;
  final row = entry.row;
  if (row == null || row.role == 'owner') return t.owner;
  if (row.status == 'pending') return t.waiting;
  if (row.removed || row.state != 'shared' || row.status != 'active') return t.handingOver;
  final level = sharingLevelName(context, row.level ?? 'watch');
  final call = row.ownerCall ?? asQsonString(asQsonMap(entry.operation?.data['sharing'])?['ownerCall']);
  return call == null || call.isEmpty ? level : t.member(call: call, level: level);
}

/// A Shared group row with no operation behind it: a request waiting, which
/// does not open and is withdrawn with a long-press, or a share heard nearby,
/// with **Join**.
class SharedGroupExtraRow extends StatefulWidget {
  const SharedGroupExtraRow({super.key, required this.services, required this.entry});

  final HaLoServices services;
  final SharedGroupEntry entry;

  @override
  State<SharedGroupExtraRow> createState() => _SharedGroupExtraRowState();
}

class _SharedGroupExtraRowState extends State<SharedGroupExtraRow> {
  /// A join on its way: a second tap would file a second request, and its
  /// answer would land after the first one's.
  bool _joining = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final t = context.t.home.shared;
    final share = widget.entry.nearby;
    final row = widget.entry.row;
    final call = share?.call ?? row?.ownerCall ?? '';
    final title = share?.title ?? '';
    final status = share != null ? t.nearby : sharedStatusText(context, widget.entry);
    return Material(
      color: theme.colorScheme.surface,
      child: InkWell(
        onLongPress: row != null && row.status == 'pending' ? () => unawaited(_cancel(row.uuid)) : null,
        child: Padding(
          padding: PaneSafeArea.symmetricOf(context, horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Icon(MdiIcons.accountGroup, size: 20, color: theme.colorScheme.primary),
              const SizedBox(width: Space.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: call,
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800, fontFamily: 'RobotoMono'),
                          ),
                          if (title.isNotEmpty)
                            TextSpan(
                              text: ' $title',
                              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                            ),
                        ],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: Space.xxs),
                    Text(
                      status,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              if (share != null) FilledButton.tonal(onPressed: _joining ? null : () => unawaited(_join(share.code)), child: Text(t.join)),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _join(String code) async {
    setState(() => _joining = true);
    try {
      await runCommandAction(widget.services, 'joinSharedOperation', {'code': code}, context);
    } finally {
      if (mounted) setState(() => _joining = false);
    }
  }

  Future<void> _cancel(String uuid) async {
    final t = context.t.home.shared;
    final services = widget.services;
    final confirmed = await confirmSharingStep(context, title: t.cancelRequestTitle, body: t.cancelRequestBody, action: t.cancelRequest);
    if (!confirmed) return;
    try {
      final refused = await services.leaveOperation(uuid);
      // Removed meanwhile: the request is over either way.
      if (refused.isEmpty || refused.containsValue('removed')) return;
      services.statusBar.showNotice(
        key: 'sharing:cancel-request:$uuid',
        icon: 'alert-circle',
        title: t.cancelRequestFailed,
        text: t.cancelRequestRefused,
        persist: false,
      );
    } catch (e, st) {
      ErrorReportingService.report(
        e,
        st,
        context: 'sharing:cancel-request',
        notice: ErrorNotice(services.statusBar, key: 'sharing:cancel-request:$uuid', title: t.cancelRequestFailed),
      );
    }
  }
}
