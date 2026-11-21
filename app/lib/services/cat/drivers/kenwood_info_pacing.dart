// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Kenwood driver's `IF;` requests, counted until the radio answers them,
// so its polling waits on the radio rather than on a clock.

part of 'kenwood_driver.dart';

/// The session's [KenwoodInfoPacing]: each polling round waits until the
/// radio has answered the last.
mixin _KenwoodInfoPacing {
  EquipmentSink get _sink;

  final _info = KenwoodInfoPacing();

  /// Requests written off this connection, for the diagnostic that says so.
  int _infoWrittenOff = 0;

  /// What to ask right after `TX;` or `RX;`, so the switch is heard at once
  /// rather than at the next poll, which can be a second off: the SO2R box's
  /// audio focus and the TX indicator follow the answer. `TQ;` over the
  /// remote link, which reports keying no other way.
  String _confirmKeying(bool remote) => remote ? 'TQ;' : _info.request();

  /// Whether a polling round may go out, saying so when it goes out only
  /// because the last went unanswered: a radio polled once per patience
  /// otherwise looks merely sluggish, with nothing in the log.
  bool _mayPoll() {
    final (:ask, :writtenOff) = _info.mayAsk();
    if (writtenOff > 0) {
      _infoWrittenOff += writtenOff;
      _sink.reportDiagnostic('IF unanswered for ${_info.patience.inSeconds} s: $_infoWrittenOff requests written off on this connection');
    }
    return ask;
  }
}

/// How many of the polling rounds' `IF;` requests the radio has yet to
/// answer, and whether another round may go out.
///
/// A radio answers in the order it was asked, and one that answers slower
/// than it is asked queues the rest: a K3 on the air, behind a serial bridge,
/// answers fewer commands a second than a 150 ms meter round sends, and the
/// queue grows for as long as the over lasts. `RX;` joins the back of it, so
/// the radio stays keyed after the operator lets go for a fifth of the time
/// it was keyed. Every polling round ends with `IF;`, so a round whose `IF`
/// has not come back is a round the radio is still working through, and the
/// next one waits for it — the radio is then asked as fast as it answers.
///
/// The K3 line's rounds only: a Lab599 in DIG never answers `IF;` at all, and
/// paced on it would be polled once per [patience].
///
/// Only the rounds' own `IF;` (and the one after a key or unkey) is counted,
/// while every `IF` answer counts down: one the state poll asked for may let
/// a round through early, never hold one back, and an answer lost on the
/// wire is made up by the next one heard rather than kept alive by them.
/// A refusal is no answer: a K3's `DS` display carries `?` bytes, and a
/// refused or lost `IF` is what [patience] is for.
class KenwoodInfoPacing {
  KenwoodInfoPacing({this.patience = const Duration(seconds: 2), int Function()? now}) : _now = now ?? realNowMillis;

  /// How long requests may go unanswered, from the first one left waiting,
  /// before they are taken as lost and polling goes on without them. Real
  /// time, never the app clock: it measures the wire.
  final Duration patience;
  final int Function() _now;

  int _outstanding = 0;
  int _waitingSince = 0;

  /// Whether a polling round may go out now, and how many requests were
  /// written off to let it.
  ({bool ask, int writtenOff}) mayAsk() {
    if (_outstanding == 0) return (ask: true, writtenOff: 0);
    if (_now() - _waitingSince < patience.inMilliseconds) return (ask: false, writtenOff: 0);
    final lost = _outstanding;
    _outstanding = 0;
    return (ask: true, writtenOff: lost);
  }

  /// The `IF;` to send, counted as asked.
  String request() {
    if (_outstanding++ == 0) _waitingSince = _now();
    return buildKenwoodReadInfoCommand();
  }

  /// The radio answered an `IF`.
  void answered() {
    if (_outstanding > 0) _outstanding--;
  }
}
