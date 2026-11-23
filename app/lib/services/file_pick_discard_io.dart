// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'error_reporting_service.dart';
import 'file_pick.dart' show PickedCopyLeftBehind;

/// Removes the copy a mobile picker made of the file at [path]:
///
/// - Android: the directory the picker channel copied it into,
///   `<cache>/picked/<stamp>/<name>` (FilePickChannel.kt).
/// - iOS: the file itself, `<container>/tmp/<bundle>-Inbox/<name>`, where the
///   document picker's import mode copies it. `<cache>` there is
///   `<container>/Library/Caches`; the Inbox is shared, so only the file goes.
///
/// `<cache>` is the app's temporary directory, or [cacheDir] when given.
///
/// Only a path in exactly one of those places is touched. Anywhere else
/// [path] is the operator's own file, or no file at all: an in-memory pick
/// has an empty or relative path, and the directory "holding" it is wherever
/// the app runs, which a recursive delete would empty.
///
/// Both sides are compared with their symlinks resolved: on an iPhone the
/// picker answers `/private/var/…` and path_provider `/var/…`, one a link to
/// the other, and compared as written they never match.
///
/// Best-effort, and never throws: a copy that stays is swept later, by the
/// channel on Android and by the system on iOS. It is reported as
/// [PickedCopyLeftBehind] all the same, because only a phone ever runs this:
/// a console line there reaches no one, and every copy staying is how a
/// mismatch between the picker and this side looks.
Future<void> discardPickedCopy(String path, {String? cacheDir}) async {
  if (path.isEmpty || !p.isAbsolute(path)) return;
  final String cache;
  final String dir;
  try {
    cache = await _resolved(cacheDir ?? (await getTemporaryDirectory()).path);
    dir = await _resolved(p.dirname(path));
  } catch (e, stack) {
    _leftBehind('its directory or the cache could not be resolved: ${_why(e)}', stack);
    return;
  }
  final FileSystemEntity copy;
  if (p.equals(p.dirname(dir), p.join(cache, 'picked'))) {
    copy = Directory(dir);
  } else if (p.basename(dir).endsWith('-Inbox') && p.equals(p.dirname(dir), p.join(p.dirname(p.dirname(cache)), 'tmp'))) {
    copy = File(p.join(dir, p.basename(path)));
  } else {
    // Every mobile pick lands in one of those, so this is the picker and this
    // side disagreeing on where.
    _leftBehind('it is in ${_shape(dir, cache)}, which is neither <cache>/picked/<pick> nor <container>/tmp/<bundle>-Inbox', StackTrace.current);
    return;
  }
  try {
    await copy.delete(recursive: copy is Directory);
  } on PathNotFoundException {
    // Already swept: nothing is left.
  } catch (e, stack) {
    _leftBehind('it could not be deleted: ${_why(e)}', stack);
  }
}

/// Where [dir] is, as the report may say it: relative to the app's own
/// folders, whose names the app and the system choose, or only that it is
/// outside them. A folder of the operator's own is named as freely as a file,
/// callsign and all.
String _shape(String dir, String cache) {
  // iOS: <container>/Library/Caches. Android: <app data>/cache.
  final app = p.basename(p.dirname(cache)) == 'Library' ? p.dirname(p.dirname(cache)) : p.dirname(cache);
  return p.isWithin(app, dir) ? '<app>/${p.relative(dir, from: app)}' : "a folder outside the app's own";
}

void _leftBehind(String reason, StackTrace stack) => ErrorReportingService.report(PickedCopyLeftBehind(reason), stack, context: 'file-pick:discard');

/// What went wrong, without the path a [FileSystemException] carries, which
/// ends in the file's name.
String _why(Object e) => e is FileSystemException ? (e.osError?.message ?? e.message) : '$e';

/// [path] with its symlinks resolved, as far up as it exists: a part that
/// does not exist yet can hold no link, but the parent it hangs from can.
/// Anything but a missing part throws: resolved only partly, the two sides
/// would disagree exactly as they do unresolved.
Future<String> _resolved(String path) async {
  var existing = p.normalize(path);
  final missing = <String>[];
  while (true) {
    try {
      return p.joinAll([await Directory(existing).resolveSymbolicLinks(), ...missing]);
    } on PathNotFoundException {
      final parent = p.dirname(existing);
      if (parent == existing) return path;
      missing.insert(0, p.basename(existing));
      existing = parent;
    }
  }
}
