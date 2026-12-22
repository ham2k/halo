// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'package:halo_i18n/halo_i18n.dart';

/// The user-facing identity of a LoFi account map (`current_account` or an
/// entry in `accounts`): the email IS the identity — callsigns describe
/// operators, not accounts, and several operators can share one account.
/// A server-side `pending_email` (not yet confirmed) shows first, marked as
/// pending — unless [includePending] is false, for rows whose tap acts on
/// the confirmed email and must not display an address the action won't
/// use. An account with no email at all is "Anonymous Account (#XXXXXXXX)"
/// with the uuid's first 8 characters, the same convention app-polo uses.
/// Returns null when the map carries none of those (an empty placeholder
/// while account data is still loading, or a failed fetch).
String? syncAccountIdentity(Map<dynamic, dynamic>? account, {bool includePending = true}) =>
    _emailIdentity(account, includePending: includePending) ?? _anonymousIdentity(account);

/// The one-line account description shared by the Sync panel and the
/// Settings panel's sync group, from the whole `getAccountData` payload: the email
/// followed by the account's short id when an email identifies the account,
/// the bare anonymous label (which already carries that id) for an
/// email-less account, or "Not linked yet" when there is no account data at
/// all. The id belongs on the row because it is what support asks for; no
/// "Linked as" prefix — the row is already titled "Account".
///
/// A pending email folds the id into the one parenthesis it already carries —
/// "(pending confirmation - #XXXXXXXX)" — rather than trailing a second set
/// after the first.
String syncAccountLabel(Object? accountData) {
  final current = accountData is Map ? accountData['current_account'] : null;
  final account = current is Map ? current : null;
  final id = _shortId(account);

  final pending = _pendingEmail(account);
  if (pending != null) {
    return id == null ? t.syncAccount.pendingConfirmation(email: pending) : t.syncAccount.pendingConfirmationWithId(email: pending, id: id);
  }

  final email = _field(account, 'email');
  if (email != null) {
    return id == null ? email : t.settings.syncPanel.linkedAccount(account: email, id: id);
  }
  return _anonymousIdentity(account) ?? t.settings.syncPanel.notLinked;
}

String? _emailIdentity(Map<dynamic, dynamic>? account, {required bool includePending}) {
  if (includePending) {
    final pending = _pendingEmail(account);
    if (pending != null) return t.syncAccount.pendingConfirmation(email: pending);
  }
  return _field(account, 'email');
}

/// The address awaiting confirmation, or null when there is none — a
/// `pending_email` equal to the confirmed one is not a change in flight.
String? _pendingEmail(Map<dynamic, dynamic>? account) {
  final pending = _field(account, 'pending_email');
  return pending == _field(account, 'email') ? null : pending;
}

String? _anonymousIdentity(Map<dynamic, dynamic>? account) {
  final id = _shortId(account);
  if (id == null) return null;
  return t.syncAccount.anonymous(id: id);
}

/// An account's short id ("#XXXXXXXX" without the "#"), from its bare uuid —
/// for an account known only by uuid, as the sync engine names one.
String syncAccountShortId(String uuid) => _shortId({'uuid': uuid}) ?? uuid;

/// The uuid's first 8 characters, upper-cased — app-polo's convention, and
/// short enough to read aloud to support.
String? _shortId(Map<dynamic, dynamic>? account) {
  final uuid = _field(account, 'uuid');
  if (uuid == null) return null;
  return (uuid.length > 8 ? uuid.substring(0, 8) : uuid).toUpperCase();
}

String? _field(Map<dynamic, dynamic>? account, String key) {
  final value = account?[key];
  return value is String && value.isNotEmpty ? value : null;
}

/// The server's counts for the current account, from a `getAccountData`
/// payload, on this device's own rule: `operations.active` and
/// `qsos.contacts` (LoFi's `QSO.contacts` — no tombstones, no event markers,
/// nothing under a deleted operation; the rule `QsosRepository.syncCounts`
/// applies locally). `total` is every row, tombstones included, and the only
/// count a LoFi that predates the other two sends — so it stands in when they
/// are absent. Null on a side the payload does not report at all.
///
/// The ONE reader for every surface that puts a server count beside a local
/// one (the Sync panel's Synced Data row, the Switch Accounts dialog): two
/// surfaces reading the payload by different keys would show one account
/// with two sizes.
({int? operations, int? qsos}) syncAccountCounts(Map<dynamic, dynamic>? accountData) {
  int? read(String side, String preferred) {
    final counts = accountData?[side] as Map?;
    return ((counts?[preferred] ?? counts?['total']) as num?)?.toInt();
  }

  return (operations: read('operations', 'active'), qsos: read('qsos', 'contacts'));
}

/// The current account's uuid from a `getAccountData` payload, or null when
/// the payload names no account.
String? syncAccountUuid(Object? accountData) {
  final current = accountData is Map ? accountData['current_account'] : null;
  return _field(current is Map ? current : null, 'uuid');
}

/// This device's own level on the account a `getAccountData` payload names
/// (`current_permission`), or null where the payload does not say: a server
/// that predates it, or a grant no longer active.
String? syncAccountLevel(Object? accountData) {
  final permission = accountData is Map ? accountData['current_permission'] : null;
  if (permission is! Map || permission['status'] != 'active') return null;
  return _field(permission, 'level');
}

/// The callsign of the account a `getAccountData` payload names, upper-cased,
/// for a profile that has none of its own — or null when the account has no
/// callsign, or this device is only a guest on it. A device below manage (a
/// club station linked at log, a viewer) is on somebody else's account, and
/// that account's callsign is its owner's, not this operator's. A payload
/// that does not say which level the device holds counts as its own; one that
/// names a guest level does not, active or not.
String? syncAccountCall(Object? accountData) {
  final current = accountData is Map ? accountData['current_account'] : null;
  final call = _field(current is Map ? current : null, 'call')?.trim().toUpperCase();
  if (call == null || call.isEmpty) return null;
  final permission = accountData is Map ? accountData['current_permission'] : null;
  return switch (permission is Map ? _field(permission, 'level') : null) {
    null || 'manage' || 'owner' => call,
    _ => null,
  };
}

/// Whether the account is on a plan backed by a subscription row. The
/// server reports the free plan as a subscription with no `id` — it is never
/// persisted — so the id, not the presence of `subscription`, is the test.
bool syncAccountSubscribed(Object? accountData) {
  final subscription = accountData is Map ? accountData['subscription'] : null;
  return subscription is Map && subscription['id'] != null;
}
