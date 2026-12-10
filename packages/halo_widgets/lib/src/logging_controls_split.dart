// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A split entry's two Radio controls (docs/design/logging-fields.md § Split):
// the transmit side, what the entry logs as its own frequency, and the receive
// side, the panel's own Radio control. They are named A and B after the
// radio's own VFOs, receive on A unless the radio listens on B. One set of logging fields
// between them, unlike SO2R's sets A and B.

part of 'logging_controls.dart';

/// The transmit side of [_radio], as the store the B control reads and
/// writes: its frequency is [RadioControlModel.txFreq], or the receive one
/// when not split, and a write moves where the entry transmits. The mode is
/// one for both sides.
class _TransmitSide implements VfoStore {
  _TransmitSide(this._radio);

  final RadioControlModel _radio;

  @override
  Vfo get vfoA {
    final freq = _radio.txFreq ?? _radio.freq;
    return Vfo(freq: freq, band: freq == null ? _radio.band : bandForFrequency(freq), mode: _radio.mode);
  }

  @override
  void setVfo(
    String key, {
    double? freq,
    String? band,
    String? mode,
    num? power,
    double? txFreq,
    bool clearFreq = false,
    bool clearPower = false,
    bool clearTxFreq = false,
  }) {
    if (freq ?? txFreq case final tx?) _radio.setTransmitFrequency(tx);
    if (mode != null && mode != _radio.mode) _radio.setMode(mode);
  }
}

/// Each panel's B control, made the first time the entry is split.
final _transmitControls = Expando<RadioControlModel>();

extension _Split on _LoggingControlsState {
  /// Whether the strip shows the entry's Radio control as two, A and B. Not
  /// under SO2R, whose two controls are already a set's each.
  bool get _splitShownApart => _radio.txFreq != null && widget.so2r == null;

  /// The B control: where the entry transmits, read from and written to the
  /// panel's own Radio control ([_TransmitSide]). It follows that control
  /// whenever it moves, but not while the operator types in it.
  RadioControlModel get _radioM => _transmitControls[this] ??= _makeTransmitControl();

  RadioControlModel _makeTransmitControl() {
    final side = _TransmitSide(_radio);
    final model = RadioControlModel(
      config: () => (radio: widget.radio.withStore(side), powerInPlay: () => false, editingQso: widget.session.editingQso),
      draft: _draft,
      onRescore: _lookup.scheduleScore,
    );
    _draft.populate(model.seedFromVfo);
    model.bind();
    void follow() {
      if (model.isDisposed || model.freqFocus.hasFocus) return;
      _draft.populate(model.seedFromVfo);
    }

    _radio.addListener(follow);
    // As the receive side's field: leaving it, or Enter, sends what was typed now, ahead of the
    // debounce and of [follow] seeding the field back from the VFO.
    model.freqFocus.addListener(() => model.onFreqFocusChanged(hasFocus: model.freqFocus.hasFocus));
    // Editing a contact, the field is the contact's: nothing reaches the VFO, so the change is
    // taken here, as typed.
    model.freqController.addListener(() {
      if (widget.session.editingQso == null || _draft.isPopulating || !model.freqFocus.hasFocus) return;
      if (model.freq case final tx?) _radio.txFreq = tx;
    });
    model.addListener(_onModelChanged);
    return model;
  }

  /// The receive (`radio`) and transmit (`radioM`) controls' specs, named and ordered by the
  /// radio's VFOs: A, its first, always first. A radio listening on B ([Vfo.listensOnB], a split
  /// reversed at its front panel) has the transmit side on A. A contact being edited has no radio
  /// behind it, and reads as A listening.
  List<SecondaryControlSpec> _splitRadioSpecs(SecondaryControlSpec Function(RadioControlModel model, String key) spec) {
    final reversed = widget.session.editingQso == null && widget.radio.radioService?.vfoA.listensOnB == true;
    final receive = _labelled(reversed ? 'B' : 'A', spec(_radio, 'radio'));
    final transmit = _labelled(reversed ? 'A' : 'B', spec(_radioM, 'radioM'));
    return reversed ? [transmit, receive] : [receive, transmit];
  }

  SecondaryControlSpec _labelled(String label, SecondaryControlSpec spec) => spec.copyWith(
    summary: '$label ${spec.summary}',
    summaryParts: spec.summaryParts == null ? null : [(text: '$label ', color: null), ...spec.summaryParts!],
  );

  /// Runs [action] on the B control, once one has been made: wherever the receive side's pending
  /// push is flushed, settled or dropped, the transmit side's is too, or a frequency typed into B
  /// just before logging misses the contact.
  void _onTransmitControl(void Function(RadioControlModel model) action) {
    if (_transmitControls[this] case final model? when !model.isDisposed) action(model);
  }

  void _disposeTransmitControl() => _transmitControls[this]?.dispose();
}
