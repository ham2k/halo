// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// DIAGINFO's report: what is running, on what, holding how much, synced how,
// and with which extensions — as markdown, for the dialog to show, the
// operator to copy, and support to read.
//
// The report is English whatever the app's language: it is read by support,
// not by the operator, and a report in a language support doesn't read helps
// no one. So nothing in it goes through `t` — not even the version line,
// which is why it is spelled here rather than taken from `versionDetailsText`,
// whose words are translated.
//
// What it names of the operator is the callsign and the LoFi account id —
// what Sentry's user context carries already. Never the account email, a
// token, or a location: the operator sends this text as shown, and nothing in
// it may be more than support needs to find their account.

import 'package:flutter/foundation.dart';

import '../config/device_identity.dart';
import '../config/version.dart';
import '../tools/sync_account_identity.dart';
import 'app_storage.dart' show databaseFilePath;
import 'error_reporting_service.dart';
import 'extensions/extension_service.dart';
import 'halo_services.dart';
import 'system_resources.dart';
import 'update_service.dart' show currentCodePush;

/// One heading of the report and its `label: value` rows.
typedef DiagSection = ({String title, List<(String, String)> rows});

/// Stands in for any figure no source answered.
const kDiagUnknown = 'unknown';

/// The full report for [services], as markdown.
///
/// Each source is read on its own, so one that fails — a log the database
/// refuses, a platform channel that throws — costs only its own rows, which
/// read [kDiagUnknown], and the rest of the report still goes out. The
/// failures are listed at the end by type only: an exception's message can
/// carry a file path, and with it the OS user's name.
Future<String> gatherDiagInfo(HaLoServices services) async {
  final failures = <String>[];
  Future<T?> read<T>(String what, Future<T> Function() source) async {
    try {
      return await source();
    } catch (error, stackTrace) {
      // `told`: the report the operator is looking at says it, below.
      ErrorReportingService.report(error, stackTrace, context: 'diaginfo:$what', told: true);
      failures.add('$what: ${error.runtimeType}');
      return null;
    }
  }

  final databasePath = await read('database path', databaseFilePath);
  final resources = await read('system', () => readSystemResources(databasePath: databasePath)) ?? const SystemResources();
  final identity = await read('device', deviceIdentity);
  final operations = await read('operations', services.operations.syncCounts);
  final qsos = await read('QSOs', services.qsos.syncCounts);
  final pendingOperations = await read('pending operations', services.operations.unsyncedOperationCount);
  final pendingQsos = await read('pending QSOs', services.qsos.unsyncedContactCount);
  final settings = services.settings;

  return diagInfoMarkdown([
    (
      title: 'App',
      rows: [
        ('Version', '$kEditionVersionName ($kPublicVersion)'),
        ('Edition', kEdition.label ?? 'Regular'),
        ('Build', currentCodePush == null ? '$kBuildNumber' : '$kBuildNumber, code push $currentCodePush'),
        if (kGitSha.isNotEmpty) ('Commit', kGitSha),
        ('Mode', kReleaseMode ? 'release' : (kProfileMode ? 'profile' : 'debug')),
        ('Language', settings.locale),
        ('Developer mode', settings.developerMode ? 'on' : 'off'),
        ('Experiments', settings.enabledExperiments.isEmpty ? 'none' : settings.enabledExperiments.join(', ')),
      ],
    ),
    (
      title: 'Device',
      rows: [
        ('OS', resources.operatingSystem ?? (kIsWeb ? 'web' : kDiagUnknown)),
        ('Device', identity == null ? kDiagUnknown : deviceWithoutName(identity)),
        ('CPU cores', resources.cpuCores?.toString() ?? kDiagUnknown),
        ('RAM', _ofTotal(resources.availableRamBytes, resources.totalRamBytes, 'available')),
        ('App memory', formatBytes(resources.appMemoryBytes)),
        ('Disk', _ofTotal(resources.diskFreeBytes, resources.diskTotalBytes, 'free')),
        ('Log database', formatBytes(resources.databaseBytes)),
      ],
    ),
    (
      title: 'Log',
      rows: [
        ('Operator', settings.operatorCall.isEmpty ? 'not set' : settings.operatorCall),
        ('Operations', operations?.total.toString() ?? kDiagUnknown),
        ('QSOs', qsos?.total.toString() ?? kDiagUnknown),
        if (services.radio1Name case final radio?) ('Radio', radio),
      ],
    ),
    (title: 'LoFi Sync', rows: lofiRows(settings.syncEnabled, settings.syncState, pendingOperations: pendingOperations, pendingQsos: pendingQsos)),
    (title: 'Extensions', rows: extensionRows(services.extensions)),
    if (failures.isNotEmpty) (title: 'Could not read', rows: [for (final failure in failures) ('Failed', failure)]),
  ]);
}

/// The device's maker and model, without the name its owner gave it — which
/// is often their own ("Sebastian's MacBook Pro"), and more than support needs.
@visibleForTesting
String deviceWithoutName(DeviceIdentity identity) {
  final parts = identity.description.split(' | ').where((part) => part.isNotEmpty && part != identity.name).toList();
  return parts.isEmpty ? kDiagUnknown : parts.join(' | ');
}

/// The sync rows. [syncState] is `SettingsService.syncState`, whose account
/// payload also holds the email — read here for its id and nothing else.
@visibleForTesting
List<(String, String)> lofiRows(bool enabled, Map<String, dynamic> syncState, {required int? pendingOperations, required int? pendingQsos}) {
  if (!enabled) return const [('Sync', 'off')];
  final accountData = syncState['accountData'];
  final current = accountData is Map ? accountData['current_account'] : null;
  final accountId = current is Map ? current['uuid'] : null;
  return [
    ('Sync', 'on'),
    ('Account', accountId is String ? accountId : 'none yet'),
    if (syncState['pendingAccountUUID'] is String) ('Account change', 'waiting for a choice'),
    ('Subscribed', syncAccountSubscribed(accountData) ? 'yes' : 'no'),
    ('Full sync', syncState['completedFullSync'] == true ? 'complete' : 'in progress'),
    ('Last operation synced', _stamp(syncState['latestOperationSyncedAtMillis'])),
    ('Last QSO synced', _stamp(syncState['latestQSOSyncedAtMillis'])),
    ('Waiting to upload', '${pendingOperations ?? kDiagUnknown} operations, ${pendingQsos ?? kDiagUnknown} QSOs'),
  ];
}

/// One row per extension the operator can switch — the core ones are always
/// on, so they are counted rather than listed.
@visibleForTesting
List<(String, String)> extensionRows(ExtensionService extensions) {
  final all = extensions.availableExtensions;
  final core = all.where((info) => info.core).length;
  final listed = all.where((info) => !info.core && extensions.isExtensionAvailable(info)).toList()
    ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
  return [
    ('Core', '$core built in'),
    for (final info in listed)
      (
        info.name,
        [
          info.key,
          ?info.version,
          switch (info.source) {
            ExtensionSource.asset => 'built in',
            ExtensionSource.installed => 'installed',
            ExtensionSource.dev => 'dev server',
          },
          _extensionState(extensions, info),
        ].join(' · '),
      ),
  ];
}

String _extensionState(ExtensionService extensions, ExtensionInfo info) {
  if (extensions.isExtensionRevoked(info)) return 'revoked';
  if (extensions.isExtensionRefused(info)) return 'refused';
  if (extensions.isExtensionForceDisabled(info)) return 'force-disabled';
  return extensions.isExtensionEnabled(info) ? '**enabled**' : 'disabled';
}

@visibleForTesting
String diagInfoMarkdown(List<DiagSection> sections) {
  final lines = <String>[];
  for (final section in sections) {
    if (lines.isNotEmpty) lines.add('');
    lines.add('### ${section.title}');
    lines.add('');
    for (final (label, value) in section.rows) {
      lines.add('- $label: $value');
    }
  }
  return lines.join('\n');
}

/// `1.5 GB`, in binary units as every OS's own storage pane counts them.
@visibleForTesting
String formatBytes(int? bytes) {
  if (bytes == null) return kDiagUnknown;
  const units = ['B', 'KB', 'MB', 'GB', 'TB'];
  var value = bytes.toDouble();
  var unit = 0;
  while (value >= 1024 && unit < units.length - 1) {
    value /= 1024;
    unit++;
  }
  return unit == 0 ? '$bytes B' : '${value.toStringAsFixed(value < 10 ? 1 : 0)} ${units[unit]}';
}

String _ofTotal(int? part, int? total, String partName) => switch ((part, total)) {
  (null, null) => kDiagUnknown,
  (final part?, null) => '${formatBytes(part)} $partName',
  (null, final total?) => '${formatBytes(total)} total',
  (final part?, final total?) => '${formatBytes(part)} $partName of ${formatBytes(total)}',
};

String _stamp(Object? millis) =>
    millis is num && millis > 0 ? '${DateTime.fromMillisecondsSinceEpoch(millis.toInt(), isUtc: true).toIso8601String().substring(0, 19)}Z' : 'never';
