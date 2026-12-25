// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What the window shows in kiosk mode (docs/design/kiosk.md): the operation
// the device is locked to, in the place of the home view, and no page over it.

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../config/navigation.dart';
import '../../services/halo_services.dart';
import '../../services/kiosk/kiosk_mode.dart';
import '../home_view.dart';
import '../operation_view.dart';

/// The navigator's first route: the home view, or the kiosk's operation.
///
/// The operation is the ROOT, not a page over the home view, so there is
/// nothing under it for a back to reach.
class KioskHome extends StatefulWidget {
  const KioskHome({super.key, required this.services});

  final HaLoServices services;

  @override
  State<KioskHome> createState() => _KioskHomeState();
}

class _KioskHomeState extends State<KioskHome> {
  KioskMode get _kiosk => widget.services.kiosk;

  @override
  void initState() {
    super.initState();
    _kiosk.addListener(_onKioskChanged);
  }

  @override
  void dispose() {
    _kiosk.removeListener(_onKioskChanged);
    super.dispose();
  }

  /// Whatever is over the first route goes, both ways: on the way in it is
  /// the owner's, and on the way out the dialog the PIN was typed into.
  void _onKioskChanged() {
    navigatorKey.currentState?.popUntil((route) => route.isFirst);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final lock = _kiosk.lock;
    if (lock == null) return HomeView(services: widget.services);
    // Back on the first route closes the app on Android, and that ends the
    // kiosk.
    return PopScope(
      canPop: false,
      child: OperationView(key: ValueKey((KioskMode, lock.operationUuid, _kiosk.epoch)), services: widget.services, operationUuid: lock.operationUuid),
    );
  }
}

/// Takes down any page pushed in kiosk mode, whoever pushed it.
///
/// The screens leave out their ways to other pages, and [refusedInKiosk]
/// says no where one could not. This is for the way nobody thought of: an
/// operation's own dialogs and sheets are popup routes, so a page is always
/// somewhere a visitor may not go.
class KioskRouteGuard extends NavigatorObserver {
  final _up = <Route<dynamic>>[];

  /// Whether a dialog that refuses to close is up, as while an import runs.
  /// No kiosk starts then: starting takes down everything over the first
  /// route, and a dialog taken from under the code driving it has that code
  /// pop whatever is on top when it ends, which would be the kiosk itself.
  bool get held => _up.any((route) => !route.isFirst && route.popDisposition == RoutePopDisposition.doNotPop);

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) => _up.remove(route);

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) => _up.remove(route);

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _up.add(route);
    if (previousRoute != null && route is PageRoute) _takeDown(route);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    _up.remove(oldRoute);
    if (newRoute != null) _up.add(newRoute);
    if (newRoute is PageRoute && !newRoute.isFirst) _takeDown(newRoute);
  }

  void _takeDown(Route<dynamic> route) {
    if (!refusedInKiosk()) return;
    // Out of the push that is still under way, which may not change the stack.
    scheduleMicrotask(() {
      if (route.isActive) route.navigator?.removeRoute(route);
    });
  }
}
