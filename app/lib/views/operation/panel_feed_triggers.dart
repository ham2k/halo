// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The `spots` and `checklist` panel triggers, as a view that logs — an
// operation, or Chasing — produces them for the panels in its dock: counters
// bumped on a change, which `PanelRenderContext.changesFrom` reads as the
// trigger firing. Each bump rebuilds the view, so each is gated on a panel,
// assistant or integration having asked ([panelWants]).

import 'dart:async';

import 'package:halo_core/halo_core.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/halo_services.dart';

/// How often a `spots` panel hears of the board at most.
const spotsTriggerEvery = Duration(seconds: 1);

mixin PanelFeedTriggers<T extends StatefulWidget> on State<T> {
  HaLoServices get feedServices;

  /// Whether anything this view feeds declares [trigger].
  bool panelWants(String trigger);

  /// Counts board changes rather than carrying the spots themselves: it
  /// exists only to fire an extension panel's `spots` trigger, and the
  /// panels that care read the board themselves.
  int spotsRevision = 0;

  /// The claims table trails the log by a pass: a panel reading
  /// `ctx.getChecklist` at `qsoLogged` sees the table before the contact,
  /// and hears it arrive here.
  int checklistRevision = 0;

  StreamSubscription<void>? _claimsSub;
  bool _feeding = false;

  /// The board changes with every cluster line, several times a second on a
  /// busy band, and each bump rebuilds the view and re-renders every panel
  /// that declares `spots`, each a turn of the one extension engine that also
  /// answers the call being typed. So a bump at most once per
  /// [spotsTriggerEvery], the first change at once and the last one always.
  Timer? _spotsDue;
  int? _spotsBumpedAt;

  /// Starts hearing the spot board, its band annotations, the assistants'
  /// marks on it (all of which move what `getSpots` answers) and the claims
  /// table. [catchUp] fires both triggers with the next build, for a view
  /// coming back on screen after changes it did not hear: called where a
  /// build follows — `initState`, `didUpdateWidget`.
  void startPanelFeeds({bool catchUp = false}) {
    if (_feeding) return;
    _feeding = true;
    final services = feedServices;
    services.spotBoard.addListener(_onSpotsChanged);
    services.spots.bandAnnotations.addListener(_onSpotsChanged);
    services.extensions.spotMarks.addListener(_onSpotsChanged);
    _claimsSub = services.claims.changes.listen((_) {
      if (mounted && panelWants('checklist')) setState(() => checklistRevision++);
    });
    if (catchUp) {
      spotsRevision++;
      checklistRevision++;
    }
  }

  void stopPanelFeeds() {
    if (!_feeding) return;
    _feeding = false;
    final services = feedServices;
    _spotsDue?.cancel();
    _spotsDue = null;
    unawaited(_claimsSub?.cancel());
    _claimsSub = null;
    services.spotBoard.removeListener(_onSpotsChanged);
    services.spots.bandAnnotations.removeListener(_onSpotsChanged);
    services.extensions.spotMarks.removeListener(_onSpotsChanged);
  }

  void _onSpotsChanged() {
    // Every other view would be rebuilding itself on every board change for
    // nothing.
    if (!mounted || !panelWants('spots') || _spotsDue != null) return;
    // Real time: the remainder becomes a Timer, which time travel cannot move.
    final since = switch (_spotsBumpedAt) {
      final at? => realNowMillis() - at,
      null => null,
    };
    // A wall clock stepped back reads as due: waiting out the step would hold
    // every spots panel still for as long as it was.
    if (since == null || since < 0 || since >= spotsTriggerEvery.inMilliseconds) return _bumpSpots();
    _spotsDue = Timer(Duration(milliseconds: spotsTriggerEvery.inMilliseconds - since), () {
      _spotsDue = null;
      if (mounted) _bumpSpots();
    });
  }

  void _bumpSpots() {
    _spotsBumpedAt = realNowMillis();
    setState(() => spotsRevision++);
  }
}
