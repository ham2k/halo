// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The web's Modem: the same surface as modem_ffi.dart, which the analyzer
// reads this one in place of, with nothing behind it.

part of 'audio_stub.dart';

class Modem {
  factory Modem.offline(String kind) => throw UnsupportedError('halo_audio: no audio on this platform');

  factory Modem.offlineIq(String kind) => throw UnsupportedError('halo_audio: no audio on this platform');

  static Float32List synthesize(String kind, String message, {required double audioHz, int rate = AudioEngine.rate}) =>
      throw UnsupportedError('halo_audio: no audio on this platform');

  String get kind => throw UnsupportedError('halo_audio: no audio on this platform');

  Stream<ModemEvent> get events => throw UnsupportedError('halo_audio: no audio on this platform');

  bool get isClosed => true;

  void set(String key, double value) => throw UnsupportedError('halo_audio: no audio on this platform');

  bool hint(Iterable<String> words) => throw UnsupportedError('halo_audio: no audio on this platform');

  int track(double audioHz, {double widthHz = 0}) => throw UnsupportedError('halo_audio: no audio on this platform');

  void untrack(int stream) => throw UnsupportedError('halo_audio: no audio on this platform');

  List<ModemEvent> feed(Float32List samples, {int channels = 1}) => throw UnsupportedError('halo_audio: no audio on this platform');

  void writeIq(Float32List samples, {required int rate, required double centerHz}) => throw UnsupportedError('halo_audio: no audio on this platform');

  List<ModemEvent> feedIq(Float32List samples, {required int rate, required double centerHz}) =>
      throw UnsupportedError('halo_audio: no audio on this platform');

  void close() {}
}
