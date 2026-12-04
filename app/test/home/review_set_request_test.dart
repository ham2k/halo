// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Review opens from a notice, and a notice stays live over whatever dialog or
// pane is open — so the routes it closes on the way to Logs are asked first,
// never popped through their guards.

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/views/app_shell/system_back.dart';
import 'package:ham2k_logger/views/review_set_request.dart';

void main() {
  Future<void> pumpHome(WidgetTester tester) async {
    homeRail.destination = HomeDestination.operations;
    addTearDown(() => homeRail.destination = HomeDestination.operations);
    addTearDown(() => reviewSetRequest.value = null);
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigatorKey,
        home: const Scaffold(body: Text('home')),
      ),
    );
  }

  testWidgets('a route that refuses to close keeps its place, and Logs is not opened behind it', (tester) async {
    await pumpHome(tester);
    // A pane mid-submit or holding edits: Back is refused, so Review must be.
    unawaited(
      showDialog<void>(
        context: navigatorKey.currentContext!,
        builder: (_) => const PopScope(canPop: false, child: AlertDialog(content: Text('guarded'))),
      ),
    );
    unawaited(
      showDialog<void>(
        context: navigatorKey.currentContext!,
        builder: (_) => const AlertDialog(content: Text('plain')),
      ),
    );
    await tester.pumpAndSettle();

    await openReviewSet('set-1');
    await tester.pumpAndSettle();

    expect(find.text('plain'), findsNothing, reason: 'the route above the guard closes as Back would close it');
    expect(find.text('guarded'), findsOneWidget, reason: 'popUntil would have closed it without asking');
    expect(homeRail.destination, HomeDestination.operations);
    expect(reviewSetRequest.value, isNull);
  });

  testWidgets('with nothing refusing, every route closes and Logs takes the set', (tester) async {
    await pumpHome(tester);
    unawaited(
      showDialog<void>(
        context: navigatorKey.currentContext!,
        builder: (_) => const AlertDialog(content: Text('first')),
      ),
    );
    unawaited(
      showDialog<void>(
        context: navigatorKey.currentContext!,
        builder: (_) => const AlertDialog(content: Text('second')),
      ),
    );
    await tester.pumpAndSettle();

    await openReviewSet('set-1');
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
    expect(homeRail.destination, HomeDestination.logs);
    expect(reviewSetRequest.value, 'set-1');
  });

  testWidgets('a view that Back first puts back, as a full-size pane, is put back and then closed', (tester) async {
    await pumpHome(tester);
    unawaited(navigatorKey.currentState!.push(MaterialPageRoute<void>(builder: (_) => const _FullSizeView())));
    await tester.pumpAndSettle();

    // Not awaited: the handler's change reaches the PopScope only on the
    // next frame, and the frames come from the pumps below.
    final opened = openReviewSet('set-1');
    await tester.pumpAndSettle();
    await opened;
    await tester.pumpAndSettle();

    expect(find.byType(_FullSizeView), findsNothing, reason: 'asking the Navigator alone stops at the refusal for good');
    expect(homeRail.destination, HomeDestination.logs);
    expect(reviewSetRequest.value, 'set-1');
  });
}

/// Refuses the pop while "full size", and leaves it when Back reaches its
/// [systemBack] handler — the shape of an Operation view with a pane full size.
class _FullSizeView extends StatefulWidget {
  const _FullSizeView();

  @override
  State<_FullSizeView> createState() => _FullSizeViewState();
}

class _FullSizeViewState extends State<_FullSizeView> {
  bool _fullSize = true;

  bool _putBack() {
    if (!_fullSize || !(ModalRoute.of(context)?.isCurrent ?? false)) return false;
    setState(() => _fullSize = false);
    return true;
  }

  @override
  void initState() {
    super.initState();
    systemBack.addHandler(_putBack);
  }

  @override
  void dispose() {
    systemBack.removeHandler(_putBack);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_fullSize,
    child: const Scaffold(body: Text('view')),
  );
}
