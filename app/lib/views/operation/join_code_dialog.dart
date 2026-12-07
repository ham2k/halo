// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A shared operation's join code, on the owner's device
// (docs/design/shared-operations.md §7.1). The Sharing panel (§7.2) takes
// its place, with the requests and members beside the code.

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
