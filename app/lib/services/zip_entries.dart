// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a zip's central directory says about its entries, read before the zip
// is decoded. ZipDecoder unpacks a symbolic link while decoding, to read its
// target, and only the entry's own declared size bounds that: a few kilobytes
// can claim gigabytes, and every cap a caller applies to the decoded archive
// runs too late to stop it.

import 'package:archive/archive.dart';

/// Why an entry has to be refused before the zip is decoded.
enum ZipEntryProblem { encrypted, symbolicLink }

/// The first entry of the zip in [bytes] with a [ZipEntryProblem], or null
/// when there is none. Reads only the central directory, never an entry's
/// data. Throws an [ArchiveException] for bytes it cannot list, as decoding
/// them with `verify` would.
({String name, ZipEntryProblem problem})? firstZipEntryProblem(List<int> bytes) {
  try {
    for (final header in ZipDirectory().headers(InputMemoryStream(bytes), files: false)) {
      if (header.generalPurposeBitFlag & 1 != 0) return (name: header.filename, problem: ZipEntryProblem.encrypted);
      // As ZipDecoder reads it: a Unix creator, and the link file type in the
      // high half of the external attributes.
      if (header.versionMadeBy >> 8 == 3 && (header.externalFileAttributes >> 16) & 0xf000 == 0xa000) {
        return (name: header.filename, problem: ZipEntryProblem.symbolicLink);
      }
    }
  } on RangeError catch (e) {
    // Listing runs outside the decoder's own guard, which turns a read past
    // the end of a damaged header into an ArchiveException. Without this, a
    // damaged file escapes its caller's catch as a defect in the app.
    throw ArchiveException('zip: $e');
  } on TypeError catch (e) {
    throw ArchiveException('zip: $e');
  }
  return null;
}
