// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The station's wiring, and the antenna each set is on through it (docs/design/station-model.md
// § 7, docs/design/cat.md § The antenna graph): the "fed by" edges as stored, the switches, a
// radio's own jacks and an amplifier's antenna ports as they say they are now, the route to a picked antenna set, and the antenna
// read back from the switches.

part of 'cat_service.dart';

/// The station blob's key for its wiring.
const _wiringKey = 'wiring';

/// The station's wiring at one moment: its edges and rotations, for putting back.
typedef StationWiring = ({List<WiringEdge> edges, Map<String, String> rotations});

/// The station blob's key for the jacks each radio last named, by its device entry.
const _jacksKey = 'radioJacks';

/// The station blob's key for the rotator turning each antenna, by the antenna.
const _rotationsKey = 'rotations';

/// A rotator's editor field listing the antennas it turns: the station's, taken out of the
/// rotator's config on save, as the Wiring fields are.
const rotatorAntennasConfigKey = 'turnsAntennas';

/// An antenna's editor field naming the rotator it is on, the other end of
/// [rotatorAntennasConfigKey]: empty for none. Taken out of the antenna's config on save.
const antennaRotatorConfigKey = 'turnedBy';

/// How long a route sent waits for the switches to say they moved before what they say is read as
/// the operator's: until then, the old position they report is the route still on its way.
const _antennaRouteWait = Duration(seconds: 5);

/// A route asked of the switches: the antennas wanted for transmit and for receive (null for one
/// not routed), and until when the switches may still be on their way, in [realNowMillis]; null
/// while held for a transmission to end.
typedef _AntennaRoute = ({String? tx, String? rx, int? until});

/// A route the switches did not take: the antenna asked for, and the one still connected.
typedef AntennaRouteRefused = ({String wanted, String? connected});

extension CatAntennas on CatService {
  static final _wiringOf = Expando<List<WiringEdge>>();
  static final _routingOf = Expando<Map<String, _AntennaRoute>>();
  static final _refusedOf = Expando<StreamController<AntennaRouteRefused>>();
  static final _routeWaitOf = Expando<Timer>();
  static final _switchesInUseOf = Expando<Set<String>>();
  static final _wiringRoutedOf = Expando<List<WiringEdge>>();
  static final _jacksNamedOf = Expando<Map<String, List<String>>>();
  static final _rotationsOf = Expando<Map<String, String>>();
  static final _broughtUpOf = Expando<Set<String>>();

  List<WiringEdge> get _wiring => _wiringOf[this] ??= [];

  /// The jacks each radio named when last connected, by device entry: what its Wiring fields and
  /// the other switches' "goes to" lists offer while it is not.
  Map<String, List<String>> get _jacksNamed => _jacksNamedOf[this] ??= {};

  /// The rotator turning each antenna, by the antenna: one per antenna, as one mast turns once.
  Map<String, String> get _rotations => _rotationsOf[this] ??= {};

  /// Routes sent or waiting, by radio.
  Map<String, _AntennaRoute> get _antennaRouting => _routingOf[this] ??= {};

  /// Ends what routing leaves running, with the service.
  void _disposeAntennaRouting() {
    _routeWaitOf[this]?.cancel();
    unawaited(_refused.close());
  }

  StreamController<AntennaRouteRefused> get _refused => _refusedOf[this] ??= StreamController.broadcast();

  /// Each route the switches did not take once its wait was over. What they stayed on is the
  /// set's antenna then, as a hand move would make it; this is how the operator hears the switch
  /// did not do what they asked.
  Stream<AntennaRouteRefused> get antennaRoutesRefused => _refused.stream;

  void _loadWiring(Map<String, dynamic> stored) {
    _wiring
      ..clear()
      ..addAll([
        if (stored[_wiringKey] case final List<dynamic> list)
          for (final json in list) ?WiringEdge.fromJson(json),
      ]);
    _jacksNamed
      ..clear()
      ..addAll({
        if (stored[_jacksKey] case final Map<dynamic, dynamic> named)
          for (final MapEntry(:key, :value) in named.entries)
            if (value is List) '$key': [for (final jack in value) '$jack'],
      });
    _rotations
      ..clear()
      ..addAll({
        if (stored[_rotationsKey] case final Map<dynamic, dynamic> turned)
          for (final MapEntry(:key, :value) in turned.entries)
            // An entry naming equipment that did not load names nothing, and would keep the
            // station from ever falling back to its first rotator.
            if (value is String && _nodes.containsKey('$key') && _nodes.containsKey(value)) '$key': value,
      });
    // Wiring fields stored as a switch's own config are edges, read in here and gone from it.
    for (final node in [..._nodes.values]) {
      if (_inputsOf(node) == null || !node.config.keys.any(_isWiringFormKey)) continue;
      _nodes[node.uuid] = _takeWiring(node, moves: false);
    }
  }

  /// The wiring as it is, for [_restoreWiring] to put back.
  StationWiring _wiringSnapshot() => (edges: [..._wiring], rotations: {..._rotations});

  /// The wiring as it stands, for [removeAdded] to put back.
  StationWiring get wiringNow => _wiringSnapshot();

  /// Removes [uuid], a device just added and backed out of, and puts the wiring back as it was
  /// [before] it: its editor saves as it is edited, and a save moves other devices' edges and
  /// rotations onto it (a jack it now feeds, an antenna it now turns), which removing it alone
  /// would leave unwired rather than as they were. Put back first, so the removal's save keeps it.
  Future<void> removeAdded(String uuid, StationWiring before) {
    _restoreWiring(before);
    return removeNode(uuid);
  }

  /// Puts back the wiring an edit that failed to save had changed.
  void _restoreWiring(StationWiring saved) {
    _wiring
      ..clear()
      ..addAll(saved.edges);
    _rotations
      ..clear()
      ..addAll(saved.rotations);
  }

  /// The station blob's wiring entries, none while there is nothing to keep.
  Map<String, Object> _wiringBlob() => {
    if (_wiring.isNotEmpty) _wiringKey: [for (final edge in _wiring) edge.toJson()],
    if (_jacksNamed.isNotEmpty) _jacksKey: _jacksNamed,
    if (_rotations.isNotEmpty) _rotationsKey: _rotations,
  };

  /// Forgets the edges at [node], which is leaving the station: left, an antenna removed would be
  /// read back as the one in use, and a switch removed would stand on routes nothing can set.
  void _forgetWiringOf(EquipmentNode node) {
    _jacksNamed.remove(node.uuid);
    _rotations.removeWhere((antenna, rotator) => antenna == node.uuid || rotator == node.uuid);
    final inputs = _inputsOf(node);
    _wiring.removeWhere(
      (edge) =>
          (edge.fedBy.isDevice && edge.fedBy.device == node.uuid) || (inputs != null && (edge.port.capability == inputs || edge.fedBy.capability == inputs)),
    );
  }

  /// `<device>/switch:<key>` for an antenna switch, the address its ports' edges are stored
  /// against; null for anything else.
  CapabilityAddress? _switchAddressOf(EquipmentNode node) {
    final type = typeFor(node);
    if (type == null || type.category != kCategoryAntennaSwitch) return null;
    if (CapabilityAddress.parse(_capabilityIdOf(node) ?? '') case final address? when address.kind == kCapabilitySwitch) return address;
    return CapabilityAddress(node.uuid, kCapabilitySwitch, key: type.driver.offerKeyWith(type.driverConfig(node.config)));
  }

  /// `<device>/switch:amp` for an amplifier with antenna ports of its own, the address its ports'
  /// edges are stored against; null for anything else. Read through, never set: the amplifier picks
  /// its antenna by its own band memory and its own keys (§ Amplifiers, "Keys, not settings").
  CapabilityAddress? _amplifierAddressOf(EquipmentNode node) {
    final type = typeFor(node);
    if (type == null || type.category != kCategoryAmplifier || type.driver.antennaPortCount < 1) return null;
    return CapabilityAddress(node.uuid, kCapabilitySwitch, key: amplifierSwitchKey);
  }

  /// [node]'s antenna ports in the wiring, a switch's or an amplifier's; null for anything else.
  CapabilityAddress? _portsAddressOf(EquipmentNode node) => _switchAddressOf(node) ?? _amplifierAddressOf(node);

  /// [node]'s amplifier as the graph reads it: its selected input on the antenna it transmits on,
  /// and on its receive antenna where it has one apart. Nothing while it says nothing, as when off.
  SwitchView _amplifierView(EquipmentNode node, CapabilityAddress address) {
    final status = stateFor(node.uuid).amplifier;
    if (status == null) return SwitchView(address, settable: false, readOnly: true);
    final input = '${status.input}';
    return SwitchView(
      address,
      routes: {input: status.antenna?.toString()},
      receiveRoutes: {input: status.receiveAntenna?.toString()},
      settable: false,
      readOnly: true,
    );
  }

  /// A radio's own jacks, which every receiver of the radio shares: a Flex's slices pick among
  /// one radio's ANT1 and ANT2.
  CapabilityAddress _jacksOf(String radio) => CapabilityAddress(deviceEntryFor(radio), kCapabilitySwitch, key: radioSwitchKey);

  bool _isRadio(EquipmentNode node) => typeFor(node)?.category == kCategoryTransceiver;

  /// [radio]'s jacks as the graph reads them, where [radio] says it is now. One that names no
  /// jacks has the one the operator wired, for good.
  SwitchView _jackView(String radio) {
    final address = _jacksOf(radio);
    final antennas = _jacksReported(radio);
    if (antennas == null) {
      final wired = {
        for (final edge in _wiring)
          if (edge.port.capability == address) edge.port.port!,
      };
      final only = wired.length == 1 ? wired.single : null;
      return SwitchView(address, routes: {kCapabilityTransmitter: only, kCapabilityReceiver: only}, settable: false);
    }
    final tx = antennas.txPorts.isEmpty ? antennas.rxPorts : antennas.txPorts;
    return SwitchView(
      address,
      routes: {kCapabilityTransmitter: antennas.tx ?? antennas.rx, kCapabilityReceiver: antennas.rx ?? antennas.tx},
      reach: {kCapabilityTransmitter: tx.toSet(), kCapabilityReceiver: antennas.rxPorts.toSet()},
      settable: connectedSession(radio) is RadioAntennaSession,
    );
  }

  AntennaGraph _graphFor(String radio) => AntennaGraph(_wiring, [
    _jackView(radio),
    for (final node in _nodes.values)
      if (_switchAddressOf(node) case final address?)
        SwitchView(
          address,
          routes: {for (final port in stateFor(node.uuid).switchPorts) port.key: port.selectedAntennaKey},
          settable: connectedSession(node.uuid) is AntennaSwitchSession,
        )
      else if (_amplifierAddressOf(node) case final address?)
        _amplifierView(node, address),
  ]);

  /// The antenna the set whose radio is [radio] (radio1's for null, as [designatedFor] reads it)
  /// is on: read through the wiring from the switches and the radio's jacks as they are now,
  /// where the wiring reaches that radio and they say; the set's pick otherwise.
  String? antennaInUse({String? radio}) {
    final uuid = radio ?? _localRadio1;
    final pick = designatedFor(kCategoryAntenna, radio: radio);
    if (uuid == null) return pick;
    final graph = _graphFor(uuid);
    final jacks = _jacksOf(uuid);
    if (!graph.describes(jacks)) return pick;
    return graph.antennaAt(jacks, kCapabilityTransmitter) ?? pick;
  }

  /// The amplifier the set whose radio is [radio] transmits through now, by its node, and the
  /// input it is on: the first on the way, whether it answers or not. Null where the wiring has
  /// none there.
  ({String uuid, String input})? amplifierFedBy({String? radio}) {
    final uuid = radio ?? _localRadio1;
    if (uuid == null) return null;
    for (final at in _graphFor(uuid).outputsFrom(_jacksOf(uuid), kCapabilityTransmitter)) {
      if (at.address.key != amplifierSwitchKey) continue;
      for (final node in _nodes.values) {
        if (_amplifierAddressOf(node) == at.address) return (uuid: node.uuid, input: at.output);
      }
    }
    return null;
  }

  /// The antennas the wiring connects [radio] to, or null while it says nothing of that radio.
  Set<String>? antennasReachable({String? radio}) {
    final uuid = radio ?? _localRadio1;
    if (uuid == null) return null;
    final graph = _graphFor(uuid);
    final jacks = _jacksOf(uuid);
    return graph.describes(jacks) ? graph.reachable(jacks, kCapabilityTransmitter) : null;
  }

  /// Whether [uuid] picks its receive antenna apart from its transmit one ([RadioAntennas.separate]):
  /// only there is a receive antenna routed on its own. On any other radio one jack serves both,
  /// and a receive route would move transmit with it.
  bool _receivesApart(String uuid) => _jacksReported(uuid)?.separate ?? false;

  /// What [radio]'s device says of its jacks, on whichever of its entries says it: a Flex reports
  /// them on the receiver connected, not on the radio's listed entry. Asked of the entry alone, a
  /// radio connected through a receiver would seem to have only [radioSingleJack].
  RadioAntennas? _jacksReported(String radio) {
    if (stateFor(radio).antennas case final antennas?) return antennas;
    final device = deviceEntryFor(radio);
    for (final MapEntry(:key, value: runtime) in _runtimes.entries) {
      if (runtime.state.antennas case final antennas? when deviceEntryFor(key) == device) return antennas;
    }
    return null;
  }

  /// The antenna the set whose radio is [radio] receives on, where that is not the one it
  /// transmits on: through the radio's receive jack on a radio that picks one apart, or through an
  /// amplifier's receive antenna on the way. Null where it receives on that one, or the wiring
  /// says nothing of it.
  String? receiveAntennaInUse({String? radio}) {
    final uuid = radio ?? _localRadio1;
    if (uuid == null) return null;
    final apart = _receivesApart(uuid);
    final graph = _graphFor(uuid);
    final jacks = _jacksOf(uuid);
    if (!graph.describes(jacks)) return null;
    // A radio on one jack still receives apart where an amplifier on its way does.
    final rx = graph.antennaAt(jacks, kCapabilityReceiver, receive: true) ?? (apart ? designatedFor(kSlotReceiveAntenna, radio: radio) : null);
    return rx == antennaInUse(radio: radio) ? null : rx;
  }

  /// The antennas the wiring connects [radio]'s receiver to without moving the transmit route,
  /// or null where it cannot receive apart from transmit or the wiring says nothing of it. An
  /// antenna only reachable through a switch the transmit route holds elsewhere is left out: a
  /// receive pick never moves the antenna a contact is logged on.
  Set<String>? receiveAntennasReachable({String? radio}) {
    final uuid = radio ?? _localRadio1;
    if (uuid == null || !_receivesApart(uuid)) return null;
    final graph = _graphFor(uuid);
    final jacks = _jacksOf(uuid);
    if (!graph.describes(jacks)) return null;
    final tx = antennaInUse(radio: radio);
    final held = AntennaGraph.holding(tx == null ? const [] : graph.pathTo(jacks, kCapabilityTransmitter, tx) ?? const []);
    return {
      for (final antenna in graph.reachable(jacks, kCapabilityReceiver))
        if (held.isEmpty || graph.routeTo(jacks, kCapabilityReceiver, antenna, held: held, receive: true) != null) antenna,
    };
  }

  /// The radio of the set the operator is in, as the antenna picks name it: null for Radio A's
  /// set, [radio2] for Radio B's.
  String? get operatorSetRadio => operatorRadio == 'B' ? radio2 : null;

  /// What an antenna pick for the set whose radio is [radio] offers, with [receive] its receive
  /// antenna's: the antennas the wiring reaches (all of them where it says nothing of that radio)
  /// that cover the band the set's VFO is on, in the station's order; none for [receive] on a
  /// radio that receives on its transmit antenna. A command stepping through
  /// antennas and the picker it opens list the same ones.
  List<EquipmentNode> antennaChoices({String? radio, bool receive = false}) {
    // A radio that receives on its transmit antenna has no receive antenna to pick.
    if (receive && !receivesApart(radio: radio)) return const [];
    final reach = receive ? receiveAntennasReachable(radio: radio) : antennasReachable(radio: radio);
    final vfo = _radio?.vfo(radio == null ? 'vfoA' : 'vfoB');
    final band =
        vfo?.band ??
        switch (vfo?.freq) {
          final freq? => bandForFrequency(freq),
          null => null,
        };
    return [
      for (final node in _nodes.values)
        if (typeFor(node)?.category == kCategoryAntenna && (reach?.contains(node.uuid) ?? true) && _coversBand(node, band)) node,
    ];
  }

  /// Whether [antenna] is offered on [band], by the bands its editor checked: any band where it has
  /// none checked, as an antenna nobody said anything about is not taken away, and where the VFO
  /// has no band yet.
  static bool _coversBand(EquipmentNode antenna, String? band) {
    final bands = antenna.config['bands'];
    return band == null || bands is! List || bands.isEmpty || bands.contains(band);
  }

  /// Whether the set whose radio is [radio] picks a receive antenna of its own.
  bool receivesApart({String? radio}) => switch (radio ?? _localRadio1) {
    final uuid? => _receivesApart(uuid),
    null => false,
  };

  /// The way from the radio of the set whose radio is [radio] to [antenna], for the transmitter
  /// or with [receive] the receiver: the radio's jack, then each switch's antenna port with the
  /// short label the operator gave it, or null for none. Where the wiring does not reach that
  /// radio at all, the way from wherever [antenna] is plugged in, downstream as far as the wiring
  /// goes: a switch whose radio port is linked to nothing still says which port the antenna is on,
  /// and the missing jack says what is unlinked. Null where neither reaches it.
  List<({String port, String? label})>? antennaRoute(String antenna, {String? radio, bool receive = false}) {
    final uuid = radio ?? _localRadio1;
    final graph = uuid == null ? null : _graphFor(uuid);
    final List<({CapabilityAddress address, String input})>? hops;
    if (graph != null && graph.describes(_jacksOf(uuid!))) {
      hops = [
        for (final step
            in graph.pathTo(_jacksOf(uuid), receive ? kCapabilityReceiver : kCapabilityTransmitter, antenna, receive: receive) ?? const <RouteStep>[])
          (address: step.address, input: step.input),
      ];
    } else {
      hops = _wiredWayFrom(antenna);
    }
    if (hops.isEmpty) return null;
    return [
      for (final hop in hops)
        (
          port: hop.input,
          // An Everyware switch's node is not its device's: the server is.
          label: switch ((_switchNodeAt(hop.address) ?? _nodes[hop.address.device])?.config[switchPortNameConfigKey(hop.input)]) {
            final String name when name.trim().isNotEmpty => name.trim(),
            _ => hop.address.key == radioSwitchKey ? hop.input : null,
          },
        ),
    ];
  }

  /// The inputs [antenna] reaches following the wiring downstream, first edge at each step, in
  /// route order: the farthest (a radio's jack, where it gets there) first.
  List<({CapabilityAddress address, String input})> _wiredWayFrom(String antenna) {
    final way = <({CapabilityAddress address, String input})>[];
    var at = _wiring.firstWhereOrNull((edge) => edge.fedBy.isDevice && edge.fedBy.device == antenna);
    while (at != null && !way.any((hop) => hop.address == at!.port.capability)) {
      final port = at.port;
      way.insert(0, (address: port.capability, input: port.port!));
      at = _wiring.firstWhereOrNull((edge) => !edge.fedBy.isDevice && edge.fedBy.capability == port.capability);
    }
    return way;
  }

  /// The antenna switches the wiring runs through from each set's radio: what the sets' antennas
  /// depend on, so shown with the radio in use and kept connected as it is. An amplifier on the
  /// way is walked through: it is one of [amplifiersInUse].
  Set<String> get antennaSwitchesInUse => _wiredInUse().switches;

  /// The amplifiers the wiring runs through from each set's radio, shown and connected as
  /// [antennaSwitchesInUse] are.
  Set<String> get amplifiersInUse => _wiredInUse().amplifiers;

  ({Set<String> switches, Set<String> amplifiers}) _wiredInUse() {
    final byAddress = {for (final node in _nodes.values) ?_portsAddressOf(node): node.uuid};
    final found = <String>{};
    final amplifiers = <String>{};
    final seen = <CapabilityAddress>{};
    final queue = [
      for (final radio in _setRadios)
        if (radio ?? _localRadio1 case final uuid?) _jacksOf(uuid),
    ];
    while (queue.isNotEmpty) {
      final at = queue.removeLast();
      if (!seen.add(at)) continue;
      for (final edge in _wiring) {
        if (edge.port.capability != at || edge.fedBy.isDevice) continue;
        if (byAddress[edge.fedBy.capability] case final uuid?) {
          (edge.fedBy.key == amplifierSwitchKey ? amplifiers : found).add(uuid);
          queue.add(edge.fedBy.capability);
        }
      }
    }
    return (switches: found, amplifiers: amplifiers);
  }

  /// The rotations whose antenna and rotator are still those kinds of equipment: a rotator
  /// retyped into something else (an Everyware device the server reports anew) turns nothing.
  Map<String, String> get _turned => {
    for (final MapEntry(key: antenna, value: rotator) in _rotations.entries)
      if (_isOfCategory(antenna, kCategoryAntenna) && _isOfCategory(rotator, kCategoryRotator)) antenna: rotator,
  };

  bool _isOfCategory(String uuid, String category) => switch (_nodes[uuid]) {
    final node? => typeFor(node)?.category == category,
    null => false,
  };

  /// The rotator turning [antenna], where the operator said one does.
  String? rotatorTurning(String? antenna) => _turned[antenna];

  /// The antennas [rotator] turns, as its editor lists them.
  List<String> antennasTurnedBy(String rotator) => [
    for (final MapEntry(key: antenna, value: turner) in _turned.entries)
      if (turner == rotator) antenna,
  ];

  /// The rotator the set whose radio is [radio] aims with (radio1's for null): the one turning the
  /// antenna the set transmits on, or where none does, the one turning the antenna it receives on
  /// apart, so it changes as the antennas do; None on antennas no rotator turns. A station that
  /// says of no antenna what turns it has the position's `rotator` pick, where one is stored.
  String? rotatorInUse({String? radio}) {
    final turned = _turned;
    if (turned.isEmpty) return designatedFor(kCategoryRotator, radio: radio);
    return turned[antennaInUse(radio: radio)] ?? turned[receiveAntennaInUse(radio: radio)];
  }

  /// Whether the station says what turns any of its antennas: where it does, a set's rotator is
  /// the one on its antenna ([rotatorInUse]).
  bool get rotationsDescribed => _turned.isNotEmpty;

  /// What the sets' antennas depend on: the switches and amplifiers they are wired through
  /// ([antennaSwitchesInUse], [amplifiersInUse]) and the rotators turning the antennas they
  /// transmit and receive on. Shown with the radio in use, and kept connected as it is. A set with no local radio has
  /// none, as it has no switches in use.
  Set<String> get antennaEquipmentInUse {
    final wired = _wiredInUse();
    final along = {...wired.switches, ...wired.amplifiers};
    // Run on every change the service announces: a station with no rotations walks no graph for them.
    if (_rotations.isEmpty) return along;
    final turned = _turned;
    return {
      ...along,
      for (final radio in _setRadios)
        if (radio != null || _localRadio1 != null) ...[?turned[antennaInUse(radio: radio)], ?turned[receiveAntennaInUse(radio: radio)]],
    };
  }

  /// The rotators and amplifiers the app connected for coming into use. Only these are let go when
  /// the set's antenna leaves them: an amplifier the operator connected may go off as its port
  /// closes; a rotator the operator had connected already, to turn a mast ahead of
  /// switching to it, is theirs, and one whose port resets its controller on opening would be
  /// reset at every step through the antennas. A Connect or Disconnect they press makes it theirs.
  Set<String> get _broughtUp => _broughtUpOf[this] ??= {};

  /// [antennaEquipmentInUse] less an amplifier held on by its DTR line
  /// ([CatAmplifiers.amplifierHeldOn]): connecting that one switches it on, which is the
  /// operator's to do and never a launch's.
  Iterable<String> get _antennaEquipmentToConnect => antennaEquipmentInUse.where((uuid) => !amplifierHeldOn(uuid));

  /// Whether [uuid] stays connected out of use unless it is one of [_broughtUp].
  bool _operatorsToKeep(String uuid) => _isOfCategory(uuid, kCategoryRotator) || _isOfCategory(uuid, kCategoryAmplifier);

  /// Run on every change the service announces: a switch, amplifier or rotator a radio picked, or
  /// wiring saved, brings into use is connected then, as picking the radio connects it, and one it takes
  /// out of use is let go, as nothing the sets use any more. Only on the change: the reconnect loop is what
  /// keeps trying one that did not answer, and a switch the operator connects by hand stays so.
  /// Wiring saved also routes each set's picks again: a new way to the antenna picked is one the
  /// switches are not on yet.
  void _antennaChangesHeard() {
    final routed = _wiringRoutedOf[this];
    if (routed == null || !listEquals(routed, _wiring)) {
      _wiringRoutedOf[this] = [..._wiring];
      if (routed != null) _routeAntennas();
    }
    _releaseHeldAntennaRoutes();
    final now = antennaEquipmentInUse;
    final before = _switchesInUseOf[this] ?? const <String>{};
    _switchesInUseOf[this] = now;
    for (final uuid in now.difference(before)) {
      if (amplifierHeldOn(uuid)) continue;
      final down = const {EquipmentStatus.disconnected, EquipmentStatus.error}.contains(stateFor(uuid).status);
      if (down && _operatorsToKeep(uuid)) _broughtUp.add(uuid);
      unawaited(Future<void>.microtask(() => _reconnectWithRetries(uuid)));
    }
    for (final uuid in before.difference(now)) {
      if (_operatorsToKeep(uuid) && (!_broughtUp.remove(uuid) || amplifierHeldOn(uuid))) continue;
      if (!_stillWanted(uuid, now)) unawaited(Future<void>.microtask(() => disconnect(uuid, byUser: false)));
    }
  }

  /// Whether a switch out of the sets' wiring is left as it is: gone or not connected, something
  /// else the app keeps connected, or a switch of an Everyware server another switch in use
  /// shares, whose connection is theirs too.
  bool _stillWanted(String uuid, Set<String> inUse) {
    if (!_nodes.containsKey(uuid) || _autoConnectTargets.contains(uuid)) return true;
    final status = stateFor(uuid).status;
    if (status == EquipmentStatus.disconnected || status == EquipmentStatus.disconnecting) return true;
    final server = _everywareServerOf(uuid);
    return server != null && inUse.any((other) => _everywareServerOf(other) == server);
  }

  /// The radios a set works, radio1's as null.
  List<String?> get _setRadios => [null, ?radio2];

  bool get _onAir => radio1IsTransmitting || _nodeTransmitting(radio2);

  /// Sets the switches and the radio's jacks to each set's picked antennas. Held while a radio
  /// transmits, since nothing throws a relay under RF, and sent as soon as it stops.
  void _routeAntennas() {
    for (final radio in _setRadios) {
      _routeAntenna(radio);
    }
  }

  /// Sends the routes held for a transmission, once none is on the air. Run on every change the
  /// service announces: a radio that says nothing of its TX state stops transmitting when the
  /// app's own PTT or keyer lets go, which no equipment report says.
  void _releaseHeldAntennaRoutes() {
    if (!_antennaRouting.values.any((route) => route.until == null) || _onAir) return;
    for (final radio in _setRadios) {
      final route = _antennaRouting[radio ?? _localRadio1];
      if (route != null && route.until == null) _routeAntenna(radio);
    }
  }

  void _routeAntenna(String? radio) {
    final uuid = radio ?? _localRadio1;
    if (uuid == null) return;
    _antennaRouting.remove(uuid);
    final graph = _graphFor(uuid);
    final jacks = _jacksOf(uuid);
    if (!graph.describes(jacks)) {
      _armRouteWait();
      return;
    }
    final apart = _receivesApart(uuid);
    final tx = designatedFor(kCategoryAntenna, radio: radio);
    final rxPick = apart ? designatedFor(kSlotReceiveAntenna, radio: radio) : null;
    final rx = rxPick == tx ? null : rxPick;
    // Transmit goes around the receive route where it can, and through it where it cannot: the
    // transmit antenna is the one a contact credits. Receive never moves the transmit route.
    final rxWay = rx == null ? null : graph.plan(jacks, kCapabilityReceiver, rx, receive: true)?.steps;
    final txPlan = tx == null
        ? null
        : (rxWay == null ? null : graph.plan(jacks, kCapabilityTransmitter, tx, held: AntennaGraph.holding(rxWay))) ??
              graph.plan(jacks, kCapabilityTransmitter, tx);
    // Receiving on the transmit antenna is no receive antenna of its own: on a radio that
    // receives apart it is the receive output routed to the antenna transmit is on, and left
    // unrouted it would stay on the receive antenna it had.
    final rxTarget = rx ?? (apart ? (txPlan != null ? tx : antennaInUse(radio: radio)) : null);
    final txSteps = txPlan?.changes;
    final rxSteps = rxTarget == null
        ? null
        : graph.routeTo(jacks, kCapabilityReceiver, rxTarget, held: AntennaGraph.holding(txPlan?.steps ?? const []), receive: true);
    // A side only an amplifier elsewhere keeps from its antenna is refused now: nothing here will
    // move the amplifier, so waiting on it would only delay saying so.
    final txHeld = tx != null && txPlan == null && graph.heldElsewhere(jacks, kCapabilityTransmitter, tx);
    final rxHeld = rxTarget != null && rxSteps == null && graph.heldElsewhere(jacks, kCapabilityReceiver, rxTarget, receive: true);
    if ((txSteps ?? const []).isEmpty && (rxSteps ?? const []).isEmpty) {
      if (txHeld || rxHeld) _antennaRouting[uuid] = (tx: txHeld ? tx : null, rx: rxHeld ? rxTarget : null, until: realNowMillis());
      _armRouteWait();
      return;
    }
    if (_onAir) {
      _antennaRouting[uuid] = (tx: tx, rx: rxTarget, until: null);
      _armRouteWait();
      return;
    }
    // Only what is sent is waited on: a side already in place is no route the switches can refuse.
    _antennaRouting[uuid] = (
      tx: (txSteps ?? const []).isEmpty && !txHeld ? null : tx,
      rx: (rxSteps ?? const []).isEmpty && !rxHeld ? null : rxTarget,
      until: realNowMillis() + _antennaRouteWait.inMilliseconds,
    );
    _armRouteWait();
    final receives = _jacksReported(uuid)?.rxPorts ?? const [];
    final sent = <(CapabilityAddress, String)>{};
    void send(RouteStep step, {required bool transmit}) {
      if (!sent.add((step.address, step.output))) return;
      if (step.address == jacks) {
        // On a radio with one jack for both, receive follows transmit.
        final rxJack = transmit ? (rxTarget == null && receives.contains(step.input) ? step.input : null) : step.input;
        setNodeAntenna(uuid, rx: rxJack, tx: transmit ? step.input : null);
      } else if (_switchNodeAt(step.address) case final node?) {
        selectAntenna(node.uuid, step.output, step.input);
      }
    }

    for (final step in txSteps ?? const <RouteStep>[]) {
      send(step, transmit: true);
    }
    for (final step in rxSteps ?? const <RouteStep>[]) {
      send(step, transmit: false);
    }
  }

  EquipmentNode? _switchNodeAt(CapabilityAddress address) => _nodes.values.firstWhereOrNull((node) => _switchAddressOf(node) == address);

  /// Wakes the settle at the end of the earliest wait still running: a switch that refuses says
  /// nothing new, and nothing else would notice the wait is over. One timer for every set's
  /// route, so a later route on one set does not push back the end of another's.
  void _armRouteWait() {
    _routeWaitOf[this]?.cancel();
    final ends = [for (final route in _antennaRouting.values) ?route.until];
    if (ends.isEmpty) return;
    final first = ends.reduce((a, b) => a < b ? a : b);
    final wait = Duration(milliseconds: first - realNowMillis()) + const Duration(milliseconds: 50);
    _routeWaitOf[this] = Timer(wait.isNegative ? Duration.zero : wait, () {
      if (!_disposed && _antennaRouting.isNotEmpty) _settleAntennas();
    });
  }

  /// A switch or a radio said where it is, or that it transmits: see [_settleAntennas]. One that
  /// has just started saying is put where the set's pick is: what it says then is where it was
  /// left, not a choice.
  void _antennasHeard(String uuid, EquipmentState before, EquipmentState after) {
    final started = (before.switchPorts.isEmpty && after.switchPorts.isNotEmpty) || (before.antennas == null && after.antennas != null);
    final moved = !listEquals(before.switchPorts, after.switchPorts) || before.antennas != after.antennas || _amplifierPorts(before) != _amplifierPorts(after);
    if (!started && !moved && before.telemetry.transmitting == after.telemetry.transmitting) return;
    if (after.antennas case final antennas? when before.antennas != antennas) _rememberJacks(uuid, antennas);
    if (_wiring.isEmpty) return;
    if (after.antennas case final antennas? when before.antennas != antennas) _moveSingleJackWiring(uuid, antennas);
    _settleAntennas(started: started);
  }

  /// Where an amplifier's antenna ports are, the part of its report the wiring reads. An amplifier
  /// that starts saying is not routed to the pick, as a switch is: where it is, its band memory
  /// put it, so the pick follows it.
  static (int, int?, int?)? _amplifierPorts(EquipmentState state) => switch (state.amplifier) {
    final status? => (status.input, status.antenna, status.receiveAntenna),
    null => null,
  };

  /// Each set's antennas against what the switches say: a route held for a transmission goes
  /// once none is on the air, one the switches have not taken yet waits, one they did not take
  /// in time is announced, and a position the operator chose by hand is the set's antenna now.
  void _settleAntennas({bool started = false}) {
    for (final radio in _setRadios) {
      final setUuid = radio ?? _localRadio1;
      if (setUuid == null) continue;
      final routing = _antennaRouting[setUuid];
      if (started || (routing != null && routing.until == null)) {
        _routeAntenna(radio);
        continue;
      }
      final graph = _graphFor(setUuid);
      if (!graph.describes(_jacksOf(setUuid))) continue;
      final live = antennaInUse(radio: radio);
      final liveRx = receiveAntennaInUse(radio: radio);
      if (routing != null) {
        final txMissed = routing.tx != null && live != routing.tx;
        final rxMissed = routing.rx != null && (liveRx ?? live) != routing.rx;
        if ((txMissed || rxMissed) && realNowMillis() < routing.until!) continue;
        _antennaRouting.remove(setUuid);
        // The side that missed is the one named.
        final (wanted, connected) = txMissed ? (routing.tx, live) : (rxMissed ? routing.rx : null, liveRx ?? live);
        if (wanted != null) _refused.add((wanted: wanted, connected: connected));
      }
      final slots = _positions.slotsFor(_ownerOf(radio));
      var changed = false;
      if (live != null && live != designatedFor(kCategoryAntenna, radio: radio)) {
        slots[kCategoryAntenna] = live;
        changed = true;
      }
      if (_receivesApart(setUuid) && liveRx != designatedFor(kSlotReceiveAntenna, radio: radio)) {
        slots[kSlotReceiveAntenna] = liveRx;
        changed = true;
      }
      if (changed) unawaited(_save());
    }
  }

  /// Keeps the jacks [uuid]'s radio names: disconnected, it would otherwise offer [radioSingleJack]
  /// alone, and its wiring on the other jacks would have no field to show it in.
  void _rememberJacks(String uuid, RadioAntennas antennas) {
    final named = {...antennas.txPorts, ...antennas.rxPorts}.toList();
    final entry = deviceEntryFor(uuid);
    if (named.isEmpty || !_nodes.containsKey(entry) || listEquals(_jacksNamed[entry], named)) return;
    _jacksNamed[entry] = named;
    unawaited(_save());
  }

  /// Wiring stored against [radioSingleJack], from before [uuid] named its jacks, moved to the
  /// first it names: left on a jack the radio does not have, it would hide every antenna behind it.
  void _moveSingleJackWiring(String uuid, RadioAntennas antennas) {
    final named = [...antennas.txPorts, ...antennas.rxPorts];
    if (named.isEmpty || named.contains(radioSingleJack)) return;
    final jacks = _jacksOf(uuid);
    if (_wiring.any((edge) => edge.port.capability == jacks && edge.port.port != radioSingleJack)) return;
    final single = CapabilityAddress.input(jacks.device, kCapabilitySwitch, jacks.key!, radioSingleJack);
    final first = CapabilityAddress.input(jacks.device, kCapabilitySwitch, jacks.key!, named.first);
    var moved = false;
    for (final (index, edge) in _wiring.indexed.toList()) {
      if (edge.port != single) continue;
      _wiring[index] = WiringEdge(port: first, fedBy: edge.fedBy);
      moved = true;
    }
    if (moved) unawaited(_save());
  }

  /// The address of [node]'s inputs, the ports a "fed by" edge is stored against: an antenna
  /// switch's, or a radio's own jacks, edited on the radio's listed entry.
  CapabilityAddress? _inputsOf(EquipmentNode node) =>
      _portsAddressOf(node) ?? (_isRadio(node) && deviceEntryFor(node.uuid) == node.uuid ? _jacksOf(node.uuid) : null);

  /// The editor's Wiring fields of [node], from the edges: what feeds each of its inputs, an
  /// antenna or a switch's radio port ([switchAntennaNodeConfigKey]), and on a switch, which radio
  /// jack each of its radio ports feeds ([switchPortFeedsConfigKey]).
  Map<String, String> wiringFormValues(EquipmentNode node) {
    final address = _inputsOf(node);
    if (address == null) return const {};
    return {
      for (final edge in _wiring)
        if (edge.port.capability == address)
          switchAntennaNodeConfigKey(edge.port.port!): edge.fedBy.isDevice ? edge.fedBy.device : '${edge.fedBy}'
        else if (edge.fedBy.capability == address && !edge.fedBy.isDevice && edge.port.key == radioSwitchKey)
          switchPortFeedsConfigKey(edge.fedBy.port!): '${edge.port}',
    };
  }

  /// A rotator editor's field of the antennas it turns ([rotatorAntennasConfigKey]), or an
  /// antenna editor's of the rotator it is on ([antennaRotatorConfigKey]), from the rotations;
  /// nothing for anything else.
  Map<String, Object> rotationFormValues(EquipmentNode node) => switch (typeFor(node)?.category) {
    kCategoryRotator => {rotatorAntennasConfigKey: antennasTurnedBy(node.uuid)},
    kCategoryAntenna => {antennaRotatorConfigKey: rotatorTurning(node.uuid) ?? ''},
    _ => const {},
  };

  static bool _isWiringFormKey(String key) => isSwitchAntennaNodeConfigKey(key) || isSwitchPortFeedsConfigKey(key);

  /// [node] with its Wiring fields taken out of its config and into the edges: an edge is no
  /// setting of either end. A field left empty removes its edge.
  ///
  /// With [moves], a field that changed takes what it names from wherever else it is connected, as
  /// the editor asked first ([edgesTakenBy]); one left as it is takes nothing, so an antenna stored
  /// on two ports stays on both until one is edited. Without, for settings read in at load, which
  /// nobody was asked about, both ends are kept.
  ///
  /// [picked] are the fields the operator picked: picking what a field already holds is a move too,
  /// off whatever else it is stored on, which the stored wiring alone reads as nothing changed.
  EquipmentNode _takeWiring(EquipmentNode node, {bool moves = true, Set<String> picked = const {}}) =>
      _takeEdges(_takeRotations(node), moves: moves, picked: picked);

  /// [node] with a rotator's list of the antennas it turns, or an antenna's rotator, taken out of
  /// its config and into the rotations: each listed antenna is this rotator's from now on, whichever
  /// turned it before, and each it no longer lists is turned by none.
  EquipmentNode _takeRotations(EquipmentNode node) {
    if (node.config.containsKey(antennaRotatorConfigKey)) {
      if (typeFor(node)?.category == kCategoryAntenna) {
        _rotations.remove(node.uuid);
        if (node.config[antennaRotatorConfigKey] case final String rotator when _isOfCategory(rotator, kCategoryRotator)) _rotations[node.uuid] = rotator;
      }
      node = node.copyWith(config: {...node.config}..remove(antennaRotatorConfigKey));
    }
    if (!node.config.containsKey(rotatorAntennasConfigKey)) return node;
    if (typeFor(node)?.category == kCategoryRotator) {
      _rotations.removeWhere((_, rotator) => rotator == node.uuid);
      if (node.config[rotatorAntennasConfigKey] case final List<dynamic> listed) {
        for (final antenna in listed) {
          if (_nodes['$antenna'] case final found? when typeFor(found)?.category == kCategoryAntenna) _rotations[found.uuid] = node.uuid;
        }
      }
    }
    return node.copyWith(config: {...node.config}..remove(rotatorAntennasConfigKey));
  }

  /// The edge the Wiring field [key] of the equipment whose ports are at [address] makes holding
  /// [value]; null for a field left empty, or one that names no port.
  WiringEdge? _edgeOf(CapabilityAddress address, String key, Object? value) {
    if (value is! String || value.isEmpty) return null;
    if (switchAntennaNodePort(key) case final port?) {
      final fedBy = CapabilityAddress.parse(value) ?? CapabilityAddress.device(value);
      if (!fedBy.isDevice && fedBy.portIsInput != false) return null;
      return WiringEdge(port: CapabilityAddress.input(address.device, kCapabilitySwitch, address.key!, port), fedBy: fedBy);
    }
    if (switchPortFeedsPort(key) case final port?) {
      final jack = CapabilityAddress.parse(value);
      if (jack == null || jack.portIsInput != true || jack.key != radioSwitchKey) return null;
      return WiringEdge(port: jack, fedBy: CapabilityAddress.output(address.device, kCapabilitySwitch, address.key!, port));
    }
    return null;
  }

  static bool _sharesAnEnd(WiringEdge a, WiringEdge b) => a.port == b.port || a.fedBy == b.fedBy;

  /// The edges that go when the Wiring field [key] of [node] is set to [value]: what else the
  /// antenna or switch port it names is connected to. What the field itself held is not among
  /// them. [form] is the editor's values, which stand for [node]'s stored edges: its other fields
  /// may not be saved yet.
  List<WiringEdge> edgesTakenBy(EquipmentNode node, String key, Object? value, Map<String, dynamic> form) {
    final address = _inputsOf(node);
    final edge = address == null ? null : _edgeOf(address, key, value);
    if (edge == null) return const [];
    final stored = wiringFormValues(node);
    final own = {for (final MapEntry(:key, :value) in stored.entries) ?_edgeOf(address!, key, value)};
    final fields = {
      ...stored,
      for (final entry in form.entries)
        if (_isWiringFormKey(entry.key)) entry.key: entry.value,
    }..remove(key);
    return [
      for (final other in {..._wiring.where((edge) => !own.contains(edge)), for (final entry in fields.entries) ?_edgeOf(address!, entry.key, entry.value)})
        if (other != edge && _sharesAnEnd(other, edge)) other,
    ];
  }

  /// [node]'s Wiring fields in [form] that make one of [edges].
  List<String> wiringFieldsOf(EquipmentNode node, List<WiringEdge> edges, Map<String, dynamic> form) {
    final address = _inputsOf(node);
    if (address == null) return const [];
    return [
      for (final MapEntry(:key, :value) in {...wiringFormValues(node), ...form}.entries)
        if (_isWiringFormKey(key) && edges.contains(_edgeOf(address, key, value))) key,
    ];
  }

  /// The rotators that lose an antenna when [node]'s field [key], a rotator's list of the antennas
  /// it turns or an antenna's rotator, is set to [value]: each by the antenna it turns now.
  Map<String, String> rotationsTakenBy(EquipmentNode node, String key, Object? value) => switch (value) {
    final String rotator when key == antennaRotatorConfigKey && rotator.isNotEmpty => {
      if (rotatorTurning(node.uuid) case final now? when now != rotator) node.uuid: now,
    },
    final List<dynamic> antennas when key == rotatorAntennasConfigKey => {
      for (final antenna in antennas)
        if (rotatorTurning('$antenna') case final now? when now != node.uuid) '$antenna': now,
    },
    _ => const {},
  };

  EquipmentNode _takeEdges(EquipmentNode node, {required bool moves, required Set<String> picked}) {
    final address = _inputsOf(node);
    if (address == null || !node.config.keys.any(_isWiringFormKey)) return node;
    for (final MapEntry(:key, :value) in node.config.entries) {
      if (!_isWiringFormKey(key)) continue;
      final edge = _edgeOf(address, key, value);
      if (edge != null && _wiring.contains(edge) && !picked.contains(key)) continue;
      if (switchAntennaNodePort(key) case final port?) {
        final input = CapabilityAddress.input(address.device, kCapabilitySwitch, address.key!, port);
        _wiring.removeWhere((edge) => edge.port == input);
      } else if (switchPortFeedsPort(key) case final port?) {
        final output = CapabilityAddress.output(address.device, kCapabilitySwitch, address.key!, port);
        // Only the radio jack it goes to: a switch it feeds is that switch's edge, edited there.
        _wiring.removeWhere((edge) => edge.fedBy == output && edge.port.key == radioSwitchKey);
      }
      if (edge == null) continue;
      _wiring
        ..removeWhere((other) => moves ? _sharesAnEnd(other, edge) : other.port == edge.port)
        ..add(edge);
    }
    return node.copyWith(config: {...node.config}..removeWhere((key, _) => _isWiringFormKey(key)));
  }

  /// Every radio's jacks a switch's radio port can feed, each with what to call it.
  List<({String value, String label})> get radioJacks => [
    for (final node in _nodes.values)
      if (_isRadio(node) && deviceEntryFor(node.uuid) == node.uuid)
        for (final jack in jackNames(node.uuid))
          (value: '${CapabilityAddress.input(node.uuid, kCapabilitySwitch, radioSwitchKey, jack)}', label: '${displayNameFor(node)} · $jack'),
  ];

  /// [radio]'s jacks, as it names them, as it last did while it is not connected, or as its wiring
  /// does while it never has; the one called [radioSingleJack] on a radio that names none.
  List<String> jackNames(String radio) {
    final antennas = _jacksReported(radio);
    if (antennas != null) return {...antennas.txPorts, ...antennas.rxPorts}.toList();
    if (_jacksNamed[deviceEntryFor(radio)] case final named? when named.isNotEmpty) return named;
    final address = _jacksOf(radio);
    final wired = [
      for (final edge in _wiring)
        if (edge.port.capability == address) edge.port.port!,
    ];
    return wired.isEmpty ? const [radioSingleJack] : wired;
  }

  /// What can feed one of [node]'s inputs, each with what to call it: the operator's antennas, and
  /// every other switch's radio ports. Null [node] for one being added.
  List<({String value, String label})> wiringFeeds(EquipmentNode? node) {
    final self = node == null ? null : _portsAddressOf(node);
    return [
      for (final antenna in _nodes.values)
        if (typeFor(antenna)?.category == kCategoryAntenna) (value: antenna.uuid, label: displayNameFor(antenna)),
      for (final other in _nodes.values)
        if (_portsAddressOf(other) case final address? when address != self)
          for (final port in _switchOutputs(other))
            (
              value: '${CapabilityAddress.output(address.device, kCapabilitySwitch, address.key!, port.key)}',
              label: '${displayNameFor(other)} · ${port.label}',
            ),
    ];
  }

  /// What to call a stored wiring value no list offers any more (a port the switch stopped
  /// reporting, a jack the radio renamed): its device's name and the port, so the field still
  /// shows what is wired rather than a blank the operator might take for nothing.
  String wiringFeedLabel(String value) {
    // An Everyware rotator's id reads as an address on its server, whose name is not the rotator's.
    if (_nodes[value] case final node?) return displayNameFor(node);
    final address = CapabilityAddress.parse(value);
    if (address?.port == null) return wiringDeviceName(address ?? CapabilityAddress.device(value));
    final node = address!.portIsInput == false ? _nodeWithPorts(address.capability) : null;
    final outputs = node == null ? const <({String key, String label})>[] : _switchOutputs(node);
    final port = outputs.firstWhereOrNull((port) => port.key == address.port)?.label ?? address.port;
    return '${wiringDeviceName(address)} · $port';
  }

  /// The name of the device [address] is on: an Everyware switch's own, not its server's.
  String wiringDeviceName(CapabilityAddress address) {
    final node = (address.isDevice ? null : _nodeWithPorts(address.capability)) ?? _nodes[address.device];
    return node == null ? address.device : displayNameFor(node);
  }

  EquipmentNode? _nodeWithPorts(CapabilityAddress address) => _nodes.values.firstWhereOrNull((node) => _portsAddressOf(node) == address);

  /// A switch's radio ports, as it reports them or as its driver has them while it has not.
  List<({String key, String label})> _switchOutputs(EquipmentNode node) {
    final reported = stateFor(node.uuid).switchPorts;
    if (reported.isNotEmpty) return [for (final port in reported) (key: port.key, label: port.label)];
    return typeFor(node)?.driver.devicePorts(node.config) ?? const [(key: '1', label: '1')];
  }

  /// Routes an antenna switch's device port to one of its antenna ports.
  ///
  /// Addressed by node uuid rather than through a designation, unlike
  /// [setPower]: a station can run several switches and the operator is
  /// acting on the row in front of them, not on a designated one.
  ///
  /// Answers null once sent, else why not: `disconnected` (a race — the panel
  /// offers this only on a connected switch), `transmitting`, or `failed`.
  String? selectAntenna(String uuid, String portKey, String antennaKey) {
    final session = _runtimes[uuid]?.session;
    if (session is! AntennaSwitchSession) return 'disconnected';
    // Nothing throws a relay under RF: that is what destroys one. A switch
    // that senses its own ports refuses this in its driver and this changes
    // nothing for it — but a switch with no RF sensing at all (the Sierra
    // CX-1 has no PTT input) has only what the RADIO says.
    //
    // Asked of the designated radio, whose antenna this switch is routing
    // (docs/design/cat.md § The picks belong to the radio) — and under SO2R
    // of Radio B too: nothing says which radio a two-radio switch's port
    // feeds, so neither may be transmitting. A radio that cannot say — every
    // driver reporting no TX state, which is most of them — leaves
    // `transmitting` null and the selection goes through: a switch an
    // operator could never work would be worse than the switch they have
    // today.
    if (radio1IsTransmitting || _nodeTransmitting(radio2)) {
      // Said out loud, in the one place a developer will look. The refusal
      // is right, but a tap that does nothing at all is indistinguishable
      // from a switch that has stopped working — and the operator has no
      // other way to tell those apart.
      final keyed = radio1IsTransmitting ? _localRadio1 : radio2;
      debugPrint('[cat] antenna selection refused: ${keyed == null ? 'a radio' : displayNameFor(nodeFor(keyed)!)} is transmitting');
      return 'transmitting';
    }
    try {
      session.selectAntenna(portKey, antennaKey);
    } catch (e, st) {
      ErrorReportingService.report(e, st, context: 'cat:select-antenna');
      return 'failed';
    }
    return null;
  }
}
