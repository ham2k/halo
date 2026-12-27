// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:async';
import 'dart:io' show FileSystemException;
import 'dart:typed_data';

import 'package:halo_audio/halo_audio.dart';
import 'package:ham2k_logger/services/cat/computer_voice_keyer.dart';

class FakePlayback implements AudioPlayback {
  FakePlayback(this.path, {this.output});

  final String path;
  final FakeOutput? output;
  final _done = Completer<void>();
  bool stopped = false;

  @override
  bool failed = false;

  /// The file ran out.
  void end() {
    if (!_done.isCompleted) _done.complete();
  }

  /// The file broke off partway, where it could not be read further.
  void breakOff() {
    failed = true;
    end();
  }

  @override
  Future<void> get done => _done.future;

  @override
  bool get isPlaying => !_done.isCompleted;

  @override
  void stop() {
    stopped = true;
    end();
  }
}

class FakeOutput implements AudioOutput {
  FakeOutput(this.deviceId);

  final String deviceId;
  final plays = <FakePlayback>[];
  final _gone = Completer<void>();
  bool closed = false;

  /// The device refuses to play: a file it cannot decode, or a device that
  /// fails when the audio starts.
  bool failingPlay = false;

  /// The device was unplugged under the open output.
  void unplug() {
    if (!_gone.isCompleted) _gone.complete();
  }

  @override
  Future<void> get gone => _gone.future;

  @override
  bool get isAlive => !closed && !_gone.isCompleted;

  @override
  AudioPlayback play(String path) {
    if (closed) throw StateError('closed');
    if (failingPlay) throw HaloAudioException('play: device failed');
    for (final p in plays) {
      p.end();
    }
    final playback = FakePlayback(path, output: this);
    plays.add(playback);
    return playback;
  }

  @override
  void close() {
    closed = true;
    for (final p in plays) {
      p.end();
    }
  }
}

class FakeRecording implements AudioRecording {
  FakeRecording(this.path, this.deviceId);

  final String path;
  final String? deviceId;
  bool stopped = false;

  /// What the next level read answers — a quiet voice, unless a test says
  /// the input heard nothing.
  double peak = 0.2;

  /// The file was cut short — the device unplugged, or the disk full — and
  /// stopping says so.
  bool cutShort = false;

  @override
  bool get isRecording => !stopped;

  @override
  double takePeak() => peak;

  @override
  void stop() {
    if (stopped) return;
    stopped = true;
    if (cutShort) throw HaloAudioException('record: device stopped');
  }
}

/// The sound system for the computer's voice keyer: devices as listed,
/// recordings as a map of lengths, and every output, play and recording kept
/// for the test to end, unplug or inspect.
class FakeVoiceAudio implements VoiceAudio {
  var outputDevices = <AudioDevice>[];
  var inputDevices = <AudioDevice>[];
  final lengths = <String, Duration>{};

  /// Files that are there and do not decode: no length, and still a file.
  final unreadable = <String>{};

  /// Whether putting a recording in its message's place fails, as a file
  /// held open does on Windows.
  bool failingReplace = false;
  final opened = <FakeOutput>[];
  final listens = <FakePlayback>[];
  final recordings = <FakeRecording>[];
  final replaced = <(String, String)>[];
  final copied = <(String, String)>[];
  final revealed = <String>[];

  /// What keeps a folder from opening.
  Exception? failingReveal;
  final normalized = <String>[];
  bool failingNormalize = false;

  /// The normalized copy is written and will not take the recording's place.
  bool failingNormalizeRename = false;

  /// Deleting fails, as a file held open does on Windows.
  bool failingDelete = false;
  final deleted = <String>[];

  /// Device ids whose open fails, as a device that is listed but busy does.
  final failingOpens = <String>{};

  /// How many times the devices were listed.
  int listings = 0;

  /// Every play into any output, in order.
  List<FakePlayback> get plays => [for (final o in opened) ...o.plays];

  @override
  bool get isSupported => true;

  @override
  List<AudioDevice> outputs() {
    listings++;
    return outputDevices;
  }

  @override
  List<AudioDevice> inputs() => inputDevices;

  @override
  Duration? lengthOf(String path) => lengths[path];

  @override
  bool exists(String path) => lengths.containsKey(path) || unreadable.contains(path);

  /// When each file was written, where the order matters: the app's own
  /// writes stamp one a tick after the last; a file set by hand has none.
  final modified = <String, DateTime>{};
  var _writes = 0;

  @override
  DateTime? modifiedAt(String path) => exists(path) ? modified[path] : null;

  @override
  AudioOutput openOutput({required String deviceId}) {
    if (failingOpens.contains(deviceId) || !outputDevices.any((d) => d.id == deviceId)) {
      throw HaloAudioException('open device: no such device');
    }
    final output = FakeOutput(deviceId);
    opened.add(output);
    return output;
  }

  @override
  AudioPlayback listen(String path) {
    final playback = FakePlayback(path);
    listens.add(playback);
    return playback;
  }

  @override
  AudioRecording record(String path, {String? deviceId}) {
    final recording = FakeRecording(path, deviceId);
    recordings.add(recording);
    return recording;
  }

  @override
  void replace(String from, String to) {
    if (failingReplace) throw FileSystemException('Cannot rename file', from);
    replaced.add((from, to));
    lengths[to] = lengths.remove(from)!;
    if (samples.remove(from) case final decoded?) samples[to] = decoded;
  }

  @override
  void copy(String from, String to) {
    copied.add((from, to));
    if (unreadable.contains(from)) {
      unreadable.add(to);
    } else {
      lengths[to] = lengths[from]!;
    }
  }

  /// Every sound file the app made, by path.
  final written = <String, Uint8List>{};

  /// A path ending this way fails to write, as a full disk does partway
  /// through a set's recordings.
  String? failingWriteOf;

  @override
  void write(String path, Uint8List bytes) {
    if (failingWriteOf != null && path.endsWith(failingWriteOf!)) throw FileSystemException('Cannot write file', path);
    written[path] = bytes;
    lengths[path] = Duration(microseconds: (bytes.length - 44) ~/ 2 * 1000000 ~/ 48000);
    modified[path] = DateTime.utc(2026).add(Duration(seconds: _writes++));
  }

  /// What [write] put there; a file only set up by length reads as a
  /// header's worth of zeros, which is all a copy of it needs to carry.
  @override
  Future<Uint8List?> read(String path) async => written[path] ?? (exists(path) ? Uint8List(44) : null);

  @override
  void delete(String path) {
    if (failingDelete) throw FileSystemException('Cannot delete file', path);
    deleted.add(path);
    lengths.remove(path);
    unreadable.remove(path);
    modified.remove(path);
  }

  @override
  Future<void> reveal(String path) async {
    if (failingReveal case final failure?) throw failure;
    revealed.add(path);
  }

  /// What a file decodes to, where it matters what it says; silence of its
  /// length otherwise.
  final samples = <String, Float32List>{};

  /// Files that are there and will not decode, as a damaged one does.
  final failingDecodes = <String>{};

  /// Every file decoded, in order.
  final decodes = <String>[];

  @override
  Float32List decode(String path, {required int rate, required int channels}) {
    decodes.add(path);
    if (failingDecodes.contains(path)) throw HaloAudioException('decode: not a sound file');
    if (samples[path] case final decoded?) return decoded;
    final length = lengths[path];
    if (length == null) throw HaloAudioException('open file: no such file');
    return Float32List(length.inMicroseconds * rate ~/ 1000000 * channels);
  }

  @override
  void normalize(String path) {
    if (failingNormalize) throw HaloAudioException('normalize: no');
    if (failingNormalizeRename) throw FileSystemException('Cannot rename file', '$path.normalized');
    normalized.add(path);
  }

  @override
  void deleteDirectory(String path) {
    if (failingDelete) throw FileSystemException('Cannot delete directory', path);
    deleted.add(path);
    written.removeWhere((file, _) => file.startsWith('$path/'));
    lengths.removeWhere((file, _) => file.startsWith('$path/'));
    modified.removeWhere((file, _) => file.startsWith('$path/'));
  }
}
