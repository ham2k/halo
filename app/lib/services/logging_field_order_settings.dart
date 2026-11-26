// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'settings_service.dart';

/// Which of a logging row's fields come first, ours or theirs
/// ([LoggingFieldOrderSettings.loggingFieldOrder]): always ours (Sent, our
/// serial), always theirs, or ours while running and theirs while searching
/// and pouncing (logging-fields.md § Moving between the main fields).
enum LoggingFieldOrder { oursFirst, theirsFirst, byStyle }

/// Swap Logging Fields as a setting, kept out of settings_service.dart, which
/// is over its size budget.
extension LoggingFieldOrderSettings on SettingsService {
  /// Reaches the logging row, its keyboard order, the QSO list and the More
  /// pane — see `docs/design/logging-fields.md`, whose focus rules it bends.
  /// An operator who never set it gets what they chose for `switchSentRcvd`,
  /// the reports-only setting it stands in for. Its own key, never that
  /// one's: a build that reads `switchSentRcvd` as a bool must not meet a
  /// string there.
  ///
  /// By style reads as ours first while no style is tracked
  /// ([opStyleTracking] never), where it could not move anything: the
  /// setting offers it only alongside tracking, and shows what the row does.
  /// The stored choice stays, for tracking turned back on.
  LoggingFieldOrder get loggingFieldOrder {
    final value = settingValue(SettingsService.loggingGroup, 'swapLoggingFields');
    final order = LoggingFieldOrder.values.firstWhere(
      (e) => e.name == value,
      orElse: () =>
          (settingValue(SettingsService.loggingGroup, 'switchSentRcvd') as bool? ?? false) ? LoggingFieldOrder.theirsFirst : LoggingFieldOrder.oursFirst,
    );
    return order == LoggingFieldOrder.byStyle && opStyleTracking == OpStyleTracking.never ? LoggingFieldOrder.oursFirst : order;
  }
}
