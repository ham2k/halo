// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The device's memory and storage, for DIAGINFO. Each figure is whatever the
// platform answers, and null where nothing does — never 0: a report reading
// "0 B free" sends support chasing a full disk that isn't there.

import 'system_resources_web.dart' if (dart.library.io) 'system_resources_io.dart' as platform;

class SystemResources {
  /// `macos 26.1 …`, as the OS spells its name and version.
  final String? operatingSystem;
  final int? cpuCores;
  final int? totalRamBytes;

  /// RAM the system could hand out now, not what the app is using.
  final int? availableRamBytes;

  /// The app process's resident set.
  final int? appMemoryBytes;

  /// Free and total space on the volume holding the log database.
  final int? diskFreeBytes;
  final int? diskTotalBytes;

  /// The log database file itself.
  final int? databaseBytes;

  const SystemResources({
    this.operatingSystem,
    this.cpuCores,
    this.totalRamBytes,
    this.availableRamBytes,
    this.appMemoryBytes,
    this.diskFreeBytes,
    this.diskTotalBytes,
    this.databaseBytes,
  });
}

/// Reads what this platform can answer. [databasePath] is the log's file,
/// whose volume the disk figures describe; null (web) skips both. Never
/// throws: a source that fails leaves its figures null.
Future<SystemResources> readSystemResources({String? databasePath}) => platform.readSystemResources(databasePath);
