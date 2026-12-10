// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Split on the Kenwood line and the Elecraft K3 and K4: the transmitter on
// the VFO the radio does not listen on (docs/design/station-model.md § 5.2).
// `IF` says whether it is split, and `FA`/`FB` where that other VFO is.

part of 'kenwood_driver.dart';

mixin _KenwoodSplit {
  void _send(String command);
  void _report(VfoReading reading);

  /// Where the last `IF` packet said the radio is operating, which decides
  /// whose frequency an `FA` or `FB` answer is. The poll asks `FA;` on every
  /// radio, and on one operating on VFO B (a QMX switched to it, say) that
  /// answer is the VFO the operator is not on: reported, the frequency
  /// alternates between the two on every poll, and each alternation is a QSY
  /// that wipes the entry being typed. Null until an `IF` has said, or on a
  /// layout not known well enough to read it — `FA` is believed then, as it
  /// always was.
  KenwoodVfo? _vfo;

  /// The split as the last `IF` said, and where the other VFO was last read.
  bool? _split;
  double? _otherVfoKHz;

  /// The VFO the radio does not listen on: the transmitter's while split.
  bool get _otherIsB => _vfo != KenwoodVfo.b;

  /// [reading], from an `IF` packet, with what that packet said of split and of the VFO the radio
  /// listens on. Asks where the other VFO is when the radio has just gone split, so the transmit
  /// frequency is not left to the next poll.
  VfoReading _withInfoSplit(VfoReading reading, bool? split) {
    final listensOnB = _vfo == null ? null : _vfo == KenwoodVfo.b;
    if (split == null) return VfoReading(freqKHz: reading.freqKHz, mode: reading.mode, listensOnB: listensOnB);
    final went = split && _split != true;
    _split = split;
    if (went) _send(_otherIsB ? 'FB;' : 'FA;');
    return VfoReading(freqKHz: reading.freqKHz, mode: reading.mode, split: split, txFreqKHz: split ? _otherVfoKHz : null, listensOnB: listensOnB);
  }

  /// An `FA` or `FB` answer for the VFO the radio does not listen on.
  void _otherVfoAnswered(double freqKHz) {
    _otherVfoKHz = freqKHz;
    if (_split == true) _report(VfoReading(split: true, txFreqKHz: freqKHz));
  }

  /// Asked with each poll while split: the other VFO moves at the radio's own knob too.
  void _requestOtherVfo() {
    if (_split == true) _send(_otherIsB ? 'FB;' : 'FA;');
  }

  bool get isK4;
  bool get k3;

  /// The K3 and K4 set VFO B's mode with `MD$` and `DT$`; the Kenwood line has no command for the
  /// VFO it does not listen on.
  void setSplitMode(String mode) {
    if (!(isK4 || k3) || !_otherIsB) return;
    if (buildK4SetModeCommand(mode) case final command?) _send(command.replaceAll('MD', r'MD$').replaceAll('DT', r'DT$'));
  }

  /// The other VFO to [txFreqKHz], then the transmitter onto it; off, the transmitter back on the
  /// VFO the radio listens on.
  void setSplit(double? txFreqKHz) {
    if (txFreqKHz != null) {
      // Taken as where the other VFO is: the split flag's read-back, answered before the other VFO
      // is read again, would report the old one and move the app's transmit side back.
      _otherVfoKHz = txFreqKHz;
      _send(buildKenwoodSetFrequencyCommand((txFreqKHz * 1000).round(), vfoB: _otherIsB));
    }
    _send(buildKenwoodSetTxVfoCommand(vfoB: txFreqKHz != null ? _otherIsB : !_otherIsB));
    _send('IF;');
  }
}
