// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The one place that decides whether the app may write to a record.
//
// One seam rather than a check at each write site. The travelled clock and a
// shared operation this device is a member of (docs/design/shared-operations.md
// §6.2) answer the same question at the same moment, and a reason added at
// nine call sites is a reason that gets missed at one of them.

import '../app_clock.dart';
import '../models/models.dart';
import '../models/operation_lifecycle.dart' show OperationStatus;
import '../models/operation_operator.dart' show contactIsByOperatorOf;

/// Why a write was refused.
enum WriteRefusalKind {
  /// The clock is travelled and the record is real data.
  travel,

  /// The shared operation's sharing has ended: a member's copy is read-only.
  sharingEnded,

  /// This device's membership is not active: a request still waiting, a
  /// device removed, or one that left.
  notAdmitted,

  /// This device is signed in to no account, or its account data is not yet
  /// the sync account's, so nothing it wrote would name its maker (§2), and
  /// every receiver would take it for the owner's.
  noMaker,

  /// This device's level is `watch`.
  viewOnly,

  /// At `log`, a contact another device created.
  notOwnContact,

  /// A write the `manage` level holds: the operation record, its start,
  /// pause, restart and break events, and the `active` and `paused` statuses.
  needsManage,

  /// A write only the owner makes: end events, the `completed`, `processed`
  /// and `archived` statuses, and deleting the operation.
  needsOwner,

  /// The device is in kiosk mode, which does not allow this write.
  kiosk,

  /// The device is in a kiosk that may only be looked at.
  kioskViewOnly,

  /// In kiosk mode, a contact another operator made.
  notOwnCall,
}

/// This device in kiosk mode (docs/design/kiosk.md): locked to one operation
/// for whoever walks up to it, who may log there ([canLog]) or only look.
class KioskLock {
  const KioskLock({required this.operationUuid, required this.canLog});

  final String operationUuid;
  final bool canLog;

  @override
  bool operator ==(Object other) => other is KioskLock && other.operationUuid == operationUuid && other.canLog == canLog;

  @override
  int get hashCode => Object.hash(operationUuid, canLog);
}

/// Thrown when a write is refused.
///
/// An exception rather than a `bool` return: a refused write must reach the
/// operator. A write that quietly does nothing is the failure this exists to
/// prevent, and the one a caller is most likely to write by accident.
///
/// [reason] is plain English with no i18n catalog. For [WriteRefusalKind.travel]
/// it is what the operator reads: travel requires developer mode, the same
/// call the DEVTT command's own notices make. Every other [kind] is worded by
/// the app from its catalog, and [reason] is only what a log line says.
class WriteRefused implements Exception {
  final String reason;
  final WriteRefusalKind kind;

  const WriteRefused(this.reason, {this.kind = WriteRefusalKind.travel});

  @override
  String toString() => reason;
}

/// [stationCall] with `/TEST` added to every callsign in it that is not
/// already a test call, while the clock is travelled — unchanged otherwise.
///
/// This is what makes the write gate escapable: an operation is judged by its
/// STORED callsign, so one created during travel has to arrive already marked
/// or the operator could never write to it. Applied per comma-separated call
/// rather than to the string as a whole, so a multi-operator `KI2D, W1AW`
/// reads as marked throughout rather than only on its last entry.
///
/// An empty call becomes `/TEST`, which is deliberately still a test call —
/// an operation created before its callsign is known must not be born
/// unwritable.
String markedForTravel(String stationCall) {
  if (!AppClock.instance.isTravelling) return stationCall;
  return stationCall.split(',').map((part) => part.trim()).map((call) => isTestCall(call) ? call : '$call/TEST').join(', ');
}

/// What this device may write in a shared operation it is a member of
/// (§6.2): its [level], and why it may write nothing at all when it may not
/// ([blocked]). Null, where one is asked for, for every operation this device
/// is not a member of: its account's own, shared or not, meet no refusal
/// here.
class MemberAccess {
  const MemberAccess({required this.level, this.deviceTag, this.blocked});

  /// `watch`, `log`, `edit` or `manage`; `watch` whenever [blocked] is set.
  final String level;

  /// This device's tag (§1), which a `log` member's own contacts carry as
  /// their `createdBy`. Null while it has no maker.
  final String? deviceTag;

  /// [WriteRefusalKind.sharingEnded], [WriteRefusalKind.notAdmitted] or
  /// [WriteRefusalKind.noMaker], or null when the level alone decides.
  final WriteRefusalKind? blocked;

  bool atLeast(String other) => accessLevels.indexOf(level) >= accessLevels.indexOf(other);

  @override
  bool operator ==(Object other) => other is MemberAccess && other.level == level && other.deviceTag == deviceTag && other.blocked == blocked;

  @override
  int get hashCode => Object.hash(level, deviceTag, blocked);
}

/// The levels a device writes at (§2), lowest first.
const accessLevels = ['watch', 'log', 'edit', 'manage', 'owner'];

/// The event kinds a manager writes (§2): those that run the operation.
const _managedEvents = {'start', 'pause', 'restart', 'break'};

/// The event kinds only the owner writes: the end of the log. `stop` is the
/// name app-polo's rows, and so this app's, carry.
const _ownedEvents = {'stop', 'end'};

/// The event kinds anyone adding to a log writes for themselves.
const _noteEvents = {'note', 'todo'};

/// Whether an event row of [kind] is the owner's alone to write.
bool eventKindIsOwners(String? kind) => _ownedEvents.contains(kind);

/// Whether an event row of [kind] only says something: it neither runs the
/// operation nor ends it.
bool eventKindIsNote(String? kind) => _noteEvents.contains(kind);

/// The statuses on the far side of the end event, the owner's to write.
const _ownedStatuses = {OperationStatus.completed, OperationStatus.processed, OperationStatus.archived};

/// Whether a record may be written right now.
///
/// While the clock is travelled only TEST data may be written, so everything a
/// travelled session produces is identifiable and purgeable — which is what
/// lets LoFi and peer sync keep running instead of being barred outright
/// (docs/design/time.md §4). Revision stamps are on the real clock either way
/// (`realNowMillis`), so what this protects is the QSO's own times: a
/// travelled `startAtMillis` on a REAL contact is indistinguishable from a
/// genuine one once it reaches another device.
class WritePolicy {
  /// Refusal for a write to [operation], or null when it may proceed.
  ///
  /// Judged on the operation ALREADY STORED, never on the incoming edit — an
  /// edit that adds `/TEST` to a real operation's callsign would otherwise be
  /// its own escape hatch, admitting every write after it.
  ///
  /// A null [operation] is refused while travelling: it means the row could
  /// not be read, and "unknown" read as "test" is the same wrong answer as no
  /// check at all. Creating an operation does not come through here — it
  /// cannot, having nothing stored yet — and is handled instead by seeding the
  /// station call with `/TEST` while travelling.
  static WriteRefused? forOperation(Operation? operation) {
    if (!AppClock.instance.isTravelling) return null;
    if (operation?.isTestOperation ?? false) return null;
    return const WriteRefused(_travelMessage);
  }

  /// Refusal for a write to a QSO in [operation], or null when it may proceed.
  ///
  /// A contact inside an operation is made with that operation's station call,
  /// so the operation is the whole answer and [ourCall] must be left empty:
  /// the contact's own call is not an independent identity, and treating it as
  /// one lets a `/TEST` call carry a contact INTO a real operation, where
  /// every cleanup path — all of which work per operation — is blind to it.
  ///
  /// [ourCall] decides only for a contact with no operation at all, which has
  /// nothing else to be identified by. Callers pass the STORED call for an
  /// existing contact; taking the caller's would let an edit declare itself
  /// test data and rewrite a real contact's times in one step.
  static WriteRefused? forQso({required Operation? operation, String ourCall = ''}) {
    if (!AppClock.instance.isTravelling) return null;
    if (operation?.isTestOperation ?? false) return null;
    if (operation == null && isTestCall(ourCall)) return null;
    return const WriteRefused(_travelMessage);
  }

  /// Refusal for an edit that would take an operation OUT of test data while
  /// the clock is travelled, or null when it may proceed.
  ///
  /// The mirror of [forOperation]'s escape hatch, and it exists for the
  /// operator's sake rather than the log's: clearing `/TEST` from an operation
  /// they are currently allowed to edit would lock them out of it on the very
  /// next write, with the edit that caused it already committed. Ending travel
  /// is the way to reclassify an operation.
  static WriteRefused? forOperationStayingTest(Operation updated) {
    if (!AppClock.instance.isTravelling) return null;
    if (updated.isTestOperation) return null;
    return const WriteRefused(
      'The clock is time travelling, so /T or /TEST cannot be removed from a station callsign — '
      'the operation would become unwritable. Run DEVTT to return to real time first.',
    );
  }

  /// Refusal for any write at all by [member] (§6.2), or null when its level
  /// allows some: what the logging panel locks on.
  static WriteRefused? forMember(MemberAccess? member) {
    if (member == null) return null;
    final kind = member.blocked ?? (member.level == 'watch' ? WriteRefusalKind.viewOnly : null);
    return kind == null ? null : _shared(kind);
  }

  /// Refusal for [member]'s write to a contact or event row, or null when it
  /// may proceed. [eventKind] is the row's, null for a contact; [createdBy]
  /// is the STORED row's creator, null for the owner's. [isNew] says the row
  /// does not exist yet, which every level from `log` up may add, as long as
  /// it is no event the level does not hold.
  ///
  /// A change to `createdBy` itself needs no rule here: every write keeps the
  /// stored creator, whatever the edit carries (`stampedBy`).
  static WriteRefused? forMemberContact(MemberAccess? member, {String? eventKind, String? createdBy, required bool isNew}) {
    if (member == null) return null;
    final refusal = forMember(member);
    if (refusal != null) return refusal;
    if (_ownedEvents.contains(eventKind)) return _shared(WriteRefusalKind.needsOwner);
    if (_managedEvents.contains(eventKind)) return member.atLeast('manage') ? null : _shared(WriteRefusalKind.needsManage);
    if (isNew || member.atLeast('edit')) return null;
    return createdBy != null && createdBy == member.deviceTag ? null : _shared(WriteRefusalKind.notOwnContact);
  }

  /// Refusal for [member]'s write to the operation record, or null when it
  /// may proceed. [status] is the status the write leaves, when it changes
  /// one, and [from] the stored one it leaves: reopening a finished log is
  /// the owner's, as finishing it is. [owner] marks a write only the owner
  /// makes whatever it carries, as deleting the operation is.
  static WriteRefused? forMemberOperation(MemberAccess? member, {String? status, String? from, bool owner = false}) {
    if (member == null) return null;
    final refusal = forMember(member);
    if (refusal != null) return refusal;
    if (owner || _ownedStatuses.contains(status) || (status != null && _ownedStatuses.contains(from))) return _shared(WriteRefusalKind.needsOwner);
    return member.atLeast('manage') ? null : _shared(WriteRefusalKind.needsManage);
  }

  /// Refusal for the operator's own write to a contact or event row of
  /// [operation] under [lock], or null when it may proceed. [stored] is the
  /// contact as it stands, null for a new one; [eventKind] is what the write
  /// makes of the row, null for a contact.
  ///
  /// Beside a membership's rules, never instead of them: a kiosk only ever
  /// narrows what the device may do. And only for a write the operator asked
  /// for: a lookup filling in a contact, a listener or a sync is the device
  /// owner's own setup at work, and goes on as it would unlocked.
  static WriteRefused? forKioskContact(KioskLock? lock, {required Operation? operation, String? eventKind, Qso? stored}) {
    if (lock == null) return null;
    if (!lock.canLog) return _kiosk(WriteRefusalKind.kioskViewOnly);
    if (operation == null || operation.uuid != lock.operationUuid) return _kiosk(WriteRefusalKind.kiosk);
    for (final kind in {eventKind, stored?.eventKind}) {
      if (_ownedEvents.contains(kind) || _managedEvents.contains(kind)) return _kiosk(WriteRefusalKind.kiosk);
    }
    // A note names nobody, so whose it is cannot be judged: held to the operator
    // call, a visitor could not tick off the to-do they just added.
    if (stored == null || _noteEvents.contains(stored.eventKind)) return null;
    return contactIsByOperatorOf(stored, operation) ? null : _kiosk(WriteRefusalKind.notOwnCall);
  }

  /// Refusal for the operator's own change to an operation's record under
  /// [lock]: none is allowed. The operator call is not one of them, a kiosk
  /// keeping it on the device (`OperationsRepository.setOperatorCall`).
  static WriteRefused? forKioskOperation(KioskLock? lock) => lock == null ? null : _kiosk(WriteRefusalKind.kiosk);

  static WriteRefused _kiosk(WriteRefusalKind kind) => WriteRefused('Refused in kiosk mode: ${kind.name}', kind: kind);

  static WriteRefused _shared(WriteRefusalKind kind) => WriteRefused('Refused in a shared operation: ${kind.name}', kind: kind);

  static const _travelMessage =
      'The clock is time travelling, so only test operations and contacts can be changed. '
      'Add /T or /TEST to the station callsign, or run DEVTT to return to real time.';
}
