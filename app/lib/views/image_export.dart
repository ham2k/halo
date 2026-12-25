// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Saving and sharing PNG images the app drew — the Operation Postcard's pages,
// Wrapped's slides — the way each platform takes them: a save dialog or a
// folder on a desktop, Photos or Files on iOS, the gallery or a save dialog
// on Android, a download in a browser, and the system share sheet.

import 'dart:async';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:halo_i18n/halo_i18n.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../services/android_file_save.dart';
import '../services/error_reporting_service.dart';
import '../services/kiosk/kiosk_mode.dart';
import '../services/web_download.dart';

/// An action the platform turned down — a full disk, a browser that would
/// not share — with the words to tell the operator: an answer, not a fault.
/// Or a fault already reported where it was thrown, when its words must say
/// what had already landed.
class ImageExportRefused implements Exception {
  final String message;

  /// What the platform said, for the console.
  final Object cause;

  const ImageExportRefused(this.message, this.cause);
}

/// Save to Photos on iOS (AppDelegate.swift's `addToPhotos`), to Gallery on
/// Android (PhotosChannel.kt): one image a call, the same answers.
const _photos = MethodChannel('ham2k/photos');

/// iOS's Save to Files: AppDelegate.swift's `FilesExporter`.
const _files = MethodChannel('ham2k/files');

/// Android's API level, once asked: Save to Gallery needs 29, Android 10
/// (PhotosChannel.kt).
int? _androidSdk;

@visibleForTesting
set debugImageExportAndroidSdk(int? sdk) => _androidSdk = sdk;

/// Whether Save offers Photos or the gallery beside Files, as far as is
/// known without asking: on iOS always; on Android from 10, once
/// [photosSaveOffered] has asked.
bool get photosSaveKnownOffered =>
    !kIsWeb && (defaultTargetPlatform == TargetPlatform.iOS || (defaultTargetPlatform == TargetPlatform.android && (_androidSdk ?? 0) >= 29));

/// Whether Save offers Photos or the gallery beside Files: on iOS always; on
/// Android from 10, the first whose gallery takes an app's images with no
/// permission asked. Where Android cannot say, Files alone, as on an older
/// one: Save still works.
Future<bool> photosSaveOffered() async {
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.android || _androidSdk != null) return photosSaveKnownOffered;
  try {
    _androidSdk = (await DeviceInfoPlugin().androidInfo).version.sdkInt;
  } catch (e, stack) {
    ErrorReportingService.report(e, stack, context: 'image-export:sdk');
    return false;
  }
  return photosSaveKnownOffered;
}

/// Saves [pngs] as [names]: on a desktop, into a folder picked for them when
/// there are several; on Android, a dialog each, as the exports save several
/// files; on iOS, a folder picked in Files. [toPhotos] puts them in Photos or
/// the gallery instead, on a phone. Says what landed where, or null when the
/// operator cancelled; throws [ImageExportRefused] for what the platform
/// turned down. [reportAs] names the caller in what a fault uploads, and
/// [told] says whether the caller is still there to show the operator what
/// went wrong.
Future<String?> saveImages(List<Uint8List> pngs, List<String> names, {bool toPhotos = false, required String reportAs, required bool Function() told}) async {
  if (refusedInKiosk()) return null;
  final words = t.map.postcard;
  // What already landed goes into a failure's words: an error naming only
  // the image that failed sends the operator looking for the others.
  final saved = <String>[];
  String failed(String error) => saved.isEmpty
      ? words.saveFailed(error: error)
      : words.savePartial(
          error: words.saveFailed(error: error),
          names: saved.join(', '),
        );
  if (kIsWeb) {
    for (var page = 0; page < pngs.length; page++) {
      downloadBytes(filename: names[page], bytes: pngs[page], mimeType: 'image/png');
    }
    // Handed over, not landed: a browser asks before letting a page
    // download more than one file, and the answer never comes back here.
    return pngs.length == 1 ? words.downloaded(name: names.single) : words.downloadedMany(count: pngs.length);
  }
  // No folder to pick: the only question is the platform's own — iOS's,
  // asked once, for permission to add.
  if (toPhotos) {
    final ios = defaultTargetPlatform == TargetPlatform.iOS;
    for (var page = 0; page < pngs.length; page++) {
      try {
        await _photos.invokeMethod<void>('addImage', {'png': pngs[page], 'name': names[page]});
      } on PlatformException catch (e, stack) {
        final said = words.saveFailed(error: e.message ?? e.code);
        // Any other answer, a PNG Photos will not take among them, is a
        // fault — still told as a failed save, with how many pages are
        // already in, so a retry does not add them twice. A count: Photos
        // and the gallery show no file names.
        if (!const {'denied', 'restricted', 'full'}.contains(e.code)) {
          ErrorReportingService.report(e, stack, context: reportAs, told: told());
        }
        final why = switch (e.code) {
          'denied' => words.photosDenied,
          'restricted' => words.photosRestricted,
          _ => said,
        };
        throw ImageExportRefused(page == 0 ? why : words.savePartialFirst(error: why, count: page), e);
      }
    }
    final one = pngs.length == 1;
    return ios
        ? (one ? words.savedToPhotos : words.savedManyToPhotos(count: pngs.length))
        : (one ? words.savedToGallery : words.savedManyToGallery(count: pngs.length));
  }
  // No file_selector save on Android — see AndroidFileSave.
  if (defaultTargetPlatform == TargetPlatform.android) {
    for (var page = 0; page < pngs.length; page++) {
      final String? name;
      try {
        name = await const AndroidFileSave().saveBytes(filename: names[page], bytes: pngs[page]);
      } on PlatformException catch (e) {
        // The platform's own answer; the channel's other codes are this
        // side asking wrongly, and faults.
        if (e.code != 'save_failed') rethrow;
        throw ImageExportRefused(failed(e.message ?? e.code), e);
      }
      // Cancelling one dialog abandons the images still to come, rather
      // than asking again for every one of them.
      if (name == null) break;
      saved.add(name);
    }
    if (saved.isEmpty) return null;
    return saved.length == 1 ? words.saved(path: saved.single) : words.savedFiles(names: saved.join(', '));
  }
  // One picker for every page, as a desktop's folder.
  if (defaultTargetPlatform == TargetPlatform.iOS) {
    final directory = (await getTemporaryDirectory()).path;
    final paths = [for (final name in names) p.join(directory, name)];
    final List<String>? landed;
    try {
      for (var page = 0; page < pngs.length; page++) {
        try {
          await File(paths[page]).writeAsBytes(pngs[page]);
        } on FileSystemException catch (e) {
          throw ImageExportRefused(failed(e.osError?.message ?? e.message), e);
        }
      }
      try {
        landed = await _files.invokeListMethod<String>('export', {'paths': paths});
      } on PlatformException catch (e, stack) {
        // iOS declining to show the picker just then is no fault here.
        if (!const {'not_shown', 'no-window'}.contains(e.code)) {
          ErrorReportingService.report(e, stack, context: reportAs, told: told());
        }
        throw ImageExportRefused(failed(e.message ?? e.code), e);
      }
    } finally {
      // The picker has copied them by the time it answers. A file left
      // behind is iOS's to clear with the rest of the temporary folder.
      for (final path in paths) {
        await File(path).delete().then((_) {}, onError: (Object _) {});
      }
    }
    if (landed == null || landed.isEmpty) return null;
    return landed.length == 1 ? words.saved(path: landed.single) : words.savedFiles(names: landed.join(', '));
  }
  if (pngs.length == 1) {
    final location = await getSaveLocation(
      suggestedName: names.single,
      acceptedTypeGroups: const [
        XTypeGroup(label: 'PNG', extensions: ['png'], mimeTypes: ['image/png'], uniformTypeIdentifiers: ['public.png']),
      ],
    );
    if (location == null) return null;
    try {
      await File(location.path).writeAsBytes(pngs.single);
    } on FileSystemException catch (e) {
      throw ImageExportRefused(failed(e.osError?.message ?? e.message), e);
    }
    return words.saved(path: location.path);
  }
  // A folder rather than a save dialog each: a sandboxed app may write only
  // the file a save dialog names, and none beside it. Images saved there
  // before under the same names are replaced, as a save dialog's own would
  // be. Asked as a destination, not a folder to open: macOS's folder panel
  // otherwise says "Open" and offers no New Folder.
  final directory = await getDirectoryPath(confirmButtonText: t.common.save, canCreateDirectories: true);
  if (directory == null) return null;
  for (var page = 0; page < pngs.length; page++) {
    try {
      await File(p.join(directory, names[page])).writeAsBytes(pngs[page]);
    } on FileSystemException catch (e) {
      throw ImageExportRefused(failed(e.osError?.message ?? e.message), e);
    }
    saved.add(names[page]);
  }
  return words.savedMany(count: pngs.length, path: directory);
}

/// Shares [pngs] as [names], in one share, with [text] where the target
/// takes a message. [origin] anchors the iPad's share sheet, which is a
/// popover. False when the operator dismissed the share sheet. Throws
/// [ImageExportRefused], saying [failed] (the postcard's words by default),
/// for what the platform turned down.
Future<bool> shareImages(List<Uint8List> pngs, List<String> names, {Rect? origin, String? text, String? failed}) async {
  if (refusedInKiosk()) return false;
  failed ??= t.map.postcard.shareFailed;
  final files = <XFile>[];
  if (kIsWeb) {
    for (var page = 0; page < pngs.length; page++) {
      files.add(XFile.fromData(pngs[page], mimeType: 'image/png', name: names[page]));
    }
  } else {
    // Files of our naming: shared from memory, Android names them after the
    // MIME type instead.
    final directory = (await getTemporaryDirectory()).path;
    for (var page = 0; page < pngs.length; page++) {
      final path = p.join(directory, names[page]);
      try {
        await File(path).writeAsBytes(pngs[page]);
      } on FileSystemException catch (e) {
        throw ImageExportRefused(failed, e);
      }
      files.add(XFile(path, mimeType: 'image/png'));
    }
  }
  try {
    final result = await SharePlus.instance.share(ShareParams(files: files, text: text, sharePositionOrigin: origin, downloadFallbackEnabled: false));
    return result.status != ShareResultStatus.dismissed;
  } on Exception catch (e) {
    // A browser refuses a share it thinks the page asked for on its own —
    // past the tap that asked, when the images were not ready in time — and
    // share_plus hands that on as an Exception; an Error is a fault.
    if (!kIsWeb) rethrow;
    throw ImageExportRefused(failed, e);
  }
}
