// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What the equipment editor's form says about the equipment's live state:
// which channel another client already holds, an antenna switch's current
// routing, wiring and antenna links, and where a rotator points. Labels,
// read-only rows and commands only — every value the form saves is still the
// driver's, but for the tags the station knows the entry by.

part of 'station_panel.dart';

extension _EditorAnnotations on StationPanel {
  /// The entry's tags, which `tag:` addresses find it by (station-model.md § 8.2).
  Map<String, dynamic> _tagsElement(BuildContext context) {
    final st = context.t.settings.station;
    return {
      'type': 'field',
      'fieldType': 'multiselect',
      'freeform': true,
      'key': equipmentTagsConfigKey,
      'label': st.tags,
      'itemLabel': st.tag,
      'description': st.tagsDescription,
      'pattern': equipmentTagPattern.pattern,
      'patternError': st.tagInvalid,
    };
  }

  /// A radio's own settings that act as they are touched, under More: whether HaLo adjusts an
  /// Icom's bandscope, where the scope is the radio's own screen, and a Flex's Full Duplex, which
  /// the radio holds for every slice and every client, shown as the radio last said once it has.
  List<Map<String, dynamic>> _radioOwnSettings(BuildContext context, EquipmentType type, EquipmentNode? node) {
    if (node == null) return const [];
    final st = context.t.settings.station;
    final duplex = switch (_cat.connectedSession(node.uuid)) {
      final FullDuplexSession radio => radio.fullDuplex.value,
      _ => null,
    };
    return [
      if (type.overrides[civScopeConfigKey] == true)
        {
          'type': 'field',
          'fieldType': 'select',
          'key': civScopeAdjustConfigKey,
          'label': st.civScopeAdjust,
          'value': node.config[civScopeAdjustConfigKey] == civScopeAdjustRadio ? civScopeAdjustRadio : civScopeAdjustApp,
          'options': [
            {'value': civScopeAdjustApp, 'label': st.civScopeAdjustApp},
            {'value': civScopeAdjustRadio, 'label': st.civScopeAdjustRadio},
          ],
        },
      if (duplex != null)
        {
          'type': 'field',
          'fieldType': 'checkbox',
          'key': _fullDuplexFormKey,
          'label': st.fullDuplex,
          'description': duplex ? st.fullDuplexOn : st.fullDuplexOff,
          'value': duplex,
        },
    ];
  }

  /// Sends [key]'s change to [node] where it is one of [_radioOwnSettings], and returns the
  /// form's updates for it: the bandscope choice stored and the radio reconnected, since its
  /// session reads it as it starts, and Full Duplex sent to the radio. Null for any other field.
  ///
  /// Full Duplex goes back to what the radio last said until the radio says otherwise: the form
  /// takes a field's new value only when it still shows the old one, so a tick the radio refused,
  /// or never heard, would otherwise stay ticked for as long as the editor is open.
  Map<String, dynamic>? _radioOwnSettingChanged(EquipmentNode? node, String key, Object? value) {
    if (node == null) return null;
    if (key == civScopeAdjustConfigKey && value is String) {
      // The stored node, not the editor's: picking a choice back must still apply it.
      final stored = _cat.nodeFor(node.uuid)?.config[civScopeAdjustConfigKey] ?? node.config[civScopeAdjustConfigKey];
      if (value != stored) unawaited(_applyScopeAdjust(node, value));
      return const {};
    }
    if (key != _fullDuplexFormKey || value is! bool) return null;
    if (_cat.connectedSession(node.uuid) case final FullDuplexSession radio) return _sendFullDuplex(radio, value);
    return {_fullDuplexFormKey: !value};
  }

  Map<String, dynamic> _sendFullDuplex(FullDuplexSession radio, bool value) {
    final st = t.settings.station;
    final was = radio.fullDuplex.value ?? !value;
    radio.setFullDuplex(
      value,
      refused: () => services.statusBar.showNotice(key: 'flex:fullDuplex', icon: 'radio', text: st.fullDuplexRefused, persist: false),
    );
    return {_fullDuplexFormKey: was};
  }

  /// The antennas a rotator turns: the station's, as the Wiring fields are, so a set on one of
  /// them aims with this rotator (station-model.md § 7).
  List<Map<String, dynamic>> _rotatorAntennas(BuildContext context) {
    final st = context.t.settings.station;
    final antennas = [
      for (final node in _cat.nodes)
        if (_cat.typeFor(node)?.category == kCategoryAntenna) {'value': node.uuid, 'label': _cat.displayNameFor(node)},
    ];
    return [
      {'type': 'header', 'style': 'category', 'title': st.switchWiringHeader},
      if (antennas.isEmpty)
        {'type': 'markdown', 'text': st.rotatorAntennasNone}
      else
        {
          'type': 'field',
          'fieldType': 'multiselect',
          'compact': true,
          'key': rotatorAntennasConfigKey,
          'label': st.rotatorAntennas,
          'description': st.rotatorAntennasDescription,
          'options': antennas,
        },
    ];
  }

  /// The operator's own name for the port wins, typed in Wiring for exactly
  /// this. Then their own antenna node, where they linked one: the switch
  /// calls it what somebody typed into the switch's own web page, possibly
  /// years ago and on a different antenna. Falls back to the switch's name
  /// when there is neither, or when the link points at a node that has since
  /// been removed — a stale uuid must not render as a blank row.
  String _switchAntennaLabel(EquipmentNode node, SwitchAntenna antenna) {
    final named = node.config[switchPortNameConfigKey(antenna.key)];
    if (named is String && named.trim().isNotEmpty) return named.trim();
    final uuid = _cat.wiringFormValues(node)[switchAntennaNodeConfigKey(antenna.key)];
    if (uuid is String && uuid.isNotEmpty) {
      if (_cat.nodeFor(uuid) case final linked?) return _displayName(linked);
    }
    return _switchPortName(antenna);
  }

  /// What [node] provides, as the operator knows the things: the app's own
  /// reading of the entry and of what the equipment has said, which is what
  /// a position can pick from it.
  List<Map<String, dynamic>> _offersElements(BuildContext context, EquipmentNode node) {
    final st = context.t.settings.station;
    // Once each: a radio's receivers and transmitter are what makes it a
    // radio, and two of one kind read as one thing it can do.
    final names = <String>{
      for (final capability in _cat.capabilitiesOf(node.uuid))
        ?switch (capability.kind) {
          // An audio and an IQ stream are what a radio is heard and a scope
          // drawn through, not things it does for the operator.
          kCapabilityReceiver || kCapabilityTransmitter || kCapabilityAudio || kCapabilityIq => null,
          kCapabilityScope => st.providesScope,
          kCapabilityKeyer => st.providesKeyer,
          kCapabilityVoice => st.providesVoice,
          kCapabilitySwitch => st.providesSwitch,
          kCapabilityRotator => st.providesRotator,
          kCapabilityAudioMixer => st.providesAudioMixer,
          kCapabilitySo2rController => st.providesSo2rController,
          kCapabilityAntenna => st.providesAntenna,
          kCapabilityKey => st.providesKey,
          final kind => kind,
        },
    };
    if (names.isEmpty) return const [];
    return [
      {'type': 'pills', 'label': st.provides, 'items': names.toList()},
    ];
  }

  /// [variant]'s config fields, with the channel picker's options saying
  /// what each channel is doing right now.
  ///
  /// Only for a node that is CONNECTED: the inventory is live state, and a
  /// disconnected node has none, so its picker reads as the plain list of
  /// letters it was before. That asymmetry is the point — an operator
  /// choosing between a Flex's slices wants to know which one SmartSDR on
  /// the other machine already has, and the alternative is picking blind.
  ///
  /// Labels only. The values are the driver's, so a form saved while the
  /// annotation was showing stores exactly what one saved without it does.
  List<Map<String, dynamic>> _annotateChannels(EquipmentType variant, EquipmentNode? node, BuildContext context) {
    final elements = variant.configElements();
    final channelKey = variant.driver.channelKey;
    if (channelKey == null || node == null) return elements;
    final channels = _cat.stateFor(node.uuid).channels;
    if (channels.isEmpty) return elements;

    final byKey = {for (final channel in channels) channel.key: channel};
    return [
      for (final element in elements)
        if (element['key'] != channelKey || element['options'] is! List)
          element
        else
          {
            ...element,
            'options': [
              for (final option in (element['options'] as List).cast<Map<String, dynamic>>())
                if (byKey[option['value']] case final channel?) {...option, 'label': '${option['label']}${_describeChannel(channel, context)}'} else option,
            ],
          },
    ];
  }

  /// What to append to a channel's own label — what it is tuned to, and who
  /// has it. Empty when the equipment said nothing worth adding, so an
  /// unremarkable channel does not grow a trailing separator.
  String _describeChannel(EquipmentChannel channel, BuildContext context) {
    final st = context.t.settings.station;
    if (!channel.inUse) return ' — ${st.channelNotInUse}';
    final parts = [
      if (channel.freqKHz != null) fmtFreq(channel.freqKHz!),
      ?channel.mode,
      // Named where the equipment named them, and said to be held either
      // way: an owner we could not resolve must not read as a free channel,
      // which is the one answer this list exists to prevent.
      channel.usedBy ?? (channel.heldByUnknown ? st.channelHeldByUnknown : null),
    ].nonNulls;
    return parts.isEmpty ? '' : ' — ${parts.join(' · ')}';
  }

  /// How one of a switch's antenna ports is named in the editor: its number,
  /// and the switch's own name for it where there is one — "1 - Hex".
  ///
  /// The number always, because it is what is printed beside the socket on
  /// the back of the box. The name because "port 1" means nothing to an
  /// operator who has three antennas and knows them by name. Neither alone
  /// is enough to match a row to a piece of coax.
  String _switchPortName(SwitchAntenna antenna) => antenna.name.isEmpty || antenna.name == antenna.key ? antenna.key : '${antenna.key} - ${antenna.name}';

  /// The Current State section: one picker per device port, saying what that
  /// port is on and changing it on the spot.
  ///
  /// Only for a connected switch, since this is its state rather than its
  /// configuration — and only in the editor, because the equipment list is a
  /// list of what the station is made of, not a control surface.
  ///
  /// These fields never reach the stored record; see
  /// [switchPortRoutingFormKey]. They also do not follow the switch while
  /// the editor is open: FormRenderer reads an initial value once, and a
  /// port that band-follows underneath the pane will show what it was on
  /// when the pane opened.
  List<Map<String, dynamic>> _switchCurrentState(BuildContext context, EquipmentNode? node) {
    if (node == null) return const [];
    final state = _cat.stateFor(node.uuid);
    if (state.status != EquipmentStatus.connected || state.switchPorts.isEmpty) return const [];
    final st = context.t.settings.station;

    final choices = _routableAntennas(state.switchAntennas);
    if (choices.isEmpty) return const [];

    return [
      {
        // The FILLED band, not the unfilled heading: these are the editor's
        // own top-level groups rather than sections inside one, and nothing
        // above them says so (docs/design/user-interface.md § Settings lists).
        'type': 'header',
        'style': 'category',
        'title': st.switchCurrentStateHeader,
        'subtitle': st.switchCurrentStateDescription,
      },
      for (final port in state.switchPorts)
        {
          'type': 'field',
          'fieldType': 'select',
          'key': switchPortRoutingFormKey(port.key),
          'label': st.switchPortLabel(port: port.label),
          'description': ?_switchPortDetail(port, st),
          // A keyed port is refused by the driver as well — this only keeps
          // the operator from being offered a control whose answer is going
          // to be "not while you are transmitting".
          if (port.transmitting) 'disabled': true,
          'options': [
            for (final antenna in choices) {'value': antenna.key, 'label': _switchAntennaLabel(node, antenna)},
          ],
        },
    ];
  }

  /// The Wiring section: how the switch is arranged, and which of the
  /// operator's antennas is on each of its ports.
  ///
  /// The layout field is the driver's own — pulled out of the connection
  /// block above and re-emitted here, so it sits with the antenna links it
  /// belongs with rather than beside the host and port. [buildElements]
  /// filters it out of the variant loop by the same key; the two have to
  /// agree, which is why both go through [switchLayoutConfigKey] rather than
  /// either spelling it.
  List<Map<String, dynamic>> _switchWiring(BuildContext context, EquipmentType type, EquipmentNode? node) {
    final st = context.t.settings.station;
    final layout = [
      for (final element in _annotateSwitchLayout(type.driver.configElements(overrides: type.overrides, restrictions: type.restrictions), node, context))
        if (element['key'] == switchLayoutConfigKey) element,
    ];
    return [
      {'type': 'header', 'style': 'category', 'title': st.switchWiringHeader},
      ...layout,
      ..._switchAntennaLinks(context, type, node),
    ];
  }

  /// What to say under a device port's picker: which radio feeds it, where
  /// that radio is, and whether the switch will overrule the choice above.
  ///
  /// The switch volunteers all of this — it names the radio a port follows,
  /// and that radio's band and frequency — so the section answers "what is
  /// this port doing" rather than only "what is it connected to".
  ///
  /// The auto fragment earns its place: a band-following port overrules the
  /// operator's choice at the next band change, and one that reverted with
  /// no explanation reads as the app having failed to send the command.
  ///
  /// Null when there is nothing to add, so an idle port grows no empty line.
  String? _switchPortDetail(SwitchPort port, Translations$settings$station$en st) {
    if (port.transmitting) return st.switchPortTransmittingHint;
    final parts = [
      // An interlock: the other port is holding the antenna this one wants,
      // so it cannot transmit. First, because it is the one thing here that
      // says something is wrong rather than merely what is going on.
      if (port.inhibited) st.switchPortInhibitedHint,
      ?port.radioName,
      ?port.band,
      if (port.freqKHz != null) fmtFreq(port.freqKHz!),
      if (port.auto) st.switchPortAutoHint,
    ];
    return parts.isEmpty ? null : parts.join(' · ');
  }

  /// Which of a switch's antenna ports are worth offering.
  ///
  /// Unconfigured ports are dropped rather than shown: an 8x2 with three
  /// antennas set up still reports all eight, and the five placeholders named
  /// `Antenna_4` upwards are not somewhere to route to.
  ///
  /// Unless NONE of them is configured, which is what a factory-fresh switch
  /// looks like — every port carrying an all-zero band mask. Filtering there
  /// makes connecting the hardware REMOVE the setup fields the operator had
  /// while it was disconnected, which is backwards. With nothing configured
  /// there is also nothing to distinguish, so the filter has no information
  /// to act on and should not act.
  List<SwitchAntenna> _routableAntennas(List<SwitchAntenna> reported) {
    final configured = [
      for (final antenna in reported)
        if (antenna.configured) antenna,
    ];
    return configured.isEmpty ? reported : configured;
  }

  /// A link field per antenna port on a switch, over the operator's own
  /// antenna nodes.
  ///
  /// Ports come from what the switch has actually reported when it is
  /// connected, and from [EquipmentDriver.antennaPortCount] when it is not.
  /// The fallback is the case that matters: an operator sets a switch up
  /// before they have ever connected it, and a form offering nothing to map
  /// would look like the feature was missing.
  ///
  /// Named by the switch's own port name where it has said one, so the
  /// operator matches the row to the label on the box rather than counting.
  List<Map<String, dynamic>> _switchAntennaLinks(BuildContext context, EquipmentType type, EquipmentNode? node) {
    final st = context.t.settings.station;
    final reported = node == null ? const <SwitchAntenna>[] : _cat.stateFor(node.uuid).switchAntennas;
    final ports = reported.isNotEmpty
        ? reported
        : [
            // No name to show: nothing has told us one yet, and inventing
            // "Antenna 1" would look like something the switch reported.
            for (var i = 1; i <= type.driver.antennaPortCountFor(node == null ? const EquipmentState() : _cat.stateFor(node.uuid)); i++)
              SwitchAntenna(key: '$i', name: ''),
          ];

    final feeds = _cat.wiringFeeds(node);
    final wired = node == null ? const <String, String>{} : _cat.wiringFormValues(node);

    // A row per port: its number, what is plugged into it, then the operator's short label for it.
    return [
      for (final port in _routableAntennas(ports))
        {
          'type': 'row',
          'label': st.switchPortNumber(port: port.key),
          'labelFlex': 1,
          'elements': [
            {
              'type': 'field',
              'fieldType': 'select',
              'key': switchAntennaNodeConfigKey(port.key),
              'label': st.switchPortAntenna,
              'flex': 3,
              'options': _feedOptions(st, feeds, switchAntennaNodeConfigKey(port.key), wired: wired),
            },
            {
              'type': 'field',
              'fieldType': 'text',
              'key': switchPortNameConfigKey(port.key),
              'label': st.switchPortShortLabel,
              'placeholder': st.switchPortShortLabelPlaceholder,
              'flex': 2,
            },
          ],
        },
      // Then where each radio port goes: a radio's jack, which makes the switch part of the route
      // an antenna pick sets (docs/design/station-model.md § 7).
      for (final port in _switchRadioPorts(type, node))
        {
          'type': 'field',
          'fieldType': 'select',
          'key': switchPortFeedsConfigKey(port.key),
          'label': st.switchRadioPortLabel(port: port.label),
          'options': [
            {'value': '', 'label': st.switchPortFeedsNone},
            for (final jack in _withWired(_cat.radioJacks, wired[switchPortFeedsConfigKey(port.key)])) {'value': jack.value, 'label': jack.label},
          ],
        },
    ];
  }

  /// What a "Connected to" field offers: nothing, what [feeds] lists, and a new antenna, added on
  /// the spot and picked for the field keyed [key] ([_newAntennaAction]). What [wired] has for
  /// [key] is offered too where [feeds] no longer lists it ([_withWired]).
  List<Map<String, dynamic>> _feedOptions(
    Translations$settings$station$en st,
    List<({String value, String label})> feeds,
    String key, {
    Map<String, String> wired = const {},
  }) => [
    {'value': '', 'label': st.switchNoAntenna},
    for (final feed in _withWired(feeds, wired[key])) {'value': feed.value, 'label': feed.label},
    {'value': '$_newAntennaAction$key', 'label': st.switchNewAntenna, 'isAction': true},
  ];

  /// Runs a "New Antenna…" option: the antenna's own editor over this one, and the antenna it
  /// adds picked for the field the option sits in, with [elements] offering it. Null for any other
  /// action; no update when the operator cancels, which leaves the field as it was.
  ///
  /// Added as wiring only, never as the set's antenna: picked, routing would throw the switch onto
  /// an antenna the operator was only describing.
  Future<FormActionResult?> _runNewAntennaAction(BuildContext context, String actionKey, List<Map<String, dynamic>> Function() elements) async {
    if (!actionKey.startsWith(_newAntennaAction)) return null;
    final st = context.t.settings.station;
    final type = _supportedVariants(antennaModel).first;
    final values = await _editValues(context, model: antennaModel, type: type, name: _cat.suggestedNameFor(type.key), config: const {});
    if (values == null) return const FormActionResult();
    try {
      final added = await _cat.addNode(typeKey: values.typeKey, name: values.name, config: values.config, designate: false);
      return FormActionResult(fieldUpdates: {actionKey.substring(_newAntennaAction.length): added.uuid}, elements: elements());
    } catch (e, stack) {
      ErrorReportingService.report(e, stack, context: 'station:new-antenna', told: true);
      return FormActionResult(message: st.newAntennaFailed);
    }
  }

  /// [options] with [stored] added where it is not among them: a select whose value is none of
  /// its options has nothing to show, and the operator would read the wiring as gone.
  List<({String value, String label})> _withWired(List<({String value, String label})> options, String? stored) => [
    ...options,
    if (stored != null && stored.isNotEmpty && !options.any((option) => option.value == stored)) (value: stored, label: _cat.wiringFeedLabel(stored)),
  ];

  /// A switch's radio ports, as it reports them, or as its driver has them while it has not.
  List<({String key, String label})> _switchRadioPorts(EquipmentType type, EquipmentNode? node) {
    final reported = node == null ? const <SwitchPort>[] : _cat.stateFor(node.uuid).switchPorts;
    if (reported.isNotEmpty) return [for (final port in reported) (key: port.key, label: port.label)];
    return type.driver.devicePorts(node?.config ?? const {});
  }

  /// What is plugged into each of a radio's antenna jacks: one of the operator's antennas, or a
  /// switch's radio port. Edited on the radio's listed entry, since every receiver of a radio
  /// shares its jacks.
  List<Map<String, dynamic>> _radioJackWiring(BuildContext context, EquipmentNode? node) {
    if (node == null || _cat.deviceEntryFor(node.uuid) != node.uuid) return const [];
    final st = context.t.settings.station;
    final feeds = _cat.wiringFeeds(node);
    final wired = _cat.wiringFormValues(node);
    return [
      {'type': 'header', 'style': 'category', 'title': st.radioJacksHeader},
      for (final jack in _cat.jackNames(node.uuid))
        {
          'type': 'field',
          'fieldType': 'select',
          'key': switchAntennaNodeConfigKey(jack),
          'label': jack,
          'options': _feedOptions(st, feeds, switchAntennaNodeConfigKey(jack), wired: wired),
        },
    ];
  }

  /// [elements] with the wiring picker's two options counted from what the
  /// switch actually reported, rather than from the catalogue's defaults.
  ///
  /// The driver labels them for an 8x2 because that is all it can know
  /// before anything is connected. An 8x1 reports one device port and would
  /// otherwise be offered "8 Antennas, 2 Radios" — a count of something the
  /// operator can see is wrong, on the one field whose whole job is matching
  /// the box in front of them.
  ///
  /// Labels only, like [_annotateChannels]: the values stay the driver's, so
  /// a form saved while connected stores exactly what one saved without a
  /// connection does.
  List<Map<String, dynamic>> _annotateSwitchLayout(List<Map<String, dynamic>> elements, EquipmentNode? node, BuildContext context) {
    if (node == null) return elements;
    final state = _cat.stateFor(node.uuid);
    final antennas = state.switchAntennas.length;
    final radios = state.switchPorts.length;
    if (antennas == 0 || radios == 0) return elements;
    final st = context.t.settings.station;

    return [
      for (final element in elements)
        if (element['key'] != switchLayoutConfigKey || element['options'] is! List)
          element
        else
          {
            ...element,
            'options': [
              for (final option in (element['options'] as List).cast<Map<String, dynamic>>())
                switch (option['value']) {
                  switchLayoutDevicePorts => {...option, 'label': st.switchLayoutSides(antennas: antennas, radios: radios)},
                  switchLayoutAntennaPorts => {...option, 'label': st.switchLayoutSides(antennas: radios, radios: antennas)},
                  _ => option,
                },
            ],
          },
    ];
  }

  /// The last row of Connection, for saved equipment: Connect or
  /// Disconnect, and beside it what the connection says — why it failed,
  /// that it is getting there, or what the equipment reports once it is up.
  ///
  /// Connect reaches the equipment as SAVED, not as edited in the form, as
  /// the station row's plug does. Here as well as on that row: Connect
  /// pressed in this pane fails where the row's own message is out of sight.
  Map<String, dynamic> _connectionRow(BuildContext context, EquipmentNode node) {
    final st = context.t.settings.station;
    final state = _cat.stateFor(node.uuid);
    final connected = state.status == EquipmentStatus.connected;
    // Green for a connection that is up and well, red for one that failed or
    // has a problem, as the station rows color them.
    final healthy = connected && !state.stale && state.problem == null;
    final troubled = state.status == EquipmentStatus.error || (connected && (state.stale || state.problem != null));
    return {
      'type': 'row',
      'elements': [
        {
          'type': 'action',
          'style': 'plain',
          'key': connected ? _disconnectAction : _connectAction,
          'label': connected ? st.disconnect : st.connect,
          // The plug the station row draws, and in its colors.
          'icon': connected ? 'power-plug' : 'power-plug-off',
          if (connected) 'tone': 'connected',
          'flex': 0,
          'busy': state.status == EquipmentStatus.connecting || state.status == EquipmentStatus.disconnecting,
        },
        {'type': 'markdown', 'text': _connectionStatus(context, node, state), if (healthy) 'tone': 'connected' else if (troubled) 'tone': 'error'},
      ],
    };
  }

  String _connectionStatus(BuildContext context, EquipmentNode node, EquipmentState state) {
    final st = context.t.settings.station;
    return switch (state.status) {
      EquipmentStatus.connecting => st.statusConnecting,
      EquipmentStatus.disconnecting => st.statusDisconnecting,
      EquipmentStatus.error => state.error ?? st.statusError,
      EquipmentStatus.disconnected => st.statusDisconnected,
      // An amplifier that has gone quiet has most often been switched off.
      EquipmentStatus.connected when state.stale && _cat.typeFor(node)?.category == kCategoryAmplifier => st.amplifierOff,
      EquipmentStatus.connected when state.stale => st.statusStale,
      EquipmentStatus.connected => state.problem ?? _liveSummary(context, node, state) ?? st.statusConnected,
    };
  }

  /// What the equipment itself has said, in a line: a radio's mode and
  /// frequency, where a rotator points, where a GPS receiver is or that it
  /// is still searching, what a switch routes, how many devices a server
  /// carries. Null before it has said any of it.
  String? _liveSummary(BuildContext context, EquipmentNode node, EquipmentState state) {
    final st = context.t.settings.station;
    final vfo = state.vfo;
    if (vfo.freqKHz != null || vfo.mode != null) return [?vfo.mode, if (vfo.freqKHz case final khz?) fmtFreq(khz)].join('  ');
    if (state.rotator case final position?) return _rotatorReading(st, position, elevation: rotatorHasElevation(node.config), short: false);
    if (state.gps case final gps?) return _gpsReading(context, gps);
    if (state.amplifier case final amplifier?) return _amplifierSummary(st, amplifier);
    if (state.switchPorts.isNotEmpty) {
      return [
        for (final port in state.switchPorts)
          if (state.switchAntennas.where((antenna) => antenna.key == port.selectedAntennaKey).firstOrNull case final antenna?)
            st.connectionRouted(port: port.label, antenna: _switchAntennaLabel(node, antenna)),
      ].join(', ');
    }
    if (state.channels.isNotEmpty && _cat.typeFor(node)?.category == kCategoryStationController) {
      return st.connectionDevices(count: state.channels.length);
    }
    return null;
  }

  /// A GPS receiver's reading, in a line: its square and satellites, or that
  /// it is still searching.
  String _gpsReading(BuildContext context, GpsReading gps) {
    final st = context.t.settings.station;
    final satellites = gps.satellites == null ? null : st.gpsSatellites(count: gps.satellites!);
    if (gps.hasFix) {
      final grid = gridForLocation(gps.latitude!, gps.longitude!);
      return satellites == null ? grid : st.gpsFix(grid: grid, satellites: satellites);
    }
    return satellites == null ? st.gpsSearching : st.gpsSearchingWith(satellites: satellites);
  }

  /// The Current State section for a saved rotator: where it points, a
  /// heading to turn it to, and Connect or Disconnect in the band.
  ///
  /// Unlike the switch's section it shows while disconnected too, its
  /// controls greyed: a rotator is turned from this pane, so the pane is
  /// where the operator connects it — and controls that vanish leave them
  /// nothing saying how to get them back. Connect reaches the rotator as
  /// SAVED, not as edited in the form. Unlike a switch's pickers, the readout DOES
  /// follow the rotator while the pane is open — the editor republishes its
  /// elements every [_rotatorReadoutRefresh] — because a heading is mostly
  /// watched while it changes. The target boxes are commands' arguments, not
  /// settings: their keys never reach the stored record
  /// ([isRotatorFormKey]), and Turn sends them on the spot.
  List<Map<String, dynamic>> _rotatorCurrentState(BuildContext context, EquipmentNode? node) {
    if (node == null) return const [];
    final state = _cat.stateFor(node.uuid);
    final connected = state.status == EquipmentStatus.connected;
    // A stale heading is where the antenna WAS: shown as current, it is a
    // turn the operator plans from a place the mast may have left.
    final live = connected && !state.stale;
    final st = context.t.settings.station;
    final elevation = rotatorHasElevation(node.config);
    final position = live ? state.rotator : null;
    // A phone-width pane fits four controls on one row only with the short
    // labels, and the heading in the band only with the short units.
    final short = !ShirtSize.of(context).isTwoPane;

    return [
      {
        'type': 'header',
        'style': 'category',
        'title': !connected
            ? st.rotatorCurrentStateHeader(position: st.rotatorDisconnected)
            : !live
            ? st.rotatorCurrentStateHeader(position: st.rotatorNotResponding)
            : position == null
            ? st.switchCurrentStateHeader
            : st.rotatorCurrentStateHeader(
                position: _rotatorReading(st, position, elevation: elevation, short: short),
              ),
      },
      // Why no heading comes is the driver's problem, which the status beside
      // Connect says; with none, the controller simply has not answered yet.
      if (live && position == null && state.problem == null) {'type': 'markdown', 'text': st.rotatorNoReading},
      {
        'type': 'row',
        'elements': [
          {
            'type': 'field',
            'fieldType': 'number',
            'key': _rotatorTargetAzimuthKey,
            'label': short ? st.rotatorTargetAzimuthShort : st.rotatorTargetAzimuth,
            'disabled': !live,
          },
          if (elevation)
            {
              'type': 'field',
              'fieldType': 'number',
              'key': _rotatorTargetElevationKey,
              'label': short ? st.rotatorTargetElevationShort : st.rotatorTargetElevation,
              'disabled': !live,
            },
          {'type': 'action', 'key': _rotatorTurnAction, 'label': st.rotatorTurn, 'flex': 0, 'disabled': !live},
          {'type': 'action', 'key': _rotatorStopAction, 'label': st.rotatorStop, 'flex': 0, 'disabled': !connected},
        ],
      },
    ];
  }

  /// Runs Turn, Stop, Connect or Disconnect for [node] with the form's
  /// current [values]. Null for any other action, which is the transport's
  /// to run.
  ///
  /// The target boxes are checked here rather than by the form's validator,
  /// which runs on Save — and a heading the operator typed and never sent
  /// must not stop them saving a renamed rotator.
  FormActionResult? _runRotatorAction(BuildContext context, EquipmentNode? node, String actionKey, Map<String, dynamic> values) {
    if (node == null || !_rotatorActions.contains(actionKey)) return null;
    if (actionKey == _connectAction) {
      unawaited(_cat.connect(node.uuid));
      return const FormActionResult();
    }
    if (actionKey == _disconnectAction) {
      unawaited(_cat.disconnect(node.uuid));
      return const FormActionResult();
    }
    if (actionKey == _rotatorStopAction) {
      _cat.stopRotator(node.uuid);
      return const FormActionResult();
    }
    final st = context.t.settings.station;
    final azimuth = values[_rotatorTargetAzimuthKey];
    if (azimuth is! num || azimuth < 0 || azimuth > 360) return FormActionResult(message: st.rotatorAzimuthInvalid);
    final elevation = rotatorHasElevation(node.config) ? values[_rotatorTargetElevationKey] : null;
    if (elevation != null && (elevation is! num || elevation < 0 || elevation > rotatorElevationCeiling)) {
      return FormActionResult(message: st.rotatorElevationInvalid);
    }
    final target = _cat.rotateTo(node.uuid, azimuth: azimuth, elevation: elevation as num?);
    // The node's limits turn a heading past them to the nearer one; the box
    // still saying what was typed is the operator's only other account of it.
    final held =
        target != null &&
        (rotatorHeadingGap(target.azimuth, azimuth.round()) > 0 || (target.elevation != null && target.elevation != (elevation as num).round()));
    if (!held) return const FormActionResult();
    return FormActionResult(
      message: st.rotatorHeldAtLimit(heading: _rotatorReading(st, target, elevation: rotatorHasElevation(node.config), short: false)),
    );
  }
}

/// Where [position] points, as the editor's header and its messages say it.
String _rotatorReading(Translations$settings$station$en st, RotatorPosition position, {required bool elevation, required bool short}) => [
  short ? st.rotatorAzimuthReadingShort(degrees: position.azimuth) : st.rotatorAzimuthReading(degrees: position.azimuth),
  if (elevation && position.elevation != null)
    short ? st.rotatorElevationReadingShort(degrees: position.elevation!) : st.rotatorElevationReading(degrees: position.elevation!),
].join(', ');

const _rotatorTargetAzimuthKey = 'rotatorTargetAzimuth';
const _rotatorTargetElevationKey = 'rotatorTargetElevation';
const _newAntennaAction = 'newAntenna:';
const _rotatorTurnAction = 'rotatorTurn';
const _rotatorStopAction = 'rotatorStop';
const _connectAction = 'equipmentConnect';
const _disconnectAction = 'equipmentDisconnect';
const _rotatorActions = {_rotatorTurnAction, _rotatorStopAction, _connectAction, _disconnectAction};

/// How often an open editor for saved equipment rereads its state — the
/// connection's status beside Connect, and a rotator's heading.
const _stateReadoutRefresh = Duration(seconds: 1);

/// [elements] with each address beside the setting that completes it, on
/// one row, for every equipment editor: a network pairing's host and the
/// number field after it (its port, under whichever key the transport keeps
/// it), two to one, and a login's user and password, half each. A
/// [rotator] pairs more: its serial port and speed, its azimuth and
/// elevation offsets, and each axis's limits. The row takes the first
/// field's `visibleWhen`, so it hides with the pairing it belongs to; a
/// member keeps its own, so an elevation offset still hides beside its
/// azimuth one.
List<Map<String, dynamic>> _addressRows(List<Map<String, dynamic>> elements, {required bool rotator}) {
  ({int first, int next})? pairs(Map<String, dynamic> first, Map<String, dynamic> next) => switch (first['key']) {
    'host' when next['fieldType'] == 'number' => (first: 2, next: 1),
    'username' || 'user' when next['key'] == 'password' => (first: 1, next: 1),
    'port' when rotator && next['key'] == 'baudRate' => (first: 7, next: 3),
    rotatorAzimuthOffsetConfigKey when rotator && next['key'] == rotatorElevationOffsetConfigKey => (first: 1, next: 1),
    rotatorAzimuthMinConfigKey when rotator && next['key'] == rotatorAzimuthMaxConfigKey => (first: 1, next: 1),
    rotatorElevationMinConfigKey when rotator && next['key'] == rotatorElevationMaxConfigKey => (first: 1, next: 1),
    _ => null,
  };
  final paired = <Map<String, dynamic>>[];
  for (var index = 0; index < elements.length; index++) {
    final element = elements[index];
    final next = index + 1 < elements.length ? elements[index + 1] : null;
    final flex = next == null ? null : pairs(element, next);
    if (next != null && flex != null) {
      paired.add({
        'type': 'row',
        if (element['visibleWhen'] != null) 'visibleWhen': element['visibleWhen'],
        'elements': [
          {...element, 'flex': flex.first},
          {...next, 'flex': flex.next},
        ],
      });
      index++;
    } else {
      paired.add(element);
    }
  }
  return paired;
}

/// Whether [key] is one of the rotator's command boxes rather than a
/// setting — see [_rotatorCurrentState].
bool isRotatorFormKey(String key) => key == _rotatorTargetAzimuthKey || key == _rotatorTargetElevationKey;

/// A radio editor's Full Duplex, the radio's own state rather than a setting of the entry: it is
/// sent as it is touched, and never stored ([_radioOwnSettings]).
const _fullDuplexFormKey = 'fullDuplex';

/// Whether [key] is a command an editor sends as it is touched rather than a setting it saves.
bool isEditorCommandFormKey(String key) => isRotatorFormKey(key) || key == _fullDuplexFormKey;
