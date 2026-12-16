// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Signals pane's spots (docs/design/modems.md § The app): the stations
// the modem it shows hears calling CQ. The modems spot nothing themselves;
// the pane is what puts what it reads on the board, as an extension reading
// a modem would.

import 'dart:async';

import 'package:halo_core/halo_core.dart' show bandForFrequency, looksLikeCallsign, nowMillis, realNowMillis;
import 'package:halo_i18n/halo_i18n.dart';

import '../spots_service.dart';
import 'modem_service.dart';

/// How long a station's CQ stays on the board after it was last heard
/// calling.
const kDecodedCqKept = Duration(minutes: 10);

/// How often a station still calling has its spot renewed.
const _respotEvery = Duration(minutes: 1);

/// The words a CW or RTTY CQ carries between `CQ` and the call.
const _cqWords = {'CQ', 'DE', 'TEST', 'DX', 'POTA', 'SOTA', 'WWFF', 'NA', 'EU'};

/// The call a CW or RTTY stream just finished sending in a CQ: the last
/// whole word of [text], when it looks like a call and follows `CQ` with
/// nothing but [_cqWords] or itself between (`CQ CQ DE K1ABC K1ABC`). Null
/// while the word is still being read, and once anything else follows it:
/// an old CQ further up the copy says nothing about who calls now.
String? cqCallIn(String text) {
  final words = text.toUpperCase().split(RegExp(r'\s+'));
  // The last is still being read, or empty after the space that ended the
  // one before.
  words.removeLast();
  if (words.isEmpty) return null;
  final call = words.last;
  if (!looksLikeCallsign(call)) return null;
  for (var i = words.length - 2; i >= 0 && i >= words.length - 8; i--) {
    final word = words[i];
    if (word == 'CQ') return call;
    if (word != call && !_cqWords.contains(word)) return null;
  }
  return null;
}

/// Puts the stations [watch] hears calling CQ on the board, under
/// [decoderSpotSource], while the pane shows it: FT8 and FT4 on the dial
/// their slot was heard on, as any FT8 spot is; CW and RTTY on the stream's
/// own frequency, or the dial for the stream read at the pitch when the
/// mode does not place it. One spot per call, band and mode, taken off once
/// it has not called for [kDecodedCqKept], and all of them with [dispose]
/// or a problem: nothing then hears whether they still call.
class DecoderSpots {
  DecoderSpots(this._spots, this._watch) {
    _heard = _watch.heard.listen(_onHeard);
    _expiry = Timer.periodic(const Duration(seconds: 15), (_) => _expire(realNowMillis()));
  }

  final SpotsService _spots;
  final ModemWatch _watch;
  late final StreamSubscription<ModemHeard> _heard;
  late final Timer _expiry;

  /// The spots on the board, by key: when each station was last heard
  /// calling and last put there, in real UTC.
  final _spotted = <String, ({int heard, int put})>{};

  void dispose() {
    unawaited(_heard.cancel());
    _expiry.cancel();
    _unspot();
  }

  void _onHeard(ModemHeard heard) {
    switch (heard) {
      case HeardDecode(:final view):
        _spotDecode(view);
      case HeardText(:final view):
        _spotStream(view);
      case HeardState() when _watch.problem != null:
        _unspot();
      default:
    }
  }

  void _spotDecode(ModemDecodeView view) {
    final cq = view.cq;
    final dialKHz = view.dialKHz;
    if (cq == null || dialKHz == null) return;
    final decode = view.decode;
    final strings = t.operation.decoder;
    _spot(
      call: cq.call,
      kHz: dialKHz,
      mode: decode.mode,
      heardMillis: decode.slotMillis,
      label: [
        ?cq.grid,
        if (decode.snrDb case final snr?) strings.snr(db: snr.round()),
        strings.pitch(hz: decode.audioHz.round()),
      ],
    );
  }

  void _spotStream(ModemStreamView view) {
    final call = cqCallIn(view.text);
    if (call == null) return;
    // In CW the radio's mode does not place the stream; the one at the
    // pitch is the station the dial is on.
    final kHz = view.rfHz != null ? view.rfHz! / 1000 : (view.id == _watch.trackedStream ? _watch.dialKHz : null);
    if (kHz == null) return;
    final strings = t.operation.decoder;
    _spot(
      call: call,
      kHz: kHz,
      mode: _watch.kind == DecoderKind.rtty ? 'RTTY' : 'CW',
      heardMillis: realNowMillis(),
      label: [
        if (view.wpm case final wpm?) strings.speed(wpm: wpm.round()),
        if (view.snrDb case final snr?) strings.snr(db: snr.round()),
      ],
    );
  }

  void _spot({required String call, required double kHz, required String mode, required int heardMillis, required List<String> label}) {
    final band = bandForFrequency(kHz);
    if (band == null) return;
    final key = '$call $band $mode';
    final was = _spotted[key];
    final now = realNowMillis();
    if (was != null && now - was.put < _respotEvery.inMilliseconds) {
      _spotted[key] = (heard: heardMillis, put: was.put);
      return;
    }
    _spotted[key] = (heard: heardMillis, put: now);
    _spots.putSpots(decoderSpotSource, [
      {
        'key': key,
        'their': {'call': call},
        'icon': 'ear-hearing',
        'freq': kHz,
        'band': band,
        'mode': mode,
        'spot': {
          // The board ages spots on the app's clock, what was heard is on
          // the system's: under developer time travel, its own time would
          // read as hours old, or not yet come.
          'timeInMillis': heardMillis + nowMillis() - realNowMillis(),
          'source': decoderSpotSource,
          'label': label.join(' · '),
        },
      },
    ]);
  }

  /// Takes off the board the stations not heard calling since
  /// [kDecodedCqKept] before [nowUtcMillis].
  void _expire(int nowUtcMillis) {
    final stale = [
      for (final MapEntry(:key, :value) in _spotted.entries)
        if (nowUtcMillis - value.heard > kDecodedCqKept.inMilliseconds) key,
    ];
    if (stale.isEmpty) return;
    for (final key in stale) {
      _spotted.remove(key);
    }
    _spots.removeSpots(decoderSpotSource, keys: stale);
  }

  void _unspot() {
    if (_spotted.isNotEmpty) _spots.removeSpots(decoderSpotSource, keys: _spotted.keys.toList());
    _spotted.clear();
  }
}
