// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A radio heard in HaLo (docs/design/audio.md): the link to the audio engine
// a session asks its sink for as it opens its network link.

part of 'cat_service.dart';

extension CatRadioAudio on CatService {
  /// The audio engine as it is, without making it: null until a radio's
  /// audio was first wanted.
  RadioAudio? get radioAudio => _radioAudio;

  /// The audio engine, made now when no radio's audio has wanted it yet: a
  /// modem reading a radio's IQ opens on it with nothing heard. Null where
  /// there is no audio (the web).
  AudioEngine? get audioEngine => HaloAudio.isSupported ? _engineAudio.engine : null;

  /// Whether the operator's microphone stays open between overs on [uuid],
  /// and opens ahead of a voice message on it (docs/design/audio.md § 5): a
  /// connected radio in a phone mode that takes their voice through this
  /// computer. Any other mode has no over to be ready for.
  bool holdsMicrophone(String uuid) {
    final state = stateFor(uuid);
    if (state.status != EquipmentStatus.connected || superModeForMode(state.vfo.mode) != 'Phone') return false;
    return _audioOffered && _inASet(uuid) && ((talksThroughHalo(uuid) && offersTalkAudio(uuid)) || talkCard(uuid) != null);
  }
}

extension _RadioAudioLinks on CatService {
  /// The engine's link for [node]'s receive audio, while the operator hears
  /// it in HaLo: the experiment on, an engine on this device, and the node
  /// asking. A change takes effect at the next connect.
  RadioAudioLink? _receiveAudioLink(EquipmentNode node, EquipmentDriver driver) {
    bool selected() => _inASet(node.uuid) && hearsInHalo(node.uuid) && radioAudioAvailable(_settings);
    if (!selected()) return null;
    return _engineAudio.link(
      radio: node.uuid,
      delayMs: receiveAudioDelayFor(node.config[receiveAudioDelayConfigKey], shortest: driver.shortestReceiveAudioDelay),
      selectedForListening: selected,
    );
  }

  /// The engine's link for [node]'s split transmit side ([SplitAudioSink]): while [node] itself
  /// is heard, mixed under [splitMixKey].
  RadioAudioLink? _splitAudioLink(EquipmentNode node, EquipmentDriver driver) {
    bool selected() => _inASet(node.uuid) && hearsInHalo(node.uuid) && radioAudioAvailable(_settings);
    if (!selected()) return null;
    return _engineAudio.link(
      radio: splitMixKey(node.uuid),
      delayMs: receiveAudioDelayFor(node.config[receiveAudioDelayConfigKey], shortest: driver.shortestReceiveAudioDelay),
      selectedForListening: selected,
    );
  }

  /// The engine's link for the operator's microphone to [node], while they
  /// talk through HaLo on it — the same conditions as [_receiveAudioLink]'s.
  TalkAudioLink? _talkAudioLink(EquipmentNode node) {
    if (!talksThroughHalo(node.uuid) || !_inASet(node.uuid)) return null;
    if (!radioAudioAvailable(_settings)) return null;
    return _engineAudio.talkLink(radio: node.uuid);
  }

  /// What [kComputerDevice] offers: its sound cards as the engine lists
  /// them ([RadioAudio.soundCards]), and the mixer even with none.
  List<Capability> _computerOffers() {
    final audio = _audioOffered;
    final cards = audio ? _engineAudio.soundCards : (playback: const <AudioDevice>[], capture: const <AudioDevice>[]);
    // The keying's own field rather than [computerVoiceAudio], which starts
    // looking for the recordings' directory as it answers.
    return computerOffers(voice: _keying.voiceAudio != null, audio: audio, playback: cards.playback, capture: cards.capture);
  }

  RadioAudio get _engineAudio => _radioAudio ??= RadioAudio(
    microphone: () => operatorMicrophone,
    output: () => operatorHeadphones,
    volume: () => _settings.stationVolumeMuted ? 0 : (_mixVolume ?? _settings.stationVolume),
    // A radio opened for the modems alone is in the mix silent: the operator hears it on its speaker.
    level: (radio) => _settings.radioMuted(radio) || !operatorHears(radio) ? 0 : (_mixLevels[radio] ?? _settings.radioLevel(radio)),
    balance: mixBalance,
    ear: earInMix,
    holdsMicrophone: holdsMicrophone,
    onOutputGone: () => unawaited(_routeHeardAgain()),
  );

  /// The held microphone follows what holds it — each radio's mode and
  /// state, its audio picks, the operator's microphone — as this service
  /// announces them; and opens as a voice message starts on a radio's keyer.
  void _microphoneFollows(Iterable<CatKeying> keyers) {
    addListener(() => _radioAudio?.reviewMicrophoneHold());
    for (final keyer in keyers) {
      keyer.voiceStarting.addListener(() {
        final uuid = keyer.station.localKeyingRadio;
        if (!keyer.voiceStarting.value || uuid == null || !holdsMicrophone(uuid)) return;
        // After the play has gone out: opening a device blocks for as long as
        // a Bluetooth headset takes to switch profiles, which would hold the
        // message back by as much.
        Timer.run(() {
          if (!_disposed) _engineAudio.warmMicrophone(uuid, why: (reason) => trafficLog?.note(_logLabel(uuid), 'audio: ahead of a voice message, $reason'));
        });
      });
    }
  }

  /// Every radio heard in HaLo reconnected, so its audio is routed again
  /// into the operator's headphones as they now are.
  Future<void> _routeHeardAgain() async {
    // A radio heard from its sound card too: its route went with the old
    // output, and asked again for the same card it would do nothing.
    for (final uuid in [..._nodes.keys]) {
      _radioAudio?.dropCard(uuid);
      _cardHeardFollows(uuid);
    }
    for (final node in [..._nodes.values]) {
      if (!hearsInHalo(node.uuid) || !_inASet(node.uuid) || stateFor(node.uuid).status != EquipmentStatus.connected) continue;
      await disconnect(node.uuid, byUser: false);
      await connect(node.uuid);
    }
  }

  /// A connected radio heard here whose buffering changed reconnects to
  /// take it: its link to the engine is made as it connects.
  ///
  /// Only a radio heard here: the editor shows the buffering set to its
  /// default, and a save of an unrelated field would otherwise reconnect
  /// every radio, mid-QSO.
  void _audioSettingsEdited(EquipmentNode previous, EquipmentNode node) {
    if (_bufferingDiffers(previous.config, node.config) && hearsInHalo(node.uuid) && _inASet(node.uuid)) _reconnectForAudio(node.uuid);
  }

  /// Whether [a] and [b] buffer a radio's receive audio differently: an
  /// unset buffering is its default.
  bool _bufferingDiffers(Map<String, dynamic> a, Map<String, dynamic> b) {
    int delay(Map<String, dynamic> config) => (config[receiveAudioDelayConfigKey] as num?)?.toInt() ?? receiveAudioDelayDefault;
    return delay(a) != delay(b);
  }

  /// Whether [uuid] is a logging set's radio: the only ones heard here. A
  /// slice the operator moved away from stays heard otherwise, with its
  /// Listen choice, a set's, out of reach.
  bool _inASet(String uuid) => isRadio1(uuid) || isRadio2(uuid);

  /// Runs [change] to which radios are a set's, then hears each radio it
  /// brought into a set and stops hearing each it took out, once [change]
  /// is whole: run inside it, a reconnect notifies while one rig is still
  /// both sets' radio.
  ///
  /// A radio coming in reconnects to be heard by its own audio, as its link
  /// is made at connect. One going out is muted at once ([earInMix]) and
  /// left connected: its CAT, scope and meters are no reason to drop, and
  /// its stream goes at its next connect.
  void _audioFollowsSets(void Function() change) {
    // A radio staying in its set still follows: Audio Routing is the current radio's, so
    // a new current radio can move the other set's own audio in or out of this computer.
    ({String own, String? card}) routes(String uuid) =>
        (own: '${_ownAudioPick(uuid, kSlotReceiveAudio)}|${_ownAudioPick(uuid, kSlotTransmitAudio)}', card: _cardPick(uuid, kSlotReceiveAudio)?.toString());
    final before = {
      for (final node in _nodes.values)
        if (_inASet(node.uuid)) node.uuid: routes(node.uuid),
    };
    change();
    final after = {
      for (final node in _nodes.values)
        if (_inASet(node.uuid)) node.uuid: routes(node.uuid),
    };
    final moved = {...before.keys, ...after.keys}.where((uuid) => before.containsKey(uuid) != after.containsKey(uuid)).toSet();
    final rerouted = {
      for (final MapEntry(:key, :value) in after.entries)
        if (before[key] case final was? when was != value) key,
    };
    if (moved.isEmpty && rerouted.isEmpty) return;
    scheduleMicrotask(() {
      if (_disposed) return;
      for (final uuid in moved) {
        if (after.containsKey(uuid) && hearsInHalo(uuid)) _reconnectForAudio(uuid);
        _cardHeardFollows(uuid);
      }
      for (final uuid in rerouted) {
        if (before[uuid]!.own != after[uuid]!.own) _reconnectForAudio(uuid);
        _cardHeardFollows(uuid);
      }
      _radioAudio?.applyGains();
    });
  }

  /// [uuid] heard from its sound card while it is connected, and not once it
  /// is not: a radio switched off is not heard as its codec's hiss. Called
  /// at each change of its state.
  /// [pair] false for a change that cannot make a pairing possible: the pairing probes every
  /// sound device, and a radio's state changes with each meter report.
  void _cardHeardFollows(String uuid, {bool pair = true}) {
    // Paired first: a codec the pairing picks is stored at once, and heard below.
    final noCodec = pair && _codecPairable(uuid) ? _pairCodec(uuid) : null;
    final card = _audioOffered && _inASet(uuid) && stateFor(uuid).status == EquipmentStatus.connected ? heardCard(uuid) : null;
    if (card == null) {
      _radioAudio?.dropCard(uuid);
      _awaitCodec(uuid, pairable: noCodec != null || _codecPairable(uuid), noCodec: noCodec);
      return;
    }
    _engineAudio.hearCard(uuid, card, channel: heardChannel(uuid), (reason) {
      trafficLog?.note(_logLabel(uuid), 'audio: $reason');
      _setState(uuid, stateFor(uuid).copyWith(audioProblem: reason));
    });
    _engineAudio.awaitCard(uuid, _engineAudio.cardMissing(uuid), changed: _cardsChanged);
  }

  /// [uuid] waits on its codec while it would be paired with one and this computer lists none: a
  /// codec it lists twice, or another set's radio has, is the operator's to pick, and no card
  /// plugged in changes that. [noCodec] is what the pairing found, null where it was not tried —
  /// a radio that became pairable without its pairing being tried waits until the next read of
  /// the cards tries it, and one tried and not waiting stays so until it stops being pairable.
  void _awaitCodec(String uuid, {required bool pairable, required bool? noCodec}) {
    if (!pairable) {
      _radioAudio?.awaitCard(uuid, false, changed: _cardsChanged);
      _radioAudio?.codecLookedFor(uuid, false);
    } else if (noCodec != null) {
      _engineAudio.awaitCard(uuid, noCodec, changed: _cardsChanged);
      _engineAudio.codecLookedFor(uuid, true);
    } else if (!_engineAudio.codecLooked(uuid)) {
      _engineAudio.awaitCard(uuid, true, changed: _cardsChanged);
    }
  }

  /// A card plugged in or out while [radios] waited on one: each paired with its codec, or heard
  /// from the card that was not there, and the problem that card was said to have cleared once it
  /// is heard. Without this, a codec plugged in after its radio connected stays unheard until the
  /// radio reconnects.
  void _cardsChanged(Set<String> radios) {
    for (final uuid in radios) {
      final said = _radioAudio?.cardProblem(uuid);
      _radioAudio?.retryCard(uuid);
      _cardHeardFollows(uuid);
      if (said != null && stateFor(uuid).audioProblem == said && (_radioAudio?.hearsCard(uuid) ?? false)) {
        _setState(uuid, stateFor(uuid).copyWith(clearAudioProblem: true));
      }
    }
  }

  /// A connected radio on a USB serial port, under an Audio Routing answered to hear it through
  /// this computer (or Data on, for the modems) with nothing picked for it, is heard from this
  /// computer's one `USB Audio CODEC` — the codec built into the radio, or the one interface on its
  /// jacks — unless another set's radio is. With two or more, which is the radio's is the
  /// operator's to say. Receive only: the microphone into a card is the operator's own pick. Never
  /// while Audio Routing is unanswered, where a pick would make the answer Custom and put the radio
  /// in the operator's ears. Stored, as a pick made by hand is. Whether this computer lists no
  /// codec at all, for [_awaitCodec].
  bool _pairCodec(String uuid) {
    final codecs = [
      for (final card in computerCards(input: true))
        if (card.name?.contains(icomUsbCodecName) ?? false) card,
    ];
    if (codecs.length != 1) return codecs.isEmpty;
    final codec = codecs.single;
    if ([?_localRadio1, ?radio2].any((other) => other != uuid && heardCard(other)?.id == codec.key)) return false;
    unawaited(_setCardPick(uuid, kSlotReceiveAudio, AudioDevice(id: codec.key, name: codec.name ?? codec.key)));
    return false;
  }

  /// Whether [uuid] would be paired with a codec if this computer listed exactly one free
  /// ([_pairCodec]): read without listing the cards, so it can be asked at every change of state.
  bool _codecPairable(String uuid) {
    if (!_audioOffered || !_inASet(uuid) || stateFor(uuid).status != EquipmentStatus.connected) return false;
    final node = _nodes[uuid];
    final answer = _answeredOperatorAudio;
    if (node == null || answer == null || answer == OperatorAudio.custom || typeFor(node)?.onSerialPort != true) return false;
    if (!(answer.receive == true || _dataOpensReceive(uuid)) || offersReceiveAudio(uuid)) return false;
    return _cardPick(uuid, kSlotReceiveAudio) == null && _ownAudioPick(uuid, kSlotReceiveAudio) == null;
  }

  /// [slot]'s audio on [uuid]'s position as the arrangement's Audio Routing has it (audio.md § 11.4):
  /// none where the answer keeps that direction on the radio; where it sends it through this
  /// computer, the radio's pick, or its own audio while nothing is picked; and under Custom the pick
  /// as it is. What the operator hears and talks through; [_audioSlot] adds what the modems need.
  String? _operatorAudioSlot(String uuid, String slot) {
    final picked = _positions.slotsOf(LocalRadio(uuid))?[slot];
    final answer = _answeredOperatorAudio ?? OperatorAudio.custom;
    final through = slot == kSlotReceiveAudio ? answer.receive : answer.transmit;
    if (through == null) return picked;
    if (!through) return null;
    if (picked != null) return picked;
    final offered = slot == kSlotReceiveAudio ? offersReceiveAudio(uuid) : offersTalkAudio(uuid);
    return offered ? _ownAudioAddress(uuid) : null;
  }

  /// [slot]'s audio on [uuid]'s position as the engine takes it: the operator's
  /// ([_operatorAudioSlot]), and for receive, where Data is on and the operator hears the radio
  /// on its speaker, the radio's pick or its own audio for the modems alone, silent in the mix
  /// (audio.md § 11.3). The one place an audio slot is read, so routing and every surface agree.
  String? _audioSlot(String uuid, String slot) {
    final operator = _operatorAudioSlot(uuid, slot);
    if (operator != null || slot != kSlotReceiveAudio || !_dataOpensReceive(uuid)) return operator;
    final picked = _positions.slotsOf(LocalRadio(uuid))?[slot];
    return picked ?? (offersReceiveAudio(uuid) ? _ownAudioAddress(uuid) : null);
  }

  /// Whether [uuid]'s receive audio is opened for the modems: its Data answer on, or never given
  /// (modems are on until the operator says None), under the modems' experiment.
  bool _dataOpensReceive(String uuid) => dataAnswer(uuid) != false && _settings.experimentEnabled('modem') /* stored key, see experiments.yaml */;

  /// [slot]'s pick on [uuid]'s position, while it is a sound card on this
  /// computer.
  CapabilityAddress? _cardPick(String uuid, String slot) {
    final picked = _audioSlot(uuid, slot);
    final address = picked == null ? null : CapabilityAddress.parse(picked);
    return address != null && address.device == kComputerDevice && address.kind == kCapabilityAudio ? address : null;
  }

  /// A connected radio reconnects, so its links to the engine are made again.
  void _reconnectForAudio(String uuid) {
    if (stateFor(uuid).status != EquipmentStatus.connected) return;
    unawaited(disconnect(uuid, byUser: false).then((_) => connect(uuid)));
  }

  /// The radio's own `audio`, as an audio slot holds it: its address on
  /// [uuid], keyed as the node's entry offers it.
  String? _ownAudioAddress(String uuid) {
    final node = _nodes[uuid];
    final type = node == null ? null : typeFor(node);
    if (node == null || type == null) return null;
    return '${CapabilityAddress(uuid, kCapabilityAudio, key: type.driver.offerKeyWith(type.driverConfig(node.config)))}';
  }

  /// [slot]'s pick on [uuid]'s position, while it is the radio's own audio:
  /// the one thing an audio slot picks before the mixer routes sound cards.
  String? _ownAudioPick(String uuid, String slot) {
    final picked = _audioSlot(uuid, slot);
    final address = picked == null ? null : CapabilityAddress.parse(picked);
    return address != null && address.device == uuid && address.kind == kCapabilityAudio ? picked : null;
  }

  /// The operator's key on [target] with their microphone through its sound
  /// card ([CatPtt.talkThroughCard]): null for a radio whose transmit audio
  /// is not a card, or that cannot take the computer's audio, which keys as
  /// any other. A source the radio refuses lets go of the key, as the voice
  /// keyer's does, and says so on the radio's row.
  bool? _keyThroughCard(PttSession target, bool on) {
    if (target is! ComputerAudioPttSession) return null;
    // Asked only to end an over that went out through the card: ended
    // whatever changed during it — the pick, the set, the experiment — or
    // the radio stays keyed with the microphone open.
    if (!on) {
      try {
        target.setPttWithComputerAudio(false);
      } finally {
        _radioAudio?.endCardOver();
      }
      return true;
    }
    if (!_audioOffered || !target.switchesToComputerAudio) return null;
    final uuid = nodes.map((node) => node.uuid).firstWhereOrNull((uuid) => identical(connectedSession(uuid), target));
    final card = uuid == null || !_inASet(uuid) ? null : talkCard(uuid);
    if (uuid == null || card == null) return null;
    void why(String reason) {
      trafficLog?.note(_logLabel(uuid), 'audio: $reason');
      _setState(uuid, stateFor(uuid).copyWith(audioProblem: reason));
    }

    if (!_engineAudio.speakToCard(card, why, radio: uuid)) return false;
    try {
      // A radio may refuse from inside the key, before [CatPtt] holds it as
      // an over through the card: the over is closed here, not by its unkey.
      target.setPttWithComputerAudio(
        true,
        refused: () {
          why(t.settings.station.audioProblemTalkCardRefused);
          _radioAudio?.endCardOver();
          _ptt.release();
        },
      );
    } catch (_) {
      _radioAudio?.endCardOver();
      rethrow;
    }
    return true;
  }

  /// [card] for [slot] on [uuid]'s position, kept with its name beside.
  Future<void> _setCardPick(String uuid, String slot, AudioDevice card, {AudioChannel channel = AudioChannel.both}) async {
    final capability = CapabilityAddress(kComputerDevice, kCapabilityAudio, key: card.id);
    final address = switch (channel) {
      AudioChannel.both => '$capability',
      AudioChannel.left => '${CapabilityAddress.input(kComputerDevice, kCapabilityAudio, card.id, '0')}',
      AudioChannel.right => '${CapabilityAddress.input(kComputerDevice, kCapabilityAudio, card.id, '1')}',
    };
    if (_positions.slotsOf(LocalRadio(uuid))?[slot] == address) return;
    final wasOwn = _ownAudioPick(uuid, slot) != null;
    _positions.slotsFor(LocalRadio(uuid))[slot] = address;
    _positions.names['$capability'] = card.name;
    await _save();
    _changed();
    if (wasOwn) _reconnectForAudio(uuid);
  }

  /// Picks the radio's own audio for [slot] on [uuid]'s position, or None.
  Future<void> _setOwnAudioPick(String uuid, String slot, bool on) async {
    final wasOwn = _ownAudioPick(uuid, slot) != null;
    if (wasOwn == on && (on || _cardPick(uuid, slot) == null)) return;
    final address = on ? _ownAudioAddress(uuid) : null;
    if (on && address == null) return;
    _positions.slotsFor(LocalRadio(uuid))[slot] = address;
    await _save();
    _changed();
    if (wasOwn != on) _reconnectForAudio(uuid);
  }

  /// A sound card the operator picked ([kOperatorMicrophone],
  /// [kOperatorHeadphones]), as the engine matches it: null for the
  /// system's default.
  ({String? id, String? name})? _operatorDevice(String kind) {
    final address = switch (_positions.operatorPicks[kind]) {
      final picked? => CapabilityAddress.parse(picked),
      null => null,
    };
    final id = address?.key;
    if (address == null || id == null) return null;
    return (id: id, name: _positions.names['${address.capability}']);
  }

  Future<void> _setOperatorDevice(String kind, AudioDevice? device) async {
    if (device == null) {
      _positions.operatorPicks[kind] = null;
    } else {
      final address = '${CapabilityAddress(kComputerDevice, kCapabilityAudio, key: device.id)}';
      _positions.operatorPicks[kind] = address;
      _positions.names[address] = device.name;
    }
    await _save();
    _changed();
  }

  /// The choices builds before positions held them kept elsewhere: each
  /// radio's own flags, and the station's microphone and output among the
  /// settings. Moved only where nothing was decided here, so a choice made
  /// since is never undone; the old keys stay for an older build to read.
  void _moveAudioChoices() {
    for (final node in _nodes.values) {
      for (final (flag, slot) in [(receiveAudioConfigKey, kSlotReceiveAudio), (talkAudioConfigKey, kSlotTransmitAudio)]) {
        if (node.config[flag] != true || (_positions.slotsOf(LocalRadio(node.uuid))?.containsKey(slot) ?? false)) continue;
        if (_ownAudioAddress(node.uuid) case final address?) _positions.slotsFor(LocalRadio(node.uuid))[slot] = address;
      }
    }
    for (final (kind, stored) in [(kOperatorMicrophone, _settings.stationMicrophone), (kOperatorHeadphones, _settings.stationOutput)]) {
      final id = stored?.id;
      if (_positions.operatorPicks.containsKey(kind) || id == null || id.isEmpty) continue;
      final address = '${CapabilityAddress(kComputerDevice, kCapabilityAudio, key: id)}';
      _positions.operatorPicks[kind] = address;
      if (stored?.name case final name? when name.isNotEmpty) _positions.names[address] = name;
    }
  }
}

/// Hearing a set's radio in HaLo, and talking through HaLo on it: chosen
/// per receiver, since a slice of a Flex is an entry of its own, which the
/// radio's editor does not reach.
extension CatRadioAudioChoices on CatService {
  /// The arrangement's Audio Routing (audio.md § 11.4): radio1's position's, which SO2R's Radio B
  /// shares. Until the operator answers, routing takes each radio's own picks as they are (Custom),
  /// and this says [OperatorAudio.radio] while the sets' radios have none, which routes the same:
  /// otherwise the dialog answers Custom beside a row saying All on the radio.
  OperatorAudio get operatorAudio {
    if (_answeredOperatorAudio case final answer?) return answer;
    final picked = [
      for (final uuid in [?_localRadio1, ?radio2])
        for (final slot in [kSlotReceiveAudio, kSlotTransmitAudio]) ?_positions.slotsOf(LocalRadio(uuid))?[slot],
    ];
    return picked.isEmpty ? OperatorAudio.radio : OperatorAudio.custom;
  }

  OperatorAudio? get _answeredOperatorAudio {
    final stored = _positions.slotsOf(_radio1)?[kSlotOperatorAudio];
    return OperatorAudio.values.firstWhereOrNull((answer) => answer.name == stored);
  }

  /// Whether the operator hears [uuid] through this computer, as against its audio opened only for
  /// the modems (Data on).
  bool operatorHears(String uuid) => _operatorAudioSlot(uuid, kSlotReceiveAudio) != null;

  /// Answers Data for [uuid]: its receive audio opened for the modems, or let go of where the
  /// operator does not hear it, which a radio streaming its own takes by reconnecting.
  Future<void> setDataAnswer(String uuid, bool on) async {
    final before = _ownAudioPick(uuid, kSlotReceiveAudio);
    _positions.slotsFor(LocalRadio(uuid))[kSlotData] = on ? kDataOn : kDataOff;
    await _save();
    _changed();
    if (_ownAudioPick(uuid, kSlotReceiveAudio) != before) _reconnectForAudio(uuid);
    _cardHeardFollows(uuid);
    _radioAudio?.applyGains();
  }

  /// Answers Audio Routing for the arrangement: each set's radio whose own audio moves in or out of
  /// this computer reconnects to take it, and a sound card starts or stops being heard.
  Future<void> setOperatorAudio(OperatorAudio answer) async {
    final radios = [?_localRadio1, ?radio2];
    String own(String uuid) => '${_ownAudioPick(uuid, kSlotReceiveAudio)}|${_ownAudioPick(uuid, kSlotTransmitAudio)}';
    final before = {for (final uuid in radios) uuid: own(uuid)};
    _positions.slotsFor(_radio1)[kSlotOperatorAudio] = answer.name;
    await _save();
    _changed();
    for (final uuid in radios) {
      if (own(uuid) != before[uuid]) _reconnectForAudio(uuid);
      _cardHeardFollows(uuid);
    }
    _radioAudio?.applyGains();
  }

  /// Whether [uuid] could be heard in HaLo: its `audio` brings channels in,
  /// which it offers only under the experiment with an engine on this
  /// device ([CatService.capabilitiesOf]).
  bool offersReceiveAudio(String uuid) => capabilitiesOf(uuid).any((c) => c.kind == kCapabilityAudio && c.inputs.isNotEmpty);

  /// Whether the station's microphone could reach [uuid] through HaLo: its
  /// `audio` sends channels out.
  bool offersTalkAudio(String uuid) => capabilitiesOf(uuid).any((c) => c.kind == kCapabilityAudio && c.outputs.isNotEmpty);

  /// Whether the operator hears [uuid] in HaLo: its position's receive
  /// audio is the radio's own ([kSlotReceiveAudio]).
  bool hearsInHalo(String uuid) => _ownAudioPick(uuid, kSlotReceiveAudio) != null;

  /// The logging sets' radios whose audio goes through this computer,
  /// either way: what the station's audio mixing is about.
  List<EquipmentNode> get radiosThroughComputer => [
    for (final node in _nodes.values)
      if (heardThroughComputer(node.uuid) ||
          (_inASet(node.uuid) && ((talksThroughHalo(node.uuid) && offersTalkAudio(node.uuid)) || (talkCard(node.uuid) != null && _audioOffered))))
        node,
  ];

  /// The mix's overall volume, 0 to 1: as a slider has it while it moves,
  /// or as stored.
  double get mixVolume => _mixVolume ?? _settings.stationVolume;

  /// What [radio] is mixed at, 0 to 1, before the overall volume.
  double mixLevel(String radio) => _mixLevels[radio] ?? _settings.radioLevel(radio);

  /// Sets the overall volume, heard at once; stored only when [store] says,
  /// as a slider's drag ends, rather than on every step of it.
  Future<void> setMixVolume(double volume, {bool store = false}) async {
    _mixVolume = volume;
    _radioAudio?.applyGains();
    _changed();
    if (!store) return;
    await _settings.setStationVolume(volume);
    _mixVolume = null;
  }

  /// Whether the whole mix is muted, and whether [radio] is: its volume or
  /// level kept, to come back at as it is unmuted.
  bool get mixVolumeMuted => _settings.stationVolumeMuted;
  bool mixMuted(String radio) => _settings.radioMuted(radio);

  /// The receiver [uuid]'s split side is heard on, as its radio names it ([SplitAudioSession]).
  String? splitSideChannel(String uuid) => switch (connectedSession(uuid)) {
    final SplitAudioSession session => session.splitSideChannel,
    _ => null,
  };

  /// Whether [uuid]'s split transmit side is in the mix, under [splitMixKey]: while its VFO is
  /// split and its session hears that side ([SplitAudioSession]).
  bool splitSideInMix(String uuid) =>
      _radio?.vfo(vfoKeyFor(uuid)).txFreq != null &&
      switch (connectedSession(uuid)) {
        final SplitAudioSession session => session.carriesSplitSide,
        _ => false,
      };

  /// Heard, and shown, whether or not the setting is saved: the setting
  /// reads [muted] from before its save is awaited, so a mix left unchanged
  /// by a failed save would play on while it read muted.
  Future<void> setMixVolumeMuted(bool muted) async {
    try {
      await _settings.setStationVolumeMuted(muted);
    } finally {
      _radioAudio?.applyGains();
      _changed();
    }
  }

  Future<void> setMixMuted(String radio, bool muted) async {
    await _settings.setRadioMuted(radio, muted);
    _radioAudio?.applyGains();
    _changed();
  }

  /// Where [radio] sits between the ears, -1 (left) to 1 (right), 0 centred.
  double mixBalance(String radio) => _mixBalances[radio] ?? _settings.radioBalance(radio);

  /// Sets where [radio] sits between the ears, as [setMixLevel] sets its level.
  Future<void> setMixBalance(String radio, double balance, {bool store = false}) async {
    _mixBalances[radio] = balance;
    _radioAudio?.applyGains();
    _changed();
    if (!store) return;
    await _settings.setRadioBalance(radio, balance);
    _mixBalances.remove(radio);
  }

  /// Sets what [radio] is mixed at, as [setMixVolume] sets the volume.
  Future<void> setMixLevel(String radio, double level, {bool store = false}) async {
    _mixLevels[radio] = level;
    _radioAudio?.applyGains();
    _changed();
    if (!store) return;
    await _settings.setRadioLevel(radio, level);
    _mixLevels.remove(radio);
  }

  /// The operator's headphones, where every radio heard in HaLo plays, and
  /// their microphone, read at each over: null for the system's default.
  ({String? id, String? name})? get operatorHeadphones => _operatorDevice(kOperatorHeadphones);
  ({String? id, String? name})? get operatorMicrophone => _operatorDevice(kOperatorMicrophone);

  /// Plays every radio heard in HaLo on [device] (null for the system's
  /// default output): each is routed again into it, then the old one goes.
  Future<void> setOperatorHeadphones(AudioDevice? device) async {
    await _setOperatorDevice(kOperatorHeadphones, device);
    await _routeHeardAgain();
    _radioAudio?.closeOtherOutputs();
  }

  /// Takes [device] (null for the system's default input) at the next over.
  Future<void> setOperatorMicrophone(AudioDevice? device) => _setOperatorDevice(kOperatorMicrophone, device);

  /// Whether the operator talks through HaLo on [uuid]: its position sends
  /// their microphone to the radio's own audio ([kSlotTransmitAudio]).
  bool talksThroughHalo(String uuid) => _ownAudioPick(uuid, kSlotTransmitAudio) != null;

  /// Hears [uuid] in HaLo, or on the radio: a connected one reconnects to
  /// take it.
  Future<void> setHearsInHalo(String uuid, bool on) async {
    await _setOwnAudioPick(uuid, kSlotReceiveAudio, on);
    _cardHeardFollows(uuid);
  }

  /// The sound card [uuid] is heard from (a radio on a USB codec), as the
  /// engine matches it: null for none.
  ({String? id, String? name})? heardCard(String uuid) => switch (_cardPick(uuid, kSlotReceiveAudio)) {
    final address? => (id: address.key, name: _positions.names['${address.capability}']),
    null => null,
  };

  /// Which of [uuid]'s sound card's channels it is heard from: the pick's port, `0` left and `1`
  /// right, or both.
  AudioChannel heardChannel(String uuid) => switch (_cardPick(uuid, kSlotReceiveAudio)?.port) {
    '0' => AudioChannel.left,
    '1' => AudioChannel.right,
    _ => AudioChannel.both,
  };

  /// Hears [uuid] from [channel] of the sound card it is heard from.
  Future<void> setHeardChannel(String uuid, AudioChannel channel) async {
    final card = heardCard(uuid);
    final id = card?.id;
    if (card == null || id == null) return;
    await _setCardPick(
      uuid,
      kSlotReceiveAudio,
      AudioDevice(id: id, name: card.name ?? id),
      channel: channel,
    );
    _cardHeardFollows(uuid);
  }

  /// Hears [uuid] from [card], a sound card on this computer: at once if
  /// it is connected.
  Future<void> setHeardCard(String uuid, AudioDevice card) async {
    await _setCardPick(uuid, kSlotReceiveAudio, card);
    _cardHeardFollows(uuid);
  }

  /// Whether the operator hears [uuid] through this computer: a logging
  /// set's radio, its own audio carried here (the experiment on, and the
  /// radio's driver carrying it) or from a sound card here. What has a level
  /// of its own in the mix.
  bool heardThroughComputer(String uuid) =>
      _inASet(uuid) && operatorHears(uuid) && ((hearsInHalo(uuid) && offersReceiveAudio(uuid)) || (heardCard(uuid) != null && _audioOffered));

  /// The radio whose own speaker and headphones [uuid] plays on: a FlexRadio slice's radio, a K4
  /// receiver's, else [uuid] itself. Two sets on one radio share its outputs, and one set of
  /// controls for them.
  String outputDeviceOf(String uuid) {
    if (_nodes[uuid] case final node? when _isFlex(node)) {
      if (_flexAddressOf(node) case final address?) return _flexDeviceOf(address) ?? address;
    }
    return logicalDeviceIdFor(uuid) ?? uuid;
  }

  /// [uuid]'s gain in each ear of the mix, as the engine is built here.
  @visibleForTesting
  (double, double) mixGains(String uuid) => _engineAudio.gainsFor(uuid);

  /// The logging set [uuid] is the radio of, `A` or `B`, or null.
  String? setOfRadio(String uuid) => isRadio1(uuid)
      ? kSetA
      : isRadio2(uuid)
      ? kSetB
      : null;

  /// [uuid]'s ears in the mix: muted for a radio the mixer does not list, so
  /// only what it lists is heard, whatever stream is still open; otherwise
  /// as the computer's SO2R switcher puts it, null for both.
  So2rEar? earInMix(String uuid) {
    // A split's transmit side is in its radio's ear.
    final radio = radioOfSplitMixKey(uuid) ?? uuid;
    return heardThroughComputer(radio) ? so2rComputerEar(radio) : So2rEar.muted;
  }

  /// The sound cards this computer offers [input] (that HaLo hears from) or
  /// not (that it plays into), as a picker lists them.
  List<Capability> computerCards({required bool input}) => [
    for (final card in capabilitiesOf(kComputerDevice))
      if (card.kind == kCapabilityAudio && (input ? card.inputs : card.outputs).isNotEmpty) card,
  ];

  /// Whether [uuid] can take the operator's microphone from a sound card:
  /// its session keys it with the computer's audio. Known only while it is
  /// connected: a driver says so per model, which its session reads.
  bool takesCardMicrophone(String uuid) =>
      _audioOffered &&
      switch (connectedSession(uuid)) {
        final ComputerAudioPttSession session => session.switchesToComputerAudio,
        _ => false,
      };

  /// The sound card [uuid] takes the operator's microphone from (a radio on
  /// a USB codec), as the engine matches it: null for none.
  ({String? id, String? name})? talkCard(String uuid) => switch (_cardPick(uuid, kSlotTransmitAudio)) {
    final address? => (id: address.key, name: _positions.names['${address.capability}']),
    null => null,
  };

  /// Sends the operator's microphone into [uuid] through [card], a sound
  /// card on this computer, from their next key.
  Future<void> setTalkCard(String uuid, AudioDevice card) => _setCardPick(uuid, kSlotTransmitAudio, card);

  /// Sends the operator's microphone to [uuid] through HaLo, or leaves the
  /// radio on its own microphone.
  Future<void> setTalksThroughHalo(String uuid, bool on) => _setOwnAudioPick(uuid, kSlotTransmitAudio, on);

  /// Where the computer's voice keyer plays into [uuid] while Audio Routing sends its transmit
  /// through this computer: the device Transmit Audio picks, as the keyer's output config holds
  /// it. Null where the answer keeps the microphone on the radio, nothing is picked, or the radio's
  /// own stream is picked and cannot carry audio now (its LAN switch refused): the keyer asks for
  /// its own output there (audio.md § 11.3).
  Object? voiceOutputFollowsTransmit(String uuid) {
    if (operatorAudio.transmit != true) return null;
    if (talkCard(uuid) case (:final id?, :final name)) return voiceDeviceToConfig(AudioDevice(id: id, name: name ?? id));
    final sends = switch (connectedSession(uuid)) {
      final NetworkTransmitAudioSession session => session.sendsTransmitAudio,
      _ => false,
    };
    return talksThroughHalo(uuid) && sends ? voiceOutputRadio : null;
  }

  /// [uuid]'s node config, its voice output replaced by [voiceOutputFollowsTransmit] where that
  /// says one: what the computer's voice keyer reads at every play.
  Map<String, dynamic> computerVoiceConfigFor(String uuid) {
    final config = nodeFor(uuid)?.config ?? const <String, dynamic>{};
    final follows = voiceOutputFollowsTransmit(uuid);
    final own = [?heardCard(uuid)?.id, ?talkCard(uuid)?.id];
    return {...config, voiceOutputConfigKey: ?follows ?? config[voiceOutputConfigKey], radioAudioDevicesConfigKey: own};
  }
}
