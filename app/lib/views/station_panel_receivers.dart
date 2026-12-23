// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// A radio with several receivers to put a set on — a Flex's slices, a K4's
// Main and Sub — is one row in the set pickers. Which of its receivers the
// set takes is asked when there is a choice, and changed in the radio's
// editor.

part of 'station_panel.dart';

/// One receiver of a radio a set can be put on: an entry the station has, a slice open on a Flex
/// with no entry yet, or a slice the Flex would open. [take] makes it an entry if it is not one,
/// and answers its id, or null when the radio would not.
typedef _ReceiverChoice = ({String value, String label, Future<String?> Function() take, String? heldBy, bool current});

/// The form value of a choice that is not an entry yet: a slice open on the radio, by its key.
const _addSlicePrefix = 'add-slice:';

/// The form value of the choice to open a new slice.
const _newSliceValue = 'new-slice';

/// The receiver field's option that adds a slice: this, the set's letter, a colon, and the choice.
const _receiverActionPrefix = 'receiverPick:';

/// The sets a question or a connect is under way for, by whether it is set B ([_oncePerSet]).
final _setsAsking = <bool>{};

/// The editor field that puts set [set] ("A" or "B") on one of the radio's receivers.
String _receiverFormKey(String set) => 'receiverForSet$set';

/// How long Connect waits for a Flex to say whether a set's slice is open before leaving it to the
/// connection's own message.
const _flexHearTimeout = Duration(seconds: 15);

bool _isReceiverFormKey(String key) => key == _receiverFormKey('A') || key == _receiverFormKey('B');

extension _ReceiverPicks on StationPanel {
  bool _isFlexDevice(EquipmentNode node) => _cat.typeFor(node)?.driver is FlexRadioDriver;

  /// The transceivers a set picker lists: one row per radio, however many receivers it has.
  List<EquipmentNode> get _pickableRadios => [
    for (final node in _cat.nodes)
      if (_cat.typeFor(node)?.category == kCategoryTransceiver && _cat.deviceEntryFor(node.uuid) == node.uuid) node,
  ];

  /// The entry of [device] set [radioB]'s (A's when false) radio is, if it is one of its.
  String? _setEntryOn(String device, {required bool radioB}) =>
      _cat.entriesOf(device).firstWhereOrNull((entry) => radioB ? entry == _cat.radio2 : _cat.isRadio1(entry));

  /// What putting set [radioB] (A when false) on [device] can mean, in the radio's order: its
  /// entries, then, on a Flex, the slices open on it with no entry yet and a new slice when it has
  /// one free. Where the radio has receivers to choose between, the other set's is listed, held:
  /// the operator sees why it is not offered. A radio with one receiver is never held: picking it
  /// moves it from the other set, as it always has.
  List<_ReceiverChoice> _receiverChoices(BuildContext context, EquipmentNode device, {required bool radioB}) {
    final st = context.t.settings.station;
    final flex = _isFlexDevice(device);
    final entries = flex ? _cat.flexEntriesOpen(device.uuid) : _cat.entriesOf(device.uuid);
    final shared = flex || entries.length > 1;
    return [
      for (final id in entries)
        if (_cat.nodeFor(id) case final node?)
          (
            value: id,
            label: _cat.channelNameFor(node) ?? _displayName(node),
            take: () async => _cat.nodeFor(id) == null ? null : id,
            heldBy: !shared ? null : (radioB ? (_cat.isRadio1(id) ? 'A' : null) : (id == _cat.radio2 ? 'B' : null)),
            current: radioB ? id == _cat.radio2 : _cat.isRadio1(id),
          ),
      if (flex) ...[
        for (final slice in _cat.flexSlicesToAdd(device.uuid))
          (
            value: '$_addSlicePrefix${slice.key}',
            label: _cat.flexSliceName(device.uuid, slice.key),
            take: () => _cat.addFlexSlice(device.uuid, slice.key),
            heldBy: null,
            current: false,
          ),
        if ((_cat.flexFreeSlices(device.uuid) ?? 0) > 0)
          (
            value: _newSliceValue,
            label: st.flexNewSlice,
            take: () async {
              final id = await _cat.openFlexSlice(device.uuid);
              if (id == null) _flexSliceNotice(st.flexNewSliceRefused);
              return id;
            },
            heldBy: null,
            current: false,
          ),
      ],
    ];
  }

  /// Puts set [radioB] (A when false) on one of [device]'s receivers, asking which only when there
  /// is a choice: a radio with one receiver to offer takes it, and a K4 nothing here uses yet takes
  /// its Main. A Flex with slices open asks, since each belongs to someone; one with none opens a
  /// new one.
  Future<void> _pickRadio(BuildContext context, EquipmentNode device, {required bool radioB}) => _oncePerSet(radioB, () async {
    if (_isFlexDevice(device) && _cat.flexFreeSlices(device.uuid) == null) return _connectLastSlice(context, device, radioB: radioB);
    final choices = _receiverChoices(context, device, radioB: radioB);
    final free = choices.where((choice) => choice.heldBy == null).toList();
    final idle = choices.every((choice) => choice.heldBy == null && !choice.current);
    final _ReceiverChoice? choice;
    if (choices.length == 1 && free.length == 1) {
      choice = free.single;
    } else if (choices.isNotEmpty && idle && !_isFlexDevice(device)) {
      choice = choices.first;
    } else {
      choice = await _askReceiver(context, device, choices);
    }
    if (choice != null) await _takeReceiver(device, choice, radioB: radioB);
  });

  /// Puts set [radioB] (A when false) on [choice], made an entry first if it is not one; its id, or
  /// null when the radio would not, or the entry has gone since it was offered. On a Flex, with no
  /// entry dropped while it lands ([CatDevices.whileFlexPicking]).
  Future<String?> _takeReceiver(EquipmentNode device, _ReceiverChoice choice, {required bool radioB}) {
    Future<String?> take() async {
      final id = await choice.take();
      if (id == null || _cat.nodeFor(id) == null) return null;
      await (radioB ? _cat.setRadio2(id) : _onMainVfoPicked(id));
      return id;
    }

    return _isFlexDevice(device) ? _cat.whileFlexPicking(device.uuid, take) : take();
  }

  /// Runs [ask] unless a question or a connect for set [radioB] (A when false) is already under way:
  /// a second tap would stack a second question over the first.
  Future<void> _oncePerSet(bool radioB, Future<void> Function() ask) async {
    if (!_setsAsking.add(radioB)) return;
    try {
      await ask();
    } finally {
      _setsAsking.remove(radioB);
    }
  }

  /// Set [radioB] (A when false) on the Flex [device] while no connection has said what it has open:
  /// on the slice it was last on, at once, as on any radio picked while it is off, and connected.
  /// Once the radio says that slice is not open, the question, from what the radio has open now;
  /// cancelling it puts the set back on the radio it was on before. A set on none of its slices
  /// tries HaLo's own slice the other set is not on, or the radio's own entry; one with neither
  /// left is asked once the radio is heard. Nothing more if the set has moved meanwhile.
  Future<void> _connectLastSlice(BuildContext context, EquipmentNode device, {required bool radioB}) async {
    final other = radioB ? _cat.localRadio1 : _cat.radio2;
    final entries = _cat.entriesOf(device.uuid).where((id) => id != other).toList();
    final entry =
        _setEntryOn(device.uuid, radioB: radioB) ??
        entries.firstWhereOrNull((id) => flexOwnSliceOf(_cat.nodeFor(id)!.config) != null) ??
        entries.firstWhereOrNull((id) => id == device.uuid);
    Object? setRadio() => radioB ? _cat.radio2 : _cat.radio1;
    final previous = setRadio();
    if (entry != null && _setEntryOn(device.uuid, radioB: radioB) != entry) {
      await _takeReceiver(device, (value: entry, label: '', take: () async => entry, heldBy: null, current: false), radioB: radioB);
    }
    final placed = setRadio();
    final connecting = entry ?? other ?? device.uuid;
    if (_cat.stateFor(connecting).status case EquipmentStatus.disconnected || EquipmentStatus.error) unawaited(_cat.connect(connecting));
    final open = await _flexHeard(device.uuid, connecting, entry);
    if (!context.mounted || open != false || setRadio() != placed) return;
    final choice = await _askReceiver(context, device, _receiverChoices(context, device, radioB: radioB));
    if (setRadio() != placed) return;
    if (choice == null) {
      if (placed != previous) await (radioB ? _cat.setRadio2(previous as String?) : _cat.setRadio1(previous as MainVfo?));
      return;
    }
    if (!choice.current) await _takeReceiver(device, choice, radioB: radioB);
  }

  /// Waits, up to [_flexHearTimeout], for the Flex [device] to say whether [entry]'s slice is open,
  /// or with no [entry], that it has described its slices at all, as [connecting] reaches it.
  /// Answers whether the slice is open: false for no [entry] once the radio is heard; null when it
  /// is not, the connection having failed or the radio said nothing in time.
  Future<bool?> _flexHeard(String device, String connecting, String? entry) async {
    bool? verdict() => switch (entry) {
      final id? => _cat.flexSliceOpen(id),
      null => _cat.flexFreeSlices(device) == null ? null : false,
    };
    bool settled() => verdict() != null || _cat.stateFor(connecting).status == EquipmentStatus.error;
    if (!settled()) {
      final heard = Completer<void>();
      void listener() {
        if (settled() && !heard.isCompleted) heard.complete();
      }

      _cat.addListener(listener);
      try {
        await heard.future.timeout(_flexHearTimeout, onTimeout: () {});
      } finally {
        _cat.removeListener(listener);
      }
    }
    return verdict();
  }

  /// The dialog that asks which of [device]'s receivers a set goes on, listing [choices] with the
  /// other set's held; and saying so when nothing is left to take.
  Future<_ReceiverChoice?> _askReceiver(BuildContext context, EquipmentNode device, List<_ReceiverChoice> choices) {
    final st = context.t.settings.station;
    final flex = _isFlexDevice(device);
    final name = _displayName(device);
    final full = choices.every((choice) => choice.heldBy != null);
    return showHaloDialog<_ReceiverChoice>(
      context: context,
      builder: (context) => HaloDialog(
        title: Text(flex ? st.slicePickTitle(name: name) : st.receiverPickTitle(name: name)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final choice in choices)
              ListTile(
                leading: Icon(choice.current ? MdiIcons.radioboxMarked : MdiIcons.radioboxBlank),
                title: Text(choice.label),
                subtitle: switch (choice.heldBy) {
                  final set? => Text(st.receiverInUseBy(radio: set)),
                  null => null,
                },
                enabled: choice.heldBy == null,
                onTap: () => Navigator.of(context).pop(choice),
              ),
            if (full)
              Padding(
                padding: const EdgeInsets.only(top: Space.lg),
                child: Text(flex ? st.noMoreSlices : st.noMoreReceivers),
              ),
          ],
        ),
        cancel: TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.t.common.cancel)),
      ),
    );
  }

  /// A set picker's row for [device]: lit, and saying which receiver, when the set is on it.
  Widget _radioPickerRow(BuildContext context, EquipmentNode device, {required bool radioB, required VoidCallback close}) {
    final entry = _setEntryOn(device.uuid, radioB: radioB);
    final shown = _cat.nodeFor(entry ?? _inventoryEntryOf(device)) ?? device;
    void pick() {
      close();
      unawaited(_pickRadio(context, device, radioB: radioB));
    }

    return TransceiverRow(
      name: _displayName(device),
      channel: entry == null ? null : _cat.channelNameFor(shown),
      connection: connectionTextFor(context, _cat.typeFor(device), device.config),
      transportType: _cat.typeFor(device),
      selected: entry != null,
      set: _cat.entriesOf(device.uuid).map(_cat.setOfRadio).nonNulls.firstOrNull,
      state: _cat.stateFor(shown.uuid),
      onSelect: pick,
      onEdit: pick,
    );
  }

  /// In [device]'s editor, under Connection, which receiver each set on it is on: one picker per set
  /// the radio has, offering what the set picker's question does, the other set's aside. None for a
  /// radio with one receiver, or one no set is on.
  List<Map<String, dynamic>> _receiverElements(BuildContext context, EquipmentNode device) {
    if (_cat.entriesOf(device.uuid).length < 2 && !_isFlexDevice(device)) return const [];
    final st = context.t.settings.station;
    final flex = _isFlexDevice(device);
    final so2r = _cat.radio2 != null;
    return [
      for (final (set, radioB) in const [('A', false), ('B', true)])
        if (_setEntryOn(device.uuid, radioB: radioB) != null)
          {
            'type': 'field',
            'fieldType': 'select',
            'key': _receiverFormKey(set),
            'label': switch ((flex, so2r)) {
              (true, true) => st.sliceForRadio(radio: set),
              (true, false) => st.sliceField,
              (false, true) => st.receiverForRadio(radio: set),
              (false, false) => st.receiverField,
            },
            // Followed as the set moves, by the editor's own Connect question too.
            'value': _setEntryOn(device.uuid, radioB: radioB),
            // A slice that is not an entry yet is an action, not a value: its entry's id, which the
            // field then holds, is in no list until the slice is added.
            'options': [
              for (final choice in _receiverChoices(context, device, radioB: radioB))
                if (choice.heldBy == null)
                  if (_cat.nodeFor(choice.value) == null)
                    {'value': '$_receiverActionPrefix$set:${choice.value}', 'label': choice.label, 'isAction': true}
                  else
                    {'value': choice.value, 'label': choice.label},
            ],
          },
    ];
  }

  /// What the editor's receiver pickers open on: each set's entry on [device].
  Map<String, dynamic> _receiverFormValues(EquipmentNode device) => {
    for (final (set, radioB) in const [('A', false), ('B', true)]) _receiverFormKey(set): ?_setEntryOn(device.uuid, radioB: radioB),
  };

  /// An entry picked in [device]'s editor's receiver field: the set goes on it. Null for any other
  /// field.
  Future<Map<String, dynamic>?> _receiverPicked(BuildContext context, EquipmentNode device, String key, dynamic value) async {
    if (!_isReceiverFormKey(key) || value is! String) return null;
    final radioB = key == _receiverFormKey('B');
    final choice = _receiverChoices(context, device, radioB: radioB).firstWhereOrNull((choice) => choice.value == value);
    if (choice == null || choice.current) return null;
    return {key: await _takeReceiver(device, choice, radioB: radioB) ?? _setEntryOn(device.uuid, radioB: radioB)};
  }

  /// A slice that is not an entry yet, picked in [device]'s editor's receiver field: added, or a new
  /// one opened, and the set put on it, with the elements that now list it. Null for any other
  /// action.
  Future<FormActionResult?> _receiverActionPicked(
    BuildContext context,
    EquipmentNode device,
    String actionKey,
    List<Map<String, dynamic>> Function() elements,
  ) async {
    if (!actionKey.startsWith(_receiverActionPrefix)) return null;
    final [set, ...rest] = actionKey.substring(_receiverActionPrefix.length).split(':');
    final radioB = set == 'B';
    final value = rest.join(':');
    final choice = _receiverChoices(context, device, radioB: radioB).firstWhereOrNull((choice) => choice.value == value);
    final id = choice == null ? null : await _takeReceiver(device, choice, radioB: radioB);
    return FormActionResult(
      fieldUpdates: {_receiverFormKey(set): id ?? _setEntryOn(device.uuid, radioB: radioB)},
      elements: elements(),
    );
  }

  /// The entry of [node] its editor's Connect and Disconnect act on, and whose state they show: on a
  /// Flex a set is on, that set's slice, as Connect tries it ([_connectLastSlice]).
  String _connectionEntryOf(EquipmentNode node) => switch (_isFlexDevice(node)) {
    true => _setEntryOn(node.uuid, radioB: false) ?? _setEntryOn(node.uuid, radioB: true) ?? node.uuid,
    false => node.uuid,
  };
}
