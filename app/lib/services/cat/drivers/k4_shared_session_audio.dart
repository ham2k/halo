// Copyright ©️ 2026 Robert Jackson <me@rwjblue.com>
// SPDX-License-Identifier: MPL-2.0

part of 'k4_shared_session.dart';

/// EM stays raw this long after a microphone over, so the next over in an
/// exchange keys at once rather than one EM check later.
const _talkEncodingHold = Duration(seconds: 10);

/// Past the last microphone packet's playing on the K4.
const _overDrains = Duration(milliseconds: 500);

extension _K4SharedLiveAudio on K4SharedSession {
  void _startLiveAudio(_K4ReceiverSession facade) {
    if (facade.sink case final TalkAudioSink sink) {
      final talk = sink.talkAudio;
      final send = _sendAudio;
      facade._wantsTalk = talk != null && send != null;
      if (talk != null && send != null) {
        facade._talk = K4RemoteTalk(
          link: talk,
          send: send,
          diagnose: reportDiagnostic,
          problem: (why) {
            facade._talkProblem = why;
            facade._reportAudioProblem();
          },
          onAirRefused: () => _releaseFailedTalk(facade),
          backlog: _audioBacklog,
        );
      }
    }

    final stream = _audio;
    if (stream == null || facade.sink is! ReceiveAudioSink) return;
    final link = (facade.sink as ReceiveAudioSink).receiveAudio;
    if (link == null) return;
    if (_audioRefused) {
      facade._receiveProblem = t.settings.station.audioProblemStream;
      facade._reportAudioProblem();
      return;
    }
    try {
      final receive = _K4ReceiveAudio(link.engine.addPushed(channels: 2), facade.receiver, link);
      facade._receiveAudio = receive;
      String? unheard;
      final route = link.hear(
        receive.source,
        why: (why) {
          unheard = why;
          reportDiagnostic(why);
        },
      );
      if (route == null || !facade._usable) {
        _stopHearing(facade, problem: route == null ? unheard ?? t.settings.station.audioProblemOutputOpen : null);
        return;
      }
    } on HaloAudioException catch (e) {
      reportDiagnostic('the engine would not open K4 receive audio: ${e.message}');
      _stopHearing(facade, problem: t.settings.station.audioProblemEngine);
      return;
    } on StateError {
      reportDiagnostic('the audio engine closed before K4 receive audio opened');
      _stopHearing(facade, problem: t.settings.station.audioProblemEngine);
      return;
    }
    _audioSubscription ??= stream.listen(_hearAudio, onDone: _receiveStreamEnded);
    _configureRawAudio();
    // The sub heard as a receiver of its own takes over from Main's split side, and Main heard
    // may now hear its own.
    for (final other in _facades.toList()) {
      _hearSplitSide(other);
    }
  }

  /// A split hears VFO B on the sub receiver: turned on as the split [began], if it is off, and
  /// off again as the split ends, if this turned it on. Only as it begins: a sub the operator turns
  /// off during the split stays off. Main's split side follows ([_hearSplitSide]).
  void _splitWantsSub({required bool began}) {
    if (_closing || _disposed) return;
    if (began && _subOn == false) {
      _subOnForSplit = true;
      _send('SB1;');
    } else if (_split == false && _subOnForSplit) {
      _subOnForSplit = false;
      _send('SB0;');
    }
    _hearSplitSides();
  }

  void _hearSplitSides() {
    for (final facade in _facades.toList()) {
      _hearSplitSide(facade);
    }
  }

  /// [facade]'s split side, while it is Main, heard in HaLo and split, and the sub receiver is
  /// not heard as a receiver of its own already.
  void _hearSplitSide(_K4ReceiverSession facade) {
    final link = switch (facade.sink) {
      final SplitAudioSink sink
          when facade.receiver == K4Receiver.main &&
              facade._receiveAudio != null &&
              _split == true &&
              !_facades.any((other) => other.receiver == K4Receiver.sub && other._receiveAudio != null) =>
        sink.splitAudio,
      _ => null,
    };
    if (link == null) return _stopSplitSide(facade);
    if (facade._splitAudio != null) return;
    try {
      final side = _K4ReceiveAudio(link.engine.addPushed(channels: 2), K4Receiver.sub, link);
      if (link.hear(side.source, why: reportDiagnostic) == null) {
        side.source.close();
        return;
      }
      facade._splitAudio = side;
    } on HaloAudioException catch (e) {
      reportDiagnostic('the engine would not open the K4 split side: ${e.message}');
    } on StateError {
      reportDiagnostic('the audio engine closed before the K4 split side opened');
    }
  }

  void _stopSplitSide(_K4ReceiverSession facade) {
    facade._splitAudio?.source.close();
    facade._splitAudio = null;
  }

  void _hearAudio(K4RemoteAudioPacket packet) {
    if (!_rawAudioReady) return;
    for (final facade in _facades.toList()) {
      if (facade._splitAudio case final side?) {
        if (!side.link.selectedForListening || _subOn != true) {
          side.reset();
        } else {
          try {
            side.push(packet);
          } on StateError {
            _stopSplitSide(facade);
          }
        }
      }
      final receive = facade._receiveAudio;
      if (receive == null) continue;
      if (!receive.link.selectedForListening || (facade.receiver == K4Receiver.sub && _subOn != true)) {
        receive.reset();
        continue;
      }
      try {
        receive.push(packet);
      } on StateError {
        reportDiagnostic('the audio engine closed while K4 receive audio played');
        _stopHearing(facade, problem: t.settings.station.audioProblemEngine);
      }
    }
  }

  /// The connection closed; its own state tells the operator so.
  void _receiveStreamEnded() {
    _audioSubscription = null;
    _audioStreamEnded = true;
    for (final facade in _facades.toList()) {
      if (facade._receiveAudio != null) _stopHearing(facade);
    }
  }

  void _stopHearing(_K4ReceiverSession facade, {String? problem}) {
    _stopSplitSide(facade);
    facade._receiveAudio?.source.close();
    facade._receiveAudio = null;
    facade._receiveProblem = problem;
    facade._reportAudioProblem();
    if (!_facades.any((other) => other._receiveAudio != null)) {
      final subscription = _audioSubscription;
      _audioSubscription = null;
      if (subscription != null) unawaited(subscription.cancel());
      _restoreAudioEncoding();
    }
    // The sub no longer heard on its own: Main's split side may hear it again.
    for (final other in _facades.toList()) {
      if (other != facade) _hearSplitSide(other);
    }
  }

  void _configureRawAudio() {
    if (_rawAudioReady || _checkingRawAudio) return;
    final epoch = ++_audioEncodingEpoch;
    final commands = _encoding.beforeKey();
    final verify = _encoding.verify(
      result: (accepted) {
        if (_closing || _disposed || epoch != _audioEncodingEpoch) return;
        _checkingRawAudio = false;
        if (accepted == true) {
          _rawAudioReady = true;
          _keyTalk();
        } else if (accepted == null && !_encodingRetried) {
          // One answer lost on a slow link is not the radio refusing.
          _encodingRetried = true;
          reportDiagnostic('the K4 did not answer the EM check: asking again');
          _configureRawAudio();
        } else {
          if (accepted == null) reportDiagnostic('the K4 did not answer the EM check twice: live audio stops until it reconnects');
          _liveEncodingFailed(unanswered: accepted == null);
        }
      },
    );
    if (verify.isEmpty) {
      _rawAudioReady = true;
      _keyTalk();
    } else {
      _checkingRawAudio = true;
      _send('$commands$verify');
    }
  }

  /// One EM setting is shared by Main, Sub, the microphone and recordings.
  void _restoreAudioEncoding() {
    if (_closing || _audioStreamEnded || _encodingHold != null || _audioSubscription != null || _talkOwner != null || _pttOwner != null) return;
    _resetRawAudio();
    _encoding.afterUnkey();
  }

  void _resetRawAudio() {
    _audioEncodingEpoch++;
    _rawAudioReady = _checkingRawAudio = _encodingRetried = false;
  }

  void _liveEncodingFailed({bool unanswered = false}) {
    _resetRawAudio();
    if (_talkOwner case final talking?) {
      talking._talkProblem = unanswered ? t.settings.station.audioProblemTalkNotReady : t.settings.station.audioProblemTalkStream;
      talking._reportAudioProblem();
      _releaseFailedTalk(talking);
    }
    for (final facade in _facades.toList()) {
      if (facade._receiveAudio != null) {
        _stopHearing(facade, problem: unanswered ? t.settings.station.audioProblemStreamUnanswered : t.settings.station.audioProblemStream);
      }
    }
  }

  bool _setTalkPtt(_K4ReceiverSession facade, bool on) {
    if (!on) {
      if (_talkOwner == facade) _stopTalk();
      return true;
    }
    if (_talkOwner == facade) return true;
    final talk = facade._talk;
    if (talk == null || _audioRefused) {
      facade._talkProblem = t.settings.station.audioProblemTalkStream;
      facade._reportAudioProblem();
      return false;
    }
    // Only one transmitter. The microphone cannot take over a key already
    // held by the radio, a client, CW, or either phone keyer.
    final holder = switch (this) {
      _ when _talkOwner != null => 'the other receiver’s microphone is on the air',
      _ when _pttOwner != null => 'HaLo holds a key',
      _ when _cwOwner != null => 'CW is going out',
      _ when _voiceOwner != null => 'a voice memory is playing',
      _ when _radio.k4Tuning => 'a tune is running',
      _ when _transmitting && !_ownOverEnding => 'the radio is already transmitting',
      _ => null,
    };
    if (holder != null) {
      reportDiagnostic('K4 microphone key refused: $holder');
      return false;
    }
    if (!talk.prepare() || !facade._usable) return false;
    _talkOwner = facade;
    if (_rawAudioReady) {
      _keyTalk();
    } else {
      _configureRawAudio();
    }
    return _talkOwner == facade;
  }

  void _keyTalk() {
    final facade = _talkOwner;
    if (facade == null || _talkKeyed) return;
    if (!facade._talk!.keyed()) return _releaseFailedTalk(facade);
    // Packets alone key the K4 with the streamed input, as QK4's streamed
    // route does (protocol quirks §4); the voice keyer's TX; plus packets is
    // QK4's other route. Neither is yet confirmed on a K4.
    _pttOwner = facade;
    _talkKeyed = true;
  }

  void _stopTalk() {
    final facade = _talkOwner;
    if (facade == null) return;
    _talkOwner = null;
    facade._talk?.unkey();
    if (_talkKeyed) {
      _talkKeyed = false;
      _ownOverEnding = true;
      // The K4 comes off the air when the stream stops. An RX here could
      // cut off audio the radio is still playing from the final frame.
      _pttOwner = null;
      _checkUnkeyed();
    }
    _encodingHold?.cancel();
    _encodingHold = Timer(_talkEncodingHold, () {
      _encodingHold = null;
      _restoreAudioEncoding();
    });
  }

  bool get _holdsTransmitter => _talkOwner != null || _pttOwner != null || _cwOwner != null || _voiceOwner != null || _radio.k4Tuning;

  /// A K4 that holds the key on streamed audio, as QK4's XMIT route does,
  /// stays on the air once the packets stop: read once they have played,
  /// and unkeyed when nothing in HaLo holds the transmitter.
  void _checkUnkeyed() {
    _unkeyCheck?.cancel();
    _unkeyCheckAsked = false;
    _unkeyCheck = Timer(_overDrains, () {
      _unkeyCheck = null;
      if (_closing || _disposed || _holdsTransmitter) return;
      _unkeyCheckAsked = true;
      _send('TQ;');
    });
  }

  void _heardUnkeyCheck(String params) {
    if (!_unkeyCheckAsked) return;
    _unkeyCheckAsked = false;
    if (params != '1' || _holdsTransmitter) return;
    reportDiagnostic('the K4 stayed on the air after the microphone stopped: sending RX');
    _radio.setPtt(false);
  }

  void _releaseFailedTalk(_K4ReceiverSession facade) {
    if (_talkOwner != facade) return;
    try {
      _stopTalk();
    } finally {
      if (facade.sink case final AudioProblemSink sink) sink.releaseKey();
    }
  }

  void _preemptTalk() {
    if (_talkOwner case final facade?) _releaseFailedTalk(facade);
  }

  void _detachLiveAudio(_K4ReceiverSession facade) {
    if (_talkOwner == facade) _stopTalk();
    facade._talk?.stop();
    facade._talk = null;
    facade._wantsTalk = false;
    facade._talkProblem = null;
    if (facade._receiveAudio != null || facade._receiveProblem != null) _stopHearing(facade);
  }

  void _closeLiveAudio() {
    // Stop the stream before KenwoodSession tears down CAT and EM is put back.
    final overEnding = _talkKeyed || _unkeyCheck != null || _unkeyCheckAsked;
    _unkeyCheck?.cancel();
    _encodingHold?.cancel();
    _unkeyCheck = _encodingHold = null;
    _unkeyCheckAsked = false;
    _talkOwner = null;
    _talkKeyed = false;
    for (final facade in _facades.toList()) {
      _detachLiveAudio(facade);
    }
    // Nothing reads the K4 back after this to see the over end.
    if (overEnding) {
      _pttOwner = null;
      _radio.setPtt(false);
    }
    _resetRawAudio();
  }
}

/// Interpolates one receiver's 12 kHz channel to the engine's 48 kHz rate,
/// in both ears. The fixed gain brings the raw stream to full scale; the
/// route sets the mix level and pan. Reset at gaps so unrelated samples
/// cannot blend.
class _K4ReceiveAudio {
  _K4ReceiveAudio(this.source, this.receiver, this.link);

  final AudioEndpoint source;
  final K4Receiver receiver;
  final RadioAudioLink link;
  double? _last;
  int? _sequence;
  Float32List? _buffer;

  // K4 raw audio is about 30 dB below full scale (QK4 protocol quirks §11).
  static const _gain = 32;
  static const _factor = AudioEngine.rate ~/ k4RemoteAudioRate;

  void reset() {
    _last = null;
    _sequence = null;
  }

  void push(K4RemoteAudioPacket packet) {
    if (_sequence != ((packet.sequence - 1) & 0xff)) _last = null;
    _sequence = packet.sequence;
    final count = packet.frames * _factor * 2;
    final output = _buffer?.length == count ? _buffer! : (_buffer = Float32List(count));
    var at = 0;
    for (var input = receiver == K4Receiver.main ? 0 : 1; input < packet.samples.length; input += 2) {
      final sample = (packet.samples[input] * _gain).clamp(-1.0, 1.0);
      final last = _last ?? sample;
      for (var step = 1; step <= _factor; step++) {
        final value = last + (sample - last) * (step / _factor);
        output[at++] = value;
        output[at++] = value;
      }
      _last = sample;
    }
    source.push(output);
  }
}
