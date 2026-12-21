// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a modem says (docs/design/modems.md § Events), as the native host
// writes it: one JSON object per line. Plain Dart, so the web build and the
// app's tests read the same types the desktop's modems produce.

import 'dart:convert';

enum ModemStreamState { acquiring, locked, lost }

/// Something a [Modem] found or heard.
sealed class ModemEvent {
  const ModemEvent();
}

/// A stream's state and its figures: where it is, how wide, and — while it
/// is locked — how strong and how fast.
class ModemStreamEvent extends ModemEvent {
  const ModemStreamEvent({required this.id, required this.state, required this.audioHz, required this.widthHz, this.snrDb, this.wpm});

  final int id;
  final ModemStreamState state;
  final double audioHz;
  final double widthHz;

  /// Signal over noise within the stream's own width, in dB.
  final double? snrDb;
  final double? wpm;
}

/// Text heard on stream [streamId]. A final segment stands; one that is not
/// is replaced by the next segment on the same stream.
class ModemTextEvent extends ModemEvent {
  const ModemTextEvent({
    required this.streamId,
    required this.text,
    required this.isFinal,
    required this.frame,
    this.monoMicros,
    this.snrDb,
    this.confidence,
    this.wpm,
    this.voice,
  });

  final int streamId;
  final String text;
  final bool isFinal;

  /// Where the text began: a frame at the engine's rate, counted from the
  /// modem's first.
  final int frame;

  /// When that frame reached the engine, on [AudioEngine.nowMicros]'s clock;
  /// null for a modem fed by hand.
  final double? monoMicros;
  final double? snrDb;

  /// How sure the decoder is of the text, 0 to 1.
  final double? confidence;
  final double? wpm;

  /// Which of the stations taking turns on the stream sent it: an id the
  /// stream gives each it tells apart, null where the kind does not.
  final int? voice;
}

/// A message a framed mode (FT8, FT4) decoded whole, once its slot was read:
/// WSJT-X's decode, field for field.
class ModemDecodeEvent extends ModemEvent {
  const ModemDecodeEvent({required this.mode, required this.slotMillis, required this.deltaTime, required this.audioHz, required this.message, this.snrDb});

  /// "FT8" or "FT4".
  final String mode;

  /// The start of the slot it was heard in, in UTC milliseconds since 1970;
  /// counted from the first sample for a modem fed by hand.
  final int slotMillis;

  /// Seconds from the slot's start plus half a second, where a transmission
  /// starts on time.
  final double deltaTime;

  /// Its lowest tone.
  final double audioHz;
  final String message;

  /// Signal over the noise in 2500 Hz, in dB.
  final double? snrDb;
}

/// A framed mode's slot read whole, after its [decodes] decodes and whether
/// it held any: what a sequence waits on to answer the slot.
class ModemSlotEvent extends ModemEvent {
  const ModemSlotEvent({required this.mode, required this.slotMillis, required this.decodes});

  /// "FT8" or "FT4".
  final String mode;

  /// As [ModemDecodeEvent.slotMillis].
  final int slotMillis;
  final int decodes;
}

/// The modem stopped by itself: its source closed ("source").
class ModemStoppedEvent extends ModemEvent {
  const ModemStoppedEvent(this.reason);

  final String reason;
}

/// The range an IQ modem reads, in Hz on the air, each time it is set or
/// the IQ moves: both null when none of it lies in the IQ, and the modem
/// reads nothing until one does.
class ModemRangeEvent extends ModemEvent {
  const ModemRangeEvent(this.fromHz, this.toHz);

  final double? fromHz;
  final double? toHz;
}

/// An IQ modem's search finds impulses in every frame it looks at, [on]:
/// a power line's or an engine's, coming faster than it can look past
/// them, so it reads through their splatter and may miss stations. Off once
/// they have passed for a while.
class ModemImpulsesEvent extends ModemEvent {
  const ModemImpulsesEvent({required this.on});

  final bool on;
}

/// Events the modem had no room to keep, so a reader knows text is missing.
class ModemLostEvent extends ModemEvent {
  const ModemLostEvent(this.count);

  final int count;
}

/// The events in [lines], one JSON object per line, in order; a line that
/// is none of them is skipped.
List<ModemEvent> parseModemEvents(String lines) {
  final events = <ModemEvent>[];
  for (final line in const LineSplitter().convert(lines)) {
    if (line.isEmpty) continue;
    final Object? decoded;
    try {
      decoded = jsonDecode(line);
    } on FormatException {
      continue;
    }
    if (decoded is! Map<String, Object?>) continue;
    final event = _event(decoded);
    if (event != null) events.add(event);
  }
  return events;
}

double? _number(Object? value) => value is num ? value.toDouble() : null;

ModemEvent? _event(Map<String, Object?> json) {
  switch (json['t']) {
    case 'stream':
      final id = json['id'];
      if (id is! int) return null;
      return ModemStreamEvent(
        id: id,
        state: ModemStreamState.values.asNameMap()[json['state']] ?? ModemStreamState.acquiring,
        audioHz: _number(json['hz']) ?? 0,
        widthHz: _number(json['width']) ?? 0,
        snrDb: _number(json['snr']),
        wpm: _number(json['wpm']),
      );
    case 'text':
      final stream = json['stream'];
      final text = json['text'];
      if (stream is! int || text is! String) return null;
      return ModemTextEvent(
        streamId: stream,
        text: text,
        isFinal: json['final'] != false,
        frame: (json['frame'] as num?)?.toInt() ?? 0,
        monoMicros: _number(json['us']),
        snrDb: _number(json['snr']),
        confidence: _number(json['conf']),
        wpm: _number(json['wpm']),
        voice: (json['voice'] as num?)?.toInt(),
      );
    case 'decode':
      final text = json['text'];
      final slot = json['slot'];
      if (text is! String || slot is! num) return null;
      return ModemDecodeEvent(
        mode: json['mode'] as String? ?? '',
        slotMillis: slot.toInt(),
        deltaTime: _number(json['dt']) ?? 0,
        audioHz: _number(json['hz']) ?? 0,
        message: text,
        snrDb: _number(json['snr']),
      );
    case 'slot':
      final slot = json['slot'];
      if (slot is! num) return null;
      return ModemSlotEvent(mode: json['mode'] as String? ?? '', slotMillis: slot.toInt(), decodes: (json['decodes'] as num?)?.toInt() ?? 0);
    case 'stopped':
      return ModemStoppedEvent(json['why'] as String? ?? 'source');
    case 'range':
      return ModemRangeEvent(_number(json['from']), _number(json['to']));
    case 'impulses':
      return ModemImpulsesEvent(on: json['on'] == true);
    case 'lost':
      return ModemLostEvent((json['events'] as num?)?.toInt() ?? 0);
  }
  return null;
}
