// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The equipment editor saves as it is edited: each change a field reports
// (when it is left, or when typing in it pauses) is written here, one at a
// time, with no Save to wait for.

part of 'station_panel.dart';

/// What [StationPanel._saveEdited] made of one edit: whether the form's state is now the stored
/// one, and whether the device's link changed under a connection that should follow it.
typedef _EditorSave = ({bool stored, bool relink});

extension _EditorSaves on StationPanel {
  /// Writes one edit of [uuid]'s editor: [values], from the form's [state] on [target], where
  /// [previous] is the state the last save stored.
  ///
  /// Nothing while any of the form's [fieldKeys] fails its check: a half typed address stored is
  /// one the next connect tries. Done checks them all and says which one fails. The entry's tags
  /// are the stored ones, never the form's copy (station-model.md § 8.2).
  ///
  /// [picked] are the wiring fields picked since the last save that stored: a pick is written even
  /// where the form reads as it did, since it moves what it names ([CatService.updateNode]).
  ///
  /// The link changed when the pairing did, or a field of its transport differs from [previous]:
  /// the form against itself, never against the node, whose secrets live in the keychain and
  /// whose unstored keys read as the form's seeds. A rename is never a reconnect.
  Future<_EditorSave> _saveEdited(
    String uuid,
    EquipmentType target,
    ({String typeKey, String name, Map<String, dynamic> config}) values,
    Map<String, dynamic> state,
    Map<String, dynamic> previous,
    List<String> fieldKeys,
    Set<String> picked,
  ) async {
    const refused = (stored: false, relink: false);
    final before = _cat.nodeFor(uuid);
    // Removed from under the editor: Remove closes it, but a save already queued still runs.
    if (before == null) return refused;
    for (final key in fieldKeys) {
      if (isSwitchPortRoutingFormKey(key) || isEditorCommandFormKey(key)) continue;
      if (_cat.validateEquipmentEditorField(target, before, key, state[key], state) != null) return refused;
    }
    const equal = DeepCollectionEquality();
    // A field the form holds empty and one it was never seeded with are the same: no value.
    bool same(String key) => equal.equals(previous[key] == '' ? null : previous[key], state[key] == '' ? null : state[key]);
    final relink = values.typeKey != before.typeKey || !target.transport.recognizedConfigKeys.every(same);
    final config = {...values.config}..remove(equipmentTagsConfigKey);
    final edited = before.copyWith(
      typeKey: values.typeKey,
      name: values.name,
      config: {...config, equipmentTagsConfigKey: ?before.config[equipmentTagsConfigKey]},
    );
    final unchanged = edited.typeKey == before.typeKey && edited.name == before.name && equal.equals(edited.config, before.config);
    if (picked.isNotEmpty || (!unchanged && !{...previous.keys, ...state.keys}.every(same))) await _cat.updateNode(edited, picked: picked);
    return (stored: true, relink: relink);
  }

  /// Connects [uuid] again on what was just stored, if its connection is up, coming up, or failed,
  /// so the device answers to what the editor shows. Not an SDR: [CatService.updateNode] already
  /// brings one back for whatever display wants it, and a connect here would pin it.
  Future<void> _relinkEdited(String uuid, {bool connectIfDisconnected = false}) async {
    final node = _cat.nodeFor(uuid);
    if (node == null || _cat.typeFor(node)?.category == kCategorySdr) return;
    switch (_cat.stateFor(uuid).status) {
      case EquipmentStatus.connected || EquipmentStatus.connecting || EquipmentStatus.error:
        await _cat.disconnect(uuid, byUser: false);
        await _cat.connect(uuid);
      case EquipmentStatus.disconnected || EquipmentStatus.disconnecting:
        if (connectIfDisconnected) await _cat.connect(uuid);
    }
  }

  void _editorSaveFailed(Object error, StackTrace stack) => ErrorReportingService.report(
    error,
    stack,
    context: 'station:editor-save',
    notice: ErrorNotice(services.statusBar, key: 'station:editor-save', text: t.formChrome.notSaved, persist: false),
  );
}

/// The keys of the fields in [elements] the form renders, those inside rows and folds too: a
/// `devMode` field renders only in [developerMode], and one not rendered holds no value to check.
Iterable<String> _fieldKeys(List<Map<String, dynamic>> elements, {required bool developerMode}) sync* {
  for (final element in elements) {
    if (element['devMode'] == true && !developerMode) continue;
    if (element['type'] == 'field') {
      if (element['key'] case final String key) yield key;
    }
    if (element['elements'] case final List<dynamic> nested) yield* _fieldKeys(nested.cast<Map<String, dynamic>>(), developerMode: developerMode);
  }
}
