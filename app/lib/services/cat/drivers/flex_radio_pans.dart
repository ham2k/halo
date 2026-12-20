// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A FlexRadio connection's pans: the one record of them every slice's scope
// reads, the subscription that keeps it current, the IQ streams drawn from
// them, and their waterfalls slowed — docs/design/cat.md § Flex: mirrored
// through DAX IQ, § Flex: the radio's FFT on HaLo's own station.

part of 'flexradio_driver.dart';

mixin _FlexRadioPans {
  List<FlexRadioSession> get _sessions;
  bool get _handshakeDone;
  int _sendCommand(String command, {void Function(int code, String body)? onReply});

  /// A change HaLo made to [pan] that the radio accepted, told to every
  /// scope as a status would be ([FlexPanSpectrum.accepted]).
  void _panAccepted(String pan, Map<String, String> fields) {
    for (final session in _sessions) {
      session._scopes.panStatus(pan, fields);
    }
  }

  /// The DAX IQ streams of the connection's pans, one a pan whatever number
  /// of its slices' scopes draw it (flex_dax_iq.dart).
  late final _daxIq = FlexDaxIq(send: _sendForSpectrum, pans: _pans);

  /// Whether `sub pan all` has gone out on this connection.
  bool _panSubscribed = false;

  /// A tune this connection made can move a pan — the radio recentres one
  /// whose slice leaves it, on a FLEX-6600 4.3.16 — and the radio tells the
  /// client that made the change nothing of it, so every sweep after would be
  /// drawn where the pan was. Asked again, `sub pan all` describes each pan
  /// in full before it answers (captured the same way). Once a tuning
  /// settles, not per step of a knob.
  static const _panRereadAfter = Duration(milliseconds: 300);
  Timer? _panReread;

  void _rereadPans() {
    if (!_panSubscribed) return;
    _panReread?.cancel();
    _panReread = Timer(_panRereadAfter, () {
      _panReread = null;
      if (_handshakeDone) _sendCommand('sub pan all');
    });
  }

  /// Every pan as the radio has described it, with the changes HaLo made
  /// that the radio took: the one record every slice's scope on this
  /// connection reads, merged here alone. The radio describes a pan in full
  /// once per subscription, sends only its changes after, and sends the
  /// client that made a change nothing, so a scope kept to what it heard
  /// itself misses all three.
  final _pans = <String, Map<String, String>>{};

  /// A slice's spectrum's commands. The pan subscription is the
  /// connection's: sent for the first slice wanting a display, and kept for
  /// the connection's life. Withdrawn, the radio says nothing of a pan's
  /// changes until a new one describes it again, and a scope started
  /// meanwhile, or as the two cross, acts on what the record last said.
  int _sendForSpectrum(String command, {void Function(int code, String body)? onReply}) {
    if (command == 'sub pan all') {
      if (_panSubscribed) return 0;
      _panSubscribed = true;
    }
    return _sendCommand(command, onReply: onReply);
  }

  /// The pan records whose waterfall has been asked to slow down: kept on
  /// the record, as a pan the radio removes and makes again under the same
  /// ids comes with a new record, at full speed.
  final _slowedWaterfalls = Expando<bool>();

  /// Each of this connection's pans carries a waterfall whose tiles HaLo
  /// never reads (it draws its waterfall from the sweeps), at a few hundred
  /// KiB/s for three pans: more than a VPN tunnel spares. The radio has no
  /// way to stop them, and `line_duration` is a speed, 1 its slowest (about
  /// a line a second), not a period. Another station's pan is left alone:
  /// its waterfall is what that station shows.
  void _slowWaterfall(String pan, String? handle) {
    final status = _pans[pan], waterfall = status?['waterfall']?.toLowerCase();
    if (status == null || waterfall == null || handle == null || status['client_handle']?.toLowerCase() != handle) return;
    if (_slowedWaterfalls[status] == true) return;
    _slowedWaterfalls[status] = true;
    _sendCommand(
      'display panafall set $waterfall line_duration=1',
      onReply: (code, body) {
        if (code != 0) debugPrint('[cat] flex: the radio refused to slow waterfall $waterfall: 0x${code.toRadixString(16)} $body');
      },
    );
  }
}
