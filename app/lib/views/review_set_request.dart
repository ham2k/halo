// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Opening a Review Set from wherever the operator is: the Logs view shows
// it, so the request goes there.

import 'package:flutter/foundation.dart';

import '../config/navigation.dart';
import 'app_shell/home_rail_state.dart';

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
  navigatorKey.currentState?.popUntil((route) => route.isFirst);
  await homeRail.leaveTo(HomeDestination.logs);
  if (homeRail.destination == HomeDestination.logs) reviewSetRequest.value = uuid;
}
