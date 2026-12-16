// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The station's Audio, CW and Data: one row in Current Configuration saying
// how the station is operated, and the dialog behind it holding every choice
// of where the sets' radios are heard and keyed (docs/design/audio.md § 11).

part of 'station_panel.dart';

extension _AudioSetup on StationPanel {
  /// The row, after the sets' radios and before what their antennas depend on: its second line
  /// says what the choices add up to, and a tap opens them. Absent while the station has nothing
  /// to choose, rather than opening an empty dialog.
  Widget? _audioSetupRow(BuildContext context, {required Color ground}) {
    if (_audioSetupGroups(context).isEmpty) return null;
    final st = context.t.settings.station;
    return Material(
      color: ground,
      child: CurrentRowFrame(
        child: ListTile(
          leading: const Icon(MdiIcons.headset, size: 24),
          title: Text(st.audioSetup, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(_audioSetupSummary(context)),
          trailing: const Icon(MdiIcons.chevronRight),
          onTap: () => unawaited(_openAudioSetup(context)),
        ),
      ),
    );
  }

  /// The sets' radios of this station: radio1's, then SO2R's Radio B.
  List<String> get _setupRadios => [?_cat.localRadio1, ?_cat.radio2];

  /// Where the operator listens and talks across the sets' radios, then what this computer keys
  /// besides: "All on the radio", "Listening here, mic on the radio, plus CW here". Sets that
  /// differ are a custom mix.
  String _audioSetupSummary(BuildContext context) {
    final st = context.t.settings.station;
    bool heard(String uuid) => _cat.hearsInHalo(uuid) || _cat.heardCard(uuid) != null;
    bool talked(String uuid) => _cat.talksThroughHalo(uuid) || _cat.talkCard(uuid) != null;
    final shapes = {for (final uuid in _setupRadios) (heard(uuid), talked(uuid))};
    final audio = switch (shapes.length) {
      0 => st.audioSetupAllOnRadio,
      1 => switch (shapes.single) {
        (false, false) => st.audioSetupAllOnRadio,
        (true, false) => st.audioSetupListenHere,
        (true, true) => st.audioSetupAllHere,
        (false, true) => st.audioSetupCustom,
      },
      _ => st.audioSetupCustom,
    };
    // A key on the radio's own device (another slice, a K4's Sub) is still the radio keying.
    final keyer = _cat.designatedKeyerNode;
    final radio1 = _cat.localRadio1;
    final cw = keyer != null && (radio1 == null || _cat.deviceEntryFor(keyer.uuid) != _cat.deviceEntryFor(radio1));
    final voice = _cat.voiceMessagesAreLocal && _cat.computerVoiceAudio != null && _cat.keyer('A').voiceKeyingSource.fromComputer;
    return switch ((cw, voice)) {
      (true, true) => st.audioSetupPlusCwVoice(audio: audio),
      (true, false) => st.audioSetupPlusCw(audio: audio),
      (false, true) => st.audioSetupPlusVoice(audio: audio),
      (false, false) => audio,
    };
  }

  /// The choices behind the row, each group shown only where the station has something to choose:
  /// the operator's own devices, the SO2R switcher, what keys CW and voice messages, where each
  /// radio is heard and talked through, and the receivers beside the sets' radios. Each applies
  /// as it changes.
  Future<void> _openAudioSetup(BuildContext context) => showHaloDialog<void>(
    context: context,
    builder: (dialogContext) => HaloDialog(
      wide: true,
      title: Text(dialogContext.t.settings.station.audioSetup),
      content: ListenableBuilder(
        listenable: Listenable.merge([_cat, services.settings, services.peerRemoteRadios]),
        builder: (context, _) => SingleChildScrollView(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: _audioSetupGroups(context)),
        ),
      ),
      cancel: TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: Text(dialogContext.t.common.done)),
    ),
  );

  List<Widget> _audioSetupGroups(BuildContext context) {
    final st = context.t.settings.station;
    const inset = EdgeInsets.zero;
    final so2r = services.settings.experimentEnabled('so2r') /* stored key, see experiments.yaml */;
    final radio1 = _cat.localRadio1;
    final radio2 = so2r ? _cat.radio2 : null;
    final keys = keyNodes(services);
    // A peer's radio plays what its own station picked, so its line is there for the messages,
    // not the pick. Recordings on this computer need no radio.
    final offersPhone = !_cat.voiceMessagesAreLocal || _cat.radio1OffersVoiceMemories || _cat.computerVoiceAudio != null;
    final offersPhoneB = _cat.keyer('B').offersVoiceMemories || _cat.computerVoiceAudio != null;
    String named(String set, String name) => radio2 == null ? name : st.so2rRadioName(radio: set, name: name);

    final you = [
      if (_cat.radiosThroughComputer.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(bottom: Space.md),
          child: Row(
            spacing: Space.md,
            children: [
              Expanded(child: StationAudioDevicePicker.output(services: services)),
              Expanded(child: StationAudioDevicePicker.microphone(services: services)),
            ],
          ),
        ),
    ];
    final twoRadios = [
      if (radio2 != null && (_cat.so2rSwitchNodes.isNotEmpty || _cat.so2rAudioRadio != null || _cat.so2rComputerSwitches))
        _so2rSwitchLine(context, inset: inset),
    ];
    final cw = [
      if (keys.isNotEmpty || _cat.peerOffersCwKeying)
        Padding(
          padding: const EdgeInsets.only(bottom: Space.md),
          child: _keyingLine(
            picker: cwKeyPicker(context, services, keys: keys, label: named('A', st.keyInUse)),
            controls: [cwKeyingOptionsButton(context)],
          ),
        ),
      if (radio2 != null && keys.isNotEmpty) _radio2PickRow(context, kCategoryKey, keys, inset: inset, label: named('B', st.keyInUse)),
    ];
    final voice = [
      if (offersPhone)
        Padding(
          padding: const EdgeInsets.only(bottom: Space.md),
          child: _phoneKeyingLine(context, radio: 'A'),
        ),
      if (radio2 != null && offersPhoneB)
        Padding(
          padding: const EdgeInsets.only(bottom: Space.md),
          child: _phoneKeyingLine(context, radio: 'B'),
        ),
    ];
    // Each set's radio under its own name: where it is heard and where its microphone is.
    final devices = [
      for (final (set, uuid) in [('A', radio1), ('B', radio2)])
        if (uuid != null)
          if (_radioAudioRow(context, uuid, inset: inset) case final row?) ...[
            if (_cat.nodeFor(uuid) case final node?) _setupSubheading(context, named(set, _displayName(node))),
            row,
          ],
    ];
    final receivers = [
      for (final (set, radio, uuid) in [('A', null, radio1), ('B', radio2, radio2)])
        if (uuid != null)
          if ([?_scopeRow(context, uuid, radio: radio, inset: inset), ..._secondReceiverRows(context, uuid, radio: radio, inset: inset)] case final rows
              when rows.isNotEmpty) ...[
            if (radio2 != null)
              if (_cat.nodeFor(uuid) case final node?) _setupSubheading(context, named(set, _displayName(node))),
            ...rows,
          ],
    ];

    return [
      for (final (title, rows) in [
        (st.audioSetupYou, you),
        (st.audioSetupTwoRadios, twoRadios),
        (st.audioSetupCw, cw),
        (st.audioSetupVoice, voice),
        (st.audioSetupDevices, devices),
        (st.audioSetupMoreReceivers, receivers),
      ])
        if (rows.isNotEmpty) ...[_setupHeading(context, title), ...rows],
    ];
  }

  Widget _setupHeading(BuildContext context, String title) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: Space.md, bottom: Space.md),
      child: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _setupSubheading(BuildContext context, String title) => Padding(
    padding: const EdgeInsets.only(bottom: Space.sm),
    child: Text(title, style: Theme.of(context).textTheme.labelLarge),
  );
}
