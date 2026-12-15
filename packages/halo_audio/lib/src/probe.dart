// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The engine's onset probe as Dart reads it (halo_audio_engine.h), shared
// by the native binding and the web's stub.

/// Where an endpoint's probe is: in the order of `HALO_AUDIO_PROBE_*`.
enum AudioProbePhase { off, learning, watching, fired }

/// What an endpoint is: in the order of `HALO_AUDIO_KIND_*`, from 1.
enum AudioEndpointKind { input, output, pushed, pulled, received, sent, tap }

/// What an endpoint's onset probe has seen since it was armed.
class AudioProbe {
  const AudioProbe({
    required this.phase,
    required this.kind,
    this.onsetMicros,
    this.frame,
    this.levelDb,
    this.floorDb,
    this.peakDb,
    this.lastMicros,
    this.lastFrame,
  });

  /// The values `halo_audio_engine_probe_read` writes.
  factory AudioProbe.fromNative(List<double> values) {
    final phase = AudioProbePhase.values[values[0].toInt()];
    final fired = phase == AudioProbePhase.fired;
    return AudioProbe(
      phase: phase,
      kind: AudioEndpointKind.values[values[1].toInt() - 1],
      onsetMicros: fired ? values[2] : null,
      frame: fired ? values[3].toInt() : null,
      levelDb: fired ? values[4] : null,
      floorDb: phase.index >= AudioProbePhase.watching.index ? values[5] : null,
      peakDb: phase.index >= AudioProbePhase.watching.index ? values[6] : null,
      lastMicros: fired ? values[7] : null,
      lastFrame: fired ? values[8].toInt() : null,
    );
  }

  final AudioProbePhase phase;
  final AudioEndpointKind kind;

  /// When the block that stood out passed the endpoint, on
  /// `AudioEngine.nowMicros`'s clock: captured, for a capture device;
  /// handed to it to play, for a playback device; handled, for any other —
  /// a packet's as it arrived or was sent.
  final double? onsetMicros;

  /// That block's first frame, counted from the first the probe learnt from.
  final int? frame;

  /// That block's level and the floor learnt before it, dBFS.
  final double? levelDb;
  final double? floorDb;

  /// The loudest block since the floor was learnt, dBFS: how near a probe
  /// that never fired came to it.
  final double? peakDb;

  /// Where the last block that stood out as [onsetMicros]'s did ended, on
  /// the same clock, and the frame after it: where the sound ended, once
  /// nothing has stood out for a while since. Up to 5 ms late, as the onset
  /// can be.
  final double? lastMicros;
  final int? lastFrame;

  bool get fired => phase == AudioProbePhase.fired;

  @override
  String toString() =>
      '${kind.name} ${phase.name}'
      '${onsetMicros == null ? '' : ' at ${onsetMicros!.toStringAsFixed(0)} us'}'
      '${frame == null ? '' : ', frame $frame'}'
      '${levelDb == null ? '' : ', ${levelDb!.toStringAsFixed(1)} dBFS'}'
      '${floorDb == null ? '' : ' over ${floorDb!.toStringAsFixed(1)} dBFS'}'
      '${peakDb == null ? '' : ', loudest ${peakDb!.toStringAsFixed(1)} dBFS'}'
      '${lastMicros == null ? '' : ', last at ${lastMicros!.toStringAsFixed(0)} us'}';
}
