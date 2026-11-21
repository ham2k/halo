// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A Flex drawing another radio's band: one slice of HaLo's own station that
// follows that radio's dial while something wants it — docs/design/cat.md
// § SDR receivers, "A Flex as a scope".

part of 'cat_service.dart';

/// What a [FlexScopeFollower] asks of the station: the Flex's own slices,
/// and the few things it does to the one it takes.
abstract interface class FlexFollowHost {
  /// HaLo's own slices of the Flex, by id, with the letter the radio gave each.
  List<({String id, String letter})> ownSlices();

  /// How many more slices the radio can open; null while it has not said.
  int? slicesLeft();

  /// A new slice on HaLo's station, and its id; null when the radio would not open one.
  Future<String?> openSlice();

  /// Closes HaLo's slice [id] on the radio; whether it did.
  Future<bool> closeSlice(String id);

  /// Whether [id] still exists and is free to follow another radio.
  bool stillFree(String id);

  /// Whether [id] is connected and the radio has said which slice it is: before that, a mute or a
  /// tune sent to it is dropped, and its mute as the radio has it is not known.
  bool ready(String id);

  /// Whether [id] is neither connected nor connecting, so [connect] would try it.
  bool reconnectable(String id);

  /// Connects [id], which a slice no position uses may not be.
  void connect(String id);

  /// [id]'s mute as the radio last said it; null while it has not.
  bool? muted(String id);

  /// Owes [id] the mute [muted], sent once it is ready again: a slice let go while it cannot be
  /// told would otherwise stay muted, and read as muted by the next to take it.
  void oweMute(String id, bool muted);

  /// The mute owed to [id], no longer owed; null when none is.
  bool? takeOwedMute(String id);

  void setMuted(String id, bool muted);

  void tune(String id, double hz);
}

/// The slice a Flex follows another radio with ([slice]), taken while that
/// radio's dial is given to [settle] and let go [release] after it stops
/// being: the highest-lettered of HaLo's own slices that is free
/// ([FlexFollowHost.stillFree]), or, with none, one it opens. A slice it
/// opened it closes; one it found it leaves open, its mute as it was; one a
/// set logs on by then is the operator's, and never closed.
class FlexScopeFollower {
  final FlexFollowHost host;
  final Duration release;

  /// The wait after the radio would open no slice before it is asked again: asked at every change
  /// instead, each a connect, a stored entry and a command, for as long as the operator tunes.
  final Duration openRetry;

  /// Told when [slice] or [noSlice] changes, which [settle] does not answer.
  final void Function() onChanged;

  /// The displays asking it to follow a radio, by display, the last to start asking last.
  final asks = <Object, String>{};

  FlexScopeFollower(this.host, {required this.onChanged, this.release = const Duration(seconds: 30), this.openRetry = const Duration(seconds: 30)});

  /// The slice following, null before one is taken.
  String? get slice => _slice;
  String? _slice;

  /// The radio had no slice to give: none of HaLo's was free, and it would open no other.
  bool get noSlice => _noSlice;
  bool _noSlice = false;

  /// With [noSlice]: the radio said it has none left, rather than refusing or failing to open one.
  bool get radioFull => _radioFull;
  bool _radioFull = false;

  bool _opened = false, _opening = false, _disposed = false;

  /// [_openWait]: after the radio opened no slice. [_connectWait]: after a connect of [slice], so a
  /// slice whose connect failed is tried again, at that pace, rather than at every change.
  Timer? _openWait, _connectWait;

  /// [_mutedHere]: muted by this, so its mute is owed back, as [_mutedBefore] had it. [_muteSent]:
  /// on the connection it has now. A slice that drops comes back as the radio kept it, which may
  /// be unmuted and elsewhere, so both the mute and the dial are sent again.
  bool _mutedHere = false, _muteSent = false;
  bool? _mutedBefore;
  double? _tunedHz;
  Timer? _releasing;

  /// Whether this has nothing left to do: no ask, no slice, none coming, no wait to keep.
  bool get idle => asks.isEmpty && _slice == null && !_opening && _openWait == null;

  /// Follows [dialHz] with a slice, taking one first; null lets the slice
  /// go after [release], so a display hidden and shown again, or a radio
  /// dropping for a moment, keeps it.
  void settle(double? dialHz) {
    if (_disposed) return;
    if (dialHz == null) {
      if (_slice != null) _releasing ??= Timer(release, _letGo);
      return;
    }
    _releasing?.cancel();
    _releasing = null;
    if (_slice case final id? when !host.stillFree(id)) _letGo();
    if (_slice == null) _take();
    final id = _slice;
    if (id == null) return;
    if (!host.ready(id)) {
      _muteSent = false;
      _tunedHz = null;
      if (host.reconnectable(id) && _connectWait == null) {
        host.connect(id);
        _connectWait = Timer(openRetry, () {
          _connectWait = null;
          onChanged();
        });
      }
      return;
    }
    if (!_muteSent) {
      if (!_mutedHere) _mutedBefore = host.takeOwedMute(id) ?? host.muted(id);
      host.setMuted(id, true);
      _mutedHere = _muteSent = true;
    }
    if (_tunedHz != dialHz) {
      host.tune(id, dialHz);
      _tunedHz = dialHz;
    }
  }

  void _take() {
    // The slice being opened is a free slice of the station's before the open answers: taken then
    // as one found, it would never be closed, or be closed under its own follower.
    if (_opening) return;
    // Free by [FlexFollowHost.stillFree] alone: a second rule for which slices are free, out of step
    // with it, would have one let go and taken straight back, again at every change.
    final free = host.ownSlices().where((own) => host.stillFree(own.id)).toList()..sort((a, b) => b.letter.compareTo(a.letter));
    if (free.isNotEmpty) {
      _follow(free.first.id, opened: false);
      return;
    }
    if (_openWait != null) return;
    if (host.slicesLeft() == 0) {
      _radioFull = true;
      _setNoSlice(true);
      return;
    }
    _radioFull = false;
    _opening = true;
    unawaited(_open());
  }

  Future<void> _open() async {
    String? id;
    try {
      id = await host.openSlice();
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:flex-follow-open');
    }
    _opening = false;
    if (_disposed) {
      // Kept, it would hold one of the few slices the radio has.
      if (id != null) unawaited(host.closeSlice(id));
      return;
    }
    if (id == null) {
      _openWait = Timer(openRetry, () {
        _openWait = null;
        onChanged();
      });
      _setNoSlice(true);
      return;
    }
    _follow(id, opened: true);
  }

  void _follow(String id, {required bool opened}) {
    _slice = id;
    _opened = opened;
    _mutedHere = _muteSent = false;
    _mutedBefore = null;
    _tunedHz = null;
    _noSlice = _radioFull = false;
    _connectWait?.cancel();
    _connectWait = null;
    onChanged();
  }

  void _setNoSlice(bool value) {
    if (_noSlice == value) return;
    _noSlice = value;
    onChanged();
  }

  /// Hands the slice back with the mute it had, and closes it if it opened it, unless [close] is
  /// false or a set logs on it now. Unmuted first: a close the radio does not take leaves it open,
  /// and then it is one of the station's slices like any other.
  void _letGo({bool close = true}) {
    _releasing?.cancel();
    _connectWait?.cancel();
    _releasing = _connectWait = null;
    final id = _slice;
    if (id == null) return;
    _slice = null;
    if (_mutedHere) {
      if (host.ready(id)) {
        host.setMuted(id, _mutedBefore ?? false);
      } else {
        host.oweMute(id, _mutedBefore ?? false);
      }
    }
    if (_opened && close && host.stillFree(id)) unawaited(host.closeSlice(id));
    _opened = _mutedHere = _muteSent = false;
    onChanged();
  }

  /// Hands the slice back now, as the station closes or the Flex is no longer a scope. Never closed
  /// here: the connection it would go over is closing too, and a close that fails leaves it open
  /// and muted, kept at the next launch as one found. Unmuted and left open, it is the first one
  /// taken next time.
  void dispose() {
    if (_disposed) return;
    _openWait?.cancel();
    _openWait = null;
    _letGo(close: false);
    _disposed = true;
  }
}

/// The key of the scope a Flex offers for another radio's band, `<flex>/scope:follow`: drawn with
/// whichever of its slices follows that radio, and so no scope of any one slice's.
const flexFollowScopeKey = 'follow';

extension CatServiceFlexFollow on CatService {
  static final _followersOf = Expando<Map<String, FlexScopeFollower>>();
  static final _settlingOf = Expando<bool>();
  static final _handedBackOf = Expando<bool>();
  static final _removingOf = Expando<Set<String>>();
  static final _owedMutesOf = Expando<Map<String, bool>>();

  /// The Flexes being removed, by device: their follow scopes count as none meanwhile.
  Set<String> get _flexRemoving => _removingOf[this] ??= {};

  /// Mutes owed to slices let go while they could not be told ([FlexFollowHost.oweMute]).
  Map<String, bool> get _flexOwedMutes => _owedMutesOf[this] ??= {};

  /// The followers by their scope, each made the first time its scope is asked for or picked.
  Map<String, FlexScopeFollower> get _flexFollowers => _followersOf[this] ??= {};

  /// The scope the Flex [deviceId] offers for another radio's band.
  String flexFollowScopeOf(String deviceId) => CapabilityAddress(deviceId, kCapabilityScope, key: flexFollowScopeKey).toString();

  /// The Flex whose follow scope [scope] is, by its device's id; null for any other id.
  String? _flexFollowDevice(String scope) => switch (CapabilityAddress.parse(scope)) {
    CapabilityAddress(:final device, kind: kCapabilityScope, key: flexFollowScopeKey, port: null)
        when deviceEntryFor(device) == device && _nodes[device] != null && _isFlex(_nodes[device]!) && !_flexRemoving.contains(device) =>
      device,
    _ => null,
  };

  bool isFlexFollowScope(String scope) => _flexFollowDevice(scope) != null;

  /// Each Flex's follow scope, by its device's name: a scope for another radio's band.
  List<({String scope, String device, String label})> flexFollowScopes() => [
    for (final node in _nodes.values)
      if (_isFlex(node) && deviceEntryFor(node.uuid) == node.uuid) (scope: flexFollowScopeOf(node.uuid), device: node.uuid, label: displayNameFor(node)),
  ];

  /// The scopes a position may pick for radio [radioUuid]'s band, [radio] naming it as
  /// [designatedFor] does (null for set A's): the SDRs, and each Flex's follow scope by its name.
  /// Never set A's pick for set B, since a scope follows one radio's dial, nor a Flex for one of its
  /// own slices, which has a scope of its own.
  ({List<EquipmentNode> sdrs, List<({String value, String label})> flexes}) scopePicksFor(String radioUuid, {String? radio}) {
    final setAs = radio == null ? null : designatedFor(kCapabilityScope);
    return (
      sdrs: [
        for (final node in _nodes.values)
          if (typeFor(node)?.category == kCategorySdr && node.uuid != setAs) node,
      ],
      flexes: [
        for (final flex in flexFollowScopes())
          if (flex.scope != setAs && flex.device != deviceEntryFor(radioUuid)) (value: flex.scope, label: flex.label),
      ],
    );
  }

  /// The slice drawing [scope] for its radio now; null before one is taken.
  String? _flexFollowSlice(String scope) => _flexFollowers[scope]?.slice;

  /// The displays' asks of [scope] ([followSdr]), its follower made for them when [create].
  Map<Object, String>? _flexFollowAsks(String scope, {bool create = false}) =>
      (create && isFlexFollowScope(scope) ? _flexFollowerFor(scope) : _flexFollowers[scope])?.asks;

  FlexScopeFollower _flexFollowerFor(String scope) => _flexFollowers.putIfAbsent(
    scope,
    () => FlexScopeFollower(
      _FlexStation(this, _flexFollowDevice(scope)!, scope),
      onChanged: () {
        if (!_disposed) _changed();
      },
    ),
  );

  /// Whether HaLo's slice [id] is connected and the radio has said which slice it is.
  bool _flexSliceReady(String id) => stateFor(id).status == EquipmentStatus.connected && (_flexStationSession(id)?.slice ?? -1) >= 0;

  /// The radio logging set A or B works, by uuid, where it is a local one.
  bool _flexSetRadio(String uuid) => [kSetA, kSetB].any(
    (set) => switch (_positions.radioOf(set)) {
      LocalRadio(uuid: final radio) => radio == uuid,
      _ => false,
    },
  );

  /// The Flex follow scopes the radios sets A and B work picked. A position of a radio no set works
  /// is kept for when one does again, and holding a slice for it would keep one muted for nothing.
  List<String> _flexFollowsPicked() => [
    for (final set in [kSetA, kSetB])
      if (_positions.positionOfSet(set)?.slots[kCapabilityScope] case final scope? when isFlexFollowScope(scope)) scope,
  ];

  /// Each Flex follow scope a set's radio picked or a display asked for, given its radio's dial while
  /// that radio is connected and SDR receivers are on, and let go otherwise. Run once the change in
  /// hand has been told: a display's build can be what asked, and a slice taken writes state every
  /// listener hears. What was picked is read then, not now: a pick told in the same turn as this
  /// call would otherwise wait for a change after it.
  void _scheduleFlexFollows() {
    if (_disposed || (_settlingOf[this] ?? false) || (_handedBackOf[this] ?? false)) return;
    if (_flexFollowers.isEmpty && _flexFollowsPicked().isEmpty) return;
    _settlingOf[this] = true;
    scheduleMicrotask(() {
      _settlingOf[this] = false;
      if (_disposed) return;
      final on = _settings.experimentEnabled('fall') /* stored key, see experiments.yaml */;
      final picked = _flexFollowsPicked();
      final following = {for (final follower in _flexFollowers.values) ?follower.slice};
      for (final MapEntry<String, bool>(key: id, value: muted) in [..._flexOwedMutes.entries]) {
        if (!_nodes.containsKey(id)) {
          _flexOwedMutes.remove(id);
        } else if (!following.contains(id) && _flexSliceReady(id)) {
          _flexOwedMutes.remove(id);
          setNodeReceiveLevel(id, muted: muted);
        }
      }
      for (final scope in {...picked, ..._flexFollowers.keys}) {
        if (!isFlexFollowScope(scope)) {
          _flexFollowers.remove(scope)?.dispose();
          continue;
        }
        final follower = _flexFollowerFor(scope);
        final wanted = on && (follower.asks.isNotEmpty || picked.contains(scope));
        follower.settle(wanted ? _linkedVfoHz(scope) : null);
        if (follower.idle && !picked.contains(scope)) _flexFollowers.remove(scope);
      }
    });
  }

  /// Hands every follower's slice back, unmuted, and takes none again: as the app quits, while the
  /// connections are still there to say so. Taken again as the radios go down one by one, a slice
  /// would be muted after it was handed back.
  void _handBackFlexFollows() {
    _handedBackOf[this] = true;
    for (final follower in _flexFollowers.values) {
      follower.dispose();
    }
    _flexFollowers.clear();
  }

  /// Why radio [radioUuid]'s panes draw nothing: set A's or B's radio, it picked a Flex as its scope,
  /// and no slice follows it, or the one that does failed. Null otherwise, and for a radio no set
  /// works, whose pick holds no slice and which keeps its own scope. A picked SDR that failed is the
  /// picture the operator chose, and says why rather than fall back; so does a Flex.
  String? flexPickProblem(String radioUuid) {
    final picked = designatedFor(kCapabilityScope, radio: radioUuid);
    if (picked == null || !isFlexFollowScope(picked) || !_flexSetRadio(radioUuid)) return null;
    if (_flexFollowSlice(picked) != null && linkedRadioFor(picked) != radioUuid) return null;
    return flexFollowProblem(picked);
  }

  /// Whether [radio] is one of the slices of the Flex whose follow scope [scope] is: drawn through it,
  /// it could be the very slice taken to follow it.
  bool isFlexOwnSlice(String scope, String? radio) => radio != null && isFlexFollowScope(scope) && deviceEntryFor(radio) == _flexFollowDevice(scope);

  /// Runs [removal] of the Flex [device] with its follow scope counting as none: taken apart entry
  /// by entry, it would otherwise have its follower take each free slice as the one before goes,
  /// and open one at the end, an entry the removal never sees. Handed back first, unmuted, while
  /// its connections are there to say so.
  Future<void> _whileFlexRemoving(String device, Future<void> Function() removal) async {
    final scope = flexFollowScopeOf(device);
    _flexRemoving.add(device);
    _flexFollowers.remove(scope)?.dispose();
    try {
      await removal();
    } finally {
      _flexRemoving.remove(device);
    }
  }

  /// Why a Flex's follow [scope] has no slice drawing, said as the operator would act on it: the
  /// Flex not connected, its slice failing to connect, no slice to give, or one on its way.
  String? flexFollowProblem(String scope) {
    final st = t.settings.station;
    final slice = _flexFollowSlice(scope);
    if (slice != null) {
      final state = stateFor(slice);
      return state.status == EquipmentStatus.error ? state.error ?? st.spectrumFlexNotConnected : null;
    }
    final follower = _flexFollowers[scope];
    if (follower == null || !follower.noSlice) return st.spectrumWaiting;
    if (follower.radioFull) return st.spectrumFlexNoSlice;
    final device = _flexFollowDevice(scope);
    if (device == null) return st.spectrumScopeUnavailable;
    final entries = entriesOf(device);
    if (_flexOwnedEntries(device).any((id) => _runtimes[id]?.userDisconnected ?? false)) return st.spectrumFlexSliceDisconnected;
    if (!entries.any((id) => stateFor(id).status == EquipmentStatus.connected)) return st.spectrumFlexNotConnected;
    return st.spectrumFlexRefused;
  }
}

/// The station as a [FlexScopeFollower] sees it: the Flex [device]'s slices on HaLo's own station,
/// following for [scope].
class _FlexStation implements FlexFollowHost {
  final CatService cat;
  final String device, scope;

  _FlexStation(this.cat, this.device, this.scope);

  bool _disconnectedByOperator(String id) => cat._runtimes[id]?.userDisconnected ?? false;

  @override
  List<({String id, String letter})> ownSlices() => [
    for (final id in cat._flexOwnedEntries(device))
      if (cat._nodes[id] case final node?)
        if (cat._ownedFlexSlice(node) case final letter?) (id: id, letter: letter),
  ];

  @override
  int? slicesLeft() => cat.flexFreeSlices(device);

  /// None while the operator has Disconnected one of HaLo's slices: opening one connects HaLo's
  /// station, undoing their Disconnect.
  @override
  Future<String?> openSlice() async => ownSlices().any((own) => _disconnectedByOperator(own.id)) ? null : cat.openFlexSlice(device);

  @override
  Future<bool> closeSlice(String id) => cat.closeFlexSlice(id);

  /// Free: still there, worked by no logging set, not the radio it would follow, not one the
  /// operator Disconnected, which taking it would connect again, and not one the radio closed,
  /// which connects and never becomes a slice to tune.
  @override
  bool stillFree(String id) =>
      cat._nodes.containsKey(id) &&
      !cat._flexSetRadio(id) &&
      cat.linkedRadioFor(scope) != id &&
      !_disconnectedByOperator(id) &&
      !(cat._flexStationSession(id)?.sliceClosed ?? false);

  @override
  bool ready(String id) => cat._flexSliceReady(id);

  @override
  void oweMute(String id, bool muted) => cat._flexOwedMutes[id] = muted;

  @override
  bool? takeOwedMute(String id) => cat._flexOwedMutes.remove(id);

  @override
  bool reconnectable(String id) => switch (cat.stateFor(id).status) {
    EquipmentStatus.disconnected || EquipmentStatus.error => !_disconnectedByOperator(id),
    _ => false,
  };

  @override
  void connect(String id) => unawaited(cat.connect(id));

  @override
  bool? muted(String id) => switch (cat.connectedSession(id)) {
    final FlexRadioSession session => session.audioMuted,
    _ => null,
  };

  @override
  void setMuted(String id, bool muted) => cat.setNodeReceiveLevel(id, muted: muted);

  @override
  void tune(String id, double hz) {
    try {
      if (cat.connectedSession(id) case final TransceiverSession session) session.setFrequency(hz / 1000);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:flex-follow-tune');
    }
  }
}
