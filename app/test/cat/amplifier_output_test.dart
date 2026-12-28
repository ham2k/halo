// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What each amplifier is said to put out for a drive: published figures, in round numbers.

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/amplifier_output.dart';
import 'package:ham2k_logger/services/cat/drivers/elecraft_amp_driver.dart';
import 'package:ham2k_logger/services/cat/drivers/spe_expert_driver.dart';
import 'package:ham2k_logger/services/cat/equipment.dart';

void main() {
  AmplifierStatus status(String model, {AmplifierLevel level = AmplifierLevel.high, String? band = '20m'}) =>
      AmplifierStatus(model: model, operate: true, transmitting: false, input: 1, level: level, band: band);
  List<num> outputs(AmplifierOutput driver, AmplifierStatus status) => [
    for (final drive in const [5, 10, 20, 30, 40, 50, 100]) driver.outputFor(drive, status),
  ];

  const spe = SpeExpertDriver();

  test('each model makes its published output in round numbers, and never more than it is rated for', () {
    expect(outputs(const ElecraftAmpDriver(ElecraftAmp.kpa500), status('KPA500')), [75, 150, 300, 450, 500, 500, 500]);
    expect(outputs(const ElecraftAmpDriver(ElecraftAmp.kpa1500), status('KPA1500')), [150, 300, 600, 900, 1200, 1500, 1500]);
    expect(outputs(spe, status('13K')), [200, 400, 800, 1200, 1300, 1300, 1300]);
    expect(outputs(spe, status('15K')), [150, 300, 600, 900, 1200, 1500, 1500]);
    expect(outputs(spe, status('20K')), [150, 300, 600, 900, 1200, 1500, 2000]);
  });

  test("an SPE's level caps it, whatever drives it", () {
    num at(String model, AmplifierLevel level) => spe.outputFor(100, status(model, level: level));
    expect(
      [
        for (final model in const ['13K', '15K', '20K']) at(model, AmplifierLevel.low),
      ],
      [500, 500, 500],
    );
    expect(
      [
        for (final model in const ['13K', '15K', '20K']) at(model, AmplifierLevel.mid),
      ],
      [900, 1000, 1000],
    );
  });

  test('a 1.3K-FA makes less on 6 m, and only it does', () {
    expect(spe.outputFor(100, status('13K', band: '6m')), 1100);
    expect(spe.outputFor(100, status('15K', band: '6m')), 1500);
    expect(spe.outputFor(100, status('13K', band: '6m', level: AmplifierLevel.low)), 500);
  });

  // The trap: a step wider than the output, which logs a QRP drive as no power at all.
  test('a drive of tenths of a watt does not round to nothing', () {
    expect(amplifiedPower(0.1, gain: 15, limit: 500), 2);
    expect(amplifiedPower(0, gain: 15, limit: 500), 0);
  });
}
