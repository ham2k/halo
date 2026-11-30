// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

/// Raised when a section of the spots list finds itself holding rows its
/// layout never placed — most likely the viewport giving up on a layout the
/// list was still correcting. The list recovers by itself where it can (it
/// paints nothing and takes no taps for that frame, and asks for another
/// layout); what this carries is the list's state, to find the path that
/// leaves it there. Raised the first time in a session, and again if a
/// section is still stranded after several layouts in a row.
///
/// Its rule is `spot-rows-unplaced`, at `report`: uploaded, never noticed.
class SpotRowsUnplaced implements Exception {
  /// The list's state, already worded for the report.
  final String detail;

  const SpotRowsUnplaced(this.detail);

  @override
  String toString() => 'SpotRowsUnplaced: $detail';
}
