// Copyright ©️ 2026 Robert Jackson <me@rwjblue.com>
// SPDX-License-Identifier: MPL-2.0

part of 'kenwood_driver.dart';

// SMH; out and a signed dBm reply back.
const _k4SignalExchangeBytes = 12;
const _k4TxRangeRetryMillis = 1000;
const _k4SignalRetryMillis = 3000;

/// K4 transmit meters are global. The secure owner reports received signal
/// separately so the Main and Sub levels reach only their own receivers.
mixin _K4Metering {
  EquipmentSink get _sink;
  bool get remote;
  bool get _transmitting;
  void _send(String command);

  String? _k4TxPowerRange;
  ({int forward, int swrTenths})? _k4PendingTxMeter;
  int? _k4TxRangeAskedAt;

  /// A `PCX` went unanswered for a whole retry window this transmission.
  bool _k4TxRangeRetried = false;

  /// Set from a power write made while transmitting until its own `PCX`
  /// readback: a reading taken before the radio applied the write can arrive
  /// after it, and the new range would scale it wrongly.
  bool _k4TxRangeWritten = false;
  int? _k4SignalProbeAt;
  bool _k4SignalSupported = false;

  /// What a meter that stays empty was told instead, each noted once per
  /// connection: the live behaviour is unverified, so the developer readout
  /// is where a radio that answers otherwise shows.
  final _k4MeterNotes = <String>{};

  void _noteK4Meter(String kind, String note) {
    if (_k4MeterNotes.add(kind)) _sink.reportDiagnostic(note);
  }

  void _startK4Metering() {
    _send('TM1;');
    if (!remote) _readK4Signal();
  }

  void _clearK4TxMeter() {
    _k4TxPowerRange = null;
    _k4PendingTxMeter = null;
    _k4TxRangeAskedAt = null;
    _k4TxRangeRetried = false;
    _k4TxRangeWritten = false;
  }

  /// The caller sends the write and its `PCX;` readback.
  void _noteK4PowerWrite() {
    _clearK4TxMeter();
    if (!_transmitting) return;
    _k4TxRangeWritten = true;
    _k4TxRangeAskedAt = realNowMillis();
  }

  void _resetK4Metering() {
    _clearK4TxMeter();
    _k4SignalProbeAt = null;
    _k4SignalSupported = false;
    _k4MeterNotes.clear();
  }

  /// A transmission that ends still waiting on a `PCX` asked over a retry
  /// window ago showed no power or SWR. One that ends sooner may only have
  /// been too short for the round trip.
  void _endK4Transmission() {
    if (_k4TxRangeRetried && _k4TxPowerRange == null) _noteK4Meter('PCX', 'K4 power and SWR not shown: no PCX power range while transmitting');
    _clearK4TxMeter();
  }

  void _readK4Signal() {
    // Some CAT modes do not return signed dBm. Probe at idle-state pace
    // until a signed answer proves that the receive meter is available.
    if (!_k4SignalSupported) {
      final now = realNowMillis();
      if (_k4SignalProbeAt case final asked? when now >= asked && now - asked < _k4SignalRetryMillis) return;
      _k4SignalProbeAt = now;
    }
    _send('SMH;');
  }

  void _handleK4Signal(String params) {
    switch (parseK4Signal(params)) {
      case (receiver: K4Receiver.main, :final dbm):
        _k4SignalSupported = true;
        _sink.reportMeter(RadioMeter.signalDbm, dbm);
      case null:
        _noteK4Meter('SM', 'K4 SM reply not read as dBm: "$params"');
      case _:
      // Sub's reading: a local link shows Main's.
    }
  }

  /// A legacy PC push does not say which scale TM uses. A new power write
  /// or an unkey also clears the range before the next transmit reading.
  void _readK4PowerRange() {
    if (!_transmitting) {
      if (remote) _send('PCX;');
      return;
    }
    _k4TxPowerRange = null;
    _askK4TxRange();
  }

  /// At most one `PCX;` per retry window while a transmission waits on its
  /// range: a radio that answered it with a bare `PC` would otherwise ask
  /// again for every reply.
  void _askK4TxRange() {
    final now = realNowMillis();
    if (_k4TxRangeAskedAt case final asked? when now >= asked && now - asked < _k4TxRangeRetryMillis) return;
    if (_k4TxRangeAskedAt != null) _k4TxRangeRetried = true;
    _k4TxRangeAskedAt = now;
    _send('PCX;');
  }

  void _noteK4PowerRange(String range) {
    _k4TxPowerRange = range;
    _k4TxRangeAskedAt = null;
    _k4TxRangeRetried = false;
    _k4TxRangeWritten = false;
    if (_k4PendingTxMeter case final meter?) {
      _k4PendingTxMeter = null;
      _reportK4TxMeter(meter);
    }
  }

  void _handleK4TxMeter(String params) {
    final meter = parseK4TransmitMeter(params);
    if (meter == null) return _noteK4Meter('TM', 'K4 TM reply not in the ALC, CMP, FWD, SWR layout: "$params"');
    if (_k4TxPowerRange != null) return _reportK4TxMeter(meter);

    if (!_k4TxRangeWritten) _k4PendingTxMeter = meter;
    _askK4TxRange();
  }

  void _reportK4TxMeter(({int forward, int swrTenths}) meter) {
    final watts = switch (_k4TxPowerRange) {
      'L' => meter.forward / 10,
      'H' => meter.forward,
      // The K4 reference gives no TM scale for transverter output.
      _ => null,
    };
    if (watts == null) return;
    _sink.reportMeter(RadioMeter.powerOut, watts);
    // The SWR average uses the power we just reported. Between CW elements
    // and syllables there is no RF to measure a match against.
    if (watts > 0 && meter.swrTenths >= 10) _sink.reportMeter(RadioMeter.swr, meter.swrTenths / 10);
  }
}
