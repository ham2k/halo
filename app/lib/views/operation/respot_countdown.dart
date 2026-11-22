// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The FYI area's warning before an auto-respot (docs/design/logging-fields.md
// § The FYI area): a self-spot about to go out on the air's public clusters
// is announced where the operator is looking, in time to stop it.

import 'dart:async';

import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart' show MdiIcons;

import '../../services/fyi_service.dart';

/// Counts each logging set down to its next auto-respot in the FYI area: a
/// line [warnAt] before it, then one a second for the last [countFrom].
class RespotCountdown {
  RespotCountdown(this.fyi);

  final FyiService fyi;

  /// When the first line goes up, before the respot.
  static const warnAt = Duration(seconds: 15);

  /// The seconds counted down one by one, up to the respot.
  static const countFrom = Duration(seconds: 5);

  final _timers = <String, Timer>{};

  static String keyFor(String radio) => 'respot:$radio';

  /// [radio]'s set has its next auto-respot due at [dueRealMillis] (real
  /// clock), or none: the count starts over from it.
  void due(String radio, int? dueRealMillis) {
    _timers.remove(radio)?.cancel();
    fyi.clear(keyFor(radio));
    if (dueRealMillis != null) _step(radio, dueRealMillis);
  }

  /// Says what is left, if it is time to, and waits for the next thing to
  /// say: the warning, then each second of the count, then the clear.
  void _step(String radio, int dueRealMillis) {
    final left = dueRealMillis - realNowMillis();
    if (left <= 0) {
      _timers.remove(radio);
      fyi.clear(keyFor(radio));
      return;
    }
    final Duration wait;
    if (left > warnAt.inMilliseconds) {
      wait = Duration(milliseconds: left - warnAt.inMilliseconds);
    } else {
      final seconds = (left / 1000).ceil();
      _say(radio, seconds);
      // Between the warning and the count, nothing changes on screen until
      // the count begins; within it, the next whole second.
      final next = seconds > countFrom.inSeconds ? countFrom.inMilliseconds : (seconds - 1) * 1000;
      wait = Duration(milliseconds: left - next);
    }
    _timers[radio] = Timer(wait, () => _step(radio, dueRealMillis));
  }

  void _say(String radio, int seconds) => fyi.post(
    FyiMessage(
      key: keyFor(radio),
      category: FyiCategory.operational,
      icon: MdiIcons.handWave,
      text: t.fyi.respotIn(seconds: seconds),
      radio: radio,
    ),
  );

  void dispose() {
    for (final entry in _timers.entries) {
      entry.value.cancel();
      fyi.clear(keyFor(entry.key));
    }
    _timers.clear();
  }
}
