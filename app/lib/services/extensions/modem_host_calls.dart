// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `host.modems`: an extension leases the app's own modem of a kind on a
// radio, steers it, and hears what it reads (docs/design/modems.md § 8,
// docs/extensions/radio.md#modems). The lease is the app's `ModemWatch`, the
// one the Signals pane reads: one modem per radio and kind, however many
// read it, and steering it steers it for all of them.
//
// A handle's events reach the sandbox the way a protocol listener's do,
// under the socket id the kernel reserved for it
// (`ExtensionHost.deliverSocketEvent`).

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:halo_core/halo_core.dart' show nowMillis, realNowMillis;
import 'package:halo_extension_host/halo_extension_host.dart';

import '../error_reporting_service.dart';
import '../modem/modem_service.dart';

/// How many modem handles one bundle may hold open at once: a kind on each
/// of two radios, and room to spare.
const maxModemHandlesPerBundle = 8;

/// How many events wait for a runtime that is not up yet. Past it, what a
/// modem reads is dropped; a state change, an error or a close still waits.
const maxHeldModemEvents = 256;

/// Reached through `RadioHostCalls`, which grants them under
/// `requiresRadioRead`: what a modem reads is what the radio hears. Its
/// `modemTransmit` keys the radio, and takes `requiresRadioWrite`.
class ModemHostCalls {
  ModemHostCalls({required this.bundleOf});

  static const _methods = {'modemOpen', 'modemClose', 'modemTrack', 'modemSearch', 'modemTransmit'};

  static bool handles(String method) => _methods.contains(method);

  /// The app's modems, and whether this build has them at all (the `modem`
  /// experiment, on a device with an audio engine). Without them every open
  /// is refused.
  ModemService? service;
  bool Function() available = () => false;

  /// The station node a radio named by an extension is: its id, or `A` /
  /// `B` for a set's radio, as `readRadio` takes. Null for none.
  String? Function(String radio)? radioNode;

  /// Whose handles a key counts toward: a bundle's sub-extensions share them.
  final String Function(String extensionKey) bundleOf;

  void Function(int socketId, Map<String, Object?> event)? _deliver;
  final List<(int, Map<String, Object?>)> _held = [];

  /// What a modem read past [maxHeldModemEvents] while the runtime booted:
  /// said once it is up, as the only trace those events leave.
  int _droppedWhileHeld = 0;
  final Map<int, _Handle> _handles = {};

  /// Releases, unannounced, the handles whose ids the kernel dropped with an
  /// unloaded extension.
  void dropped(Iterable<int> socketIds) {
    for (final id in socketIds) {
      final handle = _handles.remove(id);
      try {
        handle?.release();
      } catch (e, st) {
        // Reported, not thrown: the rest are still released, and a runtime
        // being replaced is not left half torn down by one modem.
        ErrorReportingService.report(e, st, context: 'modems:release');
      }
    }
  }

  /// Releases every handle for a runtime that is going away, or one starting:
  /// the ids its events would arrive under mean nothing to a new kernel.
  void closeAll() {
    dropped(_handles.keys.toList());
    _deliver = null;
    _held.clear();
    _droppedWhileHeld = 0;
  }

  /// The runtime is up: handles' events reach it from now on, beginning
  /// with those held while it booted.
  void attach(void Function(int socketId, Map<String, Object?> event) deliver) {
    _deliver = deliver;
    final held = [..._held];
    _held.clear();
    if (_droppedWhileHeld > 0) debugPrint('[modems] dropped $_droppedWhileHeld events heard while the extensions started');
    _droppedWhileHeld = 0;
    for (final (socketId, event) in held) {
      try {
        deliver(socketId, event);
      } catch (e, st) {
        ErrorReportingService.report(e, st, context: 'modems:deliver-held');
      }
    }
  }

  void _send(int socketId, Map<String, Object?> event) {
    final deliver = _deliver;
    if (deliver != null) return deliver(socketId, event);
    const kept = {'state', 'error', 'close'};
    if (kept.contains(event['type']) || _held.length < maxHeldModemEvents) {
      _held.add((socketId, event));
    } else {
      _droppedWhileHeld++;
    }
  }

  /// [method] for an extension already granted it.
  Future<dynamic> handle(String method, Map<String, dynamic> params) async {
    final extensionKey = params['extensionKey'] as String?;
    if (method == 'modemOpen') return _open(extensionKey!, params);
    final socketId = params['socketId'];
    final handle = _handles[socketId];
    if (handle == null || handle.extensionKey != extensionKey) throw ExtensionHostException('$method: modem $socketId is not open');
    return switch (method) {
      'modemClose' => _close(socketId as int),
      'modemTrack' => _track(handle, params['audioHz']),
      'modemTransmit' => await _transmit(handle, params),
      _ => _search(handle),
    };
  }

  void _open(String extensionKey, Map<String, dynamic> params) {
    final socketId = params['socketId'];
    if (socketId is! int || _handles.containsKey(socketId)) throw ExtensionHostException('modemOpen: modem $socketId is not reserved, or already in use');
    final kindId = params['kind'];
    final kind = DecoderKind.values.where((kind) => kind.id == kindId).firstOrNull;
    if (kind == null) throw ExtensionHostException('modemOpen: unknown kind ${kindId ?? ''}; one of ${DecoderKind.values.map((k) => k.id).join(', ')}');
    final modems = service;
    if (modems == null || !available()) throw ExtensionHostException('modemOpen: modems are not available in this build');
    final radio = params['radio'] ?? 'A';
    if (radio is! String) throw ExtensionHostException('modemOpen: radio must be a radio id, A, B or an address');
    final node = radioNode?.call(radio);
    if (node == null) throw ExtensionHostException('modemOpen: no radio $radio');
    final bundle = bundleOf(extensionKey);
    final held = _handles.values.where((handle) => bundleOf(handle.extensionKey) == bundle).length;
    if (held >= maxModemHandlesPerBundle) throw ExtensionHostException('modemOpen blocked: $bundle already has $held modems open');
    final watch = modems.watch(node, kind);
    final handle = _Handle(extensionKey, watch);
    _handles[socketId] = handle;
    // Read now, while the views are as the event found them; sent after the
    // watch has finished telling everyone. A handler run synchronously, as
    // the in-process runtime runs one, that closed or steered its modem from
    // inside the watch's event would otherwise close or add to the stream
    // that is firing it.
    handle.subscription = watch.heard.listen((heard) {
      final event = eventOf(watch, heard);
      scheduleMicrotask(() {
        if (identical(_handles[socketId], handle)) _send(socketId, event);
      });
    });
    _send(socketId, eventOf(watch, HeardState()));
    // A modem already read by the pane or another extension: its streams as
    // they are, so text arriving for one names a stream the reader knows.
    for (final view in watch.streams) {
      _send(socketId, eventOf(watch, HeardStream(view, state: view.state, tracked: view.id == watch.trackedStream)));
    }
  }

  void _close(int socketId) {
    _handles.remove(socketId)?.release();
    _send(socketId, {'type': 'close'});
  }

  int? _track(_Handle handle, Object? audioHz) {
    final watch = handle.watch;
    if (watch.kind.framed) throw ExtensionHostException('modemTrack: ${watch.kind.id} reads its whole passband');
    final (:low, :high) = pitchRangeOf(watch.kind);
    if (audioHz is! num || !audioHz.isFinite || audioHz < low || audioHz > high) {
      throw ExtensionHostException('modemTrack: audioHz must be ${low.round()}-${high.round()} in ${watch.kind.id}');
    }
    watch.listenAt(audioHz.toDouble());
    return watch.trackedStream;
  }

  void _search(_Handle handle) {
    final watch = handle.watch;
    if (watch.kind.framed) throw ExtensionHostException('modemSearch: ${watch.kind.id} reads its whole passband');
    watch.search();
  }

  /// One message, in the next slot or the next of `slot` (`first`,
  /// `second`), its lowest tone at `audioHz` or the radio's own: answered
  /// once it went out or did not, with why.
  Future<Map<String, Object?>> _transmit(_Handle handle, Map<String, dynamic> params) async {
    final transmitter = handle.watch.transmitter;
    if (transmitter == null) throw ExtensionHostException('modemTransmit: ${handle.watch.kind.id} does not transmit; ft8 and ft4 do');
    final message = params['message'];
    if (message is! String || message.trim().isEmpty) throw ExtensionHostException('modemTransmit: message must be a message to send');
    final slot = params['slot'];
    if (slot != null && slot != 'first' && slot != 'second') throw ExtensionHostException('modemTransmit: slot must be first or second');
    final audioHz = params['audioHz'];
    if (audioHz != null && (audioHz is! num || audioHz < 200 || audioHz > 3000)) throw ExtensionHostException('modemTransmit: audioHz must be 200-3000');
    final problem = await transmitter.sendOnce(
      message.trim().toUpperCase(),
      parity: slot == null ? null : (slot == 'first' ? 0 : 1),
      audioHz: (audioHz as num?)?.toDouble(),
      owner: handle,
    );
    return {'sent': problem == null, 'problem': ?problem?.name};
  }

  /// [heard] as the extension reads it (docs/extensions/radio.md#modems).
  /// Figures not known yet are left out, never zero.
  @visibleForTesting
  static Map<String, Object?> eventOf(ModemWatch watch, ModemHeard heard) => switch (heard) {
    HeardState() => {
      'type': 'state',
      'kind': watch.kind.id,
      'problem': watch.problem?.name,
      if (!watch.kind.framed) ...{'searching': watch.searching, 'audioHz': watch.pitchHz},
    },
    HeardStream(:final view, :final state, :final tracked) => {
      'type': 'stream',
      'id': view.id,
      'state': state.name,
      'tracked': tracked,
      'audioHz': view.audioHz,
      'widthHz': view.widthHz,
      'rfHz': ?view.rfHz,
      'snr': ?view.snrDb,
      'wpm': ?view.wpm,
    },
    HeardText(:final view, :final text) => {
      'type': 'text',
      'streamId': view.id,
      'text': text.text,
      'final': text.isFinal,
      'timeMillis': nowMillis(),
      'audioHz': view.audioHz,
      'rfHz': ?view.rfHz,
      'snr': ?(text.snrDb ?? view.snrDb),
      'confidence': ?text.confidence,
      'wpm': ?(text.wpm ?? view.wpm),
    },
    HeardDecode(:final view) => _decodeOf(view),
    HeardSlot(:final slotMillis, :final decodes) => {
      'type': 'slot',
      'time': slotMillis % Duration.millisecondsPerDay,
      'timeMillis': slotMillis + nowMillis() - realNowMillis(),
      'slot': (slotMillis ~/ watch.kind.slot.inMilliseconds).isEven ? 'first' : 'second',
      'decodes': decodes,
    },
  };

  /// WSJT-X's `decode`, by its field names, so the code that reads WSJT-X
  /// over UDP reads this too: `time` in milliseconds since midnight UTC,
  /// `deltaFrequency` the audio tone. `mode` is `FT8` or `FT4`, where WSJT-X
  /// writes a symbol.
  static Map<String, Object?> _decodeOf(ModemDecodeView view) {
    final decode = view.decode;
    final slot = decode.slotMillis;
    return {
      'type': 'decode',
      'mode': decode.mode,
      'message': decode.message,
      'time': slot % Duration.millisecondsPerDay,
      'timeMillis': slot + nowMillis() - realNowMillis(),
      'snr': ?decode.snrDb?.round(),
      'deltaTime': decode.deltaTime,
      'deltaFrequency': decode.audioHz.round(),
      if (view.dialKHz case final kHz?) 'dialFrequency': (kHz * 1000).round(),
      'rfHz': ?view.rfHz,
    };
  }
}

class _Handle {
  _Handle(this.extensionKey, this.watch);

  /// Kernel-stamped: the only extension whose calls reach this.
  final String extensionKey;
  final ModemWatch watch;
  StreamSubscription<ModemHeard>? subscription;

  void release() {
    unawaited(subscription?.cancel());
    // A closed handle keys nothing: the message it asked for would go out
    // later from a modem the pane or another extension still holds.
    watch.stopSending(this);
    watch.release();
  }
}
