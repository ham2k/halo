// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A join request reaching the owner's devices and every active manager's
// while the sharing dialog is closed (docs/design/shared-operations.md §7.2).
// A request arrives while the operator is logging, from the room or from
// LoFi; without this it waits unseen in a dialog nobody has a reason to open.

import 'dart:async';

import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';

import '../config/experiments.dart' show kSharedOperationsExperiment;
import '../config/navigation.dart';
import '../views/operation/join_code_dialog.dart';
import 'error_reporting_service.dart';
import 'halo_services.dart';
import 'shared_operations_service.dart';
import 'status_bar_service.dart';

/// Raises a status-bar notice for each new request in an operation this
/// device decides on, naming the callsign and the operation; tapping it
/// opens the sharing dialog. Each request is told once, and none of those
/// already waiting when the app starts: those show in the dialog. An
/// operation's notice goes once none of its requests waits any longer,
/// decided here or on another device.
void listenForJoinRequests(HaLoServices services) {
  final told = <String>{};
  var started = false;
  services.sharedOperations.watchAllMembers().listen((members) async {
    bool waits(Map<String, dynamic> row) => row['status'] == 'pending' && row['removed'] != true;
    final waiting = {
      for (final (:operation, :row) in members)
        if (waits(row)) operation,
    };
    for (final notice in services.statusBar.activeNotices) {
      final operation = notice.key.startsWith(_keyPrefix) ? notice.key.substring(_keyPrefix.length) : null;
      if (operation != null && !waiting.contains(operation)) services.statusBar.dismissNotice(notice.key);
    }
    final fresh = [
      for (final (:operation, :row) in members)
        if (waits(row) && told.add('$operation/${row['deviceTag']}/${row['requestedAt']}')) (operation: operation, row: row),
    ];
    if (!started) {
      started = true;
      return;
    }
    if (!services.settings.experimentEnabled(kSharedOperationsExperiment)) return;
    for (final (:operation, :row) in fresh) {
      if (joinCodeDialogOpenFor == operation) continue;
      final held = await services.sharedOperations.get(operation);
      if (held == null || held.state != 'shared' || (held.role != 'owner' && !isActiveManager(held))) continue;
      final record = await services.operations.get(operation);
      _tell(
        services,
        operation,
        call: asQsonString(row['call']) ?? asQsonString(row['deviceName']) ?? '?',
        title: record == null ? null : shareTitleOf(record),
      );
    }
  }, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:requests'));
}

const _keyPrefix = 'sharing:request:';

void _tell(HaLoServices services, String operation, {required String call, required String? title}) {
  final strings = t.sharedOperations;
  final key = '$_keyPrefix$operation';
  services.statusBar.showNotice(
    key: key,
    icon: 'account-plus',
    // Its Open is the point of it, and no action survives a restart; the
    // dialog shows what still waits.
    persist: false,
    text: title == null ? strings.request(call: call) : strings.requestTo(call: call, title: title),
    actions: [
      StatusBarAction(
        label: strings.requestOpen,
        primary: true,
        onTap: () {
          services.statusBar.dismissNotice(key);
          final context = navigatorKey.currentContext;
          if (context != null) unawaited(showJoinCodeDialog(context, services, operation));
        },
      ),
    ],
  );
}
