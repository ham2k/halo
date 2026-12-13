// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Logs view's ADIF drop: an import across every operation, from a file
// dropped anywhere on the view.

part of '../logs_view.dart';

mixin _LogsAdifDrop on State<LogsView> {
  // Owned by `_LogsViewState`.
  LogFilter get _filter;
  Future<bool> _settleAndClose();
  Future<void> _pickFilter(LogFilter filter);

  /// Stops watching the log for an import's write phase — see where
  /// [_runAdifDrop] calls it for why — and [_resumeLog] starts again on
  /// [filter] once the last chunk has landed.
  Future<void> _pauseLog();
  void _resumeLog(LogFilter filter);

  /// The Imports pane: an ADIF file to pick, the same import a drop runs.
  ///
  /// The picker opens from the tap itself, not after the pane closes: a
  /// browser opens a file picker only in answer to a gesture.
  Future<void> _openImports(BuildContext context) async {
    final t = context.t.home.logs.imports;
    final failed = context.t.adifImport.failed;
    final notAdif = context.t.adifImport.notAdif;
    final transfers = widget.services.transfers;
    // Asked once per opening: each row's destinations come from its hook.
    final pullRows = transfers.enabled
        ? transfers.pullRows().onError<Object>((e, stack) {
            ErrorReportingService.report(e, stack, context: 'logsPull:rows', told: true);
            Error.throwWithStackTrace(e, stack);
          })
        : null;
    final chosen = await showModalPane<Object>(
      context,
      title: t.title,
      closeLabel: context.t.common.close,
      builder: (paneContext) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            enabled: accountImportsFiles(widget.services),
            leading: const Icon(MdiIcons.fileImportOutline),
            title: Text(t.adif),
            subtitle: Text(t.adifDescription),
            onTap: () async {
              final XFile? picked;
              try {
                picked = await pickFile(acceptedTypeGroups: adifTypeGroups());
              } catch (e, stack) {
                ErrorReportingService.report(e, stack, context: 'logsImport:picker', told: mounted);
                if (mounted) await _showAdifNotice(failed(filename: '', error: ErrorReportingService.messageOf(e)));
                return;
              }
              if (picked != null && paneContext.mounted) Navigator.of(paneContext).pop(picked);
            },
          ),
          if (pullRows != null) _PullSection(rows: pullRows, onPull: (row, {required everything}) => Navigator.of(paneContext).pop((row, everything))),
        ],
      ),
    );
    if (!mounted) return;
    if (chosen case (final PullRow row, final bool everything)) {
      await _runPull(row, everything: everything);
      return;
    }
    if (chosen is! XFile) return;
    final file = chosen;
    // A drop reaches [_handleAdifDrop] already sorted by kind; a picked file
    // has not been (Android's picker offers every file).
    final bool isAdif;
    try {
      isAdif = await fileLooksLikeAdif(file);
    } catch (e, stack) {
      ErrorReportingService.report(e, stack, context: 'logsImport:sniff', told: mounted);
      if (mounted) await _showAdifNotice(failed(filename: file.name, error: ErrorReportingService.messageOf(e)));
      return;
    }
    if (!mounted) return;
    if (!isAdif) {
      await _showAdifNotice(notAdif(filename: file.name));
      return;
    }
    await _handleAdifDrop(file);
  }

  /// What [row]'s destination holds, imported as a dropped file is: since
  /// the last pull imported there, or all of it with [everything].
  Future<void> _runPull(PullRow row, {required bool everything}) async {
    final t = context.t.home.logs.imports;
    final title = ValueNotifier<String>(t.pulling(service: row.label));
    final progress = ValueNotifier<double?>(null);
    final detail = ValueNotifier<String>(row.destination?.label ?? '');
    final dialogNavigator = Navigator.of(context, rootNavigator: true);
    unawaited(
      showHaloDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => _AdifProgressDialog(title: title, progress: progress, detail: detail),
      ),
    );
    void closeProgress() {
      if (dialogNavigator.mounted) dialogNavigator.pop();
      title.dispose();
      progress.dispose();
      detail.dispose();
    }

    final PulledFile pulled;
    try {
      pulled = await widget.services.transfers.pull(row, everything: everything);
    } catch (e, stack) {
      ErrorReportingService.report(e, stack, context: 'logsPull', told: mounted);
      // Closed first: the notice would open over it, and nothing closes it
      // until the notice is dismissed.
      closeProgress();
      if (mounted) await _showAdifNotice(t.pullFailed(service: row.label, error: ErrorReportingService.messageOf(e)));
      return;
    }
    closeProgress();
    if (!mounted) return;
    await _handleAdifDrop(XFile.fromData(pulled.bytes, name: pulled.filename), pulled: pulled);
  }

  /// Whether a pull's import took everything it could: every hook answered
  /// and every planned contact written. Only then does the next pull start
  /// after it; otherwise it fetches these records again. A record refused as
  /// unreadable or undated would be refused again, and fetching it again
  /// would make every later pull a full one.
  bool _pullComplete(AdifImportPlan plan, int written) => plan.failedHooks.isEmpty && written == plan.importCount;

  /// [TransferService.recordPull] for [settled], whose failure costs a later
  /// pull or push some repeated work and loses nothing.
  Future<void> _recordPull(PulledFile pulled, PullSettled settled, {required bool advance}) async {
    try {
      await widget.services.transfers.recordPull(pulled, added: settled.added, merged: settled.merged, advance: advance);
    } catch (e, stack) {
      ErrorReportingService.report(e, stack, context: 'logsPull:record');
    }
  }

  /// A deliberately simpler import than `operation/adif_import_flow.dart`'s:
  /// it never stamps one operation's station callsign over a record's own
  /// (that's what `planAdifImport`'s `stationCall` param does, and what drives
  /// its "foreign station" warning and activation prompt — neither belongs to
  /// a cross-operation log). Under the `vault` experiment, a record carrying
  /// no station call at all gets the call the operator names
  /// (docs/design/imports.md §6). It
  /// still plans with `planAdifImport`, against EXISTING QSOs across every
  /// operation, so a record matching something already logged updates it in
  /// place instead of duplicating it.
  ///
  /// Anything left over lands with no operation at all (`operationUuid: ''`)
  /// — "loose", until an operator (or later, real operation-detection) puts
  /// it in one. A record that MERGES keeps whatever operation (or looseness)
  /// the matched QSO already had.
  Future<void> _handleAdifDrop(XFile file, {PulledFile? pulled}) async {
    final t = context.t.adifImport;
    // Same order `adif_import_flow.dart`'s entry points check these in — the
    // busy check first, so an identical drop reports identically regardless
    // of which view it lands on. Shared with those two entry points (see
    // that flag's own doc comment) — this plans across every operation, so a
    // second import racing it is the same stale-snapshot corruption with a
    // wider blast radius.
    if (adifImportInFlight) {
      await _showAdifNotice(t.busy);
      return;
    }
    // Before the file is read (imports.md §3). A pull is no file import: it
    // merges into what the device's level allows.
    if (pulled == null && !await accountImportsFilesNow(widget.services)) {
      if (mounted) await _showAdifNotice(t.needsAccountManage);
      return;
    }
    // Claimed before the editor is settled, not after: settling can wait on
    // a save in flight with no dialog up to disable the drop target, and a
    // second drop in that gap would pass the check above and race this one.
    adifImportInFlight = true;
    try {
      // The import takes the table down while it writes, and the editor
      // with it: an edit in progress is settled, and the editor closed,
      // before anything starts.
      if (!await _settleAndClose() || !mounted) return;
      await _runAdifDrop(file, pulled: pulled);
    } finally {
      adifImportInFlight = false;
    }
  }

  /// [pulled] is set for what a pull brought back (TransferService.pull):
  /// its records carry their destination's record, contacts already holding
  /// their ids are matched with the rest, and the pull is recorded once the
  /// import lands.
  Future<void> _runAdifDrop(XFile file, {PulledFile? pulled}) async {
    final t = context.t.adifImport;
    final importT = context.t.home.logs.import;
    final progress = _AdifImportProgress()..keepsRecords = importKeepsRecords(widget.services);

    // Captured now, while this is definitely still mounted, rather than
    // reading `Navigator.of(context)` at each pop site below — the import
    // can outlive this view (switching away mid-drop), and a `NavigatorState`
    // held directly stays poppable after that, unlike `context`, which
    // throws once the element backing it is gone. The dialog itself is
    // `PopScope(canPop: false)`, so as long as nothing else shows a competing
    // modal while this barrier is up, this is the only thing left to pop.
    final dialogNavigator = Navigator.of(context, rootNavigator: true);
    void closeDialog() {
      if (dialogNavigator.mounted) dialogNavigator.pop();
      progress.dispose();
    }

    /// Shows [message] in the dialog until the operator closes it. The
    /// dialog is on the root navigator, so it still shows once this view is
    /// gone, and callers report the failure as `told:`.
    Future<void> failWith(String message) async {
      await progress.fail(message);
      closeDialog();
    }

    unawaited(
      showHaloDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => _AdifImportDialog(progress: progress),
      ),
    );

    AdifLog log;
    ImportTriage triage;
    AdifImportPlan plan;
    // A pull's: what its records already are here, by the service's id.
    var match = const PullMatch();
    // The call the operator gave the rows that had none, and how many.
    ({String call, int count})? givenCall;
    try {
      // Streamed rather than one `readAsBytes()` call, purely so this has
      // real bytes-read progress to show instead of an indeterminate spinner
      // for however long a large file takes.
      final total = await file.length();
      final builder = BytesBuilder(copy: false);
      var readSoFar = 0;
      progress.start(_AdifStep.reading);
      await for (final chunk in file.openRead()) {
        builder.add(chunk);
        readSoFar += chunk.length;
        progress.report(_AdifStep.reading, readSoFar, total, importT.readingDetail(kb: formatNumber((readSoFar / 1024).round())));
      }
      final bytes = builder.takeBytes();
      progress.start(_AdifStep.parsing);
      log = await parseAdifLogBytesPaced(
        bytes,
        onProgress: (done, total) => progress.report(
          _AdifStep.parsing,
          done,
          total,
          importT.parsingDetail(done: formatNumber((done / 1024).round()), total: formatNumber((total / 1024).round())),
        ),
      );
      if (progress.keepsRecords) progress.start(_AdifStep.comparing);
      triage = await triageAdifFile(
        widget.services,
        bytes: bytes,
        log: log,
        filename: file.name,
        onProgress: (done, total) =>
            progress.report(_AdifStep.comparing, done, total, importT.comparingDetail(done: formatNumber(done), total: formatNumber(total))),
      );
      // A pull merges into what the level allows, but keeps no file below
      // `manage`: LoFi refuses the row of one (imports.md §5).
      if (pulled != null && !accountImportsFiles(widget.services)) triage = triage.recordingNothing();
      progress.start(_AdifStep.checking, progress: null);
      var records = triage.toPlan;
      // Under the `vault` experiment only, like the operation import's.
      final missing = progress.keepsRecords ? recordsWithoutStationCall(records) : const <AdifRecord>[];
      if (missing.isNotEmpty) {
        final byUse = (await widget.services.qsos.watchDistinctOurCalls().first).entries.toList()..sort((a, b) => b.value.compareTo(a.value));
        // Every imported contact carries a station call (imports.md §6), so
        // with no view left to ask over, the import stops.
        if (!mounted) {
          closeDialog();
          return;
        }
        // Over the import dialog, which stays up underneath: the import
        // carries on from here once the operator answers.
        final operatorCall = widget.services.settings.operatorCall;
        final call = await askAdifStationCall(
          context,
          count: missing.length,
          proposal: operatorCall.isNotEmpty ? operatorCall : (byUse.firstOrNull?.key ?? ''),
        );
        if (call == null) {
          closeDialog();
          return;
        }
        records = withStationCallWhereMissing(records, call);
        givenCall = (call: call.toUpperCase(), count: missing.length);
      }
      // Three passes — the extensions' hooks, the lookup of each other
      // station's contacts, and the matching — each a third of the bar, counted
      // in rows. Counting the lookup in callsigns would add a second unit to
      // the total, reading as more rows checked than the file holds.
      const passes = 3;
      final rowCount = records.length;
      void reportChecked(num pass, int done, int total) {
        final checked = ((pass + (total > 0 ? done / total : 1)) * rowCount / passes).floor();
        progress.report(_AdifStep.checking, checked, rowCount, importT.checkingDetail(done: formatNumber(checked), total: formatNumber(rowCount)));
      }

      final hookOutcome = await AdifImportService(
        widget.services.extensions.host,
      ).applyHooks(records, headers: log.headers, filename: file.name, onBatch: (done, total) => reportChecked(0, done, total));
      records = hookOutcome.records;
      void lookedUp(int done, int total) => reportChecked(1, done, total);
      final (live: existing, hidden: deleted) = progress.keepsRecords
          ? await widget.services.qsos.contactsNearWithHidden(contactLookups(records), window: qsoMergeWindow, onChunk: lookedUp)
          : (live: await widget.services.qsos.contactsNear(contactLookups(records), window: qsoMergeWindow, onChunk: lookedUp), hidden: const <Qso>[]);
      if (pulled != null) {
        match = await widget.services.transfers.matchPull(pulled, records);
        records = [
          for (final record in records)
            if (!match.gone.containsKey(record.number)) record,
        ];
        pulled.tag(records);
      } else {
        tagLoggerIds(widget.services, records);
      }
      final keyPins = loggerKeyPins(triage, records);
      // Threaded through to the plan the same way `adif_import_flow.dart`
      // does — dropping these silently degrades a ref-hook failure into a
      // clean-looking import with no references, indistinguishable from a
      // file that genuinely had none.
      final pinned = {...keyPins, ...match.pinned};
      final stacking = await stackingRefTypes(widget.services, const {});
      plan = await planAdifImportPaced(
        filename: file.name,
        records: records,
        existing: existing,
        deleted: deleted,
        multiRefTypes: stacking.types,
        stackingTypesUnknown: stacking.unknown,
        unusable: triage.unusable,
        pinned: pinned,
        unsent: {...loggerKeyUnsent(keyPins, records), ...match.unsent},
        unchangeable: await unchangeableTargets(widget.services.qsos, existing, pinned, fromFile: pulled == null),
        failedHooks: hookOutcome.failedHooks,
        recordsUnreachable: hookOutcome.recordsUnreachable,
        recordsWithFailedHooks: hookOutcome.recordsWithFailedHooks,
        onProgress: (share) => reportChecked(2, (share * rowCount).floor(), rowCount),
      );
      progress.finish(_AdifStep.checking);
    } catch (e, stack) {
      ErrorReportingService.report(e, stack, context: 'logsAdifImport', told: true);
      await failWith(t.failed(filename: file.name, error: ErrorReportingService.messageOf(e)));
      return;
    }
    if (!mounted) {
      closeDialog();
      return;
    }

    // Uppercased, like every other callsign path in this view — an ADIF
    // file's STATION_CALLSIGN case isn't guaranteed, and the picker's calls
    // (`watchDistinctOurCalls`) are always uppercase, so a mixed-case value
    // here would both double-count in this summary and fail to match an
    // entry in the picker after `_pickFilter` below.
    final calls = <String>{
      for (final record in log.qsos)
        if ((record.qso['our'] as Map?)?['call'] case final String call when call.isNotEmpty) call.toUpperCase(),
      ?givenCall?.call,
    }.toList()..sort();
    // Coerced through `qsoStartMillis` rather than cast directly — a JSON
    // number from `applyHooks`'s extension host can come back as a double,
    // and a raw `as int?` throws on that outside the try block above.
    final dateRange = _millisRange(log.qsos.map((record) => qsoStartMillis(record.qso)));
    final datesLabel = switch (dateRange) {
      null => null,
      (final first, final last) when _dateRangeLabel(first, last) == _dateRangeLabel(first, first) => importT.date(date: _dateRangeLabel(first, first)),
      (final first, final last) => importT.dateRange(range: _dateRangeLabel(first, last)),
    };
    final confirmed = await progress.decide((dialogContext) {
      final repeated = adifRepeatedRows(triage, plan, deletedByService: match.gone);
      final totalInFile = repeated == 0
          ? t.totalInFile(count: log.qsos.length, formatted: formatNumber(log.qsos.length))
          : t.totalInFileUnique(count: log.qsos.length - repeated, total: formatNumber(log.qsos.length), unique: formatNumber(log.qsos.length - repeated));
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(calls.isEmpty ? importT.noStationCall : importT.fileCallsigns(count: calls.length, calls: calls.join(', '))),
          if (datesLabel != null) Text(datesLabel),
          const SizedBox(height: Space.sm),
          // Three separate counts, not one combined figure — a re-import
          // of a file already fully in the log matches every record and
          // imports none of them, and "0 QSOs" on its own reads as
          // nothing in the file was recognized rather than as "nothing
          // has changed since last time."
          Text(totalInFile),
          ?adifImportedBeforeLine(dialogContext, widget.services, triage, fromFile: pulled == null, line: Text.new),
          ...adifTriageLines(dialogContext, triage, plan, deletedByService: match.gone).map(Text.new),
          if (plan.alreadyLoggedCount > 0) Text(t.alreadyLogged(count: plan.alreadyLoggedCount, formatted: formatNumber(plan.alreadyLoggedCount))),
          Text(t.willImport(count: plan.importCount, formatted: formatNumber(plan.importCount))),
          if (plan.merges.isNotEmpty) ...[
            Text(t.merging(count: plan.merges.length, formatted: formatNumber(plan.merges.length))),
            AdifMergeChanges(plan: plan),
          ],
          if (plan.mayDropReferences) Text(t.stackingTypesUnknown),
          if (plan.refusedCount > 0) ...[
            const SizedBox(height: Space.sm),
            Text(
              plan.refusedCount == 1 ? importT.skippedOne : importT.skippedOther(count: formatNumber(plan.refusedCount)),
              style: TextStyle(color: Theme.of(dialogContext).colorScheme.error),
            ),
          ],
          // Two separate sentences, not one shared count, for the same
          // reason `adif_import_flow.dart`'s summary keeps them apart:
          // nothing reaching the runtime means no references were
          // recovered at all, while one program's hook failing still
          // leaves every other hook's answer intact — the honest claim
          // for each kind of record is different.
          if (plan.recordsUnreachable > 0) ...[
            const SizedBox(height: Space.sm),
            Text(
              t.missingRefs(count: plan.recordsUnreachable, formatted: formatNumber(plan.recordsUnreachable)),
              style: Theme.of(dialogContext).textTheme.bodySmall,
            ),
          ],
          if (plan.recordsWithFailedHooks > 0) ...[
            const SizedBox(height: Space.sm),
            Text(
              t.partialRefs(
                programs: failedProgramNames(widget.services.extensions.availableExtensions, plan.failedHooks).join(', '),
                count: plan.recordsWithFailedHooks,
                formatted: formatNumber(plan.recordsWithFailedHooks),
              ),
              style: Theme.of(dialogContext).textTheme.bodySmall,
            ),
          ],
          // Truly nothing recognized — as opposed to a fully-matched
          // re-import, which still has `alreadyLoggedCount` or the lines
          // about earlier imports to say so —
          // gets the same explicit line `adif_import_flow.dart`'s
          // summary shows for the same case.
          if (plan.isEmpty && plan.refusedCount == 0 && plan.alreadyLoggedCount == 0 && adifDeletedRows(triage, plan, deletedByService: match.gone) == 0)
            Text(t.nothingToImport),
        ],
      );
      // Empty plans get no confirm action, the same way
      // `adif_import_flow.dart` handles them — nothing to write, so the
      // only thing to do is close the summary.
    }, canImport: !plan.isEmpty);
    Future<void> recordFile({required int imported}) =>
        recordAdifOutcome(widget.services, triage, plan, imported: imported, deletedByService: match.gone, keepCopy: pulled == null);

    // Asked again: the account data can change while the summary is open.
    // Closing a summary with nothing to write is going through with it too:
    // the next import of the file says it was imported before.
    if ((confirmed || plan.isEmpty) && pulled == null && !accountImportsFiles(widget.services)) {
      await failWith(t.needsAccountManage);
      return;
    }
    if (!confirmed && plan.isEmpty) await recordFile(imported: 0);
    if (!confirmed || !mounted) {
      closeDialog();
      // A pull with nothing new still reached where it reads from next.
      if (pulled != null && plan.isEmpty) await _recordPull(pulled, (added: const {}, merged: const {}), advance: _pullComplete(plan, 0));
      return;
    }

    final settled = pulled == null ? null : match.settled(plan, pulled.row.recordKey);
    var written = 0;
    final totalPlanned = plan.importCount;
    void reportWritten() => progress.report(
      _AdifStep.importing,
      written,
      totalPlanned,
      importT.importingDetail(imported: formatNumber(written), total: formatNumber(totalPlanned)),
    );
    progress.start(_AdifStep.importing);
    reportWritten();

    // Unsubscribed for the write phase, not merely paused — a large import
    // commits dozens of chunks, and each commit makes a live Drift stream
    // re-run its query and re-decode the full result set REGARDLESS of
    // whether its listener is paused (pausing only withholds delivery, not
    // the underlying work). Nothing is watching either while this view sits
    // behind the non-dismissible import dialog above, so cancel rather
    // than pause, and resubscribe once after the last chunk lands.
    final filterBeforeWrite = _filter;
    await _pauseLog();
    // Never allowed to throw — called right before the dialog cleanup on
    // every exit path (success, write failure, unmount), and a caller that
    // skipped that cleanup because THIS threw would leave the
    // non-dismissible import dialog stuck on screen with nothing able to
    // close it, and — on the write-failure path — the real error unreported
    // underneath whatever this raised instead.
    void resubscribe() {
      try {
        if (!mounted) return;
        _resumeLog(filterBeforeWrite);
      } catch (e, stack) {
        ErrorReportingService.report(e, stack, context: 'logsAdifImport:resubscribe');
      }
    }

    // `writeBatch` refuses a batch whose updates don't all share its
    // `operationUuid`, so each destination operation (or the loose bucket)
    // gets its own call — chunked, so `progress` moves as QSOs actually
    // land rather than jumping straight to done on one giant batch. Close
    // to a thousand, not something smaller: `writeBatch` compiles each chunk
    // into one `db.batch()` statement, so the per-chunk cost is now mostly
    // the transaction commit rather than per-row work, and a larger chunk
    // still leaves plenty of progress updates (tens of them) on a file large
    // enough for the chunking to matter at all. A prime, so the imported
    // count does not read as round numbers.
    const chunkSize = 887;
    // Each chunk skips `writeBatch`'s own counter refresh (`refreshCounters:
    // false`) — a large import writes the same operation across dozens of
    // chunks, and the counters only need to be right once writing to it is
    // done, not after every intermediate chunk. `refreshTouchedCounters`
    // below catches up whichever operations were actually written to, once,
    // regardless of whether the import completes or throws partway through.
    final touchedOperations = <String>{};
    ImportInFlight? mark;
    final importFile = triage.draft?.uuid;
    final linkedSource = pulled == null
        ? QsoChangeSource.import('adif', file: file.name, importFile: importFile)
        : QsoChangeSource.pull(pulled.row.recordKey, importFile: importFile);
    // A merge into another account's operation names no file: the file's
    // row is this account's alone (shared-operations.md §6.3).
    var unlinked = const <String>{};
    final unlinkedSource = pulled == null ? QsoChangeSource.import('adif', file: file.name) : QsoChangeSource.pull(pulled.row.recordKey);
    Future<void> writeChunked(String operationUuid, {List<Map<String, dynamic>> inserts = const [], List<Qso> updates = const []}) async {
      if (operationUuid.isNotEmpty) touchedOperations.add(operationUuid);
      final source = unlinked.contains(operationUuid) ? unlinkedSource : linkedSource;
      for (var i = 0; i < inserts.length; i += chunkSize) {
        final chunk = inserts.sublist(i, math.min(i + chunkSize, inserts.length));
        written += await widget.services.qsos.writeBatch(operationUuid: operationUuid, inserts: chunk, refreshCounters: false, source: source);
        reportWritten();
        mark?.progress(written);
      }
      for (var i = 0; i < updates.length; i += chunkSize) {
        final chunk = updates.sublist(i, math.min(i + chunkSize, updates.length));
        // The whole plan's bases ride along with every chunk — writeBatch
        // only consults the uuids it is writing, and without them a row
        // that moved while the summary sat open is clobbered with the stale
        // plan-time fold (see `updateBases`).
        written += await widget.services.qsos.writeBatch(
          operationUuid: operationUuid,
          updates: chunk,
          updateBases: plan.mergeBases,
          refreshCounters: false,
          source: source,
        );
        reportWritten();
        mark?.progress(written);
      }
    }

    // Same "never throws" contract as `resubscribe` above, and for the same
    // reason — one operation's counter failing to refresh must not skip the
    // dialog cleanup, or bury the write failure the catch block below exists
    // to report.
    Future<void> refreshTouchedCounters() async {
      for (final operationUuid in touchedOperations) {
        try {
          await widget.services.qsos.refreshOperationCounters(operationUuid);
        } catch (e, stack) {
          ErrorReportingService.report(e, stack, context: 'logsAdifImport:refreshCounters');
        }
      }
    }

    final mergesByOperation = <String, List<Qso>>{};
    for (final qso in plan.merges) {
      mergesByOperation.putIfAbsent(qso.operationUuid, () => []).add(qso);
    }
    // A file only: a pull cut short is fetched again by the next one.
    mark = pulled == null ? await ImportInFlight.begin(widget.services.settings.prefs, filename: file.name, total: totalPlanned) : null;
    try {
      unlinked = await widget.services.operations.outsideAccountSync(mergesByOperation.keys);
      for (final entry in mergesByOperation.entries) {
        await writeChunked(entry.key, updates: entry.value);
      }
      if (plan.additions.isNotEmpty) {
        await writeChunked('', inserts: plan.additions);
      }
    } catch (e, stack) {
      await mark?.end(failed: true);
      await refreshTouchedCounters();
      // A write that landed nothing is no import of the file.
      if (written > 0) await recordFile(imported: written);
      resubscribe();
      ErrorReportingService.report(e, stack, context: 'logsAdifImport:write', told: true);
      // `written` still reflects whatever chunks landed before the throw —
      // some of the file may already be in the log, so this states that
      // rather than reading as a clean failure the operator would retry
      // whole.
      await failWith(
        written > 0
            ? '${t.failed(filename: file.name, error: ErrorReportingService.messageOf(e))}\n\n'
                  '${importT.importingDetail(imported: formatNumber(written), total: formatNumber(totalPlanned))}'
            : t.failed(filename: file.name, error: ErrorReportingService.messageOf(e)),
      );
      return;
    }
    await mark?.end();
    await refreshTouchedCounters();
    await recordFile(imported: written);
    resubscribe();
    closeDialog();
    if (pulled != null) await _recordPull(pulled, settled!, advance: _pullComplete(plan, written));
    if (!mounted) return;
    widget.services.statusBar.setMessage(
      key: 'logsAdifImport:status',
      text: t.imported(count: written, filename: file.name, formatted: formatNumber(written)),
      dismissAfter: StatusBarService.completedDismissDelay,
    );
    // The repository counts rows actually affected, so a merge target
    // deleted while the confirm dialog was open shows up here — same
    // reconciliation `adif_import_flow.dart` does after its own write.
    if (written != plan.importCount) {
      widget.services.statusBar.showNotice(
        key: 'logsAdifImport:shortfall',
        text: t.shortfall(written: written, planned: plan.importCount),
      );
    }
    try {
      widget.services.track('adif_imported', {'count': written, 'merged': plan.merges.length, 'planned': plan.importCount, 'source': 'logs'});
    } catch (e, stack) {
      ErrorReportingService.report(e, stack, context: 'logsAdifImport:telemetry');
    }

    // The callsign with the most QSOs in the file, so a multi-callsign
    // import (e.g. a rover's log) lands the operator on the one they
    // probably came here for rather than wherever they happened to be.
    final callCounts = <String, int>{if (givenCall != null) givenCall.call: givenCall.count};
    for (final record in log.qsos) {
      if ((record.qso['our'] as Map?)?['call'] case final String call when call.isNotEmpty) {
        final upperCall = call.toUpperCase();
        callCounts[upperCall] = (callCounts[upperCall] ?? 0) + 1;
      }
    }
    String? winner;
    var winnerCount = -1;
    for (final entry in callCounts.entries) {
      if (entry.value > winnerCount) {
        winner = entry.key;
        winnerCount = entry.value;
      }
    }
    // All already shows the new QSOs, wherever they landed.
    if (winner != null && !_filter.allCalls) await _pickFilter(LogFilter(stationCall: winner));
  }

  Future<void> _showAdifNotice(String message) => showHaloDialog<void>(
    context: context,
    builder: (dialogContext) => HaloDialog(
      title: Text(context.t.adifImport.title),
      content: Text(message),
      cancel: TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: Text(context.t.common.done)),
    ),
  );
}

/// A non-dismissible progress dialog for the ADIF import's two blocking
/// phases (reading the file, writing the batch) — popped by the caller once
/// that phase's work finishes, not by anything in here. [title] and [detail]
/// are `ValueNotifier`s rather than plain fields so the SAME dialog instance
/// can carry the caller through both phases — swapping the phase title,
/// resetting the bar, and updating the running count — instead of closing
/// and reopening one dialog per phase, which reads as a flicker rather than
/// one continuous import.
///
/// [progress] is `0..1` for a real fraction (bytes read, QSOs written so
/// far) or `null` for a stretch with no comparable unit to report (parsing,
/// the extension ref-hook pass) — the bar falls back to indeterminate for
/// exactly that stretch.
class _AdifProgressDialog extends StatelessWidget {
  final ValueListenable<String> title;
  final ValueListenable<double?> progress;
  final ValueListenable<String> detail;

  const _AdifProgressDialog({required this.title, required this.progress, required this.detail});

  @override
  Widget build(BuildContext context) => PopScope(
    // `barrierDismissible: false` on the call site keeps a tap outside
    // from closing this, but only the system back button/gesture goes
    // through `PopScope` — without this, that route is the one thing
    // able to pop the dialog out from under the code driving it, which
    // then pops whatever the NEXT topmost route happens to be instead.
    canPop: false,
    child: HaloDialog(
      title: ValueListenableBuilder<String>(valueListenable: title, builder: (context, value, _) => Text(value)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ValueListenableBuilder<double?>(
            valueListenable: progress,
            builder: (context, value, _) => LinearProgressIndicator(value: value),
          ),
          const SizedBox(height: Space.lg),
          ValueListenableBuilder<String>(valueListenable: detail, builder: (context, value, _) => Text(value)),
        ],
      ),
    ),
  );
}

/// The Imports pane's pulls: a row per destination a service can pull from,
/// tapped for what changed since the last pull, or everything from its menu.
class _PullSection extends StatelessWidget {
  const _PullSection({required this.rows, required this.onPull});

  final Future<List<PullRow>> rows;
  final void Function(PullRow row, {required bool everything}) onPull;

  @override
  Widget build(BuildContext context) {
    final t = context.t.home.logs.imports;
    return FutureBuilder<List<PullRow>>(
      future: rows,
      builder: (context, snapshot) {
        final rows = snapshot.data;
        if (snapshot.hasError) {
          return ListTile(
            leading: const Icon(MdiIcons.cloudAlertOutline),
            title: Text(t.pullsUnavailable),
            subtitle: Text(ErrorReportingService.messageOf(snapshot.error!)),
          );
        }
        if (rows == null) return const LinearProgressIndicator();
        if (rows.isEmpty) return const SizedBox.shrink();
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionHeader(t.pullSection),
            for (final row in rows)
              if (row.problem case final problem?)
                ListTile(enabled: false, leading: const Icon(MdiIcons.cloudAlertOutline), title: Text(row.label), subtitle: Text(problem))
              else
                ListTile(
                  leading: const Icon(MdiIcons.cloudDownloadOutline),
                  title: Text(t.pullFrom(service: row.label, destination: row.destination!.label)),
                  subtitle: Text(switch (row.lastPulledAtMillis) {
                    final at? => t.lastPulled(date: _dateFormat.format(DateTime.fromMillisecondsSinceEpoch(at, isUtc: true))),
                    null => t.neverPulled,
                  }),
                  onTap: () => onPull(row, everything: false),
                  trailing: PopupMenuButton<bool>(
                    icon: Icon(MdiIcons.dotsVertical, semanticLabel: t.pullEverything),
                    onSelected: (everything) => onPull(row, everything: everything),
                    itemBuilder: (_) => [PopupMenuItem(value: true, child: Text(t.pullEverything))],
                  ),
                ),
          ],
        );
      },
    );
  }
}

/// The steps of a Logs-view ADIF drop, in the order they run. Each is a row
/// in [_AdifImportDialog], shown from the start so the operator sees how far
/// along the import is.
enum _AdifStep { reading, parsing, comparing, checking, importing }

enum _AdifStepStatus { waiting, running, done }

/// What [_AdifImportDialog] shows. The import drives it; the dialog only
/// draws it, and closes when the import pops it.
class _AdifImportProgress extends ChangeNotifier {
  final _status = {for (final step in _AdifStep.values) step: _AdifStepStatus.waiting};
  final _progress = <_AdifStep, double?>{};
  final _detail = <_AdifStep, String>{};

  /// The summary of what the import found, shown between checking and
  /// importing while the operator decides.
  WidgetBuilder? summary;

  /// Whether the summary offers to import: a plan with nothing to write
  /// only offers to close.
  bool canImport = false;

  /// Why the import stopped, when it failed; replaces the summary.
  String? failure;

  /// Whether the import records the file it reads (`importKeepsRecords`).
  /// Without, comparing never runs, and is not shown.
  bool keepsRecords = true;

  bool shows(_AdifStep step) => keepsRecords || step != _AdifStep.comparing;

  Completer<bool>? _decision;

  _AdifStepStatus statusOf(_AdifStep step) => _status[step]!;
  double? progressOf(_AdifStep step) => _progress[step];
  String detailOf(_AdifStep step) => _detail[step] ?? '';

  /// Starts [step], and finishes every running step before it. One that
  /// never ran stays waiting.
  void start(_AdifStep step, {double? progress = 0, String detail = ''}) {
    for (final earlier in _AdifStep.values.takeWhile((s) => s != step)) {
      if (_status[earlier] == _AdifStepStatus.running) {
        _status[earlier] = _AdifStepStatus.done;
        _progress[earlier] = 1;
      }
    }
    _status[step] = _AdifStepStatus.running;
    _progress[step] = progress;
    _detail[step] = detail;
    notifyListeners();
  }

  /// [step]'s bar, at [done] of [total] — empty until a total is known.
  void report(_AdifStep step, int done, int total, String detail) {
    _progress[step] = total > 0 ? done / total : null;
    _detail[step] = detail;
    notifyListeners();
  }

  /// Finishes [step] where it stands.
  void finish(_AdifStep step) {
    _status[step] = _AdifStepStatus.done;
    _progress[step] = 1;
    notifyListeners();
  }

  /// Shows [summary] and waits for the operator: true to import, false to
  /// close.
  Future<bool> decide(WidgetBuilder summary, {required bool canImport}) {
    this.summary = summary;
    this.canImport = canImport;
    final decision = _decision = Completer<bool>();
    notifyListeners();
    return decision.future;
  }

  /// Shows [message] in place of the summary and waits for the operator to
  /// close the dialog.
  Future<void> fail(String message) {
    failure = message;
    final decision = _decision = Completer<bool>();
    notifyListeners();
    return decision.future;
  }

  void _answer(bool value) {
    final decision = _decision;
    if (decision == null || decision.isCompleted) return;
    _decision = null;
    notifyListeners();
    decision.complete(value);
  }
}

/// The non-dismissible dialog a Logs-view ADIF drop runs in — popped by the
/// import, not by anything in here, once it is done or the operator closes
/// it from the summary.
class _AdifImportDialog extends StatelessWidget {
  final _AdifImportProgress progress;

  const _AdifImportDialog({required this.progress});

  @override
  Widget build(BuildContext context) {
    final t = context.t.adifImport;
    final importT = context.t.home.logs.import;
    return PopScope(
      // `barrierDismissible: false` on the call site keeps a tap outside
      // from closing this, but only the system back button/gesture goes
      // through `PopScope` — without this, that route is the one thing
      // able to pop the dialog out from under the code driving it, which
      // then pops whatever the NEXT topmost route happens to be instead.
      canPop: false,
      child: ListenableBuilder(
        listenable: progress,
        builder: (context, _) {
          final labels = {
            _AdifStep.reading: importT.readingTitle,
            _AdifStep.parsing: importT.parsingTitle,
            _AdifStep.comparing: importT.comparingTitle,
            _AdifStep.checking: importT.checkingTitle,
            _AdifStep.importing: importT.importingTitle,
          };
          final waiting = progress._decision != null;
          final failure = progress.failure;
          final summary = progress.summary;
          Widget row(_AdifStep step) =>
              _AdifStepRow(label: labels[step]!, status: progress.statusOf(step), progress: progress.progressOf(step), detail: progress.detailOf(step));
          return HaloDialog(
            title: Text(t.title),
            content: ConstrainedBox(
              // Wide enough that a detail line growing digit by digit does
              // not resize the dialog under the operator's eyes.
              constraints: const BoxConstraints(minWidth: 360),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final step in _AdifStep.values.takeWhile((s) => s != _AdifStep.importing).where(progress.shows)) row(step),
                  if (failure != null) ...[
                    const SizedBox(height: Space.sm),
                    Text(failure, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                    const SizedBox(height: Space.md),
                  ] else if (summary != null) ...[
                    const SizedBox(height: Space.sm),
                    summary(context),
                    const SizedBox(height: Space.md),
                  ],
                  row(_AdifStep.importing),
                ],
              ),
            ),
            actions: [if (waiting && failure == null && progress.canImport) FilledButton(onPressed: () => progress._answer(true), child: Text(t.confirm))],
            cancel: waiting
                ? TextButton(
                    onPressed: () => progress._answer(false),
                    child: Text(failure != null || !progress.canImport ? context.t.common.done : context.t.common.cancel),
                  )
                : null,
          );
        },
      ),
    );
  }
}

/// One step of the import: its name, its bar and its count. Greyed out until
/// the step starts.
class _AdifStepRow extends StatelessWidget {
  final String label;
  final _AdifStepStatus status;
  final double? progress;
  final String detail;

  const _AdifStepRow({required this.label, required this.status, required this.progress, required this.detail});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final waiting = status == _AdifStepStatus.waiting;
    return Opacity(
      opacity: waiting ? 0.38 : 1,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: Space.xs),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
                if (status == _AdifStepStatus.done) Icon(MdiIcons.check, size: 16, color: theme.colorScheme.primary),
              ],
            ),
            const SizedBox(height: Space.xs),
            LinearProgressIndicator(value: waiting ? 0 : progress),
            const SizedBox(height: Space.xs),
            // Always laid out, empty or not, so a count appearing does not
            // push the rows below it down.
            Text(detail, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
