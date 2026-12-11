// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Which theme each part of a docked view draws in, through the real
// Operation view (docs/design/themes.md §8): the view with its header, each
// pane's body, a pane's header, and what opens over the view; and the
// layout options that say which.

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:halo_widgets/src/dock_tab.dart' show DockTab;
import 'package:ham2k_logger/config/experiments.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/extensions/extension_theme_layers.dart';
import 'package:ham2k_logger/services/sets/theme_set_category.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/dock_host.dart';
import 'package:ham2k_logger/views/dock_layouts/theme_choice.dart';
import 'package:ham2k_logger/views/dock_layouts/view_layouts.dart';
import 'package:ham2k_logger/views/operation/clock/clock_panel.dart';
import 'package:ham2k_logger/views/operation/pane_layout_options.dart';
import 'package:ham2k_logger/views/operation_view.dart';
import 'package:ham2k_logger/views/theme_scope.dart';
import 'package:material_ui/material_ui.dart';

import '../support/halo_test_support.dart';
import '../support/offered_sample_themes.dart';

const _clock = '$clockPanelId#1';

const _view = 0xFF111111, _layout = 0xFF222222, _pane = 0xFF333333;

Map<String, dynamic> _surface(String hex) => {
  'themeOverride': {
    'colors': {'surface': hex},
  },
};

/// The layout data key of the theme a view keeps for every layout of it.
const _viewThemeKey = 'operation.viewTheme';

void main() {
  /// The Operation view with a clock pane beside the logging one: the view,
  /// its layout and the clock each in whatever [viewTheme], [viewOptions]
  /// and [paneOptions] say.
  Future<HaLoServices> servicesWith({
    bool themes = true,
    Map<String, dynamic>? viewTheme,
    Map<String, dynamic>? viewOptions,
    Map<String, dynamic>? paneOptions,
  }) async {
    final HaLoHarness(:services, :settings) = await makeHaLoServices();
    await settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    await settings.recordOnboardingShown(OnboardingFlows.operationSheet);
    await settings.setExperimentEnabled('layouts', true);
    await settings.setExperimentEnabled(kThemesExperiment, themes);
    await offerSampleThemes(settings, also: [clubTheme()]);
    await settings.setLayoutData(
      LayoutKeys.operationDock,
      DockSplit(
        Axis.horizontal,
        [
          DockGroup(['logging']),
          DockGroup([_clock]),
        ],
        [2, 1],
      ).toJson(),
    );
    await settings.setLayoutData(LayoutKeys.operationPaneOptions, {
      _clock: {'showHeader': true, ...?paneOptions},
    });
    if (viewOptions != null) await settings.setLayoutData(LayoutKeys.operationViewOptions, viewOptions);
    if (viewTheme != null) await settings.setLayoutData(_viewThemeKey, viewTheme);
    return services;
  }

  Future<DockHost> pumpWide(WidgetTester tester, HaLoServices services) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final operation = await services.operations.create(stationCall: 'KI2D');
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: OperationView(services: services, operationUuid: operation.uuid),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return tester.state(find.byType(OperationView)) as DockHost;
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  }

  ThemeData themeAt(WidgetTester tester, Finder finder) => Theme.of(tester.element(finder.first));
  int surfaceAt(WidgetTester tester, Finder finder) => themeAt(tester, finder).colorScheme.surface.toARGB32();

  final header = find.byType(AppBar);
  final pane = find.byType(ClockPanel);
  final paneHeader = find.byType(DockTab);

  testWidgets('the view and its header take the layout\'s colors, a pane\'s body its own, and the pane\'s header stays the layout\'s', (tester) async {
    final services = await servicesWith(viewOptions: _surface('#222222'), paneOptions: _surface('#333333'));
    await pumpWide(tester, services);
    final app = services.themes.themeFor(Brightness.light).colorScheme.surface.toARGB32();
    expect({app, _layout, _pane}, hasLength(3), reason: 'three themes to tell apart');

    expect(surfaceAt(tester, header), _layout);
    expect(surfaceAt(tester, pane), _pane);
    // A pane's header is the layout's chrome: in the pane's colors, a row of
    // tabs would be one color per tab.
    expect(paneHeader, findsWidgets);
    expect(surfaceAt(tester, paneHeader), _layout);

    // A pane paints no ground of its own and shows the view's through: its
    // text in its own theme over the view's ground is dark on dark for a
    // pane set to the other mode.
    final ground = tester.widget<Material>(find.ancestor(of: pane, matching: find.byType(Material)).first);
    expect(ground.color, themeAt(tester, pane).scaffoldBackgroundColor);
    await unmount(tester);
  });

  // The decision recorded in themes.md §8: what opens over a view is the
  // view's, so that a dialog does not change colors with the pane the
  // operator happened to open it from.
  testWidgets('a dialog opened from a pane draws in the view\'s colors, not the pane\'s', (tester) async {
    final services = await servicesWith(viewOptions: _surface('#222222'), paneOptions: _surface('#333333'));
    await pumpWide(tester, services);
    late ThemeData dialog;
    unawaited(
      showHaloDialog<void>(
        context: tester.element(pane),
        builder: (context) {
          dialog = Theme.of(context);
          return const HaloDialog(title: Text('Over the view'), content: SizedBox());
        },
      ),
    );
    await tester.pumpAndSettle();
    expect(dialog.colorScheme.surface.toARGB32(), _layout);
    Navigator.of(tester.element(find.text('Over the view'))).pop();
    await tester.pumpAndSettle();
    await unmount(tester);
  });

  // The view's theme is kept outside any one layout: a layout made later, or
  // switched to, is under it without having been told.
  testWidgets('the view\'s theme is under every layout of it, and a layout\'s own is over that', (tester) async {
    final services = await servicesWith(viewTheme: _surface('#111111'), paneOptions: _surface('#333333'));
    final host = await pumpWide(tester, services);
    expect(surfaceAt(tester, header), _view);

    await host.duplicateLayout(ViewLayouts.defaultId, 'Contest');
    await tester.pumpAndSettle();
    expect(host.viewLayouts.active, isNot(ViewLayouts.defaultId));
    expect(surfaceAt(tester, header), _view);

    host.startLayoutEditing();
    host.viewOptions = PaneLayoutOptions.fromJson(_surface('#222222'));
    host.saveLayout();
    await tester.pumpAndSettle();
    expect(surfaceAt(tester, header), _layout);
    expect(surfaceAt(tester, pane), _pane, reason: 'the pane\'s override is over the layout\'s');

    host.switchLayout(ViewLayouts.defaultId);
    await tester.pumpAndSettle();
    expect(surfaceAt(tester, header), _view, reason: 'the other layout\'s override stayed with it');
    await unmount(tester);
  });

  // An extension's layer is read where the view builds its places: without
  // the view listening, a layer laid while it is open would draw only at the
  // next rebuild something else caused.
  testWidgets('an extension\'s layers draw at once, over the operator\'s, at the view, its layout or a pane', (tester) async {
    final services = await servicesWith(paneOptions: _surface('#333333'));
    final host = await pumpWide(tester, services);
    final layers = services.extensions.themeLayers;
    ExtensionThemeLayer layer(ThemeLayerScope scope, String hex) => ExtensionThemeLayer('coach', scope, {
      'colors': {'surface': hex},
    });

    layers.put('logs', layer((view: 'logs', layout: null, panel: null), '#444444'));
    await tester.pump();
    expect(surfaceAt(tester, header), isNot(0xFF444444), reason: 'another view\'s layer is not this one\'s');

    layers.put('view', layer((view: 'operation', layout: null, panel: null), '#444444'));
    await tester.pump();
    expect(surfaceAt(tester, header), 0xFF444444);
    expect(surfaceAt(tester, pane), _pane, reason: 'the pane\'s own override is a scope further in');

    layers.put('layout', layer((view: 'operation', layout: host.viewLayouts.active, panel: null), '#555555'));
    await tester.pump();
    expect(surfaceAt(tester, header), 0xFF555555);

    // An extension names a panel by its descriptor; the pane holds an
    // instance of it, and matching ids exactly would never reach it.
    layers.put('panel', layer((view: 'operation', layout: null, panel: clockPanelId), '#777777'));
    await tester.pump();
    expect(surfaceAt(tester, pane), 0xFF777777);

    layers.put('pane', layer((view: 'operation', layout: null, panel: _clock), '#666666'));
    await tester.pump();
    expect(surfaceAt(tester, pane), 0xFF666666, reason: 'a layer naming the instance is further in than one naming its panel');

    layers.clearExtension('coach');
    await tester.pump();
    expect(surfaceAt(tester, header), services.themes.themeFor(Brightness.light).colorScheme.surface.toARGB32());
    expect(surfaceAt(tester, pane), _pane);
    await unmount(tester);
  });

  // Light and Dark are the same choice they were before themes, one level
  // further out: a layout set to Dark under a light header would be a dark
  // dock with a light bar across it.
  testWidgets('a layout set to a mode turns its header too, and a pane set to the other keeps its own colors', (tester) async {
    final services = await servicesWith(viewOptions: {'themeMode': 'dark'}, paneOptions: {'themeMode': 'light', ..._surface('#333333')});
    await pumpWide(tester, services);
    expect(themeAt(tester, header).brightness, Brightness.dark);
    expect(themeAt(tester, paneHeader).brightness, Brightness.dark);
    expect(themeAt(tester, pane).brightness, Brightness.light);
    expect(surfaceAt(tester, pane), _pane);
    await unmount(tester);
  });

  // The view's theme is edited from the layout's options, so it leaves edit
  // mode the way the rest does: a theme that outlived Discard would be the
  // one change in the dialog that could not be taken back.
  testWidgets('the theme for every layout is part of the layout being edited: discarded with it, and saved with it', (tester) async {
    final services = await servicesWith();
    final host = await pumpWide(tester, services);
    final app = surfaceAt(tester, header);

    void set() {
      host.startLayoutEditing();
      host.viewTheme = PaneLayoutOptions.fromJson(_surface('#111111'));
      tester.element(find.byType(OperationView)).markNeedsBuild();
    }

    host.startLayoutEditing();
    expect(host.layoutDraftChanged, isFalse);
    set();
    await tester.pumpAndSettle();
    expect(surfaceAt(tester, header), _view, reason: 'drawn while it is still a draft');
    // Leaving for another layout asks only about a draft that changed:
    // unasked, this one would be dropped on the way.
    expect(host.layoutDraftChanged, isTrue);
    host.revertLayout();
    await tester.pumpAndSettle();
    expect(surfaceAt(tester, header), app);
    expect(services.settings.layoutData(_viewThemeKey), isNull);

    set();
    host.saveLayout();
    await tester.pumpAndSettle();
    expect(surfaceAt(tester, header), _view);
    expect(services.settings.layoutData(_viewThemeKey), _surface('#111111'));
    await unmount(tester);
  });

  group('in the layout\'s options', () {
    Future<DockHost> openViewOptions(WidgetTester tester, HaLoServices services) async {
      final host = await pumpWide(tester, services);
      host.startLayoutEditing();
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel(t.operation.layout.viewOptions));
      await tester.pumpAndSettle();
      return host;
    }

    Finder select(String label) => find.widgetWithText(ThemeChoiceField, label);

    Future<void> pick(WidgetTester tester, String label, String option) async {
      await tester.ensureVisible(select(label));
      await tester.tap(find.descendant(of: select(label), matching: find.byType(DropdownButtonFormField<String>)));
      await tester.pumpAndSettle();
      await tester.tap(find.text(option).last);
      await tester.pumpAndSettle();
    }

    Future<void> close(WidgetTester tester) async {
      await tester.tap(find.text(t.common.done).last);
      await tester.pumpAndSettle();
    }

    testWidgets('the theme select offers the app\'s, the two modes, every theme and an override, and what is picked is drawn', (tester) async {
      final services = await servicesWith();
      final host = await openViewOptions(tester, services);
      expect(find.text(t.settings.theme.title), findsNothing, reason: 'the select took Theme Mode\'s place');

      await tester.tap(find.descendant(of: select(t.themes.label), matching: find.byType(DropdownButtonFormField<String>)));
      await tester.pumpAndSettle();
      for (final option in [
        t.operation.layout.paneInherit,
        t.settings.theme.light,
        t.settings.theme.dark,
        'Night Ops',
        'High Contrast',
        t.themes.overrideOption,
      ]) {
        expect(find.text(option), findsWidgets, reason: option);
      }
      expect(find.text('Club Themes'), findsOneWidget, reason: 'the extension\'s name under its theme');
      await tester.tap(find.text('Club Colors').last);
      await tester.pumpAndSettle();
      expect(find.text('Club Themes'), findsNothing, reason: 'the closed select has one line: the theme\'s name');
      expect(host.viewOptions.themeOverride, {'theme': clubThemeId});
      await pick(tester, t.themes.label, 'Night Ops');
      expect(host.viewOptions.themeOverride, {'theme': nightOpsId});
      expect(host.viewOptions.themeMode, isNull);
      expect(themeAt(tester, header).brightness, Brightness.dark, reason: 'a theme made for dark, in the header too');

      await pick(tester, t.themes.label, t.settings.theme.dark);
      expect(host.viewOptions.themeOverride, isNull, reason: 'a mode is the choice, not a mode added to the theme');
      expect(host.viewOptions.themeMode, 'dark');
      expect(themeAt(tester, header).colorScheme, services.themes.themeFor(Brightness.dark).colorScheme);

      await pick(tester, t.themes.label, t.operation.layout.paneInherit);
      expect(host.viewOptions.themeLayer, isNull);
      await close(tester);
      await unmount(tester);
    });

    testWidgets('Override… takes colors as a theme file writes them, says what is wrong as they are typed, and keeps what is left', (tester) async {
      final services = await servicesWith();
      final host = await openViewOptions(tester, services);
      await pick(tester, t.themes.label, t.themes.overrideOption);
      expect(find.textContaining('Theme Override'), findsOneWidget);
      final text = find.descendant(of: find.byType(HaloDialog).last, matching: find.byType(TextField));
      FilledButton done() => tester.widget(find.descendant(of: find.byType(HaloDialog).last, matching: find.byType(FilledButton)));

      // The example is several lines of what an override looks like: at the
      // ink of typed text it reads as one already written.
      expect(tester.widget<TextField>(text).decoration!.hintStyle!.color!.a, closeTo(0.38, 0.01));

      await tester.enterText(text, 'colors: [');
      await tester.pump();
      expect(find.text(t.themes.overrideUnreadable), findsOneWidget);
      expect(find.textContaining('line 1: '), findsOneWidget, reason: 'where the parser stopped');
      expect(done().onPressed, isNull, reason: 'nothing in it to keep');

      await tester.enterText(text, 'colors:\n  surface: "#445566"\n  notAToken: "#000000"\ntheme: night-ops\n');
      await tester.pump();
      expect(find.text('2 problems'), findsOneWidget);
      expect(find.textContaining('notAToken'), findsWidgets);
      expect(find.textContaining('"theme" is chosen above'), findsOneWidget);
      expect(done().onPressed, isNotNull, reason: 'what is wrong inside is said and kept, as in a theme');

      await tester.enterText(text, 'colors:\n  surface: "#445566"\n');
      await tester.pump();
      expect(find.textContaining('problem'), findsNothing);
      await tester.tap(find.text(t.common.save).last);
      await tester.pumpAndSettle();
      expect(host.viewOptions.themeOverride, {
        'colors': {'surface': '#445566'},
      });
      expect(surfaceAt(tester, header), 0xFF445566);
      // Picking Override… again would change nothing in a select that already
      // says it: the button is the way back into the text.
      expect(find.text(t.themes.overrideEdit), findsOneWidget);
      await tester.ensureVisible(find.text(t.themes.overrideEdit));
      await tester.tap(find.text(t.themes.overrideEdit));
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(text).controller!.text, contains('"#445566"'));
      await tester.tap(find.text(t.common.cancel).last);
      await tester.pumpAndSettle();
      expect(host.viewOptions.themeOverride, isNotNull, reason: 'cancelled, and so as it was');
      await close(tester);
      await unmount(tester);
    });

    testWidgets('a second select sets the theme for every layout of the view', (tester) async {
      final services = await servicesWith();
      final host = await openViewOptions(tester, services);
      await pick(tester, t.themes.allLayouts, 'High Contrast');
      expect(host.viewTheme.themeOverride, {'theme': highContrastId});
      expect(host.viewOptions.themeLayer, isNull, reason: 'the layout\'s own choice is the other select\'s');
      final drawn = themeAt(tester, header).colorScheme;
      expect(drawn, isNot(services.themes.themeFor(Brightness.light).colorScheme), reason: 'drawn, and not the app\'s');
      await services.themes.select(highContrastId);
      expect(drawn, services.themes.themeFor(Brightness.light).colorScheme);
      await close(tester);
      await unmount(tester);
    });

    // The options pane is a route of its own over the view, and a choice
    // made in it changes no setting until the layout is saved: nothing but
    // the view's own rebuild says the theme changed.
    testWidgets('the options pane itself turns with what is picked in it', (tester) async {
      final services = await servicesWith();
      await openViewOptions(tester, services);
      await pick(tester, t.themes.label, t.settings.theme.dark);
      expect(themeAt(tester, select(t.themes.label)).brightness, Brightness.dark);
      await close(tester);
      await unmount(tester);
    });

    // A layout file may write `mode` inside the override, with no Theme Mode
    // beside it. The dialog holds the mode in a select and leaves it out of
    // the text: a select that did not start from it would save it away.
    testWidgets('an override written with its own mode keeps it through the dialog', (tester) async {
      final services = await servicesWith(
        viewOptions: {
          'themeOverride': {
            'mode': 'dark',
            'colors': {'surface': '#222222'},
          },
        },
      );
      final host = await openViewOptions(tester, services);
      expect(themeAt(tester, header).brightness, Brightness.dark);
      await tester.ensureVisible(find.text(t.themes.overrideEdit));
      await tester.tap(find.text(t.themes.overrideEdit));
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.common.save).last);
      await tester.pumpAndSettle();
      expect(host.viewOptions.themeLayer?['mode'], 'dark');
      expect(themeAt(tester, header).brightness, Brightness.dark);
      await close(tester);
      await unmount(tester);
    });

    // YAML has numbers JSON has not. Kept as one, `.nan` fails the write of
    // the layouts at Save, and every write after it.
    testWidgets('a number no layout can store is said, and kept as its text', (tester) async {
      final services = await servicesWith();
      final host = await openViewOptions(tester, services);
      await pick(tester, t.themes.label, t.themes.overrideOption);
      final text = find.descendant(of: find.byType(HaloDialog).last, matching: find.byType(TextField));
      await tester.enterText(text, 'adjust:\n  "*": { darken: .nan }\n');
      await tester.pump();
      expect(find.text('1 problem'), findsOneWidget);
      await tester.tap(find.text(t.common.save).last);
      await tester.pumpAndSettle();
      expect(jsonEncode(host.viewOptions.toJson()), contains('NaN'));
      await close(tester);
      await unmount(tester);
    });

    // A view with one layout has no "every layout" apart from that one, so
    // the second select is not offered. A theme stored for the view is drawn
    // all the same: hidden there too, nothing in the app could take it off.
    // A select with two rows of one value fails to build. The dialog's own
    // row for no theme has to be a value no theme's key can be.
    testWidgets('a theme keyed as the select\'s own row is does not take its place', (tester) async {
      final services = await servicesWith();
      const file = 'ham2k-theme: 1\nkey: inherit\nname: Heirloom\nextends: default\ncolors:\n  surface: "#444444"\n';
      await ThemeSetCategory(services.themes).import(Uint8List.fromList(utf8.encode(file)), 'heirloom.h2kthm');
      final host = await openViewOptions(tester, services);
      await pick(tester, t.themes.label, t.themes.overrideOption);
      expect(tester.takeException(), isNull);
      final dialog = find.byType(HaloDialog).last;
      await tester.tap(find.descendant(of: dialog, matching: find.byType(DropdownButtonFormField<String>)).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Heirloom').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.common.save).last);
      await tester.pumpAndSettle();
      expect(host.viewOptions.themeOverride, {'theme': 'inherit'});
      await close(tester);
      await unmount(tester);
    });

    testWidgets('a view with one layout offers no select for every layout', (tester) async {
      final services = await servicesWith();
      await services.settings.setExperimentEnabled('layouts', false);
      await openViewOptions(tester, services);
      expect(select(t.themes.label), findsOneWidget);
      expect(select(t.themes.allLayouts), findsNothing);
      await close(tester);
      await unmount(tester);
    });

    testWidgets('unless the view has a theme, which that select takes off', (tester) async {
      final services = await servicesWith(viewTheme: _surface('#111111'));
      await services.settings.setExperimentEnabled('layouts', false);
      final host = await openViewOptions(tester, services);
      expect(surfaceAt(tester, header), _view);
      await pick(tester, t.themes.allLayouts, t.operation.layout.paneInherit);
      expect(host.viewTheme.isEmpty, isTrue);
      await close(tester);
      await unmount(tester);
    });

    testWidgets('with themes off it is the Theme Mode select it was', (tester) async {
      final services = await servicesWith(themes: false);
      await openViewOptions(tester, services);
      expect(find.byType(ThemeChoiceField), findsNothing);
      expect(find.text(t.settings.theme.title), findsOneWidget);
      await close(tester);
      await unmount(tester);
    });
  });

  // The whole of this stage is behind the experiment. Turning themes on puts
  // a scope above the view, and a view mounted again under it listens to its
  // streams anew and loses what it held: it has to move there as it is. The
  // dock and the panes carry keys of their own, so the check is on what does
  // not.
  testWidgets('with themes off nothing is scoped, and turning them on keeps the view that was there', (tester) async {
    final services = await servicesWith(themes: false, viewOptions: _surface('#222222'), paneOptions: {'themeMode': 'dark'});
    await pumpWide(tester, services);
    expect(find.byType(ThemeScope), findsNothing);
    expect(themeAt(tester, header), same(themeAt(tester, find.byType(OperationView))), reason: 'the theme around the view');
    expect(themeAt(tester, pane).colorScheme, buildHaLoTheme(Brightness.dark).colorScheme, reason: 'a pane\'s Theme Mode is not themes\'');
    final qsos = find.descendant(of: find.byType(OperationView), matching: find.byWidgetPredicate((widget) => widget is StreamBuilder)).first;
    final listening = tester.state(qsos);

    await services.settings.setExperimentEnabled(kThemesExperiment, true);
    // The view's next build, whatever brings it: the experiment alone
    // rebuilds nothing.
    tester.element(find.byType(OperationView)).markNeedsBuild();
    await tester.pumpAndSettle();
    expect(find.byType(ThemeScope), findsWidgets);
    expect(surfaceAt(tester, header), _layout);
    expect(tester.state(qsos), same(listening));
    await unmount(tester);
  });
}
