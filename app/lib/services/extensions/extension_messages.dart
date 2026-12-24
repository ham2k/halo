// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// How an extension's messages reach the operator: the footer items and
// notices it posts, the declarative actions on them, and what becomes of all
// of that when the runtime it came from goes away.
//
// Extension-supplied text is DATA. Everything here renders it — nothing
// evaluates it — and an action is one of three shapes the app knows, never a
// callback back into the extension.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_markdown/flutter_markdown.dart' show MarkdownSizedImageBuilder;
import 'package:halo_i18n/halo_i18n.dart';
import 'package:halo_widgets/halo_widgets.dart';

import '../../config/navigation.dart';
import '../fyi_service.dart';
import '../link_opener.dart';
import '../status_bar_service.dart';

/// Opens an account's standalone dialog (Settings → Accounts), behind a
/// declarative `account` action. Supplied by the app shell.
typedef OpenAccount = void Function(String accountKey, {String? subkey});

/// Clears what the extensions in [dying] left in the footer and on the FYI
/// line, as their runtime generation goes down.
///
/// A hook that is about to stop existing cannot finish what it started: an
/// item it posted at 40% has nobody left to advance or clear it, and the
/// operator reads work still running that is not.
///
/// [returning] is the set the next generation loads. A key in it keeps its
/// NOTICES — most restarts here are one extension toggled in the panel, and
/// an "account expired, reconnect" card is the operator's to answer, not a
/// casualty of an unrelated toggle. A key that is not coming back — disabled,
/// or a retired built-in whose catalog twin runs instead, as `ham2k-wca` does
/// for `wca`, so nothing will ever post to the old namespace again — loses its
/// notices too, the way an uninstall does. Dismissed, not deleted: Recent
/// Notices keeps them either way.
///
/// Only what an extension posted through its own namespace, or through a
/// sub-extension's that [owns] says it answers for. A data file's progress is
/// the app's (`dataFile:…`) and outlives any one generation.
void clearGenerationStatus({
  required StatusBarService? statusBar,
  required FyiService? fyi,
  required Iterable<String> dying,
  required Set<String> returning,
  bool Function(String ns) Function(String key)? owns,
}) {
  for (final key in dying) {
    statusBar?.clearNamespace(key, notices: !returning.contains(key), owns: owns?.call(key));
    fyi?.clearExtension(key, owns: owns?.call(key));
  }
}

/// Notice actions from extensions are declarative JSON, not callbacks back
/// into the extension (matches the `activity` hook's "describe UI as data"
/// convention) — `link` opens a URL, `dialog` shows a markdown dialog.
List<StatusBarAction> noticeActionsFromJson(dynamic raw, {required OpenAccount? onOpenAccount, MarkdownSizedImageBuilder? images, String? origin}) {
  if (raw is! List) return const [];
  final actions = <StatusBarAction>[];
  for (final entry in raw) {
    if (entry is! Map) continue;
    final map = entry.cast<String, dynamic>();
    final label = map['label'] as String?;
    final handler = declarativeActionHandler(map, onOpenAccount: onOpenAccount, images: images, origin: origin);
    if (label == null || handler == null) continue;
    actions.add(StatusBarAction(label: label, onTap: handler));
  }
  return actions;
}

/// The tap handler for one declarative action (the SDK's NoticeAction):
/// `link` opens a URL, `dialog` shows a markdown dialog, `account` opens that
/// account's standalone dialog via [onOpenAccount]. Returns null for
/// malformed or unknown actions, which the caller drops.
///
/// [images] draws the images of a dialog's markdown: the extension's own,
/// from `extensionImagesFor`. Null draws each as its alt text. [origin] is
/// the line over a dialog it opens (`ExtensionService.originLineFor`).
VoidCallback? declarativeActionHandler(Map<String, dynamic> map, {required OpenAccount? onOpenAccount, MarkdownSizedImageBuilder? images, String? origin}) {
  switch (map['type'] as String?) {
    case 'link':
      final url = map['url'] as String?;
      if (url == null) return null;
      return () => openExternalUrl(url);
    case 'dialog':
      final text = map['text'] as String? ?? '';
      final title = map['title'] as String?;
      return () => showExtensionMarkdownDialog(title: title, text: text, onOpenAccount: onOpenAccount, images: images, origin: origin);
    case 'account':
      final key = map['key'] as String?;
      if (key == null) return null;
      return () => onOpenAccount?.call(key, subkey: map['subkey'] as String?);
  }
  return null;
}

/// Completes when the dialog closes, so a caller holding the dialog surface
/// for it knows when it is free again.
Future<void> showExtensionMarkdownDialog({
  String? title,
  required String text,
  List<Map<String, dynamic>> actions = const [],
  required OpenAccount? onOpenAccount,
  MarkdownSizedImageBuilder? images,
  String? origin,
}) async {
  final context = navigatorKey.currentContext;
  if (context == null) return;
  await showHaloDialog<void>(
    context: context,
    builder: (dialogContext) => HaloDialog(
      wide: true,
      // With no title of its own, the line stands as the header: a dialog
      // from an extension is never one with nothing over it to say so.
      title: origin == null
          ? (title != null ? Text(title) : null)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [OriginLine(origin), if (title != null) haloDialogTitleText(Text(title))],
            ),
      // Inside the route: a MarkdownImages around the caller would not reach it.
      content: images == null
          ? HaloMarkdown(data: text)
          : MarkdownImages(
              builder: images,
              child: HaloMarkdown(data: text),
            ),
      cancel: TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: Text(t.common.done)),
      actions: [
        for (final action in actions)
          if (action['label'] is String && declarativeActionHandler(action, onOpenAccount: onOpenAccount, images: images, origin: origin) != null)
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                declarativeActionHandler(action, onOpenAccount: onOpenAccount, images: images, origin: origin)!();
              },
              child: Text(action['label'] as String),
            ),
      ],
    ),
  );
}

/// The footer key an extension's status result messages share: one line in
/// the footer per extension, each replacing the last.
String resultMessageKey(String ns) => '$ns:resultMessage';

/// A status result message's landing, wired by the app to the footer under
/// [resultMessageKey] through whatever holds that key's writes in order.
typedef WriteResultMessage = void Function(String ns, {String? icon, String? title, required String text});

/// A ResultMessage's fields (the SDK type of the same name), read before
/// anything is awaited or held: a malformed message is the caller's error at
/// the call, not in a future nobody holds.
({bool dialog, String? icon, String? title, String text, List<Map<String, dynamic>> actions}) readResultMessage(Map<String, dynamic> message) => (
  dialog: message['presentation'] == 'dialog',
  icon: message['icon'] as String?,
  title: message['title'] as String?,
  text: message['text'] as String? ?? '',
  actions: ((message['actions'] as List?) ?? const []).whereType<Map<dynamic, dynamic>>().map((a) => a.cast<String, dynamic>()).toList(),
);

/// Presents a hook result's `userMessage`: `status` is a transient
/// status-bar message, landed through [writeStatus]; `dialog` a modal
/// markdown dialog whose buttons are declarative NoticeActions. The
/// imperative `showMessage` host call reads the same fields and goes through
/// the app's dialog gate and footer budgets instead. Completes when a dialog
/// closes, at once for a status message.
Future<void> presentExtensionResultMessage(
  Map<String, dynamic> message, {
  required WriteResultMessage writeStatus,
  required OpenAccount? onOpenAccount,
  String ns = 'extensions',
  MarkdownSizedImageBuilder? images,
  String? origin,
}) async {
  final fields = readResultMessage(message);
  if (fields.dialog) {
    await showExtensionMarkdownDialog(
      title: fields.title,
      text: fields.text,
      actions: fields.actions,
      onOpenAccount: onOpenAccount,
      images: images,
      origin: origin,
    );
  } else {
    writeStatus(ns, icon: fields.icon, title: fields.title, text: fields.text);
  }
}
