// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Names run together into one phrase, the way the current language does it.

import 'i18n/strings.g.dart';

/// [items] as one phrase: "A", "A & B", "A, B & C". The last two take
/// `common.list.pair`, and each one before them `common.list.more`, so a
/// language words both joins its own way.
String joinList(List<String> items) => switch (items) {
  [] => '',
  [final only] => only,
  [final first, final second] => t.common.list.pair(first: first, second: second),
  [final first, ...final rest] => t.common.list.more(first: first, rest: joinList(rest)),
};
