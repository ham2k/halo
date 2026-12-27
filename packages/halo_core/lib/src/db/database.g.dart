// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $OperationsTable extends Operations
    with TableInfo<$OperationsTable, OperationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OperationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _localDataMeta = const VerificationMeta(
    'localData',
  );
  @override
  late final GeneratedColumn<String> localData = GeneratedColumn<String>(
    'local_data',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startAtMillisMinMeta = const VerificationMeta(
    'startAtMillisMin',
  );
  @override
  late final GeneratedColumn<int> startAtMillisMin = GeneratedColumn<int>(
    'start_at_millis_min',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startAtMillisMaxMeta = const VerificationMeta(
    'startAtMillisMax',
  );
  @override
  late final GeneratedColumn<int> startAtMillisMax = GeneratedColumn<int>(
    'start_at_millis_max',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _qsoCountMeta = const VerificationMeta(
    'qsoCount',
  );
  @override
  late final GeneratedColumn<int> qsoCount = GeneratedColumn<int>(
    'qso_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _purgedMeta = const VerificationMeta('purged');
  @override
  late final GeneratedColumn<bool> purged = GeneratedColumn<bool>(
    'purged',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("purged" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _purgedLocallyMeta = const VerificationMeta(
    'purgedLocally',
  );
  @override
  late final GeneratedColumn<bool> purgedLocally = GeneratedColumn<bool>(
    'purged_locally',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("purged_locally" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtMillisMeta = const VerificationMeta(
    'updatedAtMillis',
  );
  @override
  late final GeneratedColumn<int> updatedAtMillis = GeneratedColumn<int>(
    'updated_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localSeqMeta = const VerificationMeta(
    'localSeq',
  );
  @override
  late final GeneratedColumn<int> localSeq = GeneratedColumn<int>(
    'local_seq',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    data,
    localData,
    startAtMillisMin,
    startAtMillisMax,
    qsoCount,
    deleted,
    synced,
    purged,
    purgedLocally,
    updatedAtMillis,
    status,
    localSeq,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'operations';
  @override
  VerificationContext validateIntegrity(
    Insertable<OperationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    }
    if (data.containsKey('local_data')) {
      context.handle(
        _localDataMeta,
        localData.isAcceptableOrUnknown(data['local_data']!, _localDataMeta),
      );
    }
    if (data.containsKey('start_at_millis_min')) {
      context.handle(
        _startAtMillisMinMeta,
        startAtMillisMin.isAcceptableOrUnknown(
          data['start_at_millis_min']!,
          _startAtMillisMinMeta,
        ),
      );
    }
    if (data.containsKey('start_at_millis_max')) {
      context.handle(
        _startAtMillisMaxMeta,
        startAtMillisMax.isAcceptableOrUnknown(
          data['start_at_millis_max']!,
          _startAtMillisMaxMeta,
        ),
      );
    }
    if (data.containsKey('qso_count')) {
      context.handle(
        _qsoCountMeta,
        qsoCount.isAcceptableOrUnknown(data['qso_count']!, _qsoCountMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    if (data.containsKey('purged')) {
      context.handle(
        _purgedMeta,
        purged.isAcceptableOrUnknown(data['purged']!, _purgedMeta),
      );
    }
    if (data.containsKey('purged_locally')) {
      context.handle(
        _purgedLocallyMeta,
        purgedLocally.isAcceptableOrUnknown(
          data['purged_locally']!,
          _purgedLocallyMeta,
        ),
      );
    }
    if (data.containsKey('updated_at_millis')) {
      context.handle(
        _updatedAtMillisMeta,
        updatedAtMillis.isAcceptableOrUnknown(
          data['updated_at_millis']!,
          _updatedAtMillisMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('local_seq')) {
      context.handle(
        _localSeqMeta,
        localSeq.isAcceptableOrUnknown(data['local_seq']!, _localSeqMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  OperationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OperationRow(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
      localData: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_data'],
      ),
      startAtMillisMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_at_millis_min'],
      ),
      startAtMillisMax: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_at_millis_max'],
      ),
      qsoCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qso_count'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
      purged: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}purged'],
      )!,
      purgedLocally: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}purged_locally'],
      )!,
      updatedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_millis'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      ),
      localSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}local_seq'],
      ),
    );
  }

  @override
  $OperationsTable createAlias(String alias) {
    return $OperationsTable(attachedDatabase, alias);
  }
}

class OperationRow extends DataClass implements Insertable<OperationRow> {
  final String uuid;
  final String data;

  /// Device-local state that never syncs (e.g. UI preferences per operation).
  final String? localData;
  final int? startAtMillisMin;
  final int? startAtMillisMax;
  final int qsoCount;
  final bool deleted;
  final bool synced;

  /// Set alongside `deleted` when a Test Operation is deleted
  /// (`OperationsRepository.purge`, docs: Test Operations): the tombstone
  /// still pushes through the normal dirty-row sync, and once that push is
  /// acknowledged the row is physically removed. LoFi removes a purged
  /// record outright rather than keeping the tombstone, so no other device
  /// hears of it from there; peer sync still carries the flag. `purged`
  /// alone doesn't say WHO gets to act on it without asking — see
  /// [purgedLocally].
  final bool purged;

  /// True only when THIS device is the one that called
  /// `OperationsRepository.purge` — never set by `mergeFromSync`, which
  /// leaves it at its default `false` no matter what the incoming record's
  /// `purged` says. `hardDeletePurged`'s auto-sweep requires this: a
  /// locally-initiated purge already went through a confirmation dialog on
  /// this device, so it's safe to remove once synced, but a `purged` flag
  /// that only ever arrived via sync has not been confirmed HERE and must
  /// wait for the operator to say so (`OperationsRepository.
  /// confirmReceivedPurges`) — the whole point of `purged` travelling to
  /// another device at all (in practice from a peer; LoFi relays none) is
  /// so every device that receives it asks, not so it silently agrees.
  final bool purgedLocally;

  /// Mirrors `data.updatedAtMillis` (stamped on every local write, app-polo
  /// convention) so sync can compare revisions without decoding the blob:
  /// `markSynced` only flips rows whose stamp still matches what was sent,
  /// and `mergeFromSync` skips inbound records older than the local row.
  final int? updatedAtMillis;

  /// Mirrors `data.status` — the lifecycle state
  /// (`operation_lifecycle.dart`). A column so the sweep can select its
  /// candidates, and the operation list can filter, without decoding every
  /// blob. Null for every operation written before the lifecycle existed and
  /// for everything app-polo writes; the sweep derives one on its first pass.
  final String? status;

  /// This device's own order of writes ([kLocalSeqTriggers]): set from
  /// [LocalStamps] each time the row is stored here, from any source. Never
  /// travels. The peer outbox finds what changed by it rather than by
  /// [updatedAtMillis], which a record merged from elsewhere carries from the
  /// device that wrote it, at or below what the outbox last scanned
  /// (peer-network.md §2). Null for a row stored before v32 and not since.
  final int? localSeq;
  const OperationRow({
    required this.uuid,
    required this.data,
    this.localData,
    this.startAtMillisMin,
    this.startAtMillisMax,
    required this.qsoCount,
    required this.deleted,
    required this.synced,
    required this.purged,
    required this.purgedLocally,
    this.updatedAtMillis,
    this.status,
    this.localSeq,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['data'] = Variable<String>(data);
    if (!nullToAbsent || localData != null) {
      map['local_data'] = Variable<String>(localData);
    }
    if (!nullToAbsent || startAtMillisMin != null) {
      map['start_at_millis_min'] = Variable<int>(startAtMillisMin);
    }
    if (!nullToAbsent || startAtMillisMax != null) {
      map['start_at_millis_max'] = Variable<int>(startAtMillisMax);
    }
    map['qso_count'] = Variable<int>(qsoCount);
    map['deleted'] = Variable<bool>(deleted);
    map['synced'] = Variable<bool>(synced);
    map['purged'] = Variable<bool>(purged);
    map['purged_locally'] = Variable<bool>(purgedLocally);
    if (!nullToAbsent || updatedAtMillis != null) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis);
    }
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<String>(status);
    }
    if (!nullToAbsent || localSeq != null) {
      map['local_seq'] = Variable<int>(localSeq);
    }
    return map;
  }

  OperationsCompanion toCompanion(bool nullToAbsent) {
    return OperationsCompanion(
      uuid: Value(uuid),
      data: Value(data),
      localData: localData == null && nullToAbsent
          ? const Value.absent()
          : Value(localData),
      startAtMillisMin: startAtMillisMin == null && nullToAbsent
          ? const Value.absent()
          : Value(startAtMillisMin),
      startAtMillisMax: startAtMillisMax == null && nullToAbsent
          ? const Value.absent()
          : Value(startAtMillisMax),
      qsoCount: Value(qsoCount),
      deleted: Value(deleted),
      synced: Value(synced),
      purged: Value(purged),
      purgedLocally: Value(purgedLocally),
      updatedAtMillis: updatedAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAtMillis),
      status: status == null && nullToAbsent
          ? const Value.absent()
          : Value(status),
      localSeq: localSeq == null && nullToAbsent
          ? const Value.absent()
          : Value(localSeq),
    );
  }

  factory OperationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OperationRow(
      uuid: serializer.fromJson<String>(json['uuid']),
      data: serializer.fromJson<String>(json['data']),
      localData: serializer.fromJson<String?>(json['localData']),
      startAtMillisMin: serializer.fromJson<int?>(json['startAtMillisMin']),
      startAtMillisMax: serializer.fromJson<int?>(json['startAtMillisMax']),
      qsoCount: serializer.fromJson<int>(json['qsoCount']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      synced: serializer.fromJson<bool>(json['synced']),
      purged: serializer.fromJson<bool>(json['purged']),
      purgedLocally: serializer.fromJson<bool>(json['purgedLocally']),
      updatedAtMillis: serializer.fromJson<int?>(json['updatedAtMillis']),
      status: serializer.fromJson<String?>(json['status']),
      localSeq: serializer.fromJson<int?>(json['localSeq']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'data': serializer.toJson<String>(data),
      'localData': serializer.toJson<String?>(localData),
      'startAtMillisMin': serializer.toJson<int?>(startAtMillisMin),
      'startAtMillisMax': serializer.toJson<int?>(startAtMillisMax),
      'qsoCount': serializer.toJson<int>(qsoCount),
      'deleted': serializer.toJson<bool>(deleted),
      'synced': serializer.toJson<bool>(synced),
      'purged': serializer.toJson<bool>(purged),
      'purgedLocally': serializer.toJson<bool>(purgedLocally),
      'updatedAtMillis': serializer.toJson<int?>(updatedAtMillis),
      'status': serializer.toJson<String?>(status),
      'localSeq': serializer.toJson<int?>(localSeq),
    };
  }

  OperationRow copyWith({
    String? uuid,
    String? data,
    Value<String?> localData = const Value.absent(),
    Value<int?> startAtMillisMin = const Value.absent(),
    Value<int?> startAtMillisMax = const Value.absent(),
    int? qsoCount,
    bool? deleted,
    bool? synced,
    bool? purged,
    bool? purgedLocally,
    Value<int?> updatedAtMillis = const Value.absent(),
    Value<String?> status = const Value.absent(),
    Value<int?> localSeq = const Value.absent(),
  }) => OperationRow(
    uuid: uuid ?? this.uuid,
    data: data ?? this.data,
    localData: localData.present ? localData.value : this.localData,
    startAtMillisMin: startAtMillisMin.present
        ? startAtMillisMin.value
        : this.startAtMillisMin,
    startAtMillisMax: startAtMillisMax.present
        ? startAtMillisMax.value
        : this.startAtMillisMax,
    qsoCount: qsoCount ?? this.qsoCount,
    deleted: deleted ?? this.deleted,
    synced: synced ?? this.synced,
    purged: purged ?? this.purged,
    purgedLocally: purgedLocally ?? this.purgedLocally,
    updatedAtMillis: updatedAtMillis.present
        ? updatedAtMillis.value
        : this.updatedAtMillis,
    status: status.present ? status.value : this.status,
    localSeq: localSeq.present ? localSeq.value : this.localSeq,
  );
  OperationRow copyWithCompanion(OperationsCompanion data) {
    return OperationRow(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      data: data.data.present ? data.data.value : this.data,
      localData: data.localData.present ? data.localData.value : this.localData,
      startAtMillisMin: data.startAtMillisMin.present
          ? data.startAtMillisMin.value
          : this.startAtMillisMin,
      startAtMillisMax: data.startAtMillisMax.present
          ? data.startAtMillisMax.value
          : this.startAtMillisMax,
      qsoCount: data.qsoCount.present ? data.qsoCount.value : this.qsoCount,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      synced: data.synced.present ? data.synced.value : this.synced,
      purged: data.purged.present ? data.purged.value : this.purged,
      purgedLocally: data.purgedLocally.present
          ? data.purgedLocally.value
          : this.purgedLocally,
      updatedAtMillis: data.updatedAtMillis.present
          ? data.updatedAtMillis.value
          : this.updatedAtMillis,
      status: data.status.present ? data.status.value : this.status,
      localSeq: data.localSeq.present ? data.localSeq.value : this.localSeq,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OperationRow(')
          ..write('uuid: $uuid, ')
          ..write('data: $data, ')
          ..write('localData: $localData, ')
          ..write('startAtMillisMin: $startAtMillisMin, ')
          ..write('startAtMillisMax: $startAtMillisMax, ')
          ..write('qsoCount: $qsoCount, ')
          ..write('deleted: $deleted, ')
          ..write('synced: $synced, ')
          ..write('purged: $purged, ')
          ..write('purgedLocally: $purgedLocally, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('status: $status, ')
          ..write('localSeq: $localSeq')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uuid,
    data,
    localData,
    startAtMillisMin,
    startAtMillisMax,
    qsoCount,
    deleted,
    synced,
    purged,
    purgedLocally,
    updatedAtMillis,
    status,
    localSeq,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OperationRow &&
          other.uuid == this.uuid &&
          other.data == this.data &&
          other.localData == this.localData &&
          other.startAtMillisMin == this.startAtMillisMin &&
          other.startAtMillisMax == this.startAtMillisMax &&
          other.qsoCount == this.qsoCount &&
          other.deleted == this.deleted &&
          other.synced == this.synced &&
          other.purged == this.purged &&
          other.purgedLocally == this.purgedLocally &&
          other.updatedAtMillis == this.updatedAtMillis &&
          other.status == this.status &&
          other.localSeq == this.localSeq);
}

class OperationsCompanion extends UpdateCompanion<OperationRow> {
  final Value<String> uuid;
  final Value<String> data;
  final Value<String?> localData;
  final Value<int?> startAtMillisMin;
  final Value<int?> startAtMillisMax;
  final Value<int> qsoCount;
  final Value<bool> deleted;
  final Value<bool> synced;
  final Value<bool> purged;
  final Value<bool> purgedLocally;
  final Value<int?> updatedAtMillis;
  final Value<String?> status;
  final Value<int?> localSeq;
  final Value<int> rowid;
  const OperationsCompanion({
    this.uuid = const Value.absent(),
    this.data = const Value.absent(),
    this.localData = const Value.absent(),
    this.startAtMillisMin = const Value.absent(),
    this.startAtMillisMax = const Value.absent(),
    this.qsoCount = const Value.absent(),
    this.deleted = const Value.absent(),
    this.synced = const Value.absent(),
    this.purged = const Value.absent(),
    this.purgedLocally = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.status = const Value.absent(),
    this.localSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OperationsCompanion.insert({
    required String uuid,
    this.data = const Value.absent(),
    this.localData = const Value.absent(),
    this.startAtMillisMin = const Value.absent(),
    this.startAtMillisMax = const Value.absent(),
    this.qsoCount = const Value.absent(),
    this.deleted = const Value.absent(),
    this.synced = const Value.absent(),
    this.purged = const Value.absent(),
    this.purgedLocally = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.status = const Value.absent(),
    this.localSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid);
  static Insertable<OperationRow> custom({
    Expression<String>? uuid,
    Expression<String>? data,
    Expression<String>? localData,
    Expression<int>? startAtMillisMin,
    Expression<int>? startAtMillisMax,
    Expression<int>? qsoCount,
    Expression<bool>? deleted,
    Expression<bool>? synced,
    Expression<bool>? purged,
    Expression<bool>? purgedLocally,
    Expression<int>? updatedAtMillis,
    Expression<String>? status,
    Expression<int>? localSeq,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (data != null) 'data': data,
      if (localData != null) 'local_data': localData,
      if (startAtMillisMin != null) 'start_at_millis_min': startAtMillisMin,
      if (startAtMillisMax != null) 'start_at_millis_max': startAtMillisMax,
      if (qsoCount != null) 'qso_count': qsoCount,
      if (deleted != null) 'deleted': deleted,
      if (synced != null) 'synced': synced,
      if (purged != null) 'purged': purged,
      if (purgedLocally != null) 'purged_locally': purgedLocally,
      if (updatedAtMillis != null) 'updated_at_millis': updatedAtMillis,
      if (status != null) 'status': status,
      if (localSeq != null) 'local_seq': localSeq,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OperationsCompanion copyWith({
    Value<String>? uuid,
    Value<String>? data,
    Value<String?>? localData,
    Value<int?>? startAtMillisMin,
    Value<int?>? startAtMillisMax,
    Value<int>? qsoCount,
    Value<bool>? deleted,
    Value<bool>? synced,
    Value<bool>? purged,
    Value<bool>? purgedLocally,
    Value<int?>? updatedAtMillis,
    Value<String?>? status,
    Value<int?>? localSeq,
    Value<int>? rowid,
  }) {
    return OperationsCompanion(
      uuid: uuid ?? this.uuid,
      data: data ?? this.data,
      localData: localData ?? this.localData,
      startAtMillisMin: startAtMillisMin ?? this.startAtMillisMin,
      startAtMillisMax: startAtMillisMax ?? this.startAtMillisMax,
      qsoCount: qsoCount ?? this.qsoCount,
      deleted: deleted ?? this.deleted,
      synced: synced ?? this.synced,
      purged: purged ?? this.purged,
      purgedLocally: purgedLocally ?? this.purgedLocally,
      updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
      status: status ?? this.status,
      localSeq: localSeq ?? this.localSeq,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (localData.present) {
      map['local_data'] = Variable<String>(localData.value);
    }
    if (startAtMillisMin.present) {
      map['start_at_millis_min'] = Variable<int>(startAtMillisMin.value);
    }
    if (startAtMillisMax.present) {
      map['start_at_millis_max'] = Variable<int>(startAtMillisMax.value);
    }
    if (qsoCount.present) {
      map['qso_count'] = Variable<int>(qsoCount.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    if (purged.present) {
      map['purged'] = Variable<bool>(purged.value);
    }
    if (purgedLocally.present) {
      map['purged_locally'] = Variable<bool>(purgedLocally.value);
    }
    if (updatedAtMillis.present) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (localSeq.present) {
      map['local_seq'] = Variable<int>(localSeq.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OperationsCompanion(')
          ..write('uuid: $uuid, ')
          ..write('data: $data, ')
          ..write('localData: $localData, ')
          ..write('startAtMillisMin: $startAtMillisMin, ')
          ..write('startAtMillisMax: $startAtMillisMax, ')
          ..write('qsoCount: $qsoCount, ')
          ..write('deleted: $deleted, ')
          ..write('synced: $synced, ')
          ..write('purged: $purged, ')
          ..write('purgedLocally: $purgedLocally, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('status: $status, ')
          ..write('localSeq: $localSeq, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $QsosTable extends Qsos with TableInfo<$QsosTable, QsoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QsosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ourCallMeta = const VerificationMeta(
    'ourCall',
  );
  @override
  late final GeneratedColumn<String> ourCall = GeneratedColumn<String>(
    'our_call',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _theirCallMeta = const VerificationMeta(
    'theirCall',
  );
  @override
  late final GeneratedColumn<String> theirCall = GeneratedColumn<String>(
    'their_call',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bandMeta = const VerificationMeta('band');
  @override
  late final GeneratedColumn<String> band = GeneratedColumn<String>(
    'band',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startAtMillisMeta = const VerificationMeta(
    'startAtMillis',
  );
  @override
  late final GeneratedColumn<int> startAtMillis = GeneratedColumn<int>(
    'start_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _purgedMeta = const VerificationMeta('purged');
  @override
  late final GeneratedColumn<bool> purged = GeneratedColumn<bool>(
    'purged',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("purged" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _scoreCacheMeta = const VerificationMeta(
    'scoreCache',
  );
  @override
  late final GeneratedColumn<String> scoreCache = GeneratedColumn<String>(
    'score_cache',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMillisMeta = const VerificationMeta(
    'updatedAtMillis',
  );
  @override
  late final GeneratedColumn<int> updatedAtMillis = GeneratedColumn<int>(
    'updated_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localSeqMeta = const VerificationMeta(
    'localSeq',
  );
  @override
  late final GeneratedColumn<int> localSeq = GeneratedColumn<int>(
    'local_seq',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    operation,
    ourCall,
    theirCall,
    band,
    mode,
    startAtMillis,
    data,
    deleted,
    synced,
    purged,
    scoreCache,
    updatedAtMillis,
    localSeq,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'qsos';
  @override
  VerificationContext validateIntegrity(
    Insertable<QsoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('our_call')) {
      context.handle(
        _ourCallMeta,
        ourCall.isAcceptableOrUnknown(data['our_call']!, _ourCallMeta),
      );
    }
    if (data.containsKey('their_call')) {
      context.handle(
        _theirCallMeta,
        theirCall.isAcceptableOrUnknown(data['their_call']!, _theirCallMeta),
      );
    }
    if (data.containsKey('band')) {
      context.handle(
        _bandMeta,
        band.isAcceptableOrUnknown(data['band']!, _bandMeta),
      );
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    }
    if (data.containsKey('start_at_millis')) {
      context.handle(
        _startAtMillisMeta,
        startAtMillis.isAcceptableOrUnknown(
          data['start_at_millis']!,
          _startAtMillisMeta,
        ),
      );
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    if (data.containsKey('purged')) {
      context.handle(
        _purgedMeta,
        purged.isAcceptableOrUnknown(data['purged']!, _purgedMeta),
      );
    }
    if (data.containsKey('score_cache')) {
      context.handle(
        _scoreCacheMeta,
        scoreCache.isAcceptableOrUnknown(data['score_cache']!, _scoreCacheMeta),
      );
    }
    if (data.containsKey('updated_at_millis')) {
      context.handle(
        _updatedAtMillisMeta,
        updatedAtMillis.isAcceptableOrUnknown(
          data['updated_at_millis']!,
          _updatedAtMillisMeta,
        ),
      );
    }
    if (data.containsKey('local_seq')) {
      context.handle(
        _localSeqMeta,
        localSeq.isAcceptableOrUnknown(data['local_seq']!, _localSeqMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  QsoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QsoRow(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      ourCall: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}our_call'],
      ),
      theirCall: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}their_call'],
      ),
      band: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}band'],
      ),
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      ),
      startAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_at_millis'],
      ),
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
      purged: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}purged'],
      )!,
      scoreCache: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}score_cache'],
      ),
      updatedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_millis'],
      ),
      localSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}local_seq'],
      ),
    );
  }

  @override
  $QsosTable createAlias(String alias) {
    return $QsosTable(attachedDatabase, alias);
  }
}

class QsoRow extends DataClass implements Insertable<QsoRow> {
  final String uuid;
  final String operation;
  final String? ourCall;
  final String? theirCall;
  final String? band;
  final String? mode;
  final int? startAtMillis;
  final String data;
  final bool deleted;
  final bool synced;

  /// See `Operations.purged` — set on every QSO of a Test Operation when the
  /// operation is purged.
  final bool purged;

  /// Cached plugin scoring results so list rendering never waits on the
  /// plugin runtime (DESIGN.md §4). Unused until the scoring hooks land.
  final String? scoreCache;

  /// See `Operations.updatedAtMillis`.
  final int? updatedAtMillis;

  /// See `Operations.localSeq`.
  final int? localSeq;
  const QsoRow({
    required this.uuid,
    required this.operation,
    this.ourCall,
    this.theirCall,
    this.band,
    this.mode,
    this.startAtMillis,
    required this.data,
    required this.deleted,
    required this.synced,
    required this.purged,
    this.scoreCache,
    this.updatedAtMillis,
    this.localSeq,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['operation'] = Variable<String>(operation);
    if (!nullToAbsent || ourCall != null) {
      map['our_call'] = Variable<String>(ourCall);
    }
    if (!nullToAbsent || theirCall != null) {
      map['their_call'] = Variable<String>(theirCall);
    }
    if (!nullToAbsent || band != null) {
      map['band'] = Variable<String>(band);
    }
    if (!nullToAbsent || mode != null) {
      map['mode'] = Variable<String>(mode);
    }
    if (!nullToAbsent || startAtMillis != null) {
      map['start_at_millis'] = Variable<int>(startAtMillis);
    }
    map['data'] = Variable<String>(data);
    map['deleted'] = Variable<bool>(deleted);
    map['synced'] = Variable<bool>(synced);
    map['purged'] = Variable<bool>(purged);
    if (!nullToAbsent || scoreCache != null) {
      map['score_cache'] = Variable<String>(scoreCache);
    }
    if (!nullToAbsent || updatedAtMillis != null) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis);
    }
    if (!nullToAbsent || localSeq != null) {
      map['local_seq'] = Variable<int>(localSeq);
    }
    return map;
  }

  QsosCompanion toCompanion(bool nullToAbsent) {
    return QsosCompanion(
      uuid: Value(uuid),
      operation: Value(operation),
      ourCall: ourCall == null && nullToAbsent
          ? const Value.absent()
          : Value(ourCall),
      theirCall: theirCall == null && nullToAbsent
          ? const Value.absent()
          : Value(theirCall),
      band: band == null && nullToAbsent ? const Value.absent() : Value(band),
      mode: mode == null && nullToAbsent ? const Value.absent() : Value(mode),
      startAtMillis: startAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(startAtMillis),
      data: Value(data),
      deleted: Value(deleted),
      synced: Value(synced),
      purged: Value(purged),
      scoreCache: scoreCache == null && nullToAbsent
          ? const Value.absent()
          : Value(scoreCache),
      updatedAtMillis: updatedAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAtMillis),
      localSeq: localSeq == null && nullToAbsent
          ? const Value.absent()
          : Value(localSeq),
    );
  }

  factory QsoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QsoRow(
      uuid: serializer.fromJson<String>(json['uuid']),
      operation: serializer.fromJson<String>(json['operation']),
      ourCall: serializer.fromJson<String?>(json['ourCall']),
      theirCall: serializer.fromJson<String?>(json['theirCall']),
      band: serializer.fromJson<String?>(json['band']),
      mode: serializer.fromJson<String?>(json['mode']),
      startAtMillis: serializer.fromJson<int?>(json['startAtMillis']),
      data: serializer.fromJson<String>(json['data']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      synced: serializer.fromJson<bool>(json['synced']),
      purged: serializer.fromJson<bool>(json['purged']),
      scoreCache: serializer.fromJson<String?>(json['scoreCache']),
      updatedAtMillis: serializer.fromJson<int?>(json['updatedAtMillis']),
      localSeq: serializer.fromJson<int?>(json['localSeq']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'operation': serializer.toJson<String>(operation),
      'ourCall': serializer.toJson<String?>(ourCall),
      'theirCall': serializer.toJson<String?>(theirCall),
      'band': serializer.toJson<String?>(band),
      'mode': serializer.toJson<String?>(mode),
      'startAtMillis': serializer.toJson<int?>(startAtMillis),
      'data': serializer.toJson<String>(data),
      'deleted': serializer.toJson<bool>(deleted),
      'synced': serializer.toJson<bool>(synced),
      'purged': serializer.toJson<bool>(purged),
      'scoreCache': serializer.toJson<String?>(scoreCache),
      'updatedAtMillis': serializer.toJson<int?>(updatedAtMillis),
      'localSeq': serializer.toJson<int?>(localSeq),
    };
  }

  QsoRow copyWith({
    String? uuid,
    String? operation,
    Value<String?> ourCall = const Value.absent(),
    Value<String?> theirCall = const Value.absent(),
    Value<String?> band = const Value.absent(),
    Value<String?> mode = const Value.absent(),
    Value<int?> startAtMillis = const Value.absent(),
    String? data,
    bool? deleted,
    bool? synced,
    bool? purged,
    Value<String?> scoreCache = const Value.absent(),
    Value<int?> updatedAtMillis = const Value.absent(),
    Value<int?> localSeq = const Value.absent(),
  }) => QsoRow(
    uuid: uuid ?? this.uuid,
    operation: operation ?? this.operation,
    ourCall: ourCall.present ? ourCall.value : this.ourCall,
    theirCall: theirCall.present ? theirCall.value : this.theirCall,
    band: band.present ? band.value : this.band,
    mode: mode.present ? mode.value : this.mode,
    startAtMillis: startAtMillis.present
        ? startAtMillis.value
        : this.startAtMillis,
    data: data ?? this.data,
    deleted: deleted ?? this.deleted,
    synced: synced ?? this.synced,
    purged: purged ?? this.purged,
    scoreCache: scoreCache.present ? scoreCache.value : this.scoreCache,
    updatedAtMillis: updatedAtMillis.present
        ? updatedAtMillis.value
        : this.updatedAtMillis,
    localSeq: localSeq.present ? localSeq.value : this.localSeq,
  );
  QsoRow copyWithCompanion(QsosCompanion data) {
    return QsoRow(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      operation: data.operation.present ? data.operation.value : this.operation,
      ourCall: data.ourCall.present ? data.ourCall.value : this.ourCall,
      theirCall: data.theirCall.present ? data.theirCall.value : this.theirCall,
      band: data.band.present ? data.band.value : this.band,
      mode: data.mode.present ? data.mode.value : this.mode,
      startAtMillis: data.startAtMillis.present
          ? data.startAtMillis.value
          : this.startAtMillis,
      data: data.data.present ? data.data.value : this.data,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      synced: data.synced.present ? data.synced.value : this.synced,
      purged: data.purged.present ? data.purged.value : this.purged,
      scoreCache: data.scoreCache.present
          ? data.scoreCache.value
          : this.scoreCache,
      updatedAtMillis: data.updatedAtMillis.present
          ? data.updatedAtMillis.value
          : this.updatedAtMillis,
      localSeq: data.localSeq.present ? data.localSeq.value : this.localSeq,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QsoRow(')
          ..write('uuid: $uuid, ')
          ..write('operation: $operation, ')
          ..write('ourCall: $ourCall, ')
          ..write('theirCall: $theirCall, ')
          ..write('band: $band, ')
          ..write('mode: $mode, ')
          ..write('startAtMillis: $startAtMillis, ')
          ..write('data: $data, ')
          ..write('deleted: $deleted, ')
          ..write('synced: $synced, ')
          ..write('purged: $purged, ')
          ..write('scoreCache: $scoreCache, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('localSeq: $localSeq')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uuid,
    operation,
    ourCall,
    theirCall,
    band,
    mode,
    startAtMillis,
    data,
    deleted,
    synced,
    purged,
    scoreCache,
    updatedAtMillis,
    localSeq,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QsoRow &&
          other.uuid == this.uuid &&
          other.operation == this.operation &&
          other.ourCall == this.ourCall &&
          other.theirCall == this.theirCall &&
          other.band == this.band &&
          other.mode == this.mode &&
          other.startAtMillis == this.startAtMillis &&
          other.data == this.data &&
          other.deleted == this.deleted &&
          other.synced == this.synced &&
          other.purged == this.purged &&
          other.scoreCache == this.scoreCache &&
          other.updatedAtMillis == this.updatedAtMillis &&
          other.localSeq == this.localSeq);
}

class QsosCompanion extends UpdateCompanion<QsoRow> {
  final Value<String> uuid;
  final Value<String> operation;
  final Value<String?> ourCall;
  final Value<String?> theirCall;
  final Value<String?> band;
  final Value<String?> mode;
  final Value<int?> startAtMillis;
  final Value<String> data;
  final Value<bool> deleted;
  final Value<bool> synced;
  final Value<bool> purged;
  final Value<String?> scoreCache;
  final Value<int?> updatedAtMillis;
  final Value<int?> localSeq;
  final Value<int> rowid;
  const QsosCompanion({
    this.uuid = const Value.absent(),
    this.operation = const Value.absent(),
    this.ourCall = const Value.absent(),
    this.theirCall = const Value.absent(),
    this.band = const Value.absent(),
    this.mode = const Value.absent(),
    this.startAtMillis = const Value.absent(),
    this.data = const Value.absent(),
    this.deleted = const Value.absent(),
    this.synced = const Value.absent(),
    this.purged = const Value.absent(),
    this.scoreCache = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.localSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  QsosCompanion.insert({
    required String uuid,
    required String operation,
    this.ourCall = const Value.absent(),
    this.theirCall = const Value.absent(),
    this.band = const Value.absent(),
    this.mode = const Value.absent(),
    this.startAtMillis = const Value.absent(),
    this.data = const Value.absent(),
    this.deleted = const Value.absent(),
    this.synced = const Value.absent(),
    this.purged = const Value.absent(),
    this.scoreCache = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.localSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       operation = Value(operation);
  static Insertable<QsoRow> custom({
    Expression<String>? uuid,
    Expression<String>? operation,
    Expression<String>? ourCall,
    Expression<String>? theirCall,
    Expression<String>? band,
    Expression<String>? mode,
    Expression<int>? startAtMillis,
    Expression<String>? data,
    Expression<bool>? deleted,
    Expression<bool>? synced,
    Expression<bool>? purged,
    Expression<String>? scoreCache,
    Expression<int>? updatedAtMillis,
    Expression<int>? localSeq,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (operation != null) 'operation': operation,
      if (ourCall != null) 'our_call': ourCall,
      if (theirCall != null) 'their_call': theirCall,
      if (band != null) 'band': band,
      if (mode != null) 'mode': mode,
      if (startAtMillis != null) 'start_at_millis': startAtMillis,
      if (data != null) 'data': data,
      if (deleted != null) 'deleted': deleted,
      if (synced != null) 'synced': synced,
      if (purged != null) 'purged': purged,
      if (scoreCache != null) 'score_cache': scoreCache,
      if (updatedAtMillis != null) 'updated_at_millis': updatedAtMillis,
      if (localSeq != null) 'local_seq': localSeq,
      if (rowid != null) 'rowid': rowid,
    });
  }

  QsosCompanion copyWith({
    Value<String>? uuid,
    Value<String>? operation,
    Value<String?>? ourCall,
    Value<String?>? theirCall,
    Value<String?>? band,
    Value<String?>? mode,
    Value<int?>? startAtMillis,
    Value<String>? data,
    Value<bool>? deleted,
    Value<bool>? synced,
    Value<bool>? purged,
    Value<String?>? scoreCache,
    Value<int?>? updatedAtMillis,
    Value<int?>? localSeq,
    Value<int>? rowid,
  }) {
    return QsosCompanion(
      uuid: uuid ?? this.uuid,
      operation: operation ?? this.operation,
      ourCall: ourCall ?? this.ourCall,
      theirCall: theirCall ?? this.theirCall,
      band: band ?? this.band,
      mode: mode ?? this.mode,
      startAtMillis: startAtMillis ?? this.startAtMillis,
      data: data ?? this.data,
      deleted: deleted ?? this.deleted,
      synced: synced ?? this.synced,
      purged: purged ?? this.purged,
      scoreCache: scoreCache ?? this.scoreCache,
      updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
      localSeq: localSeq ?? this.localSeq,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (ourCall.present) {
      map['our_call'] = Variable<String>(ourCall.value);
    }
    if (theirCall.present) {
      map['their_call'] = Variable<String>(theirCall.value);
    }
    if (band.present) {
      map['band'] = Variable<String>(band.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (startAtMillis.present) {
      map['start_at_millis'] = Variable<int>(startAtMillis.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    if (purged.present) {
      map['purged'] = Variable<bool>(purged.value);
    }
    if (scoreCache.present) {
      map['score_cache'] = Variable<String>(scoreCache.value);
    }
    if (updatedAtMillis.present) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis.value);
    }
    if (localSeq.present) {
      map['local_seq'] = Variable<int>(localSeq.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QsosCompanion(')
          ..write('uuid: $uuid, ')
          ..write('operation: $operation, ')
          ..write('ourCall: $ourCall, ')
          ..write('theirCall: $theirCall, ')
          ..write('band: $band, ')
          ..write('mode: $mode, ')
          ..write('startAtMillis: $startAtMillis, ')
          ..write('data: $data, ')
          ..write('deleted: $deleted, ')
          ..write('synced: $synced, ')
          ..write('purged: $purged, ')
          ..write('scoreCache: $scoreCache, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('localSeq: $localSeq, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OperationsBackupTable extends OperationsBackup
    with TableInfo<$OperationsBackupTable, OperationBackupRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OperationsBackupTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _backupIdMeta = const VerificationMeta(
    'backupId',
  );
  @override
  late final GeneratedColumn<String> backupId = GeneratedColumn<String>(
    'backup_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _backupAtMillisMeta = const VerificationMeta(
    'backupAtMillis',
  );
  @override
  late final GeneratedColumn<int> backupAtMillis = GeneratedColumn<int>(
    'backup_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startAtMillisMinMeta = const VerificationMeta(
    'startAtMillisMin',
  );
  @override
  late final GeneratedColumn<int> startAtMillisMin = GeneratedColumn<int>(
    'start_at_millis_min',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startAtMillisMaxMeta = const VerificationMeta(
    'startAtMillisMax',
  );
  @override
  late final GeneratedColumn<int> startAtMillisMax = GeneratedColumn<int>(
    'start_at_millis_max',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _qsoCountMeta = const VerificationMeta(
    'qsoCount',
  );
  @override
  late final GeneratedColumn<int> qsoCount = GeneratedColumn<int>(
    'qso_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    backupId,
    backupAtMillis,
    uuid,
    data,
    startAtMillisMin,
    startAtMillisMax,
    qsoCount,
    deleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'operations_backup';
  @override
  VerificationContext validateIntegrity(
    Insertable<OperationBackupRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('backup_id')) {
      context.handle(
        _backupIdMeta,
        backupId.isAcceptableOrUnknown(data['backup_id']!, _backupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_backupIdMeta);
    }
    if (data.containsKey('backup_at_millis')) {
      context.handle(
        _backupAtMillisMeta,
        backupAtMillis.isAcceptableOrUnknown(
          data['backup_at_millis']!,
          _backupAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_backupAtMillisMeta);
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    } else if (isInserting) {
      context.missing(_dataMeta);
    }
    if (data.containsKey('start_at_millis_min')) {
      context.handle(
        _startAtMillisMinMeta,
        startAtMillisMin.isAcceptableOrUnknown(
          data['start_at_millis_min']!,
          _startAtMillisMinMeta,
        ),
      );
    }
    if (data.containsKey('start_at_millis_max')) {
      context.handle(
        _startAtMillisMaxMeta,
        startAtMillisMax.isAcceptableOrUnknown(
          data['start_at_millis_max']!,
          _startAtMillisMaxMeta,
        ),
      );
    }
    if (data.containsKey('qso_count')) {
      context.handle(
        _qsoCountMeta,
        qsoCount.isAcceptableOrUnknown(data['qso_count']!, _qsoCountMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OperationBackupRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OperationBackupRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      backupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backup_id'],
      )!,
      backupAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}backup_at_millis'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
      startAtMillisMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_at_millis_min'],
      ),
      startAtMillisMax: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_at_millis_max'],
      ),
      qsoCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qso_count'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
    );
  }

  @override
  $OperationsBackupTable createAlias(String alias) {
    return $OperationsBackupTable(attachedDatabase, alias);
  }
}

class OperationBackupRow extends DataClass
    implements Insertable<OperationBackupRow> {
  final int id;
  final String backupId;
  final int backupAtMillis;
  final String uuid;
  final String data;
  final int? startAtMillisMin;
  final int? startAtMillisMax;
  final int qsoCount;
  final bool deleted;
  const OperationBackupRow({
    required this.id,
    required this.backupId,
    required this.backupAtMillis,
    required this.uuid,
    required this.data,
    this.startAtMillisMin,
    this.startAtMillisMax,
    required this.qsoCount,
    required this.deleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['backup_id'] = Variable<String>(backupId);
    map['backup_at_millis'] = Variable<int>(backupAtMillis);
    map['uuid'] = Variable<String>(uuid);
    map['data'] = Variable<String>(data);
    if (!nullToAbsent || startAtMillisMin != null) {
      map['start_at_millis_min'] = Variable<int>(startAtMillisMin);
    }
    if (!nullToAbsent || startAtMillisMax != null) {
      map['start_at_millis_max'] = Variable<int>(startAtMillisMax);
    }
    map['qso_count'] = Variable<int>(qsoCount);
    map['deleted'] = Variable<bool>(deleted);
    return map;
  }

  OperationsBackupCompanion toCompanion(bool nullToAbsent) {
    return OperationsBackupCompanion(
      id: Value(id),
      backupId: Value(backupId),
      backupAtMillis: Value(backupAtMillis),
      uuid: Value(uuid),
      data: Value(data),
      startAtMillisMin: startAtMillisMin == null && nullToAbsent
          ? const Value.absent()
          : Value(startAtMillisMin),
      startAtMillisMax: startAtMillisMax == null && nullToAbsent
          ? const Value.absent()
          : Value(startAtMillisMax),
      qsoCount: Value(qsoCount),
      deleted: Value(deleted),
    );
  }

  factory OperationBackupRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OperationBackupRow(
      id: serializer.fromJson<int>(json['id']),
      backupId: serializer.fromJson<String>(json['backupId']),
      backupAtMillis: serializer.fromJson<int>(json['backupAtMillis']),
      uuid: serializer.fromJson<String>(json['uuid']),
      data: serializer.fromJson<String>(json['data']),
      startAtMillisMin: serializer.fromJson<int?>(json['startAtMillisMin']),
      startAtMillisMax: serializer.fromJson<int?>(json['startAtMillisMax']),
      qsoCount: serializer.fromJson<int>(json['qsoCount']),
      deleted: serializer.fromJson<bool>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'backupId': serializer.toJson<String>(backupId),
      'backupAtMillis': serializer.toJson<int>(backupAtMillis),
      'uuid': serializer.toJson<String>(uuid),
      'data': serializer.toJson<String>(data),
      'startAtMillisMin': serializer.toJson<int?>(startAtMillisMin),
      'startAtMillisMax': serializer.toJson<int?>(startAtMillisMax),
      'qsoCount': serializer.toJson<int>(qsoCount),
      'deleted': serializer.toJson<bool>(deleted),
    };
  }

  OperationBackupRow copyWith({
    int? id,
    String? backupId,
    int? backupAtMillis,
    String? uuid,
    String? data,
    Value<int?> startAtMillisMin = const Value.absent(),
    Value<int?> startAtMillisMax = const Value.absent(),
    int? qsoCount,
    bool? deleted,
  }) => OperationBackupRow(
    id: id ?? this.id,
    backupId: backupId ?? this.backupId,
    backupAtMillis: backupAtMillis ?? this.backupAtMillis,
    uuid: uuid ?? this.uuid,
    data: data ?? this.data,
    startAtMillisMin: startAtMillisMin.present
        ? startAtMillisMin.value
        : this.startAtMillisMin,
    startAtMillisMax: startAtMillisMax.present
        ? startAtMillisMax.value
        : this.startAtMillisMax,
    qsoCount: qsoCount ?? this.qsoCount,
    deleted: deleted ?? this.deleted,
  );
  OperationBackupRow copyWithCompanion(OperationsBackupCompanion data) {
    return OperationBackupRow(
      id: data.id.present ? data.id.value : this.id,
      backupId: data.backupId.present ? data.backupId.value : this.backupId,
      backupAtMillis: data.backupAtMillis.present
          ? data.backupAtMillis.value
          : this.backupAtMillis,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      data: data.data.present ? data.data.value : this.data,
      startAtMillisMin: data.startAtMillisMin.present
          ? data.startAtMillisMin.value
          : this.startAtMillisMin,
      startAtMillisMax: data.startAtMillisMax.present
          ? data.startAtMillisMax.value
          : this.startAtMillisMax,
      qsoCount: data.qsoCount.present ? data.qsoCount.value : this.qsoCount,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OperationBackupRow(')
          ..write('id: $id, ')
          ..write('backupId: $backupId, ')
          ..write('backupAtMillis: $backupAtMillis, ')
          ..write('uuid: $uuid, ')
          ..write('data: $data, ')
          ..write('startAtMillisMin: $startAtMillisMin, ')
          ..write('startAtMillisMax: $startAtMillisMax, ')
          ..write('qsoCount: $qsoCount, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    backupId,
    backupAtMillis,
    uuid,
    data,
    startAtMillisMin,
    startAtMillisMax,
    qsoCount,
    deleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OperationBackupRow &&
          other.id == this.id &&
          other.backupId == this.backupId &&
          other.backupAtMillis == this.backupAtMillis &&
          other.uuid == this.uuid &&
          other.data == this.data &&
          other.startAtMillisMin == this.startAtMillisMin &&
          other.startAtMillisMax == this.startAtMillisMax &&
          other.qsoCount == this.qsoCount &&
          other.deleted == this.deleted);
}

class OperationsBackupCompanion extends UpdateCompanion<OperationBackupRow> {
  final Value<int> id;
  final Value<String> backupId;
  final Value<int> backupAtMillis;
  final Value<String> uuid;
  final Value<String> data;
  final Value<int?> startAtMillisMin;
  final Value<int?> startAtMillisMax;
  final Value<int> qsoCount;
  final Value<bool> deleted;
  const OperationsBackupCompanion({
    this.id = const Value.absent(),
    this.backupId = const Value.absent(),
    this.backupAtMillis = const Value.absent(),
    this.uuid = const Value.absent(),
    this.data = const Value.absent(),
    this.startAtMillisMin = const Value.absent(),
    this.startAtMillisMax = const Value.absent(),
    this.qsoCount = const Value.absent(),
    this.deleted = const Value.absent(),
  });
  OperationsBackupCompanion.insert({
    this.id = const Value.absent(),
    required String backupId,
    required int backupAtMillis,
    required String uuid,
    required String data,
    this.startAtMillisMin = const Value.absent(),
    this.startAtMillisMax = const Value.absent(),
    this.qsoCount = const Value.absent(),
    this.deleted = const Value.absent(),
  }) : backupId = Value(backupId),
       backupAtMillis = Value(backupAtMillis),
       uuid = Value(uuid),
       data = Value(data);
  static Insertable<OperationBackupRow> custom({
    Expression<int>? id,
    Expression<String>? backupId,
    Expression<int>? backupAtMillis,
    Expression<String>? uuid,
    Expression<String>? data,
    Expression<int>? startAtMillisMin,
    Expression<int>? startAtMillisMax,
    Expression<int>? qsoCount,
    Expression<bool>? deleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (backupId != null) 'backup_id': backupId,
      if (backupAtMillis != null) 'backup_at_millis': backupAtMillis,
      if (uuid != null) 'uuid': uuid,
      if (data != null) 'data': data,
      if (startAtMillisMin != null) 'start_at_millis_min': startAtMillisMin,
      if (startAtMillisMax != null) 'start_at_millis_max': startAtMillisMax,
      if (qsoCount != null) 'qso_count': qsoCount,
      if (deleted != null) 'deleted': deleted,
    });
  }

  OperationsBackupCompanion copyWith({
    Value<int>? id,
    Value<String>? backupId,
    Value<int>? backupAtMillis,
    Value<String>? uuid,
    Value<String>? data,
    Value<int?>? startAtMillisMin,
    Value<int?>? startAtMillisMax,
    Value<int>? qsoCount,
    Value<bool>? deleted,
  }) {
    return OperationsBackupCompanion(
      id: id ?? this.id,
      backupId: backupId ?? this.backupId,
      backupAtMillis: backupAtMillis ?? this.backupAtMillis,
      uuid: uuid ?? this.uuid,
      data: data ?? this.data,
      startAtMillisMin: startAtMillisMin ?? this.startAtMillisMin,
      startAtMillisMax: startAtMillisMax ?? this.startAtMillisMax,
      qsoCount: qsoCount ?? this.qsoCount,
      deleted: deleted ?? this.deleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (backupId.present) {
      map['backup_id'] = Variable<String>(backupId.value);
    }
    if (backupAtMillis.present) {
      map['backup_at_millis'] = Variable<int>(backupAtMillis.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (startAtMillisMin.present) {
      map['start_at_millis_min'] = Variable<int>(startAtMillisMin.value);
    }
    if (startAtMillisMax.present) {
      map['start_at_millis_max'] = Variable<int>(startAtMillisMax.value);
    }
    if (qsoCount.present) {
      map['qso_count'] = Variable<int>(qsoCount.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OperationsBackupCompanion(')
          ..write('id: $id, ')
          ..write('backupId: $backupId, ')
          ..write('backupAtMillis: $backupAtMillis, ')
          ..write('uuid: $uuid, ')
          ..write('data: $data, ')
          ..write('startAtMillisMin: $startAtMillisMin, ')
          ..write('startAtMillisMax: $startAtMillisMax, ')
          ..write('qsoCount: $qsoCount, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }
}

class $QsosBackupTable extends QsosBackup
    with TableInfo<$QsosBackupTable, QsoBackupRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QsosBackupTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _backupIdMeta = const VerificationMeta(
    'backupId',
  );
  @override
  late final GeneratedColumn<String> backupId = GeneratedColumn<String>(
    'backup_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _backupAtMillisMeta = const VerificationMeta(
    'backupAtMillis',
  );
  @override
  late final GeneratedColumn<int> backupAtMillis = GeneratedColumn<int>(
    'backup_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    backupId,
    backupAtMillis,
    uuid,
    operation,
    data,
    deleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'qsos_backup';
  @override
  VerificationContext validateIntegrity(
    Insertable<QsoBackupRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('backup_id')) {
      context.handle(
        _backupIdMeta,
        backupId.isAcceptableOrUnknown(data['backup_id']!, _backupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_backupIdMeta);
    }
    if (data.containsKey('backup_at_millis')) {
      context.handle(
        _backupAtMillisMeta,
        backupAtMillis.isAcceptableOrUnknown(
          data['backup_at_millis']!,
          _backupAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_backupAtMillisMeta);
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    } else if (isInserting) {
      context.missing(_dataMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QsoBackupRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QsoBackupRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      backupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}backup_id'],
      )!,
      backupAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}backup_at_millis'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
    );
  }

  @override
  $QsosBackupTable createAlias(String alias) {
    return $QsosBackupTable(attachedDatabase, alias);
  }
}

class QsoBackupRow extends DataClass implements Insertable<QsoBackupRow> {
  final int id;
  final String backupId;
  final int backupAtMillis;
  final String uuid;
  final String operation;
  final String data;
  final bool deleted;
  const QsoBackupRow({
    required this.id,
    required this.backupId,
    required this.backupAtMillis,
    required this.uuid,
    required this.operation,
    required this.data,
    required this.deleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['backup_id'] = Variable<String>(backupId);
    map['backup_at_millis'] = Variable<int>(backupAtMillis);
    map['uuid'] = Variable<String>(uuid);
    map['operation'] = Variable<String>(operation);
    map['data'] = Variable<String>(data);
    map['deleted'] = Variable<bool>(deleted);
    return map;
  }

  QsosBackupCompanion toCompanion(bool nullToAbsent) {
    return QsosBackupCompanion(
      id: Value(id),
      backupId: Value(backupId),
      backupAtMillis: Value(backupAtMillis),
      uuid: Value(uuid),
      operation: Value(operation),
      data: Value(data),
      deleted: Value(deleted),
    );
  }

  factory QsoBackupRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QsoBackupRow(
      id: serializer.fromJson<int>(json['id']),
      backupId: serializer.fromJson<String>(json['backupId']),
      backupAtMillis: serializer.fromJson<int>(json['backupAtMillis']),
      uuid: serializer.fromJson<String>(json['uuid']),
      operation: serializer.fromJson<String>(json['operation']),
      data: serializer.fromJson<String>(json['data']),
      deleted: serializer.fromJson<bool>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'backupId': serializer.toJson<String>(backupId),
      'backupAtMillis': serializer.toJson<int>(backupAtMillis),
      'uuid': serializer.toJson<String>(uuid),
      'operation': serializer.toJson<String>(operation),
      'data': serializer.toJson<String>(data),
      'deleted': serializer.toJson<bool>(deleted),
    };
  }

  QsoBackupRow copyWith({
    int? id,
    String? backupId,
    int? backupAtMillis,
    String? uuid,
    String? operation,
    String? data,
    bool? deleted,
  }) => QsoBackupRow(
    id: id ?? this.id,
    backupId: backupId ?? this.backupId,
    backupAtMillis: backupAtMillis ?? this.backupAtMillis,
    uuid: uuid ?? this.uuid,
    operation: operation ?? this.operation,
    data: data ?? this.data,
    deleted: deleted ?? this.deleted,
  );
  QsoBackupRow copyWithCompanion(QsosBackupCompanion data) {
    return QsoBackupRow(
      id: data.id.present ? data.id.value : this.id,
      backupId: data.backupId.present ? data.backupId.value : this.backupId,
      backupAtMillis: data.backupAtMillis.present
          ? data.backupAtMillis.value
          : this.backupAtMillis,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      operation: data.operation.present ? data.operation.value : this.operation,
      data: data.data.present ? data.data.value : this.data,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QsoBackupRow(')
          ..write('id: $id, ')
          ..write('backupId: $backupId, ')
          ..write('backupAtMillis: $backupAtMillis, ')
          ..write('uuid: $uuid, ')
          ..write('operation: $operation, ')
          ..write('data: $data, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, backupId, backupAtMillis, uuid, operation, data, deleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QsoBackupRow &&
          other.id == this.id &&
          other.backupId == this.backupId &&
          other.backupAtMillis == this.backupAtMillis &&
          other.uuid == this.uuid &&
          other.operation == this.operation &&
          other.data == this.data &&
          other.deleted == this.deleted);
}

class QsosBackupCompanion extends UpdateCompanion<QsoBackupRow> {
  final Value<int> id;
  final Value<String> backupId;
  final Value<int> backupAtMillis;
  final Value<String> uuid;
  final Value<String> operation;
  final Value<String> data;
  final Value<bool> deleted;
  const QsosBackupCompanion({
    this.id = const Value.absent(),
    this.backupId = const Value.absent(),
    this.backupAtMillis = const Value.absent(),
    this.uuid = const Value.absent(),
    this.operation = const Value.absent(),
    this.data = const Value.absent(),
    this.deleted = const Value.absent(),
  });
  QsosBackupCompanion.insert({
    this.id = const Value.absent(),
    required String backupId,
    required int backupAtMillis,
    required String uuid,
    required String operation,
    required String data,
    this.deleted = const Value.absent(),
  }) : backupId = Value(backupId),
       backupAtMillis = Value(backupAtMillis),
       uuid = Value(uuid),
       operation = Value(operation),
       data = Value(data);
  static Insertable<QsoBackupRow> custom({
    Expression<int>? id,
    Expression<String>? backupId,
    Expression<int>? backupAtMillis,
    Expression<String>? uuid,
    Expression<String>? operation,
    Expression<String>? data,
    Expression<bool>? deleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (backupId != null) 'backup_id': backupId,
      if (backupAtMillis != null) 'backup_at_millis': backupAtMillis,
      if (uuid != null) 'uuid': uuid,
      if (operation != null) 'operation': operation,
      if (data != null) 'data': data,
      if (deleted != null) 'deleted': deleted,
    });
  }

  QsosBackupCompanion copyWith({
    Value<int>? id,
    Value<String>? backupId,
    Value<int>? backupAtMillis,
    Value<String>? uuid,
    Value<String>? operation,
    Value<String>? data,
    Value<bool>? deleted,
  }) {
    return QsosBackupCompanion(
      id: id ?? this.id,
      backupId: backupId ?? this.backupId,
      backupAtMillis: backupAtMillis ?? this.backupAtMillis,
      uuid: uuid ?? this.uuid,
      operation: operation ?? this.operation,
      data: data ?? this.data,
      deleted: deleted ?? this.deleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (backupId.present) {
      map['backup_id'] = Variable<String>(backupId.value);
    }
    if (backupAtMillis.present) {
      map['backup_at_millis'] = Variable<int>(backupAtMillis.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QsosBackupCompanion(')
          ..write('id: $id, ')
          ..write('backupId: $backupId, ')
          ..write('backupAtMillis: $backupAtMillis, ')
          ..write('uuid: $uuid, ')
          ..write('operation: $operation, ')
          ..write('data: $data, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }
}

class $LookupsTable extends Lookups with TableInfo<$LookupsTable, LookupRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LookupsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subCategoryMeta = const VerificationMeta(
    'subCategory',
  );
  @override
  late final GeneratedColumn<String> subCategory = GeneratedColumn<String>(
    'sub_category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
    'lat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lonMeta = const VerificationMeta('lon');
  @override
  late final GeneratedColumn<double> lon = GeneratedColumn<double>(
    'lon',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _flagsMeta = const VerificationMeta('flags');
  @override
  late final GeneratedColumn<int> flags = GeneratedColumn<int>(
    'flags',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedMeta = const VerificationMeta(
    'updated',
  );
  @override
  late final GeneratedColumn<int> updated = GeneratedColumn<int>(
    'updated',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    category,
    subCategory,
    key,
    name,
    data,
    lat,
    lon,
    flags,
    updated,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lookups';
  @override
  VerificationContext validateIntegrity(
    Insertable<LookupRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('sub_category')) {
      context.handle(
        _subCategoryMeta,
        subCategory.isAcceptableOrUnknown(
          data['sub_category']!,
          _subCategoryMeta,
        ),
      );
    }
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    }
    if (data.containsKey('lat')) {
      context.handle(
        _latMeta,
        lat.isAcceptableOrUnknown(data['lat']!, _latMeta),
      );
    }
    if (data.containsKey('lon')) {
      context.handle(
        _lonMeta,
        lon.isAcceptableOrUnknown(data['lon']!, _lonMeta),
      );
    }
    if (data.containsKey('flags')) {
      context.handle(
        _flagsMeta,
        flags.isAcceptableOrUnknown(data['flags']!, _flagsMeta),
      );
    }
    if (data.containsKey('updated')) {
      context.handle(
        _updatedMeta,
        updated.isAcceptableOrUnknown(data['updated']!, _updatedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {category, key};
  @override
  LookupRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LookupRow(
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      subCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sub_category'],
      ),
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      ),
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      ),
      lon: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lon'],
      ),
      flags: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}flags'],
      ),
      updated: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated'],
      ),
    );
  }

  @override
  $LookupsTable createAlias(String alias) {
    return $LookupsTable(attachedDatabase, alias);
  }
}

class LookupRow extends DataClass implements Insertable<LookupRow> {
  final String category;
  final String? subCategory;
  final String key;
  final String? name;
  final String? data;
  final double? lat;
  final double? lon;
  final int? flags;
  final int? updated;
  const LookupRow({
    required this.category,
    this.subCategory,
    required this.key,
    this.name,
    this.data,
    this.lat,
    this.lon,
    this.flags,
    this.updated,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || subCategory != null) {
      map['sub_category'] = Variable<String>(subCategory);
    }
    map['key'] = Variable<String>(key);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || data != null) {
      map['data'] = Variable<String>(data);
    }
    if (!nullToAbsent || lat != null) {
      map['lat'] = Variable<double>(lat);
    }
    if (!nullToAbsent || lon != null) {
      map['lon'] = Variable<double>(lon);
    }
    if (!nullToAbsent || flags != null) {
      map['flags'] = Variable<int>(flags);
    }
    if (!nullToAbsent || updated != null) {
      map['updated'] = Variable<int>(updated);
    }
    return map;
  }

  LookupsCompanion toCompanion(bool nullToAbsent) {
    return LookupsCompanion(
      category: Value(category),
      subCategory: subCategory == null && nullToAbsent
          ? const Value.absent()
          : Value(subCategory),
      key: Value(key),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      data: data == null && nullToAbsent ? const Value.absent() : Value(data),
      lat: lat == null && nullToAbsent ? const Value.absent() : Value(lat),
      lon: lon == null && nullToAbsent ? const Value.absent() : Value(lon),
      flags: flags == null && nullToAbsent
          ? const Value.absent()
          : Value(flags),
      updated: updated == null && nullToAbsent
          ? const Value.absent()
          : Value(updated),
    );
  }

  factory LookupRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LookupRow(
      category: serializer.fromJson<String>(json['category']),
      subCategory: serializer.fromJson<String?>(json['subCategory']),
      key: serializer.fromJson<String>(json['key']),
      name: serializer.fromJson<String?>(json['name']),
      data: serializer.fromJson<String?>(json['data']),
      lat: serializer.fromJson<double?>(json['lat']),
      lon: serializer.fromJson<double?>(json['lon']),
      flags: serializer.fromJson<int?>(json['flags']),
      updated: serializer.fromJson<int?>(json['updated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'category': serializer.toJson<String>(category),
      'subCategory': serializer.toJson<String?>(subCategory),
      'key': serializer.toJson<String>(key),
      'name': serializer.toJson<String?>(name),
      'data': serializer.toJson<String?>(data),
      'lat': serializer.toJson<double?>(lat),
      'lon': serializer.toJson<double?>(lon),
      'flags': serializer.toJson<int?>(flags),
      'updated': serializer.toJson<int?>(updated),
    };
  }

  LookupRow copyWith({
    String? category,
    Value<String?> subCategory = const Value.absent(),
    String? key,
    Value<String?> name = const Value.absent(),
    Value<String?> data = const Value.absent(),
    Value<double?> lat = const Value.absent(),
    Value<double?> lon = const Value.absent(),
    Value<int?> flags = const Value.absent(),
    Value<int?> updated = const Value.absent(),
  }) => LookupRow(
    category: category ?? this.category,
    subCategory: subCategory.present ? subCategory.value : this.subCategory,
    key: key ?? this.key,
    name: name.present ? name.value : this.name,
    data: data.present ? data.value : this.data,
    lat: lat.present ? lat.value : this.lat,
    lon: lon.present ? lon.value : this.lon,
    flags: flags.present ? flags.value : this.flags,
    updated: updated.present ? updated.value : this.updated,
  );
  LookupRow copyWithCompanion(LookupsCompanion data) {
    return LookupRow(
      category: data.category.present ? data.category.value : this.category,
      subCategory: data.subCategory.present
          ? data.subCategory.value
          : this.subCategory,
      key: data.key.present ? data.key.value : this.key,
      name: data.name.present ? data.name.value : this.name,
      data: data.data.present ? data.data.value : this.data,
      lat: data.lat.present ? data.lat.value : this.lat,
      lon: data.lon.present ? data.lon.value : this.lon,
      flags: data.flags.present ? data.flags.value : this.flags,
      updated: data.updated.present ? data.updated.value : this.updated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LookupRow(')
          ..write('category: $category, ')
          ..write('subCategory: $subCategory, ')
          ..write('key: $key, ')
          ..write('name: $name, ')
          ..write('data: $data, ')
          ..write('lat: $lat, ')
          ..write('lon: $lon, ')
          ..write('flags: $flags, ')
          ..write('updated: $updated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    category,
    subCategory,
    key,
    name,
    data,
    lat,
    lon,
    flags,
    updated,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LookupRow &&
          other.category == this.category &&
          other.subCategory == this.subCategory &&
          other.key == this.key &&
          other.name == this.name &&
          other.data == this.data &&
          other.lat == this.lat &&
          other.lon == this.lon &&
          other.flags == this.flags &&
          other.updated == this.updated);
}

class LookupsCompanion extends UpdateCompanion<LookupRow> {
  final Value<String> category;
  final Value<String?> subCategory;
  final Value<String> key;
  final Value<String?> name;
  final Value<String?> data;
  final Value<double?> lat;
  final Value<double?> lon;
  final Value<int?> flags;
  final Value<int?> updated;
  final Value<int> rowid;
  const LookupsCompanion({
    this.category = const Value.absent(),
    this.subCategory = const Value.absent(),
    this.key = const Value.absent(),
    this.name = const Value.absent(),
    this.data = const Value.absent(),
    this.lat = const Value.absent(),
    this.lon = const Value.absent(),
    this.flags = const Value.absent(),
    this.updated = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LookupsCompanion.insert({
    required String category,
    this.subCategory = const Value.absent(),
    required String key,
    this.name = const Value.absent(),
    this.data = const Value.absent(),
    this.lat = const Value.absent(),
    this.lon = const Value.absent(),
    this.flags = const Value.absent(),
    this.updated = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : category = Value(category),
       key = Value(key);
  static Insertable<LookupRow> custom({
    Expression<String>? category,
    Expression<String>? subCategory,
    Expression<String>? key,
    Expression<String>? name,
    Expression<String>? data,
    Expression<double>? lat,
    Expression<double>? lon,
    Expression<int>? flags,
    Expression<int>? updated,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (category != null) 'category': category,
      if (subCategory != null) 'sub_category': subCategory,
      if (key != null) 'key': key,
      if (name != null) 'name': name,
      if (data != null) 'data': data,
      if (lat != null) 'lat': lat,
      if (lon != null) 'lon': lon,
      if (flags != null) 'flags': flags,
      if (updated != null) 'updated': updated,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LookupsCompanion copyWith({
    Value<String>? category,
    Value<String?>? subCategory,
    Value<String>? key,
    Value<String?>? name,
    Value<String?>? data,
    Value<double?>? lat,
    Value<double?>? lon,
    Value<int?>? flags,
    Value<int?>? updated,
    Value<int>? rowid,
  }) {
    return LookupsCompanion(
      category: category ?? this.category,
      subCategory: subCategory ?? this.subCategory,
      key: key ?? this.key,
      name: name ?? this.name,
      data: data ?? this.data,
      lat: lat ?? this.lat,
      lon: lon ?? this.lon,
      flags: flags ?? this.flags,
      updated: updated ?? this.updated,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (subCategory.present) {
      map['sub_category'] = Variable<String>(subCategory.value);
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lon.present) {
      map['lon'] = Variable<double>(lon.value);
    }
    if (flags.present) {
      map['flags'] = Variable<int>(flags.value);
    }
    if (updated.present) {
      map['updated'] = Variable<int>(updated.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LookupsCompanion(')
          ..write('category: $category, ')
          ..write('subCategory: $subCategory, ')
          ..write('key: $key, ')
          ..write('name: $name, ')
          ..write('data: $data, ')
          ..write('lat: $lat, ')
          ..write('lon: $lon, ')
          ..write('flags: $flags, ')
          ..write('updated: $updated, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SequencesTable extends Sequences
    with TableInfo<$SequencesTable, SequenceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SequencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextValueMeta = const VerificationMeta(
    'nextValue',
  );
  @override
  late final GeneratedColumn<int> nextValue = GeneratedColumn<int>(
    'next_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startValueMeta = const VerificationMeta(
    'startValue',
  );
  @override
  late final GeneratedColumn<int> startValue = GeneratedColumn<int>(
    'start_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _updatedAtMillisMeta = const VerificationMeta(
    'updatedAtMillis',
  );
  @override
  late final GeneratedColumn<int> updatedAtMillis = GeneratedColumn<int>(
    'updated_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    operation,
    label,
    nextValue,
    startValue,
    updatedAtMillis,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sequences';
  @override
  VerificationContext validateIntegrity(
    Insertable<SequenceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('next_value')) {
      context.handle(
        _nextValueMeta,
        nextValue.isAcceptableOrUnknown(data['next_value']!, _nextValueMeta),
      );
    } else if (isInserting) {
      context.missing(_nextValueMeta);
    }
    if (data.containsKey('start_value')) {
      context.handle(
        _startValueMeta,
        startValue.isAcceptableOrUnknown(data['start_value']!, _startValueMeta),
      );
    }
    if (data.containsKey('updated_at_millis')) {
      context.handle(
        _updatedAtMillisMeta,
        updatedAtMillis.isAcceptableOrUnknown(
          data['updated_at_millis']!,
          _updatedAtMillisMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {operation, label};
  @override
  SequenceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SequenceRow(
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      nextValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_value'],
      )!,
      startValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_value'],
      )!,
      updatedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_millis'],
      ),
    );
  }

  @override
  $SequencesTable createAlias(String alias) {
    return $SequencesTable(attachedDatabase, alias);
  }
}

class SequenceRow extends DataClass implements Insertable<SequenceRow> {
  final String operation;

  /// `<extensionKey>/<key>` plus any scope values, e.g. `cqwpx/serial` or
  /// `rsgb/serial/2m`. Computed by the core at allocation time from the
  /// committed QSO, never by the extension — only the core knows which band
  /// the QSO actually ended up on.
  final String label;

  /// The next number to issue.
  final int nextValue;

  /// First number this sequence issues; the operator can set it when they
  /// logged the first hour on paper.
  final int startValue;
  final int? updatedAtMillis;
  const SequenceRow({
    required this.operation,
    required this.label,
    required this.nextValue,
    required this.startValue,
    this.updatedAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['operation'] = Variable<String>(operation);
    map['label'] = Variable<String>(label);
    map['next_value'] = Variable<int>(nextValue);
    map['start_value'] = Variable<int>(startValue);
    if (!nullToAbsent || updatedAtMillis != null) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis);
    }
    return map;
  }

  SequencesCompanion toCompanion(bool nullToAbsent) {
    return SequencesCompanion(
      operation: Value(operation),
      label: Value(label),
      nextValue: Value(nextValue),
      startValue: Value(startValue),
      updatedAtMillis: updatedAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAtMillis),
    );
  }

  factory SequenceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SequenceRow(
      operation: serializer.fromJson<String>(json['operation']),
      label: serializer.fromJson<String>(json['label']),
      nextValue: serializer.fromJson<int>(json['nextValue']),
      startValue: serializer.fromJson<int>(json['startValue']),
      updatedAtMillis: serializer.fromJson<int?>(json['updatedAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'operation': serializer.toJson<String>(operation),
      'label': serializer.toJson<String>(label),
      'nextValue': serializer.toJson<int>(nextValue),
      'startValue': serializer.toJson<int>(startValue),
      'updatedAtMillis': serializer.toJson<int?>(updatedAtMillis),
    };
  }

  SequenceRow copyWith({
    String? operation,
    String? label,
    int? nextValue,
    int? startValue,
    Value<int?> updatedAtMillis = const Value.absent(),
  }) => SequenceRow(
    operation: operation ?? this.operation,
    label: label ?? this.label,
    nextValue: nextValue ?? this.nextValue,
    startValue: startValue ?? this.startValue,
    updatedAtMillis: updatedAtMillis.present
        ? updatedAtMillis.value
        : this.updatedAtMillis,
  );
  SequenceRow copyWithCompanion(SequencesCompanion data) {
    return SequenceRow(
      operation: data.operation.present ? data.operation.value : this.operation,
      label: data.label.present ? data.label.value : this.label,
      nextValue: data.nextValue.present ? data.nextValue.value : this.nextValue,
      startValue: data.startValue.present
          ? data.startValue.value
          : this.startValue,
      updatedAtMillis: data.updatedAtMillis.present
          ? data.updatedAtMillis.value
          : this.updatedAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SequenceRow(')
          ..write('operation: $operation, ')
          ..write('label: $label, ')
          ..write('nextValue: $nextValue, ')
          ..write('startValue: $startValue, ')
          ..write('updatedAtMillis: $updatedAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(operation, label, nextValue, startValue, updatedAtMillis);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SequenceRow &&
          other.operation == this.operation &&
          other.label == this.label &&
          other.nextValue == this.nextValue &&
          other.startValue == this.startValue &&
          other.updatedAtMillis == this.updatedAtMillis);
}

class SequencesCompanion extends UpdateCompanion<SequenceRow> {
  final Value<String> operation;
  final Value<String> label;
  final Value<int> nextValue;
  final Value<int> startValue;
  final Value<int?> updatedAtMillis;
  final Value<int> rowid;
  const SequencesCompanion({
    this.operation = const Value.absent(),
    this.label = const Value.absent(),
    this.nextValue = const Value.absent(),
    this.startValue = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SequencesCompanion.insert({
    required String operation,
    required String label,
    required int nextValue,
    this.startValue = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : operation = Value(operation),
       label = Value(label),
       nextValue = Value(nextValue);
  static Insertable<SequenceRow> custom({
    Expression<String>? operation,
    Expression<String>? label,
    Expression<int>? nextValue,
    Expression<int>? startValue,
    Expression<int>? updatedAtMillis,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (operation != null) 'operation': operation,
      if (label != null) 'label': label,
      if (nextValue != null) 'next_value': nextValue,
      if (startValue != null) 'start_value': startValue,
      if (updatedAtMillis != null) 'updated_at_millis': updatedAtMillis,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SequencesCompanion copyWith({
    Value<String>? operation,
    Value<String>? label,
    Value<int>? nextValue,
    Value<int>? startValue,
    Value<int?>? updatedAtMillis,
    Value<int>? rowid,
  }) {
    return SequencesCompanion(
      operation: operation ?? this.operation,
      label: label ?? this.label,
      nextValue: nextValue ?? this.nextValue,
      startValue: startValue ?? this.startValue,
      updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (nextValue.present) {
      map['next_value'] = Variable<int>(nextValue.value);
    }
    if (startValue.present) {
      map['start_value'] = Variable<int>(startValue.value);
    }
    if (updatedAtMillis.present) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SequencesCompanion(')
          ..write('operation: $operation, ')
          ..write('label: $label, ')
          ..write('nextValue: $nextValue, ')
          ..write('startValue: $startValue, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InboundCapturesTable extends InboundCaptures
    with TableInfo<$InboundCapturesTable, InboundCaptureRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InboundCapturesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dedupeKeyMeta = const VerificationMeta(
    'dedupeKey',
  );
  @override
  late final GeneratedColumn<String> dedupeKey = GeneratedColumn<String>(
    'dedupe_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _receivedAtMillisMeta = const VerificationMeta(
    'receivedAtMillis',
  );
  @override
  late final GeneratedColumn<int> receivedAtMillis = GeneratedColumn<int>(
    'received_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addedToOperationMeta = const VerificationMeta(
    'addedToOperation',
  );
  @override
  late final GeneratedColumn<String> addedToOperation = GeneratedColumn<String>(
    'added_to_operation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _senderMeta = const VerificationMeta('sender');
  @override
  late final GeneratedColumn<String> sender = GeneratedColumn<String>(
    'sender',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    source,
    dedupeKey,
    data,
    receivedAtMillis,
    addedToOperation,
    sender,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'inbound_captures';
  @override
  VerificationContext validateIntegrity(
    Insertable<InboundCaptureRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('dedupe_key')) {
      context.handle(
        _dedupeKeyMeta,
        dedupeKey.isAcceptableOrUnknown(data['dedupe_key']!, _dedupeKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_dedupeKeyMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    } else if (isInserting) {
      context.missing(_dataMeta);
    }
    if (data.containsKey('received_at_millis')) {
      context.handle(
        _receivedAtMillisMeta,
        receivedAtMillis.isAcceptableOrUnknown(
          data['received_at_millis']!,
          _receivedAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_receivedAtMillisMeta);
    }
    if (data.containsKey('added_to_operation')) {
      context.handle(
        _addedToOperationMeta,
        addedToOperation.isAcceptableOrUnknown(
          data['added_to_operation']!,
          _addedToOperationMeta,
        ),
      );
    }
    if (data.containsKey('sender')) {
      context.handle(
        _senderMeta,
        sender.isAcceptableOrUnknown(data['sender']!, _senderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  InboundCaptureRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InboundCaptureRow(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      dedupeKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dedupe_key'],
      )!,
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
      receivedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}received_at_millis'],
      )!,
      addedToOperation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}added_to_operation'],
      ),
      sender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sender'],
      ),
    );
  }

  @override
  $InboundCapturesTable createAlias(String alias) {
    return $InboundCapturesTable(attachedDatabase, alias);
  }
}

class InboundCaptureRow extends DataClass
    implements Insertable<InboundCaptureRow> {
  final String uuid;

  /// The program that sent it, e.g. `n1mm`. Only one exists today, but the
  /// buffer's shape shouldn't have to change to add a second.
  final String source;

  /// A dedup key derived from the capture's own fields (call/band/mode/time),
  /// so a program that broadcasts the same contact twice doesn't queue it
  /// twice. Not the primary key: [uuid] is what the UI and
  /// `addedToOperation` reference, and re-deriving the dedup key on every
  /// query would be wasted work a plain unique index avoids.
  final String dedupeKey;

  /// QSON, same shape `Qso.data` uses — built directly from the capture so
  /// accepting it is a plain `qsos.add`, not a second translation.
  final String data;
  final int receivedAtMillis;

  /// Null while pending. Set to the operation's uuid once the operator adds
  /// it to a log — kept (not deleted) so a re-arriving duplicate broadcast is
  /// still recognized by [dedupeKey] as already handled. Empty for one the
  /// program deleted while it was still pending (`InboundCaptureRepository.dropped`),
  /// kept for the same reason.
  final String? addedToOperation;

  /// The address the program sent it from, as the network said: this device
  /// or another on its network. Null for a capture recorded before senders
  /// were, or by a caller with no network in between.
  final String? sender;
  const InboundCaptureRow({
    required this.uuid,
    required this.source,
    required this.dedupeKey,
    required this.data,
    required this.receivedAtMillis,
    this.addedToOperation,
    this.sender,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['source'] = Variable<String>(source);
    map['dedupe_key'] = Variable<String>(dedupeKey);
    map['data'] = Variable<String>(data);
    map['received_at_millis'] = Variable<int>(receivedAtMillis);
    if (!nullToAbsent || addedToOperation != null) {
      map['added_to_operation'] = Variable<String>(addedToOperation);
    }
    if (!nullToAbsent || sender != null) {
      map['sender'] = Variable<String>(sender);
    }
    return map;
  }

  InboundCapturesCompanion toCompanion(bool nullToAbsent) {
    return InboundCapturesCompanion(
      uuid: Value(uuid),
      source: Value(source),
      dedupeKey: Value(dedupeKey),
      data: Value(data),
      receivedAtMillis: Value(receivedAtMillis),
      addedToOperation: addedToOperation == null && nullToAbsent
          ? const Value.absent()
          : Value(addedToOperation),
      sender: sender == null && nullToAbsent
          ? const Value.absent()
          : Value(sender),
    );
  }

  factory InboundCaptureRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InboundCaptureRow(
      uuid: serializer.fromJson<String>(json['uuid']),
      source: serializer.fromJson<String>(json['source']),
      dedupeKey: serializer.fromJson<String>(json['dedupeKey']),
      data: serializer.fromJson<String>(json['data']),
      receivedAtMillis: serializer.fromJson<int>(json['receivedAtMillis']),
      addedToOperation: serializer.fromJson<String?>(json['addedToOperation']),
      sender: serializer.fromJson<String?>(json['sender']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'source': serializer.toJson<String>(source),
      'dedupeKey': serializer.toJson<String>(dedupeKey),
      'data': serializer.toJson<String>(data),
      'receivedAtMillis': serializer.toJson<int>(receivedAtMillis),
      'addedToOperation': serializer.toJson<String?>(addedToOperation),
      'sender': serializer.toJson<String?>(sender),
    };
  }

  InboundCaptureRow copyWith({
    String? uuid,
    String? source,
    String? dedupeKey,
    String? data,
    int? receivedAtMillis,
    Value<String?> addedToOperation = const Value.absent(),
    Value<String?> sender = const Value.absent(),
  }) => InboundCaptureRow(
    uuid: uuid ?? this.uuid,
    source: source ?? this.source,
    dedupeKey: dedupeKey ?? this.dedupeKey,
    data: data ?? this.data,
    receivedAtMillis: receivedAtMillis ?? this.receivedAtMillis,
    addedToOperation: addedToOperation.present
        ? addedToOperation.value
        : this.addedToOperation,
    sender: sender.present ? sender.value : this.sender,
  );
  InboundCaptureRow copyWithCompanion(InboundCapturesCompanion data) {
    return InboundCaptureRow(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      source: data.source.present ? data.source.value : this.source,
      dedupeKey: data.dedupeKey.present ? data.dedupeKey.value : this.dedupeKey,
      data: data.data.present ? data.data.value : this.data,
      receivedAtMillis: data.receivedAtMillis.present
          ? data.receivedAtMillis.value
          : this.receivedAtMillis,
      addedToOperation: data.addedToOperation.present
          ? data.addedToOperation.value
          : this.addedToOperation,
      sender: data.sender.present ? data.sender.value : this.sender,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InboundCaptureRow(')
          ..write('uuid: $uuid, ')
          ..write('source: $source, ')
          ..write('dedupeKey: $dedupeKey, ')
          ..write('data: $data, ')
          ..write('receivedAtMillis: $receivedAtMillis, ')
          ..write('addedToOperation: $addedToOperation, ')
          ..write('sender: $sender')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uuid,
    source,
    dedupeKey,
    data,
    receivedAtMillis,
    addedToOperation,
    sender,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InboundCaptureRow &&
          other.uuid == this.uuid &&
          other.source == this.source &&
          other.dedupeKey == this.dedupeKey &&
          other.data == this.data &&
          other.receivedAtMillis == this.receivedAtMillis &&
          other.addedToOperation == this.addedToOperation &&
          other.sender == this.sender);
}

class InboundCapturesCompanion extends UpdateCompanion<InboundCaptureRow> {
  final Value<String> uuid;
  final Value<String> source;
  final Value<String> dedupeKey;
  final Value<String> data;
  final Value<int> receivedAtMillis;
  final Value<String?> addedToOperation;
  final Value<String?> sender;
  final Value<int> rowid;
  const InboundCapturesCompanion({
    this.uuid = const Value.absent(),
    this.source = const Value.absent(),
    this.dedupeKey = const Value.absent(),
    this.data = const Value.absent(),
    this.receivedAtMillis = const Value.absent(),
    this.addedToOperation = const Value.absent(),
    this.sender = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InboundCapturesCompanion.insert({
    required String uuid,
    required String source,
    required String dedupeKey,
    required String data,
    required int receivedAtMillis,
    this.addedToOperation = const Value.absent(),
    this.sender = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       source = Value(source),
       dedupeKey = Value(dedupeKey),
       data = Value(data),
       receivedAtMillis = Value(receivedAtMillis);
  static Insertable<InboundCaptureRow> custom({
    Expression<String>? uuid,
    Expression<String>? source,
    Expression<String>? dedupeKey,
    Expression<String>? data,
    Expression<int>? receivedAtMillis,
    Expression<String>? addedToOperation,
    Expression<String>? sender,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (source != null) 'source': source,
      if (dedupeKey != null) 'dedupe_key': dedupeKey,
      if (data != null) 'data': data,
      if (receivedAtMillis != null) 'received_at_millis': receivedAtMillis,
      if (addedToOperation != null) 'added_to_operation': addedToOperation,
      if (sender != null) 'sender': sender,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InboundCapturesCompanion copyWith({
    Value<String>? uuid,
    Value<String>? source,
    Value<String>? dedupeKey,
    Value<String>? data,
    Value<int>? receivedAtMillis,
    Value<String?>? addedToOperation,
    Value<String?>? sender,
    Value<int>? rowid,
  }) {
    return InboundCapturesCompanion(
      uuid: uuid ?? this.uuid,
      source: source ?? this.source,
      dedupeKey: dedupeKey ?? this.dedupeKey,
      data: data ?? this.data,
      receivedAtMillis: receivedAtMillis ?? this.receivedAtMillis,
      addedToOperation: addedToOperation ?? this.addedToOperation,
      sender: sender ?? this.sender,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (dedupeKey.present) {
      map['dedupe_key'] = Variable<String>(dedupeKey.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (receivedAtMillis.present) {
      map['received_at_millis'] = Variable<int>(receivedAtMillis.value);
    }
    if (addedToOperation.present) {
      map['added_to_operation'] = Variable<String>(addedToOperation.value);
    }
    if (sender.present) {
      map['sender'] = Variable<String>(sender.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InboundCapturesCompanion(')
          ..write('uuid: $uuid, ')
          ..write('source: $source, ')
          ..write('dedupeKey: $dedupeKey, ')
          ..write('data: $data, ')
          ..write('receivedAtMillis: $receivedAtMillis, ')
          ..write('addedToOperation: $addedToOperation, ')
          ..write('sender: $sender, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PeerEventsTable extends PeerEvents
    with TableInfo<$PeerEventsTable, PeerEventRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PeerEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _operationUuidMeta = const VerificationMeta(
    'operationUuid',
  );
  @override
  late final GeneratedColumn<String> operationUuid = GeneratedColumn<String>(
    'operation_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordUuidMeta = const VerificationMeta(
    'recordUuid',
  );
  @override
  late final GeneratedColumn<String> recordUuid = GeneratedColumn<String>(
    'record_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMillisMeta = const VerificationMeta(
    'updatedAtMillis',
  );
  @override
  late final GeneratedColumn<int> updatedAtMillis = GeneratedColumn<int>(
    'updated_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    seq,
    operationUuid,
    kind,
    recordUuid,
    updatedAtMillis,
    data,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'peer_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<PeerEventRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    }
    if (data.containsKey('operation_uuid')) {
      context.handle(
        _operationUuidMeta,
        operationUuid.isAcceptableOrUnknown(
          data['operation_uuid']!,
          _operationUuidMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_operationUuidMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('record_uuid')) {
      context.handle(
        _recordUuidMeta,
        recordUuid.isAcceptableOrUnknown(data['record_uuid']!, _recordUuidMeta),
      );
    } else if (isInserting) {
      context.missing(_recordUuidMeta);
    }
    if (data.containsKey('updated_at_millis')) {
      context.handle(
        _updatedAtMillisMeta,
        updatedAtMillis.isAcceptableOrUnknown(
          data['updated_at_millis']!,
          _updatedAtMillisMeta,
        ),
      );
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    } else if (isInserting) {
      context.missing(_dataMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {seq};
  @override
  PeerEventRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PeerEventRow(
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      operationUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_uuid'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      recordUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}record_uuid'],
      )!,
      updatedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_millis'],
      ),
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
    );
  }

  @override
  $PeerEventsTable createAlias(String alias) {
    return $PeerEventsTable(attachedDatabase, alias);
  }
}

class PeerEventRow extends DataClass implements Insertable<PeerEventRow> {
  final int seq;
  final String operationUuid;

  /// `'operation'` or `'qso'` — which repository's `mergeFromPeer` the
  /// catch-up reader hands this row's [data] to.
  final String kind;
  final String recordUuid;
  final int? updatedAtMillis;
  final String data;
  const PeerEventRow({
    required this.seq,
    required this.operationUuid,
    required this.kind,
    required this.recordUuid,
    this.updatedAtMillis,
    required this.data,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['seq'] = Variable<int>(seq);
    map['operation_uuid'] = Variable<String>(operationUuid);
    map['kind'] = Variable<String>(kind);
    map['record_uuid'] = Variable<String>(recordUuid);
    if (!nullToAbsent || updatedAtMillis != null) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis);
    }
    map['data'] = Variable<String>(data);
    return map;
  }

  PeerEventsCompanion toCompanion(bool nullToAbsent) {
    return PeerEventsCompanion(
      seq: Value(seq),
      operationUuid: Value(operationUuid),
      kind: Value(kind),
      recordUuid: Value(recordUuid),
      updatedAtMillis: updatedAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAtMillis),
      data: Value(data),
    );
  }

  factory PeerEventRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PeerEventRow(
      seq: serializer.fromJson<int>(json['seq']),
      operationUuid: serializer.fromJson<String>(json['operationUuid']),
      kind: serializer.fromJson<String>(json['kind']),
      recordUuid: serializer.fromJson<String>(json['recordUuid']),
      updatedAtMillis: serializer.fromJson<int?>(json['updatedAtMillis']),
      data: serializer.fromJson<String>(json['data']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'seq': serializer.toJson<int>(seq),
      'operationUuid': serializer.toJson<String>(operationUuid),
      'kind': serializer.toJson<String>(kind),
      'recordUuid': serializer.toJson<String>(recordUuid),
      'updatedAtMillis': serializer.toJson<int?>(updatedAtMillis),
      'data': serializer.toJson<String>(data),
    };
  }

  PeerEventRow copyWith({
    int? seq,
    String? operationUuid,
    String? kind,
    String? recordUuid,
    Value<int?> updatedAtMillis = const Value.absent(),
    String? data,
  }) => PeerEventRow(
    seq: seq ?? this.seq,
    operationUuid: operationUuid ?? this.operationUuid,
    kind: kind ?? this.kind,
    recordUuid: recordUuid ?? this.recordUuid,
    updatedAtMillis: updatedAtMillis.present
        ? updatedAtMillis.value
        : this.updatedAtMillis,
    data: data ?? this.data,
  );
  PeerEventRow copyWithCompanion(PeerEventsCompanion data) {
    return PeerEventRow(
      seq: data.seq.present ? data.seq.value : this.seq,
      operationUuid: data.operationUuid.present
          ? data.operationUuid.value
          : this.operationUuid,
      kind: data.kind.present ? data.kind.value : this.kind,
      recordUuid: data.recordUuid.present
          ? data.recordUuid.value
          : this.recordUuid,
      updatedAtMillis: data.updatedAtMillis.present
          ? data.updatedAtMillis.value
          : this.updatedAtMillis,
      data: data.data.present ? data.data.value : this.data,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PeerEventRow(')
          ..write('seq: $seq, ')
          ..write('operationUuid: $operationUuid, ')
          ..write('kind: $kind, ')
          ..write('recordUuid: $recordUuid, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('data: $data')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(seq, operationUuid, kind, recordUuid, updatedAtMillis, data);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PeerEventRow &&
          other.seq == this.seq &&
          other.operationUuid == this.operationUuid &&
          other.kind == this.kind &&
          other.recordUuid == this.recordUuid &&
          other.updatedAtMillis == this.updatedAtMillis &&
          other.data == this.data);
}

class PeerEventsCompanion extends UpdateCompanion<PeerEventRow> {
  final Value<int> seq;
  final Value<String> operationUuid;
  final Value<String> kind;
  final Value<String> recordUuid;
  final Value<int?> updatedAtMillis;
  final Value<String> data;
  const PeerEventsCompanion({
    this.seq = const Value.absent(),
    this.operationUuid = const Value.absent(),
    this.kind = const Value.absent(),
    this.recordUuid = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.data = const Value.absent(),
  });
  PeerEventsCompanion.insert({
    this.seq = const Value.absent(),
    required String operationUuid,
    required String kind,
    required String recordUuid,
    this.updatedAtMillis = const Value.absent(),
    required String data,
  }) : operationUuid = Value(operationUuid),
       kind = Value(kind),
       recordUuid = Value(recordUuid),
       data = Value(data);
  static Insertable<PeerEventRow> custom({
    Expression<int>? seq,
    Expression<String>? operationUuid,
    Expression<String>? kind,
    Expression<String>? recordUuid,
    Expression<int>? updatedAtMillis,
    Expression<String>? data,
  }) {
    return RawValuesInsertable({
      if (seq != null) 'seq': seq,
      if (operationUuid != null) 'operation_uuid': operationUuid,
      if (kind != null) 'kind': kind,
      if (recordUuid != null) 'record_uuid': recordUuid,
      if (updatedAtMillis != null) 'updated_at_millis': updatedAtMillis,
      if (data != null) 'data': data,
    });
  }

  PeerEventsCompanion copyWith({
    Value<int>? seq,
    Value<String>? operationUuid,
    Value<String>? kind,
    Value<String>? recordUuid,
    Value<int?>? updatedAtMillis,
    Value<String>? data,
  }) {
    return PeerEventsCompanion(
      seq: seq ?? this.seq,
      operationUuid: operationUuid ?? this.operationUuid,
      kind: kind ?? this.kind,
      recordUuid: recordUuid ?? this.recordUuid,
      updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
      data: data ?? this.data,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (operationUuid.present) {
      map['operation_uuid'] = Variable<String>(operationUuid.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (recordUuid.present) {
      map['record_uuid'] = Variable<String>(recordUuid.value);
    }
    if (updatedAtMillis.present) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PeerEventsCompanion(')
          ..write('seq: $seq, ')
          ..write('operationUuid: $operationUuid, ')
          ..write('kind: $kind, ')
          ..write('recordUuid: $recordUuid, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('data: $data')
          ..write(')'))
        .toString();
  }
}

class $PeerCursorsTable extends PeerCursors
    with TableInfo<$PeerCursorsTable, PeerCursorRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PeerCursorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _peerDeviceIdMeta = const VerificationMeta(
    'peerDeviceId',
  );
  @override
  late final GeneratedColumn<String> peerDeviceId = GeneratedColumn<String>(
    'peer_device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationUuidMeta = const VerificationMeta(
    'operationUuid',
  );
  @override
  late final GeneratedColumn<String> operationUuid = GeneratedColumn<String>(
    'operation_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastAppliedSeqMeta = const VerificationMeta(
    'lastAppliedSeq',
  );
  @override
  late final GeneratedColumn<int> lastAppliedSeq = GeneratedColumn<int>(
    'last_applied_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    peerDeviceId,
    operationUuid,
    lastAppliedSeq,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'peer_cursors';
  @override
  VerificationContext validateIntegrity(
    Insertable<PeerCursorRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('peer_device_id')) {
      context.handle(
        _peerDeviceIdMeta,
        peerDeviceId.isAcceptableOrUnknown(
          data['peer_device_id']!,
          _peerDeviceIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_peerDeviceIdMeta);
    }
    if (data.containsKey('operation_uuid')) {
      context.handle(
        _operationUuidMeta,
        operationUuid.isAcceptableOrUnknown(
          data['operation_uuid']!,
          _operationUuidMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_operationUuidMeta);
    }
    if (data.containsKey('last_applied_seq')) {
      context.handle(
        _lastAppliedSeqMeta,
        lastAppliedSeq.isAcceptableOrUnknown(
          data['last_applied_seq']!,
          _lastAppliedSeqMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {peerDeviceId, operationUuid};
  @override
  PeerCursorRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PeerCursorRow(
      peerDeviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peer_device_id'],
      )!,
      operationUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation_uuid'],
      )!,
      lastAppliedSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_applied_seq'],
      )!,
    );
  }

  @override
  $PeerCursorsTable createAlias(String alias) {
    return $PeerCursorsTable(attachedDatabase, alias);
  }
}

class PeerCursorRow extends DataClass implements Insertable<PeerCursorRow> {
  final String peerDeviceId;
  final String operationUuid;
  final int lastAppliedSeq;
  const PeerCursorRow({
    required this.peerDeviceId,
    required this.operationUuid,
    required this.lastAppliedSeq,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['peer_device_id'] = Variable<String>(peerDeviceId);
    map['operation_uuid'] = Variable<String>(operationUuid);
    map['last_applied_seq'] = Variable<int>(lastAppliedSeq);
    return map;
  }

  PeerCursorsCompanion toCompanion(bool nullToAbsent) {
    return PeerCursorsCompanion(
      peerDeviceId: Value(peerDeviceId),
      operationUuid: Value(operationUuid),
      lastAppliedSeq: Value(lastAppliedSeq),
    );
  }

  factory PeerCursorRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PeerCursorRow(
      peerDeviceId: serializer.fromJson<String>(json['peerDeviceId']),
      operationUuid: serializer.fromJson<String>(json['operationUuid']),
      lastAppliedSeq: serializer.fromJson<int>(json['lastAppliedSeq']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'peerDeviceId': serializer.toJson<String>(peerDeviceId),
      'operationUuid': serializer.toJson<String>(operationUuid),
      'lastAppliedSeq': serializer.toJson<int>(lastAppliedSeq),
    };
  }

  PeerCursorRow copyWith({
    String? peerDeviceId,
    String? operationUuid,
    int? lastAppliedSeq,
  }) => PeerCursorRow(
    peerDeviceId: peerDeviceId ?? this.peerDeviceId,
    operationUuid: operationUuid ?? this.operationUuid,
    lastAppliedSeq: lastAppliedSeq ?? this.lastAppliedSeq,
  );
  PeerCursorRow copyWithCompanion(PeerCursorsCompanion data) {
    return PeerCursorRow(
      peerDeviceId: data.peerDeviceId.present
          ? data.peerDeviceId.value
          : this.peerDeviceId,
      operationUuid: data.operationUuid.present
          ? data.operationUuid.value
          : this.operationUuid,
      lastAppliedSeq: data.lastAppliedSeq.present
          ? data.lastAppliedSeq.value
          : this.lastAppliedSeq,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PeerCursorRow(')
          ..write('peerDeviceId: $peerDeviceId, ')
          ..write('operationUuid: $operationUuid, ')
          ..write('lastAppliedSeq: $lastAppliedSeq')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(peerDeviceId, operationUuid, lastAppliedSeq);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PeerCursorRow &&
          other.peerDeviceId == this.peerDeviceId &&
          other.operationUuid == this.operationUuid &&
          other.lastAppliedSeq == this.lastAppliedSeq);
}

class PeerCursorsCompanion extends UpdateCompanion<PeerCursorRow> {
  final Value<String> peerDeviceId;
  final Value<String> operationUuid;
  final Value<int> lastAppliedSeq;
  final Value<int> rowid;
  const PeerCursorsCompanion({
    this.peerDeviceId = const Value.absent(),
    this.operationUuid = const Value.absent(),
    this.lastAppliedSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PeerCursorsCompanion.insert({
    required String peerDeviceId,
    required String operationUuid,
    this.lastAppliedSeq = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : peerDeviceId = Value(peerDeviceId),
       operationUuid = Value(operationUuid);
  static Insertable<PeerCursorRow> custom({
    Expression<String>? peerDeviceId,
    Expression<String>? operationUuid,
    Expression<int>? lastAppliedSeq,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (peerDeviceId != null) 'peer_device_id': peerDeviceId,
      if (operationUuid != null) 'operation_uuid': operationUuid,
      if (lastAppliedSeq != null) 'last_applied_seq': lastAppliedSeq,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PeerCursorsCompanion copyWith({
    Value<String>? peerDeviceId,
    Value<String>? operationUuid,
    Value<int>? lastAppliedSeq,
    Value<int>? rowid,
  }) {
    return PeerCursorsCompanion(
      peerDeviceId: peerDeviceId ?? this.peerDeviceId,
      operationUuid: operationUuid ?? this.operationUuid,
      lastAppliedSeq: lastAppliedSeq ?? this.lastAppliedSeq,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (peerDeviceId.present) {
      map['peer_device_id'] = Variable<String>(peerDeviceId.value);
    }
    if (operationUuid.present) {
      map['operation_uuid'] = Variable<String>(operationUuid.value);
    }
    if (lastAppliedSeq.present) {
      map['last_applied_seq'] = Variable<int>(lastAppliedSeq.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PeerCursorsCompanion(')
          ..write('peerDeviceId: $peerDeviceId, ')
          ..write('operationUuid: $operationUuid, ')
          ..write('lastAppliedSeq: $lastAppliedSeq, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PeerGuestsTable extends PeerGuests
    with TableInfo<$PeerGuestsTable, PeerGuestRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PeerGuestsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<String> groupId = GeneratedColumn<String>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameStampMeta = const VerificationMeta(
    'nameStamp',
  );
  @override
  late final GeneratedColumn<int> nameStamp = GeneratedColumn<int>(
    'name_stamp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _approvedByMeta = const VerificationMeta(
    'approvedBy',
  );
  @override
  late final GeneratedColumn<String> approvedBy = GeneratedColumn<String>(
    'approved_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _approvedByNameMeta = const VerificationMeta(
    'approvedByName',
  );
  @override
  late final GeneratedColumn<String> approvedByName = GeneratedColumn<String>(
    'approved_by_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _approvedAtMillisMeta = const VerificationMeta(
    'approvedAtMillis',
  );
  @override
  late final GeneratedColumn<int> approvedAtMillis = GeneratedColumn<int>(
    'approved_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusStampMeta = const VerificationMeta(
    'statusStamp',
  );
  @override
  late final GeneratedColumn<int> statusStamp = GeneratedColumn<int>(
    'status_stamp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    groupId,
    deviceId,
    name,
    nameStamp,
    status,
    approvedBy,
    approvedByName,
    approvedAtMillis,
    statusStamp,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'peer_guests';
  @override
  VerificationContext validateIntegrity(
    Insertable<PeerGuestRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('name_stamp')) {
      context.handle(
        _nameStampMeta,
        nameStamp.isAcceptableOrUnknown(data['name_stamp']!, _nameStampMeta),
      );
    } else if (isInserting) {
      context.missing(_nameStampMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('approved_by')) {
      context.handle(
        _approvedByMeta,
        approvedBy.isAcceptableOrUnknown(data['approved_by']!, _approvedByMeta),
      );
    } else if (isInserting) {
      context.missing(_approvedByMeta);
    }
    if (data.containsKey('approved_by_name')) {
      context.handle(
        _approvedByNameMeta,
        approvedByName.isAcceptableOrUnknown(
          data['approved_by_name']!,
          _approvedByNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_approvedByNameMeta);
    }
    if (data.containsKey('approved_at_millis')) {
      context.handle(
        _approvedAtMillisMeta,
        approvedAtMillis.isAcceptableOrUnknown(
          data['approved_at_millis']!,
          _approvedAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_approvedAtMillisMeta);
    }
    if (data.containsKey('status_stamp')) {
      context.handle(
        _statusStampMeta,
        statusStamp.isAcceptableOrUnknown(
          data['status_stamp']!,
          _statusStampMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_statusStampMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {groupId, deviceId};
  @override
  PeerGuestRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PeerGuestRow(
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}group_id'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      nameStamp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}name_stamp'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      approvedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}approved_by'],
      )!,
      approvedByName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}approved_by_name'],
      )!,
      approvedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}approved_at_millis'],
      )!,
      statusStamp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status_stamp'],
      )!,
    );
  }

  @override
  $PeerGuestsTable createAlias(String alias) {
    return $PeerGuestsTable(attachedDatabase, alias);
  }
}

class PeerGuestRow extends DataClass implements Insertable<PeerGuestRow> {
  final String groupId;
  final String deviceId;
  final String name;
  final int nameStamp;
  final String status;
  final String approvedBy;
  final String approvedByName;
  final int approvedAtMillis;
  final int statusStamp;
  const PeerGuestRow({
    required this.groupId,
    required this.deviceId,
    required this.name,
    required this.nameStamp,
    required this.status,
    required this.approvedBy,
    required this.approvedByName,
    required this.approvedAtMillis,
    required this.statusStamp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['group_id'] = Variable<String>(groupId);
    map['device_id'] = Variable<String>(deviceId);
    map['name'] = Variable<String>(name);
    map['name_stamp'] = Variable<int>(nameStamp);
    map['status'] = Variable<String>(status);
    map['approved_by'] = Variable<String>(approvedBy);
    map['approved_by_name'] = Variable<String>(approvedByName);
    map['approved_at_millis'] = Variable<int>(approvedAtMillis);
    map['status_stamp'] = Variable<int>(statusStamp);
    return map;
  }

  PeerGuestsCompanion toCompanion(bool nullToAbsent) {
    return PeerGuestsCompanion(
      groupId: Value(groupId),
      deviceId: Value(deviceId),
      name: Value(name),
      nameStamp: Value(nameStamp),
      status: Value(status),
      approvedBy: Value(approvedBy),
      approvedByName: Value(approvedByName),
      approvedAtMillis: Value(approvedAtMillis),
      statusStamp: Value(statusStamp),
    );
  }

  factory PeerGuestRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PeerGuestRow(
      groupId: serializer.fromJson<String>(json['groupId']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      name: serializer.fromJson<String>(json['name']),
      nameStamp: serializer.fromJson<int>(json['nameStamp']),
      status: serializer.fromJson<String>(json['status']),
      approvedBy: serializer.fromJson<String>(json['approvedBy']),
      approvedByName: serializer.fromJson<String>(json['approvedByName']),
      approvedAtMillis: serializer.fromJson<int>(json['approvedAtMillis']),
      statusStamp: serializer.fromJson<int>(json['statusStamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'groupId': serializer.toJson<String>(groupId),
      'deviceId': serializer.toJson<String>(deviceId),
      'name': serializer.toJson<String>(name),
      'nameStamp': serializer.toJson<int>(nameStamp),
      'status': serializer.toJson<String>(status),
      'approvedBy': serializer.toJson<String>(approvedBy),
      'approvedByName': serializer.toJson<String>(approvedByName),
      'approvedAtMillis': serializer.toJson<int>(approvedAtMillis),
      'statusStamp': serializer.toJson<int>(statusStamp),
    };
  }

  PeerGuestRow copyWith({
    String? groupId,
    String? deviceId,
    String? name,
    int? nameStamp,
    String? status,
    String? approvedBy,
    String? approvedByName,
    int? approvedAtMillis,
    int? statusStamp,
  }) => PeerGuestRow(
    groupId: groupId ?? this.groupId,
    deviceId: deviceId ?? this.deviceId,
    name: name ?? this.name,
    nameStamp: nameStamp ?? this.nameStamp,
    status: status ?? this.status,
    approvedBy: approvedBy ?? this.approvedBy,
    approvedByName: approvedByName ?? this.approvedByName,
    approvedAtMillis: approvedAtMillis ?? this.approvedAtMillis,
    statusStamp: statusStamp ?? this.statusStamp,
  );
  PeerGuestRow copyWithCompanion(PeerGuestsCompanion data) {
    return PeerGuestRow(
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      name: data.name.present ? data.name.value : this.name,
      nameStamp: data.nameStamp.present ? data.nameStamp.value : this.nameStamp,
      status: data.status.present ? data.status.value : this.status,
      approvedBy: data.approvedBy.present
          ? data.approvedBy.value
          : this.approvedBy,
      approvedByName: data.approvedByName.present
          ? data.approvedByName.value
          : this.approvedByName,
      approvedAtMillis: data.approvedAtMillis.present
          ? data.approvedAtMillis.value
          : this.approvedAtMillis,
      statusStamp: data.statusStamp.present
          ? data.statusStamp.value
          : this.statusStamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PeerGuestRow(')
          ..write('groupId: $groupId, ')
          ..write('deviceId: $deviceId, ')
          ..write('name: $name, ')
          ..write('nameStamp: $nameStamp, ')
          ..write('status: $status, ')
          ..write('approvedBy: $approvedBy, ')
          ..write('approvedByName: $approvedByName, ')
          ..write('approvedAtMillis: $approvedAtMillis, ')
          ..write('statusStamp: $statusStamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    groupId,
    deviceId,
    name,
    nameStamp,
    status,
    approvedBy,
    approvedByName,
    approvedAtMillis,
    statusStamp,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PeerGuestRow &&
          other.groupId == this.groupId &&
          other.deviceId == this.deviceId &&
          other.name == this.name &&
          other.nameStamp == this.nameStamp &&
          other.status == this.status &&
          other.approvedBy == this.approvedBy &&
          other.approvedByName == this.approvedByName &&
          other.approvedAtMillis == this.approvedAtMillis &&
          other.statusStamp == this.statusStamp);
}

class PeerGuestsCompanion extends UpdateCompanion<PeerGuestRow> {
  final Value<String> groupId;
  final Value<String> deviceId;
  final Value<String> name;
  final Value<int> nameStamp;
  final Value<String> status;
  final Value<String> approvedBy;
  final Value<String> approvedByName;
  final Value<int> approvedAtMillis;
  final Value<int> statusStamp;
  final Value<int> rowid;
  const PeerGuestsCompanion({
    this.groupId = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.name = const Value.absent(),
    this.nameStamp = const Value.absent(),
    this.status = const Value.absent(),
    this.approvedBy = const Value.absent(),
    this.approvedByName = const Value.absent(),
    this.approvedAtMillis = const Value.absent(),
    this.statusStamp = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PeerGuestsCompanion.insert({
    required String groupId,
    required String deviceId,
    required String name,
    required int nameStamp,
    required String status,
    required String approvedBy,
    required String approvedByName,
    required int approvedAtMillis,
    required int statusStamp,
    this.rowid = const Value.absent(),
  }) : groupId = Value(groupId),
       deviceId = Value(deviceId),
       name = Value(name),
       nameStamp = Value(nameStamp),
       status = Value(status),
       approvedBy = Value(approvedBy),
       approvedByName = Value(approvedByName),
       approvedAtMillis = Value(approvedAtMillis),
       statusStamp = Value(statusStamp);
  static Insertable<PeerGuestRow> custom({
    Expression<String>? groupId,
    Expression<String>? deviceId,
    Expression<String>? name,
    Expression<int>? nameStamp,
    Expression<String>? status,
    Expression<String>? approvedBy,
    Expression<String>? approvedByName,
    Expression<int>? approvedAtMillis,
    Expression<int>? statusStamp,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (groupId != null) 'group_id': groupId,
      if (deviceId != null) 'device_id': deviceId,
      if (name != null) 'name': name,
      if (nameStamp != null) 'name_stamp': nameStamp,
      if (status != null) 'status': status,
      if (approvedBy != null) 'approved_by': approvedBy,
      if (approvedByName != null) 'approved_by_name': approvedByName,
      if (approvedAtMillis != null) 'approved_at_millis': approvedAtMillis,
      if (statusStamp != null) 'status_stamp': statusStamp,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PeerGuestsCompanion copyWith({
    Value<String>? groupId,
    Value<String>? deviceId,
    Value<String>? name,
    Value<int>? nameStamp,
    Value<String>? status,
    Value<String>? approvedBy,
    Value<String>? approvedByName,
    Value<int>? approvedAtMillis,
    Value<int>? statusStamp,
    Value<int>? rowid,
  }) {
    return PeerGuestsCompanion(
      groupId: groupId ?? this.groupId,
      deviceId: deviceId ?? this.deviceId,
      name: name ?? this.name,
      nameStamp: nameStamp ?? this.nameStamp,
      status: status ?? this.status,
      approvedBy: approvedBy ?? this.approvedBy,
      approvedByName: approvedByName ?? this.approvedByName,
      approvedAtMillis: approvedAtMillis ?? this.approvedAtMillis,
      statusStamp: statusStamp ?? this.statusStamp,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (groupId.present) {
      map['group_id'] = Variable<String>(groupId.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (nameStamp.present) {
      map['name_stamp'] = Variable<int>(nameStamp.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (approvedBy.present) {
      map['approved_by'] = Variable<String>(approvedBy.value);
    }
    if (approvedByName.present) {
      map['approved_by_name'] = Variable<String>(approvedByName.value);
    }
    if (approvedAtMillis.present) {
      map['approved_at_millis'] = Variable<int>(approvedAtMillis.value);
    }
    if (statusStamp.present) {
      map['status_stamp'] = Variable<int>(statusStamp.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PeerGuestsCompanion(')
          ..write('groupId: $groupId, ')
          ..write('deviceId: $deviceId, ')
          ..write('name: $name, ')
          ..write('nameStamp: $nameStamp, ')
          ..write('status: $status, ')
          ..write('approvedBy: $approvedBy, ')
          ..write('approvedByName: $approvedByName, ')
          ..write('approvedAtMillis: $approvedAtMillis, ')
          ..write('statusStamp: $statusStamp, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClaimsTable extends Claims with TableInfo<$ClaimsTable, ClaimRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClaimsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _programMeta = const VerificationMeta(
    'program',
  );
  @override
  late final GeneratedColumn<String> program = GeneratedColumn<String>(
    'program',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _holderMeta = const VerificationMeta('holder');
  @override
  late final GeneratedColumn<String> holder = GeneratedColumn<String>(
    'holder',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _editionMeta = const VerificationMeta(
    'edition',
  );
  @override
  late final GeneratedColumn<String> edition = GeneratedColumn<String>(
    'edition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _refMeta = const VerificationMeta('ref');
  @override
  late final GeneratedColumn<String> ref = GeneratedColumn<String>(
    'ref',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bandMeta = const VerificationMeta('band');
  @override
  late final GeneratedColumn<String> band = GeneratedColumn<String>(
    'band',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<String> level = GeneratedColumn<String>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMillisMeta = const VerificationMeta(
    'atMillis',
  );
  @override
  late final GeneratedColumn<int> atMillis = GeneratedColumn<int>(
    'at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _qsoMeta = const VerificationMeta('qso');
  @override
  late final GeneratedColumn<String> qso = GeneratedColumn<String>(
    'qso',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<int> version = GeneratedColumn<int>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _epochMeta = const VerificationMeta('epoch');
  @override
  late final GeneratedColumn<int> epoch = GeneratedColumn<int>(
    'epoch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtMillisMeta = const VerificationMeta(
    'updatedAtMillis',
  );
  @override
  late final GeneratedColumn<int> updatedAtMillis = GeneratedColumn<int>(
    'updated_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    program,
    holder,
    edition,
    ref,
    band,
    mode,
    source,
    level,
    atMillis,
    qso,
    data,
    version,
    epoch,
    deleted,
    synced,
    updatedAtMillis,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'claims';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClaimRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('program')) {
      context.handle(
        _programMeta,
        program.isAcceptableOrUnknown(data['program']!, _programMeta),
      );
    } else if (isInserting) {
      context.missing(_programMeta);
    }
    if (data.containsKey('holder')) {
      context.handle(
        _holderMeta,
        holder.isAcceptableOrUnknown(data['holder']!, _holderMeta),
      );
    } else if (isInserting) {
      context.missing(_holderMeta);
    }
    if (data.containsKey('edition')) {
      context.handle(
        _editionMeta,
        edition.isAcceptableOrUnknown(data['edition']!, _editionMeta),
      );
    }
    if (data.containsKey('ref')) {
      context.handle(
        _refMeta,
        ref.isAcceptableOrUnknown(data['ref']!, _refMeta),
      );
    } else if (isInserting) {
      context.missing(_refMeta);
    }
    if (data.containsKey('band')) {
      context.handle(
        _bandMeta,
        band.isAcceptableOrUnknown(data['band']!, _bandMeta),
      );
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('at_millis')) {
      context.handle(
        _atMillisMeta,
        atMillis.isAcceptableOrUnknown(data['at_millis']!, _atMillisMeta),
      );
    }
    if (data.containsKey('qso')) {
      context.handle(
        _qsoMeta,
        qso.isAcceptableOrUnknown(data['qso']!, _qsoMeta),
      );
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('epoch')) {
      context.handle(
        _epochMeta,
        epoch.isAcceptableOrUnknown(data['epoch']!, _epochMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    if (data.containsKey('updated_at_millis')) {
      context.handle(
        _updatedAtMillisMeta,
        updatedAtMillis.isAcceptableOrUnknown(
          data['updated_at_millis']!,
          _updatedAtMillisMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  ClaimRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClaimRow(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      program: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}program'],
      )!,
      holder: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}holder'],
      )!,
      edition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}edition'],
      )!,
      ref: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref'],
      )!,
      band: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}band'],
      ),
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}level'],
      )!,
      atMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}at_millis'],
      ),
      qso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}qso'],
      ),
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}version'],
      )!,
      epoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}epoch'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
      updatedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_millis'],
      ),
    );
  }

  @override
  $ClaimsTable createAlias(String alias) {
    return $ClaimsTable(attachedDatabase, alias);
  }
}

class ClaimRow extends DataClass implements Insertable<ClaimRow> {
  final String uuid;
  final String program;
  final String holder;

  /// Empty for a lifetime program.
  final String edition;
  final String ref;

  /// Null: any band.
  final String? band;

  /// Null: any mode.
  final String? mode;

  /// `log`, or `import:<batchId>`.
  final String source;

  /// A `ClaimLevel` name.
  final String level;

  /// When the claiming contact happened; null when an import did not say.
  final int? atMillis;

  /// The claiming contact; null for an import that matched none.
  final String? qso;

  /// `by`, `label`, `guess`, and an import's own fields.
  final String data;

  /// The program version that computed this row.
  final int version;

  /// Raised by a rescan; outranks the claim itself on merge (§7).
  final int epoch;
  final bool deleted;
  final bool synced;
  final int? updatedAtMillis;
  const ClaimRow({
    required this.uuid,
    required this.program,
    required this.holder,
    required this.edition,
    required this.ref,
    this.band,
    this.mode,
    required this.source,
    required this.level,
    this.atMillis,
    this.qso,
    required this.data,
    required this.version,
    required this.epoch,
    required this.deleted,
    required this.synced,
    this.updatedAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['program'] = Variable<String>(program);
    map['holder'] = Variable<String>(holder);
    map['edition'] = Variable<String>(edition);
    map['ref'] = Variable<String>(ref);
    if (!nullToAbsent || band != null) {
      map['band'] = Variable<String>(band);
    }
    if (!nullToAbsent || mode != null) {
      map['mode'] = Variable<String>(mode);
    }
    map['source'] = Variable<String>(source);
    map['level'] = Variable<String>(level);
    if (!nullToAbsent || atMillis != null) {
      map['at_millis'] = Variable<int>(atMillis);
    }
    if (!nullToAbsent || qso != null) {
      map['qso'] = Variable<String>(qso);
    }
    map['data'] = Variable<String>(data);
    map['version'] = Variable<int>(version);
    map['epoch'] = Variable<int>(epoch);
    map['deleted'] = Variable<bool>(deleted);
    map['synced'] = Variable<bool>(synced);
    if (!nullToAbsent || updatedAtMillis != null) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis);
    }
    return map;
  }

  ClaimsCompanion toCompanion(bool nullToAbsent) {
    return ClaimsCompanion(
      uuid: Value(uuid),
      program: Value(program),
      holder: Value(holder),
      edition: Value(edition),
      ref: Value(ref),
      band: band == null && nullToAbsent ? const Value.absent() : Value(band),
      mode: mode == null && nullToAbsent ? const Value.absent() : Value(mode),
      source: Value(source),
      level: Value(level),
      atMillis: atMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(atMillis),
      qso: qso == null && nullToAbsent ? const Value.absent() : Value(qso),
      data: Value(data),
      version: Value(version),
      epoch: Value(epoch),
      deleted: Value(deleted),
      synced: Value(synced),
      updatedAtMillis: updatedAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAtMillis),
    );
  }

  factory ClaimRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClaimRow(
      uuid: serializer.fromJson<String>(json['uuid']),
      program: serializer.fromJson<String>(json['program']),
      holder: serializer.fromJson<String>(json['holder']),
      edition: serializer.fromJson<String>(json['edition']),
      ref: serializer.fromJson<String>(json['ref']),
      band: serializer.fromJson<String?>(json['band']),
      mode: serializer.fromJson<String?>(json['mode']),
      source: serializer.fromJson<String>(json['source']),
      level: serializer.fromJson<String>(json['level']),
      atMillis: serializer.fromJson<int?>(json['atMillis']),
      qso: serializer.fromJson<String?>(json['qso']),
      data: serializer.fromJson<String>(json['data']),
      version: serializer.fromJson<int>(json['version']),
      epoch: serializer.fromJson<int>(json['epoch']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      synced: serializer.fromJson<bool>(json['synced']),
      updatedAtMillis: serializer.fromJson<int?>(json['updatedAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'program': serializer.toJson<String>(program),
      'holder': serializer.toJson<String>(holder),
      'edition': serializer.toJson<String>(edition),
      'ref': serializer.toJson<String>(ref),
      'band': serializer.toJson<String?>(band),
      'mode': serializer.toJson<String?>(mode),
      'source': serializer.toJson<String>(source),
      'level': serializer.toJson<String>(level),
      'atMillis': serializer.toJson<int?>(atMillis),
      'qso': serializer.toJson<String?>(qso),
      'data': serializer.toJson<String>(data),
      'version': serializer.toJson<int>(version),
      'epoch': serializer.toJson<int>(epoch),
      'deleted': serializer.toJson<bool>(deleted),
      'synced': serializer.toJson<bool>(synced),
      'updatedAtMillis': serializer.toJson<int?>(updatedAtMillis),
    };
  }

  ClaimRow copyWith({
    String? uuid,
    String? program,
    String? holder,
    String? edition,
    String? ref,
    Value<String?> band = const Value.absent(),
    Value<String?> mode = const Value.absent(),
    String? source,
    String? level,
    Value<int?> atMillis = const Value.absent(),
    Value<String?> qso = const Value.absent(),
    String? data,
    int? version,
    int? epoch,
    bool? deleted,
    bool? synced,
    Value<int?> updatedAtMillis = const Value.absent(),
  }) => ClaimRow(
    uuid: uuid ?? this.uuid,
    program: program ?? this.program,
    holder: holder ?? this.holder,
    edition: edition ?? this.edition,
    ref: ref ?? this.ref,
    band: band.present ? band.value : this.band,
    mode: mode.present ? mode.value : this.mode,
    source: source ?? this.source,
    level: level ?? this.level,
    atMillis: atMillis.present ? atMillis.value : this.atMillis,
    qso: qso.present ? qso.value : this.qso,
    data: data ?? this.data,
    version: version ?? this.version,
    epoch: epoch ?? this.epoch,
    deleted: deleted ?? this.deleted,
    synced: synced ?? this.synced,
    updatedAtMillis: updatedAtMillis.present
        ? updatedAtMillis.value
        : this.updatedAtMillis,
  );
  ClaimRow copyWithCompanion(ClaimsCompanion data) {
    return ClaimRow(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      program: data.program.present ? data.program.value : this.program,
      holder: data.holder.present ? data.holder.value : this.holder,
      edition: data.edition.present ? data.edition.value : this.edition,
      ref: data.ref.present ? data.ref.value : this.ref,
      band: data.band.present ? data.band.value : this.band,
      mode: data.mode.present ? data.mode.value : this.mode,
      source: data.source.present ? data.source.value : this.source,
      level: data.level.present ? data.level.value : this.level,
      atMillis: data.atMillis.present ? data.atMillis.value : this.atMillis,
      qso: data.qso.present ? data.qso.value : this.qso,
      data: data.data.present ? data.data.value : this.data,
      version: data.version.present ? data.version.value : this.version,
      epoch: data.epoch.present ? data.epoch.value : this.epoch,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      synced: data.synced.present ? data.synced.value : this.synced,
      updatedAtMillis: data.updatedAtMillis.present
          ? data.updatedAtMillis.value
          : this.updatedAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClaimRow(')
          ..write('uuid: $uuid, ')
          ..write('program: $program, ')
          ..write('holder: $holder, ')
          ..write('edition: $edition, ')
          ..write('ref: $ref, ')
          ..write('band: $band, ')
          ..write('mode: $mode, ')
          ..write('source: $source, ')
          ..write('level: $level, ')
          ..write('atMillis: $atMillis, ')
          ..write('qso: $qso, ')
          ..write('data: $data, ')
          ..write('version: $version, ')
          ..write('epoch: $epoch, ')
          ..write('deleted: $deleted, ')
          ..write('synced: $synced, ')
          ..write('updatedAtMillis: $updatedAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uuid,
    program,
    holder,
    edition,
    ref,
    band,
    mode,
    source,
    level,
    atMillis,
    qso,
    data,
    version,
    epoch,
    deleted,
    synced,
    updatedAtMillis,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClaimRow &&
          other.uuid == this.uuid &&
          other.program == this.program &&
          other.holder == this.holder &&
          other.edition == this.edition &&
          other.ref == this.ref &&
          other.band == this.band &&
          other.mode == this.mode &&
          other.source == this.source &&
          other.level == this.level &&
          other.atMillis == this.atMillis &&
          other.qso == this.qso &&
          other.data == this.data &&
          other.version == this.version &&
          other.epoch == this.epoch &&
          other.deleted == this.deleted &&
          other.synced == this.synced &&
          other.updatedAtMillis == this.updatedAtMillis);
}

class ClaimsCompanion extends UpdateCompanion<ClaimRow> {
  final Value<String> uuid;
  final Value<String> program;
  final Value<String> holder;
  final Value<String> edition;
  final Value<String> ref;
  final Value<String?> band;
  final Value<String?> mode;
  final Value<String> source;
  final Value<String> level;
  final Value<int?> atMillis;
  final Value<String?> qso;
  final Value<String> data;
  final Value<int> version;
  final Value<int> epoch;
  final Value<bool> deleted;
  final Value<bool> synced;
  final Value<int?> updatedAtMillis;
  final Value<int> rowid;
  const ClaimsCompanion({
    this.uuid = const Value.absent(),
    this.program = const Value.absent(),
    this.holder = const Value.absent(),
    this.edition = const Value.absent(),
    this.ref = const Value.absent(),
    this.band = const Value.absent(),
    this.mode = const Value.absent(),
    this.source = const Value.absent(),
    this.level = const Value.absent(),
    this.atMillis = const Value.absent(),
    this.qso = const Value.absent(),
    this.data = const Value.absent(),
    this.version = const Value.absent(),
    this.epoch = const Value.absent(),
    this.deleted = const Value.absent(),
    this.synced = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClaimsCompanion.insert({
    required String uuid,
    required String program,
    required String holder,
    this.edition = const Value.absent(),
    required String ref,
    this.band = const Value.absent(),
    this.mode = const Value.absent(),
    required String source,
    required String level,
    this.atMillis = const Value.absent(),
    this.qso = const Value.absent(),
    this.data = const Value.absent(),
    required int version,
    this.epoch = const Value.absent(),
    this.deleted = const Value.absent(),
    this.synced = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       program = Value(program),
       holder = Value(holder),
       ref = Value(ref),
       source = Value(source),
       level = Value(level),
       version = Value(version);
  static Insertable<ClaimRow> custom({
    Expression<String>? uuid,
    Expression<String>? program,
    Expression<String>? holder,
    Expression<String>? edition,
    Expression<String>? ref,
    Expression<String>? band,
    Expression<String>? mode,
    Expression<String>? source,
    Expression<String>? level,
    Expression<int>? atMillis,
    Expression<String>? qso,
    Expression<String>? data,
    Expression<int>? version,
    Expression<int>? epoch,
    Expression<bool>? deleted,
    Expression<bool>? synced,
    Expression<int>? updatedAtMillis,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (program != null) 'program': program,
      if (holder != null) 'holder': holder,
      if (edition != null) 'edition': edition,
      if (ref != null) 'ref': ref,
      if (band != null) 'band': band,
      if (mode != null) 'mode': mode,
      if (source != null) 'source': source,
      if (level != null) 'level': level,
      if (atMillis != null) 'at_millis': atMillis,
      if (qso != null) 'qso': qso,
      if (data != null) 'data': data,
      if (version != null) 'version': version,
      if (epoch != null) 'epoch': epoch,
      if (deleted != null) 'deleted': deleted,
      if (synced != null) 'synced': synced,
      if (updatedAtMillis != null) 'updated_at_millis': updatedAtMillis,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClaimsCompanion copyWith({
    Value<String>? uuid,
    Value<String>? program,
    Value<String>? holder,
    Value<String>? edition,
    Value<String>? ref,
    Value<String?>? band,
    Value<String?>? mode,
    Value<String>? source,
    Value<String>? level,
    Value<int?>? atMillis,
    Value<String?>? qso,
    Value<String>? data,
    Value<int>? version,
    Value<int>? epoch,
    Value<bool>? deleted,
    Value<bool>? synced,
    Value<int?>? updatedAtMillis,
    Value<int>? rowid,
  }) {
    return ClaimsCompanion(
      uuid: uuid ?? this.uuid,
      program: program ?? this.program,
      holder: holder ?? this.holder,
      edition: edition ?? this.edition,
      ref: ref ?? this.ref,
      band: band ?? this.band,
      mode: mode ?? this.mode,
      source: source ?? this.source,
      level: level ?? this.level,
      atMillis: atMillis ?? this.atMillis,
      qso: qso ?? this.qso,
      data: data ?? this.data,
      version: version ?? this.version,
      epoch: epoch ?? this.epoch,
      deleted: deleted ?? this.deleted,
      synced: synced ?? this.synced,
      updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (program.present) {
      map['program'] = Variable<String>(program.value);
    }
    if (holder.present) {
      map['holder'] = Variable<String>(holder.value);
    }
    if (edition.present) {
      map['edition'] = Variable<String>(edition.value);
    }
    if (ref.present) {
      map['ref'] = Variable<String>(ref.value);
    }
    if (band.present) {
      map['band'] = Variable<String>(band.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (level.present) {
      map['level'] = Variable<String>(level.value);
    }
    if (atMillis.present) {
      map['at_millis'] = Variable<int>(atMillis.value);
    }
    if (qso.present) {
      map['qso'] = Variable<String>(qso.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (version.present) {
      map['version'] = Variable<int>(version.value);
    }
    if (epoch.present) {
      map['epoch'] = Variable<int>(epoch.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    if (updatedAtMillis.present) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClaimsCompanion(')
          ..write('uuid: $uuid, ')
          ..write('program: $program, ')
          ..write('holder: $holder, ')
          ..write('edition: $edition, ')
          ..write('ref: $ref, ')
          ..write('band: $band, ')
          ..write('mode: $mode, ')
          ..write('source: $source, ')
          ..write('level: $level, ')
          ..write('atMillis: $atMillis, ')
          ..write('qso: $qso, ')
          ..write('data: $data, ')
          ..write('version: $version, ')
          ..write('epoch: $epoch, ')
          ..write('deleted: $deleted, ')
          ..write('synced: $synced, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReviewSetsTable extends ReviewSets
    with TableInfo<$ReviewSetsTable, ReviewSetRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReviewSetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _expiresAtMillisMeta = const VerificationMeta(
    'expiresAtMillis',
  );
  @override
  late final GeneratedColumn<int> expiresAtMillis = GeneratedColumn<int>(
    'expires_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtMillisMeta = const VerificationMeta(
    'updatedAtMillis',
  );
  @override
  late final GeneratedColumn<int> updatedAtMillis = GeneratedColumn<int>(
    'updated_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    source,
    data,
    expiresAtMillis,
    deleted,
    synced,
    updatedAtMillis,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'review_sets';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReviewSetRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    }
    if (data.containsKey('expires_at_millis')) {
      context.handle(
        _expiresAtMillisMeta,
        expiresAtMillis.isAcceptableOrUnknown(
          data['expires_at_millis']!,
          _expiresAtMillisMeta,
        ),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    if (data.containsKey('updated_at_millis')) {
      context.handle(
        _updatedAtMillisMeta,
        updatedAtMillis.isAcceptableOrUnknown(
          data['updated_at_millis']!,
          _updatedAtMillisMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  ReviewSetRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReviewSetRow(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
      expiresAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}expires_at_millis'],
      ),
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
      updatedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_millis'],
      ),
    );
  }

  @override
  $ReviewSetsTable createAlias(String alias) {
    return $ReviewSetsTable(attachedDatabase, alias);
  }
}

class ReviewSetRow extends DataClass implements Insertable<ReviewSetRow> {
  final String uuid;
  final String source;

  /// `title`, `createdAtMillis` and `items`.
  final String data;
  final int? expiresAtMillis;
  final bool deleted;
  final bool synced;
  final int? updatedAtMillis;
  const ReviewSetRow({
    required this.uuid,
    required this.source,
    required this.data,
    this.expiresAtMillis,
    required this.deleted,
    required this.synced,
    this.updatedAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['source'] = Variable<String>(source);
    map['data'] = Variable<String>(data);
    if (!nullToAbsent || expiresAtMillis != null) {
      map['expires_at_millis'] = Variable<int>(expiresAtMillis);
    }
    map['deleted'] = Variable<bool>(deleted);
    map['synced'] = Variable<bool>(synced);
    if (!nullToAbsent || updatedAtMillis != null) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis);
    }
    return map;
  }

  ReviewSetsCompanion toCompanion(bool nullToAbsent) {
    return ReviewSetsCompanion(
      uuid: Value(uuid),
      source: Value(source),
      data: Value(data),
      expiresAtMillis: expiresAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(expiresAtMillis),
      deleted: Value(deleted),
      synced: Value(synced),
      updatedAtMillis: updatedAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAtMillis),
    );
  }

  factory ReviewSetRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReviewSetRow(
      uuid: serializer.fromJson<String>(json['uuid']),
      source: serializer.fromJson<String>(json['source']),
      data: serializer.fromJson<String>(json['data']),
      expiresAtMillis: serializer.fromJson<int?>(json['expiresAtMillis']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      synced: serializer.fromJson<bool>(json['synced']),
      updatedAtMillis: serializer.fromJson<int?>(json['updatedAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'source': serializer.toJson<String>(source),
      'data': serializer.toJson<String>(data),
      'expiresAtMillis': serializer.toJson<int?>(expiresAtMillis),
      'deleted': serializer.toJson<bool>(deleted),
      'synced': serializer.toJson<bool>(synced),
      'updatedAtMillis': serializer.toJson<int?>(updatedAtMillis),
    };
  }

  ReviewSetRow copyWith({
    String? uuid,
    String? source,
    String? data,
    Value<int?> expiresAtMillis = const Value.absent(),
    bool? deleted,
    bool? synced,
    Value<int?> updatedAtMillis = const Value.absent(),
  }) => ReviewSetRow(
    uuid: uuid ?? this.uuid,
    source: source ?? this.source,
    data: data ?? this.data,
    expiresAtMillis: expiresAtMillis.present
        ? expiresAtMillis.value
        : this.expiresAtMillis,
    deleted: deleted ?? this.deleted,
    synced: synced ?? this.synced,
    updatedAtMillis: updatedAtMillis.present
        ? updatedAtMillis.value
        : this.updatedAtMillis,
  );
  ReviewSetRow copyWithCompanion(ReviewSetsCompanion data) {
    return ReviewSetRow(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      source: data.source.present ? data.source.value : this.source,
      data: data.data.present ? data.data.value : this.data,
      expiresAtMillis: data.expiresAtMillis.present
          ? data.expiresAtMillis.value
          : this.expiresAtMillis,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      synced: data.synced.present ? data.synced.value : this.synced,
      updatedAtMillis: data.updatedAtMillis.present
          ? data.updatedAtMillis.value
          : this.updatedAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReviewSetRow(')
          ..write('uuid: $uuid, ')
          ..write('source: $source, ')
          ..write('data: $data, ')
          ..write('expiresAtMillis: $expiresAtMillis, ')
          ..write('deleted: $deleted, ')
          ..write('synced: $synced, ')
          ..write('updatedAtMillis: $updatedAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uuid,
    source,
    data,
    expiresAtMillis,
    deleted,
    synced,
    updatedAtMillis,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReviewSetRow &&
          other.uuid == this.uuid &&
          other.source == this.source &&
          other.data == this.data &&
          other.expiresAtMillis == this.expiresAtMillis &&
          other.deleted == this.deleted &&
          other.synced == this.synced &&
          other.updatedAtMillis == this.updatedAtMillis);
}

class ReviewSetsCompanion extends UpdateCompanion<ReviewSetRow> {
  final Value<String> uuid;
  final Value<String> source;
  final Value<String> data;
  final Value<int?> expiresAtMillis;
  final Value<bool> deleted;
  final Value<bool> synced;
  final Value<int?> updatedAtMillis;
  final Value<int> rowid;
  const ReviewSetsCompanion({
    this.uuid = const Value.absent(),
    this.source = const Value.absent(),
    this.data = const Value.absent(),
    this.expiresAtMillis = const Value.absent(),
    this.deleted = const Value.absent(),
    this.synced = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReviewSetsCompanion.insert({
    required String uuid,
    required String source,
    this.data = const Value.absent(),
    this.expiresAtMillis = const Value.absent(),
    this.deleted = const Value.absent(),
    this.synced = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       source = Value(source);
  static Insertable<ReviewSetRow> custom({
    Expression<String>? uuid,
    Expression<String>? source,
    Expression<String>? data,
    Expression<int>? expiresAtMillis,
    Expression<bool>? deleted,
    Expression<bool>? synced,
    Expression<int>? updatedAtMillis,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (source != null) 'source': source,
      if (data != null) 'data': data,
      if (expiresAtMillis != null) 'expires_at_millis': expiresAtMillis,
      if (deleted != null) 'deleted': deleted,
      if (synced != null) 'synced': synced,
      if (updatedAtMillis != null) 'updated_at_millis': updatedAtMillis,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReviewSetsCompanion copyWith({
    Value<String>? uuid,
    Value<String>? source,
    Value<String>? data,
    Value<int?>? expiresAtMillis,
    Value<bool>? deleted,
    Value<bool>? synced,
    Value<int?>? updatedAtMillis,
    Value<int>? rowid,
  }) {
    return ReviewSetsCompanion(
      uuid: uuid ?? this.uuid,
      source: source ?? this.source,
      data: data ?? this.data,
      expiresAtMillis: expiresAtMillis ?? this.expiresAtMillis,
      deleted: deleted ?? this.deleted,
      synced: synced ?? this.synced,
      updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (expiresAtMillis.present) {
      map['expires_at_millis'] = Variable<int>(expiresAtMillis.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    if (updatedAtMillis.present) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReviewSetsCompanion(')
          ..write('uuid: $uuid, ')
          ..write('source: $source, ')
          ..write('data: $data, ')
          ..write('expiresAtMillis: $expiresAtMillis, ')
          ..write('deleted: $deleted, ')
          ..write('synced: $synced, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ImportFilesTable extends ImportFiles
    with TableInfo<$ImportFilesTable, ImportFileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ImportFilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _filenameMeta = const VerificationMeta(
    'filename',
  );
  @override
  late final GeneratedColumn<String> filename = GeneratedColumn<String>(
    'filename',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _formatMeta = const VerificationMeta('format');
  @override
  late final GeneratedColumn<String> format = GeneratedColumn<String>(
    'format',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sha256Meta = const VerificationMeta('sha256');
  @override
  late final GeneratedColumn<String> sha256 = GeneratedColumn<String>(
    'sha256',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _byteSizeMeta = const VerificationMeta(
    'byteSize',
  );
  @override
  late final GeneratedColumn<int> byteSize = GeneratedColumn<int>(
    'byte_size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _headersMeta = const VerificationMeta(
    'headers',
  );
  @override
  late final GeneratedColumn<String> headers = GeneratedColumn<String>(
    'headers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _deviceMeta = const VerificationMeta('device');
  @override
  late final GeneratedColumn<String> device = GeneratedColumn<String>(
    'device',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _importedAtMillisMeta = const VerificationMeta(
    'importedAtMillis',
  );
  @override
  late final GeneratedColumn<int> importedAtMillis = GeneratedColumn<int>(
    'imported_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _countsMeta = const VerificationMeta('counts');
  @override
  late final GeneratedColumn<String> counts = GeneratedColumn<String>(
    'counts',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtMillisMeta = const VerificationMeta(
    'updatedAtMillis',
  );
  @override
  late final GeneratedColumn<int> updatedAtMillis = GeneratedColumn<int>(
    'updated_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    filename,
    format,
    sha256,
    byteSize,
    headers,
    device,
    importedAtMillis,
    counts,
    deleted,
    synced,
    updatedAtMillis,
    operation,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'import_files';
  @override
  VerificationContext validateIntegrity(
    Insertable<ImportFileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('filename')) {
      context.handle(
        _filenameMeta,
        filename.isAcceptableOrUnknown(data['filename']!, _filenameMeta),
      );
    } else if (isInserting) {
      context.missing(_filenameMeta);
    }
    if (data.containsKey('format')) {
      context.handle(
        _formatMeta,
        format.isAcceptableOrUnknown(data['format']!, _formatMeta),
      );
    } else if (isInserting) {
      context.missing(_formatMeta);
    }
    if (data.containsKey('sha256')) {
      context.handle(
        _sha256Meta,
        sha256.isAcceptableOrUnknown(data['sha256']!, _sha256Meta),
      );
    } else if (isInserting) {
      context.missing(_sha256Meta);
    }
    if (data.containsKey('byte_size')) {
      context.handle(
        _byteSizeMeta,
        byteSize.isAcceptableOrUnknown(data['byte_size']!, _byteSizeMeta),
      );
    } else if (isInserting) {
      context.missing(_byteSizeMeta);
    }
    if (data.containsKey('headers')) {
      context.handle(
        _headersMeta,
        headers.isAcceptableOrUnknown(data['headers']!, _headersMeta),
      );
    }
    if (data.containsKey('device')) {
      context.handle(
        _deviceMeta,
        device.isAcceptableOrUnknown(data['device']!, _deviceMeta),
      );
    }
    if (data.containsKey('imported_at_millis')) {
      context.handle(
        _importedAtMillisMeta,
        importedAtMillis.isAcceptableOrUnknown(
          data['imported_at_millis']!,
          _importedAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_importedAtMillisMeta);
    }
    if (data.containsKey('counts')) {
      context.handle(
        _countsMeta,
        counts.isAcceptableOrUnknown(data['counts']!, _countsMeta),
      );
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    if (data.containsKey('updated_at_millis')) {
      context.handle(
        _updatedAtMillisMeta,
        updatedAtMillis.isAcceptableOrUnknown(
          data['updated_at_millis']!,
          _updatedAtMillisMeta,
        ),
      );
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  ImportFileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ImportFileRow(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      filename: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}filename'],
      )!,
      format: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}format'],
      )!,
      sha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sha256'],
      )!,
      byteSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}byte_size'],
      )!,
      headers: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}headers'],
      )!,
      device: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device'],
      ),
      importedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}imported_at_millis'],
      )!,
      counts: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}counts'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
      updatedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_millis'],
      ),
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      ),
    );
  }

  @override
  $ImportFilesTable createAlias(String alias) {
    return $ImportFilesTable(attachedDatabase, alias);
  }
}

class ImportFileRow extends DataClass implements Insertable<ImportFileRow> {
  /// Random: the same file imported twice is two imports.
  final String uuid;

  /// As the platform reported it — a label, never evidence of the format
  /// (imports.md §8).
  final String filename;

  /// `adif`.
  final String format;

  /// Of the whole file.
  final String sha256;
  final int byteSize;

  /// JSON: the header fields, names lowercased.
  final String headers;

  /// The importing device's `peerDeviceId`.
  final String? device;

  /// App clock — a date the operator reads (time.md §1).
  final int importedAtMillis;

  /// JSON: how the file's rows were sorted, and how many were imported once
  /// the operator confirmed.
  final String counts;
  final bool deleted;
  final bool synced;
  final int? updatedAtMillis;

  /// The operation the file was imported into; null for one imported into
  /// the log as a whole. Purging that operation deletes the file too
  /// (imports.md §1). Last, where adding it to an older table puts it.
  final String? operation;
  const ImportFileRow({
    required this.uuid,
    required this.filename,
    required this.format,
    required this.sha256,
    required this.byteSize,
    required this.headers,
    this.device,
    required this.importedAtMillis,
    required this.counts,
    required this.deleted,
    required this.synced,
    this.updatedAtMillis,
    this.operation,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['filename'] = Variable<String>(filename);
    map['format'] = Variable<String>(format);
    map['sha256'] = Variable<String>(sha256);
    map['byte_size'] = Variable<int>(byteSize);
    map['headers'] = Variable<String>(headers);
    if (!nullToAbsent || device != null) {
      map['device'] = Variable<String>(device);
    }
    map['imported_at_millis'] = Variable<int>(importedAtMillis);
    map['counts'] = Variable<String>(counts);
    map['deleted'] = Variable<bool>(deleted);
    map['synced'] = Variable<bool>(synced);
    if (!nullToAbsent || updatedAtMillis != null) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis);
    }
    if (!nullToAbsent || operation != null) {
      map['operation'] = Variable<String>(operation);
    }
    return map;
  }

  ImportFilesCompanion toCompanion(bool nullToAbsent) {
    return ImportFilesCompanion(
      uuid: Value(uuid),
      filename: Value(filename),
      format: Value(format),
      sha256: Value(sha256),
      byteSize: Value(byteSize),
      headers: Value(headers),
      device: device == null && nullToAbsent
          ? const Value.absent()
          : Value(device),
      importedAtMillis: Value(importedAtMillis),
      counts: Value(counts),
      deleted: Value(deleted),
      synced: Value(synced),
      updatedAtMillis: updatedAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAtMillis),
      operation: operation == null && nullToAbsent
          ? const Value.absent()
          : Value(operation),
    );
  }

  factory ImportFileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ImportFileRow(
      uuid: serializer.fromJson<String>(json['uuid']),
      filename: serializer.fromJson<String>(json['filename']),
      format: serializer.fromJson<String>(json['format']),
      sha256: serializer.fromJson<String>(json['sha256']),
      byteSize: serializer.fromJson<int>(json['byteSize']),
      headers: serializer.fromJson<String>(json['headers']),
      device: serializer.fromJson<String?>(json['device']),
      importedAtMillis: serializer.fromJson<int>(json['importedAtMillis']),
      counts: serializer.fromJson<String>(json['counts']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      synced: serializer.fromJson<bool>(json['synced']),
      updatedAtMillis: serializer.fromJson<int?>(json['updatedAtMillis']),
      operation: serializer.fromJson<String?>(json['operation']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'filename': serializer.toJson<String>(filename),
      'format': serializer.toJson<String>(format),
      'sha256': serializer.toJson<String>(sha256),
      'byteSize': serializer.toJson<int>(byteSize),
      'headers': serializer.toJson<String>(headers),
      'device': serializer.toJson<String?>(device),
      'importedAtMillis': serializer.toJson<int>(importedAtMillis),
      'counts': serializer.toJson<String>(counts),
      'deleted': serializer.toJson<bool>(deleted),
      'synced': serializer.toJson<bool>(synced),
      'updatedAtMillis': serializer.toJson<int?>(updatedAtMillis),
      'operation': serializer.toJson<String?>(operation),
    };
  }

  ImportFileRow copyWith({
    String? uuid,
    String? filename,
    String? format,
    String? sha256,
    int? byteSize,
    String? headers,
    Value<String?> device = const Value.absent(),
    int? importedAtMillis,
    String? counts,
    bool? deleted,
    bool? synced,
    Value<int?> updatedAtMillis = const Value.absent(),
    Value<String?> operation = const Value.absent(),
  }) => ImportFileRow(
    uuid: uuid ?? this.uuid,
    filename: filename ?? this.filename,
    format: format ?? this.format,
    sha256: sha256 ?? this.sha256,
    byteSize: byteSize ?? this.byteSize,
    headers: headers ?? this.headers,
    device: device.present ? device.value : this.device,
    importedAtMillis: importedAtMillis ?? this.importedAtMillis,
    counts: counts ?? this.counts,
    deleted: deleted ?? this.deleted,
    synced: synced ?? this.synced,
    updatedAtMillis: updatedAtMillis.present
        ? updatedAtMillis.value
        : this.updatedAtMillis,
    operation: operation.present ? operation.value : this.operation,
  );
  ImportFileRow copyWithCompanion(ImportFilesCompanion data) {
    return ImportFileRow(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      filename: data.filename.present ? data.filename.value : this.filename,
      format: data.format.present ? data.format.value : this.format,
      sha256: data.sha256.present ? data.sha256.value : this.sha256,
      byteSize: data.byteSize.present ? data.byteSize.value : this.byteSize,
      headers: data.headers.present ? data.headers.value : this.headers,
      device: data.device.present ? data.device.value : this.device,
      importedAtMillis: data.importedAtMillis.present
          ? data.importedAtMillis.value
          : this.importedAtMillis,
      counts: data.counts.present ? data.counts.value : this.counts,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      synced: data.synced.present ? data.synced.value : this.synced,
      updatedAtMillis: data.updatedAtMillis.present
          ? data.updatedAtMillis.value
          : this.updatedAtMillis,
      operation: data.operation.present ? data.operation.value : this.operation,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ImportFileRow(')
          ..write('uuid: $uuid, ')
          ..write('filename: $filename, ')
          ..write('format: $format, ')
          ..write('sha256: $sha256, ')
          ..write('byteSize: $byteSize, ')
          ..write('headers: $headers, ')
          ..write('device: $device, ')
          ..write('importedAtMillis: $importedAtMillis, ')
          ..write('counts: $counts, ')
          ..write('deleted: $deleted, ')
          ..write('synced: $synced, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('operation: $operation')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uuid,
    filename,
    format,
    sha256,
    byteSize,
    headers,
    device,
    importedAtMillis,
    counts,
    deleted,
    synced,
    updatedAtMillis,
    operation,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImportFileRow &&
          other.uuid == this.uuid &&
          other.filename == this.filename &&
          other.format == this.format &&
          other.sha256 == this.sha256 &&
          other.byteSize == this.byteSize &&
          other.headers == this.headers &&
          other.device == this.device &&
          other.importedAtMillis == this.importedAtMillis &&
          other.counts == this.counts &&
          other.deleted == this.deleted &&
          other.synced == this.synced &&
          other.updatedAtMillis == this.updatedAtMillis &&
          other.operation == this.operation);
}

class ImportFilesCompanion extends UpdateCompanion<ImportFileRow> {
  final Value<String> uuid;
  final Value<String> filename;
  final Value<String> format;
  final Value<String> sha256;
  final Value<int> byteSize;
  final Value<String> headers;
  final Value<String?> device;
  final Value<int> importedAtMillis;
  final Value<String> counts;
  final Value<bool> deleted;
  final Value<bool> synced;
  final Value<int?> updatedAtMillis;
  final Value<String?> operation;
  final Value<int> rowid;
  const ImportFilesCompanion({
    this.uuid = const Value.absent(),
    this.filename = const Value.absent(),
    this.format = const Value.absent(),
    this.sha256 = const Value.absent(),
    this.byteSize = const Value.absent(),
    this.headers = const Value.absent(),
    this.device = const Value.absent(),
    this.importedAtMillis = const Value.absent(),
    this.counts = const Value.absent(),
    this.deleted = const Value.absent(),
    this.synced = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.operation = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ImportFilesCompanion.insert({
    required String uuid,
    required String filename,
    required String format,
    required String sha256,
    required int byteSize,
    this.headers = const Value.absent(),
    this.device = const Value.absent(),
    required int importedAtMillis,
    this.counts = const Value.absent(),
    this.deleted = const Value.absent(),
    this.synced = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.operation = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       filename = Value(filename),
       format = Value(format),
       sha256 = Value(sha256),
       byteSize = Value(byteSize),
       importedAtMillis = Value(importedAtMillis);
  static Insertable<ImportFileRow> custom({
    Expression<String>? uuid,
    Expression<String>? filename,
    Expression<String>? format,
    Expression<String>? sha256,
    Expression<int>? byteSize,
    Expression<String>? headers,
    Expression<String>? device,
    Expression<int>? importedAtMillis,
    Expression<String>? counts,
    Expression<bool>? deleted,
    Expression<bool>? synced,
    Expression<int>? updatedAtMillis,
    Expression<String>? operation,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (filename != null) 'filename': filename,
      if (format != null) 'format': format,
      if (sha256 != null) 'sha256': sha256,
      if (byteSize != null) 'byte_size': byteSize,
      if (headers != null) 'headers': headers,
      if (device != null) 'device': device,
      if (importedAtMillis != null) 'imported_at_millis': importedAtMillis,
      if (counts != null) 'counts': counts,
      if (deleted != null) 'deleted': deleted,
      if (synced != null) 'synced': synced,
      if (updatedAtMillis != null) 'updated_at_millis': updatedAtMillis,
      if (operation != null) 'operation': operation,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ImportFilesCompanion copyWith({
    Value<String>? uuid,
    Value<String>? filename,
    Value<String>? format,
    Value<String>? sha256,
    Value<int>? byteSize,
    Value<String>? headers,
    Value<String?>? device,
    Value<int>? importedAtMillis,
    Value<String>? counts,
    Value<bool>? deleted,
    Value<bool>? synced,
    Value<int?>? updatedAtMillis,
    Value<String?>? operation,
    Value<int>? rowid,
  }) {
    return ImportFilesCompanion(
      uuid: uuid ?? this.uuid,
      filename: filename ?? this.filename,
      format: format ?? this.format,
      sha256: sha256 ?? this.sha256,
      byteSize: byteSize ?? this.byteSize,
      headers: headers ?? this.headers,
      device: device ?? this.device,
      importedAtMillis: importedAtMillis ?? this.importedAtMillis,
      counts: counts ?? this.counts,
      deleted: deleted ?? this.deleted,
      synced: synced ?? this.synced,
      updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
      operation: operation ?? this.operation,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (filename.present) {
      map['filename'] = Variable<String>(filename.value);
    }
    if (format.present) {
      map['format'] = Variable<String>(format.value);
    }
    if (sha256.present) {
      map['sha256'] = Variable<String>(sha256.value);
    }
    if (byteSize.present) {
      map['byte_size'] = Variable<int>(byteSize.value);
    }
    if (headers.present) {
      map['headers'] = Variable<String>(headers.value);
    }
    if (device.present) {
      map['device'] = Variable<String>(device.value);
    }
    if (importedAtMillis.present) {
      map['imported_at_millis'] = Variable<int>(importedAtMillis.value);
    }
    if (counts.present) {
      map['counts'] = Variable<String>(counts.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    if (updatedAtMillis.present) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ImportFilesCompanion(')
          ..write('uuid: $uuid, ')
          ..write('filename: $filename, ')
          ..write('format: $format, ')
          ..write('sha256: $sha256, ')
          ..write('byteSize: $byteSize, ')
          ..write('headers: $headers, ')
          ..write('device: $device, ')
          ..write('importedAtMillis: $importedAtMillis, ')
          ..write('counts: $counts, ')
          ..write('deleted: $deleted, ')
          ..write('synced: $synced, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('operation: $operation, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PendingImportCopiesTable extends PendingImportCopies
    with TableInfo<$PendingImportCopiesTable, PendingImportCopyRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PendingImportCopiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sha256Meta = const VerificationMeta('sha256');
  @override
  late final GeneratedColumn<String> sha256 = GeneratedColumn<String>(
    'sha256',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gzipMeta = const VerificationMeta('gzip');
  @override
  late final GeneratedColumn<Uint8List> gzip = GeneratedColumn<Uint8List>(
    'gzip',
    aliasedName,
    false,
    type: DriftSqlType.blob,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMillisMeta = const VerificationMeta(
    'createdAtMillis',
  );
  @override
  late final GeneratedColumn<int> createdAtMillis = GeneratedColumn<int>(
    'created_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [sha256, gzip, createdAtMillis];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pending_import_copies';
  @override
  VerificationContext validateIntegrity(
    Insertable<PendingImportCopyRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sha256')) {
      context.handle(
        _sha256Meta,
        sha256.isAcceptableOrUnknown(data['sha256']!, _sha256Meta),
      );
    } else if (isInserting) {
      context.missing(_sha256Meta);
    }
    if (data.containsKey('gzip')) {
      context.handle(
        _gzipMeta,
        gzip.isAcceptableOrUnknown(data['gzip']!, _gzipMeta),
      );
    } else if (isInserting) {
      context.missing(_gzipMeta);
    }
    if (data.containsKey('created_at_millis')) {
      context.handle(
        _createdAtMillisMeta,
        createdAtMillis.isAcceptableOrUnknown(
          data['created_at_millis']!,
          _createdAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtMillisMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sha256};
  @override
  PendingImportCopyRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PendingImportCopyRow(
      sha256: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sha256'],
      )!,
      gzip: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}gzip'],
      )!,
      createdAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_millis'],
      )!,
    );
  }

  @override
  $PendingImportCopiesTable createAlias(String alias) {
    return $PendingImportCopiesTable(attachedDatabase, alias);
  }
}

class PendingImportCopyRow extends DataClass
    implements Insertable<PendingImportCopyRow> {
  final String sha256;
  final Uint8List gzip;
  final int createdAtMillis;
  const PendingImportCopyRow({
    required this.sha256,
    required this.gzip,
    required this.createdAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sha256'] = Variable<String>(sha256);
    map['gzip'] = Variable<Uint8List>(gzip);
    map['created_at_millis'] = Variable<int>(createdAtMillis);
    return map;
  }

  PendingImportCopiesCompanion toCompanion(bool nullToAbsent) {
    return PendingImportCopiesCompanion(
      sha256: Value(sha256),
      gzip: Value(gzip),
      createdAtMillis: Value(createdAtMillis),
    );
  }

  factory PendingImportCopyRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PendingImportCopyRow(
      sha256: serializer.fromJson<String>(json['sha256']),
      gzip: serializer.fromJson<Uint8List>(json['gzip']),
      createdAtMillis: serializer.fromJson<int>(json['createdAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sha256': serializer.toJson<String>(sha256),
      'gzip': serializer.toJson<Uint8List>(gzip),
      'createdAtMillis': serializer.toJson<int>(createdAtMillis),
    };
  }

  PendingImportCopyRow copyWith({
    String? sha256,
    Uint8List? gzip,
    int? createdAtMillis,
  }) => PendingImportCopyRow(
    sha256: sha256 ?? this.sha256,
    gzip: gzip ?? this.gzip,
    createdAtMillis: createdAtMillis ?? this.createdAtMillis,
  );
  PendingImportCopyRow copyWithCompanion(PendingImportCopiesCompanion data) {
    return PendingImportCopyRow(
      sha256: data.sha256.present ? data.sha256.value : this.sha256,
      gzip: data.gzip.present ? data.gzip.value : this.gzip,
      createdAtMillis: data.createdAtMillis.present
          ? data.createdAtMillis.value
          : this.createdAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PendingImportCopyRow(')
          ..write('sha256: $sha256, ')
          ..write('gzip: $gzip, ')
          ..write('createdAtMillis: $createdAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(sha256, $driftBlobEquality.hash(gzip), createdAtMillis);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PendingImportCopyRow &&
          other.sha256 == this.sha256 &&
          $driftBlobEquality.equals(other.gzip, this.gzip) &&
          other.createdAtMillis == this.createdAtMillis);
}

class PendingImportCopiesCompanion
    extends UpdateCompanion<PendingImportCopyRow> {
  final Value<String> sha256;
  final Value<Uint8List> gzip;
  final Value<int> createdAtMillis;
  final Value<int> rowid;
  const PendingImportCopiesCompanion({
    this.sha256 = const Value.absent(),
    this.gzip = const Value.absent(),
    this.createdAtMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PendingImportCopiesCompanion.insert({
    required String sha256,
    required Uint8List gzip,
    required int createdAtMillis,
    this.rowid = const Value.absent(),
  }) : sha256 = Value(sha256),
       gzip = Value(gzip),
       createdAtMillis = Value(createdAtMillis);
  static Insertable<PendingImportCopyRow> custom({
    Expression<String>? sha256,
    Expression<Uint8List>? gzip,
    Expression<int>? createdAtMillis,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (sha256 != null) 'sha256': sha256,
      if (gzip != null) 'gzip': gzip,
      if (createdAtMillis != null) 'created_at_millis': createdAtMillis,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PendingImportCopiesCompanion copyWith({
    Value<String>? sha256,
    Value<Uint8List>? gzip,
    Value<int>? createdAtMillis,
    Value<int>? rowid,
  }) {
    return PendingImportCopiesCompanion(
      sha256: sha256 ?? this.sha256,
      gzip: gzip ?? this.gzip,
      createdAtMillis: createdAtMillis ?? this.createdAtMillis,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sha256.present) {
      map['sha256'] = Variable<String>(sha256.value);
    }
    if (gzip.present) {
      map['gzip'] = Variable<Uint8List>(gzip.value);
    }
    if (createdAtMillis.present) {
      map['created_at_millis'] = Variable<int>(createdAtMillis.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PendingImportCopiesCompanion(')
          ..write('sha256: $sha256, ')
          ..write('gzip: $gzip, ')
          ..write('createdAtMillis: $createdAtMillis, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExternalIdsTable extends ExternalIds
    with TableInfo<$ExternalIdsTable, ExternalIdRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExternalIdsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _serviceMeta = const VerificationMeta(
    'service',
  );
  @override
  late final GeneratedColumn<String> service = GeneratedColumn<String>(
    'service',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _externalIdMeta = const VerificationMeta(
    'externalId',
  );
  @override
  late final GeneratedColumn<String> externalId = GeneratedColumn<String>(
    'external_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qsoMeta = const VerificationMeta('qso');
  @override
  late final GeneratedColumn<String> qso = GeneratedColumn<String>(
    'qso',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordKeyMeta = const VerificationMeta(
    'recordKey',
  );
  @override
  late final GeneratedColumn<String> recordKey = GeneratedColumn<String>(
    'record_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [service, externalId, qso, recordKey];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'external_ids';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExternalIdRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('service')) {
      context.handle(
        _serviceMeta,
        service.isAcceptableOrUnknown(data['service']!, _serviceMeta),
      );
    } else if (isInserting) {
      context.missing(_serviceMeta);
    }
    if (data.containsKey('external_id')) {
      context.handle(
        _externalIdMeta,
        externalId.isAcceptableOrUnknown(data['external_id']!, _externalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_externalIdMeta);
    }
    if (data.containsKey('qso')) {
      context.handle(
        _qsoMeta,
        qso.isAcceptableOrUnknown(data['qso']!, _qsoMeta),
      );
    } else if (isInserting) {
      context.missing(_qsoMeta);
    }
    if (data.containsKey('record_key')) {
      context.handle(
        _recordKeyMeta,
        recordKey.isAcceptableOrUnknown(data['record_key']!, _recordKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_recordKeyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {service, externalId, qso, recordKey};
  @override
  ExternalIdRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExternalIdRow(
      service: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}service'],
      )!,
      externalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}external_id'],
      )!,
      qso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}qso'],
      )!,
      recordKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}record_key'],
      )!,
    );
  }

  @override
  $ExternalIdsTable createAlias(String alias) {
    return $ExternalIdsTable(attachedDatabase, alias);
  }
}

class ExternalIdRow extends DataClass implements Insertable<ExternalIdRow> {
  final String service;
  final String externalId;
  final String qso;
  final String recordKey;
  const ExternalIdRow({
    required this.service,
    required this.externalId,
    required this.qso,
    required this.recordKey,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['service'] = Variable<String>(service);
    map['external_id'] = Variable<String>(externalId);
    map['qso'] = Variable<String>(qso);
    map['record_key'] = Variable<String>(recordKey);
    return map;
  }

  ExternalIdsCompanion toCompanion(bool nullToAbsent) {
    return ExternalIdsCompanion(
      service: Value(service),
      externalId: Value(externalId),
      qso: Value(qso),
      recordKey: Value(recordKey),
    );
  }

  factory ExternalIdRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExternalIdRow(
      service: serializer.fromJson<String>(json['service']),
      externalId: serializer.fromJson<String>(json['externalId']),
      qso: serializer.fromJson<String>(json['qso']),
      recordKey: serializer.fromJson<String>(json['recordKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'service': serializer.toJson<String>(service),
      'externalId': serializer.toJson<String>(externalId),
      'qso': serializer.toJson<String>(qso),
      'recordKey': serializer.toJson<String>(recordKey),
    };
  }

  ExternalIdRow copyWith({
    String? service,
    String? externalId,
    String? qso,
    String? recordKey,
  }) => ExternalIdRow(
    service: service ?? this.service,
    externalId: externalId ?? this.externalId,
    qso: qso ?? this.qso,
    recordKey: recordKey ?? this.recordKey,
  );
  ExternalIdRow copyWithCompanion(ExternalIdsCompanion data) {
    return ExternalIdRow(
      service: data.service.present ? data.service.value : this.service,
      externalId: data.externalId.present
          ? data.externalId.value
          : this.externalId,
      qso: data.qso.present ? data.qso.value : this.qso,
      recordKey: data.recordKey.present ? data.recordKey.value : this.recordKey,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExternalIdRow(')
          ..write('service: $service, ')
          ..write('externalId: $externalId, ')
          ..write('qso: $qso, ')
          ..write('recordKey: $recordKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(service, externalId, qso, recordKey);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExternalIdRow &&
          other.service == this.service &&
          other.externalId == this.externalId &&
          other.qso == this.qso &&
          other.recordKey == this.recordKey);
}

class ExternalIdsCompanion extends UpdateCompanion<ExternalIdRow> {
  final Value<String> service;
  final Value<String> externalId;
  final Value<String> qso;
  final Value<String> recordKey;
  final Value<int> rowid;
  const ExternalIdsCompanion({
    this.service = const Value.absent(),
    this.externalId = const Value.absent(),
    this.qso = const Value.absent(),
    this.recordKey = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExternalIdsCompanion.insert({
    required String service,
    required String externalId,
    required String qso,
    required String recordKey,
    this.rowid = const Value.absent(),
  }) : service = Value(service),
       externalId = Value(externalId),
       qso = Value(qso),
       recordKey = Value(recordKey);
  static Insertable<ExternalIdRow> custom({
    Expression<String>? service,
    Expression<String>? externalId,
    Expression<String>? qso,
    Expression<String>? recordKey,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (service != null) 'service': service,
      if (externalId != null) 'external_id': externalId,
      if (qso != null) 'qso': qso,
      if (recordKey != null) 'record_key': recordKey,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExternalIdsCompanion copyWith({
    Value<String>? service,
    Value<String>? externalId,
    Value<String>? qso,
    Value<String>? recordKey,
    Value<int>? rowid,
  }) {
    return ExternalIdsCompanion(
      service: service ?? this.service,
      externalId: externalId ?? this.externalId,
      qso: qso ?? this.qso,
      recordKey: recordKey ?? this.recordKey,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (service.present) {
      map['service'] = Variable<String>(service.value);
    }
    if (externalId.present) {
      map['external_id'] = Variable<String>(externalId.value);
    }
    if (qso.present) {
      map['qso'] = Variable<String>(qso.value);
    }
    if (recordKey.present) {
      map['record_key'] = Variable<String>(recordKey.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExternalIdsCompanion(')
          ..write('service: $service, ')
          ..write('externalId: $externalId, ')
          ..write('qso: $qso, ')
          ..write('recordKey: $recordKey, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SharedOperationsTable extends SharedOperations
    with TableInfo<$SharedOperationsTable, SharedOperationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SharedOperationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<String> level = GeneratedColumn<String>(
    'level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _removedMeta = const VerificationMeta(
    'removed',
  );
  @override
  late final GeneratedColumn<bool> removed = GeneratedColumn<bool>(
    'removed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("removed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ownerTagMeta = const VerificationMeta(
    'ownerTag',
  );
  @override
  late final GeneratedColumn<String> ownerTag = GeneratedColumn<String>(
    'owner_tag',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ownerCallMeta = const VerificationMeta(
    'ownerCall',
  );
  @override
  late final GeneratedColumn<String> ownerCall = GeneratedColumn<String>(
    'owner_call',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pendingSharingMeta = const VerificationMeta(
    'pendingSharing',
  );
  @override
  late final GeneratedColumn<String> pendingSharing = GeneratedColumn<String>(
    'pending_sharing',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _learnedFromMeta = const VerificationMeta(
    'learnedFrom',
  );
  @override
  late final GeneratedColumn<String> learnedFrom = GeneratedColumn<String>(
    'learned_from',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unknownToLofiSinceMillisMeta =
      const VerificationMeta('unknownToLofiSinceMillis');
  @override
  late final GeneratedColumn<int> unknownToLofiSinceMillis =
      GeneratedColumn<int>(
        'unknown_to_lofi_since_millis',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _copyMeta = const VerificationMeta('copy');
  @override
  late final GeneratedColumn<String> copy = GeneratedColumn<String>(
    'copy',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    role,
    level,
    status,
    removed,
    state,
    ownerTag,
    ownerCall,
    code,
    pendingSharing,
    learnedFrom,
    unknownToLofiSinceMillis,
    copy,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shared_operations';
  @override
  VerificationContext validateIntegrity(
    Insertable<SharedOperationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('removed')) {
      context.handle(
        _removedMeta,
        removed.isAcceptableOrUnknown(data['removed']!, _removedMeta),
      );
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('owner_tag')) {
      context.handle(
        _ownerTagMeta,
        ownerTag.isAcceptableOrUnknown(data['owner_tag']!, _ownerTagMeta),
      );
    }
    if (data.containsKey('owner_call')) {
      context.handle(
        _ownerCallMeta,
        ownerCall.isAcceptableOrUnknown(data['owner_call']!, _ownerCallMeta),
      );
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    }
    if (data.containsKey('pending_sharing')) {
      context.handle(
        _pendingSharingMeta,
        pendingSharing.isAcceptableOrUnknown(
          data['pending_sharing']!,
          _pendingSharingMeta,
        ),
      );
    }
    if (data.containsKey('learned_from')) {
      context.handle(
        _learnedFromMeta,
        learnedFrom.isAcceptableOrUnknown(
          data['learned_from']!,
          _learnedFromMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_learnedFromMeta);
    }
    if (data.containsKey('unknown_to_lofi_since_millis')) {
      context.handle(
        _unknownToLofiSinceMillisMeta,
        unknownToLofiSinceMillis.isAcceptableOrUnknown(
          data['unknown_to_lofi_since_millis']!,
          _unknownToLofiSinceMillisMeta,
        ),
      );
    }
    if (data.containsKey('copy')) {
      context.handle(
        _copyMeta,
        copy.isAcceptableOrUnknown(data['copy']!, _copyMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  SharedOperationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SharedOperationRow(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}level'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      ),
      removed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}removed'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      ownerTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_tag'],
      ),
      ownerCall: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_call'],
      ),
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      ),
      pendingSharing: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pending_sharing'],
      ),
      learnedFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}learned_from'],
      )!,
      unknownToLofiSinceMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unknown_to_lofi_since_millis'],
      ),
      copy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}copy'],
      ),
    );
  }

  @override
  $SharedOperationsTable createAlias(String alias) {
    return $SharedOperationsTable(attachedDatabase, alias);
  }
}

class SharedOperationRow extends DataClass
    implements Insertable<SharedOperationRow> {
  final String uuid;

  /// `owner` or `member`.
  final String role;
  final String? level;
  final String? status;
  final bool removed;

  /// `shared` or `ended`.
  final String state;
  final String? ownerTag;
  final String? ownerCall;
  final String? code;

  /// On the owner's devices, the sharing change made here that LoFi has not
  /// taken yet, as JSON: `{"call": "start" | "rotate" | "autoAdmit", "at":
  /// millis, "autoAdmitAt": millis}`, the code being [code]; `autoAdmitAt`
  /// is when auto-admit was switched beside a start or a rotation, and
  /// absent otherwise (`pendingSharingOf`). Null once LoFi holds it.
  final String? pendingSharing;

  /// `lofi` or `peer`.
  final String learnedFrom;
  final int? unknownToLofiSinceMillis;

  /// `eligible`, `taken` or `declined`; null when no copy is on offer.
  final String? copy;
  const SharedOperationRow({
    required this.uuid,
    required this.role,
    this.level,
    this.status,
    required this.removed,
    required this.state,
    this.ownerTag,
    this.ownerCall,
    this.code,
    this.pendingSharing,
    required this.learnedFrom,
    this.unknownToLofiSinceMillis,
    this.copy,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['role'] = Variable<String>(role);
    if (!nullToAbsent || level != null) {
      map['level'] = Variable<String>(level);
    }
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<String>(status);
    }
    map['removed'] = Variable<bool>(removed);
    map['state'] = Variable<String>(state);
    if (!nullToAbsent || ownerTag != null) {
      map['owner_tag'] = Variable<String>(ownerTag);
    }
    if (!nullToAbsent || ownerCall != null) {
      map['owner_call'] = Variable<String>(ownerCall);
    }
    if (!nullToAbsent || code != null) {
      map['code'] = Variable<String>(code);
    }
    if (!nullToAbsent || pendingSharing != null) {
      map['pending_sharing'] = Variable<String>(pendingSharing);
    }
    map['learned_from'] = Variable<String>(learnedFrom);
    if (!nullToAbsent || unknownToLofiSinceMillis != null) {
      map['unknown_to_lofi_since_millis'] = Variable<int>(
        unknownToLofiSinceMillis,
      );
    }
    if (!nullToAbsent || copy != null) {
      map['copy'] = Variable<String>(copy);
    }
    return map;
  }

  SharedOperationsCompanion toCompanion(bool nullToAbsent) {
    return SharedOperationsCompanion(
      uuid: Value(uuid),
      role: Value(role),
      level: level == null && nullToAbsent
          ? const Value.absent()
          : Value(level),
      status: status == null && nullToAbsent
          ? const Value.absent()
          : Value(status),
      removed: Value(removed),
      state: Value(state),
      ownerTag: ownerTag == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerTag),
      ownerCall: ownerCall == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerCall),
      code: code == null && nullToAbsent ? const Value.absent() : Value(code),
      pendingSharing: pendingSharing == null && nullToAbsent
          ? const Value.absent()
          : Value(pendingSharing),
      learnedFrom: Value(learnedFrom),
      unknownToLofiSinceMillis: unknownToLofiSinceMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(unknownToLofiSinceMillis),
      copy: copy == null && nullToAbsent ? const Value.absent() : Value(copy),
    );
  }

  factory SharedOperationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SharedOperationRow(
      uuid: serializer.fromJson<String>(json['uuid']),
      role: serializer.fromJson<String>(json['role']),
      level: serializer.fromJson<String?>(json['level']),
      status: serializer.fromJson<String?>(json['status']),
      removed: serializer.fromJson<bool>(json['removed']),
      state: serializer.fromJson<String>(json['state']),
      ownerTag: serializer.fromJson<String?>(json['ownerTag']),
      ownerCall: serializer.fromJson<String?>(json['ownerCall']),
      code: serializer.fromJson<String?>(json['code']),
      pendingSharing: serializer.fromJson<String?>(json['pendingSharing']),
      learnedFrom: serializer.fromJson<String>(json['learnedFrom']),
      unknownToLofiSinceMillis: serializer.fromJson<int?>(
        json['unknownToLofiSinceMillis'],
      ),
      copy: serializer.fromJson<String?>(json['copy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'role': serializer.toJson<String>(role),
      'level': serializer.toJson<String?>(level),
      'status': serializer.toJson<String?>(status),
      'removed': serializer.toJson<bool>(removed),
      'state': serializer.toJson<String>(state),
      'ownerTag': serializer.toJson<String?>(ownerTag),
      'ownerCall': serializer.toJson<String?>(ownerCall),
      'code': serializer.toJson<String?>(code),
      'pendingSharing': serializer.toJson<String?>(pendingSharing),
      'learnedFrom': serializer.toJson<String>(learnedFrom),
      'unknownToLofiSinceMillis': serializer.toJson<int?>(
        unknownToLofiSinceMillis,
      ),
      'copy': serializer.toJson<String?>(copy),
    };
  }

  SharedOperationRow copyWith({
    String? uuid,
    String? role,
    Value<String?> level = const Value.absent(),
    Value<String?> status = const Value.absent(),
    bool? removed,
    String? state,
    Value<String?> ownerTag = const Value.absent(),
    Value<String?> ownerCall = const Value.absent(),
    Value<String?> code = const Value.absent(),
    Value<String?> pendingSharing = const Value.absent(),
    String? learnedFrom,
    Value<int?> unknownToLofiSinceMillis = const Value.absent(),
    Value<String?> copy = const Value.absent(),
  }) => SharedOperationRow(
    uuid: uuid ?? this.uuid,
    role: role ?? this.role,
    level: level.present ? level.value : this.level,
    status: status.present ? status.value : this.status,
    removed: removed ?? this.removed,
    state: state ?? this.state,
    ownerTag: ownerTag.present ? ownerTag.value : this.ownerTag,
    ownerCall: ownerCall.present ? ownerCall.value : this.ownerCall,
    code: code.present ? code.value : this.code,
    pendingSharing: pendingSharing.present
        ? pendingSharing.value
        : this.pendingSharing,
    learnedFrom: learnedFrom ?? this.learnedFrom,
    unknownToLofiSinceMillis: unknownToLofiSinceMillis.present
        ? unknownToLofiSinceMillis.value
        : this.unknownToLofiSinceMillis,
    copy: copy.present ? copy.value : this.copy,
  );
  SharedOperationRow copyWithCompanion(SharedOperationsCompanion data) {
    return SharedOperationRow(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      role: data.role.present ? data.role.value : this.role,
      level: data.level.present ? data.level.value : this.level,
      status: data.status.present ? data.status.value : this.status,
      removed: data.removed.present ? data.removed.value : this.removed,
      state: data.state.present ? data.state.value : this.state,
      ownerTag: data.ownerTag.present ? data.ownerTag.value : this.ownerTag,
      ownerCall: data.ownerCall.present ? data.ownerCall.value : this.ownerCall,
      code: data.code.present ? data.code.value : this.code,
      pendingSharing: data.pendingSharing.present
          ? data.pendingSharing.value
          : this.pendingSharing,
      learnedFrom: data.learnedFrom.present
          ? data.learnedFrom.value
          : this.learnedFrom,
      unknownToLofiSinceMillis: data.unknownToLofiSinceMillis.present
          ? data.unknownToLofiSinceMillis.value
          : this.unknownToLofiSinceMillis,
      copy: data.copy.present ? data.copy.value : this.copy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SharedOperationRow(')
          ..write('uuid: $uuid, ')
          ..write('role: $role, ')
          ..write('level: $level, ')
          ..write('status: $status, ')
          ..write('removed: $removed, ')
          ..write('state: $state, ')
          ..write('ownerTag: $ownerTag, ')
          ..write('ownerCall: $ownerCall, ')
          ..write('code: $code, ')
          ..write('pendingSharing: $pendingSharing, ')
          ..write('learnedFrom: $learnedFrom, ')
          ..write('unknownToLofiSinceMillis: $unknownToLofiSinceMillis, ')
          ..write('copy: $copy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uuid,
    role,
    level,
    status,
    removed,
    state,
    ownerTag,
    ownerCall,
    code,
    pendingSharing,
    learnedFrom,
    unknownToLofiSinceMillis,
    copy,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SharedOperationRow &&
          other.uuid == this.uuid &&
          other.role == this.role &&
          other.level == this.level &&
          other.status == this.status &&
          other.removed == this.removed &&
          other.state == this.state &&
          other.ownerTag == this.ownerTag &&
          other.ownerCall == this.ownerCall &&
          other.code == this.code &&
          other.pendingSharing == this.pendingSharing &&
          other.learnedFrom == this.learnedFrom &&
          other.unknownToLofiSinceMillis == this.unknownToLofiSinceMillis &&
          other.copy == this.copy);
}

class SharedOperationsCompanion extends UpdateCompanion<SharedOperationRow> {
  final Value<String> uuid;
  final Value<String> role;
  final Value<String?> level;
  final Value<String?> status;
  final Value<bool> removed;
  final Value<String> state;
  final Value<String?> ownerTag;
  final Value<String?> ownerCall;
  final Value<String?> code;
  final Value<String?> pendingSharing;
  final Value<String> learnedFrom;
  final Value<int?> unknownToLofiSinceMillis;
  final Value<String?> copy;
  final Value<int> rowid;
  const SharedOperationsCompanion({
    this.uuid = const Value.absent(),
    this.role = const Value.absent(),
    this.level = const Value.absent(),
    this.status = const Value.absent(),
    this.removed = const Value.absent(),
    this.state = const Value.absent(),
    this.ownerTag = const Value.absent(),
    this.ownerCall = const Value.absent(),
    this.code = const Value.absent(),
    this.pendingSharing = const Value.absent(),
    this.learnedFrom = const Value.absent(),
    this.unknownToLofiSinceMillis = const Value.absent(),
    this.copy = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SharedOperationsCompanion.insert({
    required String uuid,
    required String role,
    this.level = const Value.absent(),
    this.status = const Value.absent(),
    this.removed = const Value.absent(),
    required String state,
    this.ownerTag = const Value.absent(),
    this.ownerCall = const Value.absent(),
    this.code = const Value.absent(),
    this.pendingSharing = const Value.absent(),
    required String learnedFrom,
    this.unknownToLofiSinceMillis = const Value.absent(),
    this.copy = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       role = Value(role),
       state = Value(state),
       learnedFrom = Value(learnedFrom);
  static Insertable<SharedOperationRow> custom({
    Expression<String>? uuid,
    Expression<String>? role,
    Expression<String>? level,
    Expression<String>? status,
    Expression<bool>? removed,
    Expression<String>? state,
    Expression<String>? ownerTag,
    Expression<String>? ownerCall,
    Expression<String>? code,
    Expression<String>? pendingSharing,
    Expression<String>? learnedFrom,
    Expression<int>? unknownToLofiSinceMillis,
    Expression<String>? copy,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (role != null) 'role': role,
      if (level != null) 'level': level,
      if (status != null) 'status': status,
      if (removed != null) 'removed': removed,
      if (state != null) 'state': state,
      if (ownerTag != null) 'owner_tag': ownerTag,
      if (ownerCall != null) 'owner_call': ownerCall,
      if (code != null) 'code': code,
      if (pendingSharing != null) 'pending_sharing': pendingSharing,
      if (learnedFrom != null) 'learned_from': learnedFrom,
      if (unknownToLofiSinceMillis != null)
        'unknown_to_lofi_since_millis': unknownToLofiSinceMillis,
      if (copy != null) 'copy': copy,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SharedOperationsCompanion copyWith({
    Value<String>? uuid,
    Value<String>? role,
    Value<String?>? level,
    Value<String?>? status,
    Value<bool>? removed,
    Value<String>? state,
    Value<String?>? ownerTag,
    Value<String?>? ownerCall,
    Value<String?>? code,
    Value<String?>? pendingSharing,
    Value<String>? learnedFrom,
    Value<int?>? unknownToLofiSinceMillis,
    Value<String?>? copy,
    Value<int>? rowid,
  }) {
    return SharedOperationsCompanion(
      uuid: uuid ?? this.uuid,
      role: role ?? this.role,
      level: level ?? this.level,
      status: status ?? this.status,
      removed: removed ?? this.removed,
      state: state ?? this.state,
      ownerTag: ownerTag ?? this.ownerTag,
      ownerCall: ownerCall ?? this.ownerCall,
      code: code ?? this.code,
      pendingSharing: pendingSharing ?? this.pendingSharing,
      learnedFrom: learnedFrom ?? this.learnedFrom,
      unknownToLofiSinceMillis:
          unknownToLofiSinceMillis ?? this.unknownToLofiSinceMillis,
      copy: copy ?? this.copy,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (level.present) {
      map['level'] = Variable<String>(level.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (removed.present) {
      map['removed'] = Variable<bool>(removed.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (ownerTag.present) {
      map['owner_tag'] = Variable<String>(ownerTag.value);
    }
    if (ownerCall.present) {
      map['owner_call'] = Variable<String>(ownerCall.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (pendingSharing.present) {
      map['pending_sharing'] = Variable<String>(pendingSharing.value);
    }
    if (learnedFrom.present) {
      map['learned_from'] = Variable<String>(learnedFrom.value);
    }
    if (unknownToLofiSinceMillis.present) {
      map['unknown_to_lofi_since_millis'] = Variable<int>(
        unknownToLofiSinceMillis.value,
      );
    }
    if (copy.present) {
      map['copy'] = Variable<String>(copy.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SharedOperationsCompanion(')
          ..write('uuid: $uuid, ')
          ..write('role: $role, ')
          ..write('level: $level, ')
          ..write('status: $status, ')
          ..write('removed: $removed, ')
          ..write('state: $state, ')
          ..write('ownerTag: $ownerTag, ')
          ..write('ownerCall: $ownerCall, ')
          ..write('code: $code, ')
          ..write('pendingSharing: $pendingSharing, ')
          ..write('learnedFrom: $learnedFrom, ')
          ..write('unknownToLofiSinceMillis: $unknownToLofiSinceMillis, ')
          ..write('copy: $copy, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SharedMembersTable extends SharedMembers
    with TableInfo<$SharedMembersTable, SharedMemberRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SharedMembersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceTagMeta = const VerificationMeta(
    'deviceTag',
  );
  @override
  late final GeneratedColumn<String> deviceTag = GeneratedColumn<String>(
    'device_tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _updatedAtMillisMeta = const VerificationMeta(
    'updatedAtMillis',
  );
  @override
  late final GeneratedColumn<int> updatedAtMillis = GeneratedColumn<int>(
    'updated_at_millis',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    operation,
    deviceTag,
    data,
    synced,
    updatedAtMillis,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shared_members';
  @override
  VerificationContext validateIntegrity(
    Insertable<SharedMemberRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('device_tag')) {
      context.handle(
        _deviceTagMeta,
        deviceTag.isAcceptableOrUnknown(data['device_tag']!, _deviceTagMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceTagMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    if (data.containsKey('updated_at_millis')) {
      context.handle(
        _updatedAtMillisMeta,
        updatedAtMillis.isAcceptableOrUnknown(
          data['updated_at_millis']!,
          _updatedAtMillisMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {operation, deviceTag};
  @override
  SharedMemberRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SharedMemberRow(
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      deviceTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_tag'],
      )!,
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
      updatedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_millis'],
      ),
    );
  }

  @override
  $SharedMembersTable createAlias(String alias) {
    return $SharedMembersTable(attachedDatabase, alias);
  }
}

class SharedMemberRow extends DataClass implements Insertable<SharedMemberRow> {
  final String operation;
  final String deviceTag;
  final String data;
  final bool synced;
  final int? updatedAtMillis;
  const SharedMemberRow({
    required this.operation,
    required this.deviceTag,
    required this.data,
    required this.synced,
    this.updatedAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['operation'] = Variable<String>(operation);
    map['device_tag'] = Variable<String>(deviceTag);
    map['data'] = Variable<String>(data);
    map['synced'] = Variable<bool>(synced);
    if (!nullToAbsent || updatedAtMillis != null) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis);
    }
    return map;
  }

  SharedMembersCompanion toCompanion(bool nullToAbsent) {
    return SharedMembersCompanion(
      operation: Value(operation),
      deviceTag: Value(deviceTag),
      data: Value(data),
      synced: Value(synced),
      updatedAtMillis: updatedAtMillis == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAtMillis),
    );
  }

  factory SharedMemberRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SharedMemberRow(
      operation: serializer.fromJson<String>(json['operation']),
      deviceTag: serializer.fromJson<String>(json['deviceTag']),
      data: serializer.fromJson<String>(json['data']),
      synced: serializer.fromJson<bool>(json['synced']),
      updatedAtMillis: serializer.fromJson<int?>(json['updatedAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'operation': serializer.toJson<String>(operation),
      'deviceTag': serializer.toJson<String>(deviceTag),
      'data': serializer.toJson<String>(data),
      'synced': serializer.toJson<bool>(synced),
      'updatedAtMillis': serializer.toJson<int?>(updatedAtMillis),
    };
  }

  SharedMemberRow copyWith({
    String? operation,
    String? deviceTag,
    String? data,
    bool? synced,
    Value<int?> updatedAtMillis = const Value.absent(),
  }) => SharedMemberRow(
    operation: operation ?? this.operation,
    deviceTag: deviceTag ?? this.deviceTag,
    data: data ?? this.data,
    synced: synced ?? this.synced,
    updatedAtMillis: updatedAtMillis.present
        ? updatedAtMillis.value
        : this.updatedAtMillis,
  );
  SharedMemberRow copyWithCompanion(SharedMembersCompanion data) {
    return SharedMemberRow(
      operation: data.operation.present ? data.operation.value : this.operation,
      deviceTag: data.deviceTag.present ? data.deviceTag.value : this.deviceTag,
      data: data.data.present ? data.data.value : this.data,
      synced: data.synced.present ? data.synced.value : this.synced,
      updatedAtMillis: data.updatedAtMillis.present
          ? data.updatedAtMillis.value
          : this.updatedAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SharedMemberRow(')
          ..write('operation: $operation, ')
          ..write('deviceTag: $deviceTag, ')
          ..write('data: $data, ')
          ..write('synced: $synced, ')
          ..write('updatedAtMillis: $updatedAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(operation, deviceTag, data, synced, updatedAtMillis);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SharedMemberRow &&
          other.operation == this.operation &&
          other.deviceTag == this.deviceTag &&
          other.data == this.data &&
          other.synced == this.synced &&
          other.updatedAtMillis == this.updatedAtMillis);
}

class SharedMembersCompanion extends UpdateCompanion<SharedMemberRow> {
  final Value<String> operation;
  final Value<String> deviceTag;
  final Value<String> data;
  final Value<bool> synced;
  final Value<int?> updatedAtMillis;
  final Value<int> rowid;
  const SharedMembersCompanion({
    this.operation = const Value.absent(),
    this.deviceTag = const Value.absent(),
    this.data = const Value.absent(),
    this.synced = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SharedMembersCompanion.insert({
    required String operation,
    required String deviceTag,
    this.data = const Value.absent(),
    this.synced = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : operation = Value(operation),
       deviceTag = Value(deviceTag);
  static Insertable<SharedMemberRow> custom({
    Expression<String>? operation,
    Expression<String>? deviceTag,
    Expression<String>? data,
    Expression<bool>? synced,
    Expression<int>? updatedAtMillis,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (operation != null) 'operation': operation,
      if (deviceTag != null) 'device_tag': deviceTag,
      if (data != null) 'data': data,
      if (synced != null) 'synced': synced,
      if (updatedAtMillis != null) 'updated_at_millis': updatedAtMillis,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SharedMembersCompanion copyWith({
    Value<String>? operation,
    Value<String>? deviceTag,
    Value<String>? data,
    Value<bool>? synced,
    Value<int?>? updatedAtMillis,
    Value<int>? rowid,
  }) {
    return SharedMembersCompanion(
      operation: operation ?? this.operation,
      deviceTag: deviceTag ?? this.deviceTag,
      data: data ?? this.data,
      synced: synced ?? this.synced,
      updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (deviceTag.present) {
      map['device_tag'] = Variable<String>(deviceTag.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    if (updatedAtMillis.present) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SharedMembersCompanion(')
          ..write('operation: $operation, ')
          ..write('deviceTag: $deviceTag, ')
          ..write('data: $data, ')
          ..write('synced: $synced, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SharedRecoveriesTable extends SharedRecoveries
    with TableInfo<$SharedRecoveriesTable, SharedRecoveryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SharedRecoveriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ownerTagMeta = const VerificationMeta(
    'ownerTag',
  );
  @override
  late final GeneratedColumn<String> ownerTag = GeneratedColumn<String>(
    'owner_tag',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _confirmedAtMillisMeta = const VerificationMeta(
    'confirmedAtMillis',
  );
  @override
  late final GeneratedColumn<int> confirmedAtMillis = GeneratedColumn<int>(
    'confirmed_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    operation,
    ownerTag,
    confirmedAtMillis,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shared_recoveries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SharedRecoveryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('owner_tag')) {
      context.handle(
        _ownerTagMeta,
        ownerTag.isAcceptableOrUnknown(data['owner_tag']!, _ownerTagMeta),
      );
    } else if (isInserting) {
      context.missing(_ownerTagMeta);
    }
    if (data.containsKey('confirmed_at_millis')) {
      context.handle(
        _confirmedAtMillisMeta,
        confirmedAtMillis.isAcceptableOrUnknown(
          data['confirmed_at_millis']!,
          _confirmedAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_confirmedAtMillisMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {operation};
  @override
  SharedRecoveryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SharedRecoveryRow(
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      ownerTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_tag'],
      )!,
      confirmedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}confirmed_at_millis'],
      )!,
    );
  }

  @override
  $SharedRecoveriesTable createAlias(String alias) {
    return $SharedRecoveriesTable(attachedDatabase, alias);
  }
}

class SharedRecoveryRow extends DataClass
    implements Insertable<SharedRecoveryRow> {
  final String operation;
  final String ownerTag;
  final int confirmedAtMillis;
  const SharedRecoveryRow({
    required this.operation,
    required this.ownerTag,
    required this.confirmedAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['operation'] = Variable<String>(operation);
    map['owner_tag'] = Variable<String>(ownerTag);
    map['confirmed_at_millis'] = Variable<int>(confirmedAtMillis);
    return map;
  }

  SharedRecoveriesCompanion toCompanion(bool nullToAbsent) {
    return SharedRecoveriesCompanion(
      operation: Value(operation),
      ownerTag: Value(ownerTag),
      confirmedAtMillis: Value(confirmedAtMillis),
    );
  }

  factory SharedRecoveryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SharedRecoveryRow(
      operation: serializer.fromJson<String>(json['operation']),
      ownerTag: serializer.fromJson<String>(json['ownerTag']),
      confirmedAtMillis: serializer.fromJson<int>(json['confirmedAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'operation': serializer.toJson<String>(operation),
      'ownerTag': serializer.toJson<String>(ownerTag),
      'confirmedAtMillis': serializer.toJson<int>(confirmedAtMillis),
    };
  }

  SharedRecoveryRow copyWith({
    String? operation,
    String? ownerTag,
    int? confirmedAtMillis,
  }) => SharedRecoveryRow(
    operation: operation ?? this.operation,
    ownerTag: ownerTag ?? this.ownerTag,
    confirmedAtMillis: confirmedAtMillis ?? this.confirmedAtMillis,
  );
  SharedRecoveryRow copyWithCompanion(SharedRecoveriesCompanion data) {
    return SharedRecoveryRow(
      operation: data.operation.present ? data.operation.value : this.operation,
      ownerTag: data.ownerTag.present ? data.ownerTag.value : this.ownerTag,
      confirmedAtMillis: data.confirmedAtMillis.present
          ? data.confirmedAtMillis.value
          : this.confirmedAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SharedRecoveryRow(')
          ..write('operation: $operation, ')
          ..write('ownerTag: $ownerTag, ')
          ..write('confirmedAtMillis: $confirmedAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(operation, ownerTag, confirmedAtMillis);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SharedRecoveryRow &&
          other.operation == this.operation &&
          other.ownerTag == this.ownerTag &&
          other.confirmedAtMillis == this.confirmedAtMillis);
}

class SharedRecoveriesCompanion extends UpdateCompanion<SharedRecoveryRow> {
  final Value<String> operation;
  final Value<String> ownerTag;
  final Value<int> confirmedAtMillis;
  final Value<int> rowid;
  const SharedRecoveriesCompanion({
    this.operation = const Value.absent(),
    this.ownerTag = const Value.absent(),
    this.confirmedAtMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SharedRecoveriesCompanion.insert({
    required String operation,
    required String ownerTag,
    required int confirmedAtMillis,
    this.rowid = const Value.absent(),
  }) : operation = Value(operation),
       ownerTag = Value(ownerTag),
       confirmedAtMillis = Value(confirmedAtMillis);
  static Insertable<SharedRecoveryRow> custom({
    Expression<String>? operation,
    Expression<String>? ownerTag,
    Expression<int>? confirmedAtMillis,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (operation != null) 'operation': operation,
      if (ownerTag != null) 'owner_tag': ownerTag,
      if (confirmedAtMillis != null) 'confirmed_at_millis': confirmedAtMillis,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SharedRecoveriesCompanion copyWith({
    Value<String>? operation,
    Value<String>? ownerTag,
    Value<int>? confirmedAtMillis,
    Value<int>? rowid,
  }) {
    return SharedRecoveriesCompanion(
      operation: operation ?? this.operation,
      ownerTag: ownerTag ?? this.ownerTag,
      confirmedAtMillis: confirmedAtMillis ?? this.confirmedAtMillis,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (ownerTag.present) {
      map['owner_tag'] = Variable<String>(ownerTag.value);
    }
    if (confirmedAtMillis.present) {
      map['confirmed_at_millis'] = Variable<int>(confirmedAtMillis.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SharedRecoveriesCompanion(')
          ..write('operation: $operation, ')
          ..write('ownerTag: $ownerTag, ')
          ..write('confirmedAtMillis: $confirmedAtMillis, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DraftsTable extends Drafts with TableInfo<$DraftsTable, DraftRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DraftsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _radioSetMeta = const VerificationMeta(
    'radioSet',
  );
  @override
  late final GeneratedColumn<String> radioSet = GeneratedColumn<String>(
    'radio_set',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMillisMeta = const VerificationMeta(
    'updatedAtMillis',
  );
  @override
  late final GeneratedColumn<int> updatedAtMillis = GeneratedColumn<int>(
    'updated_at_millis',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    operation,
    radioSet,
    data,
    updatedAtMillis,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drafts';
  @override
  VerificationContext validateIntegrity(
    Insertable<DraftRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('radio_set')) {
      context.handle(
        _radioSetMeta,
        radioSet.isAcceptableOrUnknown(data['radio_set']!, _radioSetMeta),
      );
    } else if (isInserting) {
      context.missing(_radioSetMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    } else if (isInserting) {
      context.missing(_dataMeta);
    }
    if (data.containsKey('updated_at_millis')) {
      context.handle(
        _updatedAtMillisMeta,
        updatedAtMillis.isAcceptableOrUnknown(
          data['updated_at_millis']!,
          _updatedAtMillisMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMillisMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {operation, radioSet};
  @override
  DraftRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DraftRow(
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      radioSet: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}radio_set'],
      )!,
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
      updatedAtMillis: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_millis'],
      )!,
    );
  }

  @override
  $DraftsTable createAlias(String alias) {
    return $DraftsTable(attachedDatabase, alias);
  }
}

class DraftRow extends DataClass implements Insertable<DraftRow> {
  final String operation;

  /// The radio set the panel types for: `A`, or `B` under SO2R.
  final String radioSet;

  /// The logging panel's composing entry, as JSON.
  final String data;

  /// Real epoch millis — what decides whether it is still worth restoring.
  final int updatedAtMillis;
  const DraftRow({
    required this.operation,
    required this.radioSet,
    required this.data,
    required this.updatedAtMillis,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['operation'] = Variable<String>(operation);
    map['radio_set'] = Variable<String>(radioSet);
    map['data'] = Variable<String>(data);
    map['updated_at_millis'] = Variable<int>(updatedAtMillis);
    return map;
  }

  DraftsCompanion toCompanion(bool nullToAbsent) {
    return DraftsCompanion(
      operation: Value(operation),
      radioSet: Value(radioSet),
      data: Value(data),
      updatedAtMillis: Value(updatedAtMillis),
    );
  }

  factory DraftRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DraftRow(
      operation: serializer.fromJson<String>(json['operation']),
      radioSet: serializer.fromJson<String>(json['radioSet']),
      data: serializer.fromJson<String>(json['data']),
      updatedAtMillis: serializer.fromJson<int>(json['updatedAtMillis']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'operation': serializer.toJson<String>(operation),
      'radioSet': serializer.toJson<String>(radioSet),
      'data': serializer.toJson<String>(data),
      'updatedAtMillis': serializer.toJson<int>(updatedAtMillis),
    };
  }

  DraftRow copyWith({
    String? operation,
    String? radioSet,
    String? data,
    int? updatedAtMillis,
  }) => DraftRow(
    operation: operation ?? this.operation,
    radioSet: radioSet ?? this.radioSet,
    data: data ?? this.data,
    updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
  );
  DraftRow copyWithCompanion(DraftsCompanion data) {
    return DraftRow(
      operation: data.operation.present ? data.operation.value : this.operation,
      radioSet: data.radioSet.present ? data.radioSet.value : this.radioSet,
      data: data.data.present ? data.data.value : this.data,
      updatedAtMillis: data.updatedAtMillis.present
          ? data.updatedAtMillis.value
          : this.updatedAtMillis,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DraftRow(')
          ..write('operation: $operation, ')
          ..write('radioSet: $radioSet, ')
          ..write('data: $data, ')
          ..write('updatedAtMillis: $updatedAtMillis')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(operation, radioSet, data, updatedAtMillis);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DraftRow &&
          other.operation == this.operation &&
          other.radioSet == this.radioSet &&
          other.data == this.data &&
          other.updatedAtMillis == this.updatedAtMillis);
}

class DraftsCompanion extends UpdateCompanion<DraftRow> {
  final Value<String> operation;
  final Value<String> radioSet;
  final Value<String> data;
  final Value<int> updatedAtMillis;
  final Value<int> rowid;
  const DraftsCompanion({
    this.operation = const Value.absent(),
    this.radioSet = const Value.absent(),
    this.data = const Value.absent(),
    this.updatedAtMillis = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DraftsCompanion.insert({
    required String operation,
    required String radioSet,
    required String data,
    required int updatedAtMillis,
    this.rowid = const Value.absent(),
  }) : operation = Value(operation),
       radioSet = Value(radioSet),
       data = Value(data),
       updatedAtMillis = Value(updatedAtMillis);
  static Insertable<DraftRow> custom({
    Expression<String>? operation,
    Expression<String>? radioSet,
    Expression<String>? data,
    Expression<int>? updatedAtMillis,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (operation != null) 'operation': operation,
      if (radioSet != null) 'radio_set': radioSet,
      if (data != null) 'data': data,
      if (updatedAtMillis != null) 'updated_at_millis': updatedAtMillis,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DraftsCompanion copyWith({
    Value<String>? operation,
    Value<String>? radioSet,
    Value<String>? data,
    Value<int>? updatedAtMillis,
    Value<int>? rowid,
  }) {
    return DraftsCompanion(
      operation: operation ?? this.operation,
      radioSet: radioSet ?? this.radioSet,
      data: data ?? this.data,
      updatedAtMillis: updatedAtMillis ?? this.updatedAtMillis,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (radioSet.present) {
      map['radio_set'] = Variable<String>(radioSet.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (updatedAtMillis.present) {
      map['updated_at_millis'] = Variable<int>(updatedAtMillis.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DraftsCompanion(')
          ..write('operation: $operation, ')
          ..write('radioSet: $radioSet, ')
          ..write('data: $data, ')
          ..write('updatedAtMillis: $updatedAtMillis, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalStampsTable extends LocalStamps
    with TableInfo<$LocalStampsTable, LocalStamp> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalStampsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<int> value = GeneratedColumn<int>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_stamps';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalStamp> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalStamp map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalStamp(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $LocalStampsTable createAlias(String alias) {
    return $LocalStampsTable(attachedDatabase, alias);
  }
}

class LocalStamp extends DataClass implements Insertable<LocalStamp> {
  final int id;
  final int value;
  const LocalStamp({required this.id, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['value'] = Variable<int>(value);
    return map;
  }

  LocalStampsCompanion toCompanion(bool nullToAbsent) {
    return LocalStampsCompanion(id: Value(id), value: Value(value));
  }

  factory LocalStamp.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalStamp(
      id: serializer.fromJson<int>(json['id']),
      value: serializer.fromJson<int>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'value': serializer.toJson<int>(value),
    };
  }

  LocalStamp copyWith({int? id, int? value}) =>
      LocalStamp(id: id ?? this.id, value: value ?? this.value);
  LocalStamp copyWithCompanion(LocalStampsCompanion data) {
    return LocalStamp(
      id: data.id.present ? data.id.value : this.id,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalStamp(')
          ..write('id: $id, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalStamp && other.id == this.id && other.value == this.value);
}

class LocalStampsCompanion extends UpdateCompanion<LocalStamp> {
  final Value<int> id;
  final Value<int> value;
  const LocalStampsCompanion({
    this.id = const Value.absent(),
    this.value = const Value.absent(),
  });
  LocalStampsCompanion.insert({
    this.id = const Value.absent(),
    required int value,
  }) : value = Value(value);
  static Insertable<LocalStamp> custom({
    Expression<int>? id,
    Expression<int>? value,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (value != null) 'value': value,
    });
  }

  LocalStampsCompanion copyWith({Value<int>? id, Value<int>? value}) {
    return LocalStampsCompanion(id: id ?? this.id, value: value ?? this.value);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (value.present) {
      map['value'] = Variable<int>(value.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalStampsCompanion(')
          ..write('id: $id, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }
}

abstract class _$HaLoDatabase extends GeneratedDatabase {
  _$HaLoDatabase(QueryExecutor e) : super(e);
  $HaLoDatabaseManager get managers => $HaLoDatabaseManager(this);
  late final $OperationsTable operations = $OperationsTable(this);
  late final $QsosTable qsos = $QsosTable(this);
  late final $OperationsBackupTable operationsBackup = $OperationsBackupTable(
    this,
  );
  late final $QsosBackupTable qsosBackup = $QsosBackupTable(this);
  late final $LookupsTable lookups = $LookupsTable(this);
  late final $SequencesTable sequences = $SequencesTable(this);
  late final $InboundCapturesTable inboundCaptures = $InboundCapturesTable(
    this,
  );
  late final $PeerEventsTable peerEvents = $PeerEventsTable(this);
  late final $PeerCursorsTable peerCursors = $PeerCursorsTable(this);
  late final $PeerGuestsTable peerGuests = $PeerGuestsTable(this);
  late final $ClaimsTable claims = $ClaimsTable(this);
  late final $ReviewSetsTable reviewSets = $ReviewSetsTable(this);
  late final $ImportFilesTable importFiles = $ImportFilesTable(this);
  late final $PendingImportCopiesTable pendingImportCopies =
      $PendingImportCopiesTable(this);
  late final $ExternalIdsTable externalIds = $ExternalIdsTable(this);
  late final $SharedOperationsTable sharedOperations = $SharedOperationsTable(
    this,
  );
  late final $SharedMembersTable sharedMembers = $SharedMembersTable(this);
  late final $SharedRecoveriesTable sharedRecoveries = $SharedRecoveriesTable(
    this,
  );
  late final $DraftsTable drafts = $DraftsTable(this);
  late final $LocalStampsTable localStamps = $LocalStampsTable(this);
  late final Index qsosOperationStart = Index(
    'qsos_operation_start',
    'CREATE INDEX qsos_operation_start ON qsos (operation, start_at_millis)',
  );
  late final Index qsosTheirCallStart = Index(
    'qsos_their_call_start',
    'CREATE INDEX qsos_their_call_start ON qsos (their_call, start_at_millis)',
  );
  late final Index qsosOperationCounters = Index(
    'qsos_operation_counters',
    'CREATE INDEX qsos_operation_counters ON qsos (operation, deleted, band, start_at_millis)',
  );
  late final Index qsosSyncedStart = Index(
    'qsos_synced_start',
    'CREATE INDEX qsos_synced_start ON qsos (synced, start_at_millis)',
  );
  late final Index qsosTheirCallMatchedStart = Index(
    'qsos_their_call_matched_start',
    'CREATE INDEX qsos_their_call_matched_start ON qsos (upper(trim(their_call, char(9, 10, 11, 12, 13, 32, 133, 160, 5760, 8192, 8193, 8194, 8195, 8196, 8197, 8198, 8199, 8200, 8201, 8202, 8232, 8233, 8239, 8287, 12288, 65279))), start_at_millis)',
  );
  late final Index qsosOurCallStart = Index(
    'qsos_our_call_start',
    'CREATE INDEX qsos_our_call_start ON qsos (our_call, start_at_millis)',
  );
  late final Index qsosOperationLocalSeq = Index(
    'qsos_operation_local_seq',
    'CREATE INDEX qsos_operation_local_seq ON qsos (operation, local_seq)',
  );
  late final Index inboundCapturesDedupeKey = Index(
    'inbound_captures_dedupe_key',
    'CREATE UNIQUE INDEX inbound_captures_dedupe_key ON inbound_captures (dedupe_key)',
  );
  late final Index peerEventsOperationSeq = Index(
    'peer_events_operation_seq',
    'CREATE INDEX peer_events_operation_seq ON peer_events (operation_uuid, seq, record_uuid, updated_at_millis)',
  );
  late final Index peerEventsOperationRecord = Index(
    'peer_events_operation_record',
    'CREATE INDEX peer_events_operation_record ON peer_events (operation_uuid, record_uuid)',
  );
  late final Index claimsQso = Index(
    'claims_qso',
    'CREATE INDEX claims_qso ON claims (qso)',
  );
  late final Index claimsChecklist = Index(
    'claims_checklist',
    'CREATE INDEX claims_checklist ON claims (program, holder, edition)',
  );
  late final Index importFilesSha256 = Index(
    'import_files_sha256',
    'CREATE INDEX import_files_sha256 ON import_files (sha256)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    operations,
    qsos,
    operationsBackup,
    qsosBackup,
    lookups,
    sequences,
    inboundCaptures,
    peerEvents,
    peerCursors,
    peerGuests,
    claims,
    reviewSets,
    importFiles,
    pendingImportCopies,
    externalIds,
    sharedOperations,
    sharedMembers,
    sharedRecoveries,
    drafts,
    localStamps,
    qsosOperationStart,
    qsosTheirCallStart,
    qsosOperationCounters,
    qsosSyncedStart,
    qsosTheirCallMatchedStart,
    qsosOurCallStart,
    qsosOperationLocalSeq,
    inboundCapturesDedupeKey,
    peerEventsOperationSeq,
    peerEventsOperationRecord,
    claimsQso,
    claimsChecklist,
    importFilesSha256,
  ];
}

typedef $$OperationsTableCreateCompanionBuilder =
    OperationsCompanion Function({
      required String uuid,
      Value<String> data,
      Value<String?> localData,
      Value<int?> startAtMillisMin,
      Value<int?> startAtMillisMax,
      Value<int> qsoCount,
      Value<bool> deleted,
      Value<bool> synced,
      Value<bool> purged,
      Value<bool> purgedLocally,
      Value<int?> updatedAtMillis,
      Value<String?> status,
      Value<int?> localSeq,
      Value<int> rowid,
    });
typedef $$OperationsTableUpdateCompanionBuilder =
    OperationsCompanion Function({
      Value<String> uuid,
      Value<String> data,
      Value<String?> localData,
      Value<int?> startAtMillisMin,
      Value<int?> startAtMillisMax,
      Value<int> qsoCount,
      Value<bool> deleted,
      Value<bool> synced,
      Value<bool> purged,
      Value<bool> purgedLocally,
      Value<int?> updatedAtMillis,
      Value<String?> status,
      Value<int?> localSeq,
      Value<int> rowid,
    });

class $$OperationsTableFilterComposer
    extends Composer<_$HaLoDatabase, $OperationsTable> {
  $$OperationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localData => $composableBuilder(
    column: $table.localData,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startAtMillisMin => $composableBuilder(
    column: $table.startAtMillisMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startAtMillisMax => $composableBuilder(
    column: $table.startAtMillisMax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get qsoCount => $composableBuilder(
    column: $table.qsoCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get purged => $composableBuilder(
    column: $table.purged,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get purgedLocally => $composableBuilder(
    column: $table.purgedLocally,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get localSeq => $composableBuilder(
    column: $table.localSeq,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OperationsTableOrderingComposer
    extends Composer<_$HaLoDatabase, $OperationsTable> {
  $$OperationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localData => $composableBuilder(
    column: $table.localData,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startAtMillisMin => $composableBuilder(
    column: $table.startAtMillisMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startAtMillisMax => $composableBuilder(
    column: $table.startAtMillisMax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get qsoCount => $composableBuilder(
    column: $table.qsoCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get purged => $composableBuilder(
    column: $table.purged,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get purgedLocally => $composableBuilder(
    column: $table.purgedLocally,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get localSeq => $composableBuilder(
    column: $table.localSeq,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OperationsTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $OperationsTable> {
  $$OperationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<String> get localData =>
      $composableBuilder(column: $table.localData, builder: (column) => column);

  GeneratedColumn<int> get startAtMillisMin => $composableBuilder(
    column: $table.startAtMillisMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get startAtMillisMax => $composableBuilder(
    column: $table.startAtMillisMax,
    builder: (column) => column,
  );

  GeneratedColumn<int> get qsoCount =>
      $composableBuilder(column: $table.qsoCount, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);

  GeneratedColumn<bool> get purged =>
      $composableBuilder(column: $table.purged, builder: (column) => column);

  GeneratedColumn<bool> get purgedLocally => $composableBuilder(
    column: $table.purgedLocally,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get localSeq =>
      $composableBuilder(column: $table.localSeq, builder: (column) => column);
}

class $$OperationsTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $OperationsTable,
          OperationRow,
          $$OperationsTableFilterComposer,
          $$OperationsTableOrderingComposer,
          $$OperationsTableAnnotationComposer,
          $$OperationsTableCreateCompanionBuilder,
          $$OperationsTableUpdateCompanionBuilder,
          (
            OperationRow,
            BaseReferences<_$HaLoDatabase, $OperationsTable, OperationRow>,
          ),
          OperationRow,
          PrefetchHooks Function()
        > {
  $$OperationsTableTableManager(_$HaLoDatabase db, $OperationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OperationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OperationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OperationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> data = const Value.absent(),
                Value<String?> localData = const Value.absent(),
                Value<int?> startAtMillisMin = const Value.absent(),
                Value<int?> startAtMillisMax = const Value.absent(),
                Value<int> qsoCount = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<bool> purged = const Value.absent(),
                Value<bool> purgedLocally = const Value.absent(),
                Value<int?> updatedAtMillis = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<int?> localSeq = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OperationsCompanion(
                uuid: uuid,
                data: data,
                localData: localData,
                startAtMillisMin: startAtMillisMin,
                startAtMillisMax: startAtMillisMax,
                qsoCount: qsoCount,
                deleted: deleted,
                synced: synced,
                purged: purged,
                purgedLocally: purgedLocally,
                updatedAtMillis: updatedAtMillis,
                status: status,
                localSeq: localSeq,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                Value<String> data = const Value.absent(),
                Value<String?> localData = const Value.absent(),
                Value<int?> startAtMillisMin = const Value.absent(),
                Value<int?> startAtMillisMax = const Value.absent(),
                Value<int> qsoCount = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<bool> purged = const Value.absent(),
                Value<bool> purgedLocally = const Value.absent(),
                Value<int?> updatedAtMillis = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<int?> localSeq = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OperationsCompanion.insert(
                uuid: uuid,
                data: data,
                localData: localData,
                startAtMillisMin: startAtMillisMin,
                startAtMillisMax: startAtMillisMax,
                qsoCount: qsoCount,
                deleted: deleted,
                synced: synced,
                purged: purged,
                purgedLocally: purgedLocally,
                updatedAtMillis: updatedAtMillis,
                status: status,
                localSeq: localSeq,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OperationsTable, OperationRow>(table),
                  BaseReferences<
                    _$HaLoDatabase,
                    $OperationsTable,
                    OperationRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OperationsTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $OperationsTable,
      OperationRow,
      $$OperationsTableFilterComposer,
      $$OperationsTableOrderingComposer,
      $$OperationsTableAnnotationComposer,
      $$OperationsTableCreateCompanionBuilder,
      $$OperationsTableUpdateCompanionBuilder,
      (
        OperationRow,
        BaseReferences<_$HaLoDatabase, $OperationsTable, OperationRow>,
      ),
      OperationRow,
      PrefetchHooks Function()
    >;
typedef $$QsosTableCreateCompanionBuilder =
    QsosCompanion Function({
      required String uuid,
      required String operation,
      Value<String?> ourCall,
      Value<String?> theirCall,
      Value<String?> band,
      Value<String?> mode,
      Value<int?> startAtMillis,
      Value<String> data,
      Value<bool> deleted,
      Value<bool> synced,
      Value<bool> purged,
      Value<String?> scoreCache,
      Value<int?> updatedAtMillis,
      Value<int?> localSeq,
      Value<int> rowid,
    });
typedef $$QsosTableUpdateCompanionBuilder =
    QsosCompanion Function({
      Value<String> uuid,
      Value<String> operation,
      Value<String?> ourCall,
      Value<String?> theirCall,
      Value<String?> band,
      Value<String?> mode,
      Value<int?> startAtMillis,
      Value<String> data,
      Value<bool> deleted,
      Value<bool> synced,
      Value<bool> purged,
      Value<String?> scoreCache,
      Value<int?> updatedAtMillis,
      Value<int?> localSeq,
      Value<int> rowid,
    });

class $$QsosTableFilterComposer extends Composer<_$HaLoDatabase, $QsosTable> {
  $$QsosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ourCall => $composableBuilder(
    column: $table.ourCall,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get theirCall => $composableBuilder(
    column: $table.theirCall,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get band => $composableBuilder(
    column: $table.band,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startAtMillis => $composableBuilder(
    column: $table.startAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get purged => $composableBuilder(
    column: $table.purged,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scoreCache => $composableBuilder(
    column: $table.scoreCache,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get localSeq => $composableBuilder(
    column: $table.localSeq,
    builder: (column) => ColumnFilters(column),
  );
}

class $$QsosTableOrderingComposer extends Composer<_$HaLoDatabase, $QsosTable> {
  $$QsosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ourCall => $composableBuilder(
    column: $table.ourCall,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get theirCall => $composableBuilder(
    column: $table.theirCall,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get band => $composableBuilder(
    column: $table.band,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startAtMillis => $composableBuilder(
    column: $table.startAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get purged => $composableBuilder(
    column: $table.purged,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scoreCache => $composableBuilder(
    column: $table.scoreCache,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get localSeq => $composableBuilder(
    column: $table.localSeq,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$QsosTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $QsosTable> {
  $$QsosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get ourCall =>
      $composableBuilder(column: $table.ourCall, builder: (column) => column);

  GeneratedColumn<String> get theirCall =>
      $composableBuilder(column: $table.theirCall, builder: (column) => column);

  GeneratedColumn<String> get band =>
      $composableBuilder(column: $table.band, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<int> get startAtMillis => $composableBuilder(
    column: $table.startAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);

  GeneratedColumn<bool> get purged =>
      $composableBuilder(column: $table.purged, builder: (column) => column);

  GeneratedColumn<String> get scoreCache => $composableBuilder(
    column: $table.scoreCache,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get localSeq =>
      $composableBuilder(column: $table.localSeq, builder: (column) => column);
}

class $$QsosTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $QsosTable,
          QsoRow,
          $$QsosTableFilterComposer,
          $$QsosTableOrderingComposer,
          $$QsosTableAnnotationComposer,
          $$QsosTableCreateCompanionBuilder,
          $$QsosTableUpdateCompanionBuilder,
          (QsoRow, BaseReferences<_$HaLoDatabase, $QsosTable, QsoRow>),
          QsoRow,
          PrefetchHooks Function()
        > {
  $$QsosTableTableManager(_$HaLoDatabase db, $QsosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QsosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QsosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QsosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String?> ourCall = const Value.absent(),
                Value<String?> theirCall = const Value.absent(),
                Value<String?> band = const Value.absent(),
                Value<String?> mode = const Value.absent(),
                Value<int?> startAtMillis = const Value.absent(),
                Value<String> data = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<bool> purged = const Value.absent(),
                Value<String?> scoreCache = const Value.absent(),
                Value<int?> updatedAtMillis = const Value.absent(),
                Value<int?> localSeq = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => QsosCompanion(
                uuid: uuid,
                operation: operation,
                ourCall: ourCall,
                theirCall: theirCall,
                band: band,
                mode: mode,
                startAtMillis: startAtMillis,
                data: data,
                deleted: deleted,
                synced: synced,
                purged: purged,
                scoreCache: scoreCache,
                updatedAtMillis: updatedAtMillis,
                localSeq: localSeq,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String operation,
                Value<String?> ourCall = const Value.absent(),
                Value<String?> theirCall = const Value.absent(),
                Value<String?> band = const Value.absent(),
                Value<String?> mode = const Value.absent(),
                Value<int?> startAtMillis = const Value.absent(),
                Value<String> data = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<bool> purged = const Value.absent(),
                Value<String?> scoreCache = const Value.absent(),
                Value<int?> updatedAtMillis = const Value.absent(),
                Value<int?> localSeq = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => QsosCompanion.insert(
                uuid: uuid,
                operation: operation,
                ourCall: ourCall,
                theirCall: theirCall,
                band: band,
                mode: mode,
                startAtMillis: startAtMillis,
                data: data,
                deleted: deleted,
                synced: synced,
                purged: purged,
                scoreCache: scoreCache,
                updatedAtMillis: updatedAtMillis,
                localSeq: localSeq,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$QsosTable, QsoRow>(table),
                  BaseReferences<_$HaLoDatabase, $QsosTable, QsoRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$QsosTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $QsosTable,
      QsoRow,
      $$QsosTableFilterComposer,
      $$QsosTableOrderingComposer,
      $$QsosTableAnnotationComposer,
      $$QsosTableCreateCompanionBuilder,
      $$QsosTableUpdateCompanionBuilder,
      (QsoRow, BaseReferences<_$HaLoDatabase, $QsosTable, QsoRow>),
      QsoRow,
      PrefetchHooks Function()
    >;
typedef $$OperationsBackupTableCreateCompanionBuilder =
    OperationsBackupCompanion Function({
      Value<int> id,
      required String backupId,
      required int backupAtMillis,
      required String uuid,
      required String data,
      Value<int?> startAtMillisMin,
      Value<int?> startAtMillisMax,
      Value<int> qsoCount,
      Value<bool> deleted,
    });
typedef $$OperationsBackupTableUpdateCompanionBuilder =
    OperationsBackupCompanion Function({
      Value<int> id,
      Value<String> backupId,
      Value<int> backupAtMillis,
      Value<String> uuid,
      Value<String> data,
      Value<int?> startAtMillisMin,
      Value<int?> startAtMillisMax,
      Value<int> qsoCount,
      Value<bool> deleted,
    });

class $$OperationsBackupTableFilterComposer
    extends Composer<_$HaLoDatabase, $OperationsBackupTable> {
  $$OperationsBackupTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backupId => $composableBuilder(
    column: $table.backupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get backupAtMillis => $composableBuilder(
    column: $table.backupAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startAtMillisMin => $composableBuilder(
    column: $table.startAtMillisMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startAtMillisMax => $composableBuilder(
    column: $table.startAtMillisMax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get qsoCount => $composableBuilder(
    column: $table.qsoCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OperationsBackupTableOrderingComposer
    extends Composer<_$HaLoDatabase, $OperationsBackupTable> {
  $$OperationsBackupTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backupId => $composableBuilder(
    column: $table.backupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get backupAtMillis => $composableBuilder(
    column: $table.backupAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startAtMillisMin => $composableBuilder(
    column: $table.startAtMillisMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startAtMillisMax => $composableBuilder(
    column: $table.startAtMillisMax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get qsoCount => $composableBuilder(
    column: $table.qsoCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OperationsBackupTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $OperationsBackupTable> {
  $$OperationsBackupTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get backupId =>
      $composableBuilder(column: $table.backupId, builder: (column) => column);

  GeneratedColumn<int> get backupAtMillis => $composableBuilder(
    column: $table.backupAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<int> get startAtMillisMin => $composableBuilder(
    column: $table.startAtMillisMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get startAtMillisMax => $composableBuilder(
    column: $table.startAtMillisMax,
    builder: (column) => column,
  );

  GeneratedColumn<int> get qsoCount =>
      $composableBuilder(column: $table.qsoCount, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$OperationsBackupTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $OperationsBackupTable,
          OperationBackupRow,
          $$OperationsBackupTableFilterComposer,
          $$OperationsBackupTableOrderingComposer,
          $$OperationsBackupTableAnnotationComposer,
          $$OperationsBackupTableCreateCompanionBuilder,
          $$OperationsBackupTableUpdateCompanionBuilder,
          (
            OperationBackupRow,
            BaseReferences<
              _$HaLoDatabase,
              $OperationsBackupTable,
              OperationBackupRow
            >,
          ),
          OperationBackupRow,
          PrefetchHooks Function()
        > {
  $$OperationsBackupTableTableManager(
    _$HaLoDatabase db,
    $OperationsBackupTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OperationsBackupTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OperationsBackupTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OperationsBackupTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> backupId = const Value.absent(),
                Value<int> backupAtMillis = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<String> data = const Value.absent(),
                Value<int?> startAtMillisMin = const Value.absent(),
                Value<int?> startAtMillisMax = const Value.absent(),
                Value<int> qsoCount = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
              }) => OperationsBackupCompanion(
                id: id,
                backupId: backupId,
                backupAtMillis: backupAtMillis,
                uuid: uuid,
                data: data,
                startAtMillisMin: startAtMillisMin,
                startAtMillisMax: startAtMillisMax,
                qsoCount: qsoCount,
                deleted: deleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String backupId,
                required int backupAtMillis,
                required String uuid,
                required String data,
                Value<int?> startAtMillisMin = const Value.absent(),
                Value<int?> startAtMillisMax = const Value.absent(),
                Value<int> qsoCount = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
              }) => OperationsBackupCompanion.insert(
                id: id,
                backupId: backupId,
                backupAtMillis: backupAtMillis,
                uuid: uuid,
                data: data,
                startAtMillisMin: startAtMillisMin,
                startAtMillisMax: startAtMillisMax,
                qsoCount: qsoCount,
                deleted: deleted,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OperationsBackupTable, OperationBackupRow>(
                    table,
                  ),
                  BaseReferences<
                    _$HaLoDatabase,
                    $OperationsBackupTable,
                    OperationBackupRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OperationsBackupTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $OperationsBackupTable,
      OperationBackupRow,
      $$OperationsBackupTableFilterComposer,
      $$OperationsBackupTableOrderingComposer,
      $$OperationsBackupTableAnnotationComposer,
      $$OperationsBackupTableCreateCompanionBuilder,
      $$OperationsBackupTableUpdateCompanionBuilder,
      (
        OperationBackupRow,
        BaseReferences<
          _$HaLoDatabase,
          $OperationsBackupTable,
          OperationBackupRow
        >,
      ),
      OperationBackupRow,
      PrefetchHooks Function()
    >;
typedef $$QsosBackupTableCreateCompanionBuilder =
    QsosBackupCompanion Function({
      Value<int> id,
      required String backupId,
      required int backupAtMillis,
      required String uuid,
      required String operation,
      required String data,
      Value<bool> deleted,
    });
typedef $$QsosBackupTableUpdateCompanionBuilder =
    QsosBackupCompanion Function({
      Value<int> id,
      Value<String> backupId,
      Value<int> backupAtMillis,
      Value<String> uuid,
      Value<String> operation,
      Value<String> data,
      Value<bool> deleted,
    });

class $$QsosBackupTableFilterComposer
    extends Composer<_$HaLoDatabase, $QsosBackupTable> {
  $$QsosBackupTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backupId => $composableBuilder(
    column: $table.backupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get backupAtMillis => $composableBuilder(
    column: $table.backupAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$QsosBackupTableOrderingComposer
    extends Composer<_$HaLoDatabase, $QsosBackupTable> {
  $$QsosBackupTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backupId => $composableBuilder(
    column: $table.backupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get backupAtMillis => $composableBuilder(
    column: $table.backupAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$QsosBackupTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $QsosBackupTable> {
  $$QsosBackupTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get backupId =>
      $composableBuilder(column: $table.backupId, builder: (column) => column);

  GeneratedColumn<int> get backupAtMillis => $composableBuilder(
    column: $table.backupAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$QsosBackupTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $QsosBackupTable,
          QsoBackupRow,
          $$QsosBackupTableFilterComposer,
          $$QsosBackupTableOrderingComposer,
          $$QsosBackupTableAnnotationComposer,
          $$QsosBackupTableCreateCompanionBuilder,
          $$QsosBackupTableUpdateCompanionBuilder,
          (
            QsoBackupRow,
            BaseReferences<_$HaLoDatabase, $QsosBackupTable, QsoBackupRow>,
          ),
          QsoBackupRow,
          PrefetchHooks Function()
        > {
  $$QsosBackupTableTableManager(_$HaLoDatabase db, $QsosBackupTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QsosBackupTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QsosBackupTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QsosBackupTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> backupId = const Value.absent(),
                Value<int> backupAtMillis = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> data = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
              }) => QsosBackupCompanion(
                id: id,
                backupId: backupId,
                backupAtMillis: backupAtMillis,
                uuid: uuid,
                operation: operation,
                data: data,
                deleted: deleted,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String backupId,
                required int backupAtMillis,
                required String uuid,
                required String operation,
                required String data,
                Value<bool> deleted = const Value.absent(),
              }) => QsosBackupCompanion.insert(
                id: id,
                backupId: backupId,
                backupAtMillis: backupAtMillis,
                uuid: uuid,
                operation: operation,
                data: data,
                deleted: deleted,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$QsosBackupTable, QsoBackupRow>(table),
                  BaseReferences<
                    _$HaLoDatabase,
                    $QsosBackupTable,
                    QsoBackupRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$QsosBackupTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $QsosBackupTable,
      QsoBackupRow,
      $$QsosBackupTableFilterComposer,
      $$QsosBackupTableOrderingComposer,
      $$QsosBackupTableAnnotationComposer,
      $$QsosBackupTableCreateCompanionBuilder,
      $$QsosBackupTableUpdateCompanionBuilder,
      (
        QsoBackupRow,
        BaseReferences<_$HaLoDatabase, $QsosBackupTable, QsoBackupRow>,
      ),
      QsoBackupRow,
      PrefetchHooks Function()
    >;
typedef $$LookupsTableCreateCompanionBuilder =
    LookupsCompanion Function({
      required String category,
      Value<String?> subCategory,
      required String key,
      Value<String?> name,
      Value<String?> data,
      Value<double?> lat,
      Value<double?> lon,
      Value<int?> flags,
      Value<int?> updated,
      Value<int> rowid,
    });
typedef $$LookupsTableUpdateCompanionBuilder =
    LookupsCompanion Function({
      Value<String> category,
      Value<String?> subCategory,
      Value<String> key,
      Value<String?> name,
      Value<String?> data,
      Value<double?> lat,
      Value<double?> lon,
      Value<int?> flags,
      Value<int?> updated,
      Value<int> rowid,
    });

class $$LookupsTableFilterComposer
    extends Composer<_$HaLoDatabase, $LookupsTable> {
  $$LookupsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subCategory => $composableBuilder(
    column: $table.subCategory,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lon => $composableBuilder(
    column: $table.lon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get flags => $composableBuilder(
    column: $table.flags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updated => $composableBuilder(
    column: $table.updated,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LookupsTableOrderingComposer
    extends Composer<_$HaLoDatabase, $LookupsTable> {
  $$LookupsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subCategory => $composableBuilder(
    column: $table.subCategory,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lon => $composableBuilder(
    column: $table.lon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get flags => $composableBuilder(
    column: $table.flags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updated => $composableBuilder(
    column: $table.updated,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LookupsTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $LookupsTable> {
  $$LookupsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get subCategory => $composableBuilder(
    column: $table.subCategory,
    builder: (column) => column,
  );

  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lon =>
      $composableBuilder(column: $table.lon, builder: (column) => column);

  GeneratedColumn<int> get flags =>
      $composableBuilder(column: $table.flags, builder: (column) => column);

  GeneratedColumn<int> get updated =>
      $composableBuilder(column: $table.updated, builder: (column) => column);
}

class $$LookupsTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $LookupsTable,
          LookupRow,
          $$LookupsTableFilterComposer,
          $$LookupsTableOrderingComposer,
          $$LookupsTableAnnotationComposer,
          $$LookupsTableCreateCompanionBuilder,
          $$LookupsTableUpdateCompanionBuilder,
          (LookupRow, BaseReferences<_$HaLoDatabase, $LookupsTable, LookupRow>),
          LookupRow,
          PrefetchHooks Function()
        > {
  $$LookupsTableTableManager(_$HaLoDatabase db, $LookupsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LookupsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LookupsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LookupsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> category = const Value.absent(),
                Value<String?> subCategory = const Value.absent(),
                Value<String> key = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> data = const Value.absent(),
                Value<double?> lat = const Value.absent(),
                Value<double?> lon = const Value.absent(),
                Value<int?> flags = const Value.absent(),
                Value<int?> updated = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LookupsCompanion(
                category: category,
                subCategory: subCategory,
                key: key,
                name: name,
                data: data,
                lat: lat,
                lon: lon,
                flags: flags,
                updated: updated,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String category,
                Value<String?> subCategory = const Value.absent(),
                required String key,
                Value<String?> name = const Value.absent(),
                Value<String?> data = const Value.absent(),
                Value<double?> lat = const Value.absent(),
                Value<double?> lon = const Value.absent(),
                Value<int?> flags = const Value.absent(),
                Value<int?> updated = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LookupsCompanion.insert(
                category: category,
                subCategory: subCategory,
                key: key,
                name: name,
                data: data,
                lat: lat,
                lon: lon,
                flags: flags,
                updated: updated,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LookupsTable, LookupRow>(table),
                  BaseReferences<_$HaLoDatabase, $LookupsTable, LookupRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LookupsTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $LookupsTable,
      LookupRow,
      $$LookupsTableFilterComposer,
      $$LookupsTableOrderingComposer,
      $$LookupsTableAnnotationComposer,
      $$LookupsTableCreateCompanionBuilder,
      $$LookupsTableUpdateCompanionBuilder,
      (LookupRow, BaseReferences<_$HaLoDatabase, $LookupsTable, LookupRow>),
      LookupRow,
      PrefetchHooks Function()
    >;
typedef $$SequencesTableCreateCompanionBuilder =
    SequencesCompanion Function({
      required String operation,
      required String label,
      required int nextValue,
      Value<int> startValue,
      Value<int?> updatedAtMillis,
      Value<int> rowid,
    });
typedef $$SequencesTableUpdateCompanionBuilder =
    SequencesCompanion Function({
      Value<String> operation,
      Value<String> label,
      Value<int> nextValue,
      Value<int> startValue,
      Value<int?> updatedAtMillis,
      Value<int> rowid,
    });

class $$SequencesTableFilterComposer
    extends Composer<_$HaLoDatabase, $SequencesTable> {
  $$SequencesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextValue => $composableBuilder(
    column: $table.nextValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startValue => $composableBuilder(
    column: $table.startValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SequencesTableOrderingComposer
    extends Composer<_$HaLoDatabase, $SequencesTable> {
  $$SequencesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextValue => $composableBuilder(
    column: $table.nextValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startValue => $composableBuilder(
    column: $table.startValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SequencesTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $SequencesTable> {
  $$SequencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<int> get nextValue =>
      $composableBuilder(column: $table.nextValue, builder: (column) => column);

  GeneratedColumn<int> get startValue => $composableBuilder(
    column: $table.startValue,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => column,
  );
}

class $$SequencesTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $SequencesTable,
          SequenceRow,
          $$SequencesTableFilterComposer,
          $$SequencesTableOrderingComposer,
          $$SequencesTableAnnotationComposer,
          $$SequencesTableCreateCompanionBuilder,
          $$SequencesTableUpdateCompanionBuilder,
          (
            SequenceRow,
            BaseReferences<_$HaLoDatabase, $SequencesTable, SequenceRow>,
          ),
          SequenceRow,
          PrefetchHooks Function()
        > {
  $$SequencesTableTableManager(_$HaLoDatabase db, $SequencesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SequencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SequencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SequencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> operation = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<int> nextValue = const Value.absent(),
                Value<int> startValue = const Value.absent(),
                Value<int?> updatedAtMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SequencesCompanion(
                operation: operation,
                label: label,
                nextValue: nextValue,
                startValue: startValue,
                updatedAtMillis: updatedAtMillis,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String operation,
                required String label,
                required int nextValue,
                Value<int> startValue = const Value.absent(),
                Value<int?> updatedAtMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SequencesCompanion.insert(
                operation: operation,
                label: label,
                nextValue: nextValue,
                startValue: startValue,
                updatedAtMillis: updatedAtMillis,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SequencesTable, SequenceRow>(table),
                  BaseReferences<_$HaLoDatabase, $SequencesTable, SequenceRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SequencesTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $SequencesTable,
      SequenceRow,
      $$SequencesTableFilterComposer,
      $$SequencesTableOrderingComposer,
      $$SequencesTableAnnotationComposer,
      $$SequencesTableCreateCompanionBuilder,
      $$SequencesTableUpdateCompanionBuilder,
      (
        SequenceRow,
        BaseReferences<_$HaLoDatabase, $SequencesTable, SequenceRow>,
      ),
      SequenceRow,
      PrefetchHooks Function()
    >;
typedef $$InboundCapturesTableCreateCompanionBuilder =
    InboundCapturesCompanion Function({
      required String uuid,
      required String source,
      required String dedupeKey,
      required String data,
      required int receivedAtMillis,
      Value<String?> addedToOperation,
      Value<String?> sender,
      Value<int> rowid,
    });
typedef $$InboundCapturesTableUpdateCompanionBuilder =
    InboundCapturesCompanion Function({
      Value<String> uuid,
      Value<String> source,
      Value<String> dedupeKey,
      Value<String> data,
      Value<int> receivedAtMillis,
      Value<String?> addedToOperation,
      Value<String?> sender,
      Value<int> rowid,
    });

class $$InboundCapturesTableFilterComposer
    extends Composer<_$HaLoDatabase, $InboundCapturesTable> {
  $$InboundCapturesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dedupeKey => $composableBuilder(
    column: $table.dedupeKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get receivedAtMillis => $composableBuilder(
    column: $table.receivedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addedToOperation => $composableBuilder(
    column: $table.addedToOperation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sender => $composableBuilder(
    column: $table.sender,
    builder: (column) => ColumnFilters(column),
  );
}

class $$InboundCapturesTableOrderingComposer
    extends Composer<_$HaLoDatabase, $InboundCapturesTable> {
  $$InboundCapturesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dedupeKey => $composableBuilder(
    column: $table.dedupeKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get receivedAtMillis => $composableBuilder(
    column: $table.receivedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addedToOperation => $composableBuilder(
    column: $table.addedToOperation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sender => $composableBuilder(
    column: $table.sender,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$InboundCapturesTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $InboundCapturesTable> {
  $$InboundCapturesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get dedupeKey =>
      $composableBuilder(column: $table.dedupeKey, builder: (column) => column);

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<int> get receivedAtMillis => $composableBuilder(
    column: $table.receivedAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get addedToOperation => $composableBuilder(
    column: $table.addedToOperation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sender =>
      $composableBuilder(column: $table.sender, builder: (column) => column);
}

class $$InboundCapturesTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $InboundCapturesTable,
          InboundCaptureRow,
          $$InboundCapturesTableFilterComposer,
          $$InboundCapturesTableOrderingComposer,
          $$InboundCapturesTableAnnotationComposer,
          $$InboundCapturesTableCreateCompanionBuilder,
          $$InboundCapturesTableUpdateCompanionBuilder,
          (
            InboundCaptureRow,
            BaseReferences<
              _$HaLoDatabase,
              $InboundCapturesTable,
              InboundCaptureRow
            >,
          ),
          InboundCaptureRow,
          PrefetchHooks Function()
        > {
  $$InboundCapturesTableTableManager(
    _$HaLoDatabase db,
    $InboundCapturesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InboundCapturesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InboundCapturesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InboundCapturesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> dedupeKey = const Value.absent(),
                Value<String> data = const Value.absent(),
                Value<int> receivedAtMillis = const Value.absent(),
                Value<String?> addedToOperation = const Value.absent(),
                Value<String?> sender = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InboundCapturesCompanion(
                uuid: uuid,
                source: source,
                dedupeKey: dedupeKey,
                data: data,
                receivedAtMillis: receivedAtMillis,
                addedToOperation: addedToOperation,
                sender: sender,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String source,
                required String dedupeKey,
                required String data,
                required int receivedAtMillis,
                Value<String?> addedToOperation = const Value.absent(),
                Value<String?> sender = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InboundCapturesCompanion.insert(
                uuid: uuid,
                source: source,
                dedupeKey: dedupeKey,
                data: data,
                receivedAtMillis: receivedAtMillis,
                addedToOperation: addedToOperation,
                sender: sender,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InboundCapturesTable, InboundCaptureRow>(table),
                  BaseReferences<
                    _$HaLoDatabase,
                    $InboundCapturesTable,
                    InboundCaptureRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$InboundCapturesTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $InboundCapturesTable,
      InboundCaptureRow,
      $$InboundCapturesTableFilterComposer,
      $$InboundCapturesTableOrderingComposer,
      $$InboundCapturesTableAnnotationComposer,
      $$InboundCapturesTableCreateCompanionBuilder,
      $$InboundCapturesTableUpdateCompanionBuilder,
      (
        InboundCaptureRow,
        BaseReferences<
          _$HaLoDatabase,
          $InboundCapturesTable,
          InboundCaptureRow
        >,
      ),
      InboundCaptureRow,
      PrefetchHooks Function()
    >;
typedef $$PeerEventsTableCreateCompanionBuilder =
    PeerEventsCompanion Function({
      Value<int> seq,
      required String operationUuid,
      required String kind,
      required String recordUuid,
      Value<int?> updatedAtMillis,
      required String data,
    });
typedef $$PeerEventsTableUpdateCompanionBuilder =
    PeerEventsCompanion Function({
      Value<int> seq,
      Value<String> operationUuid,
      Value<String> kind,
      Value<String> recordUuid,
      Value<int?> updatedAtMillis,
      Value<String> data,
    });

class $$PeerEventsTableFilterComposer
    extends Composer<_$HaLoDatabase, $PeerEventsTable> {
  $$PeerEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operationUuid => $composableBuilder(
    column: $table.operationUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordUuid => $composableBuilder(
    column: $table.recordUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PeerEventsTableOrderingComposer
    extends Composer<_$HaLoDatabase, $PeerEventsTable> {
  $$PeerEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operationUuid => $composableBuilder(
    column: $table.operationUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordUuid => $composableBuilder(
    column: $table.recordUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PeerEventsTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $PeerEventsTable> {
  $$PeerEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<String> get operationUuid => $composableBuilder(
    column: $table.operationUuid,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get recordUuid => $composableBuilder(
    column: $table.recordUuid,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);
}

class $$PeerEventsTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $PeerEventsTable,
          PeerEventRow,
          $$PeerEventsTableFilterComposer,
          $$PeerEventsTableOrderingComposer,
          $$PeerEventsTableAnnotationComposer,
          $$PeerEventsTableCreateCompanionBuilder,
          $$PeerEventsTableUpdateCompanionBuilder,
          (
            PeerEventRow,
            BaseReferences<_$HaLoDatabase, $PeerEventsTable, PeerEventRow>,
          ),
          PeerEventRow,
          PrefetchHooks Function()
        > {
  $$PeerEventsTableTableManager(_$HaLoDatabase db, $PeerEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PeerEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PeerEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PeerEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> seq = const Value.absent(),
                Value<String> operationUuid = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> recordUuid = const Value.absent(),
                Value<int?> updatedAtMillis = const Value.absent(),
                Value<String> data = const Value.absent(),
              }) => PeerEventsCompanion(
                seq: seq,
                operationUuid: operationUuid,
                kind: kind,
                recordUuid: recordUuid,
                updatedAtMillis: updatedAtMillis,
                data: data,
              ),
          createCompanionCallback:
              ({
                Value<int> seq = const Value.absent(),
                required String operationUuid,
                required String kind,
                required String recordUuid,
                Value<int?> updatedAtMillis = const Value.absent(),
                required String data,
              }) => PeerEventsCompanion.insert(
                seq: seq,
                operationUuid: operationUuid,
                kind: kind,
                recordUuid: recordUuid,
                updatedAtMillis: updatedAtMillis,
                data: data,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PeerEventsTable, PeerEventRow>(table),
                  BaseReferences<
                    _$HaLoDatabase,
                    $PeerEventsTable,
                    PeerEventRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PeerEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $PeerEventsTable,
      PeerEventRow,
      $$PeerEventsTableFilterComposer,
      $$PeerEventsTableOrderingComposer,
      $$PeerEventsTableAnnotationComposer,
      $$PeerEventsTableCreateCompanionBuilder,
      $$PeerEventsTableUpdateCompanionBuilder,
      (
        PeerEventRow,
        BaseReferences<_$HaLoDatabase, $PeerEventsTable, PeerEventRow>,
      ),
      PeerEventRow,
      PrefetchHooks Function()
    >;
typedef $$PeerCursorsTableCreateCompanionBuilder =
    PeerCursorsCompanion Function({
      required String peerDeviceId,
      required String operationUuid,
      Value<int> lastAppliedSeq,
      Value<int> rowid,
    });
typedef $$PeerCursorsTableUpdateCompanionBuilder =
    PeerCursorsCompanion Function({
      Value<String> peerDeviceId,
      Value<String> operationUuid,
      Value<int> lastAppliedSeq,
      Value<int> rowid,
    });

class $$PeerCursorsTableFilterComposer
    extends Composer<_$HaLoDatabase, $PeerCursorsTable> {
  $$PeerCursorsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get peerDeviceId => $composableBuilder(
    column: $table.peerDeviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operationUuid => $composableBuilder(
    column: $table.operationUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastAppliedSeq => $composableBuilder(
    column: $table.lastAppliedSeq,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PeerCursorsTableOrderingComposer
    extends Composer<_$HaLoDatabase, $PeerCursorsTable> {
  $$PeerCursorsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get peerDeviceId => $composableBuilder(
    column: $table.peerDeviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operationUuid => $composableBuilder(
    column: $table.operationUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastAppliedSeq => $composableBuilder(
    column: $table.lastAppliedSeq,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PeerCursorsTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $PeerCursorsTable> {
  $$PeerCursorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get peerDeviceId => $composableBuilder(
    column: $table.peerDeviceId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get operationUuid => $composableBuilder(
    column: $table.operationUuid,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastAppliedSeq => $composableBuilder(
    column: $table.lastAppliedSeq,
    builder: (column) => column,
  );
}

class $$PeerCursorsTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $PeerCursorsTable,
          PeerCursorRow,
          $$PeerCursorsTableFilterComposer,
          $$PeerCursorsTableOrderingComposer,
          $$PeerCursorsTableAnnotationComposer,
          $$PeerCursorsTableCreateCompanionBuilder,
          $$PeerCursorsTableUpdateCompanionBuilder,
          (
            PeerCursorRow,
            BaseReferences<_$HaLoDatabase, $PeerCursorsTable, PeerCursorRow>,
          ),
          PeerCursorRow,
          PrefetchHooks Function()
        > {
  $$PeerCursorsTableTableManager(_$HaLoDatabase db, $PeerCursorsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PeerCursorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PeerCursorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PeerCursorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> peerDeviceId = const Value.absent(),
                Value<String> operationUuid = const Value.absent(),
                Value<int> lastAppliedSeq = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PeerCursorsCompanion(
                peerDeviceId: peerDeviceId,
                operationUuid: operationUuid,
                lastAppliedSeq: lastAppliedSeq,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String peerDeviceId,
                required String operationUuid,
                Value<int> lastAppliedSeq = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PeerCursorsCompanion.insert(
                peerDeviceId: peerDeviceId,
                operationUuid: operationUuid,
                lastAppliedSeq: lastAppliedSeq,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PeerCursorsTable, PeerCursorRow>(table),
                  BaseReferences<
                    _$HaLoDatabase,
                    $PeerCursorsTable,
                    PeerCursorRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PeerCursorsTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $PeerCursorsTable,
      PeerCursorRow,
      $$PeerCursorsTableFilterComposer,
      $$PeerCursorsTableOrderingComposer,
      $$PeerCursorsTableAnnotationComposer,
      $$PeerCursorsTableCreateCompanionBuilder,
      $$PeerCursorsTableUpdateCompanionBuilder,
      (
        PeerCursorRow,
        BaseReferences<_$HaLoDatabase, $PeerCursorsTable, PeerCursorRow>,
      ),
      PeerCursorRow,
      PrefetchHooks Function()
    >;
typedef $$PeerGuestsTableCreateCompanionBuilder =
    PeerGuestsCompanion Function({
      required String groupId,
      required String deviceId,
      required String name,
      required int nameStamp,
      required String status,
      required String approvedBy,
      required String approvedByName,
      required int approvedAtMillis,
      required int statusStamp,
      Value<int> rowid,
    });
typedef $$PeerGuestsTableUpdateCompanionBuilder =
    PeerGuestsCompanion Function({
      Value<String> groupId,
      Value<String> deviceId,
      Value<String> name,
      Value<int> nameStamp,
      Value<String> status,
      Value<String> approvedBy,
      Value<String> approvedByName,
      Value<int> approvedAtMillis,
      Value<int> statusStamp,
      Value<int> rowid,
    });

class $$PeerGuestsTableFilterComposer
    extends Composer<_$HaLoDatabase, $PeerGuestsTable> {
  $$PeerGuestsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nameStamp => $composableBuilder(
    column: $table.nameStamp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get approvedBy => $composableBuilder(
    column: $table.approvedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get approvedByName => $composableBuilder(
    column: $table.approvedByName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get approvedAtMillis => $composableBuilder(
    column: $table.approvedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get statusStamp => $composableBuilder(
    column: $table.statusStamp,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PeerGuestsTableOrderingComposer
    extends Composer<_$HaLoDatabase, $PeerGuestsTable> {
  $$PeerGuestsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nameStamp => $composableBuilder(
    column: $table.nameStamp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get approvedBy => $composableBuilder(
    column: $table.approvedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get approvedByName => $composableBuilder(
    column: $table.approvedByName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get approvedAtMillis => $composableBuilder(
    column: $table.approvedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get statusStamp => $composableBuilder(
    column: $table.statusStamp,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PeerGuestsTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $PeerGuestsTable> {
  $$PeerGuestsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get nameStamp =>
      $composableBuilder(column: $table.nameStamp, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get approvedBy => $composableBuilder(
    column: $table.approvedBy,
    builder: (column) => column,
  );

  GeneratedColumn<String> get approvedByName => $composableBuilder(
    column: $table.approvedByName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get approvedAtMillis => $composableBuilder(
    column: $table.approvedAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get statusStamp => $composableBuilder(
    column: $table.statusStamp,
    builder: (column) => column,
  );
}

class $$PeerGuestsTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $PeerGuestsTable,
          PeerGuestRow,
          $$PeerGuestsTableFilterComposer,
          $$PeerGuestsTableOrderingComposer,
          $$PeerGuestsTableAnnotationComposer,
          $$PeerGuestsTableCreateCompanionBuilder,
          $$PeerGuestsTableUpdateCompanionBuilder,
          (
            PeerGuestRow,
            BaseReferences<_$HaLoDatabase, $PeerGuestsTable, PeerGuestRow>,
          ),
          PeerGuestRow,
          PrefetchHooks Function()
        > {
  $$PeerGuestsTableTableManager(_$HaLoDatabase db, $PeerGuestsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PeerGuestsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PeerGuestsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PeerGuestsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> groupId = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> nameStamp = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> approvedBy = const Value.absent(),
                Value<String> approvedByName = const Value.absent(),
                Value<int> approvedAtMillis = const Value.absent(),
                Value<int> statusStamp = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PeerGuestsCompanion(
                groupId: groupId,
                deviceId: deviceId,
                name: name,
                nameStamp: nameStamp,
                status: status,
                approvedBy: approvedBy,
                approvedByName: approvedByName,
                approvedAtMillis: approvedAtMillis,
                statusStamp: statusStamp,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String groupId,
                required String deviceId,
                required String name,
                required int nameStamp,
                required String status,
                required String approvedBy,
                required String approvedByName,
                required int approvedAtMillis,
                required int statusStamp,
                Value<int> rowid = const Value.absent(),
              }) => PeerGuestsCompanion.insert(
                groupId: groupId,
                deviceId: deviceId,
                name: name,
                nameStamp: nameStamp,
                status: status,
                approvedBy: approvedBy,
                approvedByName: approvedByName,
                approvedAtMillis: approvedAtMillis,
                statusStamp: statusStamp,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PeerGuestsTable, PeerGuestRow>(table),
                  BaseReferences<
                    _$HaLoDatabase,
                    $PeerGuestsTable,
                    PeerGuestRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PeerGuestsTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $PeerGuestsTable,
      PeerGuestRow,
      $$PeerGuestsTableFilterComposer,
      $$PeerGuestsTableOrderingComposer,
      $$PeerGuestsTableAnnotationComposer,
      $$PeerGuestsTableCreateCompanionBuilder,
      $$PeerGuestsTableUpdateCompanionBuilder,
      (
        PeerGuestRow,
        BaseReferences<_$HaLoDatabase, $PeerGuestsTable, PeerGuestRow>,
      ),
      PeerGuestRow,
      PrefetchHooks Function()
    >;
typedef $$ClaimsTableCreateCompanionBuilder =
    ClaimsCompanion Function({
      required String uuid,
      required String program,
      required String holder,
      Value<String> edition,
      required String ref,
      Value<String?> band,
      Value<String?> mode,
      required String source,
      required String level,
      Value<int?> atMillis,
      Value<String?> qso,
      Value<String> data,
      required int version,
      Value<int> epoch,
      Value<bool> deleted,
      Value<bool> synced,
      Value<int?> updatedAtMillis,
      Value<int> rowid,
    });
typedef $$ClaimsTableUpdateCompanionBuilder =
    ClaimsCompanion Function({
      Value<String> uuid,
      Value<String> program,
      Value<String> holder,
      Value<String> edition,
      Value<String> ref,
      Value<String?> band,
      Value<String?> mode,
      Value<String> source,
      Value<String> level,
      Value<int?> atMillis,
      Value<String?> qso,
      Value<String> data,
      Value<int> version,
      Value<int> epoch,
      Value<bool> deleted,
      Value<bool> synced,
      Value<int?> updatedAtMillis,
      Value<int> rowid,
    });

class $$ClaimsTableFilterComposer
    extends Composer<_$HaLoDatabase, $ClaimsTable> {
  $$ClaimsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get program => $composableBuilder(
    column: $table.program,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get holder => $composableBuilder(
    column: $table.holder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get edition => $composableBuilder(
    column: $table.edition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ref => $composableBuilder(
    column: $table.ref,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get band => $composableBuilder(
    column: $table.band,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get atMillis => $composableBuilder(
    column: $table.atMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get qso => $composableBuilder(
    column: $table.qso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get epoch => $composableBuilder(
    column: $table.epoch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ClaimsTableOrderingComposer
    extends Composer<_$HaLoDatabase, $ClaimsTable> {
  $$ClaimsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get program => $composableBuilder(
    column: $table.program,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get holder => $composableBuilder(
    column: $table.holder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get edition => $composableBuilder(
    column: $table.edition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ref => $composableBuilder(
    column: $table.ref,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get band => $composableBuilder(
    column: $table.band,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get atMillis => $composableBuilder(
    column: $table.atMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get qso => $composableBuilder(
    column: $table.qso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get epoch => $composableBuilder(
    column: $table.epoch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClaimsTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $ClaimsTable> {
  $$ClaimsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get program =>
      $composableBuilder(column: $table.program, builder: (column) => column);

  GeneratedColumn<String> get holder =>
      $composableBuilder(column: $table.holder, builder: (column) => column);

  GeneratedColumn<String> get edition =>
      $composableBuilder(column: $table.edition, builder: (column) => column);

  GeneratedColumn<String> get ref =>
      $composableBuilder(column: $table.ref, builder: (column) => column);

  GeneratedColumn<String> get band =>
      $composableBuilder(column: $table.band, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<int> get atMillis =>
      $composableBuilder(column: $table.atMillis, builder: (column) => column);

  GeneratedColumn<String> get qso =>
      $composableBuilder(column: $table.qso, builder: (column) => column);

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<int> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<int> get epoch =>
      $composableBuilder(column: $table.epoch, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);

  GeneratedColumn<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => column,
  );
}

class $$ClaimsTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $ClaimsTable,
          ClaimRow,
          $$ClaimsTableFilterComposer,
          $$ClaimsTableOrderingComposer,
          $$ClaimsTableAnnotationComposer,
          $$ClaimsTableCreateCompanionBuilder,
          $$ClaimsTableUpdateCompanionBuilder,
          (ClaimRow, BaseReferences<_$HaLoDatabase, $ClaimsTable, ClaimRow>),
          ClaimRow,
          PrefetchHooks Function()
        > {
  $$ClaimsTableTableManager(_$HaLoDatabase db, $ClaimsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClaimsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClaimsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClaimsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> program = const Value.absent(),
                Value<String> holder = const Value.absent(),
                Value<String> edition = const Value.absent(),
                Value<String> ref = const Value.absent(),
                Value<String?> band = const Value.absent(),
                Value<String?> mode = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> level = const Value.absent(),
                Value<int?> atMillis = const Value.absent(),
                Value<String?> qso = const Value.absent(),
                Value<String> data = const Value.absent(),
                Value<int> version = const Value.absent(),
                Value<int> epoch = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<int?> updatedAtMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClaimsCompanion(
                uuid: uuid,
                program: program,
                holder: holder,
                edition: edition,
                ref: ref,
                band: band,
                mode: mode,
                source: source,
                level: level,
                atMillis: atMillis,
                qso: qso,
                data: data,
                version: version,
                epoch: epoch,
                deleted: deleted,
                synced: synced,
                updatedAtMillis: updatedAtMillis,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String program,
                required String holder,
                Value<String> edition = const Value.absent(),
                required String ref,
                Value<String?> band = const Value.absent(),
                Value<String?> mode = const Value.absent(),
                required String source,
                required String level,
                Value<int?> atMillis = const Value.absent(),
                Value<String?> qso = const Value.absent(),
                Value<String> data = const Value.absent(),
                required int version,
                Value<int> epoch = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<int?> updatedAtMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClaimsCompanion.insert(
                uuid: uuid,
                program: program,
                holder: holder,
                edition: edition,
                ref: ref,
                band: band,
                mode: mode,
                source: source,
                level: level,
                atMillis: atMillis,
                qso: qso,
                data: data,
                version: version,
                epoch: epoch,
                deleted: deleted,
                synced: synced,
                updatedAtMillis: updatedAtMillis,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ClaimsTable, ClaimRow>(table),
                  BaseReferences<_$HaLoDatabase, $ClaimsTable, ClaimRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ClaimsTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $ClaimsTable,
      ClaimRow,
      $$ClaimsTableFilterComposer,
      $$ClaimsTableOrderingComposer,
      $$ClaimsTableAnnotationComposer,
      $$ClaimsTableCreateCompanionBuilder,
      $$ClaimsTableUpdateCompanionBuilder,
      (ClaimRow, BaseReferences<_$HaLoDatabase, $ClaimsTable, ClaimRow>),
      ClaimRow,
      PrefetchHooks Function()
    >;
typedef $$ReviewSetsTableCreateCompanionBuilder =
    ReviewSetsCompanion Function({
      required String uuid,
      required String source,
      Value<String> data,
      Value<int?> expiresAtMillis,
      Value<bool> deleted,
      Value<bool> synced,
      Value<int?> updatedAtMillis,
      Value<int> rowid,
    });
typedef $$ReviewSetsTableUpdateCompanionBuilder =
    ReviewSetsCompanion Function({
      Value<String> uuid,
      Value<String> source,
      Value<String> data,
      Value<int?> expiresAtMillis,
      Value<bool> deleted,
      Value<bool> synced,
      Value<int?> updatedAtMillis,
      Value<int> rowid,
    });

class $$ReviewSetsTableFilterComposer
    extends Composer<_$HaLoDatabase, $ReviewSetsTable> {
  $$ReviewSetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get expiresAtMillis => $composableBuilder(
    column: $table.expiresAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReviewSetsTableOrderingComposer
    extends Composer<_$HaLoDatabase, $ReviewSetsTable> {
  $$ReviewSetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get expiresAtMillis => $composableBuilder(
    column: $table.expiresAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReviewSetsTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $ReviewSetsTable> {
  $$ReviewSetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<int> get expiresAtMillis => $composableBuilder(
    column: $table.expiresAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);

  GeneratedColumn<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => column,
  );
}

class $$ReviewSetsTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $ReviewSetsTable,
          ReviewSetRow,
          $$ReviewSetsTableFilterComposer,
          $$ReviewSetsTableOrderingComposer,
          $$ReviewSetsTableAnnotationComposer,
          $$ReviewSetsTableCreateCompanionBuilder,
          $$ReviewSetsTableUpdateCompanionBuilder,
          (
            ReviewSetRow,
            BaseReferences<_$HaLoDatabase, $ReviewSetsTable, ReviewSetRow>,
          ),
          ReviewSetRow,
          PrefetchHooks Function()
        > {
  $$ReviewSetsTableTableManager(_$HaLoDatabase db, $ReviewSetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReviewSetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReviewSetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReviewSetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> data = const Value.absent(),
                Value<int?> expiresAtMillis = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<int?> updatedAtMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReviewSetsCompanion(
                uuid: uuid,
                source: source,
                data: data,
                expiresAtMillis: expiresAtMillis,
                deleted: deleted,
                synced: synced,
                updatedAtMillis: updatedAtMillis,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String source,
                Value<String> data = const Value.absent(),
                Value<int?> expiresAtMillis = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<int?> updatedAtMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReviewSetsCompanion.insert(
                uuid: uuid,
                source: source,
                data: data,
                expiresAtMillis: expiresAtMillis,
                deleted: deleted,
                synced: synced,
                updatedAtMillis: updatedAtMillis,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReviewSetsTable, ReviewSetRow>(table),
                  BaseReferences<
                    _$HaLoDatabase,
                    $ReviewSetsTable,
                    ReviewSetRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReviewSetsTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $ReviewSetsTable,
      ReviewSetRow,
      $$ReviewSetsTableFilterComposer,
      $$ReviewSetsTableOrderingComposer,
      $$ReviewSetsTableAnnotationComposer,
      $$ReviewSetsTableCreateCompanionBuilder,
      $$ReviewSetsTableUpdateCompanionBuilder,
      (
        ReviewSetRow,
        BaseReferences<_$HaLoDatabase, $ReviewSetsTable, ReviewSetRow>,
      ),
      ReviewSetRow,
      PrefetchHooks Function()
    >;
typedef $$ImportFilesTableCreateCompanionBuilder =
    ImportFilesCompanion Function({
      required String uuid,
      required String filename,
      required String format,
      required String sha256,
      required int byteSize,
      Value<String> headers,
      Value<String?> device,
      required int importedAtMillis,
      Value<String> counts,
      Value<bool> deleted,
      Value<bool> synced,
      Value<int?> updatedAtMillis,
      Value<String?> operation,
      Value<int> rowid,
    });
typedef $$ImportFilesTableUpdateCompanionBuilder =
    ImportFilesCompanion Function({
      Value<String> uuid,
      Value<String> filename,
      Value<String> format,
      Value<String> sha256,
      Value<int> byteSize,
      Value<String> headers,
      Value<String?> device,
      Value<int> importedAtMillis,
      Value<String> counts,
      Value<bool> deleted,
      Value<bool> synced,
      Value<int?> updatedAtMillis,
      Value<String?> operation,
      Value<int> rowid,
    });

class $$ImportFilesTableFilterComposer
    extends Composer<_$HaLoDatabase, $ImportFilesTable> {
  $$ImportFilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filename => $composableBuilder(
    column: $table.filename,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get format => $composableBuilder(
    column: $table.format,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get byteSize => $composableBuilder(
    column: $table.byteSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get headers => $composableBuilder(
    column: $table.headers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get device => $composableBuilder(
    column: $table.device,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get importedAtMillis => $composableBuilder(
    column: $table.importedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get counts => $composableBuilder(
    column: $table.counts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ImportFilesTableOrderingComposer
    extends Composer<_$HaLoDatabase, $ImportFilesTable> {
  $$ImportFilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filename => $composableBuilder(
    column: $table.filename,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get format => $composableBuilder(
    column: $table.format,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get byteSize => $composableBuilder(
    column: $table.byteSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get headers => $composableBuilder(
    column: $table.headers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get device => $composableBuilder(
    column: $table.device,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get importedAtMillis => $composableBuilder(
    column: $table.importedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get counts => $composableBuilder(
    column: $table.counts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ImportFilesTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $ImportFilesTable> {
  $$ImportFilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get filename =>
      $composableBuilder(column: $table.filename, builder: (column) => column);

  GeneratedColumn<String> get format =>
      $composableBuilder(column: $table.format, builder: (column) => column);

  GeneratedColumn<String> get sha256 =>
      $composableBuilder(column: $table.sha256, builder: (column) => column);

  GeneratedColumn<int> get byteSize =>
      $composableBuilder(column: $table.byteSize, builder: (column) => column);

  GeneratedColumn<String> get headers =>
      $composableBuilder(column: $table.headers, builder: (column) => column);

  GeneratedColumn<String> get device =>
      $composableBuilder(column: $table.device, builder: (column) => column);

  GeneratedColumn<int> get importedAtMillis => $composableBuilder(
    column: $table.importedAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get counts =>
      $composableBuilder(column: $table.counts, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);

  GeneratedColumn<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);
}

class $$ImportFilesTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $ImportFilesTable,
          ImportFileRow,
          $$ImportFilesTableFilterComposer,
          $$ImportFilesTableOrderingComposer,
          $$ImportFilesTableAnnotationComposer,
          $$ImportFilesTableCreateCompanionBuilder,
          $$ImportFilesTableUpdateCompanionBuilder,
          (
            ImportFileRow,
            BaseReferences<_$HaLoDatabase, $ImportFilesTable, ImportFileRow>,
          ),
          ImportFileRow,
          PrefetchHooks Function()
        > {
  $$ImportFilesTableTableManager(_$HaLoDatabase db, $ImportFilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ImportFilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ImportFilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ImportFilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> filename = const Value.absent(),
                Value<String> format = const Value.absent(),
                Value<String> sha256 = const Value.absent(),
                Value<int> byteSize = const Value.absent(),
                Value<String> headers = const Value.absent(),
                Value<String?> device = const Value.absent(),
                Value<int> importedAtMillis = const Value.absent(),
                Value<String> counts = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<int?> updatedAtMillis = const Value.absent(),
                Value<String?> operation = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ImportFilesCompanion(
                uuid: uuid,
                filename: filename,
                format: format,
                sha256: sha256,
                byteSize: byteSize,
                headers: headers,
                device: device,
                importedAtMillis: importedAtMillis,
                counts: counts,
                deleted: deleted,
                synced: synced,
                updatedAtMillis: updatedAtMillis,
                operation: operation,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String filename,
                required String format,
                required String sha256,
                required int byteSize,
                Value<String> headers = const Value.absent(),
                Value<String?> device = const Value.absent(),
                required int importedAtMillis,
                Value<String> counts = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<int?> updatedAtMillis = const Value.absent(),
                Value<String?> operation = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ImportFilesCompanion.insert(
                uuid: uuid,
                filename: filename,
                format: format,
                sha256: sha256,
                byteSize: byteSize,
                headers: headers,
                device: device,
                importedAtMillis: importedAtMillis,
                counts: counts,
                deleted: deleted,
                synced: synced,
                updatedAtMillis: updatedAtMillis,
                operation: operation,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ImportFilesTable, ImportFileRow>(table),
                  BaseReferences<
                    _$HaLoDatabase,
                    $ImportFilesTable,
                    ImportFileRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ImportFilesTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $ImportFilesTable,
      ImportFileRow,
      $$ImportFilesTableFilterComposer,
      $$ImportFilesTableOrderingComposer,
      $$ImportFilesTableAnnotationComposer,
      $$ImportFilesTableCreateCompanionBuilder,
      $$ImportFilesTableUpdateCompanionBuilder,
      (
        ImportFileRow,
        BaseReferences<_$HaLoDatabase, $ImportFilesTable, ImportFileRow>,
      ),
      ImportFileRow,
      PrefetchHooks Function()
    >;
typedef $$PendingImportCopiesTableCreateCompanionBuilder =
    PendingImportCopiesCompanion Function({
      required String sha256,
      required Uint8List gzip,
      required int createdAtMillis,
      Value<int> rowid,
    });
typedef $$PendingImportCopiesTableUpdateCompanionBuilder =
    PendingImportCopiesCompanion Function({
      Value<String> sha256,
      Value<Uint8List> gzip,
      Value<int> createdAtMillis,
      Value<int> rowid,
    });

class $$PendingImportCopiesTableFilterComposer
    extends Composer<_$HaLoDatabase, $PendingImportCopiesTable> {
  $$PendingImportCopiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get gzip => $composableBuilder(
    column: $table.gzip,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtMillis => $composableBuilder(
    column: $table.createdAtMillis,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PendingImportCopiesTableOrderingComposer
    extends Composer<_$HaLoDatabase, $PendingImportCopiesTable> {
  $$PendingImportCopiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get sha256 => $composableBuilder(
    column: $table.sha256,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get gzip => $composableBuilder(
    column: $table.gzip,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtMillis => $composableBuilder(
    column: $table.createdAtMillis,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PendingImportCopiesTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $PendingImportCopiesTable> {
  $$PendingImportCopiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get sha256 =>
      $composableBuilder(column: $table.sha256, builder: (column) => column);

  GeneratedColumn<Uint8List> get gzip =>
      $composableBuilder(column: $table.gzip, builder: (column) => column);

  GeneratedColumn<int> get createdAtMillis => $composableBuilder(
    column: $table.createdAtMillis,
    builder: (column) => column,
  );
}

class $$PendingImportCopiesTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $PendingImportCopiesTable,
          PendingImportCopyRow,
          $$PendingImportCopiesTableFilterComposer,
          $$PendingImportCopiesTableOrderingComposer,
          $$PendingImportCopiesTableAnnotationComposer,
          $$PendingImportCopiesTableCreateCompanionBuilder,
          $$PendingImportCopiesTableUpdateCompanionBuilder,
          (
            PendingImportCopyRow,
            BaseReferences<
              _$HaLoDatabase,
              $PendingImportCopiesTable,
              PendingImportCopyRow
            >,
          ),
          PendingImportCopyRow,
          PrefetchHooks Function()
        > {
  $$PendingImportCopiesTableTableManager(
    _$HaLoDatabase db,
    $PendingImportCopiesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PendingImportCopiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PendingImportCopiesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PendingImportCopiesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> sha256 = const Value.absent(),
                Value<Uint8List> gzip = const Value.absent(),
                Value<int> createdAtMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PendingImportCopiesCompanion(
                sha256: sha256,
                gzip: gzip,
                createdAtMillis: createdAtMillis,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String sha256,
                required Uint8List gzip,
                required int createdAtMillis,
                Value<int> rowid = const Value.absent(),
              }) => PendingImportCopiesCompanion.insert(
                sha256: sha256,
                gzip: gzip,
                createdAtMillis: createdAtMillis,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PendingImportCopiesTable, PendingImportCopyRow>(
                    table,
                  ),
                  BaseReferences<
                    _$HaLoDatabase,
                    $PendingImportCopiesTable,
                    PendingImportCopyRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PendingImportCopiesTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $PendingImportCopiesTable,
      PendingImportCopyRow,
      $$PendingImportCopiesTableFilterComposer,
      $$PendingImportCopiesTableOrderingComposer,
      $$PendingImportCopiesTableAnnotationComposer,
      $$PendingImportCopiesTableCreateCompanionBuilder,
      $$PendingImportCopiesTableUpdateCompanionBuilder,
      (
        PendingImportCopyRow,
        BaseReferences<
          _$HaLoDatabase,
          $PendingImportCopiesTable,
          PendingImportCopyRow
        >,
      ),
      PendingImportCopyRow,
      PrefetchHooks Function()
    >;
typedef $$ExternalIdsTableCreateCompanionBuilder =
    ExternalIdsCompanion Function({
      required String service,
      required String externalId,
      required String qso,
      required String recordKey,
      Value<int> rowid,
    });
typedef $$ExternalIdsTableUpdateCompanionBuilder =
    ExternalIdsCompanion Function({
      Value<String> service,
      Value<String> externalId,
      Value<String> qso,
      Value<String> recordKey,
      Value<int> rowid,
    });

class $$ExternalIdsTableFilterComposer
    extends Composer<_$HaLoDatabase, $ExternalIdsTable> {
  $$ExternalIdsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get service => $composableBuilder(
    column: $table.service,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get qso => $composableBuilder(
    column: $table.qso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordKey => $composableBuilder(
    column: $table.recordKey,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExternalIdsTableOrderingComposer
    extends Composer<_$HaLoDatabase, $ExternalIdsTable> {
  $$ExternalIdsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get service => $composableBuilder(
    column: $table.service,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get qso => $composableBuilder(
    column: $table.qso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordKey => $composableBuilder(
    column: $table.recordKey,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExternalIdsTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $ExternalIdsTable> {
  $$ExternalIdsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get service =>
      $composableBuilder(column: $table.service, builder: (column) => column);

  GeneratedColumn<String> get externalId => $composableBuilder(
    column: $table.externalId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get qso =>
      $composableBuilder(column: $table.qso, builder: (column) => column);

  GeneratedColumn<String> get recordKey =>
      $composableBuilder(column: $table.recordKey, builder: (column) => column);
}

class $$ExternalIdsTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $ExternalIdsTable,
          ExternalIdRow,
          $$ExternalIdsTableFilterComposer,
          $$ExternalIdsTableOrderingComposer,
          $$ExternalIdsTableAnnotationComposer,
          $$ExternalIdsTableCreateCompanionBuilder,
          $$ExternalIdsTableUpdateCompanionBuilder,
          (
            ExternalIdRow,
            BaseReferences<_$HaLoDatabase, $ExternalIdsTable, ExternalIdRow>,
          ),
          ExternalIdRow,
          PrefetchHooks Function()
        > {
  $$ExternalIdsTableTableManager(_$HaLoDatabase db, $ExternalIdsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExternalIdsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExternalIdsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExternalIdsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> service = const Value.absent(),
                Value<String> externalId = const Value.absent(),
                Value<String> qso = const Value.absent(),
                Value<String> recordKey = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExternalIdsCompanion(
                service: service,
                externalId: externalId,
                qso: qso,
                recordKey: recordKey,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String service,
                required String externalId,
                required String qso,
                required String recordKey,
                Value<int> rowid = const Value.absent(),
              }) => ExternalIdsCompanion.insert(
                service: service,
                externalId: externalId,
                qso: qso,
                recordKey: recordKey,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExternalIdsTable, ExternalIdRow>(table),
                  BaseReferences<
                    _$HaLoDatabase,
                    $ExternalIdsTable,
                    ExternalIdRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExternalIdsTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $ExternalIdsTable,
      ExternalIdRow,
      $$ExternalIdsTableFilterComposer,
      $$ExternalIdsTableOrderingComposer,
      $$ExternalIdsTableAnnotationComposer,
      $$ExternalIdsTableCreateCompanionBuilder,
      $$ExternalIdsTableUpdateCompanionBuilder,
      (
        ExternalIdRow,
        BaseReferences<_$HaLoDatabase, $ExternalIdsTable, ExternalIdRow>,
      ),
      ExternalIdRow,
      PrefetchHooks Function()
    >;
typedef $$SharedOperationsTableCreateCompanionBuilder =
    SharedOperationsCompanion Function({
      required String uuid,
      required String role,
      Value<String?> level,
      Value<String?> status,
      Value<bool> removed,
      required String state,
      Value<String?> ownerTag,
      Value<String?> ownerCall,
      Value<String?> code,
      Value<String?> pendingSharing,
      required String learnedFrom,
      Value<int?> unknownToLofiSinceMillis,
      Value<String?> copy,
      Value<int> rowid,
    });
typedef $$SharedOperationsTableUpdateCompanionBuilder =
    SharedOperationsCompanion Function({
      Value<String> uuid,
      Value<String> role,
      Value<String?> level,
      Value<String?> status,
      Value<bool> removed,
      Value<String> state,
      Value<String?> ownerTag,
      Value<String?> ownerCall,
      Value<String?> code,
      Value<String?> pendingSharing,
      Value<String> learnedFrom,
      Value<int?> unknownToLofiSinceMillis,
      Value<String?> copy,
      Value<int> rowid,
    });

class $$SharedOperationsTableFilterComposer
    extends Composer<_$HaLoDatabase, $SharedOperationsTable> {
  $$SharedOperationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get removed => $composableBuilder(
    column: $table.removed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerTag => $composableBuilder(
    column: $table.ownerTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerCall => $composableBuilder(
    column: $table.ownerCall,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pendingSharing => $composableBuilder(
    column: $table.pendingSharing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get learnedFrom => $composableBuilder(
    column: $table.learnedFrom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unknownToLofiSinceMillis => $composableBuilder(
    column: $table.unknownToLofiSinceMillis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get copy => $composableBuilder(
    column: $table.copy,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SharedOperationsTableOrderingComposer
    extends Composer<_$HaLoDatabase, $SharedOperationsTable> {
  $$SharedOperationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get removed => $composableBuilder(
    column: $table.removed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerTag => $composableBuilder(
    column: $table.ownerTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerCall => $composableBuilder(
    column: $table.ownerCall,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pendingSharing => $composableBuilder(
    column: $table.pendingSharing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get learnedFrom => $composableBuilder(
    column: $table.learnedFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unknownToLofiSinceMillis => $composableBuilder(
    column: $table.unknownToLofiSinceMillis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get copy => $composableBuilder(
    column: $table.copy,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SharedOperationsTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $SharedOperationsTable> {
  $$SharedOperationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get removed =>
      $composableBuilder(column: $table.removed, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get ownerTag =>
      $composableBuilder(column: $table.ownerTag, builder: (column) => column);

  GeneratedColumn<String> get ownerCall =>
      $composableBuilder(column: $table.ownerCall, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get pendingSharing => $composableBuilder(
    column: $table.pendingSharing,
    builder: (column) => column,
  );

  GeneratedColumn<String> get learnedFrom => $composableBuilder(
    column: $table.learnedFrom,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unknownToLofiSinceMillis => $composableBuilder(
    column: $table.unknownToLofiSinceMillis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get copy =>
      $composableBuilder(column: $table.copy, builder: (column) => column);
}

class $$SharedOperationsTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $SharedOperationsTable,
          SharedOperationRow,
          $$SharedOperationsTableFilterComposer,
          $$SharedOperationsTableOrderingComposer,
          $$SharedOperationsTableAnnotationComposer,
          $$SharedOperationsTableCreateCompanionBuilder,
          $$SharedOperationsTableUpdateCompanionBuilder,
          (
            SharedOperationRow,
            BaseReferences<
              _$HaLoDatabase,
              $SharedOperationsTable,
              SharedOperationRow
            >,
          ),
          SharedOperationRow,
          PrefetchHooks Function()
        > {
  $$SharedOperationsTableTableManager(
    _$HaLoDatabase db,
    $SharedOperationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SharedOperationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SharedOperationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SharedOperationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String?> level = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<bool> removed = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<String?> ownerTag = const Value.absent(),
                Value<String?> ownerCall = const Value.absent(),
                Value<String?> code = const Value.absent(),
                Value<String?> pendingSharing = const Value.absent(),
                Value<String> learnedFrom = const Value.absent(),
                Value<int?> unknownToLofiSinceMillis = const Value.absent(),
                Value<String?> copy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SharedOperationsCompanion(
                uuid: uuid,
                role: role,
                level: level,
                status: status,
                removed: removed,
                state: state,
                ownerTag: ownerTag,
                ownerCall: ownerCall,
                code: code,
                pendingSharing: pendingSharing,
                learnedFrom: learnedFrom,
                unknownToLofiSinceMillis: unknownToLofiSinceMillis,
                copy: copy,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String role,
                Value<String?> level = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<bool> removed = const Value.absent(),
                required String state,
                Value<String?> ownerTag = const Value.absent(),
                Value<String?> ownerCall = const Value.absent(),
                Value<String?> code = const Value.absent(),
                Value<String?> pendingSharing = const Value.absent(),
                required String learnedFrom,
                Value<int?> unknownToLofiSinceMillis = const Value.absent(),
                Value<String?> copy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SharedOperationsCompanion.insert(
                uuid: uuid,
                role: role,
                level: level,
                status: status,
                removed: removed,
                state: state,
                ownerTag: ownerTag,
                ownerCall: ownerCall,
                code: code,
                pendingSharing: pendingSharing,
                learnedFrom: learnedFrom,
                unknownToLofiSinceMillis: unknownToLofiSinceMillis,
                copy: copy,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SharedOperationsTable, SharedOperationRow>(
                    table,
                  ),
                  BaseReferences<
                    _$HaLoDatabase,
                    $SharedOperationsTable,
                    SharedOperationRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SharedOperationsTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $SharedOperationsTable,
      SharedOperationRow,
      $$SharedOperationsTableFilterComposer,
      $$SharedOperationsTableOrderingComposer,
      $$SharedOperationsTableAnnotationComposer,
      $$SharedOperationsTableCreateCompanionBuilder,
      $$SharedOperationsTableUpdateCompanionBuilder,
      (
        SharedOperationRow,
        BaseReferences<
          _$HaLoDatabase,
          $SharedOperationsTable,
          SharedOperationRow
        >,
      ),
      SharedOperationRow,
      PrefetchHooks Function()
    >;
typedef $$SharedMembersTableCreateCompanionBuilder =
    SharedMembersCompanion Function({
      required String operation,
      required String deviceTag,
      Value<String> data,
      Value<bool> synced,
      Value<int?> updatedAtMillis,
      Value<int> rowid,
    });
typedef $$SharedMembersTableUpdateCompanionBuilder =
    SharedMembersCompanion Function({
      Value<String> operation,
      Value<String> deviceTag,
      Value<String> data,
      Value<bool> synced,
      Value<int?> updatedAtMillis,
      Value<int> rowid,
    });

class $$SharedMembersTableFilterComposer
    extends Composer<_$HaLoDatabase, $SharedMembersTable> {
  $$SharedMembersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceTag => $composableBuilder(
    column: $table.deviceTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SharedMembersTableOrderingComposer
    extends Composer<_$HaLoDatabase, $SharedMembersTable> {
  $$SharedMembersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceTag => $composableBuilder(
    column: $table.deviceTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SharedMembersTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $SharedMembersTable> {
  $$SharedMembersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get deviceTag =>
      $composableBuilder(column: $table.deviceTag, builder: (column) => column);

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);

  GeneratedColumn<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => column,
  );
}

class $$SharedMembersTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $SharedMembersTable,
          SharedMemberRow,
          $$SharedMembersTableFilterComposer,
          $$SharedMembersTableOrderingComposer,
          $$SharedMembersTableAnnotationComposer,
          $$SharedMembersTableCreateCompanionBuilder,
          $$SharedMembersTableUpdateCompanionBuilder,
          (
            SharedMemberRow,
            BaseReferences<
              _$HaLoDatabase,
              $SharedMembersTable,
              SharedMemberRow
            >,
          ),
          SharedMemberRow,
          PrefetchHooks Function()
        > {
  $$SharedMembersTableTableManager(_$HaLoDatabase db, $SharedMembersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SharedMembersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SharedMembersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SharedMembersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> operation = const Value.absent(),
                Value<String> deviceTag = const Value.absent(),
                Value<String> data = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<int?> updatedAtMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SharedMembersCompanion(
                operation: operation,
                deviceTag: deviceTag,
                data: data,
                synced: synced,
                updatedAtMillis: updatedAtMillis,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String operation,
                required String deviceTag,
                Value<String> data = const Value.absent(),
                Value<bool> synced = const Value.absent(),
                Value<int?> updatedAtMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SharedMembersCompanion.insert(
                operation: operation,
                deviceTag: deviceTag,
                data: data,
                synced: synced,
                updatedAtMillis: updatedAtMillis,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SharedMembersTable, SharedMemberRow>(table),
                  BaseReferences<
                    _$HaLoDatabase,
                    $SharedMembersTable,
                    SharedMemberRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SharedMembersTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $SharedMembersTable,
      SharedMemberRow,
      $$SharedMembersTableFilterComposer,
      $$SharedMembersTableOrderingComposer,
      $$SharedMembersTableAnnotationComposer,
      $$SharedMembersTableCreateCompanionBuilder,
      $$SharedMembersTableUpdateCompanionBuilder,
      (
        SharedMemberRow,
        BaseReferences<_$HaLoDatabase, $SharedMembersTable, SharedMemberRow>,
      ),
      SharedMemberRow,
      PrefetchHooks Function()
    >;
typedef $$SharedRecoveriesTableCreateCompanionBuilder =
    SharedRecoveriesCompanion Function({
      required String operation,
      required String ownerTag,
      required int confirmedAtMillis,
      Value<int> rowid,
    });
typedef $$SharedRecoveriesTableUpdateCompanionBuilder =
    SharedRecoveriesCompanion Function({
      Value<String> operation,
      Value<String> ownerTag,
      Value<int> confirmedAtMillis,
      Value<int> rowid,
    });

class $$SharedRecoveriesTableFilterComposer
    extends Composer<_$HaLoDatabase, $SharedRecoveriesTable> {
  $$SharedRecoveriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerTag => $composableBuilder(
    column: $table.ownerTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get confirmedAtMillis => $composableBuilder(
    column: $table.confirmedAtMillis,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SharedRecoveriesTableOrderingComposer
    extends Composer<_$HaLoDatabase, $SharedRecoveriesTable> {
  $$SharedRecoveriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerTag => $composableBuilder(
    column: $table.ownerTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get confirmedAtMillis => $composableBuilder(
    column: $table.confirmedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SharedRecoveriesTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $SharedRecoveriesTable> {
  $$SharedRecoveriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get ownerTag =>
      $composableBuilder(column: $table.ownerTag, builder: (column) => column);

  GeneratedColumn<int> get confirmedAtMillis => $composableBuilder(
    column: $table.confirmedAtMillis,
    builder: (column) => column,
  );
}

class $$SharedRecoveriesTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $SharedRecoveriesTable,
          SharedRecoveryRow,
          $$SharedRecoveriesTableFilterComposer,
          $$SharedRecoveriesTableOrderingComposer,
          $$SharedRecoveriesTableAnnotationComposer,
          $$SharedRecoveriesTableCreateCompanionBuilder,
          $$SharedRecoveriesTableUpdateCompanionBuilder,
          (
            SharedRecoveryRow,
            BaseReferences<
              _$HaLoDatabase,
              $SharedRecoveriesTable,
              SharedRecoveryRow
            >,
          ),
          SharedRecoveryRow,
          PrefetchHooks Function()
        > {
  $$SharedRecoveriesTableTableManager(
    _$HaLoDatabase db,
    $SharedRecoveriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SharedRecoveriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SharedRecoveriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SharedRecoveriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> operation = const Value.absent(),
                Value<String> ownerTag = const Value.absent(),
                Value<int> confirmedAtMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SharedRecoveriesCompanion(
                operation: operation,
                ownerTag: ownerTag,
                confirmedAtMillis: confirmedAtMillis,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String operation,
                required String ownerTag,
                required int confirmedAtMillis,
                Value<int> rowid = const Value.absent(),
              }) => SharedRecoveriesCompanion.insert(
                operation: operation,
                ownerTag: ownerTag,
                confirmedAtMillis: confirmedAtMillis,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SharedRecoveriesTable, SharedRecoveryRow>(table),
                  BaseReferences<
                    _$HaLoDatabase,
                    $SharedRecoveriesTable,
                    SharedRecoveryRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SharedRecoveriesTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $SharedRecoveriesTable,
      SharedRecoveryRow,
      $$SharedRecoveriesTableFilterComposer,
      $$SharedRecoveriesTableOrderingComposer,
      $$SharedRecoveriesTableAnnotationComposer,
      $$SharedRecoveriesTableCreateCompanionBuilder,
      $$SharedRecoveriesTableUpdateCompanionBuilder,
      (
        SharedRecoveryRow,
        BaseReferences<
          _$HaLoDatabase,
          $SharedRecoveriesTable,
          SharedRecoveryRow
        >,
      ),
      SharedRecoveryRow,
      PrefetchHooks Function()
    >;
typedef $$DraftsTableCreateCompanionBuilder =
    DraftsCompanion Function({
      required String operation,
      required String radioSet,
      required String data,
      required int updatedAtMillis,
      Value<int> rowid,
    });
typedef $$DraftsTableUpdateCompanionBuilder =
    DraftsCompanion Function({
      Value<String> operation,
      Value<String> radioSet,
      Value<String> data,
      Value<int> updatedAtMillis,
      Value<int> rowid,
    });

class $$DraftsTableFilterComposer
    extends Composer<_$HaLoDatabase, $DraftsTable> {
  $$DraftsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get radioSet => $composableBuilder(
    column: $table.radioSet,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DraftsTableOrderingComposer
    extends Composer<_$HaLoDatabase, $DraftsTable> {
  $$DraftsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get radioSet => $composableBuilder(
    column: $table.radioSet,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DraftsTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $DraftsTable> {
  $$DraftsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get radioSet =>
      $composableBuilder(column: $table.radioSet, builder: (column) => column);

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<int> get updatedAtMillis => $composableBuilder(
    column: $table.updatedAtMillis,
    builder: (column) => column,
  );
}

class $$DraftsTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $DraftsTable,
          DraftRow,
          $$DraftsTableFilterComposer,
          $$DraftsTableOrderingComposer,
          $$DraftsTableAnnotationComposer,
          $$DraftsTableCreateCompanionBuilder,
          $$DraftsTableUpdateCompanionBuilder,
          (DraftRow, BaseReferences<_$HaLoDatabase, $DraftsTable, DraftRow>),
          DraftRow,
          PrefetchHooks Function()
        > {
  $$DraftsTableTableManager(_$HaLoDatabase db, $DraftsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DraftsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DraftsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DraftsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> operation = const Value.absent(),
                Value<String> radioSet = const Value.absent(),
                Value<String> data = const Value.absent(),
                Value<int> updatedAtMillis = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DraftsCompanion(
                operation: operation,
                radioSet: radioSet,
                data: data,
                updatedAtMillis: updatedAtMillis,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String operation,
                required String radioSet,
                required String data,
                required int updatedAtMillis,
                Value<int> rowid = const Value.absent(),
              }) => DraftsCompanion.insert(
                operation: operation,
                radioSet: radioSet,
                data: data,
                updatedAtMillis: updatedAtMillis,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DraftsTable, DraftRow>(table),
                  BaseReferences<_$HaLoDatabase, $DraftsTable, DraftRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DraftsTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $DraftsTable,
      DraftRow,
      $$DraftsTableFilterComposer,
      $$DraftsTableOrderingComposer,
      $$DraftsTableAnnotationComposer,
      $$DraftsTableCreateCompanionBuilder,
      $$DraftsTableUpdateCompanionBuilder,
      (DraftRow, BaseReferences<_$HaLoDatabase, $DraftsTable, DraftRow>),
      DraftRow,
      PrefetchHooks Function()
    >;
typedef $$LocalStampsTableCreateCompanionBuilder =
    LocalStampsCompanion Function({Value<int> id, required int value});
typedef $$LocalStampsTableUpdateCompanionBuilder =
    LocalStampsCompanion Function({Value<int> id, Value<int> value});

class $$LocalStampsTableFilterComposer
    extends Composer<_$HaLoDatabase, $LocalStampsTable> {
  $$LocalStampsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalStampsTableOrderingComposer
    extends Composer<_$HaLoDatabase, $LocalStampsTable> {
  $$LocalStampsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalStampsTableAnnotationComposer
    extends Composer<_$HaLoDatabase, $LocalStampsTable> {
  $$LocalStampsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$LocalStampsTableTableManager
    extends
        RootTableManager<
          _$HaLoDatabase,
          $LocalStampsTable,
          LocalStamp,
          $$LocalStampsTableFilterComposer,
          $$LocalStampsTableOrderingComposer,
          $$LocalStampsTableAnnotationComposer,
          $$LocalStampsTableCreateCompanionBuilder,
          $$LocalStampsTableUpdateCompanionBuilder,
          (
            LocalStamp,
            BaseReferences<_$HaLoDatabase, $LocalStampsTable, LocalStamp>,
          ),
          LocalStamp,
          PrefetchHooks Function()
        > {
  $$LocalStampsTableTableManager(_$HaLoDatabase db, $LocalStampsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalStampsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalStampsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalStampsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> value = const Value.absent(),
              }) => LocalStampsCompanion(id: id, value: value),
          createCompanionCallback:
              ({Value<int> id = const Value.absent(), required int value}) =>
                  LocalStampsCompanion.insert(id: id, value: value),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalStampsTable, LocalStamp>(table),
                  BaseReferences<_$HaLoDatabase, $LocalStampsTable, LocalStamp>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalStampsTableProcessedTableManager =
    ProcessedTableManager<
      _$HaLoDatabase,
      $LocalStampsTable,
      LocalStamp,
      $$LocalStampsTableFilterComposer,
      $$LocalStampsTableOrderingComposer,
      $$LocalStampsTableAnnotationComposer,
      $$LocalStampsTableCreateCompanionBuilder,
      $$LocalStampsTableUpdateCompanionBuilder,
      (
        LocalStamp,
        BaseReferences<_$HaLoDatabase, $LocalStampsTable, LocalStamp>,
      ),
      LocalStamp,
      PrefetchHooks Function()
    >;

class $HaLoDatabaseManager {
  final _$HaLoDatabase _db;
  $HaLoDatabaseManager(this._db);
  $$OperationsTableTableManager get operations =>
      $$OperationsTableTableManager(_db, _db.operations);
  $$QsosTableTableManager get qsos => $$QsosTableTableManager(_db, _db.qsos);
  $$OperationsBackupTableTableManager get operationsBackup =>
      $$OperationsBackupTableTableManager(_db, _db.operationsBackup);
  $$QsosBackupTableTableManager get qsosBackup =>
      $$QsosBackupTableTableManager(_db, _db.qsosBackup);
  $$LookupsTableTableManager get lookups =>
      $$LookupsTableTableManager(_db, _db.lookups);
  $$SequencesTableTableManager get sequences =>
      $$SequencesTableTableManager(_db, _db.sequences);
  $$InboundCapturesTableTableManager get inboundCaptures =>
      $$InboundCapturesTableTableManager(_db, _db.inboundCaptures);
  $$PeerEventsTableTableManager get peerEvents =>
      $$PeerEventsTableTableManager(_db, _db.peerEvents);
  $$PeerCursorsTableTableManager get peerCursors =>
      $$PeerCursorsTableTableManager(_db, _db.peerCursors);
  $$PeerGuestsTableTableManager get peerGuests =>
      $$PeerGuestsTableTableManager(_db, _db.peerGuests);
  $$ClaimsTableTableManager get claims =>
      $$ClaimsTableTableManager(_db, _db.claims);
  $$ReviewSetsTableTableManager get reviewSets =>
      $$ReviewSetsTableTableManager(_db, _db.reviewSets);
  $$ImportFilesTableTableManager get importFiles =>
      $$ImportFilesTableTableManager(_db, _db.importFiles);
  $$PendingImportCopiesTableTableManager get pendingImportCopies =>
      $$PendingImportCopiesTableTableManager(_db, _db.pendingImportCopies);
  $$ExternalIdsTableTableManager get externalIds =>
      $$ExternalIdsTableTableManager(_db, _db.externalIds);
  $$SharedOperationsTableTableManager get sharedOperations =>
      $$SharedOperationsTableTableManager(_db, _db.sharedOperations);
  $$SharedMembersTableTableManager get sharedMembers =>
      $$SharedMembersTableTableManager(_db, _db.sharedMembers);
  $$SharedRecoveriesTableTableManager get sharedRecoveries =>
      $$SharedRecoveriesTableTableManager(_db, _db.sharedRecoveries);
  $$DraftsTableTableManager get drafts =>
      $$DraftsTableTableManager(_db, _db.drafts);
  $$LocalStampsTableTableManager get localStamps =>
      $$LocalStampsTableTableManager(_db, _db.localStamps);
}
