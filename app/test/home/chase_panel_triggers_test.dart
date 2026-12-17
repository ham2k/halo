// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A panel in the Chasing view hears `spots` and `checklist` as one in an
// operation does. Chasing is where an award panel is read most — the
// stations worth chasing, and which are already worked — and without these
// it renders once and stays as it was until the hourly tick.

import 'package:flutter_test/flutter_test.dart';
import 'package:halo_core/halo_core.dart';
import 'package:halo_widgets/halo_widgets.dart';
import 'package:ham2k_logger/services/settings_service.dart';
import 'package:ham2k_logger/views/chase_view.dart';
import 'package:ham2k_logger/views/operation/extension_panel.dart';
import 'package:ham2k_logger/views/operation/panel_feed_triggers.dart';
import 'package:material_ui/material_ui.dart';

import '../support/fake_clock.dart';
import '../support/halo_test_support.dart';

void main() {
  /// One extension panel, declaring both triggers. The shape is
  /// `invokeHookAll`'s: one envelope per hook, its panels inside.
  const hooks = <String, dynamic>{
    'panel:*:getPanels': [
      {
        'key': 'wx',
        'ok': true,
        'value': [
          {
            'key': 'gifts',
            'title': 'Gifts',
            'on': ['spots', 'checklist'],
          },
        ],
      },
    ],
    'panel:wx:render': {'kind': 'markdown', 'content': 'ok'},
  };

  testWidgets('a Chasing panel hears spots and the checklist while on screen, and catches up coming back', (tester) async {
    // The spots trigger reads the real clock and waits on a Timer: both run
    // on the test's fake time, and each wait below pumps past the window a
    // change may land in.
    followFakeClock();
    final harness = await makeHaLoServices(stubs: hooks);
    final services = harness.services;
    await services.setOperatorCall('N0DEV');
    await harness.settings.setLayoutData(
      LayoutKeys.chaseDock,
      DockSplit(
        Axis.horizontal,
        [
          DockGroup([ChaseView.loggingPanelId]),
          DockGroup(['ext:wx:gifts']),
        ],
        [2, 1],
      ).toJson(),
    );
    var visible = true;
    late StateSetter setVisible;
    await pumpHaLo(
      tester,
      (services) => StatefulBuilder(
        builder: (context, setState) {
          setVisible = setState;
          return Offstage(
            offstage: !visible,
            child: ChaseView(services: services, visible: visible),
          );
        },
      ),
      harness: harness,
      size: const Size(1400, 900),
    );
    await settleFrames(tester);

    PanelRenderContext seen() => tester.widget<ExtensionPanel>(find.byType(ExtensionPanel, skipOffstage: false)).renderContext;
    var n = 0;
    void spot() => services.extensions.spotMarks.mark('dev', ['spot-${n++}'], (icon: null, color: null, note: null, boost: 0, hidden: false));
    Future<void> claim() => tester.runAsync(
      () => services.claims.applyUpgrades([
        StoredClaim.fromQso(
          program: 'gifts',
          version: 1,
          claim: QsoClaim.tryParse({'holder': 'N0DEV', 'ref': 'W2R-${n++}', 'band': null, 'mode': null, 'level': 'worked', 'edition': ''})!,
          qso: 'q-$n',
          atMillis: 1,
        ),
      ]),
    );

    final start = seen();
    spot();
    await tester.pump(spotsTriggerEvery);
    await settleFrames(tester, frames: 2);
    expect(seen().spotsRevision, greaterThan(start.spotsRevision), reason: 'a spot change reaches the panel');
    await claim();
    await settleFrames(tester, frames: 2);
    expect(seen().checklistRevision, greaterThan(start.checklistRevision), reason: 'a claim taken in reaches the panel');

    setVisible(() => visible = false);
    await settleFrames(tester, frames: 2);
    final hidden = seen();
    spot();
    await claim();
    await tester.pump(spotsTriggerEvery);
    await settleFrames(tester, frames: 2);
    expect(seen().spotsRevision, hidden.spotsRevision, reason: 'out of sight, the view rebuilds for nothing');
    expect(seen().checklistRevision, hidden.checklistRevision);

    setVisible(() => visible = true);
    await settleFrames(tester, frames: 2);
    expect(seen().spotsRevision, greaterThan(hidden.spotsRevision), reason: 'back in front, the panel hears what moved while it was away');
    expect(seen().checklistRevision, greaterThan(hidden.checklistRevision));
    await tester.pump(const Duration(seconds: 2));
  });
}
