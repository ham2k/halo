// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/src/logging_controls_focus.dart';
import 'package:material_ui/material_ui.dart';

/// Attaches [node] and never detaches it: a node that outlives the widget it
/// was focused through, still in the focus tree with that widget's context.
class _Leaves extends StatefulWidget {
  const _Leaves(this.node);

  final FocusNode node;

  @override
  State<_Leaves> createState() => _LeavesState();
}

class _LeavesState extends State<_Leaves> {
  late final FocusAttachment _attachment = widget.node.attach(context);

  @override
  Widget build(BuildContext context) {
    _attachment.reparent();
    return const SizedBox();
  }
}

void main() {
  // logging-fields.md § Which field has focus: focus on nothing goes to the
  // callsign field. A node whose widget is gone is nothing, and judging it by
  // the ancestors of a context no longer in the tree throws in a debug build
  // instead of answering.
  testWidgets('focus left on a node whose widget is gone goes back to the callsign', (tester) async {
    final call = FocusNode(debugLabel: 'call');
    final gone = FocusNode(debugLabel: 'gone');
    var routeIsCurrent = false;
    final backstop = DefaultFocusBackstop(target: () => call, routeIsCurrent: () => routeIsCurrent);
    addTearDown(() {
      backstop.dispose();
      call.dispose();
      gone.dispose();
    });
    backstop.attach();

    Widget host({required bool withButton}) => MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            FocusScope(
              node: backstop.panelScope,
              child: TextField(focusNode: call),
            ),
            if (withButton) _Leaves(gone),
          ],
        ),
      ),
    );

    await tester.pumpWidget(host(withButton: true));
    // Kept, as a click that opens a route keeps it: the route is not current.
    gone.requestFocus();
    await tester.pump();
    await tester.pump();
    expect(gone.hasPrimaryFocus, isTrue);

    await tester.pumpWidget(host(withButton: false));
    expect(gone.hasPrimaryFocus, isTrue, reason: 'the harness: the node is still in the focus tree');
    expect(gone.context!.mounted, isFalse);

    routeIsCurrent = true;
    backstop.onResumed();
    await tester.pump();
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(call.hasPrimaryFocus, isTrue);
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));
}
