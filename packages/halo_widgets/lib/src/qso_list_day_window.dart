// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which of `QsoList`'s day groups are built, and the spacers that stand in
// for the rest. Not exported from the package: `qso_list.dart` is its one
// user.

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

/// How far past the viewport, in viewports, day groups are built on either
/// side of it.
const dayWindowReach = 1.0;

/// How close, in viewports, the view may come to the edge of what is built
/// before the window moves. Under [dayWindowReach], so the move happens
/// while the rows about to scroll in are still built.
const dayWindowSlack = 0.5;

/// A stretch of day groups in display order: [count] of them from display
/// position [first], starting at scroll offset [start] and [extent] long —
/// built, or stood in for by one spacer of the same extent.
///
/// A day group is never built for nothing, because building one is not
/// lazy: the viewport lays out every sliver to learn the list's length, and
/// a pinned header builds its child when it is laid out. Every day of the
/// log would then hold a header (a Material, an ink well, a focus node, two
/// implicit animations) whether or not it is on screen, and a find that
/// narrows the list to its matches unmounts them all — on every keystroke,
/// in an operation spanning years of imported contacts. The spacer can stand
/// in exactly because every row and header has a fixed extent.
typedef DayRun = ({int first, int count, bool built, double start, double extent});

/// The day groups, whose extents [extents] lists in display order, split into
/// runs: a group meeting any of [ranges] (scroll offsets) is built, the rest
/// are spacers.
List<DayRun> dayRuns(List<double> extents, List<({double top, double bottom})> ranges) {
  final runs = <DayRun>[];
  var start = 0.0;
  for (var i = 0; i < extents.length; i++) {
    final end = start + extents[i];
    final built = ranges.any((range) => start < range.bottom && end > range.top);
    final last = runs.lastOrNull;
    if (last != null && last.built == built) {
      runs[runs.length - 1] = (first: last.first, count: last.count + 1, built: built, start: last.start, extent: last.extent + extents[i]);
    } else {
      runs.add((first: i, count: 1, built: built, start: start, extent: extents[i]));
    }
    start = end;
  }
  return runs;
}

/// Whether [top]..[bottom] (scroll offsets, clipped to the list's own
/// extent) lies within one built run of [runs].
bool dayRunsCover(List<DayRun> runs, double top, double bottom) {
  final last = runs.lastOrNull;
  if (last == null) return true;
  final from = top < 0 ? 0.0 : top;
  final total = last.start + last.extent;
  final to = bottom > total ? total : bottom;
  if (to <= from) return true;
  return runs.any((run) => run.built && run.start <= from && run.start + run.extent >= to);
}

/// `QsoList`'s day window: which day groups its last layout built, and
/// moving them with the view.
mixin QsoListDayWindow<T extends StatefulWidget> on State<T> {
  /// The list's own controller, whose position the window follows.
  ScrollController get dayWindowController;

  /// Where a correction in the next layout puts the view, in a viewport
  /// [viewport] tall; null when only the list's end may move it.
  double? pendingViewPixels(double viewport) => null;

  /// The day groups the last layout built, and the spacers between them —
  /// see [DayRun]. [followDayWindow] moves the window when the view nears
  /// a spacer.
  List<DayRun> builtDayRuns = const [];

  /// A window move asked for during layout, held for the frame's end.
  bool _dayWindowMoveQueued = false;

  /// Rebuilds the list when the view comes within [dayWindowSlack] of a day
  /// group that is not built. Called as the position moves, which is before
  /// the frame's build for a drag, a fling or a jump, so the groups arrive in
  /// the same frame as the scroll; a move made during layout (a correction
  /// to the extent) waits for the frame's end. Also called after every frame
  /// the list builds, for a correction made without telling the listeners.
  void followDayWindow() {
    if (!mounted || !dayWindowController.hasClients) return;
    final position = dayWindowController.position;
    if (!position.hasPixels || !position.hasViewportDimension) return;
    final slack = position.viewportDimension * dayWindowSlack;
    if (dayRunsCover(builtDayRuns, position.pixels - slack, position.pixels + position.viewportDimension + slack)) return;
    if (SchedulerBinding.instance.schedulerPhase != SchedulerPhase.persistentCallbacks) {
      setState(() {});
      return;
    }
    if (_dayWindowMoveQueued) return;
    _dayWindowMoveQueued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _dayWindowMoveQueued = false;
      if (mounted) setState(() {});
    });
  }

  /// The runs to build for day groups [extents] long (in display order),
  /// in a viewport [viewport] high, with [after] more of the list below
  /// them; recorded for [followDayWindow], which checks them again once
  /// this frame is laid out.
  List<DayRun> layDayWindow(List<double> extents, double viewport, double after) {
    final total = extents.fold(0.0, (a, b) => a + b);
    WidgetsBinding.instance.addPostFrameCallback((_) => followDayWindow());
    return builtDayRuns = dayRuns(extents, dayWindowRanges(viewport, total, total + after));
  }

  /// The scroll offsets the day groups are built for: the view and
  /// [dayWindowReach] either side of it, the day groups [total] long and the
  /// whole list [extent]. Before the first layout there is no view yet, so
  /// both ends: the top the list first lays out at, and the live edge
  /// `initState` jumps it to.
  ///
  /// The view is where the position will be once this list is laid out:
  /// a list that got shorter (a find narrowing it) pulls the position back
  /// within its end during layout, and [pendingViewPixels] moves it, both
  /// with `correctPixels`, which tells no listener — so the window is built
  /// for the corrected offset up front.
  List<({double top, double bottom})> dayWindowRanges(double viewport, double total, double extent) {
    if (!viewport.isFinite) return const [(top: double.negativeInfinity, bottom: double.infinity)];
    final reach = viewport * dayWindowReach;
    if (dayWindowController.hasClients && dayWindowController.position.hasPixels) {
      final view = pendingViewPixels(viewport) ?? dayWindowController.position.pixels;
      final pixels = view.clamp(0.0, extent > viewport ? extent - viewport : 0.0);
      return [(top: pixels - reach, bottom: pixels + viewport + reach)];
    }
    return [(top: -reach, bottom: viewport + reach), (top: total - viewport - reach, bottom: total + reach)];
  }
}
