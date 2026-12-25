/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:haatho_server/src/generated/protocol.dart' as _iy3n4vxr;
import 'package:serverpod/serverpod.dart' as _is;

/// A one-tap question the agent sent to the phones in a zone.
abstract class CrowdCheck
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CrowdCheck._({
    this.id,
    required this.roomId,
    required this.incidentId,
    this.zone,
    required this.question,
    required this.isOpen,
    required this.closesAt,
    required this.askedIds,
    int? yes,
    int? no,
    int? unsure,
    DateTime? createdAt,
  }) : yes = yes ?? 0,
       no = no ?? 0,
       unsure = unsure ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory CrowdCheck({
    int? id,
    required int roomId,
    required int incidentId,
    String? zone,
    required String question,
    required bool isOpen,
    required DateTime closesAt,
    required List<int> askedIds,
    int? yes,
    int? no,
    int? unsure,
    DateTime? createdAt,
  }) = _CrowdCheckImpl;

  factory CrowdCheck.fromJson(Map<String, dynamic> jsonSerialization) {
    return CrowdCheck(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      incidentId: jsonSerialization['incidentId'] as int,
      zone: jsonSerialization['zone'] as String?,
      question: jsonSerialization['question'] as String,
      isOpen: _is.BoolJsonExtension.fromJson(jsonSerialization['isOpen']),
      closesAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['closesAt'],
      ),
      askedIds: _iy3n4vxr.Protocol().deserialize<List<int>>(
        jsonSerialization['askedIds'],
      ),
      yes: jsonSerialization['yes'] as int?,
      no: jsonSerialization['no'] as int?,
      unsure: jsonSerialization['unsure'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = CrowdCheckTable();

  static const db = CrowdCheckRepository._();

  @override
  int? id;

  int roomId;

  int incidentId;

  /// Null means every zone.
  String? zone;

  String question;

  bool isOpen;

  DateTime closesAt;

  /// Who was asked, so late joiners do not change the result.
  List<int> askedIds;

  int yes;

  int no;

  int unsure;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CrowdCheck]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CrowdCheck copyWith({
    int? id,
    int? roomId,
    int? incidentId,
    String? zone,
    String? question,
    bool? isOpen,
    DateTime? closesAt,
    List<int>? askedIds,
    int? yes,
    int? no,
    int? unsure,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CrowdCheck',
      if (id != null) 'id': id,
      'roomId': roomId,
      'incidentId': incidentId,
      if (zone != null) 'zone': zone,
      'question': question,
      'isOpen': isOpen,
      'closesAt': closesAt.toJson(),
      'askedIds': askedIds.toJson(),
      'yes': yes,
      'no': no,
      'unsure': unsure,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CrowdCheck',
      if (id != null) 'id': id,
      'roomId': roomId,
      'incidentId': incidentId,
      if (zone != null) 'zone': zone,
      'question': question,
      'isOpen': isOpen,
      'closesAt': closesAt.toJson(),
      'askedIds': askedIds.toJson(),
      'yes': yes,
      'no': no,
      'unsure': unsure,
      'createdAt': createdAt.toJson(),
    };
  }

  static CrowdCheckInclude include() {
    return CrowdCheckInclude._();
  }

  static CrowdCheckIncludeList includeList({
    _is.WhereExpressionBuilder<CrowdCheckTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CrowdCheckTable>? orderBy,
    _is.OrderByListBuilder<CrowdCheckTable>? orderByList,
    CrowdCheckInclude? include,
  }) {
    return CrowdCheckIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CrowdCheck.t),
      orderByList: orderByList?.call(CrowdCheck.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CrowdCheckImpl extends CrowdCheck {
  _CrowdCheckImpl({
    int? id,
    required int roomId,
    required int incidentId,
    String? zone,
    required String question,
    required bool isOpen,
    required DateTime closesAt,
    required List<int> askedIds,
    int? yes,
    int? no,
    int? unsure,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         incidentId: incidentId,
         zone: zone,
         question: question,
         isOpen: isOpen,
         closesAt: closesAt,
         askedIds: askedIds,
         yes: yes,
         no: no,
         unsure: unsure,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CrowdCheck]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CrowdCheck copyWith({
    Object? id = _Undefined,
    int? roomId,
    int? incidentId,
    Object? zone = _Undefined,
    String? question,
    bool? isOpen,
    DateTime? closesAt,
    List<int>? askedIds,
    int? yes,
    int? no,
    int? unsure,
    DateTime? createdAt,
  }) {
    return CrowdCheck(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      incidentId: incidentId ?? this.incidentId,
      zone: zone is String? ? zone : this.zone,
      question: question ?? this.question,
      isOpen: isOpen ?? this.isOpen,
      closesAt: closesAt ?? this.closesAt,
      askedIds: askedIds ?? this.askedIds.map((e0) => e0).toList(),
      yes: yes ?? this.yes,
      no: no ?? this.no,
      unsure: unsure ?? this.unsure,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CrowdCheckUpdateTable extends _is.UpdateTable<CrowdCheckTable> {
  CrowdCheckUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<int, int> incidentId(int value) => _is.ColumnValue(
    table.incidentId,
    value,
  );

  _is.ColumnValue<String, String> zone(String? value) => _is.ColumnValue(
    table.zone,
    value,
  );

  _is.ColumnValue<String, String> question(String value) => _is.ColumnValue(
    table.question,
    value,
  );

  _is.ColumnValue<bool, bool> isOpen(bool value) => _is.ColumnValue(
    table.isOpen,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> closesAt(DateTime value) =>
      _is.ColumnValue(
        table.closesAt,
        value,
      );

  _is.ColumnValue<List<int>, List<int>> askedIds(List<int> value) =>
      _is.ColumnValue(
        table.askedIds,
        value,
      );

  _is.ColumnValue<int, int> yes(int value) => _is.ColumnValue(
    table.yes,
    value,
  );

  _is.ColumnValue<int, int> no(int value) => _is.ColumnValue(
    table.no,
    value,
  );

  _is.ColumnValue<int, int> unsure(int value) => _is.ColumnValue(
    table.unsure,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CrowdCheckTable extends _is.Table<int?> {
  CrowdCheckTable({super.tableRelation}) : super(tableName: 'crowd_check') {
    updateTable = CrowdCheckUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    incidentId = _is.ColumnInt(
      'incidentId',
      this,
    );
    zone = _is.ColumnString(
      'zone',
      this,
    );
    question = _is.ColumnString(
      'question',
      this,
    );
    isOpen = _is.ColumnBool(
      'isOpen',
      this,
    );
    closesAt = _is.ColumnDateTime(
      'closesAt',
      this,
    );
    askedIds = _is.ColumnSerializable<List<int>>(
      'askedIds',
      this,
    );
    yes = _is.ColumnInt(
      'yes',
      this,
      hasDefault: true,
    );
    no = _is.ColumnInt(
      'no',
      this,
      hasDefault: true,
    );
    unsure = _is.ColumnInt(
      'unsure',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final CrowdCheckUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnInt incidentId;

  /// Null means every zone.
  late final _is.ColumnString zone;

  late final _is.ColumnString question;

  late final _is.ColumnBool isOpen;

  late final _is.ColumnDateTime closesAt;

  /// Who was asked, so late joiners do not change the result.
  late final _is.ColumnSerializable<List<int>> askedIds;

  late final _is.ColumnInt yes;

  late final _is.ColumnInt no;

  late final _is.ColumnInt unsure;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    incidentId,
    zone,
    question,
    isOpen,
    closesAt,
    askedIds,
    yes,
    no,
    unsure,
    createdAt,
  ];
}

class CrowdCheckInclude extends _is.IncludeObject {
  CrowdCheckInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CrowdCheck.t;
}

class CrowdCheckIncludeList extends _is.IncludeList {
  CrowdCheckIncludeList._({
    _is.WhereExpressionBuilder<CrowdCheckTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CrowdCheck.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CrowdCheck.t;
}

class CrowdCheckRepository {
  const CrowdCheckRepository._();

  /// Returns a list of [CrowdCheck]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<CrowdCheck>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CrowdCheckTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CrowdCheckTable>? orderBy,
    _is.OrderByListBuilder<CrowdCheckTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CrowdCheck>(
      where: where?.call(CrowdCheck.t),
      orderBy: orderBy?.call(CrowdCheck.t),
      orderByList: orderByList?.call(CrowdCheck.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CrowdCheck]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `CrowdCheck.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<CrowdCheck>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CrowdCheckTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CrowdCheckTable>? orderBy,
    _is.OrderByListBuilder<CrowdCheckTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CrowdCheck>(
      where: where?.call(CrowdCheck.t),
      orderBy: orderBy?.call(CrowdCheck.t),
      orderByList: orderByList?.call(CrowdCheck.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CrowdCheck] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<CrowdCheck?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CrowdCheckTable>? where,
    int? offset,
    _is.OrderByBuilder<CrowdCheckTable>? orderBy,
    _is.OrderByListBuilder<CrowdCheckTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CrowdCheck>(
      where: where?.call(CrowdCheck.t),
      orderBy: orderBy?.call(CrowdCheck.t),
      orderByList: orderByList?.call(CrowdCheck.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CrowdCheck] by its [id] or null if no such row exists.
  Future<CrowdCheck?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CrowdCheck>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CrowdCheck]s in the list and returns the inserted rows.
  ///
  /// The returned [CrowdCheck]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CrowdCheck>> insert(
    _is.DatabaseSession session,
    List<CrowdCheck> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CrowdCheck>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CrowdCheck] and returns the inserted row.
  ///
  /// The returned [CrowdCheck] will have its `id` field set.
  Future<CrowdCheck> insertRow(
    _is.DatabaseSession session,
    CrowdCheck row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CrowdCheck>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CrowdCheck]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [CrowdCheck]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CrowdCheck>> upsert(
    _is.DatabaseSession session,
    List<CrowdCheck> rows, {
    required _is.ColumnSelections<CrowdCheckTable> conflictColumns,
    _is.ColumnSelections<CrowdCheckTable>? updateColumns,
    _is.WhereExpressionBuilder<CrowdCheckTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CrowdCheck>(
      rows,
      conflictColumns: conflictColumns(CrowdCheck.t),
      updateColumns: updateColumns?.call(CrowdCheck.t),
      updateWhere: updateWhere?.call(CrowdCheck.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CrowdCheck] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [CrowdCheck] will have its `id` field set.
  Future<CrowdCheck?> upsertRow(
    _is.DatabaseSession session,
    CrowdCheck row, {
    required _is.ColumnSelections<CrowdCheckTable> conflictColumns,
    _is.ColumnSelections<CrowdCheckTable>? updateColumns,
    _is.WhereExpressionBuilder<CrowdCheckTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CrowdCheck>(
      row,
      conflictColumns: conflictColumns(CrowdCheck.t),
      updateColumns: updateColumns?.call(CrowdCheck.t),
      updateWhere: updateWhere?.call(CrowdCheck.t),
      transaction: transaction,
    );
  }

  /// Updates all [CrowdCheck]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CrowdCheck>> update(
    _is.DatabaseSession session,
    List<CrowdCheck> rows, {
    _is.ColumnSelections<CrowdCheckTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CrowdCheck>(
      rows,
      columns: columns?.call(CrowdCheck.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CrowdCheck]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CrowdCheck> updateRow(
    _is.DatabaseSession session,
    CrowdCheck row, {
    _is.ColumnSelections<CrowdCheckTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CrowdCheck>(
      row,
      columns: columns?.call(CrowdCheck.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CrowdCheck] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CrowdCheck?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CrowdCheckUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CrowdCheck>(
      id,
      columnValues: columnValues(CrowdCheck.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CrowdCheck]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CrowdCheck>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CrowdCheckUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CrowdCheckTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CrowdCheckTable>? orderBy,
    _is.OrderByListBuilder<CrowdCheckTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CrowdCheck>(
      columnValues: columnValues(CrowdCheck.t.updateTable),
      where: where(CrowdCheck.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CrowdCheck.t),
      orderByList: orderByList?.call(CrowdCheck.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CrowdCheck]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CrowdCheck>> delete(
    _is.DatabaseSession session,
    List<CrowdCheck> rows, {
    _is.OrderByBuilder<CrowdCheckTable>? orderBy,
    _is.OrderByListBuilder<CrowdCheckTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CrowdCheck>(
      rows,
      orderBy: orderBy?.call(CrowdCheck.t),
      orderByList: orderByList?.call(CrowdCheck.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CrowdCheck].
  Future<CrowdCheck> deleteRow(
    _is.DatabaseSession session,
    CrowdCheck row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CrowdCheck>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CrowdCheck>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CrowdCheckTable> where,
    _is.OrderByBuilder<CrowdCheckTable>? orderBy,
    _is.OrderByListBuilder<CrowdCheckTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CrowdCheck>(
      where: where(CrowdCheck.t),
      orderBy: orderBy?.call(CrowdCheck.t),
      orderByList: orderByList?.call(CrowdCheck.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CrowdCheckTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CrowdCheck>(
      where: where?.call(CrowdCheck.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CrowdCheck] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CrowdCheckTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CrowdCheck>(
      where: where(CrowdCheck.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
