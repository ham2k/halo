// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The status-bar notice for a set working split under SO2R
// (docs/design/cat.md § Radio B, for SO2R).

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/main.dart';
import 'package:ham2k_logger/services/cat/so2r_split_watch.dart';
import 'package:ham2k_logger/services/radio_service.dart';
import 'package:ham2k_logger/services/status_bar_service.dart';

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HaLoServices services;

  setUp(() async {
    services = (await makeHaLoServices()).services;
    services.so2rSplitWatch.start();
    addTearDown(services.so2rSplitWatch.dispose);
  });

  StatusBarNotice? notice(String set) => services.statusBar.activeNotices.where((n) => n.key == So2rSplitWatch.keyFor(set)).firstOrNull;

  void split(String vfoKey) => services.radio.setVfo(vfoKey, freq: 14025, txFreq: 14027, origin: VfoOrigin.radio);

  Future<void> so2r() async {
    await services.settings.setExperimentEnabled('so2r', true);
    await services.cat.setRadio2('radio-b');
  }

  test('outside SO2R a split is ordinary, and says nothing', () {
    split('vfoA');
    expect(notice('A'), isNull);
  });

  // The trap: the experiment alone is one radio, where split is supported,
  // and `vfoB` still holds what an earlier Radio B left in it.
  test('with SO2R on but no Radio B picked, a split says nothing', () async {
    await services.settings.setExperimentEnabled('so2r', true);
    split('vfoA');
    split('vfoB');
    expect((notice('A'), notice('B')), (null, null));
  });

  test('under SO2R a split set is named, and its action ends that split and takes the notice down', () async {
    await so2r();
    split('vfoB');
    expect(notice('A'), isNull, reason: 'set A is simplex');
    final shown = notice('B')!;
    expect(shown.text, contains('Radio B'));
    shown.actions.single.onTap();
    expect(services.radio.vfo('vfoB').txFreq, isNull, reason: 'the action ends the split, not just the notice');
    expect(notice('B'), isNull);
  });

  // The trap: re-posting on every VFO change would put back a notice the
  // operator dismissed each time the dial moved.
  test('a dismissed notice stays down while its split lasts, and comes back with the next one', () async {
    await so2r();
    split('vfoA');
    services.statusBar.dismissNotice(So2rSplitWatch.keyFor('A'));
    services.radio.setVfo('vfoA', freq: 14030, origin: VfoOrigin.radio);
    expect(notice('A'), isNull);
    services.radio.setVfo('vfoA', clearTxFreq: true, origin: VfoOrigin.radio);
    split('vfoA');
    expect(notice('A'), isNotNull);
  });

  test('turning SO2R on finds a split already running, and turning it off takes the notice down', () async {
    split('vfoA');
    await so2r();
    expect(notice('A'), isNotNull);
    await services.settings.setExperimentEnabled('so2r', false);
    expect(notice('A'), isNull);
  });
}
