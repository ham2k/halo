// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Opening a Review Set from wherever the operator is: the Logs view shows
// it, so the request goes there.

import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import '../config/navigation.dart';
import 'app_shell/home_rail_state.dart';
import 'app_shell/system_back.dart';

/// The set the Logs view is asked to open, until it takes it. Kept here
/// rather than handed over: Logs is not mounted while another destination
/// is up, and takes it as it mounts.
final reviewSetRequest = ValueNotifier<String?>(null);

/// Shows the set [uuid] in the Logs view, closing whatever is open over Home.
/// The view on screen is asked first, as for any move the operator makes,
/// and the request goes out only once Logs is the destination: posted
/// earlier, a Logs view already mounted would take it at once, and the pop
/// would close the unsaved-changes dialog that taking it can open.
Future<void> openReviewSet(String uuid) async {
  final navigator = navigatorKey.currentState;
  if (navigator != null && !await _closeRoutesOverHome(navigator)) return;
  await homeRail.leaveTo(HomeDestination.logs);
  if (homeRail.destination == HomeDestination.logs) reviewSetRequest.value = uuid;
}

/// Closes the routes over Home one at a time, each asked the way Back asks
/// it, and stops at the first that stays: a pane mid-submit, or one holding
/// edits behind a [PopScope]. `popUntil` pops straight through those guards,
/// and this runs from a notice that stays live over whatever is open. False
/// when one stayed.
///
/// The way Back asks is [systemBack]'s handlers first, then the Navigator: a
/// full-size pane refuses the pop and is put back by its handler, and asking
/// the Navigator alone stops at it for good. A handler's change reaches the
/// route's [PopScope] only once rebuilt, hence the frame before the pop.
///
/// Stayed is [Route.isActive] rather than "still on top": a route that
/// refuses may push its own "discard changes?" dialog over itself, and
/// closing that next would answer it for the operator.
Future<bool> _closeRoutesOverHome(NavigatorState navigator) async {
  while (navigator.canPop()) {
    late Route<dynamic> top;
    // Reads the top route without popping: the predicate holds at once.
    navigator.popUntil((route) {
      top = route;
      return true;
    });
    if (systemBack.askHandlers()) await SchedulerBinding.instance.endOfFrame;
    await navigator.maybePop();
    if (top.isActive) return false;
  }
  return true;
}
