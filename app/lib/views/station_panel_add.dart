// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Every list that picks a piece of the station's equipment ends in "Add New…": the Add Equipment
// pane, narrowed to what the list holds, then the new device's editor, then the list's own pick
// (docs/design/station-model.md).

part of 'station_panel.dart';

/// [StationPanel]'s "Add New…" for a picker outside it — the CW Messages key, a Radio pane's
/// radio: the id of the device added, once the operator saves its editor, or null.
Future<String?> addEquipmentFromPicker(BuildContext context, HaLoServices services, Set<String> categories) =>
    StationPanel(services: services)._addFromList(context, categories);

/// A key picker's "Add New…": a keyer, or a radio that keys CW as it comes, and its id once saved
/// — or null where the operator backed out, or set it up so that it keys nothing after all, as a
/// key that keys nothing is no pick ([CatService.isKeyerNode]).
Future<String?> addKeyFromPicker(BuildContext context, HaLoServices services) async {
  final added = await StationPanel(
    services: services,
  )._addFromList(context, keyingCategories, accepts: (type) => type.category == kCategoryKeyer || type.driver.canKeyCwWith(type.defaultConfig));
  if (added == null) return null;
  final node = services.cat.nodeFor(added);
  return node != null && services.cat.isKeyerNode(node) ? added : null;
}

/// An editor select's "Add New…" option: this, the field's key, a colon, and the categories it
/// adds, by commas ([_addNewOption]).
const _addNewAction = 'addNew:';

extension _AddFromList on StationPanel {
  /// What a list of [categories] adds when the operator picks its "Add New…": a device of one of
  /// them, chosen in the Add Equipment pane — or, where only one model fits, without it — and
  /// opened in its editor with Cancel and Save ([_openEditor]'s `added`). The id it has once
  /// saved, or null when the operator backed out anywhere along the way.
  ///
  /// Added as wiring only, never as the radio in use's pick: the list that asked does its own
  /// picking with the answer.
  ///
  /// [accepts] narrows the models to the pairings it allows, and leaves out what announces itself,
  /// which it cannot judge before it is added. Refused in kiosk mode, whichever list asks.
  Future<String?> _addFromList(BuildContext context, Set<String> categories, {bool Function(EquipmentType type)? accepts}) async {
    if (refusedInKiosk()) return null;
    final dialog = _addDialog(categories: categories, showDiscovery: false, accepts: accepts);
    final offered = dialog.offeredModels;
    final canDiscover = accepts == null && categories.contains(kCategoryTransceiver) && _canDiscover;
    final EquipmentModel model;
    // Not where the pane would say what this device leaves out: straight into the one model left,
    // the operator whose own device was left out is never told why.
    if (offered.length == 1 && !canDiscover && !dialog.showsUnlistedNote) {
      model = offered.single.$1;
    } else {
      final choice = await _showAddDialog(context, showDiscovery: canDiscover, categories: categories, accepts: accepts);
      if (choice?.discovered case final found?) return (await _cat.addDiscovered(found, designate: false)).uuid;
      if (choice?.model case final picked?) {
        model = picked;
      } else {
        return null;
      }
    }
    if (!context.mounted) return null;
    final type = _supportedVariants(model).first;
    final before = _cat.wiringNow;
    final EquipmentNode node;
    try {
      node = await _cat.addNode(typeKey: type.key, name: _cat.suggestedNameFor(type.key), config: type.defaultConfig, designate: false);
    } catch (e, stack) {
      if (!context.mounted) return null;
      ErrorReportingService.report(
        e,
        stack,
        context: 'station:add-from-list',
        notice: ErrorNotice(services.statusBar, key: 'station:add-from-list', title: context.t.settings.station.newEquipmentFailed),
      );
      return null;
    }
    if (!context.mounted) return null;
    return await _openEditor(context, model: model, type: type, node: node, addedOver: before) ? null : node.uuid;
  }

  /// A picker menu's "Add New…" row: [close]s the menu, adds one of [categories], and hands it to
  /// [pick] once saved.
  Widget _addNewMenuRow(BuildContext context, VoidCallback close, Set<String> categories, Future<void> Function(String id) pick) => AddNewEquipmentRow(
    onTap: () {
      close();
      unawaited(() async {
        if (await _addFromList(context, categories) case final added?) await pick(added);
      }());
    },
  );

  /// A set picker's "Add New…" row: a transceiver added, and set [radioB] (A when false) put on it.
  Widget _addRadioMenuRow(BuildContext context, VoidCallback close, {required bool radioB}) =>
      _addNewMenuRow(context, close, const {kCategoryTransceiver}, (id) async {
        final node = _cat.nodeFor(id);
        if (node != null && context.mounted) await _pickRadio(context, node, radioB: radioB);
      });

  /// An editor select's "Add New…" option, adding one of [categories] for the field keyed [key].
  Map<String, dynamic> _addNewOption(String key, Set<String> categories) => {
    'value': _addNewKey(key, categories),
    'label': t.settings.station.addNewEquipment,
    'isAction': true,
  };

  /// "Add New…" as a row of its own, for a field with no list to put it in (a multiselect).
  Map<String, dynamic> _addNewRow(String key, Set<String> categories) => {
    'type': 'action',
    'style': 'row',
    'key': _addNewKey(key, categories),
    'label': t.settings.station.addNewEquipment,
    'icon': 'plus',
  };

  String _addNewKey(String key, Set<String> categories) => '$_addNewAction$key:${categories.join(',')}';

  /// Runs an [_addNewOption] or [_addNewRow]: the device added, then picked for its field — added
  /// to what a list field holds — with [elements] offering it. Null for any other action; no update
  /// when the operator backs out, which leaves the field as it was.
  ///
  /// The field holds what its options do: a wiring field a port of the new switch, the first, and
  /// a switch's radio port a jack of the new radio.
  Future<FormActionResult?> _runAddNewAction(
    BuildContext context,
    String actionKey,
    Map<String, dynamic> state,
    List<Map<String, dynamic>> Function() elements,
  ) async {
    if (!actionKey.startsWith(_addNewAction)) return null;
    final rest = actionKey.substring(_addNewAction.length);
    final split = rest.lastIndexOf(':');
    final key = rest.substring(0, split);
    final added = await _addFromList(context, rest.substring(split + 1).split(',').toSet());
    if (added == null) return const FormActionResult();
    final rebuilt = elements();
    final field = _fieldOf(rebuilt, key);
    final options = (field?['options'] as List?) ?? const [];
    final value = field?['fieldType'] == 'multiselect'
        ? [...?(state[key] as List?), added]
        : options
                  .map((option) => option is Map ? option['value'] : null)
                  .firstWhereOrNull((value) => value is String && (value == added || CapabilityAddress.parse(value)?.device == added)) ??
              added;
    return FormActionResult(fieldUpdates: {key: value}, elements: rebuilt);
  }

  /// The field keyed [key] in [elements], in a row's or a fold's members too.
  Map<dynamic, dynamic>? _fieldOf(List<dynamic> elements, String key) {
    for (final element in elements) {
      if (element is! Map) continue;
      if (element['key'] == key && element['type'] == 'field') return element;
      for (final members in [element['fields'], element['elements']]) {
        if (members case final List<dynamic> nested) {
          if (_fieldOf(nested, key) case final found?) return found;
        }
      }
    }
    return null;
  }
}
