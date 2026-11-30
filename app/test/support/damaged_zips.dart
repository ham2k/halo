// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Zips damaged in ways no encoder writes, built byte by byte.

import 'dart:convert';
import 'dart:typed_data';

/// One stored entry, [name], whose central header claims a zip64 size
/// (0xffffffff) and carries a zip64 extra field that declares eight bytes and
/// holds none. Listing it reads past the end of that field: the archive
/// package's decoder turns that into an ArchiveException, while a bare
/// `ZipDirectory` listing throws a RangeError.
Uint8List truncatedZip64Extra(String name) {
  final nameBytes = utf8.encode(name);
  final out = BytesBuilder();
  void u16(int v) => out.add([v & 0xff, v >> 8 & 0xff]);
  void u32(int v) => out.add([v & 0xff, v >> 8 & 0xff, v >> 16 & 0xff, v >> 24 & 0xff]);

  out.add([0x50, 0x4b, 3, 4]);
  for (final v in [20, 0, 0, 0, 0]) {
    u16(v); // version, flags, stored, time, date
  }
  for (final v in [0, 0, 0]) {
    u32(v); // crc, compressed size, size
  }
  u16(nameBytes.length);
  u16(0);
  out.add(nameBytes);

  final central = out.length;
  out.add([0x50, 0x4b, 1, 2]);
  for (final v in [20, 20, 0, 0, 0, 0]) {
    u16(v); // made by, needed, flags, stored, time, date
  }
  u32(0); // crc
  u32(0); // compressed size
  u32(0xffffffff); // size: "see the zip64 field"
  u16(nameBytes.length);
  u16(4); // extra length: just the field's own id and size
  for (final v in [0, 0, 0]) {
    u16(v); // comment length, disk, internal attributes
  }
  u32(0); // external attributes
  u32(0); // local header offset
  out.add(nameBytes);
  out.add([1, 0, 8, 0]); // zip64 field, eight bytes declared, none present
  final centralSize = out.length - central;

  out.add([0x50, 0x4b, 5, 6]);
  for (final v in [0, 0, 1, 1]) {
    u16(v);
  }
  u32(centralSize);
  u32(central);
  u16(0);
  return out.toBytes();
}
