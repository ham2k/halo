// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Logical addresses (docs/design/station-model.md § 8): a capability asked for
// by its role, worked out when it is used, and the tags (§ 8.2) the by-tag form
// reads.

part of 'cat_service.dart';

/// An entry's tags, on its settings: identifiers the owner gives it, matched by
/// `tag:` addresses and never shown as its name.
const equipmentTagsConfigKey = 'tags';

/// What a tag may be: an identifier, as a scene's source name is.
final equipmentTagPattern = RegExp(r'^[A-Za-z][A-Za-z0-9_]{0,31}$');

extension CatAddresses on CatService {
  /// [uuid]'s tags, as stored: only identifiers, each once, in the order given.
  List<String> tagsOf(String uuid) => switch (nodeFor(uuid)?.config[equipmentTagsConfigKey]) {
    final List<dynamic> raw => [
      ...{
        for (final tag in raw)
          if (tag is String && equipmentTagPattern.hasMatch(tag)) tag,
      },
    ],
    _ => const [],
  };

  /// What [address] names: the entries a logical address resolves to, in the owner's order
  /// (§ 8.1), or the physical address itself, which passes through unchanged. Empty for a logical
  /// address that names nothing here (§ 8.3): nothing falls back to another capability.
  ///
  /// A bare `set` is the set the operator is in: an extension, a scene and a command have no view
  /// of their own to ask from. The receiver, the transmitter and the set's radio are one id, the
  /// one every radio call takes.
  List<String> resolveAddresses(String address) {
    if (_byOrder.firstMatch(address) case final m?) {
      // Digits past what an int holds name no n-th of anything, and must not throw in a build.
      final n = int.tryParse(m[2]!) ?? 0;
      final kind = m[1]!;
      final matching = [
        for (final node in _nodes.values)
          if (_isOfKind(node, kind)) node.uuid,
      ];
      return n >= 1 && n <= matching.length ? [matching[n - 1]] : const [];
    }
    if (address.startsWith('tag:')) {
      final tag = address.substring(4);
      return [
        for (final node in _nodes.values)
          if (tagsOf(node.uuid).contains(tag)) node.uuid,
      ];
    }
    if (_bySet.firstMatch(address) case final m?) {
      final set = m[1] ?? operatorRadio;
      if (set != kSetA && set != kSetB) return const [];
      // Set A with no radio still has a position: the "no radio" one, which can pick a key.
      final radio = set == kSetB ? radio2 : null;
      if (set == kSetB && radio == null) return const [];
      return _slot(m[2], own: set == kSetB ? radio : localRadio1, picks: (kind) => _picked(kind, radio));
    }
    if (_byPosition.firstMatch(address) case final m?) {
      final positions = _positions.all.toList();
      final n = int.tryParse(m[1]!) ?? 0;
      if (n < 1 || n > positions.length) return const [];
      final position = positions[n - 1];
      final own = switch (position.radio) {
        LocalRadio(:final uuid) => uuid,
        _ => null,
      };
      // A radio's position answers its defaults as the set's does; one with no local radio holds
      // only what was picked for it.
      return _slot(m[2], own: own, picks: (kind) => own != null ? _picked(kind, own) : position.slots[kind]);
    }
    if (address.startsWith('operator/')) {
      final picked = switch (address.substring(9)) {
        'microphone' => _positions.operatorPicks[kOperatorMicrophone],
        'headphones' => _positions.operatorPicks[kOperatorHeadphones],
        'controller' => so2rSwitch,
        'mixer' =>
          capabilitiesOf(kComputerDevice).any((c) => c.kind == kCapabilityAudioMixer) ? '${CapabilityAddress(kComputerDevice, kCapabilityAudioMixer)}' : null,
        _ => null,
      };
      return [?picked];
    }
    if (address == 'set' || address.startsWith('set:') || address.startsWith('set/') || address.startsWith('position:')) return const [];
    return [address];
  }

  /// The one entry [address] names ([resolveAddresses]): the first, where it names several, and
  /// with [category] the first of that category, so a tag on a radio and on its rotator names the
  /// rotator to a call that turns one. A physical address passes through whatever it is: the call
  /// says what is wrong with it. For [kCategorySdr], a scope that is no entry of its own (a Flex's
  /// follow scope) is one, and a position's own radio is not: its scope is no SDR to draw through.
  String? resolveAddress(String address, {String? category}) {
    final named = resolveAddresses(address);
    if (category == null || (named.length == 1 && named.single == address)) return named.firstOrNull;
    return named.firstWhereOrNull((id) {
      final node = nodeFor(id);
      return node == null ? category == kCategorySdr : typeFor(node)?.category == category;
    });
  }

  /// Sets [uuid]'s own tags, and nothing else of it: a label, which no connection is made with.
  Future<void> setTags(String uuid, List<String> tags) async {
    final node = _nodes[uuid];
    if (node == null) return;
    final kept = [
      ...{
        for (final tag in tags)
          if (equipmentTagPattern.hasMatch(tag)) tag,
      },
    ];
    if (listEquals(kept, tagsOf(uuid))) return;
    _nodes[uuid] = node.copyWith(config: {...node.config, equipmentTagsConfigKey: kept});
    await _save();
    _changed();
  }

  /// [kind]'s pick for the position of [radio] (radio1's for null), its antennas the ones it is on
  /// now: the switches moved by hand, or by another extension, outrank the pick.
  String? _picked(String kind, String? radio) => switch (kind) {
    kCategoryAntenna => antennaInUse(radio: radio),
    kSlotReceiveAntenna => receiveAntennaInUse(radio: radio),
    kCategoryRotator => rotatorInUse(radio: radio),
    _ => designatedFor(kind, radio: radio),
  };

  /// A slot of a position whose radio is [own], its picks read through [picks].
  List<String> _slot(String? slot, {required String? own, required String? Function(String kind) picks}) {
    final picked = switch (slot) {
      null || 'rx' || 'tx' => own,
      'rx2' => picks(kSlotSecondReceiver),
      'scope' => own == null ? null : picks(kCapabilityScope) ?? own,
      'key' => picks(kCategoryKey),
      'antenna' || 'tx/antenna' => picks(kCategoryAntenna),
      // Received apart only where the radio does; otherwise on the antenna it transmits on.
      'rx/antenna' => picks(kSlotReceiveAntenna) ?? picks(kCategoryAntenna),
      'rxAudio' => picks(kSlotReceiveAudio),
      'txAudio' => picks(kSlotTransmitAudio),
      'rotator' => picks(kCategoryRotator),
      _ => null,
    };
    return [?picked];
  }

  /// Whether [node] is a `kind#n` of [kind]: by what the entry is, its category (`rotator`,
  /// `amplifier`, `antenna`, `keyer`), with `radio` for a transceiver, `switch` for an antenna
  /// switch and `scope` for an SDR. Never by what it offers: a radio offers a switch for its own
  /// jacks and a keyer for its CAT keying, and would count as the first of either.
  bool _isOfKind(EquipmentNode node, String kind) =>
      typeFor(node)?.category ==
      switch (kind) {
        'radio' => kCategoryTransceiver,
        'switch' => kCategoryAntennaSwitch,
        'scope' => kCategorySdr,
        _ => kind,
      };

  static final _byOrder = RegExp(r'^([A-Za-z][A-Za-z0-9]*)#(\d+)$');
  static final _bySet = RegExp(r'^set(?::([A-Za-z]))?(?:/(.+))?$');
  static final _byPosition = RegExp(r'^position:(\d+)(?:/(.+))?$');
}
