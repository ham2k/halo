// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An extension opening its own panel over the view in front
// (`host.showPanel`) and showing its own placement full size
// (`host.showFullSize`), through the real Operation view
// (docs/extensions/host.md). Both put something in front of the operator,
// so what is under test is as much what they refuse as what they do:
// another extension's panel, a second copy, and any call the operator did not
// ask for.

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_extension_host/halo_extension_host.dart' show ExtensionHostException;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/dock_host.dart';
import 'package:ham2k_logger/views/operation/missing_panel_pane.dart';
import 'package:ham2k_logger/views/operation_view.dart';

import '../support/halo_test_support.dart';

void main() {
  const panelId = 'ext:wx:forecast';

  /// A scene with a Done button, whose event answers with `close`.
  Map<String, dynamic> hooks({List<Map<String, dynamic>>? events, List<String> on = const [], Future<void> Function()? beforeClose}) => {
    'panel:*:getPanels': [
      {
        'key': 'wx',
        'extensionKey': 'wx',
        'ok': true,
        'value': [
          {'key': 'forecast', 'title': 'Forecast', 'on': on},
        ],
      },
      {
        'key': 'other',
        'extensionKey': 'other',
        'ok': true,
        'value': [
          {'key': 'theirs', 'title': 'Theirs'},
        ],
      },
    ],
    'panel:wx:render': (Map<String, dynamic> args) => {
      'kind': 'scene',
      'title': args['instanceId'] == '$panelId#modal' ? 'Forecast detail' : null,
      'scene': {
        'version': 1,
        'width': 200,
        'height': 40,
        'values': <String, dynamic>{},
        'layers': [
          {
            'id': 'bg',
            'x': 0,
            'y': 0,
            'width': 200,
            'height': 40,
            'svg': '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 200 40"><rect width="200" height="40" fill="#000"/></svg>',
          },
        ],
        'controls': [
          {'id': 'done', 'kind': 'button', 'label': 'Done', 'event': 'done', 'x': 0, 'y': 0, 'width': 100, 'height': 40},
        ],
      },
    },
    'panel:wx:onEvent': (Map<String, dynamic> args) async {
      events?.add(args);
      await beforeClose?.call();
      return {'values': <String, dynamic>{}, 'close': true};
    },
  };

  Future<HaLoServices> servicesWith(Map<String, dynamic> stubs, {List<String> placed = const [panelId]}) async {
    final HaLoHarness(:services, :settings) = await makeHaLoServices(stubs: stubs);
    await settings.setProfileOperatorCall(SettingsService.defaultProfileId, 'KI2D');
    await settings.recordOnboardingShown(OnboardingFlows.operationSheet);
    await settings.setLayoutData(
      LayoutKeys.operationDock,
      DockSplit(
        Axis.horizontal,
        [
          DockGroup(['logging']),
          DockGroup(placed),
        ],
        [2, 1],
      ).toJson(),
    );
    return services;
  }

  final navigator = GlobalKey<NavigatorState>();

  /// The real Operation view, as the app's first route or, without [home], pushed over an empty one.
  Future<DockHost> pumpOperation(WidgetTester tester, HaLoServices services, {bool home = true}) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final operation = await services.operations.create(stationCall: 'KI2D');
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          navigatorKey: navigator,
          home: home ? OperationView(services: services, operationUuid: operation.uuid) : const SizedBox(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    if (!home) {
      unawaited(
        navigator.currentState!.push(
          MaterialPageRoute<void>(
            builder: (_) => OperationView(services: services, operationUuid: operation.uuid),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }
    return tester.state(find.byType(OperationView)) as DockHost;
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  }

  /// A host call as the kernel stamps it, from inside the caller's `panel.onEvent` unless [duringPanelEvent] says otherwise.
  Future<dynamic> call(HaLoServices services, String method, String caller, Map<String, dynamic> params, {bool duringPanelEvent = true}) =>
      services.extensions.debugHandleHostCall(method, {'extensionKey': caller, 'ns': caller, 'duringPanelEvent': duringPanelEvent, ...params});

  testWidgets('showPanel opens the panel over the view as a placement of its own, and its event answer closes it', (tester) async {
    final events = <Map<String, dynamic>>[];
    final services = await servicesWith(hooks(events: events));
    await pumpOperation(tester, services);

    // Answered at once: the onEvent that asks has seconds, and the pane stays open for as long as the operator wants.
    expect(await call(services, 'showPanel', 'wx', {'panel': 'forecast', 'title': 'Forecast'}), {'accepted': true});
    await tester.pumpAndSettle();

    expect(find.text('Forecast detail'), findsOneWidget, reason: 'the modal render\'s title replaces the one the call gave');
    // Two Done buttons: the placed pane's and the modal's. The modal is the one on top.
    expect(find.bySemanticsLabel('Done'), findsNWidgets(2));

    expect(await call(services, 'showPanel', 'wx', {'panel': 'forecast'}), {'accepted': false, 'reason': 'open'});
    expect(await call(services, 'showPanel', 'wx', {'panel': 'theirs'}), {
      'accepted': false,
      'reason': 'invalid',
    }, reason: 'another extension\'s panel is not the caller\'s to open');

    await tester.tap(find.bySemanticsLabel('Done').last);
    await tester.pumpAndSettle();

    expect(events.single['instanceId'], '$panelId#modal', reason: 'the modal answers events as its own placement, not the placed pane\'s');
    expect(find.text('Forecast detail'), findsNothing);

    // Closed, it opens again.
    await call(services, 'showPanel', 'wx', {'panel': 'forecast'});
    await tester.pumpAndSettle();
    expect(find.text('Forecast detail'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Done').last);
    await tester.pumpAndSettle();

    await unmount(tester);
  });

  testWidgets('neither opens a pane unless the operator asked: from a timer, a socket or a render each throws', (tester) async {
    final services = await servicesWith(hooks());
    final host = await pumpOperation(tester, services);

    await expectLater(call(services, 'showPanel', 'wx', {'panel': 'forecast'}, duringPanelEvent: false), throwsA(isA<ExtensionHostException>()));
    await expectLater(call(services, 'showFullSize', 'wx', {'instanceId': panelId}, duringPanelEvent: false), throwsA(isA<ExtensionHostException>()));
    await tester.pumpAndSettle();
    expect(find.text('Forecast detail'), findsNothing);
    expect(host.dockKey.currentState!.fullSizeModule, isNull);

    // Putting one back takes nothing from the operator.
    await call(services, 'showFullSize', 'wx', {'instanceId': panelId});
    await tester.pumpAndSettle();
    expect(await call(services, 'showFullSize', 'wx', {'instanceId': panelId, 'show': false}, duringPanelEvent: false), {'accepted': true});
    await tester.pumpAndSettle();
    expect(host.dockKey.currentState!.fullSizeModule, isNull);

    await unmount(tester);
  });

  testWidgets('a command opens its extension\'s panel, and shows its pane full size', (tester) async {
    final services = await servicesWith(hooks());
    final host = await pumpOperation(tester, services);

    expect(await services.handleCommandAction('showPanel', {'extensionKey': 'wx', 'panel': 'forecast'}), isNull);
    await tester.pumpAndSettle();
    expect(find.text('Forecast detail'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Done').last);
    await tester.pumpAndSettle();

    expect(await services.handleCommandAction('showFullSize', {'extensionKey': 'wx', 'panel': 'forecast'}), isNull);
    await tester.pumpAndSettle();
    expect(host.dockKey.currentState!.fullSizeModule, panelId);
    host.dockKey.currentState!.closeFullSize();
    await tester.pumpAndSettle();

    final refused = await services.handleCommandAction('showPanel', {'extensionKey': 'wx', 'panel': 'theirs'});
    expect(refused?.failed, isTrue, reason: 'the command bar says it could not, rather than nothing happening');
    await tester.pumpAndSettle();
    expect(find.text('Theirs'), findsNothing);

    await unmount(tester);
  });

  testWidgets('an event answer\'s close leaves a placed pane where it is', (tester) async {
    final services = await servicesWith(hooks());
    final host = await pumpOperation(tester, services);

    await tester.tap(find.bySemanticsLabel('Done'));
    await tester.pumpAndSettle();

    expect(find.bySemanticsLabel('Done'), findsOneWidget);
    expect(host.dockKey.currentState!.spec.collectModules(), contains(panelId));

    await unmount(tester);
  });

  testWidgets('showFullSize shows only the caller\'s own placement, and puts it back', (tester) async {
    final services = await servicesWith(hooks());
    final host = await pumpOperation(tester, services);
    DockLayoutViewState dock() => host.dockKey.currentState!;

    expect(await call(services, 'showFullSize', 'wx', {'instanceId': panelId}), {'accepted': true});
    await tester.pumpAndSettle();
    expect(dock().fullSizeModule, panelId);

    expect(await call(services, 'showFullSize', 'wx', {'instanceId': panelId, 'show': false}), {'accepted': true});
    await tester.pumpAndSettle();
    expect(dock().fullSizeModule, isNull);

    // The operator closing it is no reason to refuse their next click.
    expect(await call(services, 'showFullSize', 'wx', {'instanceId': panelId}), {'accepted': true});
    await tester.pumpAndSettle();
    dock().closeFullSize();
    await tester.pumpAndSettle();
    expect(await call(services, 'showFullSize', 'wx', {'instanceId': panelId}), {'accepted': true});
    await tester.pumpAndSettle();
    dock().closeFullSize();
    await tester.pumpAndSettle();

    await expectLater(
      call(services, 'showFullSize', 'other', {'instanceId': panelId}),
      throwsA(isA<ExtensionHostException>()),
      reason: 'another extension\'s placement is not the caller\'s to show',
    );
    await expectLater(
      call(services, 'showFullSize', 'wx', {'instanceId': 'logging'}),
      throwsA(isA<ExtensionHostException>()),
      reason: 'nor is one of the app\'s own panes',
    );
    expect(await call(services, 'showFullSize', 'wx', {'instanceId': 'ext:wx:gone'}), {'accepted': false, 'reason': 'missing'});

    host.startLayoutEditing();
    await tester.pumpAndSettle();
    expect(await call(services, 'showFullSize', 'wx', {'instanceId': panelId}), {'accepted': false, 'reason': 'editing'});
    host.revertLayout();
    await tester.pumpAndSettle();

    await unmount(tester);
  });

  testWidgets('a close answered under a dialog the operator opened meanwhile closes the panel, not the dialog', (tester) async {
    final answer = Completer<void>();
    final services = await servicesWith(hooks(beforeClose: () => answer.future));
    await pumpOperation(tester, services);

    await call(services, 'showPanel', 'wx', {'panel': 'forecast'});
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Done').last);
    await tester.pump();
    unawaited(
      showDialog<void>(
        context: navigator.currentContext!,
        builder: (_) => const AlertDialog(content: Text('Meanwhile')),
      ),
    );
    await tester.pumpAndSettle();
    answer.complete();
    await tester.pumpAndSettle();

    // Popping the top route would close the operator's dialog and leave the panel up.
    expect(find.text('Meanwhile'), findsOneWidget);
    expect(find.text('Forecast detail'), findsNothing);
    expect(find.byType(OperationView), findsOneWidget);

    Navigator.of(tester.element(find.text('Meanwhile'))).pop();
    await tester.pumpAndSettle();
    await unmount(tester);
  });

  testWidgets('a panel open only over the view still gets the triggers it declares', (tester) async {
    final services = await servicesWith(hooks(on: ['qso']), placed: ['logging']);
    await pumpOperation(tester, services);
    LoggingControls controls() => tester.widget<LoggingControls>(find.byType(LoggingControls));

    // Without it the view never builds the draft the panel asked for, and it renders once and goes quiet.
    expect(controls().session.onQsoChanged, isNull);
    await call(services, 'showPanel', 'wx', {'panel': 'forecast'});
    await tester.pumpAndSettle();
    expect(controls().session.onQsoChanged, isNotNull);

    await tester.tap(find.bySemanticsLabel('Done').last);
    await tester.pumpAndSettle();
    expect(controls().session.onQsoChanged, isNull);

    await unmount(tester);
  });

  testWidgets('neither shows anything over a view the operator has left, and a dialog over the view does not count as leaving it', (tester) async {
    final services = await servicesWith(hooks());
    final host = await pumpOperation(tester, services);

    unawaited(
      showDialog<void>(
        context: navigator.currentContext!,
        builder: (_) => const AlertDialog(content: Text('Meanwhile')),
      ),
    );
    await tester.pumpAndSettle();
    expect(await call(services, 'showFullSize', 'wx', {'instanceId': panelId}), {'accepted': true});
    await tester.pumpAndSettle();
    expect(host.dockKey.currentState!.fullSizeModule, panelId);
    host.dockKey.currentState!.closeFullSize();
    Navigator.of(tester.element(find.text('Meanwhile'))).pop();
    await tester.pumpAndSettle();

    // A page over the view: the pane is still mounted under it, so only being in front tells the two apart.
    unawaited(navigator.currentState!.push(MaterialPageRoute<void>(builder: (_) => const Scaffold(body: Text('Elsewhere')))));
    await tester.pumpAndSettle();
    expect(await call(services, 'showFullSize', 'wx', {'instanceId': panelId}), {'accepted': false, 'reason': 'missing'});
    expect(await call(services, 'showPanel', 'wx', {'panel': 'forecast'}), {'accepted': false, 'reason': 'unavailable'});
    await tester.pumpAndSettle();
    expect(find.text('Forecast detail'), findsNothing);
    expect(host.dockKey.currentState!.fullSizeModule, isNull);

    navigator.currentState!.pop();
    await tester.pumpAndSettle();
    await unmount(tester);
  });

  testWidgets('showPanel waits for no other extension\'s dialog: it refuses busy', (tester) async {
    final services = await servicesWith(hooks());
    await pumpOperation(tester, services);

    final theirs = Completer<void>();
    unawaited(services.extensions.dialogs.run('other', () => theirs.future));
    // Queued, it would open long after the click it answered, over whatever the operator moved on to.
    expect(await call(services, 'showPanel', 'wx', {'panel': 'forecast'}), {'accepted': false, 'reason': 'busy'});
    theirs.complete();
    await tester.pumpAndSettle();
    expect(find.text('Forecast detail'), findsNothing);

    expect(await call(services, 'showPanel', 'wx', {'panel': 'forecast'}), {'accepted': true});
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Done').last);
    await tester.pumpAndSettle();
    await unmount(tester);
  });

  testWidgets('a layout naming a modal placement shows the placeholder, not a second copy of the modal', (tester) async {
    final services = await servicesWith(hooks(), placed: ['$panelId#modal']);
    await pumpOperation(tester, services);

    expect(find.byType(MissingPanelPane), findsOneWidget);
    expect(find.bySemanticsLabel('Done'), findsNothing);

    await unmount(tester);
  });

  testWidgets('the panel closes with the view it opened over', (tester) async {
    final services = await servicesWith(hooks());
    await pumpOperation(tester, services, home: false);

    await call(services, 'showPanel', 'wx', {'panel': 'forecast'});
    await tester.pumpAndSettle();
    expect(find.text('Forecast detail'), findsOneWidget);

    final route = ModalRoute.of(tester.element(find.byType(OperationView)))!;
    navigator.currentState!.removeRoute(route);
    await tester.pumpAndSettle();

    // Left up, it renders through a view that is gone and answers for an operation nobody has open.
    expect(find.byType(OperationView), findsNothing);
    expect(find.text('Forecast detail'), findsNothing);

    await unmount(tester);
  });
}
