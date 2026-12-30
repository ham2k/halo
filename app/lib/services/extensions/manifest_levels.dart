// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

/// The first extension API level at which a manifest may declare each of
/// these, as the packer has them (extensions/tools/h2kext.mjs). A manifest
/// declaring one under an older `api` says it runs on apps that never had it,
/// so the packer refuses it — and a bundle the packer never saw is held to
/// the same levels at the door ([aboveDeclaredApi]).
///
/// Capabilities and hook categories only. A host call or a data shape newer
/// than the declared level is not judged: a bundle may declare an old level
/// to reach old apps and still use what a newer one offers when it is there.
const kGrantApiLevels = <String, int>{
  'requiresClusterRead': 10,
  'requiresClusterSpot': 10,
  'requiresClusterCommand': 10,
  'requiresRadioRaw': 11,
  'requiresDraftWrite': 22,
  'requiresLayoutControl': 23,
  'requiresCapture': 32,
  'requiresThemeControl': 34,
  'requiresLogWrite': 35,
};

/// The hook categories with a first level. The kernel holds what a bundle
/// REGISTERS to the same table (extensions/sdk/src/hookLevels.ts), since a
/// manifest need not list every hook its bundle registers.
const kHookApiLevels = <String, int>{
  'chasing': 9,
  'cluster': 10,
  'assistant': 21,
  'integration': 29,
  'import': 31,
  'themes': 34,
  'operationLocation': kOperationLocationApiLevel,
};

const kOperationLocationApiLevel = 36;

/// `webSockets`, the `local` entry under `domains`, `protocols`, and the
/// protocols that arrived after `protocols` itself did.
const kWebSocketsApiLevel = 2;
const kLocalDomainsApiLevel = 36;
const kProtocolsApiLevel = 31;
const kProtocolApiLevels = <String, int>{'hdxip': 35};

/// The first thing [manifest] declares that [api], the level it declares, is
/// too old for, with the level that thing needs; null when there is none.
({String what, int level})? aboveDeclaredApi(Map<String, dynamic> manifest, int api) {
  for (final MapEntry(key: grant, value: level) in kGrantApiLevels.entries) {
    if (manifest[grant] == true && api < level) return (what: grant, level: level);
  }
  final hooks = manifest['hooks'];
  if (hooks is List) {
    for (final MapEntry(key: category, value: level) in kHookApiLevels.entries) {
      if (hooks.contains(category) && api < level) return (what: "the '$category' hook", level: level);
    }
  }
  final domains = manifest['domains'];
  if (domains is List && domains.contains('local') && api < kLocalDomainsApiLevel) return (what: "'local' under domains", level: kLocalDomainsApiLevel);
  final webSockets = manifest['webSockets'];
  if (webSockets is List && webSockets.isNotEmpty && api < kWebSocketsApiLevel) return (what: 'webSockets', level: kWebSocketsApiLevel);
  final protocols = manifest['protocols'];
  if (protocols is Map && protocols.isNotEmpty) {
    if (api < kProtocolsApiLevel) return (what: 'protocols', level: kProtocolsApiLevel);
    for (final MapEntry(key: name, value: level) in kProtocolApiLevels.entries) {
      if (protocols.containsKey(name) && api < level) return (what: "the '$name' protocol", level: level);
    }
  }
  return null;
}
