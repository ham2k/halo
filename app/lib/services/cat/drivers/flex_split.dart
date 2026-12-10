// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Where a Flex slice is split to (docs/design/station-model.md § 5.2), and the split slices HaLo
// opened.

part of 'flexradio_driver.dart';

extension _FlexSplit on FlexRadio {
  /// Where [session]'s slice is split to (docs/design/station-model.md § 5.2): the slice holding
  /// the transmit flag when that is another of its station's slices and no other set's — a split
  /// set up on the radio, as SmartSDR's SPLIT makes one, or one HaLo opened. A split slice HaLo
  /// opened counts whichever station holds it, but only for the session that opened it; one the
  /// radio has goes to the session on its panadapter, as SmartSDR opens it there, when another is
  /// on that panadapter too — whichever session took it first, so a set attaching later, or a
  /// slice described before the panadapter it shares, still finds its own split.
  ///
  /// The flag on another set's slice is SO2R, and moves with each transmission: this session stays
  /// split to where it was ([FlexRadioSession._splitSlice]) until the flag comes back, and so it
  /// does while no slice says it holds the flag, between one slice letting it go and the next
  /// taking it. Null while simplex.
  int? _splitSliceOf(FlexRadioSession session) {
    final holder = _slices[session.slice];
    if (holder == null || holder.tx == true) return null;
    int? theirs;
    for (final MapEntry(:key, :value) in _slices.entries) {
      if (value.tx != true || key == session.slice) continue;
      if (key == session._openedSplitSlice) return key;
      bool readOrOpened(FlexRadioSession other) => !identical(other, session) && (other.slice == key || other._openedSplitSlice == key);
      bool onItsPan(FlexRadioSession other) => !identical(other, session) && other.slice >= 0 && _slices[other.slice]?.pan == value.pan;
      if (!_sessions.any(readOrOpened)) {
        if (value.clientHandle != holder.clientHandle) continue;
        if (value.pan == holder.pan || !_sessions.any(onItsPan)) return key;
      }
      theirs = key;
      break;
    }
    final kept = session._splitSlice ?? session._openedSplitSlice;
    return kept != null && kept != theirs && _slices.containsKey(kept) && !_anotherSets(kept, session) ? kept : null;
  }

  /// Whether [index] is another set's than [session]'s: a slice another session reads, or one it is
  /// split to.
  bool _anotherSets(int index, FlexRadioSession session) =>
      _sessions.any((other) => !identical(other, session) && (other.slice == index || other._openedSplitSlice == index || other._splitSlice == index));

  /// Closed from SmartSDR (`in_use=0` as FlexLib reads it, or `removed`), a split slice HaLo
  /// opened is no longer its: kept by index, another station's slice opened there later would be
  /// taken for this split, and closed with it.
  void _splitSliceClosed(int index) {
    for (final session in _sessions) {
      if (session._openedSplitSlice == index) session._openedSplitSlice = null;
      if (session._splitSlice == index) session._splitSlice = null;
    }
  }
}
