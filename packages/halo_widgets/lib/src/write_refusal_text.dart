// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:halo_core/halo_core.dart';
import 'package:halo_i18n/halo_i18n.dart';

/// What the operator reads for [refusal]: the travelled clock's own English
/// (a developer-mode feature, worded where it is refused), and every shared
/// operation's reason from the catalog (docs/design/shared-operations.md §6.2),
/// a kiosk's among them (docs/design/kiosk.md).
String writeRefusalText(WriteRefused refusal) {
  final strings = t.sharedOperations.refused;
  return switch (refusal.kind) {
    WriteRefusalKind.travel => refusal.reason,
    WriteRefusalKind.sharingEnded => strings.sharingEnded,
    WriteRefusalKind.notAdmitted => strings.notAdmitted,
    WriteRefusalKind.noMaker => strings.noMaker,
    WriteRefusalKind.viewOnly => strings.viewOnly,
    WriteRefusalKind.notOwnContact => strings.notOwnContact,
    WriteRefusalKind.needsManage => strings.needsManage,
    WriteRefusalKind.needsOwner => strings.needsOwner,
    WriteRefusalKind.kiosk => t.kiosk.notAvailable,
    WriteRefusalKind.kioskViewOnly => t.kiosk.viewOnly,
    WriteRefusalKind.notOwnCall => t.kiosk.notOwnCall,
  };
}
