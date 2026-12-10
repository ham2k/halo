// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What opens over a view draws in the view's theme (docs/design/themes.md
// §8): not in the theme of the pane it was opened from, which a dialog
// would capture, and not in the app's, which a Modal Pane would have as a
// route of its own.

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  // Three themes told apart by one color nothing else has.
  ThemeData themed(Color primary) => ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: primary).copyWith(primary: primary),
  );
  const appColor = Color(0xFF111111), viewColor = Color(0xFF222222), paneColor = Color(0xFF333333), laterColor = Color(0xFF444444);

  /// A view in its own theme, with a pane inside it in another, in an app in
  /// a third. Answers the contexts of the pane and of the Navigator, which is
  /// in no view: a command or a dropped file opens from there.
  Future<({BuildContext pane, BuildContext navigator})> pumpView(
    WidgetTester tester, {
    ValueNotifier<ThemeData>? viewTheme,
    bool underAPage = false,
    bool withView = true,
  }) async {
    final theme = viewTheme ?? ValueNotifier(themed(viewColor));
    addTearDown(theme.dispose);
    late BuildContext pane;
    final navigator = GlobalKey<NavigatorState>();
    Widget paneOf(Widget child) => Theme(data: themed(paneColor), child: child);
    final body = paneOf(
      Builder(
        builder: (context) {
          pane = context;
          return const SizedBox.expand();
        },
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigator,
        theme: themed(appColor),
        home: Scaffold(
          body: withView ? ModalTheme(changes: theme, themeOf: (_) => theme.value, child: body) : body,
        ),
      ),
    );
    if (underAPage) {
      unawaited(navigator.currentState!.push(MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('page')))));
      await tester.pumpAndSettle();
    }
    return (pane: pane, navigator: navigator.currentContext!);
  }

  Color opened(WidgetTester tester) => Theme.of(tester.element(find.text('opened'))).colorScheme.primary;

  final ways = <String, void Function(BuildContext context)>{
    'a dialog': (context) => unawaited(showHaloDialog<void>(context: context, builder: (_) => const Text('opened'))),
    'a Modal Pane': (context) => unawaited(showModalPane<void>(context, builder: (_) => const Text('opened'))),
    'a top pane': (context) => unawaited(showTopModalPane<void>(context, builder: (_) => const Text('opened'))),
  };

  for (final MapEntry(key: what, value: open) in ways.entries) {
    testWidgets('$what opened from a pane draws in the view\'s theme, not the pane\'s or the app\'s', (tester) async {
      final contexts = await pumpView(tester);
      open(contexts.pane);
      await tester.pumpAndSettle();
      expect(opened(tester), viewColor);
    });

    // A command, a key or a file dropped on the window opens from the
    // Navigator, which is above every view.
    testWidgets('$what opened from above the view draws in the theme of the view on screen', (tester) async {
      final contexts = await pumpView(tester);
      open(contexts.navigator);
      await tester.pumpAndSettle();
      expect(opened(tester), viewColor);
    });

    // The view is still mounted under the page, and no longer what the
    // operator is looking at.
    testWidgets('$what opened over a page that covers the view does not take the view\'s theme', (tester) async {
      final contexts = await pumpView(tester, underAPage: true);
      open(contexts.navigator);
      await tester.pumpAndSettle();
      expect(opened(tester), appColor);
    });

    // Settings is one of these, and is where the theme is changed: a theme
    // taken when it opened would leave it in the old colors until closed.
    testWidgets('$what follows the view\'s theme while it is open', (tester) async {
      final theme = ValueNotifier(themed(viewColor));
      final contexts = await pumpView(tester, viewTheme: theme);
      open(contexts.pane);
      await tester.pumpAndSettle();
      theme.value = themed(laterColor);
      await tester.pumpAndSettle();
      expect(opened(tester), laterColor);
    });
  }

  // A layout being edited changes the view's theme by building the view
  // again, and tells nothing through `changes`. What is open over the view
  // is a route beside it, which that build does not reach.
  for (final MapEntry(key: what, value: open) in ways.entries) {
    testWidgets('$what follows a theme the view is built again in, with no change announced', (tester) async {
      final never = ValueNotifier(0);
      addTearDown(never.dispose);
      final first = themed(viewColor), later = themed(laterColor);
      var theme = first;
      late StateSetter rebuild;
      late BuildContext pane;
      await tester.pumpWidget(
        MaterialApp(
          theme: themed(appColor),
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) {
                rebuild = setState;
                return ModalTheme(
                  changes: never,
                  themeOf: (_) => theme,
                  child: Builder(
                    builder: (context) {
                      pane = context;
                      return const SizedBox.expand();
                    },
                  ),
                );
              },
            ),
          ),
        ),
      );
      open(pane);
      await tester.pumpAndSettle();
      expect(opened(tester), viewColor);
      rebuild(() => theme = later);
      await tester.pumpAndSettle();
      expect(opened(tester), laterColor);
    });
  }

  testWidgets('what opens from a dialog draws in the view\'s theme as the dialog does', (tester) async {
    final contexts = await pumpView(tester, underAPage: false);
    late BuildContext dialog;
    unawaited(
      showModalPane<void>(
        contexts.pane,
        builder: (context) {
          dialog = context;
          return const Text('first');
        },
      ),
    );
    await tester.pumpAndSettle();
    unawaited(showHaloDialog<void>(context: dialog, builder: (_) => const Text('opened')));
    await tester.pumpAndSettle();
    expect(opened(tester), viewColor);
  });

  // With no view naming a theme, nothing here changes what a dialog draws
  // in: the theme where it was opened, as the framework captures it.
  testWidgets('with no view naming one, a dialog keeps the theme it was opened in', (tester) async {
    final contexts = await pumpView(tester, withView: false);
    unawaited(showHaloDialog<void>(context: contexts.pane, builder: (_) => const Text('opened')));
    await tester.pumpAndSettle();
    expect(opened(tester), paneColor);
    Navigator.of(contexts.navigator).pop();
    await tester.pumpAndSettle();
    unawaited(showModalPane<void>(contexts.pane, builder: (_) => const Text('opened')));
    await tester.pumpAndSettle();
    expect(opened(tester), appColor);
  });
}
