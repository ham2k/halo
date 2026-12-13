// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Where a Flex slice is split to (docs/design/station-model.md § 5.2): the split slices HaLo
// opened.

part of 'flexradio_driver.dart';

extension _FlexSplit on FlexRadio {
  /// Where [session]'s slice is split to (docs/design/station-model.md § 5.2): the slice this app
  /// opened for its split, while that slice is open, no other set reads it, and it holds the
  /// transmit flag or the other SO2R set does. Null while simplex, and while the station's flag is on
  /// any other slice: the radio transmits there, not on the split.
  ///
  /// Only a split this app made: the radio marks no slice as another's split, and SmartSDR's SPLIT
  /// is only a slice opened on the same panadapter that takes the flag — on the wire, the same as
  /// a second slice the operator opened and transmits on. Read from the flag, every second slice of
  /// a station would be a split, and under SO2R the other set's slice is one.
  ///
  /// Under SO2R the other set's transmission takes the flag, and this set stays split all the same.
  /// So does a moment with the flag on no slice of the station: the radio clears the old slice's
  /// before it sets the new one's, and read as simplex there, the set's transmit frequency and
  /// split audio would drop at every handoff. Another station's flag is that station's own.
  int? _splitSliceOf(FlexRadioSession session) {
    final opened = session._liveSplitSlice;
    if (opened == null) return null;
    final station = _slices[session.slice]?.clientHandle;
    final flags = [
      for (final MapEntry(:key, :value) in _slices.entries)
        if (value.tx == true && (key == opened || value.clientHandle == station)) key,
    ];
    if (flags.isEmpty || flags.contains(opened)) return opened;
    return flags.any((index) => _anotherSets(index, session)) ? opened : null;
  }

  /// Whether [index] is a slice one of the app's sets opened for its split.
  bool _isSplitSlice(int index) => _appSessions.any((session) => session._openedSplitSlice == index);

  /// Whether [index] is another set's than [session]'s: a slice another session reads, or one it is
  /// split to.
  bool _anotherSets(int index, FlexRadioSession session) =>
      _appSessions.any((other) => !identical(other, session) && (other.slice == index || other._openedSplitSlice == index));

  /// Every set of the app's on this radio, on whichever of its connections: one station's slice
  /// picked by number rides a connection apart from the station's own slice, and read from one
  /// connection alone, two sets of one station would each keep the flag where it is and both be
  /// on the air.
  Iterable<FlexRadioSession> get _appSessions => _sameRadio.expand((radio) => radio._sessions);

  /// Whether the transmit flag is on another of the app's sets on this radio: a slice another
  /// session reads, or one it is split to.
  ///
  /// Each station has a transmit slice of its own: a flag on another station's slice is that
  /// station's, and not one to move.
  bool _txOnAnotherSlice(FlexRadioSession session) {
    final holder = _slices[session.slice];
    if (holder?.tx == true) return false;
    return _slices.entries.any(
      (e) =>
          e.value.tx == true &&
          (e.value.clientHandle == holder?.clientHandle || _appSessions.any((other) => other._openedSplitSlice == e.key)) &&
          _anotherSets(e.key, session),
    );
  }

  /// A set attaching or leaving changes which slices are another set's, for every set of the app's
  /// on this radio: which is on the air, and which split slice is still a set's own.
  void _reportOnAirEverywhere() {
    for (final session in _appSessions.toList()) {
      session._reportOnAir();
      session._reportSplit();
      session._updateSplitAudio();
    }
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
