// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Picking an ADIF file and importing it into an operation.
//
// Two ways in — the Operation Options menu and a file dropped on the operation
// window — and one path out, so the summary, the merge rules and the error
// handling cannot drift apart between them.
//
// The file is read as BYTES, never as a decoded string: ADIF declares its
// field lengths in bytes, and a string that has already been decoded has lost
// them (packages/halo_core/lib/src/adif/adif_parser.dart).

import 'dart:convert';
import 'dart:math' show min;
import 'dart:typed_data';

import 'package:file_selector/file_selector.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

import 'package:halo_i18n/halo_i18n.dart';
import '../../services/adif_import_plan.dart';
import '../../services/adif_import_records.dart';
import '../../services/adif_import_service.dart';
import '../../services/error_reporting_service.dart';
import '../../services/file_pick.dart';
import '../../services/extensions/extension_service.dart' show ExtensionInfo, activityScopeWord;
import '../../services/hook_payloads.dart';
import '../../services/status_bar_service.dart';
import '../../tools/operation_title.dart';
import '../../services/halo_services.dart';
import '../operation_dialogs.dart' show editOneFieldDialog;
import 'member_access_watch.dart' show accountImportsFilesNow;

// The Logs view's import shares the vault's steps through this file, as it
// shares the station-call question.
export '../../services/adif_import_records.dart';

/// Extensions ADIF files are written with. `.adi` is the format this parses;
/// `.adif` appears in the wild for the same thing.
const _adifExtensions = ['adi', 'adif'];

bool looksLikeAdif(String filename) {
  final lower = filename.toLowerCase();
  return _adifExtensions.any((ext) => lower.endsWith('.$ext'));
}

/// One import at a time, across every entry point — this file's own two AND
/// the Logs view's (`logs/logs_adif_drop.dart`), which shares this same flag rather than keeping its
/// own.
///
/// The plan is computed from a snapshot of the log taken before the operator
/// confirms. A second import started while that dialog is open plans against
/// the same pre-write log, and whichever writes second overwrites the first's
/// merges with data computed from a log that no longer exists. Refusing is
/// right rather than queueing: a queued import would still be planning stale.
/// The Logs destination's own import plans across EVERY operation, so a
/// second import racing it is the same corruption with a wider blast radius,
/// not a smaller one.
bool adifImportInFlight = false;

/// The most records one file may bring into an operation. Developer mode
/// turns the refusal into a warning the operator can override.
///
/// Checked on the file's own record count, before the extension hooks, the
/// plan or the write see any of it: those are the passes a whole-log file
/// overwhelms, so a cap applied after them protects nothing. A whole log
/// belongs in the Logs destination's import, which this does not limit.
const maxOperationImportRecords = 1000;

/// The filter handed to the picker. Android's offers every file whatever
/// this asks for ([pickFile]); what the operator picks is filtered by
/// [looksLikeAdif] and [bytesLookLikeAdif] there.
List<XTypeGroup> adifTypeGroups() {
  return [
    XTypeGroup(
      label: 'ADIF',
      extensions: _adifExtensions,
      // iOS filters by UTI and THROWS for a group carrying none
      // (`file_selector_ios`), so extensions alone breaks the only route
      // mobile has to this feature. `public.data` because ADIF has no UTI
      // of its own; `looksLikeAdif` still does the real filtering.
      uniformTypeIdentifiers: const ['public.data'],
      mimeTypes: const ['text/plain'],
    ),
  ];
}

/// Enough of a file to find an ADIF marker in. A header is free text of any
/// length, but one that runs past this is not something a logger writes.
const _sniffBytes = 64 * 1024;

/// A field tag (`<CALL:5`) or a segment marker (`<EOH>`, `<EOR>`) — the two
/// shapes every ADIF file starts with, and neither of them something a text
/// file the operator picked by mistake carries in its first bytes.
final _adifMarker = RegExp(r'<(eoh>|eor>|[a-z_]+:\d)', caseSensitive: false);

/// Whether [head] — the first bytes of a file — reads as ADIF.
///
/// The NAME cannot always answer this: a file is named however its provider
/// names it — a cloud copy, an export a logger saved without an extension, a
/// share that arrives as `.txt` — and [looksLikeAdif] alone would refuse an
/// ADIF file the operator picked correctly.
///
/// Latin-1 because this is a byte scan: any decoding that can throw would
/// turn an unusual encoding into a refusal, and the markers are ASCII.
bool bytesLookLikeAdif(Uint8List head) => _adifMarker.hasMatch(latin1.decode(head, allowInvalid: true));

/// The first [_sniffBytes] of [file], or all of it when it is shorter.
///
/// The end is clamped here because `openRead` does not clamp it for every
/// file: one backed by disk stops at its end, but one held in memory
/// (`XFile.fromData`) throws a `RangeError` for an end past its length, which
/// would fail every such file under 64 KiB.
Future<Uint8List> readAdifHead(XFile file) async {
  final end = min(_sniffBytes, await file.length());
  final builder = BytesBuilder(copy: false);
  await for (final chunk in file.openRead(0, end)) {
    builder.add(chunk);
  }
  return builder.takeBytes();
}

/// Whether [file] is ADIF: by its name, or else by its first bytes. The name
/// is only the first answer ([bytesLookLikeAdif]), so the bytes get the last
/// word before a refusal. Throws what reading the file throws.
Future<bool> fileLooksLikeAdif(XFile file) async => looksLikeAdif(file.name) || bytesLookLikeAdif(await readAdifHead(file));

/// Says so and answers true when this device may not import into
/// [operation]: a shared operation it is a member of below `manage`
/// (docs/design/shared-operations.md §6.2), or, where it holds no
/// membership, any operation while it is below `manage` on its own account
/// (imports.md §3). Below `manage` a device logs and edits contacts;
/// bringing in a whole log file is running the log. Asked before the file
/// is read, as an upload is before anything is sent. A membership that
/// cannot be read refuses too: going ahead would import what the gate
/// exists to stop. With no [context], the view being gone, the status bar
/// says so.
Future<bool> _importRefused(BuildContext? context, HaLoServices services, Operation operation, {required String filename}) async {
  final WriteRefused? refusal;
  final bool accountRefuses;
  try {
    final member = await memberAccessFor(services.db, operation.uuid);
    refusal = WritePolicy.forMemberOperation(member);
    // Another account's operation held without a grant keeps nothing of the
    // file here (shared-operations.md §6.3), so this account's level is no
    // part of it.
    accountRefuses =
        refusal == null &&
        member == null &&
        (await services.operations.outsideAccountSync([operation.uuid])).isEmpty &&
        !await accountImportsFilesNow(services);
  } catch (e, stack) {
    final message = t.adifImport.failed(filename: filename, error: ErrorReportingService.messageOf(e));
    _reportFailure(services, 'adifImport:access', e, stack, message);
    if (context != null && context.mounted) await _showNotice(context, message);
    return true;
  }
  final String message;
  if (refusal != null) {
    message = refusal.kind == WriteRefusalKind.needsManage ? t.adifImport.needsManage : writeRefusalText(refusal);
  } else if (accountRefuses) {
    message = t.adifImport.needsAccountManage;
  } else {
    return false;
  }
  // The status bar when the view is gone, so a drop that did nothing says why.
  if (context != null && context.mounted) {
    await _showNotice(context, message);
  } else {
    services.statusBar.showNotice(key: 'adifImport:refused', text: message);
  }
  return true;
}

/// Opens the file picker, then runs [importAdifFile] on what was chosen.
/// Nothing is awaited before the picker: a web browser opens one only close
/// to the tap, and [importAdifFile] refuses a member before reading.
Future<void> pickAndImportAdif(BuildContext context, {required HaLoServices services, required Operation operation}) async {
  final XFile? file;
  try {
    file = await pickFile(acceptedTypeGroups: adifTypeGroups());
  } catch (e, stack) {
    ErrorReportingService.report(e, stack, context: 'adifImport:picker', told: context.mounted);
    if (context.mounted) {
      await _showNotice(context, context.t.adifImport.failed(filename: '', error: ErrorReportingService.messageOf(e)));
    }
    return;
  }
  if (file == null || !context.mounted) return;
  await importAdifFile(context, services: services, operation: operation, file: file);
}

/// Reads [file], plans the import, shows the operator what would happen, and
/// writes only if they agree.
///
/// Nothing is written before the confirmation: merging rewrites contacts that
/// were already correct, which is materially harder to undo than an append.
Future<void> importAdifFile(BuildContext context, {required HaLoServices services, required Operation operation, required XFile file}) async {
  final t = context.t.adifImport;
  final progressT = context.t.home.logs.import;
  final statusBar = services.statusBar;
  final filename = file.name;

  if (adifImportInFlight) {
    await _showNotice(context, t.busy);
    return;
  }
  if (await _importRefused(context, services, operation, filename: filename) || !context.mounted) return;

  final bool isAdif;
  try {
    isAdif = await fileLooksLikeAdif(file);
  } catch (e, stack) {
    _reportFailure(services, 'adifImport:sniff', e, stack, t.failed(filename: filename, error: ErrorReportingService.messageOf(e)));
    if (context.mounted) {
      await _showNotice(context, t.failed(filename: filename, error: e.toString()));
    }
    return;
  }
  if (!context.mounted) return;
  if (!isAdif) {
    // A dialog, not the status bar. Dropping the wrong file is a mistake
    // made in the moment and the operator is watching the window, not the
    // status line — a refusal they can miss reads as the drop having done
    // nothing.
    await _showNotice(context, t.notAdif(filename: filename));
    return;
  }
  // Asked again: the checks above wait, and a second drop can start and
  // pass them meanwhile.
  if (adifImportInFlight) {
    await _showNotice(context, t.busy);
    return;
  }

  adifImportInFlight = true;
  try {
    statusBar.setMessage(
      key: 'adifImport:status',
      text: t.reading(filename: filename),
    );
    final Uint8List bytes;
    final int recordCount;
    try {
      bytes = await file.readAsBytes();
      recordCount = countAdifRecords(bytes, upTo: maxOperationImportRecords + 1);
    } catch (e, stack) {
      _reportFailure(services, 'adifImport:read', e, stack, t.failed(filename: filename, error: ErrorReportingService.messageOf(e)));
      if (context.mounted) {
        await _showNotice(context, t.failed(filename: filename, error: e.toString()));
      }
      return;
    }
    if (recordCount > maxOperationImportRecords) {
      final limit = formatNumber(maxOperationImportRecords);
      // Cleared before either dialog: a "Reading…" that outlives the read
      // contradicts a dialog saying the file has been counted.
      statusBar.clear('adifImport:status');
      // A dialog is the only way to ask, so a pane that is already gone
      // refuses the same way as without developer mode.
      if (!services.settings.developerMode || !context.mounted) {
        final message = t.tooMany(filename: filename, limit: limit);
        // The files this refuses are the slowest to read, so the pane may be
        // gone by now — and then the notice is the only trace the drop left.
        if (context.mounted) {
          await _showNotice(context, message);
        } else {
          statusBar.showNotice(key: 'adifImport:tooMany', text: message);
        }
        return;
      }
      final proceed = await _confirmTooMany(context, t.tooManyDeveloper(filename: filename, limit: limit));
      if (proceed != true) return;
      // Planning a file this size is the slow case, so it keeps the status
      // entry the ordinary path has.
      statusBar.setMessage(
        key: 'adifImport:status',
        text: t.reading(filename: filename),
      );
    }

    final AdifLog log;
    final ImportTriage triage;
    try {
      // A full bar reads as finished to the status bar, which dismisses it
      // after a delay: a phase ending is not the import ending.
      void phase(String text, int done, int total) {
        if (done < total) statusBar.setProgress(key: 'adifImport:status', text: text, value: done / total);
      }

      log = await parseAdifLogBytesPaced(bytes, onProgress: (done, total) => phase(t.reading(filename: filename), done, total));
      final found = await triageAdifFile(
        services,
        bytes: bytes,
        log: log,
        filename: filename,
        onProgress: (done, total) => phase(t.comparing(filename: filename), done, total),
      );
      // Into another account's operation the file is recorded nowhere: its
      // row would go up into this device's own account, which holds none of
      // that operation (shared-operations.md §6.3).
      triage = (await services.operations.outsideAccountSync([operation.uuid])).isEmpty ? found : found.recordingNothing();
      // The hooks and the plan report no progress of their own.
      statusBar.setMessage(
        key: 'adifImport:status',
        text: t.reading(filename: filename),
      );
    } catch (e, stack) {
      _reportFailure(services, 'adifImport:plan', e, stack, t.failed(filename: filename, error: ErrorReportingService.messageOf(e)));
      if (context.mounted) {
        await _showNotice(context, t.failed(filename: filename, error: e.toString()));
      }
      return;
    }

    // Contacts imported into an operation belong to the station that operation
    // runs as, whatever the file recorded — otherwise the operation's own
    // export would claim a station it never was. An operation with no station
    // call yet leaves the file's own calls alone.
    //
    // `stationCalls` is every call, however the operation stores them. Passing
    // them joined would write "N0DEV, W1AW" as a callsign onto every
    // imported contact, and flag every record in the file as foreign because
    // no real call equals the joined string. A multi-operator operation has no
    // single answer to "whose contact is this", so impose nothing.
    final stationCall = operation.stationCalls.length == 1 && operation.stationCalls.first.isNotEmpty ? operation.stationCalls.first : null;
    var records = triage.toPlan;
    final accountWide = importKeepsRecords(services);
    if (stationCall == null && accountWide) {
      final missing = recordsWithoutStationCall(records);
      if (missing.isNotEmpty) {
        statusBar.clear('adifImport:status');
        if (!context.mounted) return;
        final call = await askAdifStationCall(
          context,
          count: missing.length,
          proposal: operation.stationCalls.firstWhere((call) => call.isNotEmpty, orElse: () => services.settings.operatorCall),
        );
        if (call == null) return;
        records = withStationCallWhereMissing(records, call);
        statusBar.setMessage(
          key: 'adifImport:status',
          text: t.reading(filename: filename),
        );
      }
    }

    final AdifImportPlan plan;
    try {
      plan = await _planFor(services, operation, filename, log.headers, records, triage, stationCall, accountWide: accountWide);
    } catch (e, stack) {
      _reportFailure(services, 'adifImport:plan', e, stack, t.failed(filename: filename, error: ErrorReportingService.messageOf(e)));
      if (context.mounted) {
        await _showNotice(context, t.failed(filename: filename, error: e.toString()));
      }
      return;
    }
    statusBar.clear('adifImport:status');
    if (!context.mounted) return;

    final decision = await _showSummary(context, services, plan, triage, failedProgramNames(services.extensions.availableExtensions, plan.failedHooks));
    Future<void> recordFile({required int imported}) => recordAdifOutcome(services, triage, plan, imported: imported, operation: operation.uuid);

    // Asked again: the summary can stay open while sync lowers this device's
    // level, and below `manage` it may still add contacts. Closing a summary
    // with nothing to write is going through with it too: the next import of
    // the file says it was imported before.
    if ((plan.isEmpty || decision?.import == true) && await _importRefused(context.mounted ? context : null, services, operation, filename: filename)) {
      statusBar.clear('adifImport:status');
      return;
    }
    if (plan.isEmpty && decision?.import != true) await recordFile(imported: 0);
    if (decision == null || !decision.import) {
      statusBar.clear('adifImport:status');
      return;
    }

    statusBar.setProgress(
      key: 'adifImport:status',
      text: t.importing(filename: filename),
    );
    // Before the write: a contact the service already holds is stamped sent
    // as of its operation's content (transfer.md §2), and an activation
    // added after it would change that content, offering every one of them
    // to the service again. A failure here costs the activation, not the
    // contacts. The operation keeps the activation if the write then fails,
    // and importing again does not add it twice.
    try {
      if (decision.addActivation && plan.hoistedOperationRefs.isNotEmpty) {
        await addActivationToOperation(services, operation, plan.hoistedOperationRefs);
      }
    } catch (e, stack) {
      ErrorReportingService.report(e, stack, context: 'adifImport:activation');
    }
    var written = 0;
    try {
      // ONLY the write is guarded. Everything after it is reporting, and
      // reporting must not be able to retract a committed fact — a telemetry
      // throw once turned a successful 3,000-contact import into "could not
      // import", whose rational answer is to import again.
      //
      // A merge lands in its contact's own operation (imports.md §6), and
      // `writeBatch` writes one operation at a time.
      final source = QsoChangeSource.import('adif', file: filename, importFile: triage.draft?.uuid);
      final mergesByOperation = <String, List<Qso>>{};
      for (final qso in plan.merges) {
        mergesByOperation.putIfAbsent(qso.operationUuid, () => []).add(qso);
      }
      // A merge into another account's operation names no file: the file's
      // row is this account's alone.
      final unlinked = await services.operations.outsideAccountSync(mergesByOperation.keys);
      final mergesHere = mergesByOperation.remove(operation.uuid) ?? const <Qso>[];
      written += await services.qsos.writeBatch(
        operationUuid: operation.uuid,
        inserts: await withOperationContent(services, operation.uuid, plan.additions),
        updates: mergesHere,
        updateBases: plan.mergeBases,
        source: source,
      );
      for (final MapEntry(key: operationUuid, value: merges) in mergesByOperation.entries) {
        written += await services.qsos.writeBatch(
          operationUuid: operationUuid,
          updates: merges,
          updateBases: plan.mergeBases,
          source: unlinked.contains(operationUuid) ? QsoChangeSource.import('adif', file: filename) : source,
        );
      }
    } catch (e, stack) {
      // Each operation is its own transaction, so an earlier one may have
      // landed: say how much, as the Logs view's import does, rather than
      // reading as a clean failure the operator would retry whole. A write
      // that landed nothing is no import of the file.
      if (written > 0) await recordFile(imported: written);
      String withProgress(String failed) =>
          written > 0 ? '$failed\n\n${progressT.importingDetail(imported: formatNumber(written), total: formatNumber(plan.importCount))}' : failed;
      _reportFailure(services, 'adifImport:write', e, stack, withProgress(t.failed(filename: filename, error: ErrorReportingService.messageOf(e))));
      if (context.mounted) await _showNotice(context, withProgress(t.failed(filename: filename, error: ErrorReportingService.messageOf(e))));
      return;
    }

    await recordFile(imported: written);

    statusBar.setMessage(
      key: 'adifImport:status',
      text: t.imported(count: written, filename: filename, formatted: formatNumber(written)),
      dismissAfter: StatusBarService.completedDismissDelay,
    );
    // The repository counts rows actually affected, so a merge target deleted
    // while the dialog was open shows up here. Approving "70 new, 4 merging"
    // and being told "72 imported" with no explanation is the one thing the
    // honest count exists to prevent.
    if (written != plan.importCount) {
      statusBar.showNotice(
        key: 'adifImport:shortfall',
        text: t.shortfall(written: written, planned: plan.importCount),
      );
    }
    try {
      services.track('adif_imported', {'count': written, 'merged': plan.merges.length, 'planned': plan.importCount});
    } catch (e, stack) {
      ErrorReportingService.report(e, stack, context: 'adifImport:telemetry');
    }
  } finally {
    adifImportInFlight = false;
  }
}

/// A failure the operator will see, plus the record they will not.
///
/// The dialog needs a live `BuildContext` and a long import can outlive one —
/// a failed write with the pane already closed would otherwise leave nothing
/// at all, and the operator's last sight was "Importing…". The notice persists
/// into history; the report carries the stack that a copied error string does
/// not.
void _reportFailure(HaLoServices services, String where, Object error, StackTrace stack, String message) {
  services.statusBar.clear('adifImport:status');
  ErrorReportingService.report(
    error,
    stack,
    context: where,
    notice: ErrorNotice(services.statusBar, key: 'adifImport:failed', text: message),
  );
}

/// Adds the activation the file recorded to the operation, keeping whatever it
/// already carried.
///
/// Refs are DECORATED first, the same as every other path that adds one
/// (`activities_view_refs.dart`): the hook hands back a bare `{type, ref}`, and
/// without the park's name and location the operation's activity row shows a
/// code where the same park added by hand shows "POTA K-0001: Acadia NP".
///
/// The operation is re-read rather than reusing the copy captured before the
/// dialog: `saveData` writes the whole `data` column, so a stale snapshot
/// would silently revert a sync round or an edit in another pane that landed
/// while the operator was deciding.
@visibleForTesting
Future<void> addActivationToOperation(HaLoServices services, Operation operation, List<Map<String, dynamic>> refs) async {
  final current = await services.operations.get(operation.uuid);
  if (current == null) return;

  final existing = current.refs;
  final have = {for (final ref in existing) '${ref['type']}|${ref['ref']}'};
  final added = await services.extensions.decorateRefs([
    for (final ref in refs)
      if (!have.contains('${ref['type']}|${ref['ref']}')) ref,
  ]);
  if (added.isEmpty) return;

  final withRefs = Operation(
    uuid: current.uuid,
    data: {
      ...current.data,
      'refs': [...existing, ...added],
    },
    qsoCount: current.qsoCount,
    startAtMillisMin: current.startAtMillisMin,
    startAtMillisMax: current.startAtMillisMax,
    localData: current.localData,
  );

  // The generated title is derived from the refs, so adding one without
  // rebuilding it leaves an operation activating a park and showing no sign of
  // it until someone opens the activities sheet and saves. Same degrade-quietly
  // rule as `saveAndClose`: a null means the runtime is not up, and the
  // title already on the operation is better than none.
  final fragments = await services.operationTitles.suggestFragments(withRefs);
  await services.operations.saveData(
    fragments == null
        ? withRefs
        : Operation(
            uuid: withRefs.uuid,
            data: {...withRefs.data, 'title': buildGeneratedTitle(t, fragments)},
            qsoCount: withRefs.qsoCount,
            startAtMillisMin: withRefs.startAtMillisMin,
            startAtMillisMax: withRefs.startAtMillisMax,
            localData: withRefs.localData,
          ),
  );
}

/// A failure the operator caused in the moment — a wrong file, an unreadable
/// one, a write that did not land. They are looking at the window they just
/// acted on, not at the status line, so a refusal that only appears down
/// there reads as the action having quietly done nothing.
///
/// Success stays in the status bar on purpose: "imported 72 contacts" is a
/// result to notice, not a question to answer.
Future<void> _showNotice(BuildContext context, String message) => showHaloDialog<void>(
  context: context,
  builder: (dialogContext) => HaloDialog(
    title: Text(context.t.adifImport.title),
    content: Text(message),
    cancel: TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: Text(context.t.common.done)),
  ),
);

/// Developer mode's way past [maxOperationImportRecords]: the warning that
/// the refusal would have been, with the import as an action the operator
/// has to pick on purpose. Cancel, not Done, because saying nothing abandons
/// the file.
Future<bool?> _confirmTooMany(BuildContext context, String message) => showHaloDialog<bool>(
  context: context,
  builder: (dialogContext) => HaloDialog(
    title: Text(context.t.adifImport.title),
    content: Text(message),
    actions: [FilledButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text(context.t.adifImport.importAnyway))],
    cancel: TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: Text(context.t.common.cancel)),
  ),
);

/// What the operator's deletions mean for this import. Shared with the Logs
/// view's import summary. A pull's rows whose service id names a deleted
/// contact ([deletedByService]) join the one count of rows deleted from the
/// log.
List<String> adifTriageLines(BuildContext context, ImportTriage triage, AdifImportPlan plan, {Map<int, String> deletedByService = const {}}) {
  final t = context.t.adifImport;
  final deleted = adifDeletedRows(triage, plan, deletedByService: deletedByService);
  return [if (deleted > 0) t.deletedSkipped(count: deleted, formatted: formatNumber(deleted))];
}

/// The summary's "already imported" line for a file read before, drawn by
/// [line], with a way to download what the earlier import read where the
/// account keeps copies (imports.md §2). Null for a new file, or for a pull
/// ([fromFile] false): the operator picked no file, and two pulls bringing
/// nothing new can bring the same bytes.
Widget? adifImportedBeforeLine(
  BuildContext context,
  HaLoServices services,
  ImportTriage triage, {
  bool fromFile = true,
  required Widget Function(String) line,
}) {
  final earlier = triage.earlier;
  if (earlier == null || !fromFile) return null;
  final t = context.t.adifImport;
  final text = line(
    t.importedBefore(
      date: DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag()).format(DateTime.fromMillisecondsSinceEpoch(earlier.importedAtMillis)),
    ),
  );
  if (!importKeepsRecords(services)) return text;
  return Wrap(
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      text,
      _DownloadCopyButton(services: services, earlier: earlier),
    ],
  );
}

/// Saves the file an earlier import read ([downloadImportCopy]). Off while
/// one runs: a large file takes a while to come down, and a second tap would
/// fetch it again and open a second save dialog.
class _DownloadCopyButton extends StatefulWidget {
  const _DownloadCopyButton({required this.services, required this.earlier});

  final HaLoServices services;
  final ImportFileRow earlier;

  @override
  State<_DownloadCopyButton> createState() => _DownloadCopyButtonState();
}

class _DownloadCopyButtonState extends State<_DownloadCopyButton> {
  bool _running = false;

  Future<void> _download() async {
    final box = context.findRenderObject() as RenderBox?;
    setState(() => _running = true);
    try {
      await downloadImportCopy(widget.services, widget.earlier, origin: box == null || !box.attached ? null : box.localToGlobal(Offset.zero) & box.size);
    } finally {
      if (mounted) setState(() => _running = false);
    }
  }

  @override
  Widget build(BuildContext context) => TextButton(onPressed: _running ? null : _download, child: Text(context.t.adifImport.downloadCopy));
}

/// The failed hooks as the operator names them — 'POTA', not 'pota'.
///
/// The `'*'` sentinel is dropped rather than translated: it means no hook ran
/// at all, which is a different sentence and is reported separately. An
/// unrecognised key falls back to itself, since a key the registry has never
/// heard of still tells the operator more than nothing does.
///
/// Sorted, because the set arrives in the order the hooks happened to reply
/// across batches and `invokeHookAll` guarantees none. (Dart's default `Set`
/// is insertion-ordered, so the instability is the replies, not the container.)
///
/// Shared with the Logs view's own import summary (`logs/logs_adif_drop.dart`),
/// not just this file's —
/// both surface the same `AdifImportOutcome.failedHooks` set.
List<String> failedProgramNames(Iterable<ExtensionInfo> available, Set<String> failedHooks) {
  final byKey = {for (final info in available) info.key: info.effectiveShortName};
  return [
    for (final key in failedHooks)
      if (key != '*') byKey[key] ?? key,
  ]..sort();
}

Future<AdifImportPlan> _planFor(
  HaLoServices services,
  Operation operation,
  String filename,
  Map<String, String> headers,
  List<AdifRecord> records,
  ImportTriage triage,
  String? stationCall, {
  required bool accountWide,
}) async {
  final stacking = await stackingRefTypes(services, operationPayloadFor(operation));
  final outcome = await AdifImportService(services.extensions.host).applyHooks(records, headers: headers, filename: filename);
  tagLoggerIds(services, outcome.records, stationCall: stationCall);
  // Live contacts only: a merge into a soft-deleted row would count as
  // written and stay invisible. [accountWide] (the `vault` experiment) looks
  // across the whole account, since one contact is one QSO whichever
  // operation holds it (imports.md §6); otherwise only this operation's.
  final (live: existing, hidden: deleted) = accountWide
      ? await services.qsos.contactsNearWithHidden(contactLookups(outcome.records), window: qsoMergeWindow)
      : (live: await services.qsos.forOperation(operation.uuid), hidden: const <Qso>[]);

  final pins = loggerKeyPins(triage, outcome.records, stationCall: stationCall, operationUuid: operation.uuid);
  return planAdifImport(
    filename: filename,
    records: outcome.records,
    existing: existing,
    deleted: deleted,
    multiRefTypes: stacking.types,
    stackingTypesUnknown: stacking.unknown,
    unusable: triage.unusable,
    failedHooks: outcome.failedHooks,
    recordsUnreachable: outcome.recordsUnreachable,
    recordsWithFailedHooks: outcome.recordsWithFailedHooks,
    stationCall: stationCall,
    operationUuid: operation.uuid,
    pinned: pins,
    unsent: loggerKeyUnsent(pins, outcome.records),
    unchangeable: await unchangeableTargets(services.qsos, existing, pins, fromFile: true),
  );
}

/// Which call [count] contacts with no station call were made as — every
/// imported contact carries one (imports.md §6). Null when the operator
/// cancels, which cancels the import. Shared with the Logs view's import.
Future<String?> askAdifStationCall(BuildContext context, {required int count, required String proposal}) async {
  final t = context.t.adifImport;
  final call = await editOneFieldDialog(
    context,
    title: t.stationCallTitle(count: count, formatted: formatNumber(count)),
    fieldLabel: t.stationCallLabel,
    fieldInitial: proposal,
    callsign: true,
    required: true,
    saveLabel: t.stationCallConfirm,
  );
  final trimmed = call?.trim().toUpperCase();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}

/// What the operator agreed to. Null when they cancelled, or dismissed the
/// summary.
class _ImportDecision {
  /// False when they closed a summary with nothing to import.
  final bool import;
  final bool addActivation;
  const _ImportDecision({required this.import, required this.addActivation});
}

Future<_ImportDecision?> _showSummary(BuildContext context, HaLoServices services, AdifImportPlan plan, ImportTriage triage, List<String> failedPrograms) {
  return showHaloDialog<_ImportDecision>(
    context: context,
    builder: (dialogContext) => _SummaryContent(services: services, plan: plan, triage: triage, failedPrograms: failedPrograms),
  );
}

class _SummaryContent extends StatefulWidget {
  final HaLoServices services;
  final AdifImportPlan plan;
  final ImportTriage triage;

  /// Resolved outside, because the registry that names them lives on the
  /// services and this dialog is handed only the plan.
  final List<String> failedPrograms;

  const _SummaryContent({required this.services, required this.plan, required this.triage, required this.failedPrograms});
  @override
  State<_SummaryContent> createState() => _SummaryContentState();
}

class _SummaryContentState extends State<_SummaryContent> {
  bool _addActivation = false;

  @override
  Widget build(BuildContext dialogContext) {
    final plan = widget.plan;
    final context = dialogContext;
    final t = context.t.adifImport;
    final theme = Theme.of(context);

    Widget stat(String text, {bool muted = false}) => Padding(
      padding: const EdgeInsets.only(top: Space.xs),
      child: Text(text, style: muted ? theme.textTheme.bodyMedium?.copyWith(color: theme.disabledColor) : null),
    );

    return HaloDialog(
      // The title names the ACTION; the file is content, not chrome. A long
      // filename in a title truncates, and the one thing the operator most
      // needs to confirm is which file they are about to import.
      title: Text(t.title),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(plan.filename, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: Space.sm),
          if (plan.additions.isNotEmpty) stat(t.newContacts(count: plan.additions.length, formatted: formatNumber(plan.additions.length))),
          if (plan.merges.isNotEmpty) ...[
            stat(t.merging(count: plan.merges.length, formatted: formatNumber(plan.merges.length))),
            AdifMergeChanges(plan: plan),
          ],
          // Counts every match, including ones `merges` leaves out because
          // folding the file's data in changed nothing — a file whose contacts
          // are already logged otherwise shows neither line above and reads as
          // though nothing in it was recognized, rather than as already logged.
          if (plan.alreadyLoggedCount > 0) stat(t.alreadyLogged(count: plan.alreadyLoggedCount, formatted: formatNumber(plan.alreadyLoggedCount)), muted: true),
          ?adifImportedBeforeLine(context, widget.services, widget.triage, line: (line) => stat(line, muted: true)),
          ...adifTriageLines(context, widget.triage, plan).map((line) => stat(line, muted: true)),
          if (plan.unusable.isNotEmpty) stat(t.unusable(count: plan.unusable.length, formatted: formatNumber(plan.unusable.length)), muted: true),
          if (plan.undated.isNotEmpty) stat(t.noDate(count: plan.undated.length, formatted: formatNumber(plan.undated.length)), muted: true),
          if (plan.hoistedOperationRefs.isNotEmpty && !plan.isEmpty) ...[
            const SizedBox(height: Space.sm),
            // Named, not silently dropped. Stripping an activation off every
            // contact and putting it nowhere would leave the operator with a
            // log that is no longer an activation and nothing that said so.
            // With its program: whichever hook read the record chose the type,
            // and on the operation that is an activity taken part in.
            stat(t.activationFound(refs: plan.hoistedOperationRefs.map((r) => '${activityScopeWord('${r['type']}').toUpperCase()} ${r['ref']}').join(', '))),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              dense: true,
              value: _addActivation,
              // Off by default: the operator chose what this operation is, and
              // a file dropped in later does not get to redefine it unasked.
              onChanged: (value) => setState(() => _addActivation = value ?? false),
              title: Text(t.addActivation),
            ),
          ],
          if (plan.flagged.isNotEmpty) stat(t.flagged(count: plan.flagged.length, formatted: formatNumber(plan.flagged.length)), muted: true),
          // Two sentences and two counts, because the two failures are not the
          // same claim about the same records. Nothing reaching the runtime
          // means no references were recovered, full stop; one program's hook
          // failing means every other hook still ran, so the most that can
          // honestly be said is "may be".
          //
          // A long file can hit both in different batches, and then sharing one
          // total would put the unhedged sentence over records whose other
          // hooks answered in full. Each line counts only its own kind, so the
          // conflation is not expressible here.
          if (plan.recordsUnreachable > 0) stat(t.missingRefs(count: plan.recordsUnreachable, formatted: formatNumber(plan.recordsUnreachable)), muted: true),
          if (widget.failedPrograms.isNotEmpty)
            stat(
              t.partialRefs(
                programs: widget.failedPrograms.join(', '),
                count: plan.recordsWithFailedHooks,
                formatted: formatNumber(plan.recordsWithFailedHooks),
              ),
              muted: true,
            ),
          // The plan already answers whether a reference can actually be
          // lost — unknown types AND a fold that will run. Re-deriving that
          // here is how the addition-fold path got missed.
          if (plan.mayDropReferences) stat(t.stackingTypesUnknown, muted: true),
          if (plan.isEmpty && plan.refusedCount == 0 && plan.alreadyLoggedCount == 0 && adifDeletedRows(widget.triage, plan) == 0) stat(t.nothingToImport),
          if (plan.foreignStations.isNotEmpty && plan.stationCall != null) _StationWarning(calls: plan.foreignStations, station: plan.stationCall!),
        ],
      ),
      actions: [
        if (!plan.isEmpty)
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(_ImportDecision(import: true, addActivation: _addActivation)),
            child: Text(t.confirm),
          ),
      ],
      cancel: TextButton(
        onPressed: () => Navigator.of(dialogContext).pop(plan.isEmpty ? const _ImportDecision(import: false, addActivation: false) : null),
        // Done when there is nothing to import and so nothing to abandon,
        // Cancel when the plan would otherwise be applied.
        child: Text(plan.isEmpty ? context.t.common.done : context.t.common.cancel),
      ),
    );
  }
}

/// The file's contacts were logged under a different station, and importing
/// rewrites them.
///
/// Loud on purpose. Every other line in this dialog is a count the operator
/// can shrug at; this one says their log is about to claim contacts it did not
/// make, and it is the only thing here that cannot be undone by deleting a few
/// QSOs afterwards.
class _StationWarning extends StatelessWidget {
  final List<String> calls;
  final String station;

  const _StationWarning({required this.calls, required this.station});

  @override
  Widget build(BuildContext context) {
    final t = context.t.adifImport;
    final theme = Theme.of(context);
    final joined = calls.length < 2 ? calls.join() : '${calls.take(calls.length - 1).join(', ')}${t.stationCallJoin}${calls.last}';

    return Padding(
      padding: const EdgeInsets.only(top: Space.md),
      child: Container(
        padding: const EdgeInsets.all(Space.sm),
        decoration: BoxDecoration(color: theme.colorScheme.errorContainer, borderRadius: BorderRadius.circular(Space.xs)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(MdiIcons.alert, color: theme.colorScheme.onErrorContainer),
            const SizedBox(width: Space.sm),
            Expanded(
              child: Text(
                t.stationWarning(calls: joined, station: station),
                style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onErrorContainer, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// What the import's merges would replace, behind a toggle under the
/// summary's merge count: per contact, each field whose value in the log the
/// file overwrites, then how many empty fields it fills. View only — the
/// file still wins, and keeping the log's values means not importing.
class AdifMergeChanges extends StatefulWidget {
  final AdifImportPlan plan;

  const AdifMergeChanges({super.key, required this.plan});

  @override
  State<AdifMergeChanges> createState() => _AdifMergeChangesState();
}

class _AdifMergeChangesState extends State<AdifMergeChanges> {
  /// Contacts listed before the rest collapse into one "and N more" line, so
  /// a file that rewrites a whole log does not build thousands of rows.
  static const _listed = 50;

  bool _open = false;

  late final _changes = [
    for (final qso in widget.plan.merges)
      if (widget.plan.mergeBases[qso.uuid] case final base?) (base: base.data, changes: qsoMergeChanges(base.data, qso.data)),
  ];

  @override
  Widget build(BuildContext context) {
    final t = context.t.adifImport;
    final theme = Theme.of(context);
    final toggle = Align(
      alignment: AlignmentDirectional.centerStart,
      child: TextButton(
        style: TextButton.styleFrom(padding: EdgeInsets.zero, visualDensity: VisualDensity.compact),
        onPressed: () => setState(() => _open = !_open),
        child: Text(_open ? t.hideChanges : t.showChanges),
      ),
    );
    if (!_open) return toggle;

    final replacing = [
      for (final entry in _changes)
        if (entry.changes.replaced.isNotEmpty) entry,
    ];
    final filled = _changes.fold(0, (sum, entry) => sum + entry.changes.filled);
    final muted = theme.textTheme.bodyMedium?.copyWith(color: theme.disabledColor);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        toggle,
        if (replacing.isEmpty) Text(t.noReplacements, style: muted),
        for (final entry in replacing.take(_listed)) ...[
          Padding(
            padding: const EdgeInsets.only(top: Space.xs),
            child: Text(_contactLabel(entry.base), style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          for (final change in entry.changes.replaced)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: Space.md),
              child: Text(
                t.replacedValue(
                  field: change.field,
                  was: _valueLabel(change.field, change.was, t.emptyValue),
                  now: _valueLabel(change.field, change.now, t.emptyValue),
                ),
              ),
            ),
        ],
        if (replacing.length > _listed)
          Padding(
            padding: const EdgeInsets.only(top: Space.xs),
            child: Text(
              t.moreContacts(count: replacing.length - _listed, formatted: formatNumber(replacing.length - _listed)),
              style: muted,
            ),
          ),
        if (filled > 0)
          Padding(
            padding: const EdgeInsets.only(top: Space.xs),
            child: Text(
              t.filledFields(count: filled, formatted: formatNumber(filled)),
              style: muted,
            ),
          ),
      ],
    );
  }

  /// The contact as the log has it: their call and when, in UTC.
  static String _contactLabel(Map<String, dynamic> data) {
    final call = (data['their'] as Map?)?['call']?.toString() ?? '';
    final start = qsoStartMillis(data);
    return start == null ? call : '$call  ${_utcLabel(start)}';
  }

  static String _utcLabel(num millis) => '${DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.fromMillisecondsSinceEpoch(millis.toInt(), isUtc: true))}z';

  static String _valueLabel(String field, Object? value, String empty) {
    final text = switch (value) {
      null => '',
      num() when field.endsWith('AtMillis') => _utcLabel(value),
      Map() || List() => jsonEncode(value),
      _ => value.toString(),
    };
    if (text.isEmpty) return empty;
    return text.length > 60 ? '${text.substring(0, 59)}…' : text;
  }
}
