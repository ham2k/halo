// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An amplifier's keys and its power (docs/design/cat.md § Amplifiers).
// Beside CatService rather than in it: it needs nothing but the service's
// public face.

import 'dart:async';

import '../error_reporting_service.dart';
import 'amplifier_output.dart';
import 'cat_service.dart';
import 'driver.dart';
import 'equipment.dart';
import 'transports/serial_transport_config.dart' show serialDtrHighConfigKey;

/// The power command running for each amplifier, by service.
final _powerTurns = Expando<Map<String, Future<void>>>();

/// An amplifier a radio transmits through, and what it says of itself now: null while it is not
/// connected, off, or not answering.
typedef AmplifierInLine = ({String uuid, AmplifierStatus? status});

extension CatAmplifiers on CatService {
  /// The amplifier the set whose radio is [radio] (radio1's for null) transmits through. Null for
  /// one switched to another of its inputs, which amplifies some other radio.
  AmplifierInLine? amplifierInLine({String? radio}) {
    final fed = amplifierFedBy(radio: radio);
    if (fed == null) return null;
    final state = stateFor(fed.uuid);
    final status = state.status == EquipmentStatus.connected ? state.amplifier : null;
    return status != null && '${status.input}' != fed.input ? null : (uuid: fed.uuid, status: status);
  }

  /// Whether [amplifier] amplifies what its radio sends on [band] now: in operate, on a band it
  /// covers, and with nothing tripped, since an alarm puts it in standby whatever its operate
  /// field says yet. A null [band] is one nobody has said, and rules nothing out.
  bool amplifies(AmplifierInLine? amplifier, {required String? band}) {
    final status = amplifier?.status;
    if (status == null || !status.operate || status.alarm != null) return false;
    final output = _outputOf(amplifier!.uuid);
    return band == null || output == null || output.covers(band, status);
  }

  /// What reaches the antenna for [drive] watts from that radio on [band]: [amplifier]'s estimate
  /// while it [amplifies], else [drive] itself, as if it were not there.
  num outputPower(num drive, AmplifierInLine? amplifier, {required String? band}) =>
      amplifies(amplifier, band: band) ? _outputOf(amplifier!.uuid)?.outputFor(drive, amplifier.status!) ?? drive : drive;

  AmplifierOutput? _outputOf(String uuid) {
    final node = nodeFor(uuid);
    return switch (node == null ? null : typeFor(node)?.driver) {
      final AmplifierOutput output => output,
      _ => null,
    };
  }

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
  /// over a connection with no live line), or `failed`, which is reported.
  ///
  /// One at a time per amplifier, line and stored hold together: an Off
  /// pressed during On's half second otherwise lands first and is undone,
  /// on the line or in the store, by the On that finishes after it.
  Future<String?> setAmplifierPower(String uuid, {required bool on}) {
    final turns = _powerTurns[this] ??= {};
    final result = (turns[uuid] ?? Future<void>.value()).then((_) => _setAmplifierPower(uuid, on: on));
    final turn = turns[uuid] = result.then<void>((_) {}, onError: (_) {});
    unawaited(turn.whenComplete(() => turns[uuid] == turn ? turns.remove(uuid) : null));
    return result;
  }

  Future<String?> _setAmplifierPower(String uuid, {required bool on}) async {
    final session = connectedSession(uuid);
    if (session is! AmplifierSession || nodeFor(uuid) == null) return 'disconnected';
    if (on && !session.canPowerOn) return 'unsupported';
    final state = stateFor(uuid);
    try {
      if (!await (on ? session.powerOn(answering: !state.stale && state.amplifier != null) : session.powerOff())) return 'disconnected';
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:amplifier-power');
      return 'failed';
    }
    final node = nodeFor(uuid);
    if (node != null && typeFor(node)?.driver.powerHeldByLine == true && node.config[serialDtrHighConfigKey] != on) {
      await updateNode(node.copyWith(config: {...node.config, serialDtrHighConfigKey: on}));
    }
    return null;
  }
}
