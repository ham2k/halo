// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A FlexRadio's own keyers: the CWX buffer that sends CW text, and the
// voice keyer (DVK) that plays and records voice memories. One of each on
// the radio, whichever of its slices asks.

part of 'flexradio_driver.dart';

mixin _FlexRadioKeying {
  bool get _handshakeDone;
  bool get _wantUpdates;
  Duration get voiceMemoryCeiling;
  int _sendCommand(String command);
  void _broadcast(void Function(EquipmentSink sink) report);
  void _remember(String key, void Function(EquipmentSink sink) report);

  /// The DVK's activity, kept by the connection: its end is reported to the
  /// slice that owned it last of all ([FlexRadio._remember]'s `last`).
  VoiceActivityTracker get _voice;

  // ------------------------------------------------------------------ CWX

  /// What the radio last said its keyer runs at — `cwx wpm=` on the CWX
  /// status, or `speed=` on the transmit one.
  int? _keyerSpeed;

  /// The slice each queued message is from, by its queue id: a message
  /// goes out on its own slice, whichever slice queued last.
  final _cwOwners = <int, FlexRadioSession>{};

  /// CWX buffers text on the radio, so a message goes over in one `cwx
  /// send`; the queue still paces one MESSAGE behind another, which keeps
  /// the app's picture of what is keying honest (the indicator shows what
  /// the radio is on, not what it has been handed). Spaces travel as 0x7F —
  /// the API's own rule, since a space ends the command's argument.
  late final CwSendQueue _cwQueue = CwSendQueue(
    maxChunkLength: _cwxChunkLength,
    send: (chunk) {
      final owner = _cwOwners[_cwQueue.currentId];
      if (owner == null || owner.cannotTransmit != null) return;
      owner._takeTx();
      _sendCommand('cwx send "${chunk.replaceAll(' ', '\x7F')}"');
    },
    speedWpm: () => _keyerSpeed,
    onProgress: (progress) {
      if (progress == null) _cwOwners.clear();
      _remember('cw', (sink) => sink.reportCwProgress(progress));
    },
  );

  void _sendCw(FlexRadioSession session, String text) {
    // Owned before it is queued: queued with nothing going, it starts at once.
    final id = _cwQueue.nextId;
    _cwOwners[id] = session;
    if (_cwQueue.enqueue(text) == null) _cwOwners.remove(id);
  }

  /// A real stop, unlike Yaesu's: `cwx clear` empties the radio's buffer,
  /// so only the character in flight completes. Whichever slice asks: every
  /// slice shows the buffer sending, and a stop that did nothing on one of
  /// them would leave the operator's Escape unanswered with RF on the air.
  void _stopCw() {
    _cwQueue.clear();
    _sendCommand('cwx clear');
  }

  /// `cwx wpm=25 break_in_delay=…`, on the CWX subscription — the speed
  /// `cw wpm` sets and the front panel's knob turns. `sent=` and the erase
  /// fields arrive here too and are not read: the indicator estimates its
  /// progress the same way for every radio (cw_send_queue.dart).
  void _handleCwxLine(RegExpMatch match) {
    final wpm = int.tryParse(FlexRadio._parseFields(match.group(1)!)['wpm'] ?? '');
    if (wpm != null) _reportKeyerSpeed(wpm);
  }

  void _reportKeyerSpeed(int wpm) {
    _keyerSpeed = wpm;
    _remember('speed', (sink) => sink.reportKeyerSpeed(wpm));
  }

  void _refreshKeyerSpeed() {
    if (_handshakeDone && _wantUpdates) _sendCommand('sub cwx all');
  }

  // ------------------------------------------------------- voice keyer (DVK)
  //
  // Per FlexRadio's API reference for the DVK
  // (https://github.com/flexradio/smartsdr-api-docs/wiki/TCPIP-dvk): every
  // state change — the radio ending a play or a recording by itself included
  // — is pushed to every client on `sub dvk all`, so the status drives the
  // activity and nothing is polled.

  /// None once the radio says the DVK is unavailable — its licence off, or
  /// its status disabled: it is then a radio with no voice keyer, its keys
  /// disabled and F1-F8 left to whatever else they do, not a radio whose
  /// every memory is refused.
  int get _voiceMemoryCount => _dvkLicensed == false || _dvkDisabled ? 0 : maxVoiceMemories;

  /// Every slot the radio has described, by id — all twelve, though only
  /// the first [maxVoiceMemories] are reported.
  final Map<int, VoiceMemory> _dvkSlots = {};

  /// What was last reported, so a refresh that changed nothing is not
  /// reported again.
  List<VoiceMemory>? _reportedSlots;

  /// Whether the radio is licensed for the DVK: the licence line's
  /// `enabled=`, or a `50004001` answer to any `dvk` command. Null until
  /// either has said — unknown is offered.
  bool? _dvkLicensed;

  /// `status=disabled` or `enabled=0` on the status line, which the API
  /// reference defines as the DVK being unavailable.
  bool _dvkDisabled = false;

  /// The `dvk` starts still awaiting their `R` line, by sequence number, each
  /// with the [_voiceStarts] it began — a refusal is about THAT start, and a
  /// later play of the same memory is not the one refused.
  final Map<int, ({int memory, int start})> _dvkStarts = {};

  /// Counts starts, so a reply can tell its own from a later one.
  int _voiceStarts = 0;

  /// The `dvk set_name` commands still awaiting their `R` line: memory by
  /// sequence number.
  final Map<int, int> _dvkRenames = {};

  /// The bound for the activity [_voice] is about to start, set just before
  /// each start — the tracker asks for it as it starts.
  Duration _activityCeiling = voiceActivityCeiling;

  /// The slice whose memory the DVK is playing or recording.
  FlexRadioSession? _voiceOwner;

  /// The four forms the API reference gives: `status=…`, `added …`,
  /// `deleted id=…`, and the bare `id=… name=… duration=…` update the radio
  /// pushes after a recording, a rename or a clear.
  void _handleDvkLine(String text) {
    final fields = FlexRadio._parseQuotedFields(text);
    final id = int.tryParse(fields['id'] ?? '');
    final status = fields['status'];
    if (status != null) {
      _handleDvkStatus(status, id, enabled: fields['enabled']);
      return;
    }
    if (id == null) return;
    if (text.startsWith('deleted')) {
      _dvkSlots.remove(id);
    } else {
      final previous = _dvkSlots[id];
      final name = fields['name'] ?? previous?.name ?? '';
      _dvkSlots[id] = VoiceMemory(
        memory: id,
        name: name == _dvkDefaultName(id) ? '' : name,
        durationMs: int.tryParse(fields['duration'] ?? '') ?? previous?.durationMs ?? 0,
      );
    }
    _reportSlots();
  }

  /// An unavailable keyer reports holding none — which is also what tells
  /// the surfaces, through the state, that the memory count just changed.
  void _reportSlots() {
    final slots = [for (var n = 1; n <= _voiceMemoryCount; n++) _dvkSlots[n] ?? VoiceMemory(memory: n)];
    if (listEquals(slots, _reportedSlots)) return;
    _reportedSlots = slots;
    _remember('memories', (sink) => sink.reportVoiceMemories(slots));
  }

  /// What the keyer is doing, against what the app asked it to do. A status
  /// naming another slot, or `preview` (another client auditioning one), is
  /// as much "not ours" as `idle` is.
  void _handleDvkStatus(String status, int? id, {String? enabled}) {
    final disabled = status == 'disabled' || enabled == '0';
    if (disabled != _dvkDisabled) {
      _dvkDisabled = disabled;
      _reportSlots();
    }
    final activity = _voice.activity;
    if (activity == null) return;
    final ours = id == null || id == activity.memory;
    final going = ours && (activity.recording ? status == 'recording' : status == 'playback');
    if (going) {
      _voice.confirm();
    } else {
      _voice.endFromPoll();
    }
  }

  void _handleLicenseFeatureLine(String text) {
    final fields = FlexRadio._parseFields(text);
    if (fields['name']?.toLowerCase() != 'digital_voice_keyer') return;
    final licensed = switch (fields['enabled']) {
      '1' => true,
      '0' => false,
      _ => null,
    };
    if (licensed == null) return;
    _setLicensed(licensed);
  }

  void _setLicensed(bool licensed) {
    _dvkLicensed = licensed;
    _reportSlots();
  }

  /// What the API reference answers a `dvk` command with, on a radio
  /// without the feature licence — every `dvk` command, `sub dvk all` aside.
  static const _dvkNotLicensed = 0x50004001;

  /// A non-zero answer to a start is the radio refusing it — no licence, an
  /// unparseable command, no such slot — which no status would say: nothing
  /// starts, so nothing changes. One to a rename leaves the slot showing a
  /// name the radio never took, so the slots are asked for again.
  void _handleReply(int seq, int code) {
    final start = _dvkStarts.remove(seq);
    final renamed = _dvkRenames.remove(seq);
    if (code == 0 || (start == null && renamed == null)) return;
    if (code == _dvkNotLicensed) _setLicensed(false);
    final hex = '0x${code.toRadixString(16).toUpperCase()}';
    if (renamed != null) {
      _broadcast((sink) => sink.reportDiagnostic('DVK refused to rename memory $renamed: $hex'));
      if (_handshakeDone && _wantUpdates) _sendCommand('sub dvk all');
      return;
    }
    _broadcast((sink) => sink.reportDiagnostic('DVK refused memory ${start!.memory}: $hex'));
    if (start!.start == _voiceStarts) _voice.refuse();
  }

  /// An EMPTY slot is refused here rather than sent: the API reference says
  /// a play of one answers `0` and can leave the radio keyed. So is any slot
  /// while [session] cannot transmit: the play would go out on another slice.
  void _playVoiceMemory(FlexRadioSession session, int n) {
    final slot = _dvkSlots[n];
    if ((slot != null && slot.durationMs == 0) || session.cannotTransmit != null) {
      stopVoice();
      _voiceOwner = session;
      _activityCeiling = voiceMemoryCeiling;
      _voice.start(VoiceActivity(memory: n));
      _voice.refuse();
      return;
    }
    final length = slot?.durationMs ?? 0;
    _startVoice(
      session,
      'dvk playback_start id=$n',
      VoiceActivity(memory: n),
      length > 0 ? Duration(milliseconds: length) + _dvkPlayMargin : voiceMemoryCeiling,
    );
  }

  void _recordVoiceMemory(FlexRadioSession session, int n) =>
      _startVoice(session, 'dvk rec_start id=$n', VoiceActivity(memory: n, recording: true), voiceMemoryCeiling);

  /// Whatever is going is stopped first: the API reference warns that an
  /// operation started over another can leave the DVK inconsistent, and once
  /// the tracker follows the new one, nothing would stop the old one.
  void _startVoice(FlexRadioSession session, String command, VoiceActivity activity, Duration ceiling) {
    stopVoice();
    // After the stop, so the flag does not move under a playback on the air.
    if (!activity.recording) session._takeTx();
    _voiceOwner = session;
    _activityCeiling = ceiling;
    _dvkStarts[_sendCommand(command)] = (memory: activity.memory, start: ++_voiceStarts);
    _voice.start(activity);
  }

  /// The stops name no slot: there is one DVK, doing one thing. A recording
  /// stopped is saved, and the radio pushes the slot's new length.
  void stopVoice() {
    final activity = _voice.activity;
    if (activity == null) return;
    _sendCommand(activity.recording ? 'dvk rec_stop' : 'dvk playback_stop');
    _voice.end();
  }

  /// The longest name the radio takes inside its quotes.
  static const _dvkNameMax = 61;

  /// Shown at once, as the radio will hold it: no `"` or `|`, which the API
  /// reference forbids, runs of spaces collapsed the way the radio collapses
  /// them, and no longer than it takes. The radio pushes the slot back
  /// renamed; a refusal re-reads it ([_handleReply]).
  void _renameVoiceMemory(int n, String name) {
    var clean = name.replaceAll(RegExp(r'["|]'), '').replaceAll(RegExp(r'\s+'), ' ').trim();
    if (clean.length > _dvkNameMax) clean = clean.substring(0, _dvkNameMax).trimRight();
    _dvkRenames[_sendCommand('dvk set_name id=$n name="${clean.isEmpty ? _dvkDefaultName(n) : clean}"')] = n;
    final previous = _dvkSlots[n];
    _dvkSlots[n] = VoiceMemory(memory: n, name: clean, durationMs: previous?.durationMs ?? 0);
    _reportSlots();
  }
}
