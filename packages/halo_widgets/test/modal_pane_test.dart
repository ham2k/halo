// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Modal Pane contract (docs/design/layouts.md): one route, two
// presentations. It must re-present in place when the window crosses the
// S/L boundary while open (not pop-and-reshow), and `Navigator.pop(result)`
// must resolve the caller's `await` identically from either presentation.

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

ThemeData _themeWith(Map<String, int> colors) => buildHaLoThemeFrom(
  HaloTokens(
    resolveTheme(key: 'test', mode: ColorMode.light, tokens: {...ham2kThemeTokens, for (final color in colors.entries) color.key: ThemeLiteral(color.value)}),
  ),
);

void main() {
  Future<BuildContext> pumpHost(WidgetTester tester, {ThemeData? theme}) async {
    late BuildContext hostContext;
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          key: const Key('host-scaffold'),
          body: Builder(
            builder: (context) {
              hostContext = context;
              return const Text('underneath');
            },
          ),
        ),
      ),
    );
    return hostContext;
  }

  void setWidth(WidgetTester tester, double width) {
    tester.view.physicalSize = Size(width, 800);
    tester.view.devicePixelRatio = 1.0;
  }

  /// The card the dialog presentation draws — the Material holding the header.
  Finder card() => find.ancestor(of: find.byType(HaloDialogHeader), matching: find.byType(Material)).first;

  double maxPaneHeightOf(WidgetTester tester) => haloDialogConstraints(tester.element(find.byType(HaloDialogHeader))).maxHeight;

  Map<String, dynamic> formOf(int fields) => {
    'title': 'Edit',
    'elements': [
      for (var i = 0; i < fields; i++) {'type': 'field', 'key': 'f$i', 'fieldType': 'text', 'label': 'Field $i'},
    ],
  };

  // A theme that sets `dialog.header` gets that color and no other. Material
  // tints a raised surface toward the scheme's `surfaceTint` unless told not
  // to: with the tint back on the card, the band paints a color no token
  // holds. Every token here is a color nothing else in the theme has.
  testWidgets('a pane paints its band, body, pinned footer and barrier from the dialog tokens, untinted', (tester) async {
    setWidth(tester, 900);
    addTearDown(tester.view.reset);
    const band = Color(0xFF100001), body = Color(0xFF100002), footer = Color(0xFF100003), barrier = Color(0x66100004), shadow = Color(0x55100005);
    final context = await pumpHost(
      tester,
      theme: buildHaLoThemeFrom(
        HaloTokens(
          resolveTheme(
            key: 'test',
            mode: ColorMode.light,
            tokens: {
              ...ham2kThemeTokens,
              'dialog.header': ThemeLiteral(band.toARGB32()),
              'dialog.background': ThemeLiteral(body.toARGB32()),
              'dialog.footer': ThemeLiteral(footer.toARGB32()),
              'dialog.barrier': ThemeLiteral(barrier.toARGB32()),
              'dialog.shadow': ThemeLiteral(shadow.toARGB32()),
            },
          ),
        ),
      ),
    );

    unawaited(
      showModalPane<void>(
        context,
        title: 'Account',
        scrollable: false,
        builder: (context) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('pane body'),
            haloDialogFooterBand(context, actions: const [Text('pinned footer')]),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    // What reaches the canvas, after anything Material does to the color it
    // was handed.
    final painted = tester.widget<PhysicalShape>(find.descendant(of: card(), matching: find.byType(PhysicalShape)).first);
    expect(painted.color, band);
    expect(painted.shadowColor, shadow);
    expect(painted.elevation, modalSurfaceElevation, reason: 'still raised: the shadow is the elevation\'s to cast');
    expect(tester.widget<Material>(find.ancestor(of: find.text('pane body'), matching: find.byType(Material)).first).color, body);
    final footerBox = find
        .ancestor(of: find.text('pinned footer'), matching: find.byWidgetPredicate((w) => w is Container && w.decoration is BoxDecoration))
        .first;
    expect((tester.widget<Container>(footerBox).decoration! as BoxDecoration).color, footer);
    expect(ModalRoute.of(tester.element(find.text('pane body')))!.barrierColor, barrier);
  });

  testWidgets('a scrolling pane paints its body from the dialog ground too', (tester) async {
    // The scrolling body is a branch of its own, with its own read.
    // `dialog.background` is `surface` in the built-in theme, as a list row
    // and a logging field's ground are: a body on either of those passes on
    // the built-in colors.
    setWidth(tester, 900);
    addTearDown(tester.view.reset);
    const body = Color(0xFF7A1FA2);
    final context = await pumpHost(tester, theme: _themeWith({'dialog.background': body.toARGB32()}));

    unawaited(showModalPane<void>(context, title: 'Account', builder: (context) => const Text('pane body')));
    await tester.pumpAndSettle();

    expect(tester.widget<Material>(find.ancestor(of: find.text('pane body'), matching: find.byType(Material)).first).color, body);
  });

  testWidgets('presents as a dialog on L, full screen on S', (tester) async {
    setWidth(tester, 900);
    addTearDown(tester.view.reset);
    final context = await pumpHost(tester);

    unawaited(showModalPane<void>(context, title: 'Account', builder: (context) => const Text('pane body')));
    await tester.pumpAndSettle();

    // Dialog presentation: close button, no AppBar, content underneath
    // still in the tree (barrier over it).
    expect(find.text('pane body'), findsOneWidget);
    expect(find.text('Account'), findsOneWidget);
    expect(find.byIcon(MdiIcons.close), findsOneWidget);
    expect(find.byType(AppBar), findsNothing);

    // Now the same open route at phone width: full-screen with an AppBar
    // back button, no close icon.
    setWidth(tester, 400);
    await tester.pumpAndSettle();
    expect(find.text('pane body'), findsOneWidget);
    expect(find.byType(AppBar), findsOneWidget);
    expect(find.byType(BackButton), findsOneWidget);
    expect(find.byIcon(MdiIcons.close), findsNothing);

    // And back again.
    setWidth(tester, 900);
    await tester.pumpAndSettle();
    expect(find.byType(AppBar), findsNothing);
    expect(find.byIcon(MdiIcons.close), findsOneWidget);
  });

  testWidgets('a pane can decline the header close button, and keeps the back button on a phone', (tester) async {
    setWidth(tester, 900);
    addTearDown(tester.view.reset);
    final context = await pumpHost(tester);

    // For a pane whose own footer carries Done. The X going away is the point;
    // what must NOT go away with it is the phone presentation's back button,
    // which is the platform's dismissal rather than this flag's.
    unawaited(showModalPane<void>(context, title: 'Exports', closeButton: false, builder: (context) => const Text('pane body')));
    await tester.pumpAndSettle();
    expect(find.text('pane body'), findsOneWidget);
    expect(find.byIcon(MdiIcons.close), findsNothing);

    setWidth(tester, 400);
    await tester.pumpAndSettle();
    expect(find.byType(BackButton), findsOneWidget);
  });

  testWidgets('pops with a result from the dialog presentation', (tester) async {
    setWidth(tester, 900);
    addTearDown(tester.view.reset);
    final context = await pumpHost(tester);

    final result = showModalPane<String>(
      context,
      // Action rows are the pane's own content (see showModalPane's doc).
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('pane body'),
          TextButton(onPressed: () => Navigator.of(context).pop('saved'), child: const Text('Save')),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(await result, 'saved');
    expect(find.text('pane body'), findsNothing);
  });

  testWidgets('back button pops with null from the full-screen presentation', (tester) async {
    setWidth(tester, 400);
    addTearDown(tester.view.reset);
    final context = await pumpHost(tester);

    final result = showModalPane<String>(context, builder: (context) => const Text('pane body'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    expect(await result, isNull);
    expect(find.text('pane body'), findsNothing);
    expect(find.text('underneath'), findsOneWidget);
  });

  testWidgets('pane State (in-progress input) survives a mid-open presentation flip', (tester) async {
    // The two presentations have different widget trees; the route's body
    // GlobalKey must reparent the pane's Element so typed-but-unsaved input
    // is not destroyed by a resize across the S/L boundary.
    setWidth(tester, 900);
    addTearDown(tester.view.reset);
    final context = await pumpHost(tester);

    unawaited(showModalPane<void>(context, title: 'Account', builder: (context) => const TextField()));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'draft input');
    await tester.pump();

    setWidth(tester, 400);
    await tester.pumpAndSettle();
    expect(find.text('draft input'), findsOneWidget, reason: 'flip to full screen must keep the typed text');

    setWidth(tester, 900);
    await tester.pumpAndSettle();
    expect(find.text('draft input'), findsOneWidget, reason: 'flip back to dialog must keep the typed text');
  });

  testWidgets('SnackBars from pane content are shown by the route, not behind its barrier', (tester) async {
    // The dialog presentation has no Scaffold of its own content's making —
    // the route must scope a ScaffoldMessenger so validation feedback is
    // visible above the barrier instead of on the underlying route.
    setWidth(tester, 900);
    addTearDown(tester.view.reset);
    final context = await pumpHost(tester);

    unawaited(
      showModalPane<void>(
        context,
        builder: (context) => TextButton(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('invalid reference'))),
          child: const Text('validate'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('validate'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('invalid reference'), findsOneWidget);
    // It must be hosted by the route's own Scaffold (above the barrier),
    // not by the host Scaffold underneath the route.
    final snackBarScaffold = tester.element(find.byType(SnackBar)).findAncestorWidgetOfExactType<Scaffold>();
    final hostScaffold = tester.widget<Scaffold>(find.byKey(const Key('host-scaffold')));
    expect(identical(snackBarScaffold, hostScaffold), isFalse, reason: 'SnackBar must not render on the Scaffold beneath the barrier');
    await tester.pumpAndSettle();
  });

  testWidgets('a result survives a mid-open presentation flip', (tester) async {
    // Open as a dialog, resize to phone width, dismiss from the full-screen
    // presentation — the ORIGINAL awaited future completes.
    setWidth(tester, 900);
    addTearDown(tester.view.reset);
    final context = await pumpHost(tester);

    final result = showModalPane<String>(
      context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('pane body'),
          TextButton(onPressed: () => Navigator.of(context).pop('flipped'), child: const Text('Done')),
        ],
      ),
    );
    await tester.pumpAndSettle();

    setWidth(tester, 400);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(await result, 'flipped');
  });

  testWidgets('scrollable: false gives the body bounded height in both presentations', (tester) async {
    // A body built around Expanded sections (the Activities pane's
    // accordion) cannot live inside the default scroll view's unbounded
    // height — the non-scrollable mode must hand it the pane's full height.
    setWidth(tester, 900);
    addTearDown(tester.view.reset);
    final context = await pumpHost(tester);

    unawaited(
      showModalPane<void>(
        context,
        title: 'Activities',
        scrollable: false,
        builder: (context) => Column(
          children: [
            const Text('header row'),
            Expanded(child: ListView(children: const [Text('filling section')])),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('filling section'), findsOneWidget);
    // Bounded is not enough — the mode exists so a body with Expanded
    // sections gets the pane's FULL height to divide. Nothing else stops a
    // filling body from silently shrink-wrapping now that the card may.
    expect(tester.getSize(card()).height, maxPaneHeightOf(tester));

    // Same body, full-screen presentation.
    setWidth(tester, 400);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('filling section'), findsOneWidget);
    expect(find.byType(BackButton), findsOneWidget);
  });

  testWidgets('fillHeight holds the card at full height while its body changes size', (tester) async {
    // The defect it exists for: a body that grows and shrinks as the operator
    // works it — a list under a filter, a section folding — takes the card
    // with it, and every row walks up or down under the pointer between one
    // keystroke and the next. Shrink-wrapping stays the DEFAULT, so this has
    // to assert the flag, not the shape.
    setWidth(tester, 900);
    addTearDown(tester.view.reset);
    final context = await pumpHost(tester);

    var tall = true;
    late StateSetter setBody;
    unawaited(
      showModalPane<void>(
        context,
        title: 'Catalogue',
        scrollable: false,
        fillHeight: true,
        builder: (context) => StatefulBuilder(
          builder: (context, setState) {
            setBody = setState;
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [SizedBox(height: tall ? 400 : 40, child: const Text('body'))],
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    final full = maxPaneHeightOf(tester);
    expect(tester.getSize(card()).height, full);

    setBody(() => tall = false);
    await tester.pumpAndSettle();
    expect(tester.getSize(card()).height, full, reason: 'a body a tenth the size must not shrink the card');
  });

  testWidgets('without fillHeight the card still fits a short body', (tester) async {
    // The other half of the pair: the flag is opt-in, and a plain short pane
    // must not have been dragged to full height along with it.
    setWidth(tester, 900);
    addTearDown(tester.view.reset);
    final context = await pumpHost(tester);

    unawaited(
      showModalPane<void>(
        context,
        title: 'Note',
        scrollable: false,
        builder: (context) => const SizedBox(height: 40, child: Text('body')),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.getSize(card()).height, lessThan(maxPaneHeightOf(tester) * 0.5));
  });

  testWidgets('barrier tap dismisses the dialog presentation unless disabled', (tester) async {
    setWidth(tester, 900);
    addTearDown(tester.view.reset);
    final context = await pumpHost(tester);

    unawaited(showModalPane<void>(context, builder: (context) => const Text('pane body')));
    await tester.pumpAndSettle();
    // Tap outside the ideal-width card (near the left edge).
    await tester.tapAt(const Offset(10, 400));
    await tester.pumpAndSettle();
    expect(find.text('pane body'), findsNothing);

    unawaited(showModalPane<void>(context, barrierDismissible: false, builder: (context) => const Text('pane body')));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 400));
    await tester.pumpAndSettle();
    expect(find.text('pane body'), findsOneWidget);
  });

  testWidgets('Escape still dismisses even with barrierDismissible: false', (tester) async {
    // barrierDismissible: false exists to stop a STRAY TAP outside from
    // discarding in-progress edits — it must not also take Escape with it.
    // Flutter's own DismissIntent action reads ModalRoute.barrierDismissible
    // as the single flag for both, so ModalPaneRoute has to decouple them:
    // that getter always returns true now, and the tap-outside handler is
    // gated by its own separate field instead.
    setWidth(tester, 900);
    addTearDown(tester.view.reset);
    final context = await pumpHost(tester);

    unawaited(showModalPane<void>(context, barrierDismissible: false, builder: (context) => const Text('pane body')));
    await tester.pumpAndSettle();
    expect(find.text('pane body'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('pane body'), findsNothing);
  });

  group('showTopModalPane', () {
    // Same barrierDismissible/Escape split as ModalPaneRoute above —
    // TopModalPaneRoute is a separate class with no shared base, so the fix
    // had to be applied here independently rather than inherited.
    testWidgets('barrier tap dismisses unless disabled', (tester) async {
      final context = await pumpHost(tester);

      unawaited(showTopModalPane<void>(context, builder: (context) => const Text('top pane body')));
      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(10, 400));
      await tester.pumpAndSettle();
      expect(find.text('top pane body'), findsNothing);

      unawaited(showTopModalPane<void>(context, barrierDismissible: false, builder: (context) => const Text('top pane body')));
      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(10, 400));
      await tester.pumpAndSettle();
      expect(find.text('top pane body'), findsOneWidget);
    });

    testWidgets('Escape still dismisses even with barrierDismissible: false', (tester) async {
      final context = await pumpHost(tester);

      unawaited(showTopModalPane<void>(context, barrierDismissible: false, builder: (context) => const Text('top pane body')));
      await tester.pumpAndSettle();
      expect(find.text('top pane body'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.text('top pane body'), findsNothing);
    });

    testWidgets('a top pane paints its body from the dialog ground, scrolling or not', (tester) async {
      // `dialog.background` is `surface` in the built-in theme, as a list row
      // and a logging field's ground are: a body on either of those, or on
      // the role, passes on the built-in colors.
      const body = Color(0xFF7A1FA2);
      final context = await pumpHost(tester, theme: _themeWith({'dialog.background': body.toARGB32()}));

      for (final scrollable in [true, false]) {
        unawaited(showTopModalPane<void>(context, scrollable: scrollable, builder: (context) => const Text('top pane body')));
        await tester.pumpAndSettle();
        expect(
          tester.widget<Material>(find.ancestor(of: find.text('top pane body'), matching: find.byType(Material)).first).color,
          body,
          reason: 'scrollable: $scrollable',
        );
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();
      }
    });

    testWidgets('an inset measured off the left of the window still opens the pane', (tester) async {
      setWidth(tester, 1200);
      addTearDown(tester.view.resetPhysicalSize);
      final context = await pumpHost(tester);

      // Callers pass the measured position of the control the sheet aligns to.
      // Measured while that control's own route is still animating in, it
      // reads off the left of the window — and modal_pane then subtracts a
      // further nudge from it. Unfloored, that reaches Padding as a negative
      // inset and the pane never mounts.
      unawaited(showTopModalPane<void>(context, leftInset: -400, builder: (context) => const Text('top pane body')));
      await tester.pumpAndSettle();

      expect(find.text('top pane body'), findsOneWidget, reason: 'a nonsense inset must not take the pane down with it');
      expect(tester.takeException(), isNull);
    });
  });

  group('showFormPane', () {
    testWidgets('close button cannot dismiss the pane while a submit is in flight', (tester) async {
      // The old showFormDialog guaranteed a form could never be dismissed
      // mid-save (barrierDismissible: false + disabled Cancel). The pane's
      // title-bar X goes through Navigator.maybePop, so the PopScope
      // showFormPane installs while submitting must block it — otherwise a
      // tap on X while an async validator runs pops null and edits the
      // user explicitly saved are silently discarded.
      setWidth(tester, 900);
      addTearDown(tester.view.reset);
      final context = await pumpHost(tester);

      final validatorGate = Completer<String?>();
      final result = showFormPane(
        context,
        formDefinition: {
          'title': 'Edit QSO',
          'elements': [
            {'type': 'field', 'key': 'theirName', 'fieldType': 'text', 'label': 'Name'},
          ],
        },
        initialState: {'theirName': 'Hiram'},
        validator: (key, value, state) => validatorGate.future,
      );
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pump();

      // Submit is now awaiting the validator: X must not dismiss. Fixed
      // pumps, not pumpAndSettle — the submitting spinner animates forever.
      await tester.tap(find.byIcon(MdiIcons.close));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Edit QSO'), findsOneWidget);

      // Validator resolves clean → the submit completes with the values.
      validatorGate.complete(null);
      await tester.pumpAndSettle();
      expect(find.text('Edit QSO'), findsNothing);
      expect((await result)?['theirName'], 'Hiram');
    });

    // A form whose way out discards what it holds (a device just added) is left only on purpose:
    // a stray click beside the card would throw away everything typed into it, unasked.
    testWidgets('a pane that discards on dismissal ignores a tap outside, and Escape still discards', (tester) async {
      setWidth(tester, 900);
      addTearDown(tester.view.reset);
      final context = await pumpHost(tester);

      var discarded = 0;
      unawaited(
        showFormPane(
          context,
          formDefinition: {
            'title': 'New radio',
            'elements': [
              {'type': 'field', 'key': 'host', 'fieldType': 'text', 'label': 'Host'},
            ],
          },
          initialState: const {},
          savesAsEdited: true,
          onDiscard: () => discarded++,
        ),
      );
      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(10, 400));
      await tester.pumpAndSettle();
      expect(find.text('New radio'), findsOneWidget);
      expect(discarded, 0);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.text('New radio'), findsNothing);
      expect(discarded, 1);
    });

    testWidgets('Escape closes the pane, same as the close button', (tester) async {
      setWidth(tester, 900);
      addTearDown(tester.view.reset);
      final context = await pumpHost(tester);

      final result = showFormPane(
        context,
        formDefinition: {
          'title': 'Edit QSO',
          'elements': [
            {'type': 'field', 'key': 'theirName', 'fieldType': 'text', 'label': 'Name'},
          ],
        },
        initialState: {'theirName': 'Hiram'},
      );
      await tester.pumpAndSettle();

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.text('Edit QSO'), findsNothing);
      expect(await result, isNull, reason: 'Escape cancels, same as the close button — it does not save');
    });

    testWidgets('Escape cannot dismiss the pane while a submit is in flight', (tester) async {
      // Same guarantee as the close button above, for the same reason —
      // Escape goes through the identical Navigator.maybePop path.
      setWidth(tester, 900);
      addTearDown(tester.view.reset);
      final context = await pumpHost(tester);

      final validatorGate = Completer<String?>();
      final result = showFormPane(
        context,
        formDefinition: {
          'title': 'Edit QSO',
          'elements': [
            {'type': 'field', 'key': 'theirName', 'fieldType': 'text', 'label': 'Name'},
          ],
        },
        initialState: {'theirName': 'Hiram'},
        validator: (key, value, state) => validatorGate.future,
      );
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pump();

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Edit QSO'), findsOneWidget);

      validatorGate.complete(null);
      await tester.pumpAndSettle();
      expect(find.text('Edit QSO'), findsNothing);
      expect((await result)?['theirName'], 'Hiram');
    });

    testWidgets("the 'uppercase' flag works on every text-like field type, not just 'text'", (tester) async {
      // The SDK doc promises the flag works on the text-like types; the
      // icon-row compact path always honored it, so the standard form path
      // must too or the same definition would case data differently by
      // layout.
      setWidth(tester, 900);
      addTearDown(tester.view.reset);
      final context = await pumpHost(tester);

      unawaited(
        showFormPane(
          context,
          formDefinition: {
            'title': 'Casing',
            'elements': [
              {'type': 'field', 'key': 'exchange', 'fieldType': 'multiline', 'label': 'Exchange', 'uppercase': true},
              {'type': 'field', 'key': 'notes', 'fieldType': 'multiline', 'label': 'Notes'},
            ],
          },
          initialState: const {},
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.widgetWithText(TextField, 'Exchange'), 'br from fl');
      await tester.enterText(find.widgetWithText(TextField, 'Notes'), 'mixed Case stays');
      await tester.pump();

      TextField field(String label) => tester.widget<TextField>(find.widgetWithText(TextField, label));
      expect(field('Exchange').controller!.text, 'BR FROM FL');
      expect(field('Notes').controller!.text, 'mixed Case stays');
    });
  });

  testWidgets('a short form pane fits its content, and still pins Save to the bottom full screen', (tester) async {
    // Two halves of one contract, together because they pull against each
    // other: a four-field form must not reserve a full-height card (it left
    // ~300px of dead space between the fields and the footer), while the
    // full-screen presentation must still fill the screen — layouts.md
    // promises actions pinned at the bottom there, and a body free to
    // shrink-wrap would float them up under the last field.
    setWidth(tester, 900);
    addTearDown(tester.view.reset);
    final context = await pumpHost(tester);

    unawaited(showFormPane(context, formDefinition: formOf(4), initialState: const {}));
    await tester.pumpAndSettle();

    expect(tester.getSize(card()).height, lessThan(maxPaneHeightOf(tester) * 0.75));
    // ...and the footer sits just under the fields, not a card away.
    expect(tester.getRect(find.widgetWithText(FilledButton, 'Save')).bottom, closeTo(tester.getRect(card()).bottom, 24));

    // The same open route at phone width: the pane IS the screen, so Save
    // belongs on the bottom edge however short the form is.
    setWidth(tester, 400);
    await tester.pumpAndSettle();
    expect(tester.getRect(find.widgetWithText(FilledButton, 'Save')).bottom, closeTo(800, 24));
  });

  testWidgets('a form taller than the pane stops at the max and keeps Save pinned', (tester) async {
    // The other direction: shrink-wrapping must not cost the form its pinned
    // footer — the reason showFormPane builds its own action row instead of
    // FormRenderer's, which would scroll out of reach.
    setWidth(tester, 900);
    addTearDown(tester.view.reset);
    final context = await pumpHost(tester);

    unawaited(showFormPane(context, formDefinition: formOf(20), initialState: const {}));
    await tester.pumpAndSettle();

    expect(tester.getSize(card()).height, maxPaneHeightOf(tester));
    expect(tester.getRect(find.widgetWithText(FilledButton, 'Save')).bottom, lessThanOrEqualTo(tester.getRect(card()).bottom));
    // The fields scroll under it — the last one is off the bottom of the card.
    expect(tester.getRect(find.text('Field 19')).top, greaterThan(tester.getRect(card()).bottom));
  });
}
