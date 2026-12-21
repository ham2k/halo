// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// `host.modems`: an extension leases the app's own modem of a kind on a
// radio, steers it, and hears what it reads (docs/design/modems.md § 8,
// docs/extensions/radio.md#modems). The lease is the app's `ModemWatch`, the
// one the Signals pane reads: one modem per radio and kind, however many
// read it, and steering it steers it for all of them. A `cwSkimmer` or
// `rttySkimmer` is a `SkimmerWatch` of the handle's own, reading the range
// it asks for.
//
// A handle's events reach the sandbox the way a protocol listener's do,
// under the socket id the kernel reserved for it
// (`ExtensionHost.deliverSocketEvent`).

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:halo_audio/halo_audio.dart' show ModemStreamState, ModemTextEvent;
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

  static const _methods = {
    'modemOpen',
    'modemClose',
    'modemTrack',
    'modemSearch',
    'modemTransmit',
    'modemStop',
    'modemSetRange',
    'modemSetMinSnr',
    'modemSetSpeed',
    'modemSetHints',
    'modemKindFor',
  };

  /// The kinds an extension opens a skimmer as, and what each reads.
  static const skimmerKinds = {'cwSkimmer': DecoderKind.cw, 'rttySkimmer': DecoderKind.rtty};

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
    if (method == 'modemKindFor') return _kindFor(params);
    final socketId = params['socketId'];
    final handle = _handles[socketId];
    if (handle == null || handle.extensionKey != extensionKey) throw ExtensionHostException('$method: modem $socketId is not open');
    if (method == 'modemClose') return _close(socketId as int);
    if (method == 'modemSetMinSnr') return _setMinSnr(handle, params['minSnr']);
    if (method == 'modemSetSpeed') return _setSpeed(handle, params['speed']);
    if (method == 'modemSetHints') return _setHints(handle, params['words']);
    if (handle.skimmer case final skimmer?) {
      if (method != 'modemSetRange') throw ExtensionHostException('$method: a ${skimmer.kind.id}Skimmer reads every station in its range');
      return _setRange(skimmer, params);
    }
    final watch = handle.watch!;
    return switch (method) {
      'modemTrack' => _track(watch, params['audioHz']),
      'modemTransmit' => await _transmit(handle, watch, params),
      'modemStop' => watch.stopSending(handle),
      'modemSetRange' => throw ExtensionHostException('modemSetRange: only a skimmer reads a range'),
      _ => _search(watch),
    };
  }

  void _open(String extensionKey, Map<String, dynamic> params) {
    final socketId = params['socketId'];
    if (socketId is! int || _handles.containsKey(socketId)) throw ExtensionHostException('modemOpen: modem $socketId is not reserved, or already in use');
    final kindId = params['kind'];
    final kind = DecoderKind.values.where((kind) => kind.id == kindId).firstOrNull;
    final skims = skimmerKinds[kindId];
    if (kind == null && skims == null) {
      throw ExtensionHostException(
        'modemOpen: unknown kind ${kindId ?? ''}; one of ${[...DecoderKind.values.map((k) => k.id), ...skimmerKinds.keys].join(', ')}',
      );
    }
    final range = skims != null ? _rangeOf('modemOpen', params) : null;
    final streams = params['maxStreams'];
    if (streams != null && (streams is! int || streams < 1 || streams > kSkimmerStreamsMax)) {
      throw ExtensionHostException('modemOpen: maxStreams must be a whole number, 1-$kSkimmerStreamsMax');
    }
    final modems = service;
    if (modems == null || !available()) throw ExtensionHostException('modemOpen: modems are not available in this build');
    final radio = params['radio'] ?? 'A';
    if (radio is! String) throw ExtensionHostException('modemOpen: radio must be a radio id, A, B or an address');
    final node = radioNode?.call(radio);
    if (node == null) throw ExtensionHostException('modemOpen: no radio $radio');
    final bundle = bundleOf(extensionKey);
    final held = _handles.values.where((handle) => bundleOf(handle.extensionKey) == bundle).length;
    if (held >= maxModemHandlesPerBundle) throw ExtensionHostException('modemOpen blocked: $bundle already has $held modems open');
    if (skims != null) {
      final skimmer = modems.skim(node, kind: skims, fromHz: range!.from, toHz: range.to, streams: (streams as int?) ?? kSkimmerStreams);
      final handle = _Handle(extensionKey, skimmer: skimmer);
      _handles[socketId] = handle;
      _hear(socketId, handle, skimmer.heard, (heard) => skimmerEventOf(skimmer, heard));
      _send(socketId, skimmerEventOf(skimmer, HeardState()));
      return;
    }
    final watch = modems.watch(node, kind!);
    final handle = _Handle(extensionKey, watch: watch);
    _handles[socketId] = handle;
    _hear(socketId, handle, watch.heard, (heard) => eventOf(watch, heard));
    _send(socketId, eventOf(watch, HeardState()));
    // A modem already read by the pane or another extension: its streams as
    // they are, so text arriving for one names a stream the reader knows.
    for (final view in watch.streams) {
      _send(socketId, eventOf(watch, HeardStream(view, state: view.state, tracked: view.id == watch.trackedStream)));
    }
  }

  /// Read now, while the views are as the event found them; sent after the
  /// watch has finished telling everyone. A handler run synchronously, as
  /// the in-process runtime runs one, that closed or steered its modem from
  /// inside the watch's event would otherwise close or add to the stream
  /// that is firing it.
  void _hear(int socketId, _Handle handle, Stream<ModemHeard> heard, Map<String, Object?> Function(ModemHeard heard) eventOf) {
    handle.subscription = heard.listen((heard) {
      final event = eventOf(heard);
      scheduleMicrotask(() {
        if (identical(_handles[socketId], handle)) _send(socketId, event);
      });
    });
  }

  /// The kind `radio`'s mode and dial call for ([decoderKindFor]), or null
  /// while it has not said both: the station clears them on every
  /// reconnect, and drivers report the mode before the dial, so a kind read
  /// from half of them would swap a reader's FT8 for RTTY on the way.
  String? _kindFor(Map<String, dynamic> params) {
    final radio = params['radio'] ?? 'A';
    if (radio is! String) throw ExtensionHostException('modemKindFor: radio must be a radio id, A, B or an address');
    final node = radioNode?.call(radio);
    final modems = service;
    if (node == null || modems == null) return null;
    final vfo = modems.cat.stateFor(node).vfo;
    final (mode, dialKHz) = (vfo.mode, vfo.freqKHz);
    if (mode == null || dialKHz == null) return null;
    return decoderKindFor(mode, dialKHz: dialKHz).id;
  }

  /// A skimmer's `fromKHz` and `toKHz`, in Hz: either may be left out, for
  /// the IQ's own edge.
  static ({double? from, double? to}) _rangeOf(String method, Map<String, dynamic> params) {
    double? hz(String key) {
      final kHz = params[key];
      if (kHz == null) return null;
      if (kHz is! num || !kHz.isFinite || kHz <= 0) throw ExtensionHostException('$method: $key must be a frequency in kHz');
      return kHz * 1000.0;
    }

    final from = hz('fromKHz'), to = hz('toKHz');
    if (from != null && to != null && from >= to) throw ExtensionHostException('$method: fromKHz must be below toKHz');
    return (from: from, to: to);
  }

  void _setRange(SkimmerWatch skimmer, Map<String, dynamic> params) {
    final range = _rangeOf('modemSetRange', params);
    skimmer.setRange(fromHz: range.from, toHz: range.to);
  }

  /// The least SNR the handle's kind reads at, for every reader of that
  /// kind on every radio; null for the decoder's own.
  void _setMinSnr(_Handle handle, Object? minSnr) {
    final (:low, :high) = kModemMinSnrRange;
    if (minSnr != null && (minSnr is! num || !minSnr.isFinite || minSnr < low || minSnr > high)) {
      throw ExtensionHostException('modemSetMinSnr: minSnr must be ${low.round()}-${high.round()} dB, or null for the decoder\'s own');
    }
    if (handle.skimmer case final skimmer?) return skimmer.setMinSnr((minSnr as num?)?.toDouble());
    final watch = handle.watch!;
    if (watch.kind.framed) throw ExtensionHostException('modemSetMinSnr: ${watch.kind.id} decodes what its slots hold');
    watch.setMinSnr((minSnr as num?)?.toDouble());
  }

  /// The CW speed the handle's modem or skimmer expects; null for the
  /// decoder's own.
  void _setSpeed(_Handle handle, Object? speed) {
    final kind = handle.skimmer?.kind ?? handle.watch!.kind;
    if (kind != DecoderKind.cw) throw ExtensionHostException('modemSetSpeed: ${kind.id} keys at no speed of its own');
    final parsed = speed == null ? null : _speedOf(speed);
    if (handle.skimmer case final skimmer?) return skimmer.setSpeed(parsed);
    handle.watch!.setSpeed(parsed);
  }

  static final _hintWord = RegExp(r'^[A-Z0-9/?]{1,20}$');

  /// The words the handle's CW modem or skimmer expects a station to send.
  void _setHints(_Handle handle, Object? words) {
    final kind = handle.skimmer?.kind ?? handle.watch!.kind;
    if (kind != DecoderKind.cw) throw ExtensionHostException('modemSetHints: ${kind.id} reads no words');
    if (words is! List || words.length > kModemHintsMax) throw ExtensionHostException('modemSetHints: words must be a list of at most $kModemHintsMax');
    final parsed = [
      for (final word in words)
        if (word is String && _hintWord.hasMatch(word.toUpperCase()))
          word.toUpperCase()
        else
          throw ExtensionHostException('modemSetHints: "$word" is no word: 1-20 letters, digits, / or ?'),
    ];
    if (handle.skimmer case final skimmer?) return skimmer.setHints(parsed);
    handle.watch!.setHints(parsed);
  }

  static ModemSpeed _speedOf(Object? raw) {
    final (:low, :high) = kModemSpeedRange;
    double? wpm(Object? value, String name, {bool required = false}) {
      if (value == null && !required) return null;
      if (value is! num || !value.isFinite || value < low || value > high) {
        throw ExtensionHostException('modemSetSpeed: $name must be ${low.round()}-${high.round()} wpm');
      }
      return value.toDouble();
    }

    if (raw is! Map) throw ExtensionHostException('modemSetSpeed: speed must be { wpm, lowWpm?, highWpm? }, or null for the decoder\'s own');
    final speed = (wpm: wpm(raw['wpm'], 'wpm', required: true)!, lowWpm: wpm(raw['lowWpm'], 'lowWpm'), highWpm: wpm(raw['highWpm'], 'highWpm'));
    if ((speed.lowWpm ?? speed.wpm) > speed.wpm || (speed.highWpm ?? speed.wpm) < speed.wpm) {
      throw ExtensionHostException('modemSetSpeed: lowWpm and highWpm must lie either side of wpm');
    }
    return speed;
  }

  static Map<String, Object?>? _speedEvent(ModemSpeed? speed) => speed == null ? null : {'wpm': speed.wpm, 'lowWpm': ?speed.lowWpm, 'highWpm': ?speed.highWpm};

  void _close(int socketId) {
    _handles.remove(socketId)?.release();
    _send(socketId, {'type': 'close'});
  }

  int? _track(ModemWatch watch, Object? audioHz) {
    if (watch.kind.framed) throw ExtensionHostException('modemTrack: ${watch.kind.id} reads its whole passband');
    final (:low, :high) = pitchRangeOf(watch.kind);
    if (audioHz is! num || !audioHz.isFinite || audioHz < low || audioHz > high) {
      throw ExtensionHostException('modemTrack: audioHz must be ${low.round()}-${high.round()} in ${watch.kind.id}');
    }
    watch.listenAt(audioHz.toDouble());
    return watch.trackedStream;
  }

  void _search(ModemWatch watch) {
    if (watch.kind.framed) throw ExtensionHostException('modemSearch: ${watch.kind.id} reads its whole passband');
    watch.search();
  }

  /// One message, in the next slot or the next of `slot` (`first`,
  /// `second`), its lowest tone at `audioHz` or the radio's own: answered
  /// once it went out or did not, with why.
  Future<Map<String, Object?>> _transmit(_Handle handle, ModemWatch watch, Map<String, dynamic> params) async {
    final transmitter = watch.transmitter;
    if (transmitter == null) throw ExtensionHostException('modemTransmit: ${watch.kind.id} does not transmit; ft8 and ft4 do');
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
      if (!watch.kind.framed) ...{'searching': watch.searching, 'audioHz': watch.pitchHz, 'minSnr': ?watch.minSnr},
      'speed': ?_speedEvent(watch.speed),
    },
    HeardStream(:final view, :final state, :final tracked) => _streamOf(view, state, tracked: tracked, tone: true),
    HeardText(:final view, :final text, :final own) => _textOf(view, text, tone: true, own: own),
    HeardDecode(:final view) => _decodeOf(view),
    HeardSlot(:final slotMillis, :final decodes) => {
      'type': 'slot',
      'time': slotMillis % Duration.millisecondsPerDay,
      'timeMillis': slotMillis + nowMillis() - realNowMillis(),
      'slot': (slotMillis ~/ watch.kind.slot.inMilliseconds).isEven ? 'first' : 'second',
      'decodes': decodes,
    },
    HeardStop() => {'type': 'stop'},
  };

  /// [heard] from a skimmer as the extension reads it: its streams are on
  /// the air, with no tone.
  @visibleForTesting
  static Map<String, Object?> skimmerEventOf(SkimmerWatch skimmer, ModemHeard heard) => switch (heard) {
    HeardState() => {
      'type': 'state',
      'kind': '${skimmer.kind.id}Skimmer',
      'problem': skimmer.problem?.name,
      if (skimmer.fromHz case final hz?) 'fromKHz': hz / 1000,
      if (skimmer.toHz case final hz?) 'toKHz': hz / 1000,
      'minSnr': ?skimmer.minSnr,
      'speed': ?_speedEvent(skimmer.speed),
      if (skimmer.impulses) 'impulses': true,
    },
    HeardStream(:final view, :final state) => _streamOf(view, state, tracked: false, tone: false),
    HeardText(:final view, :final text) => _textOf(view, text, tone: false),
    HeardDecode() || HeardSlot() || HeardStop() => throw StateError('a skimmer decodes no slots and sends nothing'),
  };

  static Map<String, Object?> _streamOf(ModemStreamView view, ModemStreamState state, {required bool tracked, required bool tone}) => {
    'type': 'stream',
    'id': view.id,
    'state': state.name,
    'tracked': tracked,
    if (tone) 'audioHz': view.audioHz,
    'widthHz': view.widthHz,
    'rfHz': ?view.rfHz,
    'snr': ?view.snrDb,
    'wpm': ?view.wpm,
  };

  static Map<String, Object?> _textOf(ModemStreamView view, ModemTextEvent text, {required bool tone, bool own = false}) => {
    'type': 'text',
    'streamId': view.id,
    'text': text.text,
    'final': text.isFinal,
    'timeMillis': nowMillis(),
    if (tone) 'audioHz': view.audioHz,
    'rfHz': ?view.rfHz,
    'snr': ?(text.snrDb ?? view.snrDb),
    'confidence': ?text.confidence,
    'wpm': ?(text.wpm ?? view.wpm),
    'voice': ?text.voice,
    if (own) 'own': true,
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

/// One of [watch] or [skimmer].
class _Handle {
  _Handle(this.extensionKey, {this.watch, this.skimmer});

  /// Kernel-stamped: the only extension whose calls reach this.
  final String extensionKey;
  final ModemWatch? watch;
  final SkimmerWatch? skimmer;
  StreamSubscription<ModemHeard>? subscription;

  void release() {
    unawaited(subscription?.cancel());
    // A closed handle keys nothing: the message it asked for would go out
    // later from a modem the pane or another extension still holds.
    watch?.stopSending(this);
    watch?.release();
    skimmer?.release();
  }
}
