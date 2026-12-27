// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An amplifier's keys and its power (docs/design/cat.md § Amplifiers).
// Beside CatService rather than in it: it needs nothing but the service's
// public face.

import 'dart:async';

import '../error_reporting_service.dart';
import 'cat_service.dart';
import 'driver.dart';
import 'transports/serial_transport_config.dart' show serialDtrHighConfigKey;

/// The power command running for each amplifier, by service.
final _powerTurns = Expando<Map<String, Future<void>>>();

extension CatAmplifiers on CatService {
  /// Presses [key] on an amplifier's panel. Answers null once sent, else
  /// why not: `unsupported` (a key this amplifier does not have),
  /// `disconnected` or `failed`. Addressed by node uuid, for
  /// [CatService.selectAntenna]'s reason.
  String? pressAmplifierKey(String uuid, AmplifierKey key) {
    final node = nodeFor(uuid);
    if (node != null && typeFor(node)?.driver.amplifierKeys.contains(key) == false) return 'unsupported';
    final session = connectedSession(uuid);
    if (session is! AmplifierSession) return 'disconnected';
    try {
      session.pressKey(key);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:amplifier-key');
      return 'failed';
    }
    return null;
  }

  /// Whether this connection to [uuid] can switch it on: a serial port
  /// whose DTR moves while open, on the desktop or the web. Not a bridge's
  /// socket, whose lines are the bridge's, nor Android's port.
  bool canPowerAmplifier(String uuid) => switch (connectedSession(uuid)) {
    final AmplifierSession session => session.canPowerOn,
    _ => false,
  };

  /// Whether [uuid] is an amplifier this computer holds on: one whose power
  /// is the DTR line ([EquipmentDriver.powerHeldByLine]), with DTR high
  /// stored, which every connect raises. A DTR high on any other amplifier
  /// is the operator's own Advanced setting, powering an interface.
  bool amplifierHeldOn(String uuid) {
    final node = nodeFor(uuid);
    final driver = node == null ? null : typeFor(node)?.driver;
    return driver != null && driver.powerHeldByLine && node!.config[serialDtrHighConfigKey] == true;
  }

  /// Switches an amplifier on or off (docs/design/cat.md § SPE Expert, §
  /// Elecraft KPA500 and KPA1500).
  ///
  /// Where the DTR line is the amplifier's power
  /// ([EquipmentDriver.powerHeldByLine]), On holds it high, so the node
  /// stores it ([serialDtrHighConfigKey]) and every connect raises it again:
  /// a reconnect that lowered it would switch the amplifier off. An
  /// amplifier that is answering is on already, and On only takes its hold.
  /// Off forgets it over any connection: a hold left stored on a node moved
  /// to a bridge would raise the line again once moved back. Elsewhere power
  /// is a command, and a stored DTR high is the operator's to keep.
  /// Answers null once done, else why not: `disconnected`, `unsupported` (On
  /// over a connection with no live line), or `failed`, which is reported —
  /// [told] when the caller shows the operator a message of its own.
  ///
  /// One at a time per amplifier, line and stored hold together: an Off
  /// pressed during On's half second otherwise lands first and is undone,
  /// on the line or in the store, by the On that finishes after it.
  Future<String?> setAmplifierPower(String uuid, {required bool on, bool told = false}) {
    final turns = _powerTurns[this] ??= {};
    final result = (turns[uuid] ?? Future<void>.value()).then((_) => _setAmplifierPower(uuid, on: on, told: told));
    final turn = turns[uuid] = result.then<void>((_) {}, onError: (_) {});
    unawaited(turn.whenComplete(() => turns[uuid] == turn ? turns.remove(uuid) : null));
    return result;
  }

  Future<String?> _setAmplifierPower(String uuid, {required bool on, required bool told}) async {
    final session = connectedSession(uuid);
    if (session is! AmplifierSession || nodeFor(uuid) == null) return 'disconnected';
    if (on && !session.canPowerOn) return 'unsupported';
    final state = stateFor(uuid);
    try {
      if (!await (on ? session.powerOn(answering: !state.stale && state.amplifier != null) : session.powerOff())) return 'disconnected';
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:amplifier-power', told: told);
      return 'failed';
    }
    final node = nodeFor(uuid);
    if (node != null && typeFor(node)?.driver.powerHeldByLine == true && node.config[serialDtrHighConfigKey] != on) {
      await updateNode(node.copyWith(config: {...node.config, serialDtrHighConfigKey: on}));
    }
    return null;
  }
}
