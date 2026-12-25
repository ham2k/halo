// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Small dialogs shared between HomeView (the list, long-press to
// delete) and OperationView's Operation settings panel (same actions, reached via a
// list tile instead) — kept in one place so both stay in sync rather than
// carrying two copies of the same confirm-delete/edit-details prompt.

import 'dart:async';

import 'package:flutter/foundation.dart' show listEquals;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:halo_i18n/halo_i18n.dart';
import '../services/halo_services.dart';
import '../services/error_reporting_service.dart';
import '../services/extensions/extension_info.dart';
import '../services/kiosk/kiosk_mode.dart';
import '../tools/operation_title.dart';

const _monthNames = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

/// A short month-and-day label, e.g. `Jan 3`.
String formatShortDate(DateTime date) => '${_monthNames[date.month - 1]} ${date.day}';

/// The span an operation covers: `Jan 3` for a single day, `Jan 3 – 5` within
/// one month, `Jan 3 – Feb 1` across months, and empty when it has no logged
/// times at all (a brand-new operation) — the caller drops the line entirely
/// rather than printing a dangling dash.
String formatOperationDateRange(DateTime? from, DateTime? to) {
  final start = from ?? to;
  final end = to ?? from;
  if (start == null || end == null) return '';
  if (start.year == end.year && start.month == end.month && start.day == end.day) {
    return formatShortDate(start);
  }
  if (start.year == end.year && start.month == end.month) {
    return '${formatShortDate(start)} – ${end.day}';
  }
  return '${formatShortDate(start)} – ${formatShortDate(end)}';
}

/// Confirms deleting [operation], naming it in the body rather than in the
/// title: the title says what's about to happen, the body says to what, so a
/// long operation name can't push the action itself out of view.
/// Soft-deletes on confirmation; returns whether the operation was deleted.
Future<bool> confirmDeleteOperation(BuildContext context, HaLoServices services, Operation operation) async {
  final confirmed = await showHaloDialog<bool>(
    context: context,
    builder: (context) {
      final theme = Theme.of(context);
      final dateRange = formatOperationDateRange(
        operation.startAtMillisMin == null ? null : DateTime.fromMillisecondsSinceEpoch(operation.startAtMillisMin!, isUtc: true),
        operation.startAtMax,
      );
      final details = [context.t.operation.tabs.qsos(count: formatNumber(operation.qsoCount)), if (dateRange.isNotEmpty) dateRange].join(' • ');

      return HaloDialog(
        title: Text(context.t.dialogs.deleteOperationTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // The same name the user just saw on the row or header they're
            // deleting from, not the raw (usually empty) title field.
            Text('${operation.stationCall} ${displayTitleFor(context, operation)}', style: theme.textTheme.titleMedium),
            const SizedBox(height: Space.xs),
            Text(details, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.outline)),
          ],
        ),
        cancel: TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(context.t.common.cancel)),
        actions: [FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(context.t.common.delete))],
      );
    },
  );
  if (confirmed == true) {
    // A Test Operation is purged (hard-deleted, QSOs included) rather than
    // soft-deleted — see `HaLoServices.purgeOperation`.
    if (operation.isTestOperation) {
      await services.purgeOperation(operation.uuid);
    } else {
      await services.operations.softDelete(operation.uuid);
    }
    services.track('operation_deleted');
  }
  return confirmed == true;
}

/// Confirms a sharing step that cannot be taken back, as ending a sharing
/// or leaving one (docs/design/shared-operations.md §7.2, §7.6): [title]
/// says what is about to happen, [body] what follows from it. Returns
/// whether the operator confirmed.
Future<bool> confirmSharingStep(BuildContext context, {required String title, required String body, required String action}) async {
  final confirmed = await showHaloDialog<bool>(
    context: context,
    builder: (context) => HaloDialog(
      title: Text(title),
      content: Text(body),
      cancel: TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(context.t.common.cancel)),
      actions: [FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(action))],
    ),
  );
  return confirmed == true;
}

/// Confirms the PURGETESTS command: lists every Test Operation this device
/// holds and asks once for all of them, rather than one dialog per
/// operation — the point of the command is bulk cleanup. Purging itself is
/// the caller's job (`runCommandAction` in `main.dart`); this only asks.
Future<bool> confirmPurgeTestOperations(BuildContext context, List<Operation> testOperations, {int looseQsoCount = 0}) async {
  final confirmed = await showHaloDialog<bool>(
    context: context,
    builder: (context) {
      final theme = Theme.of(context);
      return HaloDialog(
        title: Text(context.t.dialogs.purgeTestsTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.t.dialogs.purgeTestsBody),
            const SizedBox(height: Space.sm),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 240),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final operation in testOperations)
                      Text(
                        '${operation.stationCall} — ${displayTitleFor(context, operation)} '
                        '(${context.t.operation.tabs.qsos(count: formatNumber(operation.qsoCount))})',
                        style: theme.textTheme.bodyMedium,
                      ),
                  ],
                ),
              ),
            ),
            // Named separately rather than folded into the list above: these
            // belong to no operation, so there is no row they could sit under,
            // and the operator is agreeing to delete them too.
            if (looseQsoCount > 0) ...[const SizedBox(height: Space.sm), Text(context.t.dialogs.purgeTestsLooseQsos(count: looseQsoCount))],
          ],
        ),
        cancel: TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(context.t.common.cancel)),
        actions: [FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(context.t.dialogs.purgeTestsAction))],
      );
    },
  );
  return confirmed == true;
}

/// SYNCALL's gate. Distinct from the Sync panel's "Replace" dialog in what
/// it emphasizes: the backfill can only return what the server holds, so
/// the unsynced count — rows the server never received, which will NOT come
/// back — is called out explicitly in error color rather than folded into
/// the total.
Future<bool> confirmFullResyncDialog(BuildContext context, {required int qsoCount, required int unsyncedCount}) async {
  final confirmed = await showHaloDialog<bool>(
    context: context,
    builder: (context) {
      final theme = Theme.of(context);
      return HaloDialog(
        title: Text(context.t.dialogs.syncAllTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.t.dialogs.syncAllBody(
                qsos: context.t.settings.syncPanel.countQsos(count: qsoCount, n: formatNumber(qsoCount)),
              ),
            ),
            if (unsyncedCount > 0) ...[
              const SizedBox(height: Space.sm),
              Text(
                context.t.dialogs.syncAllUnsynced(count: unsyncedCount, n: formatNumber(unsyncedCount)),
                style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.error),
              ),
            ],
          ],
        ),
        cancel: TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(context.t.common.cancel)),
        actions: [FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(context.t.dialogs.syncAllAction))],
      );
    },
  );
  return confirmed == true;
}

/// Confirms hard-deleting Test Operations that were purged on ANOTHER
/// device (`OperationsRepository.watchReceivedPurgesPending`) — distinct
/// from [confirmPurgeTestOperations], which is for ones purged right here.
/// Receiving a `purged` flag via sync only ever tombstones the operation
/// (`mergeFromSync`); it never removes rows on its own, precisely so an
/// operator gets a chance to say no — e.g. if `isTestOperation`'s /T
/// heuristic misclassified a real operation on the OTHER device, this is
/// the one remaining chance to notice before it's gone here too.
Future<bool> confirmReceivedTestOperationPurgesDialog(BuildContext context, List<Operation> pendingOperations) async {
  final confirmed = await showHaloDialog<bool>(
    context: context,
    builder: (context) {
      final theme = Theme.of(context);
      return HaloDialog(
        title: Text(context.t.dialogs.receivedPurgesTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.t.dialogs.receivedPurgesBody),
            const SizedBox(height: Space.sm),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 240),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final operation in pendingOperations)
                      Text(
                        '${operation.stationCall} — ${displayTitleFor(context, operation)} '
                        '(${context.t.operation.tabs.qsos(count: formatNumber(operation.qsoCount))})',
                        style: theme.textTheme.bodyMedium,
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
        cancel: TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(context.t.common.cancel)),
        actions: [FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(context.t.dialogs.receivedPurgesAction))],
      );
    },
  );
  return confirmed == true;
}

/// What one pass through the Operation Details dialog decided.
class _DetailsResult {
  final String stationCall;
  final String operatorCall;
  final String userTitle;
  final String notes;
  final String multiIdentifier;
  final String ownerCall;
  final bool assistance;
  final bool selfSpotting;

  /// Contacts the operator asked to restamp with the new operator call.
  /// Empty unless they asked; carried out of the dialog rather than
  /// re-queried, so the write targets exactly the records the count on the
  /// checkbox was computed from.
  ///
  /// There is no station-call equivalent: the station call is what a SEGMENT
  /// states, so its contacts follow it with nothing to ask
  /// (`QsosRepository.restampSegmentStationCall`, run from `onLocalSave`).
  /// An operator hands the key over mid-segment, which is why that one is
  /// still a judgment call.
  final List<Qso> restampOperator;

  const _DetailsResult({
    required this.stationCall,
    required this.operatorCall,
    required this.userTitle,
    required this.notes,
    required this.multiIdentifier,
    required this.ownerCall,
    required this.assistance,
    required this.selfSpotting,
    this.restampOperator = const [],
  });
}

/// [qso] with [fields] merged into its `our` block. Values are never empty:
/// a restamp is only ever offered for a callsign that was typed, so there is
/// no "clear this field on every contact" to express here (see
/// `adviceForCallChange`, which stays quiet for an empty field — that is also
/// every intermediate state of typing one).
Qso _qsoWithOur(Qso qso, Map<String, String> fields) {
  final our = {...(asQsonMap(qso.data['our']) ?? const <String, dynamic>{}), ...fields};
  return Qso(uuid: qso.uuid, operationUuid: qso.operationUuid, data: {...qso.data, 'our': our});
}

/// The writes that carry an edit of the station calls onto the contacts that
/// list their own (`respreadStationCallsUpdates`), with the rows they were
/// computed from as their bases: this dialog corrects the log's calls, and a
/// contact naming a call the edit fixed would otherwise go on filing under
/// the typo.
Future<({List<Qso> updates, Map<String, Qso> bases})> _stationCallRespread(QsosRepository qsos, Operation operation, List<String> newCalls) async {
  final oldCalls = operation.stationCalls;
  final removed = {
    for (final call in oldCalls)
      if (call.isNotEmpty && !newCalls.contains(call)) call,
  };
  final added = [
    for (final call in newCalls)
      if (call.isNotEmpty && !oldCalls.contains(call)) call,
  ];
  if (removed.isEmpty && added.isEmpty) return (updates: const <Qso>[], bases: const <String, Qso>{});
  final log = await qsos.forOperation(operation.uuid);
  final updates = respreadStationCallsUpdates(log, removed: removed, added: added, fromMillis: latestSegmentStart(log));
  final touched = {for (final qso in updates) qso.uuid};
  return (
    updates: updates,
    bases: {
      for (final qso in log)
        if (touched.contains(qso.uuid)) qso.uuid: qso,
    },
  );
}

/// The names of the rules [operation]'s refs impose against [key], one per
/// activity or contest: the short name of the extension that claims each
/// forbidding ref, as the activities header names it, or the bare ref type
/// when no extension claims it.
List<String> _rulesForbidding(HaLoServices services, Operation operation, String key) => {
  for (final ref in operation.refsForbidding(key))
    if (asQsonString(ref['type']) case final type?)
      extensionsDeclaringRefs(services.extensions.availableExtensions, [(type: type, code: asQsonString(ref['ref']))]).firstOrNull?.effectiveShortName ??
          type.toUpperCase(),
}.toList();

/// Warns, before Lookup All QSOs, that [operation] has assistance off — the
/// operator's switch or the named rules — and that this pass will use online
/// services anyway. True to go ahead.
Future<bool> confirmLookupDespiteAssistance(BuildContext context, HaLoServices services, Operation operation) async {
  final rules = _rulesForbidding(services, operation, Operation.assistanceKey);
  final confirmed = await showHaloDialog<bool>(
    context: context,
    builder: (context) {
      final t = context.t.dialogs.lookupDespiteAssistance;
      return HaloDialog(
        title: Text(t.title),
        content: Text(rules.isEmpty ? t.body : t.bodyRules(rules: rules.join(', '))),
        cancel: TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(context.t.common.cancel)),
        actions: [FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(t.action))],
      );
    },
  );
  return confirmed == true;
}

/// Edits station callsign/title on an existing operation. Returns the
/// updated Operation, or null if cancelled — or if a restamp the operator
/// asked for could not be written, since nothing else is applied in that case.
///
/// Takes the whole [services] handle rather than the two repositories it
/// writes through: the dialog reads the operator's own callsign and their
/// settings, and a restamp that fails or comes up short has to reach the
/// status bar, which is the only place the operator would ever learn that the
/// callsign changed and the log did not.
Future<Operation?> editOperationDetails(BuildContext context, HaLoServices services, Operation operation, {bool save = true}) async {
  if (refusedInKiosk()) return null;
  final operations = services.operations;
  final qsos = services.qsos;
  final settings = services.settings;
  final multiIdentifier = multiIdentifierFor(operation);
  final operatorCall = operatorCallFor(operation);
  // Read before the dialog: the notices below are posted after it closes, and
  // the status bar outlives the context they would otherwise come from.
  final t = context.t.dialogs.callChange;
  final result = await showModalPane<_DetailsResult>(
    context,
    title: context.t.dialogs.operationDetails,
    closeLabel: context.t.common.close,
    // The footer stays pinned under a body that scrolls on its own.
    scrollable: false,
    // Its footer's Cancel is the way out (haloDialogFooterBand).
    closeButton: false,
    builder: (context) => _OperationDetailsDialog(
      stationCall: operation.stationCall,
      operatorCall: operatorCall,
      userTitle: operation.userTitle,
      notes: asQsonString(operation.data['notes']) ?? '',
      multiIdentifier: multiIdentifier,
      ownerCall: asQsonString(operation.data['ownerCall']) ?? '',
      // The operator's own choices, not the effective values: a switch a ref
      // forces off still shows, and keeps, what the operator chose.
      assistance: operation.data[Operation.assistanceKey] != false,
      selfSpotting: operation.data[Operation.selfSpottingKey] != false,
      assistanceRules: _rulesForbidding(services, operation, Operation.assistanceKey),
      selfSpottingRules: _rulesForbidding(services, operation, Operation.selfSpottingKey),
      ownCall: settings.activeProfile.operatorCall.trim().toUpperCase(),
      suggestDefaultOperator: settings.suggestDefaultOperator,
      operatorWasSet: operation.data.containsKey(operatorCallKeyFor(multiIdentifier)) || operation.localData.containsKey(operatorCallKey),
      // Read once, when the dialog opens. A contact logged while it sits open
      // is not in the count and is not restamped — the alternative is a live
      // query behind a checkbox the operator already read a number off.
      loadContacts: () async => (await qsos.forOperation(operation.uuid)).where((qso) => qso.isRealContact).toList(),
    ),
  );
  if (result == null || result.stationCall.trim().isEmpty) return null;

  final newMultiIdentifier = normalizedMultiIdentifier(result.multiIdentifier);
  final newOperatorCall = result.operatorCall.trim().toUpperCase();
  final newStationCall = result.stationCall.trim().toUpperCase();
  // The position is the only device-local field here, so it alone rides the
  // guarded `updateLocalData` write below; the operator is the operation's
  // shared data, stored in the slot of the position being SAVED.
  final localPatch = <String, dynamic>{if (newMultiIdentifier != multiIdentifier) multiIdentifierKey: newMultiIdentifier};
  // The operator FOLLOWS the position: changing the seat number moves whoever
  // the field names into the new seat, because the person at this key is the
  // same person who was at it a moment ago — they have said which seat they
  // are now in, not who somebody else is. It overwrites an operator the new
  // seat already named, and that is the point: that name came from a device
  // that is not the one sitting here.
  //
  // A blank field carries nothing across. There is no operator to move, and
  // writing the empty string would erase the new seat's name on every device
  // on the strength of a field the operator never filled in.
  //
  // With the seat unchanged, the field is written whenever it was EDITED —
  // clearing included, which has to reach the slot or the legacy device-local
  // value keeps showing through — and when a named operator lands in a seat
  // that names nobody, which is what promotes that legacy value into the
  // operation's own data.
  final seatOperatorCall = (asQsonString(operation.data[operatorCallKeyFor(newMultiIdentifier)]) ?? '').trim();
  final writeOperator = newMultiIdentifier != multiIdentifier
      ? newOperatorCall.isNotEmpty
      : newOperatorCall != operatorCall || (newOperatorCall.isNotEmpty && seatOperatorCall.isEmpty);
  // Written to the seat, the operator is the record's again: this device's
  // own word, left from when it could not write the record, would outrank it.
  if (writeOperator && operation.localData[ownOperatorCallKey] != null) localPatch[ownOperatorCallKey] = null;
  final updated = Operation(
    uuid: operation.uuid,
    data: {
      // Only an edited list is written, and as parsed: as typed, "N0DEW, "
      // would store a trailing comma that segments and the exporter's
      // STATION_CALLSIGN repeat. One more is rewritten unedited:
      // several calls stored in `stationCall` alone, which app-polo reads as
      // one call named "K8ERS, W8BKS" until they are in its shape.
      ...listEquals(splitStationCalls(newStationCall), operation.stationCalls) &&
              splitStationCalls(asQsonString(operation.data['stationCall']) ?? '').length < 2
          ? operation.data
          : withStationCalls(operation.data, splitStationCalls(newStationCall)),
      'userTitle': result.userTitle.trim(),
      'notes': result.notes.trim(),
      if (writeOperator) operatorCallKeyFor(newMultiIdentifier): newOperatorCall,
      // Written only when changed, like the switches below; cleared, it stays
      // as `''` so the clearing reaches every device.
      if (result.ownerCall != (asQsonString(operation.data['ownerCall']) ?? '')) 'ownerCall': result.ownerCall,
      // Written only when changed, so an operation nobody decided for keeps
      // reading as absent rather than gaining a stored default.
      if (result.assistance != (operation.data[Operation.assistanceKey] != false)) Operation.assistanceKey: result.assistance,
      if (result.selfSpotting != (operation.data[Operation.selfSpottingKey] != false)) Operation.selfSpottingKey: result.selfSpotting,
    },
    qsoCount: operation.qsoCount,
    startAtMillisMin: operation.startAtMillisMin,
    startAtMillisMax: operation.startAtMillisMax,
    localData: localPatch.isEmpty ? operation.localData : {...operation.localData, ...localPatch},
  );
  final restamped = <String, Map<String, String>>{
    for (final qso in result.restampOperator) qso.uuid: {'operatorCall': newOperatorCall},
  };
  // BEFORE the operation is written, so a batch that throws leaves the whole
  // edit undone rather than a renamed operation over a log that still says
  // the old call — a half-applied rename the reopened dialog would describe
  // as though the operator had never asked. The operator restamp and the
  // station calls' go in ONE batch for the same reason: two would leave the
  // first written when the second fails.
  //
  // The `save: false` path stages the operation's shared data in the setup
  // sheet's draft, which always commits when the sheet closes; a discard path
  // added there would have to reach this write too.
  // Every operator target was read when the dialog opened; a sync pull or a
  // peer merge landing while it sat open must survive everywhere the restamp
  // didn't touch.
  final bases = {for (final qso in result.restampOperator) qso.uuid: qso};
  final updates = {for (final entry in restamped.entries) entry.key: _qsoWithOur(bases[entry.key]!, entry.value)};
  final int written;
  try {
    // Only the read and the write are guarded, as `adif_import_flow.dart`
    // guards its own: everything after is reporting, and reporting must never
    // be able to retract a committed fact.
    //
    // The operation's own write comes after the contacts', so one it would
    // refuse is refused here first: the contacts alone would carry the edit.
    final refusal = WritePolicy.forMemberOperation(await memberAccessFor(operations.db, operation.uuid));
    if (refusal != null) throw refusal;
    final respread = await _stationCallRespread(qsos, operation, splitStationCalls(newStationCall));
    for (final qso in respread.updates) {
      // The row as read just now is the fresher base for a contact both
      // halves change.
      bases[qso.uuid] = respread.bases[qso.uuid]!;
      updates[qso.uuid] = restamped[qso.uuid] == null ? qso : _qsoWithOur(qso, restamped[qso.uuid]!);
    }
    written = updates.isEmpty ? 0 : await qsos.writeBatch(operationUuid: operation.uuid, updates: updates.values.toList(), updateBases: bases);
  } catch (e, stack) {
    // Named, because the generic "Something went wrong" cannot say which
    // half landed — and here neither half has: the operation is written
    // below, and returning now leaves the whole edit undone.
    ErrorReportingService.report(
      e,
      stack,
      context: 'operationDetails:restamp',
      notice: ErrorNotice(
        services.statusBar,
        key: 'operationDetails:restampFailed',
        text: t.restampFailed(error: ErrorReportingService.messageOf(e)),
      ),
    );
    return null;
  }
  // The repository counts rows actually affected, so a contact deleted
  // while the dialog sat open shows up here. Agreeing to "40 contacts" and
  // having 39 change is exactly what the honest count exists to prevent.
  if (written != updates.length) {
    services.statusBar.showNotice(
      key: 'operationDetails:restampShortfall',
      text: t.restampShortfall(written: written, planned: updates.length),
    );
  }
  if (save) await operations.saveData(updated);
  // Written whatever `save` says: `save: false` stages the operation's SHARED
  // data in the sheet's draft until it closes, and the position is not that
  // — it is device-local, and the row already exists (the sheet only ever
  // opens on a created operation). Guarded on the change, because a
  // local_data write is a UI event: it rebuilds the Operation View.
  if (localPatch.isNotEmpty) {
    await operations.updateLocalData(operation.uuid, localPatch);
  }
  return updated;
}

/// Shared skeleton for a two-field edit dialog (operation details, QRZ
/// credentials): title, two TextFields with poloFieldDecoration, Cancel/Save
/// actions, Enter-to-save on the second field. Returns the two raw
/// (untrimmed) field values, or null if cancelled.
Future<(String, String)?> editTwoFieldDialog(
  BuildContext context, {
  required String title,
  required String field1Label,
  required String field1Initial,
  required String field2Label,
  required String field2Initial,
  TextCapitalization field1Capitalization = TextCapitalization.none,
  bool field2Obscure = false,
  bool callsigns = false,
}) {
  return showHaloDialog<(String, String)>(
    context: context,
    builder: (context) => _TwoFieldDialog(
      title: title,
      field1Label: field1Label,
      field1Initial: field1Initial,
      field2Label: field2Label,
      field2Initial: field2Initial,
      field1Capitalization: field1Capitalization,
      field2Obscure: field2Obscure,
      callsigns: callsigns,
    ),
  );
}

/// Single-field variant of `editTwoFieldDialog` (operator callsign, link-by-
/// email) — same disposal-safety shape (see `_TwoFieldDialogState`'s note).
/// Returns the raw (untrimmed) field value, or null if cancelled. [errorFor]
/// says what is wrong with what is typed, shown under the field, and holds
/// Save back while it says anything; null for a value it takes. [required]
/// holds Save back while the field is empty, or, with [callsign], holds no
/// callsign that parses; without it, a callsign that does not parse is only
/// warned about, since a parser that misses an unusual call must not keep an
/// operator from their own. [saveLabel] defaults to the translated "Save".
Future<String?> editOneFieldDialog(
  BuildContext context, {
  required String title,
  required String fieldLabel,
  required String fieldInitial,
  TextCapitalization fieldCapitalization = TextCapitalization.none,
  bool callsign = false,
  bool required = false,
  String? saveLabel,
  String? Function(String text)? errorFor,
}) {
  return showHaloDialog<String>(
    context: context,
    builder: (context) => _OneFieldDialog(
      title: title,
      fieldLabel: fieldLabel,
      fieldInitial: fieldInitial,
      fieldCapitalization: fieldCapitalization,
      callsign: callsign,
      required: required,
      saveLabel: saveLabel ?? context.t.common.save,
      errorFor: errorFor,
    ),
  );
}

class _OneFieldDialog extends StatefulWidget {
  final String title;
  final String fieldLabel;
  final String fieldInitial;
  final TextCapitalization fieldCapitalization;

  /// The field holds one callsign: shaped by [_CallsignField], and warned
  /// about when it doesn't parse. [fieldCapitalization] is then moot.
  final bool callsign;
  final bool required;
  final String saveLabel;
  final String? Function(String text)? errorFor;

  const _OneFieldDialog({
    required this.title,
    required this.fieldLabel,
    required this.fieldInitial,
    required this.fieldCapitalization,
    required this.callsign,
    required this.required,
    required this.saveLabel,
    this.errorFor,
  });

  @override
  State<_OneFieldDialog> createState() => _OneFieldDialogState();
}

class _OneFieldDialogState extends State<_OneFieldDialog> {
  late final _controller = TextEditingController(text: widget.fieldInitial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _canSave {
    if (widget.errorFor?.call(_controller.text) != null) return false;
    if (!widget.required) return true;
    final text = _controller.text.trim();
    return widget.callsign ? looksLikeCallsign(text) : text.isNotEmpty;
  }

  void _save() {
    if (_canSave) Navigator.of(context).pop(_controller.text);
  }

  @override
  Widget build(BuildContext context) {
    return HaloDialog(
      title: Text(widget.title),
      content: widget.callsign
          ? ListenableBuilder(
              listenable: _controller,
              builder: (context, _) {
                final call = _controller.text.trim();
                return _CallsignField(
                  controller: _controller,
                  autofocus: true,
                  decoration: poloFieldDecoration(
                    context,
                    widget.fieldLabel,
                    errorText: call.isEmpty || looksLikeCallsign(call) ? null : context.t.dialogs.callChange.invalidCallsign(call: call),
                  ),
                  onSubmitted: (_) => _save(),
                  // Kept in the field: a refused Enter otherwise drops focus,
                  // and what is typed next goes nowhere.
                  onEditingComplete: () {},
                );
              },
            )
          : ListenableBuilder(
              listenable: _controller,
              builder: (context, _) => TextField(
                selectAllOnFocus: false,
                controller: _controller,
                autofocus: true,
                textCapitalization: widget.fieldCapitalization,
                decoration: poloFieldDecoration(context, widget.fieldLabel, errorText: widget.errorFor?.call(_controller.text)),
                onSubmitted: (_) => _save(),
                onEditingComplete: () {},
              ),
            ),
      cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.cancel)),
      actions: [
        ListenableBuilder(
          listenable: _controller,
          builder: (context, _) => FilledButton(onPressed: _canSave ? _save : null, child: Text(widget.saveLabel)),
        ),
      ],
    );
  }
}

class _TwoFieldDialog extends StatefulWidget {
  final String title;
  final String field1Label;
  final String field1Initial;
  final String field2Label;
  final String field2Initial;
  final TextCapitalization field1Capitalization;
  final bool field2Obscure;

  /// Both fields hold one callsign each: shaped by [_CallsignField] and
  /// warned about when they don't parse, as [_OneFieldDialog]'s `callsign`.
  /// [field1Capitalization] and [field2Obscure] are then moot.
  final bool callsigns;

  const _TwoFieldDialog({
    required this.title,
    required this.field1Label,
    required this.field1Initial,
    required this.field2Label,
    required this.field2Initial,
    required this.field1Capitalization,
    required this.field2Obscure,
    this.callsigns = false,
  });

  @override
  State<_TwoFieldDialog> createState() => _TwoFieldDialogState();
}

// A dedicated State (rather than creating controllers in the showDialog
// builder/caller and disposing them once the awaited Future resolves) so
// dispose() fires when this element is actually removed from the tree,
// after the dialog's closing transition finishes — disposing right after
// the Future completes races that transition and throws "TextEditingController
// used after being disposed" while the dialog fades out.
class _TwoFieldDialogState extends State<_TwoFieldDialog> {
  late final _controller1 = TextEditingController(text: widget.field1Initial);
  late final _controller2 = TextEditingController(text: widget.field2Initial);

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    super.dispose();
  }

  void _save() => Navigator.of(context).pop((_controller1.text, _controller2.text));

  /// A callsign field that says so when what it holds does not parse —
  /// empty is fine, an operator call is optional.
  Widget _callsignField(TextEditingController controller, String label, {bool autofocus = false, ValueChanged<String>? onSubmitted}) => ListenableBuilder(
    listenable: controller,
    builder: (context, _) {
      final call = controller.text.trim();
      return _CallsignField(
        controller: controller,
        autofocus: autofocus,
        decoration: poloFieldDecoration(
          context,
          label,
          errorText: call.isEmpty || looksLikeCallsign(call) ? null : context.t.dialogs.callChange.invalidCallsign(call: call),
        ),
        onSubmitted: onSubmitted ?? (_) {},
      );
    },
  );

  @override
  Widget build(BuildContext context) {
    if (widget.callsigns) {
      return HaloDialog(
        title: Text(widget.title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _callsignField(_controller1, widget.field1Label, autofocus: true),
            const SizedBox(height: Space.md),
            _callsignField(_controller2, widget.field2Label, onSubmitted: (_) => _save()),
          ],
        ),
        cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.cancel)),
        actions: [FilledButton(onPressed: _save, child: Text(context.t.common.save))],
      );
    }
    return HaloDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            selectAllOnFocus: false,
            controller: _controller1,
            autofocus: true,
            textCapitalization: widget.field1Capitalization,
            decoration: poloFieldDecoration(context, widget.field1Label),
          ),
          const SizedBox(height: Space.md),
          if (widget.field2Obscure)
            SecretTextField(controller: _controller2, decoration: poloFieldDecoration(context, widget.field2Label), onSubmitted: (_) => _save())
          else
            TextField(
              selectAllOnFocus: false,
              controller: _controller2,
              decoration: poloFieldDecoration(context, widget.field2Label),
              onSubmitted: (_) => _save(),
            ),
        ],
      ),
      cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.cancel)),
      actions: [FilledButton(onPressed: _save, child: Text(context.t.common.save))],
    );
  }
}

class _OperationDetailsDialog extends StatefulWidget {
  final String stationCall;
  final String operatorCall;
  final String userTitle;
  final String notes;

  /// This device's number within a multi-station operation — several
  /// operators logging the same operation under one station call, each
  /// device self-spotting as `KI2D/OP1`, `KI2D/OP2` and so on (see
  /// `ExtensionService.sendSpot`). Empty means a plain single-station
  /// operation and no suffix at all.
  final String multiIdentifier;

  /// Whose station this is, when it belongs to none of the operators: a
  /// guest operating someone else's station. Exported as ADIF OWNER_CALLSIGN
  /// and Cabrillo's `@CALL`.
  final String ownerCall;

  /// The operator's own choices — see `Operation.assistance` and
  /// `Operation.selfSpotting`.
  final bool assistance;
  final bool selfSpotting;

  /// The rules that force each switch off, by name; empty when none do.
  final List<String> assistanceRules;
  final List<String> selfSpottingRules;

  /// The operator's own callsign, and whether they want it offered as the
  /// operator of an operation run under a different station call.
  final String ownCall;
  final bool suggestDefaultOperator;

  /// Whether this operation has ever named an operator — presence of the
  /// slot, not a non-empty value, exactly as `operatorCallFor` reads it. An
  /// operator who cleared the field meant it, and a suggestion that refills
  /// the next time the dialog opens undoes their edit on the following Save.
  final bool operatorWasSet;

  /// The operation's real contacts — what the dialog reads to say which calls
  /// are already in the log, and what it restamps when asked.
  final Future<List<Qso>> Function() loadContacts;

  const _OperationDetailsDialog({
    required this.stationCall,
    required this.operatorCall,
    required this.userTitle,
    required this.notes,
    required this.multiIdentifier,
    required this.ownerCall,
    required this.assistance,
    required this.selfSpotting,
    required this.assistanceRules,
    required this.selfSpottingRules,
    required this.ownCall,
    required this.suggestDefaultOperator,
    required this.operatorWasSet,
    required this.loadContacts,
  });

  @override
  State<_OperationDetailsDialog> createState() => _OperationDetailsDialogState();
}

class _OperationDetailsDialogState extends State<_OperationDetailsDialog> {
  late final _stationCallController = TextEditingController(text: widget.stationCall);
  late final _operatorCallController = TextEditingController(text: widget.operatorCall);
  late final _titleController = TextEditingController(text: widget.userTitle);
  late final _notesController = TextEditingController(text: widget.notes);
  late final _multiIdentifierController = TextEditingController(text: widget.multiIdentifier);
  late final _ownerCallController = TextEditingController(text: widget.ownerCall);
  late bool _assistance = widget.assistance;
  late bool _selfSpotting = widget.selfSpotting;

  /// Open from the start when anything in it differs from the default, so a
  /// setting that changes how the operation behaves is never out of sight.
  late bool _advancedOpen =
      widget.multiIdentifier.isNotEmpty ||
      widget.ownerCall.isNotEmpty ||
      !widget.assistance ||
      !widget.selfSpotting ||
      widget.assistanceRules.isNotEmpty ||
      widget.selfSpottingRules.isNotEmpty;

  /// Null until the contacts have been read. The dialog opens without them
  /// and grows the advice in when they arrive, rather than making the
  /// operator wait on a query to see the fields they came for.
  List<Qso>? _contacts;

  /// The read failed. Distinct from "not loaded yet", because the two look
  /// identical on screen and one of them is a lie: with no contacts read, the
  /// dialog cannot say what the log holds, and staying silent is exactly the
  /// trap this feature exists to close.
  bool _contactsFailed = false;

  bool _restampOperator = false;

  /// The operator field's value is the operator's own decision, and the
  /// suggestion must not touch it again. True from the start for an operation
  /// that has already named one (including naming nobody).
  late bool _operatorSettled = widget.operatorWasSet;

  @override
  void initState() {
    super.initState();
    _stationCallController.addListener(_onStationCallChanged);
    _operatorCallController.addListener(_onOperatorCallChanged);
    _multiIdentifierController.addListener(_onMultiIdentifierChanged);
    _ownerCallController.addListener(_refresh);
    _suggestOperator();
    unawaited(_loadContacts());
  }

  Future<void> _loadContacts() async {
    try {
      final contacts = await widget.loadContacts();
      if (!mounted) return;
      setState(() => _contacts = contacts);
    } catch (_) {
      // Marked, then rethrown: the operator is told the dialog cannot speak
      // for the log, and the failure still reaches ErrorPolicy through the
      // zone rather than dying here.
      if (mounted) setState(() => _contactsFailed = true);
      rethrow;
    }
  }

  @override
  void dispose() {
    _stationCallController.dispose();
    _operatorCallController.dispose();
    _titleController.dispose();
    _notesController.dispose();
    _multiIdentifierController.dispose();
    _ownerCallController.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  // A restamp the operator ticked is an agreement to a COUNT, for one call, in
  // one scope. A tick is dropped when the thing it named changes — the call
  // in its own field, or the position that decides whose contacts are in
  // scope. It is NOT dropped here for the operator: widening the station call
  // takes the operator offer off the screen without touching what it named,
  // and `_restampTargets` refuses to act on a tick whose offer is no longer
  // standing, so narrowing back restores the same agreement rather than
  // making the operator re-tick a box they never untucked.
  void _onStationCallChanged() {
    _suggestOperator();
    _refresh();
  }

  void _onOperatorCallChanged() {
    // An emptied field is an answer, not an absence: from here on the
    // suggestion stays out, or editing the station call would put the name
    // back that the operator just took out.
    if (_operatorCallController.text.trim().isEmpty) _operatorSettled = true;
    _restampOperator = false;
    _refresh();
  }

  void _onMultiIdentifierChanged() {
    _restampOperator = false;
    _refresh();
  }

  /// The station callsigns as typed — one operation can be run under several
  /// (`Operation.stationCalls`), and every rule below turns on how many.
  List<String> get _stationCalls => splitStationCalls(_stationCallController.text).where((call) => call.isNotEmpty).toList();

  /// With several station callsigns there is no one operator to name: each
  /// contact carries its own, whichever call it was made under.
  bool get _operatorApplies => _stationCalls.length < 2;

  /// Fill the Operator field with the operator's own callsign when the station
  /// is somebody else's, and take it back out when it stops meaning anything.
  ///
  /// Only ever touches a field that is empty or holds exactly the operator's
  /// own call — a name they typed is theirs, and no rule here may overwrite it.
  void _suggestOperator() {
    if (!widget.suggestDefaultOperator || widget.ownCall.isEmpty || _operatorSettled) return;
    final calls = _stationCalls;
    final redundant = calls.length > 1 || calls.contains(widget.ownCall);
    final current = _operatorCallController.text.trim().toUpperCase();
    if (redundant) {
      if (current == widget.ownCall) _operatorCallController.text = '';
    } else if (current.isEmpty && calls.isNotEmpty) {
      _operatorCallController.text = widget.ownCall;
    }
  }

  /// The contacts an operator restamp would rewrite. With operating positions
  /// in play the operation has an operator PER SEAT, and this dialog speaks
  /// for one seat only — restamping the whole log would relabel contacts made
  /// by everyone else at the station.
  List<Qso> get _operatorScope {
    final position = normalizedMultiIdentifier(_multiIdentifierController.text);
    return [
      for (final qso in _contacts ?? const <Qso>[])
        if (normalizedMultiIdentifier(qso.ourMultiIdentifier) == position) qso,
    ];
  }

  CallChangeAdvice get _operatorAdvice {
    if (_contacts == null || !_operatorApplies) return const CallChangeAdvice(CallChange.quiet);
    return adviceForCallChange(calls: _operatorScope.map((qso) => qso.ourOperatorCall), typed: _operatorCallController.text);
  }

  /// Every typed callsign that doesn't parse — a warning, never a refusal: a
  /// special-event or portable form this regex doesn't know is still a
  /// callsign somebody worked, and must stay loggable.
  List<String> get _invalidStationCalls => [
    for (final call in _stationCalls)
      if (!looksLikeCallsign(call)) call,
  ];

  /// The contacts a standing, ticked offer would rewrite — empty whenever the
  /// checkbox that set [ticked] is not on screen for the CURRENT field values.
  ///
  /// The tick alone is not authority to write. The offer names a call and a
  /// count, and both can go stale while the tick survives: type a second
  /// station call and the operator offer disappears from the dialog entirely,
  /// leaving a tick that would otherwise rewrite every contact in a scope
  /// nothing on screen still describes.
  List<Qso> _restampTargets({
    required bool ticked,
    required CallChangeAdvice advice,
    required List<Qso> scope,
    required String typed,
    required String Function(Qso) callOf,
  }) {
    if (!ticked || advice.change != CallChange.single) return const [];
    return [
      for (final qso in scope)
        if (callNeedsChange(callOf(qso), typed)) qso,
    ];
  }

  void _save() {
    if (_stationCalls.isEmpty) return;
    final stationCall = _stationCallController.text.trim().toUpperCase();
    // Cleared, not merely hidden, when several station calls are in play: the
    // dialog says each contact records its own operator, and a value left in
    // the operation's data would go on stamping every new contact behind that
    // statement, with no enabled field to take it out again (app-polo's
    // `handleChangeStation` clears it for the same reason).
    final operatorCall = _operatorApplies ? _operatorCallController.text.trim().toUpperCase() : '';
    Navigator.of(context).pop(
      _DetailsResult(
        stationCall: stationCall,
        operatorCall: operatorCall,
        userTitle: _titleController.text.trim(),
        notes: _notesController.text.trim(),
        multiIdentifier: _multiIdentifierController.text.trim(),
        // One call: ADIF's OWNER_CALLSIGN and Cabrillo's `@CALL` each name one.
        ownerCall: _ownerCallController.text.trim().toUpperCase().split(' ').first,
        assistance: _assistance,
        selfSpotting: _selfSpotting,
        restampOperator: _restampTargets(
          ticked: _restampOperator,
          advice: _operatorAdvice,
          scope: _operatorScope,
          typed: operatorCall,
          callOf: (qso) => qso.ourOperatorCall,
        ),
      ),
    );
  }

  List<String> get _invalidOwnerCall {
    final call = _ownerCallController.text.trim().toUpperCase();
    return call.isEmpty || looksLikeCallsign(call) ? const [] : [call];
  }

  List<String> get _invalidOperatorCall {
    final call = _operatorCallController.text.trim().toUpperCase();
    return call.isEmpty || looksLikeCallsign(call) ? const [] : [call];
  }

  String? _invalidCallsignsText(List<String> calls) {
    if (calls.isEmpty) return null;
    final t = context.t.dialogs.callChange;
    return calls.length == 1 ? t.invalidCallsign(call: calls.single) : t.invalidCallsigns(calls: calls.join(', '));
  }

  /// A switch an activity's [rules] can force off. Forced, it shows off and
  /// cannot be changed, and names the rules in place of its description; the
  /// operator's own choice underneath is left as it was.
  Widget _rulesSwitch({
    required String title,
    required String description,
    required bool value,
    required List<String> rules,
    required ValueChanged<bool> onChanged,
  }) {
    final forced = rules.isNotEmpty;
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title),
      subtitle: Text(forced ? context.t.dialogs.disabledByRules(rules: rules.join(', ')) : description),
      value: value && !forced,
      onChanged: forced ? null : onChanged,
    );
  }

  /// A line of explanation under a field, in the dialog's quieter voice.
  Widget _adviceNote(String text) => Padding(
    padding: const EdgeInsets.only(top: Space.sm),
    child: Text(text, style: Theme.of(context).textTheme.bodySmall),
  );

  /// The message and, where there is something to offer, the restamp
  /// checkbox — see `CallChangeAdvice`. Empty for [CallChange.quiet] and
  /// [CallChange.agrees], which are the ordinary cases and must add nothing
  /// to a dialog the operator opened to change a title.
  List<Widget> _adviceFor({
    required CallChangeAdvice advice,
    required String typed,
    required String Function(String previous, String typed) soFar,
    required String Function(String typed) noneSoFar,
    required String Function(String calls, String typed) several,
    required String Function(int count, String typed) restamp,
    required bool checked,
    required void Function(bool value) onChanged,
  }) {
    switch (advice.change) {
      case CallChange.quiet:
      case CallChange.agrees:
        return const [];
      case CallChange.several:
        return [_adviceNote(several(advice.previous.join(', '), typed))];
      case CallChange.single:
        return [
          _adviceNote(advice.previous.isEmpty ? noneSoFar(typed) : soFar(advice.previous.single, typed)),
          Row(
            children: [
              Checkbox(value: checked, onChanged: (value) => onChanged(value == true)),
              Expanded(
                child: InkWell(
                  onTap: () => onChanged(!checked),
                  child: Text(restamp(advice.count, typed), style: Theme.of(context).textTheme.bodySmall),
                ),
              ),
            ],
          ),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Flexible(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(haloDialogSideInset(context), Space.xxl, haloDialogSideInset(context), Space.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _CallsignField(
                  controller: _stationCallController,
                  autofocus: true,
                  allowCommas: true,
                  decoration: poloFieldDecoration(context, context.t.dialogs.stationCallsign, errorText: _invalidCallsignsText(_invalidStationCalls)),
                  onSubmitted: (_) => _save(),
                ),
                // No station-call offer: the call is what a SEGMENT states, so
                // its contacts follow it with nothing to ask
                // (`QsosRepository.restampSegmentStationCall`).
                if (_contactsFailed) _adviceNote(context.t.dialogs.callChange.contactsUnreadable),
                const SizedBox(height: Space.lg),
                _CallsignField(
                  controller: _operatorCallController,
                  enabled: _operatorApplies,
                  decoration: poloFieldDecoration(
                    context,
                    context.t.settings.operatorCall,
                    // The station calls themselves, so a disabled field still says
                    // who the contacts will name — each its own station call.
                    hintText: _operatorApplies ? null : _stationCalls.join(', '),
                    errorText: _operatorApplies ? _invalidCallsignsText(_invalidOperatorCall) : null,
                  ),
                  onSubmitted: (_) => _save(),
                ),
                if (!_operatorApplies) _adviceNote(context.t.dialogs.callChange.operatorSeveralStations),
                ..._adviceFor(
                  advice: _operatorAdvice,
                  typed: _operatorCallController.text.trim().toUpperCase(),
                  soFar: (previous, typed) => context.t.dialogs.callChange.operatorSoFar(previous: previous, typed: typed),
                  noneSoFar: (typed) => context.t.dialogs.callChange.operatorNoneSoFar(typed: typed),
                  several: (calls, typed) => context.t.dialogs.callChange.operatorSeveral(calls: calls, typed: typed),
                  restamp: (count, typed) => context.t.dialogs.callChange.operatorRestamp(count: count, typed: typed),
                  checked: _restampOperator,
                  onChanged: (value) => setState(() => _restampOperator = value),
                ),
                const SizedBox(height: Space.xxl),
                TextField(
                  selectAllOnFocus: false,
                  controller: _titleController,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: poloFieldDecoration(context, context.t.home.titleOptional),
                  onSubmitted: (_) => _save(),
                ),
                const SizedBox(height: Space.lg),
                TextField(
                  selectAllOnFocus: false,
                  controller: _notesController,
                  textCapitalization: TextCapitalization.sentences,
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                  decoration: poloFieldDecoration(context, context.t.dialogs.notes),
                ),
                const SizedBox(height: Space.xxl),
                CollapsibleSection.row(
                  title: context.t.dialogs.advanced,
                  expanded: _advancedOpen,
                  onToggle: () => setState(() => _advancedOpen = !_advancedOpen),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: Space.lg),
                      TextField(
                        selectAllOnFocus: false,
                        controller: _multiIdentifierController,
                        keyboardType: TextInputType.number,
                        style: const TextStyle(fontFamily: 'RobotoMono'),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          // Same ceiling the POSITION command enforces: a station has
                          // operators, not thousands of them.
                          LengthLimitingTextInputFormatter(2),
                        ],
                        decoration: poloFieldDecoration(context, context.t.dialogs.operatingPosition),
                        onSubmitted: (_) => _save(),
                      ),
                      const SizedBox(height: Space.lg),
                      _CallsignField(
                        controller: _ownerCallController,
                        decoration: poloFieldDecoration(context, context.t.dialogs.stationOwnerCall, errorText: _invalidCallsignsText(_invalidOwnerCall)),
                        onSubmitted: (_) => _save(),
                      ),
                      const SizedBox(height: Space.md),
                      _rulesSwitch(
                        title: context.t.dialogs.assistance,
                        description: context.t.dialogs.assistanceDescription,
                        value: _assistance,
                        rules: widget.assistanceRules,
                        onChanged: (value) => setState(() => _assistance = value),
                      ),
                      _rulesSwitch(
                        title: context.t.dialogs.selfSpotting,
                        description: context.t.dialogs.selfSpottingDescription,
                        value: _selfSpotting,
                        rules: widget.selfSpottingRules,
                        onChanged: (value) => setState(() => _selfSpotting = value),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        haloDialogFooterBand(
          context,
          cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.cancel)),
          actions: [
            FilledButton(
              // An operation with no station callsign is not saveable, and the
              // caller drops the whole edit when one arrives — title, notes and
              // any ticked restamp with it. Refusing here says so, instead of
              // making Save behave like Cancel. `_save` refuses too, because
              // every field submits on Enter and would otherwise walk straight
              // past this button.
              onPressed: _stationCalls.isEmpty ? null : _save,
              child: Text(context.t.common.save),
            ),
          ],
        ),
      ],
    );
  }
}

/// A field that holds a callsign — or, with [allowCommas], a list of them —
/// and nothing else: see `CallsignTextFormatter`. Every callsign field in
/// these dialogs goes through here, so none of them is left with a keyboard
/// that suggests, autocorrects, or admits a space.
class _CallsignField extends StatelessWidget {
  final TextEditingController controller;
  final InputDecoration decoration;
  final bool autofocus;
  final bool enabled;
  final bool allowCommas;
  final ValueChanged<String> onSubmitted;
  final VoidCallback? onEditingComplete;

  const _CallsignField({
    required this.controller,
    required this.decoration,
    required this.onSubmitted,
    this.onEditingComplete,
    this.autofocus = false,
    this.enabled = true,
    this.allowCommas = false,
  });

  @override
  Widget build(BuildContext context) => TextField(
    selectAllOnFocus: false,
    controller: controller,
    autofocus: autofocus,
    enabled: enabled,
    textCapitalization: TextCapitalization.characters,
    autocorrect: false,
    enableSuggestions: false,
    smartDashesType: SmartDashesType.disabled,
    smartQuotesType: SmartQuotesType.disabled,
    style: const TextStyle(fontFamily: 'RobotoMono'),
    inputFormatters: [CallsignTextFormatter(list: allowCommas)],
    decoration: decoration,
    onSubmitted: onSubmitted,
    onEditingComplete: onEditingComplete,
  );
}
