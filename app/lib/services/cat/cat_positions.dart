// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The antenna and key picked for each radio, kept as that radio's position
// (docs/design/station-model.md § 5; the stored shape is
// station_positions.dart).

part of 'cat_service.dart';

mixin _Positions on _So2rAudio {
  StationPositions get _positions;
  MainVfo? get _radio1;
  Map<String, EquipmentNode> get _nodes;
  EquipmentRegistry get registry;

  /// The position whose picks [designatedFor] and [setDesignated] are
  /// talking about: [radio]'s, a local transceiver's uuid, or radio1's.
  ///
  /// Per radio because that is what an antenna and a key are physically
  /// attached to. A shack whose second rig runs a different wire and its own
  /// paddle states that once; switching radio1 restores what that radio was
  /// last set to, and switching back restores the first one's.
  MainVfo? _ownerOf(String? radio) => radio == null ? _radio1 : LocalRadio(radio);

  /// [category]'s pick for [radio] — a local transceiver's uuid, SO2R's
  /// Radio B being the one caller that names one — or for radio1.
  ///
  /// Never one key for both SO2R radios, but a keyer the box routes
  /// ([keyServesBothSets]): a key keys one message at a time, and only the
  /// box can send each set's to that set's radio. Nor one SDR as both
  /// radios' scope: it follows one dial, and the other radio would draw the
  /// wrong band under its own. Radio B's answers None while it is radio1's,
  /// which a change of radio1 can make it, restoring that radio's own picks.
  @override
  String? designatedFor(String category, {String? radio}) {
    final pick = _pickFor(category, radio);
    if (_oneSetAtATime(category) &&
        radio != null &&
        radio == radio2 &&
        pick != null &&
        pick == _pickFor(category, null) &&
        !(category == kCategoryKey && keyServesBothSets(pick))) {
      return null;
    }
    return pick;
  }

  /// Whether both SO2R sets key through one key ([keyServesBothSets]).
  @override
  bool get keyInUseShared {
    final b = radio2, key = designatedFor(kCategoryKey);
    return b != null && key != null && designatedFor(kCategoryKey, radio: b) == key;
  }

  @override
  bool get keyInUseUnrouted => keyInUseShared && _so2rSwitchSession == null;

  /// Radio B's pick of radio1's key, once no box sends that key to either
  /// radio. Left stored, it would surface as Radio B's key the moment radio1
  /// picks another, keying through a keyer wired to radio1.
  @override
  void _dropUnservedSharedKey() {
    final b = _radio2;
    if (b == null) return;
    final slots = _positions.slotsOf(LocalRadio(b));
    final key = slots?[kCategoryKey];
    if (key != null && key == _pickFor(kCategoryKey, null) && !keyServesBothSets(key)) _positions.slotsFor(LocalRadio(b))[kCategoryKey] = null;
  }

  /// Whether [uuid], a key in use, may key for both SO2R sets: a keyer of its
  /// own while an OTRSP box is the switcher. Its output goes into the box,
  /// which sends it to the radio whose transmit focus it has
  /// ([_transmitFocusTo]). A radio's own keyer keys that radio and no other.
  @override
  bool keyServesBothSets(String uuid) {
    final node = _so2rSwitchNode == null ? null : nodeFor(uuid);
    return node != null && typeFor(node)?.category == kCategoryKeyer;
  }

  /// What one SO2R set at a time may have: see [designatedFor].
  static bool _oneSetAtATime(String category) => category == kCategoryKey || category == kCapabilityScope;

  String? _pickFor(String category, String? radio) {
    final picks = _positions.slotsOf(_ownerOf(radio));
    if (picks != null && picks.containsKey(category)) return picks[category];
    return _defaultDesignation(category, radio ?? _localRadio1);
  }

  /// What a radio that has never been asked keys through: itself, when its
  /// own CAT can key. Computed rather than written, so it follows the radio
  /// without an operator ever confirming it — and only a default, which is
  /// what [setDesignated]'s stored entry then outranks, None included.
  ///
  /// Antennas have no equivalent: nothing about a radio says which wire is
  /// on it. Neither does a peer's radio, whose keying is the other device's
  /// key in use — that default is [peerKeyIsInUse] rather than an answer
  /// here, because what keys there is not a node of this station to name.
  String? _defaultDesignation(String category, String? uuid) {
    if (category != kCategoryKey) return null;
    if (uuid == null) return null;
    final node = _nodes[uuid];
    if (node == null) return null;
    return _radioKeysCw(node) ? uuid : null;
  }

  /// Whether [node]'s CAT keys CW — the driver's answer for THIS node's
  /// merged config, since on a generic entry that is a per-node fact.
  bool _radioKeysCw(EquipmentNode node) {
    final type = registry.typeFor(node.typeKey);
    return type != null && type.driver.canKeyCwWith(type.driverConfig(node.config));
  }

  bool isDesignated(String category, String uuid) => designatedFor(category) == uuid;

  /// Writes a pick for the radio in use without saving or notifying — the
  /// shared half of [setDesignated] and the rules [addNode] applies.
  void _designateNow(String category, String? uuid) => _positions.slotsFor(_radio1)[category] = uuid;

  /// Picks [uuid] as [category] for [radio] — see [designatedFor].
  @override
  Future<void> setDesignated(String category, String? uuid, {String? radio}) async {
    final owner = _ownerOf(radio);
    final previousUuid = designatedFor(category, radio: radio);
    // An ANSWER is stored even when it matches the default it replaces:
    // "nothing chosen" and "chose None" resolve alike right now but are not
    // the same state, and the difference decides whether a default can take
    // over later — a peer radio whose operator said None keys nothing, and
    // one whose operator said nothing keys through that peer.
    final answered = _positions.slotsOf(owner)?.containsKey(category) ?? false;
    if (answered && previousUuid == uuid) {
      // A pick the switches are not on, after a refusal or with a switch disconnected, is sent again.
      if (category == kCategoryAntenna || category == kSlotReceiveAntenna) _radioPicked(null);
      return;
    }
    // One key, and one SDR scope, per SO2R radio, but a keyer the box
    // routes: Radio B is refused radio1's, and radio1 taking Radio B's
    // leaves Radio B with None.
    final b = radio2;
    final exclusive = _oneSetAtATime(category) && uuid != null && b != null && !(category == kCategoryKey && keyServesBothSets(uuid));
    if (exclusive && radio == b && uuid == designatedFor(category)) return;
    final takesB = exclusive && radio == null && uuid == designatedFor(category, radio: b);
    // Only a real CHANGE of the key IN USE owes the outgoing one anything. A
    // dropdown reports the already-selected item being tapped, and abandoning
    // the message going out because the operator re-picked the key that is
    // keying it would stop a CQ mid-word — and under SO2R the radio being
    // edited may not be the one keying at all.
    _withKeyInUseTidied(() {
      _positions.slotsFor(owner)[category] = uuid;
      if (takesB) _positions.slotsFor(LocalRadio(b))[category] = null;
    });
    await _save();
    notifyListeners();
    _radioPicked(null);
  }

  /// Where [radio]'s position plays its phone messages from — a local transceiver's uuid, or
  /// radio1's — as [designatedFor] reads a pick: each radio's its own, so a FLEX alone and its
  /// second slice as Radio B each keep theirs (audio.md § 11.4). The radio's own memories until
  /// the operator picks otherwise: they are what a radio that has them played before this app
  /// could play anything.
  VoiceKeyingSource voiceSourceFor({String? radio}) {
    final stored = _positions.slotsOf(_ownerOf(radio))?[kSlotVoiceSource];
    return VoiceKeyingSource.values.firstWhereOrNull((source) => source.name == stored) ?? VoiceKeyingSource.radio;
  }

  /// [uuid]'s Data answer (audio.md § 11.3): true for modems on this computer, false for none,
  /// null where it was never answered, which reads the radio while it is heard (modems.md § 7).
  bool? dataAnswer(String uuid) => switch (_positions.slotsOf(LocalRadio(uuid))?[kSlotData]) {
    kDataOn => true,
    kDataOff => false,
    _ => null,
  };

  /// Radio1's ([voiceSourceFor]), as its keyer reads it.
  @override
  VoiceKeyingSource get voiceSource => voiceSourceFor();

  @override
  Future<void> setVoiceSource(VoiceKeyingSource source) => setVoiceSourceFor(source);

  /// Stores [source] as [radio]'s, as [voiceSourceFor] reads it.
  Future<void> setVoiceSourceFor(VoiceKeyingSource source, {String? radio}) async {
    _positions.slotsFor(_ownerOf(radio))[kSlotVoiceSource] = source.name;
    await _save();
    notifyListeners();
  }
}
