// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The last mile of RUN and SNP — `handleCommandAction`'s `setOpStyle` case:
// the operating style of the set the operator is in
// (docs/design/logging-fields.md § Operating style).
import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/operating_style.dart';

import '../support/halo_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // The style is how the operator is working and what the next contact
  // records: it is not ESM's, so neither ESM's experiment nor a radio that
  // can key stands in its way, and naming it never switches ESM on.
  test('sets the style with no radio and no experiment, and leaves ESM as it was', () async {
    final services = (await makeHaLoServices()).services;
    services.openOperationContext('op');
    expect(await services.handleCommandAction('setOpStyle', {'opStyle': 'normal'}), isNull);
    expect(services.cat.styleOf('A'), OperatingStyle.normal);
    expect(await services.handleCommandAction('setOpStyle', {'opStyle': 'run'}), isNull);
    expect(services.cat.styleOf('A'), OperatingStyle.run);
    expect(services.cat.enterSends.value.on, isFalse);
  });

  test("under SO2R it is the style of the set the operator is in", () async {
    final services = (await makeHaLoServices()).services;
    services.openOperationContext('op');
    await services.settings.setExperimentEnabled('so2r', true);
    services.cat.setStyle('A', OperatingStyle.run);
    services.cat.setStyle('B', OperatingStyle.run);
    services.cat.noteOperatorRadio('B');
    await services.handleCommandAction('setOpStyle', {'opStyle': 'normal'});
    expect((services.cat.styleOf('A'), services.cat.styleOf('B')), (OperatingStyle.run, OperatingStyle.normal));
  });

  // The trap: answering success, which leaves the hook's confirm saying a
  // style was set while every new contact goes on recording the old one.
  test('a style it does not know changes nothing, and fails aloud', () async {
    final services = (await makeHaLoServices()).services;
    services.openOperationContext('op');
    services.cat.setStyle('A', OperatingStyle.run);
    final outcome = await services.handleCommandAction('setOpStyle', {'opStyle': 'S&P'});
    expect(outcome?.failed, isTrue);
    expect(outcome?.text, contains('S&P'));
    expect(services.cat.styleOf('A'), OperatingStyle.run);
  });

  // The trap: confirming a style from Home that nothing tracks, and that the
  // operation which next starts tracking resets to S&P anyway.
  test('by default, with no operation open, it fails aloud and changes nothing', () async {
    final services = (await makeHaLoServices()).services;
    final outcome = await services.handleCommandAction('setOpStyle', {'opStyle': 'run'});
    expect((outcome?.failed, outcome?.text), (true, 'Open an operation to set Run or S&P'));
    expect(services.cat.styleOf('A'), OperatingStyle.normal);
  });

  // Chasing is an operation of its own for the style: the trap is RUN typed
  // there answering "open an operation" while its keyer keys.
  test('by default, with Chasing on screen, it sets the style', () async {
    final services = (await makeHaLoServices()).services;
    services.showChasingContext(services.openChasingContext());
    expect(await services.handleCommandAction('setOpStyle', {'opStyle': 'run'}), isNull);
    expect(services.cat.trackedStyleOf('A'), OperatingStyle.run);
  });
}
