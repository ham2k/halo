// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:flutter_test/flutter_test.dart';
import 'package:ham2k_logger/services/cat/antenna_graph.dart';
import 'package:ham2k_logger/services/cat/capability.dart';

const flex = CapabilityAddress('flex', kCapabilitySwitch, key: radioSwitchKey);
const genius = CapabilityAddress('ag', kCapabilitySwitch);

CapabilityAddress input(CapabilityAddress at, String port) => CapabilityAddress.input(at.device, kCapabilitySwitch, at.key!, port);
CapabilityAddress output(CapabilityAddress at, String port) => CapabilityAddress.output(at.device, kCapabilitySwitch, at.key!, port);
WiringEdge antennaOn(CapabilityAddress at, String port, String antenna) => WiringEdge(port: input(at, port), fedBy: CapabilityAddress.device(antenna));

/// A Flex whose ANT1 takes the Antenna Genius' port A, with a yagi and a dipole on the Genius,
/// a vertical straight on ANT2, and a beverage on the receive-only RX_A.
final shack = [
  WiringEdge(port: input(flex, 'ANT1'), fedBy: output(genius, '1')),
  antennaOn(flex, 'ANT2', 'vertical'),
  antennaOn(flex, 'RX_A', 'beverage'),
  antennaOn(genius, '1', 'yagi'),
  antennaOn(genius, '2', 'dipole'),
];

SwitchView flexOn(String port) => SwitchView(
  flex,
  routes: {kCapabilityTransmitter: port, kCapabilityReceiver: port},
  reach: {
    kCapabilityTransmitter: {'ANT1', 'ANT2'},
    kCapabilityReceiver: {'ANT1', 'ANT2', 'RX_A'},
  },
);

SwitchView geniusOn(String? antenna, {bool settable = true}) => SwitchView(genius, routes: {'1': antenna}, settable: settable);

void main() {
  test('reads the antenna a radio is on through the switches as they are now', () {
    expect(AntennaGraph(shack, [flexOn('ANT1'), geniusOn('2')]).antennaAt(flex, kCapabilityTransmitter), 'dipole');
    expect(AntennaGraph(shack, [flexOn('ANT2'), geniusOn('2')]).antennaAt(flex, kCapabilityTransmitter), 'vertical');
    expect(
      AntennaGraph(shack, [flexOn('ANT1'), geniusOn(null)]).antennaAt(flex, kCapabilityTransmitter),
      isNull,
      reason: 'a switch that has not said where it is says no antenna',
    );
  });

  // A receive-only jack reached from the transmitter is a route the radio cannot take: picked as
  // the transmit antenna, the radio would refuse it, or worse, transmit into a beverage.
  test('reaches through every setting, a receive-only jack from the receiver alone', () {
    final graph = AntennaGraph(shack, [flexOn('ANT2'), geniusOn('1')]);
    expect(graph.reachable(flex, kCapabilityTransmitter), {'yagi', 'dipole', 'vertical'});
    expect(graph.reachable(flex, kCapabilityReceiver), {'yagi', 'dipole', 'vertical', 'beverage'});
  });

  // An edge into a switch the station no longer has: followed, the picker offers antennas nothing
  // can connect, and a route through it sets the radio's jack and leaves the rest undone.
  test('reaches nothing through a switch it does not know', () {
    final graph = AntennaGraph(shack, [flexOn('ANT2')]);
    expect(graph.reachable(flex, kCapabilityTransmitter), {'vertical'});
    expect(graph.routeTo(flex, kCapabilityTransmitter, 'dipole'), isNull);
  });

  test('routes with the fewest changes, and with none where the antenna already is', () {
    final graph = AntennaGraph(shack, [flexOn('ANT2'), geniusOn('1')]);
    expect(graph.routeTo(flex, kCapabilityTransmitter, 'dipole'), [
      (address: flex, output: kCapabilityTransmitter, input: 'ANT1'),
      (address: genius, output: '1', input: '2'),
    ]);
    expect(graph.routeTo(flex, kCapabilityTransmitter, 'vertical'), isEmpty);
    expect(graph.routeTo(flex, kCapabilityTransmitter, 'beverage'), isNull);
    expect(AntennaGraph(shack, [flexOn('ANT1'), geniusOn('1')]).routeTo(flex, kCapabilityTransmitter, 'yagi'), isEmpty);
  });

  // What the operator is shown is the whole way, not the part a pick would change: an antenna
  // already connected still has a route.
  test('the path to an antenna is every setting on its route, set or not', () {
    final graph = AntennaGraph(shack, [flexOn('ANT1'), geniusOn('1')]);
    expect(graph.pathTo(flex, kCapabilityTransmitter, 'yagi'), [
      (address: flex, output: kCapabilityTransmitter, input: 'ANT1'),
      (address: genius, output: '1', input: '1'),
    ]);
    expect(graph.pathTo(flex, kCapabilityTransmitter, 'beverage'), isNull);
    // A switch not connected yet cannot be set, and its antennas are still wired where they are.
    expect(AntennaGraph(shack, [flexOn('ANT1'), geniusOn('1', settable: false)]).pathTo(flex, kCapabilityTransmitter, 'dipole'), [
      (address: flex, output: kCapabilityTransmitter, input: 'ANT1'),
      (address: genius, output: '1', input: '2'),
    ]);
  });

  // A switch the app cannot set — a radio's one jack — is part of a route only where it already is.
  test('routes through a switch the app cannot set only where it already is', () {
    expect(AntennaGraph(shack, [flexOn('ANT1'), geniusOn('1', settable: false)]).routeTo(flex, kCapabilityTransmitter, 'dipole'), isNull);
    expect(AntennaGraph(shack, [flexOn('ANT1'), geniusOn('2', settable: false)]).routeTo(flex, kCapabilityTransmitter, 'dipole'), isEmpty);
  });

  // Two switches wired into each other by mistake: walked without a guard, the solver never ends.
  test('a loop in the wiring ends the walk', () {
    const other = CapabilityAddress('ag2', kCapabilitySwitch);
    final loop = [
      WiringEdge(port: input(genius, '1'), fedBy: output(other, '1')),
      WiringEdge(port: input(other, '1'), fedBy: output(genius, '1')),
      antennaOn(other, '2', 'yagi'),
    ];
    final graph = AntennaGraph(loop, [
      SwitchView(genius, routes: {'1': '1'}),
      SwitchView(other, routes: {'1': '1'}),
    ]);
    expect(graph.reachable(genius, '1'), {'yagi'});
    expect(graph.antennaAt(genius, '1'), isNull);
  });

  test('stored edges read back, and a record that is no edge is none', () {
    for (final edge in shack) {
      expect(WiringEdge.fromJson(edge.toJson()), edge);
    }
    expect(WiringEdge.fromJson({'port': 'ag/switch:main/out:1', 'fedBy': 'yagi'}), isNull, reason: 'an output is fed by nothing');
    expect(WiringEdge.fromJson({'port': 'ag/switch:main/in:1', 'fedBy': 'ag2/switch:main/in:1'}), isNull, reason: 'an input feeds nothing');
    expect(WiringEdge.fromJson({'port': 'ag/rx:main/in:1', 'fedBy': 'yagi'}), isNull);
  });
}
