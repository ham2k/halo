// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The computer's voice keyer as CatKeying runs it (docs/design/cat.md § The
// computer's voice keyer): the sets of recordings, which one is in use, and
// a ComputerVoiceKeyer per radio that plays them. A part of cat_keying.dart,
// and an extension rather than a class of its own, because every voice path
// there asks the same questions of it — whether a radio plays from the
// computer, which keyer is its — and the state it keeps (the keyers, the
// directory) is CatKeying's.

part of 'cat_keying.dart';

/// What makes each keying's templated messages (voiced_words.dart) —
/// beside it rather than a field of it, since cat_keying.dart is at its size
/// budget.
final _voiceMakers = Expando<Future<MadeVoiceMessage> Function(int n, String template)>();

extension ComputerVoiceKeying on CatKeying {
  /// Makes message [n] from its [template] at play time — set by the
  /// keying's voiced words (voiced_words.dart).
  set voiceMaker(Future<MadeVoiceMessage> Function(int n, String template) make) => _voiceMakers[this] = make;

  /// Message [n] made from its template at play time, when it has one and
  /// this radio says words ([saysWords]) — see [ComputerVoiceKeyer.prepare].
  Future<MadeVoiceMessage>? _prepareVoice(int n) {
    if (!saysWords) return null;
    final template = settings.activeVoiceMessageSet.template(n);
    final make = _voiceMakers[this];
    if (template.trim().isEmpty || make == null) return null;
    return make(n, template);
  }

  /// The voice messages' directory, asked for if it is not known yet.
  String? get voiceMessagesRoot {
    _askDirectory();
    return voiceMessagesDir;
  }

  /// Where message [n] of the set in use is recorded.
  String voiceMessageFile(int n) => _voiceFile(n);

  /// What records on radio1's input: its own keyer, or the desk's with no radio.
  ComputerVoiceKeyer? get voiceRecorder => _computerKeyers[station.localKeyingRadio] ?? _deskRecorder;

  /// Whether message [n] is said from a template rather than recorded — a
  /// message ready to play with no recording of its own.
  bool voiceMessageVoiced(int n) => voiceMessagesFromComputer && saysWords && settings.activeVoiceMessageSet.template(n).trim().isNotEmpty;

  /// Whether this radio's messages may be said from the operator's words:
  /// Phone Keying's audio and words, with its experiment on. Under audio
  /// alone a message's template is kept, and never said.
  bool get saysWords => voiceSource == VoiceKeyingSource.words && settings.experimentEnabled('words') /* stored key, see experiments.yaml */;

  /// Message [n]'s label as shown, here and to a peer: where it has none
  /// and is said from the operator's words, its template, since the words
  /// are what it says. The label itself is still [voiceMessageLabel], which
  /// the label editor reads and writes.
  String voiceMessageShownLabel(int n) => playsVoiceOverPeer ? peer.voiceMessageLabel(n) : _shownVoiceLabel(station.localKeyingRadio, n);

  String _shownVoiceLabel(String? uuid, int n) {
    final label = _localVoiceLabel(uuid, n);
    if (label.trim().isNotEmpty || !_playsFromComputer(uuid) || !saysWords) {
      return label;
    }
    return settings.activeVoiceMessageSet.template(n).trim();
  }

  /// Sets message [n]'s template in the set in use; empty makes it its recording again.
  Future<void> setVoiceMessageTemplate(int n, String template) async {
    final id = settings.voiceMessageSetId;
    final sets = [for (final set in settings.voiceMessageSets) set.id == id ? set.withTemplate(n, template) : set];
    await settings.setVoiceMessageSets(sets, active: id);
    onKeyingChanged();
  }

  void _askDirectory() {
    final resolve = voiceMessagesDirectory;
    if (_directoryAsked || resolve == null) return;
    _directoryAsked = true;
    unawaited(
      resolve().then((dir) {
        voiceMessagesDir = dir;
        onComputerVoiceChanged?.call();
      }),
    );
  }

  /// The sound system, where the computer's voice keyer can run here — and
  /// the moment to start finding its recordings directory.
  VoiceAudio? get computerVoiceAudio {
    if (voiceAudio != null) _askDirectory();
    return voiceAudio;
  }

  /// Whether [uuid] plays a set of recordings rather than its own memories:
  /// the operator picked the computer for this keyer's radio, and this
  /// device can play one. The sets are one for every radio, as the CW sets
  /// are — the recordings are the operator's voice, not a rig's — and so
  /// this is true with no radio at all: the sets are named and recorded
  /// before the rig is on the desk.
  ///
  /// Only this keyer's own radio — radio1 for radio1's keying, Radio B for
  /// Radio B's, each under its own pick and through its own rig's sound
  /// device. A radio this device only offers plays its own memories: a
  /// keyer of this one's for it would claim its sound device, or a Flex's
  /// DAX source, and offer peers this desk's recordings as its memories.
  bool _playsFromComputer(String? uuid) {
    if (voiceAudio == null) return false;
    if (uuid != null && uuid != station.localKeyingRadio) return false;
    if (!voiceSource.fromComputer) return false;
    // Until the directory is known nothing plays: the operator picked the
    // computer, and the radio's own memories are not what they chose.
    _askDirectory();
    return voiceMessagesDir != null;
  }

  /// Whether the operator turned phone keying off (Phone Keying: None) — a
  /// choice, not a radio without memories, and said as one. A peer's radio
  /// plays what its own station picked.
  bool get phoneKeyingOff => voiceMessagesAreLocal && voiceSource == VoiceKeyingSource.none;

  /// Where message [n] of the set in use is recorded.
  String _voiceFile(int n) => _setFile(settings.voiceMessageSetId, n);

  /// An extension's set takes no recordings: it is never changed, here or
  /// from a peer's Record.
  bool _recordable() => !isOfferedSetId(settings.voiceMessageSetId);

  /// An offered set's id is the extension's to pick, and may hold anything:
  /// escaped, it names a directory inside this one, and on every system —
  /// where nothing is recorded ([_recordable]).
  String _setFile(String setId, int n) => '$voiceMessagesDir/${isOfferedSetId(setId) ? Uri.encodeComponent(setId) : setId}/$n.wav';

  /// Where this radio's phone messages come from, and the keyers that
  /// follow from it — which stops a message playing from the source being
  /// left.
  Future<void> selectVoiceKeyingSource(VoiceKeyingSource source) async {
    if (source == voiceSource) return;
    stopVoice();
    await station.setVoiceSource(source);
    _computerVoiceChanged();
  }

  /// Puts set [id] in use, which stops a message playing from the set being
  /// left.
  Future<void> selectVoiceMessageSet(String id) async {
    if (id == settings.voiceMessageSetId) return;
    stopVoice();
    await settings.setVoiceMessageSets(settings.voiceMessageSets, active: id);
    _computerVoiceChanged();
  }

  /// Adds a set named [name], a copy of set [from] — its labels and its
  /// recordings — or of the set in use, right after it in the list; and puts
  /// it in use unless [select] is false, as the set manager's Duplicate does.
  Future<VoiceMessageSet?> addVoiceMessageSet(String name, {String? from, bool select = true}) async {
    final (audio, dir) = _recordingsHome();
    final source = from == null
        ? settings.activeVoiceMessageSet
        : settings.offeredVoiceMessageSet(from) ?? settings.voiceMessageSets.where((set) => set.id == from).firstOrNull;
    if (source == null) return null;
    final id = uuidGenerator.v4();
    final set = VoiceMessageSet(id: id, name: name, labels: source.labels, templates: source.templates);
    _unlessPartial(audio, '$dir/$id', () {
      for (var n = 1; n <= SettingsService.voiceMessageCount; n++) {
        // A file this app cannot play is copied too: it is the operator's,
        // and a set that left it out would lose it without a word.
        if (audio.exists(_setFile(source.id, n))) audio.copy(_setFile(source.id, n), _setFile(id, n));
      }
    });
    final sets = settings.voiceMessageSets;
    final at = sets.indexWhere((other) => other.id == source.id) + 1;
    await settings.setVoiceMessageSets([...sets]..insert(at == 0 ? sets.length : at, set), active: select ? id : settings.voiceMessageSetId);
    _computerVoiceChanged();
    return set;
  }

  /// Set [id]'s recordings by message number — what its file carries.
  Future<Map<int, Uint8List>> voiceMessageRecordings(String id) async {
    final (audio, _) = _recordingsHome();
    return {for (var n = 1; n <= SettingsService.voiceMessageCount; n++) n: ?await audio.read(_setFile(id, n))};
  }

  /// Adds [set] — read from a file, under an id of its own — with its
  /// [recordings], beside the operator's sets rather than in use: an import
  /// is something to look at before it plays on the air.
  Future<VoiceMessageSet> importVoiceMessageSet(VoiceMessageSet set, Map<int, Uint8List> recordings) async {
    final (audio, dir) = _recordingsHome();
    _unlessPartial(audio, '$dir/${set.id}', () {
      for (final MapEntry(key: n, value: bytes) in recordings.entries) {
        audio.write(_setFile(set.id, n), bytes);
      }
    });
    await settings.setVoiceMessageSets([...settings.voiceMessageSets, set], active: settings.voiceMessageSetId);
    _computerVoiceChanged();
    return set;
  }

  Future<void> renameVoiceMessageSet(String id, String name) async {
    if (id == VoiceMessageSet.defaultId) return;
    final sets = [for (final set in settings.voiceMessageSets) set.id == id ? set.renamed(name) : set];
    await settings.setVoiceMessageSets(sets, active: settings.voiceMessageSetId);
    _computerVoiceChanged();
  }

  /// The sound system and the recordings' directory, which every change to
  /// a set's recordings needs. Throws where either is missing: the sets are
  /// offered only once both are known ([_playsFromComputer]), and an answer
  /// made up without them would be a copy with no recordings, a file
  /// exported without its audio, or a set deleted with its files left behind.
  (VoiceAudio, String) _recordingsHome() {
    final audio = voiceAudio, dir = voiceMessagesDir;
    if (audio == null || dir == null) throw StateError('no recordings directory');
    return (audio, dir);
  }

  /// Writes a new set's recordings into [setDir] with [write], or — where a
  /// write fails partway — removes what it left before the failure goes on.
  /// No set names [setDir] yet, so what is left there would be on disk for
  /// good with nothing in the app to find it by.
  void _unlessPartial(VoiceAudio audio, String setDir, void Function() write) {
    try {
      write();
    } catch (_) {
      try {
        audio.deleteDirectory(setDir);
      } catch (e) {
        // The first failure is the one the operator is told about.
        debugPrint('[voice] could not clear a set left half made: $e');
      }
      rethrow;
    }
  }

  /// Deletes set [id] and its recordings — never the default set's. The set
  /// beside it in the list takes over when it was in use, as with CW.
  ///
  /// The recordings go first: a delete that fails partway leaves the set
  /// listed, to be deleted again, rather than its files on disk under a set
  /// that no longer exists.
  Future<void> deleteVoiceMessageSet(String id) async {
    if (id == VoiceMessageSet.defaultId) return;
    final sets = settings.voiceMessageSets;
    final index = sets.indexWhere((set) => set.id == id);
    if (index < 0) return;
    final (audio, dir) = _recordingsHome();
    final active = settings.voiceMessageSetId;
    if (active == id) stopVoice();
    audio.deleteDirectory('$dir/$id');
    final left = [...sets]..removeAt(index);
    // Never empty: the default set is never deleted.
    final next = active != id ? active : left[index.clamp(0, left.length - 1)].id;
    await settings.setVoiceMessageSets(left, active: next);
    _computerVoiceChanged();
  }

  void _computerVoiceChanged() {
    onComputerVoiceChanged?.call();
    // A peer keying this radio reads the labels off its status.
    onKeyingChanged();
  }

  /// Builds the computer's voice keyer for each radio connected over a
  /// session that can key while a set is in use, rebuilds one whose session
  /// changed, and drops the rest — stopping what it played, which unkeys.
  ///
  /// Run on the service's own changes (a set picked, a session opened or
  /// closed), never from a getter: dropping a keyer reports its activity
  /// ending, and a report from inside a widget's build would rebuild others
  /// mid-build.
  void syncComputerKeyers() {
    final wanted = <String>{};
    for (final node in station.nodes) {
      final uuid = node.uuid;
      final session = station.connectedSession(uuid);
      if (session is! PttSession || !_playsFromComputer(uuid)) continue;
      wanted.add(uuid);
      final existing = _computerKeyers[uuid];
      if (existing != null && identical(existing.ptt, session)) continue;
      if (existing != null) _dropComputerKeyer(uuid);
      _computerKeyers[uuid] = ComputerVoiceKeyer(
        ptt: session,
        audio: voiceAudio!,
        config: () => station.nodeFor(uuid)?.config ?? const {},
        fileFor: _voiceFile,
        recordable: _recordable,
        report: (activity) => noteVoiceActivity(uuid, activity),
        prepare: _prepareVoice,
        following: _takeQueuedVoice,
      );
    }
    for (final uuid in _computerKeyers.keys.where((uuid) => !wanted.contains(uuid)).toList()) {
      _dropComputerKeyer(uuid);
    }
    final recorder = _recorder;
    if (recorder != null && _deskRecorder != recorder) {
      _recorder = null;
      try {
        recorder.stopVoice();
        recorder.dispose();
      } catch (e, st) {
        ErrorReportingService.report(e, st, context: 'cat:stop-voice');
      }
    }
  }

  void _recordWithoutRadio(int n) {
    try {
      _deskRecorder?.recordVoiceMemory(n);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:record-voice-memory');
    }
  }

  /// What records radio1's messages while radio1 has no keyer of its own —
  /// no radio1, or one not connected over a session that can key. Recording
  /// keys nothing, so the sets are recorded before the rig is on the desk.
  /// Built as asked for, which opens no device; dropped by
  /// [syncComputerKeyers], so a recording ends when the radio's keyer takes
  /// over.
  ComputerVoiceKeyer? get _deskRecorder {
    final uuid = station.localKeyingRadio;
    // Radio1's keying alone: the desk has one microphone, and a set is
    // recorded with no radio from set A's pane.
    if (radio != 'A' || playsVoiceOverPeer || !_playsFromComputer(uuid)) return null;
    if (uuid != null && _computerKeyers.containsKey(uuid)) return null;
    return _recorder ??= ComputerVoiceKeyer(
      ptt: null,
      audio: voiceAudio!,
      // The input picked on radio1's entry, where there is one.
      config: () => switch (station.localKeyingRadio) {
        final uuid? => station.nodeFor(uuid)?.config ?? const {},
        null => const {},
      },
      fileFor: _voiceFile,
      recordable: _recordable,
      // Never offered to a peer and never repeated: only shown.
      report: (activity) {
        voiceActivity.value = activity;
        onKeyingChanged();
      },
    );
  }

  void _dropComputerKeyer(String uuid, {bool sessionClosing = false}) {
    final keyer = _computerKeyers.remove(uuid);
    if (keyer == null) return;
    // A keyer is dropped mid-message only with its radio going — a source or
    // set change stops the voice first — and that is not the message ending:
    // taken for one, the repeat would wait out its cooldown and key the CQ
    // again on a radio back within it.
    if (uuid == station.localKeyingRadio && chain.memory != null) chain.cancel();
    try {
      if (!sessionClosing) keyer.stopVoice();
      keyer.dispose();
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:stop-voice');
    }
  }

  /// Closes every keyer's sound device as the service goes; the sessions'
  /// own teardowns unkey.
  void disposeComputerKeyers() {
    for (final uuid in _computerKeyers.keys.toList()) {
      _dropComputerKeyer(uuid, sessionClosing: true);
    }
    _recorder?.dispose();
    _recorder = null;
  }

  /// Whether the computer's voice keyer holds [uuid] keyed — "on the air"
  /// for a radio that cannot say so itself, as the app's PTT key is.
  bool computerKeyed(String uuid) => _computerKeyers[uuid]?.keyed ?? false;

  /// [uuid] reported its TX state — see [ComputerVoiceKeyer.onTransmitting].
  void noteTransmitting(String uuid, bool transmitting) => _computerKeyers[uuid]?.onTransmitting(transmitting);

  /// Plays radio1's recording [n] on the computer's default output, unkeyed —
  /// the operator hearing what they recorded. Null when there is none, or
  /// the device would not open.
  AudioPlayback? listenToVoiceMessage(int n) {
    if (!voiceMessagesFromComputer) return null;
    final path = _voiceFile(n);
    if (voiceAudio!.lengthOf(path) == null) return null;
    try {
      return voiceAudio!.listen(path);
    } on HaloAudioException catch (e, st) {
      reportVoiceFailure('listen', e, st);
      return null;
    }
  }

  /// Whether this radio's message [n] is a file the computer cannot play —
  /// there, and not a sound file it can read — rather than not recorded.
  bool voiceMessageUnplayable(int n) {
    if (!voiceMessagesFromComputer) return false;
    final path = _voiceFile(n);
    return voiceAudio!.lengthOf(path) == null && voiceAudio!.exists(path);
  }

  /// Opens the folder radio1's message [n] is in, for the operator to put a
  /// sound file there or take one out. Throws what kept it from opening.
  Future<void> revealVoiceMessage(int n) async {
    if (!voiceMessagesFromComputer) return;
    await voiceAudio!.reveal(_voiceFile(n));
  }

  /// Whether radio1 takes a recording over its own network link
  /// ([NetworkTransmitAudioSession]) — what the output picker offers first.
  bool get voiceKeyingRadioTakesAudio {
    final uuid = station.localKeyingRadio;
    final session = uuid == null ? null : station.connectedSession(uuid);
    return session is NetworkTransmitAudioSession && session.sendsTransmitAudio;
  }

  /// Whether radio1's recordings go to it over its network link rather than
  /// into a sound device.
  bool get computerVoicePlaysToRadio => _computerKeyers[station.localKeyingRadio]?.playsToRadio ?? false;

  /// Whether keying radio1 for a recording switches its transmit audio to
  /// the computer by itself ([ComputerAudioPttSession]).
  bool get computerVoiceSwitchesAudio => _computerKeyers[station.localKeyingRadio]?.switchesAudio ?? false;

  /// Whether radio1's messages are recordings on this computer.
  bool get voiceMessagesFromComputer => !playsVoiceOverPeer && _playsFromComputer(station.localKeyingRadio);

  /// What [computerVoiceProblem] was about, where it says: the words a
  /// template needs, a template's error.
  String? get computerVoiceProblemDetail => voiceMessagesFromComputer ? _computerKeyers[station.localKeyingRadio]?.problemDetail : null;

  /// What last went wrong with radio1's computer voice keyer, for the Phone
  /// Keyer dialog.
  ComputerVoiceProblem? get computerVoiceProblem {
    final uuid = station.localKeyingRadio;
    if (!voiceMessagesFromComputer) return null;
    final session = uuid == null ? null : station.connectedSession(uuid);
    if (session != null && session is! PttSession) return _recorder?.problem ?? ComputerVoiceProblem.cannotKey;
    return (uuid == null ? null : _computerKeyers[uuid])?.problem ?? _recorder?.problem;
  }
}
