// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Cluster Console's server picker: the same setting and the same Select
// Server dialog as Settings' Cluster Server row, so a node picked there is
// the one the service logs into; and that dialog's sorting.

import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ham2k_logger/services/cluster/cluster_link.dart';
import 'package:ham2k_logger/services/cluster/cluster_service.dart';
import 'package:ham2k_logger/services/cluster/cluster_settings.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/settings/cluster_console.dart';
import 'package:ham2k_logger/settings/cluster_settings_group.dart';
import 'package:ham2k_logger/settings/cluster_server_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SettingsService settings;
  late ClusterService cluster;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    settings = SettingsService(await SharedPreferences.getInstance());
    // Opening the console connects nothing, so no node is ever dialled here.
    cluster = ClusterService(
      settings: settings,
      loginCall: () => 'KI2D',
      password: (_) async => null,
      supported: true,
      connect: (host, port, timeout) => throw StateError('no node should be dialled'),
    );
    addTearDown(cluster.dispose);
  });

  Future<void> pumpConsole(WidgetTester tester) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          home: Scaffold(body: ClusterConsole(cluster: cluster)),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a node picked in the console is the setting the service logs into', (tester) async {
    await pumpConsole(tester);
    expect(find.text('K3LR'), findsOneWidget, reason: 'the picker shows the default node');

    await tester.tap(find.text('K3LR'));
    await tester.pumpAndSettle();
    expect(find.byType(ClusterServerDialog), findsOneWidget, reason: 'the console picks in the same dialog as Settings');
    await tester.ensureVisible(find.text('Glenwood, MD, USA'));
    await tester.tap(find.text('Glenwood, MD, USA'));
    await tester.pumpAndSettle();

    // A picker that kept a choice of its own would have the console naming
    // one node while the service logs into another.
    expect(find.byType(ClusterServerDialog), findsNothing);
    expect(ClusterSettings.node(settings).name, 'W3LPL');
    expect(cluster.status.node.name, 'W3LPL');
    expect(find.text('W3LPL'), findsOneWidget, reason: 'the picker follows the setting');
  });

  group('Sort by', () {
    Future<void> openDialog(WidgetTester tester, ClusterService pinger) async {
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: TextButton(
                  onPressed: () => showHaloDialog<void>(
                    context: context,
                    builder: (_) => ClusterServerDialog(settings: settings, cluster: pinger),
                  ),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
    }

    Future<void> sortBy(WidgetTester tester, String choice, {String from = 'Name'}) async {
      // With no location to measure from, the dialog opens sorted by name.
      await tester.tap(find.text(from).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text(choice).last);
      await tester.pump();
    }

    ClusterService clusterWith({
      ClusterConnector? connect,
      Future<GridLocation?> Function()? operatorLocation,
      Future<GridLocation?> Function()? operatorLocationLookup,
    }) {
      final service = ClusterService(
        settings: settings,
        loginCall: () => 'KI2D',
        password: (_) async => null,
        supported: true,
        connect: connect ?? (host, port, timeout) => Future.error(const SocketException('unreachable')),
        operatorLocation: operatorLocation,
        operatorLocationLookup: operatorLocationLookup,
      );
      addTearDown(service.dispose);
      return service;
    }

    double rowTop(WidgetTester tester, String name) => tester.getTopLeft(find.descendant(of: find.byType(ClusterServerDialog), matching: find.text(name))).dy;

    testWidgets('distance lists the nearest node first, from where the operator is', (tester) async {
      // Boston: K1TTT, in western Massachusetts, is nearest. A sort by the
      // list's own order would put K3LR above it, and one by name would put
      // JG1VGX-9 above K3LR.
      await openDialog(tester, clusterWith(operatorLocation: () async => gridToLocation('FN42')));
      await tester.pumpAndSettle();

      expect(find.text('Distance'), findsOneWidget, reason: 'distance is the first sort once a location is known');
      expect(rowTop(tester, 'K1TTT'), lessThan(rowTop(tester, 'K3LR')));
      expect(rowTop(tester, 'K3LR'), lessThan(rowTop(tester, 'JG1VGX-9')));
      expect(find.textContaining(RegExp(r'^[\d,]+ (km|mi)$')), findsNWidgets(knownClusterNodes.length), reason: 'every row says how far');
    });

    testWidgets('a location only the slow lookup finds fills the distances in, and moves no row', (tester) async {
      final lookup = Completer<GridLocation?>();
      await openDialog(tester, clusterWith(operatorLocation: () async => null, operatorLocationLookup: () => lookup.future));
      expect(find.text('Name'), findsOneWidget, reason: 'with nothing held, the dialog opens by name');
      final before = rowTop(tester, 'K1TTT');

      // Seconds after the dialog opened: re-sorting now would move the row
      // under the operator's pointer.
      lookup.complete(gridToLocation('FN42'));
      await tester.pumpAndSettle();
      expect(rowTop(tester, 'K1TTT'), before);
      expect(find.text('Name'), findsOneWidget);
      expect(find.textContaining(RegExp(r'^[\d,]+ (km|mi)$')), findsNWidgets(knownClusterNodes.length));
    });

    testWidgets('a location that fails to resolve leaves the dialog sorted by name, rows shown', (tester) async {
      // Left unhandled, the rows would wait hidden for an answer that never
      // comes.
      await openDialog(tester, clusterWith(operatorLocation: () async => throw Exception('the extension runtime restarted')));
      expect(find.text('Name'), findsOneWidget);
      expect(find.text('6L0NJ').hitTestable(), findsOneWidget, reason: 'first by name, and shown');
    });

    testWidgets('ping time lists the nodes fastest first, and the ones that did not answer last', (tester) async {
      final answers = {
        for (final host in ['ve7cc.net', 'dx.k3lr.com']) host: Completer<ClusterLink>(),
      };
      var dials = 0;
      await openDialog(
        tester,
        clusterWith(
          connect: (host, port, timeout) {
            dials++;
            return answers[host]?.future ?? Future.error(const SocketException('unreachable'));
          },
        ),
      );

      await sortBy(tester, 'Ping time');
      // Re-sorting before any answer is in would put them in the list's own
      // order, K3LR first, ahead of 6L0NJ.
      expect(rowTop(tester, '6L0NJ'), lessThan(rowTop(tester, 'K3LR')), reason: 'the rows hold until the answers are in');
      await sortBy(tester, 'Ping time', from: 'Ping time');
      expect(dials, knownClusterNodes.length, reason: 'picking it again during a run is that run, not a second dial of every node');
      // VE7CC-1 answers at once and K3LR a real 50ms later: a sort by name
      // would keep K3LR above VE7CC-1.
      answers['ve7cc.net']!.complete(_Link());
      await tester.pump();
      expect(rowTop(tester, 'K3LR'), lessThan(rowTop(tester, 'VE7CC-1')), reason: 'rows stay put until every node has answered');
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      answers['dx.k3lr.com']!.complete(_Link());
      await tester.pumpAndSettle();

      expect(rowTop(tester, 'VE7CC-1'), lessThan(rowTop(tester, 'K3LR')));
      expect(rowTop(tester, 'K3LR'), lessThan(rowTop(tester, 'K1TTT')), reason: 'a node that did not answer goes below every one that did');
      expect(find.textContaining(RegExp(r'^\d+ ms$')), findsNWidgets(2));
      expect(find.text('No answer'), findsNWidgets(knownClusterNodes.length - 2));
    });

    testWidgets('ping time cannot be picked with Connect to cluster off, since it dials every node', (tester) async {
      await settings.setSettingValue(ClusterSettings.group, ClusterSettings.connectKey, false);
      // This cluster's connector fails the test on any dial.
      await openDialog(tester, cluster);
      await sortBy(tester, 'Ping time');
      // A disabled item leaves the menu open.
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(find.byType(ClusterServerDialog), findsOneWidget);
      expect(find.text('No answer'), findsNothing);
      expect(find.text('Name'), findsOneWidget, reason: 'still listed, so the dropdown always holds its value, but disabled');
    });
  });

  group('Other', () {
    testWidgets('a typed server is one settings write, so the service dials the whole address once', (tester) async {
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Builder(
              builder: (context) => Scaffold(
                body: TextButton(
                  onPressed: () => showHaloDialog<void>(
                    context: context,
                    builder: (_) => ClusterServerDialog(settings: settings, cluster: cluster),
                  ),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Other'));
      await tester.tap(find.text('Other'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, 'dxc.example.net');
      await tester.enterText(find.byType(TextField).last, '8000');
      var writes = 0;
      settings.addListener(() => writes++);
      await tester.tap(find.text('Done'));
      await tester.pumpAndSettle();
      // Host, then port, then node as three writes would have the service
      // dial dxc.example.net at the old port before the new one.
      expect(writes, 1);
      expect(ClusterSettings.node(settings).address, 'dxc.example.net:8000');
    });
  });

  group('the console row', () {
    testWidgets('a failed session says why, not that it will connect on its own', (tester) async {
      final noCall = ClusterService(settings: settings, loginCall: () => null, password: (_) async => null, supported: true, connect: cluster.connect);
      addTearDown(noCall.dispose);
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Scaffold(body: ClusterConsole(cluster: noCall)),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(t.settings.cluster.consoleAutoConnect), findsOneWidget, reason: 'the precondition: idle says what brings it up');
      await tester.tap(find.text(t.settings.cluster.consoleConnect));
      await tester.pumpAndSettle();
      expect(noCall.status.state, ClusterState.failed);
      expect(find.text(clusterStatusText(noCall.status)), findsOneWidget);
      expect(find.text(t.settings.cluster.consoleAutoConnect), findsNothing);
    });

    testWidgets('another server with no host yet is named so at once, on a phone without overflowing', (tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await pumpConsole(tester);
      await settings.setSettingValue(ClusterSettings.group, ClusterSettings.nodeKey, ClusterSettings.custom);
      await tester.pumpAndSettle();
      // With no host, the node, and so the session, stays K3LR: only the
      // settings say the label must change — to a sentence that outgrows a
      // phone's row.
      expect(find.text(clusterServerText(settings)), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}

class _Link implements ClusterLink {
  @override
  Stream<List<int>> get data => const Stream.empty();

  @override
  void write(List<int> bytes) {}

  @override
  Future<void> close() async {}
}
