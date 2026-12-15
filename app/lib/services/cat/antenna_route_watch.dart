// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A route the switches did not take (docs/design/cat.md § The antenna graph).

import 'dart:async';

import 'package:halo_i18n/halo_i18n.dart';

import '../status_bar_service.dart';
import 'cat_service.dart';

/// Says in the status bar when the switches did not move to an antenna the operator picked: a
/// busy port, a lock, a command the switch dropped. The pick has then become the antenna still
/// connected, and without this the picker would only seem to ignore them.
class AntennaRouteWatch {
  AntennaRouteWatch({required this.cat, required this.statusBar});

  final CatService cat;
  final StatusBarService statusBar;

  static const messageKey = 'antenna:route-refused';

  /// A moment at the switch: long enough to read, gone before it says something no longer true.
  static const showFor = Duration(seconds: 10);

  StreamSubscription<AntennaRouteRefused>? _refusals;

  void start() => _refusals ??= cat.antennaRoutesRefused.listen(_refused);

  void dispose() => unawaited(_refusals?.cancel());

  String? _name(String? uuid) => switch (uuid == null ? null : cat.nodeFor(uuid)) {
    final node? => cat.displayNameFor(node),
    _ => null,
  };

  void _refused(AntennaRouteRefused refused) {
    final wanted = _name(refused.wanted) ?? refused.wanted;
    statusBar.setMessage(
      key: messageKey,
      icon: 'antenna',
      warning: true,
      dismissAfter: showFor,
      text: switch (_name(refused.connected)) {
        final connected? => t.notices.antennaRouteRefused(wanted: wanted, connected: connected),
        null => t.notices.antennaRouteRefusedNone(wanted: wanted),
      },
    );
  }
}
