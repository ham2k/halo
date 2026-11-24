// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The header's layout controls and the sheet the plus opens, exercised
// through the real view: the controls exist only where there is an
// arrangement to edit, going into edit mode is what the button does, and an
// edit reaches storage only when it is saved. The pieces either side of this
// are unit-tested (dock_layout_test, layout_sheet_test); what only the real
// view can prove is that they are wired to each other.

import 'package:flutter/material.dart'; // ignore: deprecated_member_use -- HALO-952 material_ui migration
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/operation/activities_view.dart';
import 'package:ham2k_logger/views/operation/layout_sheet.dart';
import 'package:ham2k_logger/views/operation_view.dart';

import '../support/halo_test_support.dart';

void main() {
  final t = AppLocale.en.buildSync().operation.layout;
  final tabs = AppLocale.en.buildSync().operation.tabs;
  final common = AppLocale.en.buildSync().common;
  // Scoped to the header's button: "Save" alone is a word other controls use.
  final headerSave = find.descendant(of: find.byType(AppBar), matching: find.widgetWithText(FilledButton, common.save));

  Future<HaLoServices> servicesWith(WidgetTester tester) async {
    final HaLoHarness(:services, :settings) = await makeHaLoServices();
    await settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    // Suppress the operation sheet's first-run auto-open, which would
    // otherwise cover the header this test is about.
    await settings.recordOnboardingShown(OnboardingFlows.operationSheet);
    return services;
  }

  /// The view's drift subscriptions schedule their cleanup on a timer, which
  /// the test framework reports as a leak unless it is allowed to run — so
  /// every test here takes the view down and lets that timer fire.
  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  }

  Future<void> pumpWide(WidgetTester tester, HaLoServices services) async {
    // Wide enough to be two-pane, which is the only width the dock renders at.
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
  }

  Future<void> startEditing(WidgetTester tester) async {
    await tester.tap(find.widgetWithIcon(IconButton, MdiIcons.viewDashboard));
    await tester.pumpAndSettle();
  }

  /// Narrow has no Edit Layout button in the header — it lives in the Tools
  /// menu there, since the header has room for the title and one control.
  Future<void> startEditingNarrow(WidgetTester tester) async {
    await tester.tap(find.byIcon(MdiIcons.tools));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.editLayout));
    await tester.pumpAndSettle();
  }

  Future<void> openAddSheet(WidgetTester tester) async {
    await tester.tap(find.widgetWithIcon(IconButton, MdiIcons.plus));
    await tester.pumpAndSettle();
  }

  /// Drops the pane named [tabLabel] on the dock's delete target.
  ///
  /// Removing IS a drag — there is no delete button on a pane, deliberately —
  /// so a test cannot shortcut it with a tap. The target only exists while
  /// something is in the air, hence the two-phase gesture: start, pump so the
  /// circle mounts, then aim at it.
  Future<void> dragToDelete(WidgetTester tester, String tabLabel) async {
    final gesture = await tester.startGesture(tester.getCenter(find.text(tabLabel).first));
    // Far enough to arm the target: it stays unmounted under a pointer that
    // has barely moved, so a fumbled click cannot delete a pane.
    await gesture.moveBy(const Offset(0, 90));
    await tester.pump();
    await gesture.moveTo(tester.getCenter(find.byIcon(MdiIcons.trashCanOutline)));
    await tester.pump();
    await gesture.up();
    await tester.pumpAndSettle();
  }

  LayoutSheet sheetOf(WidgetTester tester) => tester.widget<LayoutSheet>(find.byType(LayoutSheet));

  testWidgets('the setup sheet disables the layout button while leaving the operation actions live', (tester) async {
    // The two groups share the header but not the sheet's business: the sheet
    // edits the operation, so its Exports/Tools stay pressable, while
    // rearranging the VIEW is not on offer mid-edit. Both are drawn twice
    // (the inert row in the AppBar, the live copy above the barrier) from one
    // builder — a layout control left enabled in that copy is the mutation
    // this catches, since the copy is the reachable one.
    final services = await servicesWith(tester);
    await pumpWide(tester, services);

    final layoutButton = find.byWidgetPredicate((w) => w is Icon && w.icon == MdiIcons.viewDashboard && w.semanticLabel == t.editLayout);
    // No semanticLabel in the predicate: it only exists on the icon-only
    // variant, and this width carries labels.
    final toolsButton = find.byWidgetPredicate((w) => w is Icon && w.icon == MdiIcons.tools);
    expect(layoutButton.hitTestable(), findsOneWidget, reason: 'live before the sheet opens');

    await tester.tap(find.textContaining('KI2D').first);
    await tester.pumpAndSettle();
    expect(find.byType(OperationSheet), findsOneWidget);

    // The operation's own actions: still pressable, through the copy.
    expect(toolsButton, findsNWidgets(2));
    expect(toolsButton.hitTestable(), findsOneWidget);
    // The view's layout button: present in BOTH rows and taking no taps.
    // The count assertion is load-bearing — without it a regression that
    // REMOVES these controls rather than disabling them satisfies
    // `findsNothing` and skips the opacity loop entirely.
    expect(layoutButton, findsNWidgets(2));
    expect(layoutButton.hitTestable(), findsNothing, reason: 'disabled while the sheet is up');

    // One row paints them at Material's disabled opacity; the other holds
    // only their width. Dimming both would composite to ~0.62 over an
    // undimmed header and read as faint rather than disabled — so the pair
    // is asserted, not each one independently.
    final opacities = layoutButton.evaluate().map((icon) {
      return tester.widget<Opacity>(find.ancestor(of: find.byElementPredicate((e) => identical(e, icon)), matching: find.byType(Opacity)).first).opacity;
    }).toList()..sort();
    expect(opacities.first, closeTo(0.0, 0.01), reason: "the copy reserves the width and paints nothing");
    expect(opacities.last, closeTo(0.38, 0.01), reason: 'exactly one row reads as disabled');

    await unmount(tester);
  });

  testWidgets('the layout button goes straight into editing, and becomes the edit controls', (tester) async {
    final services = await servicesWith(tester);
    await pumpWide(tester, services);

    // Always visible, not revealed on hover: an operator who has asked for a
    // customizable layout has asked to see the way into it.
    final button = find.widgetWithIcon(IconButton, MdiIcons.viewDashboard);
    expect(button, findsOneWidget);
    expect(headerSave, findsNothing);

    await startEditing(tester);

    // No sheet in the way — what an operator wants when they reach for this
    // is to move a pane.
    expect(find.byType(LayoutSheet), findsNothing);
    expect(headerSave, findsOneWidget);
    expect(find.widgetWithIcon(IconButton, MdiIcons.plus), findsOneWidget);
    expect(find.byIcon(MdiIcons.undoVariant), findsOneWidget);
    expect(button, findsNothing, reason: 'the button gave way to the edit controls');

    await unmount(tester);
  });

  testWidgets('an edit is a draft: nothing reaches settings until Save', (tester) async {
    final services = await servicesWith(tester);
    await pumpWide(tester, services);
    final settings = services.settings;

    await startEditing(tester);
    expect(settings.layoutData(LayoutKeys.operationDock), isNull, reason: 'entering edit mode writes nothing');

    await dragToDelete(tester, tabs.info);
    expect(settings.layoutData(LayoutKeys.operationDock), isNull, reason: 'a draft that reached storage is a discard button that promises nothing');

    await tester.tap(headerSave);
    await tester.pumpAndSettle();
    expect(DockNode.fromJson(settings.layoutData(LayoutKeys.operationDock))!.collectModules(), ['logging', 'spots', 'map']);
    expect(headerSave, findsNothing, reason: 'saving leaves edit mode');

    await unmount(tester);
  });

  testWidgets('discarding puts the arrangement back where editing found it, and ends the edit', (tester) async {
    final services = await servicesWith(tester);
    await pumpWide(tester, services);

    await startEditing(tester);
    await dragToDelete(tester, tabs.info);
    expect(find.text(tabs.info), findsNothing, reason: 'the pane went');

    await tester.tap(find.byIcon(MdiIcons.undoVariant));
    await tester.pumpAndSettle();

    // Discard is the cancel to Save's commit: every way out of edit
    // mode keeps everything or keeps nothing.
    expect(headerSave, findsNothing, reason: 'discarding ends the edit');
    expect(find.widgetWithIcon(IconButton, MdiIcons.viewDashboard), findsOneWidget);
    expect(services.settings.layoutData(LayoutKeys.operationDock), isNull);

    // The pane it dropped is back. Asserted through what is left to ADD
    // rather than through the band's trash: which pane a group is showing is
    // state, not arrangement, so it does not come back with the discard —
    // that group is still on Spots, and its band names Spots.
    await startEditing(tester);
    await openAddSheet(tester);
    // What stays on offer is everything not already placed: Summaries,
    // Clock, Weather, Web Site and Radio are all placeable more than once, so
    // they stay listed whether or not one is already in the view, and none of
    // them ships in the default arrangement besides. Every pane the discard restored is
    // gone from this list, which is what it is asserting.
    expect(sheetOf(tester).available.map((p) => p.id), [
      'summaries',
      'clock',
      'weather',
      'solar',
      'website',
      'radio',
    ], reason: 'every single-placement pane is in the view again');

    await unmount(tester);
  });

  testWidgets('the plus lists what can be added, and adding puts it back', (tester) async {
    final services = await servicesWith(tester);
    await pumpWide(tester, services);

    await startEditing(tester);
    await openAddSheet(tester);
    // With the whole default arrangement in place, what is left on offer is
    // the repeatable panes plus the ones that ship outside it. (The empty
    // sheet's own rendering is layout_sheet's to prove — it cannot be
    // reached from this view any more.)
    expect(sheetOf(tester).available.map((p) => p.id), ['summaries', 'clock', 'weather', 'solar', 'website', 'radio']);
    await tester.tap(find.byIcon(MdiIcons.check));
    await tester.pumpAndSettle();

    await dragToDelete(tester, tabs.info);
    await openAddSheet(tester);

    // A pane taken out has to have a way back that isn't Reset Layout.
    // Catalog order is registration order, so the repeatable Clock trails the
    // single-placement panes.
    expect(sheetOf(tester).available.map((p) => p.id), ['info', 'summaries', 'clock', 'weather', 'solar', 'website', 'radio']);
    // The whole row, not just its plus — and the add is the sheet's last act.
    await tester.tap(find.descendant(of: find.byType(LayoutSheet), matching: find.text(tabs.info)));
    await tester.pumpAndSettle();
    expect(find.byType(LayoutSheet), findsNothing, reason: 'adding a panel dismisses the sheet');
    await openAddSheet(tester);
    expect(sheetOf(tester).available.map((p) => p.id), [
      'summaries',
      'clock',
      'weather',
      'solar',
      'website',
      'radio',
    ], reason: 'and once back, it is no longer on offer');

    await unmount(tester);
  });

  testWidgets('a pane taken out and put back in the same edit keeps what was in it', (tester) async {
    final services = await servicesWith(tester);
    await services.settings.setLayoutData(LayoutKeys.operationPaneOptions, {
      'info': {'title': 'Chart'},
    });
    await pumpWide(tester, services);

    await startEditing(tester);
    // 'Chart', not the built-in name: the seeded title is what the tab reads
    // as, which is the override being applied.
    await dragToDelete(tester, 'Chart');
    await openAddSheet(tester);
    sheetOf(tester).onAdd!('info');
    await tester.pumpAndSettle();

    await tester.tap(headerSave);
    await tester.pumpAndSettle();

    // The removal's forget is DEFERRED to the save, and the id is free in the
    // meantime — PanelService hands the lowest one back out on purpose. So a
    // save that replays the removals it was told about, rather than the ones
    // still true of what it is saving, empties a pane the operator can see.
    expect(services.settings.layoutData(LayoutKeys.operationPaneOptions), containsPair('info', anything));

    await unmount(tester);
  });

  testWidgets("a removed pane's options do not reach storage", (tester) async {
    final services = await servicesWith(tester);
    await services.settings.setLayoutData(LayoutKeys.operationPaneOptions, {
      'info': {'title': 'Chart'},
    });
    await pumpWide(tester, services);

    await startEditing(tester);
    await dragToDelete(tester, 'Chart');
    await tester.tap(headerSave);
    await tester.pumpAndSettle();

    // Serialized BEFORE the forget, the map would carry the gone pane's title
    // to disk — where the next pane handed that id inherits it, which is the
    // whole thing forgetting a removed pane exists to stop.
    expect((services.settings.layoutData(LayoutKeys.operationPaneOptions) as Map?)?.containsKey('info') ?? false, isFalse);

    await unmount(tester);
  });

  testWidgets('the sheet\'s own header offers no plus, and the guard holds anyway', (tester) async {
    final services = await servicesWith(tester);
    await pumpWide(tester, services);

    await startEditing(tester);
    expect(find.widgetWithIcon(IconButton, MdiIcons.plus), findsOneWidget);
    await openAddSheet(tester);

    // The button that opened the sheet is not redrawn into it: pressing it
    // again is refused, and an enabled, focusable, announced control that
    // does nothing is worse than one that is not there.
    //
    // A BUTTON with a plus: each offered panel row draws one too, as the
    // row's own cue, and the row is what takes the tap.
    expect(find.widgetWithIcon(IconButton, MdiIcons.plus), findsNothing);
    expect(
      find.descendant(of: find.byType(LayoutSheet), matching: find.byIcon(MdiIcons.plus)),
      findsWidgets,
      reason: 'the rows are listed, so the assertion above is not vacuous',
    );
    expect(find.widgetWithText(FilledButton, common.save), findsOneWidget, reason: "the sheet's copy still carries Save");

    // And the guard behind it still refuses, so no other caller can stack one.
    final view = tester.state(find.byType(OperationView));
    // ignore: avoid_dynamic_calls
    await (view as dynamic).openAddPanelSheetForTest();
    await tester.pumpAndSettle();
    expect(find.byType(LayoutSheet), findsOneWidget);

    await tester.tap(find.byIcon(MdiIcons.check));
    await tester.pumpAndSettle();
    expect(find.byType(LayoutSheet), findsNothing, reason: 'one open, one close');

    await unmount(tester);
  });

  testWidgets('an edit crosses the two-pane boundary, and each class keeps its own draft', (tester) async {
    final services = await servicesWith(tester);
    await pumpWide(tester, services);

    await startEditing(tester);
    await dragToDelete(tester, tabs.info);
    expect(find.textContaining(t.editingLayoutShort), findsOneWidget);

    // Narrowing hands the operator the OTHER arrangement, not the way out of
    // the edit. A resize is not a decision about the layout, and an edit that
    // ended itself on one would commit or lose half of what was done — the
    // wide draft above is still uncommitted at this point.
    tester.view.physicalSize = const Size(600, 800);
    await tester.pumpAndSettle();
    expect(find.textContaining(t.editingLayoutShort), findsOneWidget, reason: 'still editing, and still saying so');
    expect(headerSave, findsOneWidget);
    expect(find.byType(DockLayoutView), findsOneWidget, reason: 'the narrow arrangement is a dock too');
    expect(find.text(tabs.spots), findsOneWidget, reason: 'and it is the NARROW tree — its own default, not the wide one this edit has been changing');

    // The wide draft is state, not settings, so it is still there to come
    // back to.
    tester.view.physicalSize = const Size(1200, 800);
    await tester.pumpAndSettle();
    expect(headerSave, findsOneWidget);
    expect(find.text(tabs.info), findsNothing, reason: 'the edit survived the trip');

    await unmount(tester);
  });

  testWidgets('saving commits BOTH classes, from whichever one is on screen', (tester) async {
    final services = await servicesWith(tester);
    await pumpWide(tester, services);
    final settings = services.settings;

    // One edit in each class, then one Save, taken from the class that is not
    // where the first edit was made. The mirror of the discard below: an exit
    // that reached only the class in front of the operator would commit half
    // an edit and drop the other half, with nothing left that could finish it.
    await startEditing(tester);
    await dragToDelete(tester, tabs.info);

    tester.view.physicalSize = const Size(600, 800);
    await tester.pumpAndSettle();
    await dragToDelete(tester, tabs.spots);

    await tester.tap(headerSave);
    await tester.pumpAndSettle();

    expect(DockNode.fromJson(settings.layoutData(LayoutKeys.operationNarrowDock))!.collectModules(), [
      'logging',
      'map',
    ], reason: 'the class the Save was pressed in');
    expect(DockNode.fromJson(settings.layoutData(LayoutKeys.operationDock))!.collectModules(), [
      'logging',
      'spots',
      'map',
    ], reason: 'and the one that was off screen when it was — its key, not the other class\'s');

    await unmount(tester);
  });

  testWidgets('discarding from the other class rolls back both drafts', (tester) async {
    final services = await servicesWith(tester);
    await pumpWide(tester, services);

    await startEditing(tester);
    await dragToDelete(tester, tabs.info);

    // Discarded from NARROW, where the wide arrangement this edit changed is
    // not even on screen. One exit for one edit: a Discard that only rolled
    // back the class in front of the operator would leave the other half of
    // their edits standing, with nothing left that could take them back.
    tester.view.physicalSize = const Size(600, 800);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithIcon(IconButton, MdiIcons.undoVariant));
    await tester.pumpAndSettle();

    tester.view.physicalSize = const Size(1200, 800);
    await tester.pumpAndSettle();
    expect(headerSave, findsNothing, reason: 'the edit is over');
    expect(find.text(tabs.info), findsOneWidget, reason: 'and the pane it dropped came back');

    await unmount(tester);
  });

  testWidgets('a container holding every remaining pane offers no Remove', (tester) async {
    final services = await servicesWith(tester);
    // Seeded rather than built by dragging: what this is about is the GUARD,
    // and the arrangement it has to refuse is one tab holding everything.
    await services.settings.setLayoutData(
      LayoutKeys.operationDock,
      DockGroup(
        ['nested#1'],
        nested: {
          'nested#1': DockSplit(
            Axis.vertical,
            [
              DockGroup(['logging']),
              DockGroup(['info']),
            ],
            [1, 1],
          ),
        },
      ).toJson(),
    );
    await pumpWide(tester, services);

    await startEditing(tester);
    // .first is the PANE's copy of the glyph; the view's own is in the app
    // bar, which Scaffold builds after the body.
    await tester.tap(find.widgetWithIcon(IconButton, MdiIcons.viewDashboardEdit).first);
    await tester.pumpAndSettle();

    // The dock refuses to remove the last pane, and a container counts as
    // everything inside it. An offered Remove that silently did nothing is
    // exactly what the pane options dialog's own comment rules out — so the
    // offer has to read the subtree, as the refusal does.
    expect(find.text(t.resetOptions), findsWidgets, reason: "the pane dialog IS open");
    expect(find.text(t.removePane), findsNothing);

    await unmount(tester);
  });

  testWidgets('the narrow arrangement pins its logging pane', (tester) async {
    final services = await servicesWith(tester);
    await pumpWide(tester, services);

    tester.view.physicalSize = const Size(600, 800);
    await tester.pumpAndSettle();
    await startEditingNarrow(tester);

    // A phone with no logging pane cannot enter a QSO at all, and nothing
    // about the arrangement that took it away would say so. So the tab never
    // becomes draggable — not a drop refused after the operator has already
    // carried it to the target, which reads as a bug.
    final loggingLabel = find.textContaining(tabs.qsosPlain);
    expect(loggingLabel, findsWidgets, reason: 'the narrow default holds a logging tab to pin');
    expect(
      find.ancestor(of: loggingLabel, matching: find.byType(Draggable<String>)),
      findsNothing,
      reason: 'pinned: no drag on it at all',
    );
    expect(
      find.ancestor(of: find.text(tabs.spots), matching: find.byType(Draggable<String>)),
      findsOneWidget,
      reason: 'its neighbours in the same strip still move, so this is the pin and not a dead strip',
    );

    await unmount(tester);
  });

  testWidgets('an edit cannot end under the Add a Panel sheet', (tester) async {
    final services = await servicesWith(tester);
    await pumpWide(tester, services);

    await startEditing(tester);
    await dragToDelete(tester, tabs.info);
    await openAddSheet(tester);
    // The Save on screen under the sheet is the sheet's own copy, disabled,
    // and a press on it reaches the route's header-strip dismiss layer, which
    // only closes the sheet. An edit that ended with the sheet still up would
    // leave its adds writing straight to settings; a press that did nothing
    // at all would leave the operator pressing the accent button for nothing.
    final save = find.widgetWithText(FilledButton, common.save);
    expect(save, findsOneWidget);
    await tester.tap(save, warnIfMissed: false);
    await tester.pumpAndSettle();

    expect(find.byType(LayoutSheet), findsNothing, reason: 'the press closed the sheet');
    expect(find.text(t.editingLayout), findsOneWidget, reason: 'still editing');
    expect(tester.widget<FilledButton>(headerSave).onPressed, isNotNull, reason: "the header's Save is live again");
    expect(services.settings.layoutData(LayoutKeys.operationDock), isNull, reason: 'nothing was saved');

    await unmount(tester);
  });

  testWidgets('the sheet outliving the dock does not act on it', (tester) async {
    final services = await servicesWith(tester);
    await pumpWide(tester, services);

    await startEditing(tester);
    await dragToDelete(tester, tabs.info);
    await openAddSheet(tester);

    // The sheet is a route and survives the resize; the dock's State does
    // not. A call on the disposed one is a setState-after-dispose, which
    // takes the whole view down to an error tile mid-edit.
    tester.view.physicalSize = const Size(600, 800);
    await tester.pumpAndSettle();
    sheetOf(tester).onAdd!('info');
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await unmount(tester);
  });

  testWidgets("a pane's layout options can remove it, and the last one cannot be removed", (tester) async {
    final services = await servicesWith(tester);
    await pumpWide(tester, services);

    await startEditing(tester);
    // The drag onto the delete target is the usual way, and it cannot be made
    // with a keyboard or a screen reader. Without this the only pointer-free
    // route out of a pane is Reset Layout, which drops the whole arrangement
    // to be rid of one.
    // .first is a PANE's — the view's own copy of this glyph is in the app
    // bar, which Scaffold builds after the body. The view's dialog is the one
    // with no Remove in it, which is the other half of what this asserts.
    await tester.tap(find.widgetWithIcon(IconButton, MdiIcons.viewDashboardEdit).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.removePane));
    await tester.pumpAndSettle();

    expect(find.byType(LayoutSheet), findsNothing);
    await openAddSheet(tester);
    expect(sheetOf(tester).available, isNotEmpty, reason: 'a pane left the arrangement');
    await tester.tap(find.byIcon(MdiIcons.check));
    await tester.pumpAndSettle();

    // The VIEW's own options are one level up and have no pane to remove;
    // offering one there would be a button with nothing to act on.
    await tester.tap(find.widgetWithIcon(IconButton, MdiIcons.viewDashboardEdit).last);
    await tester.pumpAndSettle();
    expect(find.text(t.resetOptions), findsOneWidget, reason: 'the view dialog IS open');
    expect(find.text(t.removePane), findsNothing);

    await unmount(tester);
  });

  testWidgets('the last pane standing offers no Remove', (tester) async {
    final services = await servicesWith(tester);
    // One pane, which is the floor `removeModule` enforces — an empty dock
    // has no tab left to drag anything back with. A Remove here would close
    // the dialog and do nothing, with no way to tell the operator why.
    await services.settings.setLayoutData(LayoutKeys.operationDock, DockGroup(['logging']).toJson());
    await pumpWide(tester, services);

    await startEditing(tester);
    await tester.tap(find.widgetWithIcon(IconButton, MdiIcons.viewDashboardEdit).first);
    await tester.pumpAndSettle();
    expect(find.text(t.resetOptions), findsOneWidget, reason: "the PANE's dialog is open");
    expect(find.text(t.removePane), findsNothing);

    await unmount(tester);
  });

  testWidgets("the view's Restore Defaults puts the ARRANGEMENT back, not just the options", (tester) async {
    final services = await servicesWith(tester);
    await pumpWide(tester, services);

    await startEditing(tester);
    await dragToDelete(tester, tabs.info);
    expect(find.text(tabs.info), findsNothing);

    // The view's own options, one level up from a pane's.
    await tester.tap(find.widgetWithIcon(IconButton, MdiIcons.viewDashboardEdit).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.resetOptions));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, t.resetOptions));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppLocale.en.buildSync().common.done));
    await tester.pumpAndSettle();

    // Restoring defaults means the view the operator started with. Clearing
    // the options and leaving the arrangement alone leaves them half-way
    // between two layouts, hunting a second control to finish the job.
    expect(find.text(tabs.info), findsOneWidget);

    await unmount(tester);
  });

  testWidgets('editing names itself in the header, and ends with the last control, Save, through an added panel', (tester) async {
    // Edit mode makes every pane ignore taps and keys, so a view in it looks
    // like a logger that stopped answering. The header is what says why, and
    // the way out is the filled Save at its end: Discard's arrow, if it were
    // the last thing there, reads as "back" and throws away the panel just
    // added.
    final services = await servicesWith(tester);
    await pumpWide(tester, services);
    final header = find.byType(AppBar);
    Finder inHeader(Finder finder) => find.descendant(of: header, matching: finder);
    final title = inHeader(find.text(t.editingLayout));
    final save = headerSave;
    final discard = inHeader(find.widgetWithIcon(IconButton, MdiIcons.undoVariant));

    expect(inHeader(find.textContaining('KI2D')), findsWidgets, reason: 'ordinarily the header is about the operation');
    expect(title, findsNothing);

    await startEditing(tester);

    expect(title, findsOneWidget);
    expect(inHeader(find.textContaining('KI2D')), findsNothing, reason: 'the operation is not what is being arranged');
    expect(save, findsOneWidget);
    expect(discard, findsOneWidget);
    // The name, then the edit's controls, with Discard and Save last.
    final x = tester.getCenter;
    final viewOptions = inHeader(find.widgetWithIcon(IconButton, MdiIcons.viewDashboardEdit));
    final plus = inHeader(find.widgetWithIcon(IconButton, MdiIcons.plus));
    expect(viewOptions, findsOneWidget, reason: "the view's own options, the same glyph a pane's carry");
    expect(x(title).dx, lessThan(x(viewOptions).dx));
    expect(x(viewOptions).dx, lessThan(x(plus).dx));
    expect(x(plus).dx, lessThan(x(discard).dx));
    expect(x(discard).dx, lessThan(x(save).dx));
    expect(tester.widget<FilledButton>(save).style?.backgroundColor?.resolve({}), fabAccentColor, reason: "filled as the setup sheet's OK is");
    final saveAt = x(save);

    // Under the Add a Panel sheet the header takes no taps: the sheet's copy
    // of the controls stands in the same spot, Save and Discard visibly
    // disabled, and no second live copy appears.
    await openAddSheet(tester);
    final anySave = find.widgetWithText(FilledButton, common.save);
    final anyDiscard = find.widgetWithIcon(IconButton, MdiIcons.undoVariant);
    expect(anySave, findsOneWidget);
    expect(x(anySave), saveAt, reason: 'Save does not move when the sheet opens');
    expect(tester.widget<FilledButton>(anySave).onPressed, isNull);
    expect(anyDiscard, findsOneWidget);
    expect(tester.widget<IconButton>(anyDiscard).onPressed, isNull);

    final added = sheetOf(tester).available.first.id;
    sheetOf(tester).onAdd!(added);
    await tester.pumpAndSettle();

    expect(find.byType(LayoutSheet), findsNothing);
    expect(title, findsOneWidget, reason: 'adding a panel does not end the edit, so the header still says so');
    expect(tester.widget<FilledButton>(save).onPressed, isNotNull);

    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(title, findsNothing);
    expect(
      DockNode.fromJson(services.settings.layoutData(LayoutKeys.operationDock))!.collectModules(),
      // An instanceable panel is placed as `<id>#n`.
      anyElement(startsWith(added)),
    );

    await unmount(tester);
  });

  testWidgets('a view-level size override wraps the whole dock', (tester) async {
    final services = await servicesWith(tester);
    await services.settings.setLayoutData(LayoutKeys.operationViewOptions, {'fontScale': 'larger'});

    // Every pane inherits it — a pane that names no size of its own is inside
    // the view's scope, not beside it.
    await pumpWide(tester, services);
    expect(tester.takeException(), isNull);
    expect(find.ancestor(of: find.byType(DockLayoutView), matching: find.byType(SubtreeUiScale)), findsOneWidget);

    await unmount(tester);
  });

  testWidgets('a pane with size overrides renders, rather than mounting forever', (tester) async {
    final services = await servicesWith(tester);
    // Both overrides at once, which is what a pane gets after a trip through
    // Advanced Options.
    await services.settings.setLayoutData(LayoutKeys.operationPaneOptions, {
      'logging': {'fontScale': 'smaller', 'density': 'dense'},
    });

    // The wrappers close over a final copy of what they wrap. A builder that
    // read the variable it is being assigned to would resolve, at BUILD time,
    // to ITSELF — becoming its own child, and mounting until the stack goes.
    // It does not throw where the mistake is: the first sign is a stack
    // overflow a thousand mounts later, inside Flutter's own error
    // formatting, naming nothing in this file.
    await pumpWide(tester, services);
    expect(tester.takeException(), isNull);
    expect(find.byType(DockLayoutView), findsOneWidget);

    await unmount(tester);
  });

  group('a saved arrangement naming a module twice', () {
    Future<HaLoServices> servicesWithDuplicateSpec(WidgetTester tester) async {
      final services = await servicesWith(tester);
      // Not reachable through the UI (both addModule and the drop handler
      // dedupe) — this is what a hand-edited or corrupted store looks like.
      await services.settings.setLayoutData(LayoutKeys.operationDock, DockGroup(['logging', 'logging']).toJson());
      return services;
    }

    testWidgets('shows a notice instead of the old console-only debugPrint', (tester) async {
      final services = await servicesWithDuplicateSpec(tester);
      await pumpWide(tester, services);

      final notices = services.statusBar.activeNotices;
      expect(notices.map((n) => n.key), contains('layout:operation:wide:unreadable'));

      await unmount(tester);
    });

    testWidgets('does not crash the real StatusBar listener it notifies', (tester) async {
      // `_hasNoDuplicates` runs from `ensureDockSpec`, which runs from
      // `build` — showing the notice SYNCHRONOUSLY there would notify a real
      // StatusBar listener mid-build and throw "setState() called during
      // build". `pumpWide`'s bare MaterialApp has no such listener, so only
      // wrapping with the app's own StatusBarOverlay (as main.dart does)
      // exercises this.
      final services = await servicesWithDuplicateSpec(tester);
      tester.view.physicalSize = const Size(1200, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      final operation = await services.operations.create(stationCall: 'KI2D');
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: StatusBarOverlay(
              services: services,
              child: OperationView(services: services, operationUuid: operation.uuid),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(services.statusBar.activeNotices.map((n) => n.key), contains('layout:operation:wide:unreadable'));

      await unmount(tester);
    });

    testWidgets('does not let a later write clobber the unreadable original', (tester) async {
      final services = await servicesWithDuplicateSpec(tester);
      await pumpWide(tester, services);

      // A plain edit-and-save, exactly like the ones that ordinarily persist
      // fine — this is the "next thing written" the bug let through.
      await startEditing(tester);
      await dragToDelete(tester, tabs.info);
      await tester.tap(headerSave);
      await tester.pumpAndSettle();

      expect(DockNode.fromJson(services.settings.layoutData(LayoutKeys.operationDock))!.collectModules(), [
        'logging',
        'logging',
      ], reason: 'the unreadable original must survive until the operator accepts the recovered default');
      // The guard once covered only the spec write — paneOptions/viewOptions
      // persisted unconditionally and could describe the provisional default
      // rather than the operator's real, still-unaccepted arrangement.
      expect(
        services.settings.layoutData(LayoutKeys.operationPaneOptions),
        isNull,
        reason: 'nothing describing the provisional default may reach storage either, until accepted',
      );
      expect(
        services.settings.layoutData(LayoutKeys.operationViewOptions),
        isNull,
        reason: 'nothing describing the provisional default may reach storage either, until accepted',
      );

      await unmount(tester);
    });

    testWidgets('dismissing the notice any other way still lets saving resume', (tester) async {
      final services = await servicesWithDuplicateSpec(tester);
      await pumpWide(tester, services);

      // The notice card's own close button calls dismissNotice directly —
      // there is no route through this file's "Use this layout" action.
      services.statusBar.dismissNotice('layout:operation:wide:unreadable');
      await tester.pumpAndSettle();

      expect(
        DockNode.fromJson(services.settings.layoutData(LayoutKeys.operationDock))!.collectModules().toSet(),
        isNot({'logging'}), // the duplicate spec's one module
        reason: 'any dismissal accepts the default — the notice cannot come back to ask again this session',
      );

      await startEditing(tester);
      await dragToDelete(tester, tabs.info);
      await tester.tap(headerSave);
      await tester.pumpAndSettle();
      expect(
        DockNode.fromJson(services.settings.layoutData(LayoutKeys.operationDock))!.collectModules(),
        isNot(contains('info')),
        reason: 'saving must not still be silently suppressed after the notice is gone',
      );

      await unmount(tester);
    });

    testWidgets('a second Discard call once editing has already ended does not crash', (tester) async {
      // Exercises `revertLayout`'s reentrancy guard directly rather than via
      // two dispatched taps: `tester.tap` fully settles the first press
      // (including the rebuild that would normally disable the button)
      // before a second `tap` could be sent, which cannot reproduce the two
      // pointer events landing in the same frame that make this reachable in
      // a real app. Calling the method twice is the reliable way to prove
      // the guard, not the gesture, is what makes the second call safe.
      final services = await servicesWithDuplicateSpec(tester);
      await pumpWide(tester, services);
      await startEditing(tester);

      final state = tester.state<State>(find.byType(OperationView)) as dynamic;
      // ignore: avoid_dynamic_calls
      state.revertLayout();
      // ignore: avoid_dynamic_calls
      state.revertLayout();
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);

      await unmount(tester);
    });

    testWidgets('accepting the notice writes the default and lets saving resume', (tester) async {
      final services = await servicesWithDuplicateSpec(tester);
      await pumpWide(tester, services);

      final notice = services.statusBar.activeNotices.firstWhere((n) => n.key == 'layout:operation:wide:unreadable');
      notice.actions.single.onTap();
      await tester.pumpAndSettle();

      expect(
        DockNode.fromJson(services.settings.layoutData(LayoutKeys.operationDock))!.collectModules().toSet(),
        isNot({'logging'}), // the duplicate spec's one module
        reason: 'accepting writes the default over the unreadable original',
      );
      expect(services.statusBar.activeNotices.map((n) => n.key), isNot(contains('layout:operation:wide:unreadable')));

      // Ordinary saving is back to normal — the guard only held while the
      // recovered default was unaccepted.
      await startEditing(tester);
      await dragToDelete(tester, tabs.info);
      await tester.tap(headerSave);
      await tester.pumpAndSettle();
      expect(DockNode.fromJson(services.settings.layoutData(LayoutKeys.operationDock))!.collectModules(), isNot(contains('info')));

      await unmount(tester);
    });

    testWidgets('accepting mid-edit writes the plain default, not the unsaved draft', (tester) async {
      final services = await servicesWithDuplicateSpec(tester);
      await pumpWide(tester, services);

      // Start editing the recovered default and drop a pane, WITHOUT saving —
      // `dockSpec` now holds a draft that was never meant to reach storage.
      await startEditing(tester);
      await dragToDelete(tester, tabs.info);

      final notice = services.statusBar.activeNotices.firstWhere((n) => n.key == 'layout:operation:wide:unreadable');
      notice.actions.single.onTap();
      await tester.pumpAndSettle();

      expect(
        DockNode.fromJson(services.settings.layoutData(LayoutKeys.operationDock))!.collectModules(),
        contains('info'),
        reason: 'accepting must write the plain default that was shown, not the still-unsaved draft on screen',
      );

      await unmount(tester);
    });
  });
}
