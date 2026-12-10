// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Where a Flex slice is split to (docs/design/station-model.md § 5.2), and the split slices HaLo
// opened.

part of 'flexradio_driver.dart';

extension _FlexSplit on FlexRadio {
  /// Where [session]'s slice is split to (docs/design/station-model.md § 5.2): the slice holding
  /// the transmit flag when that is another of its station's slices and no session reads it — a
  /// split set up on the radio, as SmartSDR's SPLIT makes one. The flag on a slice a session reads
  /// is SO2R, never a split. Null while simplex. A split slice HaLo opened counts whichever station
  /// holds it, but only for the session that opened it.
  int? _splitSliceOf(FlexRadioSession session) {
    final holder = _slices[session.slice];
    if (holder == null || holder.tx == true) return null;
    for (final MapEntry(:key, :value) in _slices.entries) {
      bool held(FlexRadioSession other) => other.slice == key || (!identical(other, session) && other._openedSplitSlice == key);
      if (value.tx != true || key == session.slice || _sessions.any(held)) continue;
      if (value.clientHandle == holder.clientHandle || key == session._openedSplitSlice) return key;
    }
    return null;
  }

  /// Closed from SmartSDR (`in_use=0` as FlexLib reads it, or `removed`), a split slice HaLo
  /// opened is no longer its: kept by index, another station's slice opened there later would be
  /// taken for this split, and closed with it.
  void _splitSliceClosed(int index) {
    for (final session in _sessions) {
      if (session._openedSplitSlice == index) session._openedSplitSlice = null;
    }
  }
}
