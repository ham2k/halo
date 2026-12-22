// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Every dialog is banded: header and footer in the band colour around a
// surface-coloured content area — near-white in light mode, near-black in
// dark.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';

void main() {
  // The footer's full width. `find.byType(OverflowBar)` is only the TRAILING
  // group now — destructive sits outside it — so measuring edges against the
  // bar would compare a button to the group it is deliberately not in.
  // The footer's own box: the private layout haloDialogFooterRow returns, around the closing group.
  Finder footerRow() =>
      find.ancestor(of: find.byType(OverflowBar), matching: find.byWidgetPredicate((widget) => widget.runtimeType.toString() == '_FooterLines')).first;
  Future<ThemeData> pump(WidgetTester tester, Brightness brightness) async {
    final theme = buildHaLoTheme(brightness);
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: const Scaffold(
          body: HaloDialog(title: Text('Title'), content: Text('Body'), actions: [Text('OK')]),
        ),
      ),
    );
    return theme;
  }

  // The card colour IS the band colour — the header and footer are just it
  // showing around the content, so there's no separate band widget to find.
  Finder contentSurface(ThemeData theme) =>
      find.descendant(of: find.byType(HaloDialog), matching: find.byWidgetPredicate((w) => w is Material && w.color == theme.colorScheme.surface));

  // A dialog's card is the band a Modal Pane's chrome paints. Each of the
  // four is a color nothing else in the theme has, so a card left on the
  // scheme's container, or a body left on the scheme's surface, fails.
  testWidgets('a dialog paints its card, body, title and shadow from the dialog tokens', (tester) async {
    const card = Color(0xFF100001), body = Color(0xFF100002), title = Color(0xFF100003), shadow = Color(0x55100004);
    await tester.pumpWidget(
      MaterialApp(
        theme: buildHaLoThemeFrom(
          HaloTokens(
            resolveTheme(
              key: 'test',
              mode: ColorMode.light,
              tokens: {
                ...ham2kThemeTokens,
                'dialog.header': ThemeLiteral(card.toARGB32()),
                'dialog.background': ThemeLiteral(body.toARGB32()),
                'dialog.headerText': ThemeLiteral(title.toARGB32()),
                'dialog.shadow': ThemeLiteral(shadow.toARGB32()),
              },
            ),
          ),
        ),
        home: const Scaffold(
          body: HaloDialog(title: Text('Title'), content: Text('Body'), actions: [Text('OK')]),
        ),
      ),
    );

    // What reaches the canvas, after anything Material does to the color it
    // was handed.
    final painted = tester.widget<PhysicalShape>(find.descendant(of: find.byType(Dialog), matching: find.byType(PhysicalShape)).first);
    expect(painted.color, card);
    expect(painted.shadowColor, shadow);
    expect(tester.widget<Material>(find.ancestor(of: find.text('Body'), matching: find.byType(Material)).first).color, body);
    expect(DefaultTextStyle.of(tester.element(find.text('Title'))).style.color, title);
  });

  testWidgets('light mode: bands in the Modal Pane band, content on near-white surface', (tester) async {
    final theme = await pump(tester, Brightness.light);

    expect(tester.widget<Dialog>(find.byType(Dialog)).backgroundColor, const Color(0xFFC4D6DE));
    expect(contentSurface(theme), findsOneWidget);
    expect(theme.colorScheme.surface, const Color(0xFFFBFCFE));
  });

  testWidgets('dark mode: content is the near-black surface, still distinct from the bands', (tester) async {
    final theme = await pump(tester, Brightness.dark);

    expect(tester.widget<Dialog>(find.byType(Dialog)).backgroundColor, const Color(0xFF394B52));
    expect(contentSurface(theme), findsOneWidget);
    expect(theme.colorScheme.surface, const Color(0xFF191C1E));
  });

  testWidgets('stays within the width cap even when the content is enormous', (tester) async {
    // Regression: showDialog hands its builder TIGHT full-screen constraints,
    // so showHaloDialog's ConstrainedBox silently did nothing until it was
    // wrapped in a Center — a 5000px-wide child rendered a 720px card on an
    // 800px screen, blowing straight past the cap.
    await tester.pumpWidget(
      MaterialApp(
        theme: buildHaLoTheme(Brightness.light),
        home: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () => showHaloDialog<void>(
              context: context,
              builder: (_) => const HaloDialog(
                title: Text('Wide'),
                content: SizedBox(width: 5000, child: Text('very wide content')),
              ),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    final card = tester.getSize(find.descendant(of: find.byType(Dialog), matching: find.byType(Material)).first);
    expect(card.width, lessThanOrEqualTo(maxDialogWidth));
  });

  testWidgets('a row inset captured from the calling pane does not reach the dialog', (tester) async {
    // The trap: `showDialog` re-installs the inherited themes in force where
    // it was called, and a settings pane's ambient ListTileTheme carries its
    // centring offset — so the dialog's own rows indent by a settings pane's
    // width unless the shell puts the row theme back.
    //
    // Measured against the SAME dialog opened with nothing ambient, not
    // against a threshold: the fix has to leave every dialog that never had a
    // theme to inherit exactly where it was, and a bound that only rules out
    // the 220px leak would pass for any inset this shell invented instead.
    Future<double> rowLeft({EdgeInsets? ambient}) async {
      Widget app = MaterialApp(
        theme: buildHaLoTheme(Brightness.light),
        home: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () => showHaloDialog<void>(
              context: context,
              builder: (_) => const HaloDialog(
                title: Text('T'),
                wide: true,
                content: ListTile(title: Text('a row')),
              ),
            ),
            child: const Text('open'),
          ),
        ),
      );
      if (ambient != null) app = ListTileTheme.merge(contentPadding: ambient, child: app);
      await tester.pumpWidget(app);
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      final card = tester.getRect(find.descendant(of: find.byType(Dialog), matching: find.byType(Material)).first);
      final left = tester.getRect(find.text('a row')).left - card.left;
      // Dismiss, or the next open taps this dialog's barrier instead.
      tester.state<NavigatorState>(find.byType(Navigator).last).pop();
      await tester.pumpAndSettle();
      return left;
    }

    expect(await rowLeft(ambient: const EdgeInsets.symmetric(horizontal: 220)), await rowLeft());
  });

  testWidgets('a plain prompt stays compact; wide dialogs get the full cap', (tester) async {
    Future<double> cardWidth({required bool wide}) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => showHaloDialog<void>(
                context: context,
                builder: (_) => HaloDialog(
                  title: const Text('T'),
                  wide: wide,
                  // Far wider than either cap, so the cap is what's measured.
                  content: const SizedBox(width: 5000, child: Text('x')),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      final width = tester.getSize(find.descendant(of: find.byType(Dialog), matching: find.byType(Material)).first).width;
      // Dismiss, or the next measurement taps this dialog's barrier instead of
      // the button and just re-measures this one.
      tester.state<NavigatorState>(find.byType(Navigator).last).pop();
      await tester.pumpAndSettle();
      return width;
    }

    expect(await cardWidth(wide: false), compactDialogWidth);
    // Wide sits between the two caps: maxDialogWidth less Dialog's own insets.
    final wideWidth = await cardWidth(wide: true);
    expect(wideWidth, greaterThan(compactDialogWidth));
    expect(wideWidth, lessThanOrEqualTo(maxDialogWidth));
  });

  testWidgets('the header matches a view header: same type, same height', (tester) async {
    final theme = await pump(tester, Brightness.light);
    final appBarTitle = theme.appBarTheme.titleTextStyle!;

    // Same family/size/weight as an AppBar title, recoloured for the band.
    final style = DefaultTextStyle.of(tester.element(find.text('Title'))).style;
    expect(style.fontFamily, appBarTitle.fontFamily);
    expect(style.fontSize, appBarTitle.fontSize);
    expect(style.fontWeight, appBarTitle.fontWeight);
    expect(style.color, theme.colorScheme.onSurface);

    // And the band is a view header tall.
    final header = find.ancestor(of: find.text('Title'), matching: find.byType(ConstrainedBox)).first;
    expect(tester.getSize(header).height, theme.appBarTheme.toolbarHeight);
  });

  group('a title that does not fit shrinks before it wraps', () {
    // A dialog title is 16.5pt RobotoSlab at its heaviest weight in a band of
    // about 350 logical pixels — titles that do not fit are the normal case,
    // not the exception. Wrapping every one of them would make a two-line
    // band the usual sight, so the shrink comes first and the band grows only
    // where the words genuinely need the room.
    Future<double> pumpTitle(WidgetTester tester, String title) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: Scaffold(
            body: HaloDialog(title: Text(title), content: const Text('Body')),
          ),
        ),
      );
      await tester.pumpAndSettle();
      return tester.getSize(find.byType(HaloDialogHeader)).height;
    }

    double fontOf(WidgetTester tester, String title) => tester.widget<Text>(find.text(title)).style!.fontSize!;

    testWidgets('a short one is untouched, and the band is exactly a view header tall', (tester) async {
      final height = await pumpTitle(tester, 'Title');
      final theme = Theme.of(tester.element(find.text('Title')));
      expect(height, theme.appBarTheme.toolbarHeight);
      // Not shrunk: the ratio only applies when the natural width overruns.
      expect(fontOf(tester, 'Title'), theme.appBarTheme.titleTextStyle!.fontSize);
    });

    testWidgets('one a little too wide is shrunk onto one line rather than wrapped', (tester) async {
      // The case the shrink exists for, and the reason it comes first: this
      // title costs a few percent of size and stays one line, where wrapping
      // would have spent a whole second one on it.
      const title = 'Summits on the Air xyz';
      final height = await pumpTitle(tester, title);
      final theme = Theme.of(tester.element(find.text(title)));
      final base = theme.appBarTheme.titleTextStyle!.fontSize!;
      expect(fontOf(tester, title), lessThan(base));
      expect(fontOf(tester, title), greaterThan(base * 0.9), reason: 'a tenth is the floor, not the target');
      expect(tester.getSize(find.text(title)).height, lessThan(base * 1.5), reason: 'that is one line');
      expect(height, theme.appBarTheme.toolbarHeight);
    });

    testWidgets('one too wide even at the floor wraps to a second line', (tester) async {
      // Past the floor there is nothing left worth shrinking, and the choice
      // is between losing the end of the words and a second line. The band's
      // own minimum happens to hold two shrunken lines, which is why the
      // floor is a tenth and not a quarter — at a quarter both lines fit with
      // room to spare and the result reads as a mistake.
      const title = 'Summits on the Air (SOTA)';
      final height = await pumpTitle(tester, title);
      final theme = Theme.of(tester.element(find.text(title)));
      final base = theme.appBarTheme.titleTextStyle!.fontSize!;
      expect(tester.getSize(find.text(title)).height, greaterThan(base * 1.5), reason: 'that is two lines');
      expect(height, theme.appBarTheme.toolbarHeight);
      // Bounded: the header takes its height before the body gets any, so a
      // title left to wrap freely would squeeze the content to nothing.
      expect(tester.widget<Text>(find.text(title)).maxLines, 2);
    });

    testWidgets('and where two lines cannot fit the band, the band grows', (tester) async {
      // The OS accessibility text scale composes on top of everything the app
      // does, so a title the app cannot shrink out of is normal at a large
      // one. The band is a floor, not a cage.
      await tester.pumpWidget(
        MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: const MediaQuery(
            data: MediaQueryData(textScaler: TextScaler.linear(1.6)),
            child: Scaffold(
              body: HaloDialog(title: Text('Parks on the Air (POTA)'), content: Text('Body')),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final theme = Theme.of(tester.element(find.text('Parks on the Air (POTA)')));
      expect(tester.getSize(find.byType(HaloDialogHeader)).height, greaterThan(theme.appBarTheme.toolbarHeight!));
    });

    testWidgets('a title that is not a Text is laid out as it stands', (tester) async {
      // Three call sites pass a Row, a builder and a Padding. What to shrink
      // inside an arbitrary subtree is not the header's to guess.
      await tester.pumpWidget(
        MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: const Scaffold(
            body: HaloDialog(
              title: Row(
                children: [
                  Icon(Icons.warning),
                  SizedBox(width: 8),
                  Flexible(child: Text('Kept')),
                ],
              ),
              content: Text('Body'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.warning), findsOneWidget);
      final theme = Theme.of(tester.element(find.text('Kept')));
      expect(tester.getSize(find.byType(HaloDialogHeader)).height, theme.appBarTheme.toolbarHeight);
    });
  });

  testWidgets('a Modal Pane uses the very same header as a dialog', (tester) async {
    // Regression: the pane hand-rolled its own header, so it kept headlineSmall
    // and a content-driven height while dialogs moved to the view-header type.
    await tester.pumpWidget(
      MaterialApp(
        theme: buildHaLoTheme(Brightness.light),
        home: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () => showModalPane<void>(context, title: 'Pane Title', builder: (_) => const Text('body')),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.byType(HaloDialogHeader), findsOneWidget);
    final theme = Theme.of(tester.element(find.text('Pane Title')));
    final style = DefaultTextStyle.of(tester.element(find.text('Pane Title'))).style;
    expect(style.fontFamily, theme.appBarTheme.titleTextStyle!.fontFamily);
    expect(style.fontSize, theme.appBarTheme.titleTextStyle!.fontSize);
    expect(tester.getSize(find.byType(HaloDialogHeader)).height, theme.appBarTheme.toolbarHeight);
  });

  testWidgets('cancel joins the trailing group, one deliberate gap short of the primary', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildHaLoTheme(Brightness.light),
        home: const Scaffold(
          body: HaloDialog(
            title: Text('Title'),
            content: Text('Body'),
            cancel: TextButton(onPressed: null, child: Text('Cancel')),
            actions: [FilledButton(onPressed: null, child: Text('Save'))],
          ),
        ),
      ),
    );

    final cancel = tester.getRect(find.text('Cancel'));
    final save = tester.getRect(find.text('Save'));
    // The footer's own box, not the dialog's: the Dialog fills the window, so
    // measuring against it compares button positions to the screen rather
    // than to the space the footer actually lays out in.
    final footer = tester.getRect(footerRow());

    // Cancel is immediately left of the primary, per Material.
    expect(cancel.right, lessThan(save.left));
    // And nowhere near the leading edge: pinning Cancel there instead leaves
    // this distance at the footer's padding alone, so that layout fails here
    // rather than merely looking different.
    expect(cancel.left - footer.left, greaterThan(100));

    // The gap between them is the app's one divergence from Material, so it
    // is asserted as a real distance rather than left to look right. Measured
    // between the LABELS, so it carries the buttons' own padding too — the
    // floor only has to prove the deliberate gap is there and larger than the
    // Space.md separating ordinary neighbours.
    expect(save.left - cancel.right, greaterThan(haloDialogCancelGap));
  });

  testWidgets('destructive stays alone at the leading edge, far from the primary', (tester) async {
    // `wide`, because four verbs do not fit a compact dialog and the footer
    // correctly STACKS instead — see the test below, which covers that case.
    // This one is about the side-by-side order, so it needs the room for it.
    await tester.pumpWidget(
      MaterialApp(
        theme: buildHaLoTheme(Brightness.light),
        home: const Scaffold(
          body: HaloDialog(
            wide: true,
            title: Text('Title'),
            content: Text('Body'),
            destructive: TextButton(onPressed: null, child: Text('Remove')),
            secondary: TextButton(onPressed: null, child: Text('Report')),
            cancel: TextButton(onPressed: null, child: Text('Cancel')),
            actions: [FilledButton(onPressed: null, child: Text('Save'))],
          ),
        ),
      ),
    );

    final remove = tester.getRect(find.text('Remove'));
    final report = tester.getRect(find.text('Report'));
    final cancel = tester.getRect(find.text('Cancel'));
    final save = tester.getRect(find.text('Save'));
    final footer = tester.getRect(footerRow());
    final trailingGroup = tester.getRect(find.byType(OverflowBar));

    // A verb that destroys the operator's work sits at the leading edge, as
    // far from Save as the row allows — the whole reason it is a slot and not
    // just another action. It is outside the trailing group entirely.
    expect(remove.left - footer.left, lessThan(20));
    expect(remove.right, lessThanOrEqualTo(trailingGroup.left));
    // Order within the trailing group: secondary, cancel, then the primary.
    // Cancel stays immediately beside Save so the gap separates that pair and
    // not some other one.
    expect(report.right, lessThan(cancel.left));
    expect(cancel.right, lessThan(save.left));
    // The wide gap belongs to the cancel/primary pair specifically, not to
    // every neighbour in the group: secondary sits at the ordinary spacing.
    expect(save.left - cancel.right, greaterThan(cancel.left - report.right));
  });

  testWidgets('a footer with only a primary keeps it at the trailing edge', (tester) async {
    // spaceBetween aligns a lone child to the START, so the empty leading
    // placeholder is load-bearing: without it every footer that has no
    // destructive action — nearly all of them — throws its buttons to the
    // wrong edge.
    await tester.pumpWidget(
      MaterialApp(
        theme: buildHaLoTheme(Brightness.light),
        home: const Scaffold(
          body: HaloDialog(
            title: Text('Title'),
            content: Text('Body'),
            actions: [FilledButton(onPressed: null, child: Text('Done'))],
          ),
        ),
      ),
    );

    final done = tester.getRect(find.text('Done'));
    final footer = tester.getRect(footerRow());
    // The label sits one button-padding in from the footer's trailing edge,
    // i.e. the button itself is flush with it.
    expect(footer.right - done.right, lessThan(32));
  });

  testWidgets('a cancel-only footer aligns to the same edge as a primary-only one', (tester) async {
    // The gap belongs BETWEEN cancel and the primary. Emitted when there is no
    // primary it becomes trailing padding inside a min-width Row, and every
    // dialog whose one button is Done — most of the ones this convention
    // creates — sits a gap's width short of where every other footer's button
    // lands. Measured against the actions-only case rather than a constant, so
    // the two shapes are held to each other.
    Future<double> inset({required bool useCancelSlot}) async {
      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey(useCancelSlot),
          theme: buildHaLoTheme(Brightness.light),
          home: Scaffold(
            body: HaloDialog(
              title: const Text('T'),
              content: const Text('B'),
              cancel: useCancelSlot ? const TextButton(onPressed: null, child: Text('Done')) : null,
              actions: useCancelSlot ? const [] : const [TextButton(onPressed: null, child: Text('Done'))],
            ),
          ),
        ),
      );
      final button = tester.getRect(find.widgetWithText(TextButton, 'Done'));
      return tester.getRect(footerRow()).right - button.right;
    }

    expect(await inset(useCancelSlot: true), await inset(useCancelSlot: false));
  });

  testWidgets('four verbs on a compact dialog stack instead of overflowing', (tester) async {
    // The fallback the OverflowBar exists for: a Row would paint red stripes
    // across the primary action rather than give ground. The groups stack,
    // trailing edge aligned, so the primary stays where the thumb expects it.
    await tester.pumpWidget(
      MaterialApp(
        theme: buildHaLoTheme(Brightness.light),
        home: const Scaffold(
          body: HaloDialog(
            title: Text('Title'),
            content: Text('Body'),
            destructive: TextButton(onPressed: null, child: Text('Remove')),
            secondary: TextButton(onPressed: null, child: Text('Report')),
            cancel: TextButton(onPressed: null, child: Text('Cancel')),
            actions: [FilledButton(onPressed: null, child: Text('Save'))],
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    final remove = tester.getRect(find.text('Remove'));
    final save = tester.getRect(find.text('Save'));
    // Deliberately also covered WITHOUT a destructive, below: a footer whose
    // leading slot is empty is the shape almost every dialog has, and it is
    // the one where an OverflowBar handed a pre-grouped Row silently stops
    // stacking — the Row clamps itself to maxWidth and reports that it fits.
    // Stacked, not side by side: the destructive group is on its own line
    // above the trailing group.
    expect(remove.bottom, lessThanOrEqualTo(save.top));
    // Still trailing-aligned, so Save has not wandered to the leading edge.
    final footer = tester.getRect(footerRow());
    expect(footer.right - save.right, lessThan(32));
  });

  testWidgets('four verbs on a phone take two lines: Remove across from Report, then Cancel beside Save', (tester) async {
    // Stacking the trailing group alone leaves Remove beside a column of three buttons, Report
    // over Cancel over Save. The pair that closes the pane keeps a line, and the other two share one.
    await tester.pumpWidget(
      MaterialApp(
        theme: buildHaLoTheme(Brightness.light),
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 340,
              child: haloDialogFooterRow(
                destructive: TextButton.icon(onPressed: null, icon: const Icon(Icons.delete_outline), label: const Text('Remove')),
                secondary: const TextButton(onPressed: null, child: Text('Report')),
                cancel: const TextButton(onPressed: null, child: Text('Cancel')),
                actions: const [FilledButton(onPressed: null, child: Text('Save'))],
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    final footer = tester.getRect(footerRow());
    final remove = tester.getRect(find.text('Remove'));
    final report = tester.getRect(find.text('Report'));
    final cancel = tester.getRect(find.text('Cancel'));
    final save = tester.getRect(find.text('Save'));
    expect(report.center.dy, remove.center.dy, reason: 'Report shares the first line with Remove');
    expect(save.center.dy, cancel.center.dy, reason: 'Cancel and Save share the second line');
    expect(report.bottom, lessThan(save.top));
    expect(footer.right - report.right, lessThan(32), reason: 'Report at the trailing edge, across from Remove');
    expect(footer.right - save.right, lessThan(32));
  });

  testWidgets('a footer with no destructive still stacks rather than overflowing', (tester) async {
    // The configuration almost every dialog has, and the one a grouped-Row
    // footer cannot stack at all: with the leading slot empty the bar sees a
    // single child that has clamped itself to maxWidth, concludes it fits, and
    // lets it paint red stripes instead.
    await tester.pumpWidget(
      MaterialApp(
        theme: buildHaLoTheme(Brightness.light),
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 220,
              child: haloDialogFooterRow(
                cancel: const TextButton(onPressed: null, child: Text('Cancelar')),
                actions: const [FilledButton(onPressed: null, child: Text('Guardar operación'))],
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull, reason: 'a footer this narrow must stack, not overflow');
    final cancel = tester.getRect(find.text('Cancelar'));
    final save = tester.getRect(find.text('Guardar operación'));
    expect(cancel.center.dy, isNot(save.center.dy));
  });

  testWidgets('beside tools, the trailing group still stacks rather than overflowing', (tester) async {
    // Tools take the room the trailing group leaves; held to its buttons'
    // own width with nothing to bound it, the group could never stack, and
    // a narrow footer would paint red stripes past its edge instead.
    await tester.pumpWidget(
      MaterialApp(
        theme: buildHaLoTheme(Brightness.light),
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 260,
              child: haloDialogFooterRow(
                tools: const TextButton(onPressed: null, child: Text('Restablecer')),
                cancel: const TextButton(onPressed: null, child: Text('Cancelar')),
                actions: const [FilledButton(onPressed: null, child: Text('Guardar'))],
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull, reason: 'a footer this narrow must stack, not overflow');
    expect(tester.getRect(find.text('Cancelar')).center.dy, isNot(tester.getRect(find.text('Guardar')).center.dy));
  });

  testWidgets('a dialog whose only footer button is a tool still has its footer', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildHaLoTheme(Brightness.light),
        home: const Scaffold(
          body: HaloDialog(
            content: Text('Body'),
            tools: TextButton(onPressed: null, child: Text('Reset')),
          ),
        ),
      ),
    );
    expect(find.text('Reset'), findsOneWidget);
  });

  testWidgets('with no cancel, actions still pack to the trailing edge as before', (tester) async {
    await pump(tester, Brightness.light);
    final actionsRight = tester.getTopRight(find.text('OK')).dx;
    final cardRight = tester.getTopRight(find.descendant(of: find.byType(Dialog), matching: find.byType(Material)).first).dx;

    // OK hugs the card's own trailing edge (minus the footer's padding) —
    // unchanged from before `cancel` existed.
    expect(cardRight - actionsRight, lessThan(40));
  });

  group('on the web', () {
    // A map's element takes the events over it, whatever Flutter paints
    // above; each of these surfaces lays an element of its own under itself.
    setUp(() => PlatformViewShield.debugOnWeb = true);
    tearDown(() => PlatformViewShield.debugOnWeb = false);

    Finder blockerUnder(String text) => find.descendant(
      of: find.ancestor(of: find.text(text), matching: find.byType(PlatformViewShield)),
      matching: find.byKey(const ValueKey('platform-view-blocker')),
    );

    Future<void> open(WidgetTester tester, Size size, void Function(BuildContext context) show) async {
      tester.view.physicalSize = size * 3;
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          theme: buildHaLoTheme(Brightness.light),
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(onPressed: () => show(context), child: const Text('open')),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
    }

    testWidgets('a dialog, over its card and no further', (tester) async {
      await open(
        tester,
        const Size(1200, 900),
        (context) => showHaloDialog<void>(
          context: context,
          builder: (_) => const HaloDialog(content: Text('dialog')),
        ),
      );
      expect(blockerUnder('dialog'), findsOneWidget);
      // The Dialog fills the whole size cap around its card; a shield that
      // size would take the tap beside the card that closes it.
      final card = tester.getRect(find.descendant(of: find.byType(Dialog), matching: find.byType(Material)).first);
      expect(tester.getRect(blockerUnder('dialog')), card);
    });

    testWidgets('a SnackBar, edge to edge', (tester) async {
      await open(tester, const Size(1200, 900), (context) => ScaffoldMessenger.of(context).showSnackBar(haloSnackBar('saved')));
      final bar = tester.getRect(find.descendant(of: find.byType(SnackBar), matching: find.byType(Material)).first);
      expect(tester.getRect(blockerUnder('saved')), bar);
    });

    testWidgets('a pane as a dialog, title bar and all', (tester) async {
      await open(tester, const Size(1200, 900), (context) => showModalPane<void>(context, title: 'Pane', builder: (_) => const Text('pane body')));
      expect(blockerUnder('pane body'), findsOneWidget);
      expect(blockerUnder('Pane'), findsOneWidget);
    });

    testWidgets('a pane as the whole screen, on a phone', (tester) async {
      await open(tester, const Size(390, 800), (context) => showModalPane<void>(context, title: 'Pane', builder: (_) => const Text('pane body')));
      expect(blockerUnder('pane body'), findsOneWidget);
    });

    testWidgets("a sheet, which still reaches the window's foot", (tester) async {
      await open(tester, const Size(390, 800), (context) => showTopModalPane<void>(context, title: const Text('Sheet'), builder: (_) => const Text('short')));
      expect(blockerUnder('short'), findsOneWidget);
      // The shield's own box must pass the sheet's floor through: a loose one
      // would centre a sheet as short as its content in the room instead.
      final shield = find.ancestor(of: find.text('short'), matching: find.byType(PlatformViewShield));
      final sheet = tester.getRect(find.descendant(of: shield, matching: find.byType(Material)).first);
      expect(sheet.bottom, closeTo(800, 1));
    });
  });

  testWidgets('elsewhere a shield is its child alone: a native view would be one more for nothing', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: PlatformViewShield(child: Text('x')),
      ),
    );
    expect(find.byKey(const ValueKey('platform-view-blocker')), findsNothing);
    expect(find.byType(Stack), findsNothing);
  });

  testWidgets('header and footer are optional', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildHaLoTheme(Brightness.light),
        home: const Scaffold(body: HaloDialog(content: Text('Body only'))),
      ),
    );

    expect(find.text('Body only'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
