// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// An assistant's or an integration's own settings (its `form`), as rows of a
// Settings section: Settings › Assistants under each assistant's switch,
// Settings › Integrations under each integration's name. One row per field,
// keyed `<id>/<field key>`, stored where the hook reads them back as
// `config`.

import 'package:flutter/foundation.dart';
import 'package:halo_i18n/halo_i18n.dart';

import '../services/error_reporting_service.dart';
import '../services/extensions/extension_service.dart';
import '../services/udp_multicast.dart' show thisDeviceAddresses;
import '../services/watcher_service.dart';

/// [watcher]'s own field [fieldKey], as a row: its id, then the field's key.
/// The id holds `:` but never `/`.
String watcherFieldRowKey(WatcherDefinition watcher, String fieldKey) => '${watcher.id}/$fieldKey';

/// The rows of [watcher]'s own settings dialog, in its form's order: each
/// field, and each markdown block, which [watcherFormRows] keys by its place
/// in the form so the dialog shows what the watcher says about its fields.
List<String> watcherFormRowKeys(WatcherDefinition watcher) => [
  for (final (index, field) in watcher.formFields.indexed)
    if (field['key'] case final String key) watcherFieldRowKey(watcher, key) else if (field['type'] == 'markdown') watcherFieldRowKey(watcher, '#$index'),
];

/// The name of the extension that offers [watcher], for the band it sits
/// under: the bundle's, when a bundle registers it under a sub-key.
String watcherExtensionName(WatcherDefinition watcher, ExtensionService extensions) {
  final owner = CapabilityGrant.among(extensions.availableExtensions, (_) => false).ownerOf(watcher.hookKey);
  final info = owner == null ? null : extensions.extensionInfo(owner);
  return info?.nameFor(LocaleSettings.currentLocale.languageCode) ?? watcher.hookKey;
}

/// [watchers] grouped by [watcherExtensionName], the names sorted, and each
/// group by title: the operator reads an extension's watchers as one thing,
/// however many it registers.
List<(String, List<WatcherDefinition>)> watchersByExtension(Iterable<WatcherDefinition> watchers, ExtensionService extensions) {
  final byExtension = <String, List<WatcherDefinition>>{};
  for (final watcher in watchers) {
    byExtension.putIfAbsent(watcherExtensionName(watcher, extensions), () => []).add(watcher);
  }
  final names = byExtension.keys.toList()..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
  return [for (final name in names) (name, byExtension[name]!..sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase())))];
}

/// What a watcher form's markdown writes for this device's address on its
/// networks, the one a program on another computer is set to send to.
const thisDevicePlaceholder = r'${thisDevice}';

/// [fields] with [thisDevicePlaceholder] in each markdown block read as
/// this device's addresses ([addresses]), looked up only when one says it.
/// They are asked for anew each time: a laptop's address changes with the
/// network it joins.
Future<List<Map<String, dynamic>>> withThisDevice(
  List<Map<String, dynamic>> fields, {
  @visibleForTesting Future<List<String>> Function() addresses = thisDeviceAddresses,
}) async {
  bool says(Map<String, dynamic> field) => field['type'] == 'markdown' && (field['text'] as String? ?? '').contains(thisDevicePlaceholder);
  if (!fields.any(says)) return fields;
  final found = await addresses();
  final words = found.isEmpty ? t.operation.import.thisDeviceNoAddress : found.join(', ');
  return [
    for (final field in fields)
      if (says(field)) {...field, 'text': (field['text'] as String).replaceAll(thisDevicePlaceholder, words)} else field,
  ];
}

/// A `visibleWhen` naming the watcher's own fields, renamed to the rows they
/// became: the bare name matches no value in the section.
Object? _ownCondition(WatcherDefinition watcher, Object? when) => switch (when) {
  List<dynamic> all => [for (final one in all) _ownCondition(watcher, one)],
  Map<dynamic, dynamic> one when one['field'] is String => {...one, 'field': watcherFieldRowKey(watcher, one['field'] as String)},
  _ => when,
};

/// [watcher]'s form, as rows holding the values it has, each field naming its
/// hook (`ScannedSetting.hookKey`) — none when they cannot be read (a secret
/// behind a locked keychain, a field with no usable key). Thrown, one
/// extension's form would fail its whole section, and with it every settings
/// search and SET.
Future<List<Map<String, dynamic>>> watcherFormRows(WatcherDefinition watcher, ExtensionService extensions) async {
  if (watcher.formFields.isEmpty) return const [];
  final Map<String, dynamic> config;
  try {
    config = await extensions.readPanelConfig(panelKey: watcher.id, fields: watcher.formFields);
  } catch (error, stack) {
    // Once, not on every rebuild: Settings › Integrations reads this again on
    // each change it listens to, and so does every settings search and SET.
    debugPrint('[settings] ${watcher.id}: its settings could not be read: $error');
    ErrorReportingService.reportIfRepeated('${watcher.id}:settings', error, stack, context: '${watcher.id}:settings', threshold: 1);
    return const [];
  }
  return [
    for (final (index, field) in (await withThisDevice(watcher.formFields)).indexed)
      if (field['key'] case final String fieldKey)
        {
          ...field,
          'key': watcherFieldRowKey(watcher, fieldKey),
          'hookKey': watcher.hookKey,
          if (field['visibleWhen'] != null) 'visibleWhen': _ownCondition(watcher, field['visibleWhen']),
          if (config.containsKey(fieldKey)) 'value': config[fieldKey],
        }
      else
        // A header has no key and no value of its own: it is kept as
        // declared, minus any band style — a band of its own would read as
        // another extension's.
        {
          ...field,
          if (field['type'] == 'markdown') 'key': watcherFieldRowKey(watcher, '#$index'),
          if (field['visibleWhen'] != null) 'visibleWhen': _ownCondition(watcher, field['visibleWhen']),
        }..remove('style'),
  ];
}

/// Stores the row [rowKey] if it is one of [watchers]' fields, and says
/// whether it was. The watcher whose field it is hears of it as `config`.
Future<bool> commitWatcherField(List<WatcherDefinition> watchers, WatcherService service, ExtensionService extensions, String rowKey, dynamic value) async {
  for (final watcher in watchers) {
    final prefix = '${watcher.id}/';
    if (!rowKey.startsWith(prefix)) continue;
    final own = rowKey.substring(prefix.length);
    final field = watcher.formFields.where((f) => f['key'] == own).firstOrNull;
    if (field == null) {
      debugPrint('[${watcher.kind}s] ${watcher.id} has no field "$own"; the setting is not kept');
      return true;
    }
    await extensions.commitSettingsFieldValue(
      kind: 'simple',
      hookKey: watcher.hookKey,
      panelKey: watcher.id,
      fieldKey: own,
      value: value,
      state: const {},
      isSecret: field['fieldType'] == 'secret',
    );
    service.configChanged(watcher);
    return true;
  }
  return false;
}
