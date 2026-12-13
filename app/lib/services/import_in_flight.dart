// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Logs view's ADIF import of a file, which writes in chunks and which a
// quit cuts short. The quit waits for the chunk in flight
// (services/app_exit.dart), so nothing written is lost; what is lost is the
// rest of the file. A desktop quit asks first ([confirmQuitDuringImport]);
// every quit, asked or not, leaves the mark behind, and the next start says
// the import did not finish. An operation's import is one transaction of at
// most `maxOperationImportRecords`, which the drain finishes or rolls back
// whole, and the unclean-quit notice already tells of the latter.

import 'dart:async';
import 'dart:convert';

import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/navigation.dart' show navigatorKey;
import 'error_policy.dart';
import 'error_reporting_service.dart';
import 'status_bar_service.dart';

const unfinishedImportKey = 'import:unfinished';
const unfinishedImportNoticeKey = 'import:unfinished';

class ImportInFlight {
  ImportInFlight._(this._prefs, this.filename, this.total);

  /// The import writing now, if any. One at a time: imports refuse to start
  /// beside another (`adifImportInFlight`).
  static ImportInFlight? current;

  final SharedPreferences _prefs;
  final String filename;
  final int total;

  /// How many have landed, for the quit question; null once the import ends.
  final written = ValueNotifier<int?>(0);

  /// Marks an import as started, in memory for the quit to ask about and in
  /// preferences for the next start to find. Not how far it gets: the chunk
  /// a quit lets finish lands after the last moment anything can be saved.
  static Future<ImportInFlight> begin(SharedPreferences prefs, {required String filename, required int total}) async {
    final import = current = ImportInFlight._(prefs, filename, total);
    try {
      await prefs.setString(unfinishedImportKey, jsonEncode({'file': filename, 'total': total}));
    } catch (e, st) {
      // Costs the next start's notice, never the import.
      ErrorReportingService.report(e, st, context: 'import:unfinished-mark');
    }
    return import;
  }

  void progress(int written) => this.written.value = written;

  /// The import is over. A failure tells the operator itself, so the mark
  /// goes — unless the failure is the quit closing the database under it,
  /// which is the cut-short import the mark is there to tell of.
  Future<void> end({bool failed = false}) async {
    if (failed && ErrorPolicy.appIsExiting) return;
    if (identical(current, this)) current = null;
    written.value = null;
    try {
      await _prefs.remove(unfinishedImportKey);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'import:unfinished-clear');
    }
  }
}

Future<bool>? _asking;

/// Asks whether to quit while an import is writing. True to quit: no import
/// is running, there is nowhere to ask, the operator chose to, or the import
/// ended while the question was up. A second quit while it is up gets the
/// same answer rather than a second dialog.
Future<bool> confirmQuitDuringImport() => _asking ??= _ask().whenComplete(() => _asking = null);

Future<bool> _ask() async {
  final import = ImportInFlight.current;
  final context = navigatorKey.currentContext;
  if (import == null || context == null || !context.mounted) return true;
  final t = context.t.notices;
  final quit = await showHaloDialog<bool>(
    context: context,
    builder: (dialogContext) => HaloDialog(
      title: Text(t.quitDuringImportTitle),
      content: ValueListenableBuilder<int?>(
        valueListenable: import.written,
        builder: (context, written, _) {
          if (written == null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (dialogContext.mounted) Navigator.of(dialogContext).pop(true);
            });
            return const SizedBox.shrink();
          }
          return Text(t.quitDuringImport(filename: import.filename, written: formatNumber(written), total: formatNumber(import.total)));
        },
      ),
      actions: [TextButton(onPressed: () => Navigator.of(dialogContext).pop(true), child: Text(t.quitDuringImportQuit))],
      cancel: FilledButton(onPressed: () => Navigator.of(dialogContext).pop(false), child: Text(t.quitDuringImportKeep)),
    ),
  );
  return quit ?? false;
}

/// The import the last run did not finish, forgotten as it is read.
@visibleForTesting
({String file, int total})? takeUnfinishedImport(SharedPreferences prefs) {
  final raw = prefs.getString(unfinishedImportKey);
  if (raw == null) return null;
  try {
    unawaited(prefs.remove(unfinishedImportKey));
    final json = jsonDecode(raw) as Map<String, dynamic>;
    return (file: json['file'] as String, total: json['total'] as int);
  } catch (e, st) {
    ErrorReportingService.report(e, st, context: 'import:unfinished-read');
    return null;
  }
}

void showUnfinishedImportNotice(SharedPreferences prefs, StatusBarService statusBar) {
  final unfinished = takeUnfinishedImport(prefs);
  if (unfinished == null) return;
  statusBar.showNotice(
    key: unfinishedImportNoticeKey,
    icon: 'database-alert',
    title: t.notices.unfinishedImportTitle,
    text: t.notices.unfinishedImport(filename: unfinished.file, total: formatNumber(unfinished.total)),
    persist: false,
  );
}
