// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The station's antenna side as a graph (docs/design/station-model.md § 7): antennas and switches,
// a radio's own antenna jacks and an amplifier's antenna ports among them, joined by "fed by" edges. Pure data: what the switches
// say now comes in, the settings that connect an antenna go out.

import 'package:flutter/foundation.dart';

import 'capability.dart';

/// One "fed by" edge: switch input [port] is fed by [fedBy], an antenna node (a bare device
/// address) or another switch's output. A record of its own, never config on either end, so it
/// can later carry a limit of its own, such as the bands a filter passes.
@immutable
class WiringEdge {
  final CapabilityAddress port, fedBy;
  const WiringEdge({required this.port, required this.fedBy});

  /// Null for a record that is not one: a port that is no switch input, or a feed that is
  /// neither a device nor a switch output.
  static WiringEdge? fromJson(Object? json) {
    if (json is! Map) return null;
    final port = CapabilityAddress.parse('${json['port']}');
    final fedBy = CapabilityAddress.parse('${json['fedBy']}');
    if (port == null || port.kind != kCapabilitySwitch || port.portIsInput != true || fedBy == null) return null;
    if (!fedBy.isDevice && (fedBy.kind != kCapabilitySwitch || fedBy.portIsInput != false)) return null;
    return WiringEdge(port: port, fedBy: fedBy);
  }

  Map<String, String> toJson() => {'port': '$port', 'fedBy': '$fedBy'};

  @override
  bool operator ==(Object other) => other is WiringEdge && other.port == port && other.fedBy == fedBy;

  @override
  int get hashCode => Object.hash(port, fedBy);

  @override
  String toString() => '$port ← $fedBy';
}

/// A switch as the graph reads it, a radio's own jacks included: where each output is now, and
/// which inputs each may take.
@immutable
class SwitchView {
  /// `<device>/switch:<key>`.
  final CapabilityAddress address;

  /// Each output's input now; an output missing, or null, is on nothing the switch has said.
  final Map<String, String?> routes;

  /// The inputs each output may take, where the switch says: a radio's receive-only jack reaches
  /// its receiver and never its transmitter. An output missing takes any input.
  final Map<String, Set<String>> reach;

  /// Where an output receives, for one that receives on another input than it transmits on: an
  /// amplifier's receive antenna. An output missing, or null, receives where [routes] has it.
  final Map<String, String?> receiveRoutes;

  /// Whether the app can set it. A radio that names no jacks has one, wired for good.
  final bool settable;

  /// Whether the app never sets it, connected or not: an amplifier's antenna ports follow its own
  /// band memory and its own keys. A route it is not already on is refused, not waited for.
  final bool readOnly;

  const SwitchView(this.address, {this.routes = const {}, this.receiveRoutes = const {}, this.reach = const {}, this.settable = true, this.readOnly = false})
    : assert(!readOnly || !settable);

  /// Where [output] is now: on the receive side, its receive input where it has one apart.
  String? routeOf(String output, {bool receive = false}) => (receive ? receiveRoutes[output] : null) ?? routes[output];
}

/// One setting of a route: [output] of the switch at [address] onto [input].
typedef RouteStep = ({CapabilityAddress address, String output, String input});

/// A route: every setting on it, and those of them not set now.
typedef RoutePlan = ({List<RouteStep> steps, List<RouteStep> changes});

class AntennaGraph {
  final List<WiringEdge> edges;
  final Map<CapabilityAddress, SwitchView> _switches;

  AntennaGraph(this.edges, Iterable<SwitchView> switches) : _switches = {for (final view in switches) view.address: view};

  late final Map<CapabilityAddress, CapabilityAddress> _feeds = {for (final edge in edges) edge.port: edge.fedBy};

  /// Whether any edge reaches [address]'s inputs: a switch, or a radio's jacks, the wiring says
  /// something of.
  bool describes(CapabilityAddress address) => edges.any((edge) => edge.port.capability == address);

  /// The inputs of [address] an edge feeds.
  Iterable<String> _wiredInputs(CapabilityAddress address) => [
    for (final edge in edges)
      if (edge.port.capability == address) edge.port.port!,
  ];

  Iterable<String> _inputsFor(CapabilityAddress address, String output) {
    final allowed = _switches[address]?.reach[output];
    return _wiredInputs(address).where((input) => allowed == null || allowed.contains(input));
  }

  /// The antenna on [output] of [address] now, walking the switches' live routes back through the
  /// edges: with [receive], each switch's receive side. Null where a switch has not said where it
  /// is, or an input is fed by nothing.
  String? antennaAt(CapabilityAddress address, String output, {bool receive = false}) => switch (outputsFrom(address, output, receive: receive).last.fedBy) {
    final fed? when fed.isDevice => fed.device,
    _ => null,
  };

  /// The outputs the signal passes now, from [output] of [address] on, and what feeds each: an
  /// antenna, or the next output. The last has none where its switch has not said where it is, or
  /// its input is fed by nothing.
  Iterable<({CapabilityAddress address, String output, CapabilityAddress? fedBy})> outputsFrom(
    CapabilityAddress address,
    String output, {
    bool receive = false,
  }) sync* {
    final seen = <CapabilityAddress>{};
    var at = (address: address, output: output);
    while (seen.add(CapabilityAddress.output(at.address.device, kCapabilitySwitch, at.address.key!, at.output))) {
      final input = _switches[at.address]?.routeOf(at.output, receive: receive);
      final fed = input == null ? null : _feeds[CapabilityAddress.input(at.address.device, kCapabilitySwitch, at.address.key!, input)];
      yield (address: at.address, output: at.output, fedBy: fed);
      if (fed == null || fed.isDevice) return;
      at = (address: fed.capability, output: fed.port!);
    }
  }

  /// Every antenna some setting of the switches connects to [output] of [address].
  Set<String> reachable(CapabilityAddress address, String output) => {for (final path in _paths(address, output, const {})) path.antenna};

  /// The settings that connect [antenna] to [output] of [address], the fewest changes from where
  /// the switches are now first: an empty list where it already is. Null where no setting does,
  /// or the route runs through a switch the app cannot set and that is elsewhere, or it would
  /// move a switch output [held] keeps on another input: a receive route around the transmit
  /// route, which it must not move. With [receive], a switch's receive side is where it is now.
  List<RouteStep>? routeTo(
    CapabilityAddress address,
    String output,
    String antenna, {
    Map<(CapabilityAddress, String), String> held = const {},
    bool receive = false,
  }) => plan(address, output, antenna, held: held, receive: receive)?.changes;

  /// [routeTo]'s route whole: every setting on it, and the ones it changes.
  RoutePlan? plan(CapabilityAddress address, String output, String antenna, {Map<(CapabilityAddress, String), String> held = const {}, bool receive = false}) =>
      _bestPath(address, output, antenna, held: held, receive: receive);

  /// Whether [antenna] is out of reach of [output] of [address] only because a switch the app
  /// never sets ([SwitchView.readOnly]) is elsewhere: a route that is refused at once, since
  /// nothing will move it.
  bool heldElsewhere(CapabilityAddress address, String output, String antenna, {bool receive = false}) {
    if (plan(address, output, antenna, receive: receive) != null) return false;
    final best = _bestPath(address, output, antenna, settableOnly: false, receive: receive);
    return best != null && best.changes.any((step) => _switches[step.address]?.readOnly ?? false);
  }

  /// Every setting on the way from [output] of [address] to [antenna], whether it is set now or
  /// not: the route [routeTo] would take, or where it would take none because a switch on the way
  /// cannot be set now (one not connected), the route the wiring has. Null where none reaches it.
  List<RouteStep>? pathTo(CapabilityAddress address, String output, String antenna, {bool receive = false}) =>
      (_bestPath(address, output, antenna, receive: receive) ?? _bestPath(address, output, antenna, settableOnly: false, receive: receive))?.steps;

  /// The settings [steps] hold, as [routeTo]'s `held` takes them.
  static Map<(CapabilityAddress, String), String> holding(Iterable<RouteStep> steps) => {for (final step in steps) (step.address, step.output): step.input};

  RoutePlan? _bestPath(
    CapabilityAddress address,
    String output,
    String antenna, {
    bool settableOnly = true,
    Map<(CapabilityAddress, String), String> held = const {},
    bool receive = false,
  }) {
    RoutePlan? best;
    for (final path in _paths(address, output, const {})) {
      if (path.antenna != antenna) continue;
      if (path.steps.any((step) => !_isReadOnly(step) && (held[(step.address, step.output)] ?? step.input) != step.input)) continue;
      final changes = [
        for (final step in path.steps)
          if (_isReadOnly(step)
              ? switch (_switches[step.address]!.routeOf(step.output, receive: receive)) {
                  final now? => now != step.input,
                  null => false,
                }
              : (held[(step.address, step.output)] ?? _switches[step.address]?.routeOf(step.output, receive: receive)) != step.input)
            step,
      ];
      if (settableOnly && changes.any((step) => _switches[step.address]?.settable == false)) continue;
      if (best == null || changes.length < best.changes.length) best = (steps: path.steps, changes: changes);
    }
    return best;
  }

  /// Whether [step] is on a switch the app never sets. Such a switch is no setting a route holds:
  /// its transmit and receive sides take one output to two inputs, and nothing moves it either
  /// way. And one that says nothing (an amplifier off, or not connected) is taken as on the way,
  /// so the switches the app sets beyond it are still routed.
  bool _isReadOnly(RouteStep step) => _switches[step.address]?.readOnly ?? false;

  Iterable<({String antenna, List<RouteStep> steps})> _paths(CapabilityAddress address, String output, Set<CapabilityAddress> seen) sync* {
    final here = CapabilityAddress.output(address.device, kCapabilitySwitch, address.key!, output);
    if (seen.contains(here)) return;
    final through = {...seen, here};
    for (final input in _inputsFor(address, output)) {
      final step = (address: address, output: output, input: input);
      final fed = _feeds[CapabilityAddress.input(address.device, kCapabilitySwitch, address.key!, input)]!;
      if (fed.isDevice) {
        yield (antenna: fed.device, steps: [step]);
        continue;
      }
      // An edge into a switch the station no longer has leads nowhere: offered, it would be an
      // antenna nothing can connect.
      if (!_switches.containsKey(fed.capability)) continue;
      for (final rest in _paths(fed.capability, fed.port!, through)) {
        yield (antenna: rest.antenna, steps: [step, ...rest.steps]);
      }
    }
  }
}
