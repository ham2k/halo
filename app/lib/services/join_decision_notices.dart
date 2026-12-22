// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A join request decided after the joining device asked
// (docs/design/shared-operations.md §5.3, §7.3): the decision reaches it in
// the room or from LoFi, often long after the JOIN answered "asked", and
// without this the only sign is a row changing in the operation list.

import 'dart:async';

import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';

import '../config/experiments.dart' show kSharedOperationsExperiment;
import '../config/navigation.dart';
import '../views/home_navigation_rail.dart' show slideInFromRight;
import '../views/operation_view.dart';
import 'error_reporting_service.dart';
import 'halo_services.dart';
import 'shared_operations_service.dart';
import 'status_bar_service.dart';

/// Raises a status-bar notice when a request this device made is decided:
/// let in, once the log has arrived, with Open; or declined. Only a request
/// seen waiting while the app runs is told, so a decision already known at
/// launch rings nothing, and neither does a join let in at once, which the
/// JOIN answered itself. A notice the membership has moved on from, by a
/// removal or a new request, is taken down.
void listenForJoinDecisions(HaLoServices services) {
  final waiting = <String>{};
  // A device is let in before its log reaches it, from the room or by
  // operation sync: the notice waits for the log, so Open has one to open.
  final awaitingLog = <String, StreamSubscription<Operation?>>{};
  services.sharedOperations.watchShared().listen((rows) {
    final enabled = services.settings.experimentEnabled(kSharedOperationsExperiment);
    final decisions = {
      for (final row in rows)
        if (row.role == 'member' && !row.removed && row.status != null) row.uuid: row.status!,
    };
    for (final uuid in [...awaitingLog.keys]) {
      if (decisions[uuid] != 'active') unawaited(awaitingLog.remove(uuid)!.cancel());
    }
    for (final notice in services.statusBar.activeNotices) {
      final told = _told(notice.key);
      if (told != null && decisions[told.operation] != told.status) services.statusBar.dismissNotice(notice.key);
    }
    for (final row in rows) {
      final uuid = row.uuid;
      final status = decisions[uuid];
      if (!enabled || !waiting.contains(uuid) || status == 'pending') continue;
      if (status == 'active') {
        late final StreamSubscription<Operation?> arrival;
        arrival = services.operations.watchOperation(uuid).where((record) => record != null && !record.deleted).take(1).listen((record) {
          if (identical(awaitingLog[uuid], arrival)) awaitingLog.remove(uuid);
          _tellJoined(services, uuid, record: record!, level: row.level, owner: row.ownerCall);
        }, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:decisions'));
        unawaited(awaitingLog[uuid]?.cancel());
        awaitingLog[uuid] = arrival;
      } else if (status == 'declined') {
        _tellDeclined(services, uuid, owner: row.ownerCall);
      }
    }
    waiting
      ..clear()
      ..addAll([
        for (final entry in decisions.entries)
          if (entry.value == 'pending') entry.key,
      ]);
  }, onError: (Object e, StackTrace st) => ErrorReportingService.report(e, st, context: 'sharing:decisions'));
}

// One key per decision, so a notice can be checked against the membership
// it tells of, a declined one after a restart too.
const _joinedPrefix = 'sharing:joined:';
const _declinedPrefix = 'sharing:declined:';

({String operation, String status})? _told(String key) {
  if (key.startsWith(_joinedPrefix)) return (operation: key.substring(_joinedPrefix.length), status: 'active');
  if (key.startsWith(_declinedPrefix)) return (operation: key.substring(_declinedPrefix.length), status: 'declined');
  return null;
}

void _tellJoined(HaLoServices services, String operation, {required Operation record, required String? level, required String? owner}) {
  final strings = t.sharedOperations;
  // Named as the operation list names it, the station call first, in a code
  // span: the notice is markdown, and a title is the operator's own text.
  // A backtick in it would end the span.
  final station = record.stationCall;
  final title = shareTitleOf(record);
  final name = [if (station.isNotEmpty) station, if (title != null && title != station) title].join(' ').replaceAll('`', "'");
  final accepted = strings.joinedAs;
  final text = name.isEmpty
      ? (owner != null ? strings.joinedFor(owner: owner) : strings.joined)
      : switch (level) {
          'log' => accepted.log(title: name),
          'edit' => accepted.edit(title: name),
          'manage' => accepted.manage(title: name),
          _ => accepted.watch(title: name),
        };
  final key = '$_joinedPrefix$operation';
  services.statusBar.dismissNotice(joinOutcomeNoticeKey);
  services.statusBar.showNotice(
    key: key,
    icon: 'account-group',
    // Its Open is the point of it, and no action survives a restart; the
    // operation list shows the operation by then.
    persist: false,
    text: text,
    actions: [
      StatusBarAction(
        label: strings.requestOpen,
        primary: true,
        onTap: () {
          services.statusBar.dismissNotice(key);
          unawaited(navigatorKey.currentState?.push(slideInFromRight<void>((_) => OperationView(services: services, operationUuid: operation))));
        },
      ),
    ],
  );
}

/// Kept over a restart: it has no action to lose, and nothing else on this
/// device says the request was declined.
void _tellDeclined(HaLoServices services, String operation, {required String? owner}) {
  final strings = t.sharedOperations;
  services.statusBar.dismissNotice(joinOutcomeNoticeKey);
  services.statusBar.showNotice(
    key: '$_declinedPrefix$operation',
    icon: 'account-group',
    text: owner != null ? strings.declinedFor(owner: owner) : strings.declined,
  );
}
