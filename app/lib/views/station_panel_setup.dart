// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The station's Audio, Band Scope, Keying & Data: one row in Current Configuration saying
// how the station is operated, and the dialog behind it holding every choice
// of where the sets' radios are heard and keyed (docs/design/audio.md § 11).

part of 'station_panel.dart';

extension _AudioSetup on StationPanel {
  /// The row, after the sets' radios and before what their antennas depend on: its second line
  /// says what the choices add up to, and a tap opens them. The mix's button sits at its end, in
  /// the slot the other rows give their plug. Absent while the station has nothing to choose,
  /// rather than opening an empty dialog.
  Widget? _audioSetupRow(BuildContext context, {required Color ground}) {
    if (_audioSetupGroups(context).isEmpty) return null;
    final st = context.t.settings.station;
    return Material(
      color: ground,
      child: CurrentRowFrame(
        trailing: AudioMixingRow.shows(services) ? AudioMixingRow(services: services) : null,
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
    // Under Custom the radios' own picks say it; a radio opened only for the modems is not heard.
    bool talked(String uuid) => _cat.talksThroughHalo(uuid) || _cat.talkCard(uuid) != null;
    final shapes = {for (final uuid in _setupRadios) (_cat.operatorHears(uuid), talked(uuid))};
    final audio = switch (_cat.operatorAudio) {
      OperatorAudio.radio => st.audioSetupAllOnRadio,
      OperatorAudio.listen => st.audioSetupListenHere,
      OperatorAudio.here => st.audioSetupAllHere,
      OperatorAudio.custom => switch (shapes.length) {
        0 => st.audioSetupAllOnRadio,
        1 => switch (shapes.single) {
          (false, false) => st.audioSetupAllOnRadio,
          (true, false) => st.audioSetupListenHere,
          (true, true) => st.audioSetupAllHere,
          (false, true) => st.audioSetupCustom,
        },
        _ => st.audioSetupCustom,
      },
    };
    // A key on the radio's own device (another slice, a K4's Sub) is still the radio keying.
    final keyer = _cat.designatedKeyerNode;
    final radio1 = _cat.localRadio1;
    final cw = keyer != null && (radio1 == null || _cat.deviceEntryFor(keyer.uuid) != _cat.deviceEntryFor(radio1));
    final voice = _cat.voiceMessagesAreLocal && _cat.computerVoiceAudio != null && _cat.keyer('A').voiceKeyingSource.fromComputer;
    // Data is on until a radio's answer says None (audio.md § 11.3).
    final data =
        services.settings.experimentEnabled('modem') /* stored key, see experiments.yaml */ && _setupRadios.any((uuid) => _cat.dataAnswer(uuid) != false);
    return switch ((cw, voice, data)) {
      (true, true, true) => st.audioSetupPlusCwVoiceData(audio: audio),
      (true, true, false) => st.audioSetupPlusCwVoice(audio: audio),
      (true, false, true) => st.audioSetupPlusCwData(audio: audio),
      (true, false, false) => st.audioSetupPlusCw(audio: audio),
      (false, true, true) => st.audioSetupPlusVoiceData(audio: audio),
      (false, true, false) => st.audioSetupPlusVoice(audio: audio),
      (false, false, true) => st.audioSetupPlusData(audio: audio),
      (false, false, false) => audio,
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

    final answer = _cat.operatorAudio;
    // The arrangement's answer (audio.md § 11.4): asked only where audio can come through here.
    final yourAudio = [
      if (radioAudioAvailable(services.settings))
        Padding(
          padding: const EdgeInsets.only(bottom: Space.md),
          child: DropdownButtonFormField<OperatorAudio>(
            key: ValueKey('operatorAudio:$answer'),
            isExpanded: true,
            initialValue: answer,
            icon: dropdownTrailingIcon,
            decoration: poloFieldDecoration(context, st.audioSetupYourAudioQuestion),
            menuMaxHeight: dropdownMenuMaxHeight(context),
            items: [
              // Under SO2R both radios answer as one: their audio meets either here or in the
              // SO2R device that switches the headphones and mic between them (audio.md § 11.4).
              for (final (option, label) in [
                (OperatorAudio.radio, radio2 == null ? st.audioSetupAnswerRadio : st.audioSetupAnswerSo2rDevice),
                (OperatorAudio.listen, radio2 == null ? st.audioSetupAnswerListen : st.audioSetupAnswerSo2rListen),
                (OperatorAudio.here, st.audioSetupAnswerHere),
                (OperatorAudio.custom, st.audioSetupAnswerCustom),
              ])
                DropdownMenuItem(
                  value: option,
                  child: Text(label, overflow: TextOverflow.ellipsis),
                ),
            ],
            onChanged: (picked) => picked == null || picked == answer ? null : unawaited(_cat.setOperatorAudio(picked)),
          ),
        ),
    ];
    final you = [
      if (answer.receive != false && _cat.radiosThroughComputer.isNotEmpty)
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
            picker: cwKeyPicker(context, services, keys: keys, label: named('A', st.audioSetupKeyer)),
            controls: [cwKeyingOptionsButton(context)],
          ),
        ),
      if (radio2 != null && keys.isNotEmpty) _radio2PickRow(context, kCategoryKey, keys, inset: inset, label: named('B', st.audioSetupKeyer)),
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
    // Each set's radio its own answer: the modems on this computer read and send on it, or none do.
    final data = [
      if (services.settings.experimentEnabled('modem') /* stored key, see experiments.yaml */ )
        for (final (set, uuid) in [('A', radio1), ('B', radio2)])
          if (uuid != null)
            if (_cat.nodeFor(uuid) case final node?)
              Padding(
                padding: const EdgeInsets.only(bottom: Space.md),
                child: DropdownButtonFormField<bool>(
                  key: ValueKey('data:$uuid:${_cat.dataAnswer(uuid)}'),
                  isExpanded: true,
                  initialValue: _cat.dataAnswer(uuid) ?? true,
                  icon: dropdownTrailingIcon,
                  decoration: poloFieldDecoration(context, named(set, _displayName(node))),
                  menuMaxHeight: dropdownMenuMaxHeight(context),
                  items: [
                    DropdownMenuItem(value: false, child: Text(st.audioSetupDataNone, overflow: TextOverflow.ellipsis)),
                    DropdownMenuItem(value: true, child: Text(st.audioSetupDataHere, overflow: TextOverflow.ellipsis)),
                  ],
                  onChanged: (on) => on == null ? null : unawaited(_cat.setDataAnswer(uuid, on)),
                ),
              ),
    ];
    // Each set's radio under its own name: where it is heard, where its microphone is, and how it
    // is keyed.
    final devices = [
      for (final (set, uuid) in [('A', radio1), ('B', radio2)])
        if (uuid != null)
          if ([?_radioAudioRow(context, uuid, inset: inset), ?_pttRow(context, uuid, inset: inset)] case final rows when rows.isNotEmpty) ...[
            if (_cat.nodeFor(uuid) case final node?) _setupSubheading(context, named(set, _displayName(node))),
            ...rows,
          ],
    ];
    // Per set's radio, under its name only when there are two: where its spectrum comes from, and
    // the receivers heard beside it.
    List<Widget> perRadio(List<Widget> Function(String uuid, String? radio) rowsFor) => [
      for (final (set, radio, uuid) in [('A', null, radio1), ('B', radio2, radio2)])
        if (uuid != null)
          if (rowsFor(uuid, radio) case final rows when rows.isNotEmpty) ...[
            if (radio2 != null)
              if (_cat.nodeFor(uuid) case final node?) _setupSubheading(context, named(set, _displayName(node))),
            ...rows,
          ],
    ];
    final scope = perRadio((uuid, radio) => [?_scopeRow(context, uuid, radio: radio, inset: inset)]);
    final receivers = perRadio((uuid, radio) => _secondReceiverRows(context, uuid, radio: radio, inset: inset));

    return [
      for (final (title, rows) in [
        (st.audioSetupYourAudio, yourAudio),
        (st.audioSetupYou, you),
        (st.audioSetupTwoRadios, twoRadios),
        (st.audioSetupBandScope, scope),
        (st.audioSetupCw, cw),
        (st.audioSetupVoice, voice),
        (st.audioSetupData, data),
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
