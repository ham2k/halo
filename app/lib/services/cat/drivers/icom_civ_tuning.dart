// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Tuning over CI-V: the frequency the radio listens on, and split — the
// transmitter on the VFO the radio does not listen on
// (docs/design/station-model.md § 5.2). 0x0F says and sets whether it is
// split, and 0x25 sub-command 0x01 reads and sets that other VFO's frequency
// — the IC-7300, IC-705, IC-9700, IC-7610 and later. An older radio refuses
// 0x25, and is shown split without where it transmits.

part of 'icom_civ_driver.dart';

/// Reads or sets split: no data reads, 0x00 or 0x01 sets off or on.
const civSplitCommand = 0x0F;

/// Reads or sets a VFO's frequency by sub-command: 0x00 the one the radio
/// listens on, 0x01 the other.
const civVfoFrequencyCommand = 0x25;
const civOtherVfo = 0x01;

mixin _CivTuning {
  EquipmentSink get _sink;
  int get radioAddress;
  int get controllerAddress;
  void _send(List<int> frame);
  void _poll(List<int> frame);
  void _noteFrequency(int freqHz);

  /// The filter the radio's last mode answer carried ([IcomCivSession]'s `_filterByMode`).
  int? _lastFilter;

  /// Read back behind the set, sent not polled as [readBack] is: no tune commanded over CI-V is
  /// announced, and the next poll is seconds away.
  void setFrequency(double freqKHz) {
    final freqHz = (freqKHz * 1000).round();
    _send(buildSetFrequencyFrame(to: radioAddress, from: controllerAddress, freqHz: freqHz));
    _send(buildReadFrequencyFrame(to: radioAddress, from: controllerAddress));
    _noteFrequency(freqHz);
  }

  late final _splitSupport = OptionalRead(_sink, 'radio has no split read (0x0F refused or unanswered); not asked again', onGiveUp: () {});
  late final _otherVfoSupport = OptionalRead(
    _sink,
    'radio has no other-VFO frequency (0x25 0x01 refused or unanswered); a split is shown without where it transmits',
    onGiveUp: () {},
  );
  late final List<int> _splitRead = buildCivFrame(to: radioAddress, from: controllerAddress, command: civSplitCommand);
  late final List<int> _otherVfoRead = buildCivFrame(to: radioAddress, from: controllerAddress, command: civVfoFrequencyCommand, data: [civOtherVfo]);

  /// The split as the radio last said, and where its other VFO was last read.
  bool? _split;
  double? _otherVfoKHz;

  /// On the state poll: CI-V announces no split change. The other VFO only while split.
  void _requestSplit() {
    if (_splitSupport.available) _poll(_splitRead);
    if (_split == true && _otherVfoSupport.available) _poll(_otherVfoRead);
  }

  OptionalRead? _splitReadFor(List<int> frame) => listEquals(frame, _splitRead)
      ? _splitSupport
      : listEquals(frame, _otherVfoRead)
      ? _otherVfoSupport
      : null;

  /// A 0x0F answer: 0x00 simplex, 0x01 split. The duplex codes a VHF radio answers with (0x10 to
  /// 0x12) are a repeater shift, not a split, and say nothing about one.
  void _splitAnswered(List<int> data) {
    if (data.length != 1) return;
    final split = switch (data[0]) {
      0x00 => false,
      0x01 => true,
      _ => null,
    };
    if (split == null) return;
    final went = split && _split != true;
    _split = split;
    if (went && _otherVfoSupport.available) _send(_otherVfoRead);
    _sink.report(VfoReading(split: split, txFreqKHz: split ? _otherVfoKHz : null));
  }

  /// A 0x25 answer for the other VFO.
  void _otherVfoAnswered(List<int> data) {
    if (data.length < 2 || data[0] != civOtherVfo) return;
    final hz = decodeBcdFrequency(data.sublist(1));
    if (hz == null) return;
    _otherVfoKHz = hz / 1000;
    if (_split == true) _sink.report(VfoReading(split: true, txFreqKHz: _otherVfoKHz));
  }

  /// 0x26 sub-command 0x01: the other VFO's mode, its DATA submode and filter, on the radios that
  /// read it with 0x25 — the same generation of CI-V.
  void setSplitMode(String mode) {
    if (!_otherVfoSupport.available) return;
    final dataBase = dataModeBases[mode.toUpperCase()];
    final code = civCodeForModeName(dataBase ?? mode);
    if (code == null) return;
    _send(buildCivFrame(to: radioAddress, from: controllerAddress, command: 0x26, data: [civOtherVfo, code, dataBase == null ? 0 : 1, _lastFilter ?? 0x01]));
  }

  /// The other VFO to [txFreqKHz], then split on; off, split alone. Read back behind, as a tune
  /// is: nothing set over CI-V is announced.
  void setSplit(double? txFreqKHz) {
    if (txFreqKHz != null && _otherVfoSupport.available) {
      // Taken as where the other VFO is: the split flag's read-back, answered before the other VFO
      // is read again, would report the old one and move the app's transmit side back.
      _otherVfoKHz = txFreqKHz;
      _send(
        buildCivFrame(
          to: radioAddress,
          from: controllerAddress,
          command: civVfoFrequencyCommand,
          data: [civOtherVfo, ...encodeBcdFrequency((txFreqKHz * 1000).round())],
        ),
      );
    }
    _send(buildCivFrame(to: radioAddress, from: controllerAddress, command: civSplitCommand, data: [txFreqKHz == null ? 0x00 : 0x01]));
    _send(_splitRead);
  }
}
