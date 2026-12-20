// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The Device Configuration rows of Audio, Band Scope, Keying & Data (docs/design/audio.md § 11.3, item 8):
// per set's radio, where its audio comes and goes, the channel it is heard from, the radio's own
// mic input, and how it is keyed.

part of 'station_panel.dart';

extension _DeviceRows on StationPanel {
  /// The devices the set's radio's audio comes and goes through: the radio's own stream, or one of
  /// this computer's sound cards (a radio on a USB codec). Chosen per set's radio, since a slice of
  /// a Flex is a receiver the radio's editor does not reach. Where the audio goes is Audio
  /// Routing's answer, so On the radio is a device only under Custom, and a direction the answer
  /// keeps on the radio is stated as the radio's speaker or microphone, shown even with no device
  /// to pick (audio.md § 11.4); Data on asks receive's device too, for the modems.
  ///
  /// Outside Custom, a direction the connection settles is said as where its audio goes: the
  /// radio's own stream as a statement, a card picked or paired on its own as a picker that reads so
  /// and still opens to the cards, since a pairing can be wrong. One nothing settles, or any while
  /// the radio reports a problem with its audio, is a picker in the caution color.
  Widget? _radioAudioRow(BuildContext context, String? uuid, {required EdgeInsets inset}) {
    if (uuid == null) return null;
    final st = context.t.settings.station;
    final caution = HaloTokens.fromTheme(Theme.of(context))['caution.text'];
    const onRadio = 'radio', onHere = 'here', cardPrefix = 'card:';
    final answer = _cat.operatorAudio;
    String overNetwork(String? channel) => channel == null ? st.audioOverNetwork : st.audioOverNetworkOn(channel: channel);
    String overCard(({String? id, String? name}) card, String? channel) {
      final name = card.name ?? card.id ?? '';
      return st.audioOverDevice(
        device: channel == null ? name : st.audioCardChannel(name: name, channel: channel),
      );
    }

    // A problem the radio reports with its audio makes no direction settled: it reads as one to
    // pick, as the radio's row says what is wrong.
    final problem = _cat.stateFor(uuid).audioProblem;
    final troubled = problem != null;
    final channels = _cat.stateFor(uuid).audioChannels;
    // A card picked that is not listed now stays shown by its name, rather
    // than reading as nothing picked.
    Widget choice(
      String label, {
      required String onTheRadio,
      required String? ownChannel,
      required bool own,
      required bool ownPicked,
      required List<Capability> cards,
      required ({String? id, String? name})? picked,
      required Future<void> Function(bool on) setOwn,
      required Future<void> Function(AudioDevice card) setCard,
      required bool? through,
      String? channel,
    }) {
      if (through == false) return _statedField(context, label, onTheRadio, key: ValueKey('$label:$uuid:onRadio'));
      final settled = answer != OperatorAudio.custom && through == true && !troubled;
      if (settled && picked == null && (own || ownPicked)) {
        return _statedField(context, label, overNetwork(ownChannel), key: ValueKey('$label:$uuid:stated'));
      }
      final value = switch (picked) {
        (:final id, name: _)? => '$cardPrefix$id',
        null => ownPicked ? onHere : onRadio,
      };
      // Under an answer that sends this direction through here, On the radio
      // is no device to pick: nothing picked yet reads as a prompt to pick one.
      final shown = through == true && value == onRadio ? null : value;
      final unsettled = shown == null || troubled;
      final listed = {for (final card in cards) card.key};
      final decoration = poloFieldDecoration(context, label);
      // Each choice as the menu lists it, and as the field reads once picked: a card by its name in
      // the menu, and as where the audio goes in the field.
      final options = <({String value, String item, String shown})>[
        if (own || ownPicked) (value: onHere, item: overNetwork(ownChannel), shown: overNetwork(ownChannel)),
        for (final card in cards)
          (
            value: '$cardPrefix${card.key}',
            item: card.name ?? card.key,
            shown: overCard((id: card.key, name: card.name), '$cardPrefix${card.key}' == value ? channel : null),
          ),
        if (picked case (:final id, :final name)? when !listed.contains(id)) (value: value, item: name ?? id ?? '', shown: overCard(picked, channel)),
        if (through == null) (value: onRadio, item: st.audioOnTheRadio, shown: st.audioOnTheRadio),
      ];
      return DropdownButtonFormField<String>(
        key: ValueKey('$label:$uuid:$value${settled && picked != null ? ':stated' : ''}'),
        isExpanded: true,
        initialValue: shown,
        icon: dropdownTrailingIcon,
        decoration: unsettled
            ? decoration.copyWith(
                labelStyle: TextStyle(color: caution),
                floatingLabelStyle: TextStyle(color: caution),
              )
            : decoration,
        hint: Text(
          st.audioPickDevice,
          overflow: TextOverflow.ellipsis,
          style: unsettled ? TextStyle(color: caution) : null,
        ),
        menuMaxHeight: dropdownMenuMaxHeight(context),
        selectedItemBuilder: (context) => [for (final option in options) Text(option.shown, overflow: TextOverflow.ellipsis)],
        items: [
          for (final option in options)
            DropdownMenuItem(
              value: option.value,
              child: Text(option.item, overflow: TextOverflow.ellipsis),
            ),
        ],
        onChanged: (pick) {
          if (pick == null || pick == value) return;
          if (pick.startsWith(cardPrefix)) {
            for (final card in cards) {
              if ('$cardPrefix${card.key}' == pick) unawaited(setCard(AudioDevice(id: card.key, name: card.name ?? card.key)));
            }
          } else {
            unawaited(setOwn(pick == onHere));
          }
        },
      );
    }

    final heardCards = _cat.computerCards(input: true);
    final talkCards = _cat.takesCardMicrophone(uuid) ? _cat.computerCards(input: false) : const <Capability>[];
    final heard = _cat.heardCard(uuid), talked = _cat.talkCard(uuid);
    final forModems = _cat.dataAnswer(uuid) != false && services.settings.experimentEnabled('modem') /* stored key, see experiments.yaml */;
    final receive = answer.receive == false && forModems ? true : answer.receive;
    // A card of two channels or more is heard from both, or from one of them into both ears.
    final stereo = heard != null && heardCards.any((card) => card.key == heard.id && card.inputs.length > 1);
    final heardChannel = _cat.heardChannel(uuid);
    String? channelName(AudioChannel channel) => switch (channel) {
      AudioChannel.both => null,
      AudioChannel.left => st.audioChannelLeft,
      AudioChannel.right => st.audioChannelRight,
    };
    final micField = answer.transmit == false ? _micInputField(context, uuid, st.transmitAudio) : null;
    final choices = [
      if (receive == false || _cat.offersReceiveAudio(uuid) || heardCards.isNotEmpty || heard != null)
        choice(
          st.receiveAudio,
          onTheRadio: st.audioSpeakerOnRadio,
          ownChannel: channels?.receive,
          own: _cat.offersReceiveAudio(uuid),
          ownPicked: _cat.hearsInHalo(uuid),
          cards: heardCards,
          picked: heard,
          setOwn: (on) => _cat.setHearsInHalo(uuid, on),
          setCard: (card) => _cat.setHeardCard(uuid, card),
          through: receive,
          channel: channelName(heardChannel),
        ),
      if (stereo && receive != false)
        DropdownButtonFormField<AudioChannel>(
          key: ValueKey('channel:$uuid:${heardChannel.name}'),
          isExpanded: true,
          initialValue: heardChannel,
          icon: dropdownTrailingIcon,
          decoration: poloFieldDecoration(context, st.audioChannel),
          menuMaxHeight: dropdownMenuMaxHeight(context),
          items: [
            for (final channel in AudioChannel.values)
              DropdownMenuItem(
                value: channel,
                child: Text(channelName(channel) ?? st.audioChannelBoth, overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: (channel) => channel == null ? null : unawaited(_cat.setHeardChannel(uuid, channel)),
        ),
      if (micField != null)
        micField
      else if (answer.transmit == false || _cat.offersTalkAudio(uuid) || talkCards.isNotEmpty || talked != null)
        choice(
          st.transmitAudio,
          onTheRadio: st.audioMicrophoneOnRadio,
          ownChannel: channels?.talk,
          own: _cat.offersTalkAudio(uuid),
          ownPicked: _cat.talksThroughHalo(uuid),
          cards: talkCards,
          picked: talked,
          setOwn: (on) => _cat.setTalksThroughHalo(uuid, on),
          setCard: (card) => _cat.setTalkCard(uuid, card),
          through: answer.transmit,
        ),
    ];
    if (choices.isEmpty) return null;
    final row = Row(
      spacing: Space.md,
      children: [for (final choice in choices) Expanded(child: choice)],
    );
    return Padding(
      padding: EdgeInsets.fromLTRB(inset.left, 0, inset.right, Space.md),
      // What is wrong, under the fields it makes unsettled: a channel the radio refused a stream
      // on stays named, as the slice is still on it, so the field alone reads as working.
      child: problem == null
          ? row
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Space.xs,
              children: [
                row,
                Text(
                  problem,
                  key: ValueKey('audioProblem:$uuid'),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: caution),
                ),
              ],
            ),
    );
  }

  /// The radio's own mic input, where Audio Routing keeps transmit on the radio and its driver
  /// reads which input is in use: a picker of the inputs the radio offers, each by the radio's own
  /// name for it, reading as the one in use. Null for a radio that does not say.
  Widget? _micInputField(BuildContext context, String uuid, String label) {
    final inputs = _cat.stateFor(uuid).micInputs;
    if (inputs == null || inputs.offered.isEmpty) return null;
    final st = context.t.settings.station;
    final current = inputs.current;
    final listed = [...inputs.offered, if (current != null && !inputs.offered.contains(current)) current];
    return DropdownButtonFormField<String>(
      key: ValueKey('$label:$uuid:mic:$current'),
      isExpanded: true,
      initialValue: current,
      icon: dropdownTrailingIcon,
      decoration: poloFieldDecoration(context, label),
      hint: Text(st.audioMicrophoneOnRadio, overflow: TextOverflow.ellipsis),
      menuMaxHeight: dropdownMenuMaxHeight(context),
      selectedItemBuilder: (context) => [for (final input in listed) Text(st.audioMicInputOnRadio(input: input), overflow: TextOverflow.ellipsis)],
      items: [
        for (final input in listed)
          DropdownMenuItem(
            value: input,
            child: Text(input, overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: (input) {
        if (input != null && input != current) _cat.setNodeMicInput(uuid, input);
      },
    );
  }

  /// How the set's radio is keyed: over its CAT connection, and by the keyer that keys its PTT
  /// for CW where one does. Stated, never a picker: there is no other way to key it to offer.
  Widget? _pttRow(BuildContext context, String? uuid, {required EdgeInsets inset}) {
    final node = uuid == null ? null : _cat.nodeFor(uuid);
    if (node == null || uuid == null) return null;
    final st = context.t.settings.station;
    final transport = _cat.typeFor(node)?.transportLabel;
    final overCat = transport == null ? st.audioPttOverCatPlain : st.audioPttOverCat(transport: transport);
    final keyer = _cat.designatedFor(kCategoryKey, radio: uuid == _cat.radio2 ? uuid : null);
    final keyerNode = keyer == null ? null : _cat.nodeFor(keyer);
    final keysPtt = switch (keyer == null ? null : _cat.connectedSession(keyer)) {
      KeyerPttSession(keysPtt: true) => true,
      _ => false,
    };
    final text = keysPtt && keyerNode != null ? st.audioPttKeyerForCw(how: overCat, keyer: _displayName(keyerNode)) : overCat;
    return Padding(
      padding: EdgeInsets.fromLTRB(inset.left, 0, inset.right, Space.md),
      child: _statedField(context, st.audioPtt, text, key: ValueKey('ptt:$uuid')),
    );
  }

  /// A device the connection settles, said rather than asked: a field's frame and label around
  /// its value, with nothing to open.
  Widget _statedField(BuildContext context, String label, String value, {Key? key}) => InputDecorator(
    key: key,
    decoration: poloFieldDecoration(context, label),
    child: Text(value, overflow: TextOverflow.ellipsis),
  );
}
