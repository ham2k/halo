// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The phone and CW default reports, which must be a valid report in digits:
// a default is copied into the log as it stands, and a log records 599, never
// how it was keyed (docs/design/logging-fields.md). SettingsService's getters
// read them clean; this keeps what is stored clean too.

import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart';

import '../settings_service.dart';

/// The default-report settings that must hold a valid report, each with a
/// mode of the band it stands for.
const Map<String, String> checkedDefaultReports = {'defaultReport': 'SSB', 'defaultReportCW': 'CW'};

extension DefaultReportsMigration on SettingsService {
  /// Rewrites each stored phone and CW default report as its getter already
  /// reads it: cut numbers as digits (`5NN` → `599`), and a value that is no
  /// report at all cleared, back to the standard one. Run at every start, so
  /// one synced in from an app that does not check them is put right too; a
  /// setting that is already clean is not written.
  Future<void> migrateDefaultReports() async {
    for (final MapEntry(key: key, value: mode) in checkedDefaultReports.entries) {
      final stored = ((settingValue(SettingsService.loggingGroup, key) as String?) ?? '').trim();
      if (stored.isEmpty) continue;
      final clean = cleanDefaultRST(stored, mode);
      if (clean == stored) continue;
      // Said in the log, so a default that changed under the operator can be
      // traced from Copy details.
      debugPrint('[settings] $key "$stored" ${clean.isEmpty ? 'is no report; cleared to the standard one' : 'is now "$clean"'}');
      await setSettingValue(SettingsService.loggingGroup, key, clean);
    }
  }
}
