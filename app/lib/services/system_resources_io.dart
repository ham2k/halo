// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// device_info_plus answers RAM and disk on Android and iOS, and only total RAM
// on macOS and Windows. The rest comes from the OS directly: /proc/meminfo on
// Linux, statfs/statvfs on macOS and Linux, GetDiskFreeSpaceEx on Windows.

import 'dart:ffi';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:win32/win32.dart' as win32;

import 'system_resources.dart';

Future<SystemResources> readSystemResources(String? databasePath) async {
  BaseDeviceInfo? info;
  try {
    info = await DeviceInfoPlugin().deviceInfo;
  } catch (e) {
    debugPrint('[system-resources] device info unavailable: $e');
  }
  int? totalRam, availableRam, diskFree, diskTotal;
  switch (info) {
    case AndroidDeviceInfo i:
      (totalRam, availableRam) = (_megabytes(i.physicalRamSize), _megabytes(i.availableRamSize));
      (diskFree, diskTotal) = _disk(i.freeDiskSize, i.totalDiskSize);
    case IosDeviceInfo i:
      (totalRam, availableRam) = (_megabytes(i.physicalRamSize), _megabytes(i.availableRamSize));
      (diskFree, diskTotal) = _disk(i.freeDiskSize, i.totalDiskSize);
    case MacOsDeviceInfo i:
      totalRam = _positive(i.memorySize);
    case WindowsDeviceInfo i:
      totalRam = _megabytes(i.systemMemoryInMegabytes);
    default:
  }
  if (Platform.isLinux) {
    final meminfo = await _linuxMeminfo();
    totalRam ??= meminfo?.total;
    availableRam ??= meminfo?.available;
  }
  int? databaseBytes;
  if (databasePath != null) {
    if (diskFree == null) {
      final disk = _volumeSpace(File(databasePath).parent.path);
      (diskFree, diskTotal) = (disk?.free, disk?.total);
    }
    try {
      databaseBytes = await File(databasePath).length();
    } catch (e) {
      debugPrint('[system-resources] database size unavailable: $e');
    }
  }
  return SystemResources(
    operatingSystem: '${Platform.operatingSystem} ${Platform.operatingSystemVersion}',
    cpuCores: Platform.numberOfProcessors,
    totalRamBytes: totalRam,
    availableRamBytes: availableRam,
    appMemoryBytes: _positive(ProcessInfo.currentRss),
    diskFreeBytes: diskFree,
    diskTotalBytes: diskTotal,
    databaseBytes: databaseBytes,
  );
}

int? _positive(int value) => value > 0 ? value : null;
int? _megabytes(int value) => value > 0 ? value * 1024 * 1024 : null;

/// A full disk's 0 free is a real answer; both are unknown only when the
/// total is, which is how the plugin says it could not read the volume.
(int?, int?) _disk(int free, int total) => total > 0 && free >= 0 ? (free, total) : (null, null);

Future<({int? total, int? available})?> _linuxMeminfo() async {
  try {
    return parseMeminfo(await File('/proc/meminfo').readAsString());
  } catch (e) {
    debugPrint('[system-resources] /proc/meminfo unavailable: $e');
    return null;
  }
}

/// `MemTotal` and `MemAvailable` from a /proc/meminfo, in bytes. The kernel
/// writes them in kB whatever the unit column says.
@visibleForTesting
({int? total, int? available}) parseMeminfo(String text) {
  int? field(String name) {
    final match = RegExp('^$name:\\s+(\\d+)', multiLine: true).firstMatch(text);
    return match == null ? null : int.parse(match.group(1)!) * 1024;
  }

  return (total: field('MemTotal'), available: field('MemAvailable'));
}

({int free, int total})? _volumeSpace(String directory) {
  try {
    if (Platform.isWindows) return _windowsVolumeSpace(directory);
    if (Platform.isMacOS) return _macosVolumeSpace(directory);
    if (Platform.isLinux) return _linuxVolumeSpace(directory);
  } catch (e) {
    debugPrint('[system-resources] disk space unavailable: $e');
  }
  return null;
}

({int free, int total})? _windowsVolumeSpace(String directory) => using((arena) {
  final free = arena<Uint64>();
  final total = arena<Uint64>();
  final result = win32.GetDiskFreeSpaceEx(directory.toPcwstr(allocator: arena), free, total, null);
  return result.value ? (free: free.value, total: total.value) : null;
});

typedef _StatC = Int32 Function(Pointer<Utf8> path, Pointer<Uint8> buffer);
typedef _StatDart = int Function(Pointer<Utf8> path, Pointer<Uint8> buffer);

/// Larger than any platform's struct, so the call never writes past it.
const _statBufferSize = 4096;

/// Calls [symbol] (statfs or statvfs) on [directory] and hands back the
/// struct it filled, or null when the call failed.
ByteData? _stat(String symbol, String directory) => using((arena) {
  final call = DynamicLibrary.process().lookupFunction<_StatC, _StatDart>(symbol);
  final buffer = arena<Uint8>(_statBufferSize);
  if (call(directory.toNativeUtf8(allocator: arena), buffer) != 0) return null;
  return ByteData.sublistView(Uint8List.fromList(buffer.asTypedList(_statBufferSize)));
});

/// macOS `struct statfs` (the 64-bit-inode layout): `f_bsize` is a uint32 at
/// 0, then `f_blocks` and `f_bavail` are uint64s at 8 and 24. Intel Macs
/// export that layout under `statfs$INODE64`; plain `statfs` there is the
/// legacy 32-bit one, whose counts overflow on any modern disk.
({int free, int total})? _macosVolumeSpace(String directory) {
  final stat = _stat(Abi.current() == Abi.macosX64 ? r'statfs$INODE64' : 'statfs', directory);
  if (stat == null) return null;
  final blockSize = stat.getUint32(0, Endian.host);
  return (free: blockSize * stat.getUint64(24, Endian.host), total: blockSize * stat.getUint64(8, Endian.host));
}

/// glibc's 64-bit `struct statvfs`: `f_frsize` at 8, then `f_blocks` at 16
/// and `f_bavail` at 32, all unsigned longs. Sizes count in `f_frsize`
/// units, not `f_bsize`.
({int free, int total})? _linuxVolumeSpace(String directory) {
  final stat = _stat('statvfs', directory);
  if (stat == null) return null;
  final fragmentSize = stat.getUint64(8, Endian.host);
  return (free: fragmentSize * stat.getUint64(32, Endian.host), total: fragmentSize * stat.getUint64(16, Endian.host));
}
