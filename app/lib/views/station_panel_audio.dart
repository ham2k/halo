// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A radio's audio in its equipment editor (docs/design/audio.md): hearing it
// in HaLo, talking through HaLo, and how far behind its audio may fall.
// Beside the station panel rather than in it, which is at its size budget.

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:halo_audio/halo_audio.dart' show AudioDevice, HaloAudio, HaloAudioException, matchAudioDevice;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';

import '../services/audio/radio_audio.dart';
import '../services/cat/driver.dart' show EquipmentDriver, splitMixKey;
import '../services/cat/cat_service.dart';
import '../services/cat/equipment.dart' show EquipmentNode, RadioVolume;
import '../services/halo_services.dart';

/// Offered under the experiment, where this device has the audio engine,
/// for a driver whose sessions carry the audio. Whether the radio is heard
/// in HaLo, and whether the operator talks through it, is each set's
/// (`StationPanel`'s set details): a radio of several receivers has one
/// editor and a choice per receiver. Where HaLo plays what it hears is the
/// operator's, not a radio's: their headphones, for every radio.
class RadioAudioEditorFields {
  RadioAudioEditorFields(HaLoServices services, EquipmentDriver driver, this._config) {
    hears = radioAudioAvailable(services.settings) && driver.carriesReceiveAudio;
    _shortest = driver.shortestReceiveAudioDelay;
  }

  final Map<String, dynamic> _config;
  late final bool hears;
  late final int _shortest;

  /// Under More: rarely touched once it suits the network the radio is
  /// reached over.
  List<Map<String, dynamic>> more(BuildContext context) {
    final st = context.t.settings.station;
    return [
      if (hears)
        {
          'type': 'field',
          'fieldType': 'select',
          'key': receiveAudioDelayConfigKey,
          'label': st.receiveAudioDelay,
          'description': st.receiveAudioDelayDescription,
          'options': [
            for (final (value, label) in [
              (40, st.receiveAudioDelay40),
              (100, st.receiveAudioDelay100),
              (250, st.receiveAudioDelay250),
              (500, st.receiveAudioDelay500),
            ])
              if (value >= _shortest) {'value': value, 'label': label},
          ],
        },
    ];
  }

  /// The delay shown as the one heard: what an unset one does, rather than
  /// as no choice, and the next one up from one this radio cannot hold to.
  Map<String, dynamic> get initial => {if (hears) receiveAudioDelayConfigKey: receiveAudioDelayFor(_config[receiveAudioDelayConfigKey], shortest: _shortest)};
}

/// The station's audio mixing, once any radio is heard ([shows]): a button at the end of Current
/// Configuration's Audio row, in the slot the other rows give their plug, opening a dialog of the
/// overall volume and each radio's level in the mix. It says what is muted on its face, in the
/// error color: a mute is kept across launches, and a station that comes back silent says why.
class AudioMixingRow extends StatelessWidget {
  const AudioMixingRow({super.key, required this.services});

  final HaLoServices services;

  @override
  Widget build(BuildContext context) {
    final st = context.t.settings.station;
    final cat = services.cat;
    final mutedRadios = [
      for (final radio in _bySet(cat))
        if (cat.mixMuted(radio.uuid)) _mixName(context, services, radio),
      for (final radio in _outputsHeard(services))
        for (final MapEntry(key: output, value: muted) in cat.stateFor(radio.uuid).radioVolumeMutes.entries)
          if (muted && cat.stateFor(radio.uuid).radioVolumes.containsKey(output)) _radioVolumeName(context, services, radio, output),
      for (final radio in _heardOnTheRadio(services))
        if ((cat.stateFor(radio.uuid).receiverAudio?.muted ?? false) && !cat.so2rSwitchesOnRadio(radio.uuid)) _mixName(context, services, radio),
    ];
    final muted = allMuted(cat)
        ? st.audioMixAllMuted
        : mutedRadios.isEmpty
        ? null
        : st.audioMixMuted(names: mutedRadios.join(', '));
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: kMinInteractiveDimension,
      child: IconButton(
        icon: Icon(
          muted == null ? MdiIcons.volumeHigh : MdiIcons.volumeOff,
          // The app has no hover tooltips, so the accessible name is the only place it is named.
          semanticLabel: muted == null ? st.audioMixing : st.audioMixingMuted(muted: muted),
          color: muted == null ? scheme.onSurfaceVariant : scheme.error,
        ),
        onPressed: () => unawaited(_open(context)),
      ),
    );
  }

  Future<void> _open(BuildContext context) => showHaloDialog<void>(
    context: context,
    builder: (dialogContext) => HaloDialog(
      wide: true,
      title: Text(dialogContext.t.settings.station.audioMixing),
      content: ListenableBuilder(
        listenable: Listenable.merge([services.cat, services.settings]),
        builder: (context, _) => SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: details(context, services, inset: EdgeInsets.zero, pickers: false),
          ),
        ),
      ),
      cancel: TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: Text(dialogContext.t.common.done)),
    ),
  );

  /// A radio's name in the mix: by its set and the radio's own name, as the
  /// operator tells the radios they work apart ("A: FLEX-6600"), the
  /// receiver on it left out. Only the sets' radios are in the mix.
  /// [radio]'s row in the mix, or its split's transmit side's with [splitSide]: the letter the rest
  /// of the app gives it — its logging set's under SO2R, the radio's own VFO while split, else its
  /// set's — then its name and the receiver it is heard on ("A: FLEX-6600 Slice C").
  static String _mixName(BuildContext context, HaLoServices services, EquipmentNode radio, {bool splitSide = false}) {
    final st = context.t.settings.station;
    final cat = services.cat;
    final letter = _mixLetter(services, radio, splitSide: splitSide);
    final channel = splitSide ? cat.splitSideChannel(radio.uuid) : cat.channelNameFor(radio);
    final name = cat.displayNameFor(radio);
    return st.audioMixRadioInSet(
      set: letter,
      name: channel == null ? name : st.audioMixRadioChannel(name: name, channel: channel),
    );
  }

  /// The letter [_mixName] gives [radio]'s row, or its split's transmit side's.
  static String _mixLetter(HaLoServices services, EquipmentNode radio, {bool splitSide = false}) {
    final cat = services.cat;
    final set = cat.setOfRadio(radio.uuid) ?? '';
    final vfo = services.radio.vfo(cat.vfoKeyFor(radio.uuid));
    return cat.radio2 != null || vfo.txFreq == null ? set : (vfo.listensOnB != splitSide ? 'B' : 'A');
  }

  /// [output]'s slider, named by its set's letter under SO2R, where two radios may each have one;
  /// not when both sets are on one radio, whose outputs are one.
  static String _radioVolumeName(BuildContext context, HaLoServices services, EquipmentNode radio, RadioVolume output) {
    final st = context.t.settings.station;
    final name = switch (output) {
      RadioVolume.volume => st.audioRadioVolume,
      RadioVolume.speaker => st.audioRadioSpeaker,
      RadioVolume.headphones => st.audioRadioHeadphones,
    };
    final shared = _heardOnTheRadio(services).where((other) => services.cat.outputDeviceOf(other.uuid) == services.cat.outputDeviceOf(radio.uuid)).length > 1;
    return services.cat.radio2 == null || shared ? name : st.audioMixRadioInSet(set: _mixLetter(services, radio), name: name);
  }

  /// [key]'s balance in the mix, as [_MixSlider] moves it.
  static _Balance _balanceOf(CatService cat, String key) => (
    value: cat.mixBalance(key),
    onChanged: (balance) => unawaited(cat.setMixBalance(key, balance)),
    onChangeEnd: (balance) => unawaited(cat.setMixBalance(key, balance, store: true)),
  );

  /// Whether the status bar holds the mix: a radio heard through this computer, or one heard on
  /// its own speaker at a volume its driver reads. A radio only talked to through this computer
  /// leaves it nothing to hear.
  static bool onStatusBar(HaLoServices services) => _bySet(services.cat).isNotEmpty || _heardOnTheRadio(services).isNotEmpty;

  /// Whether the mix is muted as a whole, as the operator can see and undo it: only while its
  /// Volume slider is there, since nothing heard on a radio's own speaker goes through the mix.
  static bool allMuted(CatService cat) => cat.mixVolumeMuted && cat.radiosThroughComputer.isNotEmpty;

  /// Whether Audio Mixing has anything to hold: a radio whose audio can come through this computer,
  /// or a set's radio heard on its own speaker whose volume or receiver audio its driver reads.
  static bool shows(HaLoServices services) => services.cat.radiosThroughComputer.isNotEmpty || _heardOnTheRadio(services).isNotEmpty;

  /// The sets' radios heard on their own speaker or headphones, whose volume or receiver audio their driver reads,
  /// set A's first: the volume the operator hears them at is the radio's, not the mix's. Under the
  /// audio experiment, with the rest of Audio Mixing, until it ships.
  static List<EquipmentNode> _heardOnTheRadio(HaLoServices services) => [
    if (services.settings.experimentEnabled('audio') /* stored key, see experiments.yaml */ )
      for (final uuid in [?services.cat.localRadio1, ?services.cat.radio2])
        if (services.cat.nodeFor(uuid) case final radio?
            when (services.cat.stateFor(uuid).radioVolumes.isNotEmpty || services.cat.stateFor(uuid).receiverAudio != null) &&
                !services.cat.heardThroughComputer(uuid))
          radio,
  ];

  /// [_heardOnTheRadio], one per radio: two sets on one radio (two slices of a Flex) hear the same
  /// speaker and headphones, and get one set of controls for them.
  static List<EquipmentNode> _outputsHeard(HaLoServices services) {
    final seen = <String>{};
    return [
      for (final radio in _heardOnTheRadio(services))
        if (seen.add(services.cat.outputDeviceOf(radio.uuid))) radio,
    ];
  }

  /// The radios in the mix, set A's first.
  static List<EquipmentNode> _bySet(CatService cat) => [
    for (final radio in cat.radiosThroughComputer)
      if (cat.heardThroughComputer(radio.uuid)) radio,
  ]..sort((a, b) => (cat.isRadio1(a.uuid) ? 0 : 1).compareTo(cat.isRadio1(b.uuid) ? 0 : 1));

  /// The mix's rows: the overall volume, each radio's level, then where the mix plays and the
  /// microphone it takes — left out without [pickers], as Audio Mixing's dialog, Radio Controls and
  /// the status bar all do, the devices being the Audio dialog's. Without [balances],
  /// for the status bar's menu, the rows hold levels alone.
  static List<Widget> details(BuildContext context, HaLoServices services, {required EdgeInsets inset, bool pickers = true, bool balances = true}) {
    final cat = services.cat;
    // The sliders sit close, one group; the device pickers below keep their gap.
    Widget row(Widget child) => Padding(padding: EdgeInsets.fromLTRB(inset.left, 0, inset.right, 0), child: child);
    return [
      // The mix's own volume, only where a radio's audio can come through it: beside Radio Volume
      // alone it would move nothing the operator hears.
      if (cat.radiosThroughComputer.isNotEmpty)
        row(
          _MixSlider(
            label: context.t.settings.station.audioVolume,
            strong: true,
            roomForBalance: balances,
            muted: cat.mixVolumeMuted,
            onMuted: (muted) => unawaited(cat.setMixVolumeMuted(muted)),
            value: cat.mixVolume,
            onChanged: (volume) => unawaited(cat.setMixVolume(volume)),
            onChangeEnd: (volume) => unawaited(cat.setMixVolume(volume, store: true)),
          ),
        ),
      for (final radio in _bySet(cat))
        row(
          _MixSlider(
            label: _mixName(context, services, radio),
            muted: cat.mixMuted(radio.uuid),
            onMuted: (muted) => unawaited(cat.setMixMuted(radio.uuid, muted)),
            value: cat.mixLevel(radio.uuid),
            onChanged: (level) => unawaited(cat.setMixLevel(radio.uuid, level)),
            onChangeEnd: (level) => unawaited(cat.setMixLevel(radio.uuid, level, store: true)),
            balance: balances ? _balanceOf(cat, radio.uuid) : null,
            roomForBalance: balances,
          ),
        ),
      // A split's transmit side, under its radio: muted until the operator unmutes it.
      for (final radio in _bySet(cat))
        if (cat.splitSideInMix(radio.uuid))
          row(
            _MixSlider(
              label: _mixName(context, services, radio, splitSide: true),
              muted: cat.mixMuted(splitMixKey(radio.uuid)),
              onMuted: (muted) => unawaited(cat.setMixMuted(splitMixKey(radio.uuid), muted)),
              value: cat.mixLevel(splitMixKey(radio.uuid)),
              onChanged: (level) => unawaited(cat.setMixLevel(splitMixKey(radio.uuid), level)),
              onChangeEnd: (level) => unawaited(cat.setMixLevel(splitMixKey(radio.uuid), level, store: true)),
              balance: balances ? _balanceOf(cat, splitMixKey(radio.uuid)) : null,
              roomForBalance: balances,
            ),
          ),
      // Each radio heard on its own speaker, at its own volume: one slider, or a Flex's two. Set on
      // the radio, so it has no balance of the mix's, and a mute only where the radio has one.
      for (final radio in _outputsHeard(services))
        for (final output in RadioVolume.values)
          if (cat.stateFor(radio.uuid).radioVolumes[output] case final level?)
            row(
              _MixSlider(
                label: _radioVolumeName(context, services, radio, output),
                icon: output == RadioVolume.headphones ? MdiIcons.headphones : MdiIcons.volumeHigh,
                value: level,
                muted: cat.stateFor(radio.uuid).radioVolumeMutes[output] ?? false,
                onMuted: cat.stateFor(radio.uuid).radioVolumeMutes.containsKey(output)
                    ? (muted) => cat.setNodeRadioVolumeMuted(radio.uuid, output, muted)
                    : null,
                onChanged: (level) => cat.setNodeRadioVolume(radio.uuid, output, level),
                roomForBalance: balances,
              ),
            ),
      // Then each radio's receiver as the radio mixes it — a Flex slice's level, pan and mute. While
      // SO2R switches the slices on the radio, their mute and pan are its, and only the level is
      // the operator's.
      for (final radio in _heardOnTheRadio(services))
        if (cat.stateFor(radio.uuid).receiverAudio case final audio?)
          row(
            _MixSlider(
              label: _mixName(context, services, radio),
              value: audio.level,
              muted: !cat.so2rSwitchesOnRadio(radio.uuid) && (audio.muted ?? false),
              onMuted: audio.muted == null || cat.so2rSwitchesOnRadio(radio.uuid) ? null : (muted) => cat.setNodeReceiverMuted(radio.uuid, muted),
              onChanged: (level) => cat.setNodeReceiverLevel(radio.uuid, level),
              balance: balances && !cat.so2rSwitchesOnRadio(radio.uuid)
                  ? (
                      value: audio.balance,
                      onChanged: (balance) => cat.setNodeReceiverBalance(radio.uuid, balance),
                      onChangeEnd: (balance) => cat.setNodeReceiverBalance(radio.uuid, balance),
                    )
                  : null,
              roomForBalance: balances,
            ),
          ),
      // Each radio's own transmit monitor, last, for a radio whose driver reads it: set on the
      // radio, so it has no mute or balance of the mix's.
      for (final radio in _bySet(cat))
        if (cat.stateFor(radio.uuid).monitorLevel case final level?)
          row(
            _MixSlider(
              label: context.t.settings.station.audioMixRadioInSet(set: _mixLetter(services, radio), name: context.t.settings.station.audioMonitor),
              icon: MdiIcons.headphones,
              value: level,
              onChanged: (level) => cat.setNodeMonitorLevel(radio.uuid, level),
              roomForBalance: balances,
            ),
          ),
      if (pickers && cat.radiosThroughComputer.isNotEmpty)
        Padding(
          padding: EdgeInsets.fromLTRB(inset.left, Space.md, inset.right, Space.md),
          child: Row(
            spacing: Space.md,
            children: [
              Expanded(child: StationAudioDevicePicker.output(services: services)),
              Expanded(child: StationAudioDevicePicker.microphone(services: services)),
            ],
          ),
        ),
    ];
  }
}

/// A channel's balance in the mix, -1 (left) to 1 (right), as [_MixSlider] shows it.
typedef _Balance = ({double value, ValueChanged<double> onChanged, ValueChanged<double> onChangeEnd});

/// How wide a row's balance is, and the room the overall volume's row leaves for one, so every
/// row's level slider ends where the others do.
const _balanceWidth = 112.0;

/// A level in the mix: the slider filling the row's first half, so every
/// slider starts and ends where the others do, then its mute, then its name,
/// then, small at its end, its [balance] between the ears.
/// [strong] is the overall volume, over the radios' own.
class _MixSlider extends StatelessWidget {
  const _MixSlider({
    required this.label,
    this.muted = false,
    this.onMuted,
    this.icon,
    required this.value,
    required this.onChanged,
    this.onChangeEnd,
    this.strong = false,
    this.balance,
    this.roomForBalance = true,
  });

  /// Whether the row ends in a balance's width, empty without one, so its slider lines up with
  /// rows that have one.
  final bool roomForBalance;

  /// Null for the overall volume, which has none.
  final _Balance? balance;

  final String label;
  final bool strong;

  /// Muted, the slider keeps its value: what it comes back at, once the
  /// button or a move of the slider unmutes it.
  final bool muted;

  /// Null for a level with no mute, which shows [icon] in its place.
  final ValueChanged<bool>? onMuted;
  final IconData? icon;
  final double value;
  final ValueChanged<double> onChanged;
  final ValueChanged<double>? onChangeEnd;

  /// A row's height: the sliders sit close, as one group.
  static const _height = 36.0;

  @override
  Widget build(BuildContext context) => SizedBox(height: _height, child: _row(context));

  Widget _row(BuildContext context) => Row(
    children: [
      Expanded(
        // Dimmed while muted, and moving it unmutes it: a level moved and
        // not heard reads as a mixer that does nothing.
        child: Opacity(
          opacity: muted ? 0.4 : 1,
          child: Slider(
            value: value,
            onChanged: (level) {
              if (muted) onMuted?.call(false);
              onChanged(level);
            },
            onChangeEnd: onChangeEnd,
            semanticFormatterCallback: (v) => '$label ${(v * 100).round()}%',
          ),
        ),
      ),
      if (onMuted case final onMuted?)
        IconButton(
          icon: Icon(
            muted ? MdiIcons.volumeOff : MdiIcons.volumeHigh,
            semanticLabel: muted ? context.t.settings.station.audioUnmute(name: label) : context.t.settings.station.audioMute(name: label),
          ),
          color: muted ? Theme.of(context).colorScheme.error : null,
          visualDensity: VisualDensity.compact,
          onPressed: () => onMuted(!muted),
        )
      else
        // A compact IconButton's width, so the names line up with the rows that have a mute.
        SizedBox(width: 40, child: Icon(icon)),
      Expanded(
        child: Text(
          label,
          style: strong ? const TextStyle(fontWeight: FontWeight.bold) : null,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      if (roomForBalance)
        SizedBox(
          width: _balanceWidth,
          child: balance == null ? null : _BalanceSlider(label: label, balance: balance!),
        ),
    ],
  );
}

/// A channel's balance: a small slider between L and R that snaps to the centre anywhere in the
/// middle fifth of its travel ([_snapped]), and a double tap to go back to it.
class _BalanceSlider extends StatelessWidget {
  const _BalanceSlider({required this.label, required this.balance});

  /// Between 40% and 60% of the way across is the centre: a balance a hair off it is never meant.
  static double _snapped(double v) => v.abs() <= .2 ? 0 : v;

  final String label;
  final _Balance balance;

  @override
  Widget build(BuildContext context) {
    final st = context.t.settings.station;
    final ends = Theme.of(context).textTheme.labelSmall;
    String said(double v) {
      final percent = (v.abs() * 100).round();
      return percent == 0 ? st.audioBalanceCentered : (v < 0 ? st.audioBalanceLeft(percent: percent) : st.audioBalanceRight(percent: percent));
    }

    return Row(
      children: [
        Text(st.audioBalanceLeftShort, style: ends),
        Expanded(
          child: GestureDetector(
            onDoubleTap: () {
              balance.onChanged(0);
              balance.onChangeEnd(0);
            },
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 2,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
                showValueIndicator: ShowValueIndicator.never,
              ),
              child: Slider(
                value: balance.value.clamp(-1.0, 1.0),
                min: -1,
                max: 1,
                onChanged: (v) => balance.onChanged(_snapped(v)),
                onChangeEnd: (v) => balance.onChangeEnd(_snapped(v)),
                semanticFormatterCallback: (v) => '${st.audioBalanceOf(name: label)} ${said(v)}',
              ),
            ),
          ),
        ),
        Text(st.audioBalanceRightShort, style: ends),
      ],
    );
  }
}

/// The operator's microphone, or their headphones, picked from the devices
/// this computer has: one each, since the operator speaks into one
/// microphone and hears every radio in one pair of headphones.
class StationAudioDevicePicker extends StatefulWidget {
  const StationAudioDevicePicker.microphone({super.key, required this.services}) : output = false;
  const StationAudioDevicePicker.output({super.key, required this.services}) : output = true;

  final HaLoServices services;
  final bool output;

  @override
  State<StationAudioDevicePicker> createState() => _StationAudioDevicePickerState();
}

class _StationAudioDevicePickerState extends State<StationAudioDevicePicker> {
  static const _default = '';
  static const _missing = '\u0000missing';
  var _devices = const <AudioDevice>[];

  /// The system would not list its devices: a stored one is then not known
  /// to be missing, only not listed, and says so.
  var _unlisted = false;

  @override
  void initState() {
    super.initState();
    try {
      _devices = widget.output ? HaloAudio.playbackDevices() : HaloAudio.captureDevices();
    } on HaloAudioException {
      // The system default is still pickable.
      _unlisted = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final st = context.t.settings.station;
    final cat = widget.services.cat;
    final stored = widget.output ? cat.operatorHeadphones : cat.operatorMicrophone;
    final found = stored == null ? null : matchAudioDevice(_devices, id: stored.id, name: stored.name);
    final value = stored == null ? _default : (found?.id ?? _missing);
    return DropdownButtonFormField<String>(
      key: ValueKey('${widget.output ? 'output' : 'microphone'}:$value'),
      isExpanded: true,
      initialValue: value,
      icon: dropdownTrailingIcon,
      decoration: poloFieldDecoration(context, widget.output ? st.audioOutput : st.microphone),
      menuMaxHeight: dropdownMenuMaxHeight(context),
      items: [
        DropdownMenuItem(
          value: _default,
          child: Text(widget.output ? st.audioOutputDefault : st.microphoneDefault, overflow: TextOverflow.ellipsis),
        ),
        if (value == _missing)
          DropdownMenuItem(
            value: _missing,
            child: Text(
              _unlisted
                  ? st.audioDevicesUnlisted(name: stored?.name ?? stored?.id ?? '')
                  : st.receiveAudioOutputMissing(name: stored?.name ?? stored?.id ?? ''),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        for (final device in _devices)
          DropdownMenuItem(
            value: device.id,
            child: Text(device.name, overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: (id) {
        if (id == null || id == _missing) return;
        final device = id == _default ? null : _devices.where((d) => d.id == id).firstOrNull;
        final saved = widget.output ? cat.setOperatorHeadphones(device) : cat.setOperatorMicrophone(device);
        unawaited(saved.then((_) => mounted ? setState(() {}) : null));
      },
    );
  }
}
