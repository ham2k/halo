// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'settings_service.dart';

/// Split's one setting (docs/design/logging-fields.md § Split), in the Radio group.
extension SplitSettings on SettingsService {
  /// Split's tuning: false, Normal, a tune moves where the station transmits; true, Running, where
  /// it listens (`RadioService.splitRunning`).
  bool get splitRunning => settingValue(SettingsService.radioGroup, 'splitRunning') == true;
  Future<void> setSplitRunning(bool running) => setSettingValue(SettingsService.radioGroup, 'splitRunning', running);
}
