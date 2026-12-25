// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What stops a write to a contact: [WritePolicy]'s rules, judged on the rows
// already stored, before anything is written.

part of 'qsos_repository.dart';

extension _QsoWriteGate on QsosRepository {
  /// Throws [WriteRefused] if a NEW contact in [operationUuid] may not be
  /// written right now — see [WritePolicy] — and returns this device's
  /// standing in it as a member, null where it is none.
  ///
  /// [ourCall] is consulted only when [operationUuid] is empty: a contact
  /// inside an operation is made with that operation's station call, so the
  /// operation decides. For a contact with no operation the declared call is
  /// the only identity there is, exactly as a new operation's own callsign is
  /// (`markedForTravel`). [eventKinds] are those of the event rows the write
  /// adds, which a member's level may not hold.
  ///
  /// Reads the operation only while the clock is travelled, and the
  /// membership by its key.
  Future<MemberAccess?> _refuseNewQso(String operationUuid, {String ourCall = '', Iterable<String?> eventKinds = const []}) async {
    if (AppClock.instance.isTravelling) {
      final refusal = WritePolicy.forQso(operation: await _operationFor(operationUuid), ourCall: operationUuid.isEmpty ? ourCall : '');
      if (refusal != null) throw refusal;
    }
    final member = await memberAccessFor(db, operationUuid);
    for (final kind in {null, ...eventKinds}) {
      final refusal = WritePolicy.forMemberContact(member, eventKind: kind, isNew: true);
      if (refusal != null) throw refusal;
    }
    return member;
  }

  /// Throws [WriteRefused] if the STORED contact [uuid] may not be written,
  /// or, given [into], may not become [into]: an event of another kind, or a
  /// contact of another operation, where it is new, and where a `log` member
  /// may bring in only a contact it created.
  ///
  /// Judged on the row in the database, never on the caller's copy. The
  /// caller's is a selection-time snapshot — the same one [_writeDeleted]
  /// already refuses to trust for its own write — and an edit that declared
  /// `our.call` as a test call, or named this device its creator, would
  /// otherwise be its own permission slip.
  ///
  /// A row that is gone is not refused: the write below finds nothing and
  /// does nothing, which is the same outcome by a quieter route.
  ///
  /// The row is decoded only where a rule reads it: a row that cannot be
  /// read is left to the write, which reports it, and on a member's device
  /// is judged as the owner's contact, which a logger may not change.
  Future<void> _refuseStoredQso(String uuid, {Qso? into}) async {
    final row = await (db.select(db.qsos)..where((q) => q.uuid.equals(uuid))).getSingleOrNull();
    if (row == null) return;
    if (AppClock.instance.isTravelling) {
      final stored = qsoFromRow(row);
      final refusal = WritePolicy.forQso(operation: await _operationFor(stored.operationUuid), ourCall: stored.operationUuid.isEmpty ? stored.ourCall : '');
      if (refusal != null) throw refusal;
    }
    final member = await memberAccessFor(db, row.operation);
    final moving = into != null && into.operationUuid != row.operation;
    final destination = moving ? await _refuseNewQso(into.operationUuid, ourCall: into.ourCall, eventKinds: [into.eventKind]) : null;
    if (member == null && destination == null) return;
    var data = const <String, dynamic>{};
    try {
      if (jsonDecode(row.data) case final Map<String, dynamic> decoded) data = decoded;
    } on FormatException {
      // Judged as the owner's contact, with no kind.
    }
    final stored = Qso(uuid: uuid, operationUuid: row.operation, data: data);
    for (final kind in {stored.eventKind, ?into?.eventKind}) {
      final refusal =
          WritePolicy.forMemberContact(member, eventKind: kind, createdBy: createdByOf(data), isNew: false) ??
          WritePolicy.forMemberContact(destination, eventKind: kind, createdBy: createdByOf(data), isNew: false);
      if (refusal != null) throw refusal;
    }
  }

  /// Throws [WriteRefused] if kiosk mode does not let the operator write the
  /// contact [uuid], or a new one with none, in [operationUuid]
  /// ([WritePolicy.forKioskContact]). Judged on the stored row, as
  /// [_refuseStoredQso] is: an edit naming another operator would otherwise
  /// be its own permission.
  Future<void> _refuseInKiosk(String operationUuid, {String? uuid, String? eventKind}) async {
    final lock = db.kioskLock?.call();
    if (lock == null) return;
    final stored = uuid == null ? null : await get(uuid);
    if (uuid != null && stored == null) return;
    for (final operation in {operationUuid, ?stored?.operationUuid}) {
      final refusal = WritePolicy.forKioskContact(lock, operation: await _operationFor(operation), eventKind: eventKind, stored: stored);
      if (refusal != null) throw refusal;
    }
  }

  /// Throws [WriteRefused] if this device may not write every contact of
  /// [operationUuid] at once, as purging the operation does: the owner's
  /// alone in a shared operation, and nobody's while travelling over a real
  /// one.
  Future<void> _refuseWholeLog(String operationUuid) async {
    await _refuseNewQso(operationUuid);
    final refusal = WritePolicy.forMemberOperation(await memberAccessFor(db, operationUuid), owner: true);
    if (refusal != null) throw refusal;
  }

  /// The stored operation [uuid] names, or null when it names none.
  ///
  /// Only its calls are read, so the row is decoded here rather than
  /// reaching for `OperationsRepository` — this repository holds none, and the
  /// derived columns play no part in the judgement.
  Future<Operation?> _operationFor(String uuid) async {
    if (uuid.isEmpty) return null;
    final row = await (db.select(db.operations)..where((op) => op.uuid.equals(uuid))).getSingleOrNull();
    if (row == null) return null;
    return Operation(
      uuid: row.uuid,
      data: jsonDecode(row.data) as Map<String, dynamic>,
      localData: row.localData == null ? const {} : jsonDecode(row.localData!) as Map<String, dynamic>,
    );
  }
}
