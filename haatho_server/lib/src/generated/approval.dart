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
import 'package:serverpod/serverpod.dart' as _is;
import 'approval_kind.dart' as _iewiits7;
import 'approval_status.dart' as _iavug3by;

/// Something the agent wants to do but may not do without the organiser.
abstract class Approval
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Approval._({
    this.id,
    required this.roomId,
    this.incidentId,
    required this.kind,
    required this.title,
    required this.detail,
    this.message,
    required this.status,
    DateTime? createdAt,
    this.decidedAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Approval({
    int? id,
    required int roomId,
    int? incidentId,
    required _iewiits7.ApprovalKind kind,
    required String title,
    required String detail,
    String? message,
    required _iavug3by.ApprovalStatus status,
    DateTime? createdAt,
    DateTime? decidedAt,
  }) = _ApprovalImpl;

  factory Approval.fromJson(Map<String, dynamic> jsonSerialization) {
    return Approval(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      incidentId: jsonSerialization['incidentId'] as int?,
      kind: _iewiits7.ApprovalKind.fromJson(
        (jsonSerialization['kind'] as String),
      ),
      title: jsonSerialization['title'] as String,
      detail: jsonSerialization['detail'] as String,
      message: jsonSerialization['message'] as String?,
      status: _iavug3by.ApprovalStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      decidedAt: jsonSerialization['decidedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['decidedAt']),
    );
  }

  static final t = ApprovalTable();

  static const db = ApprovalRepository._();

  @override
  int? id;

  int roomId;

  int? incidentId;

  _iewiits7.ApprovalKind kind;

  String title;

  String detail;

  /// For announceAll: the exact text that goes out if approved.
  String? message;

  _iavug3by.ApprovalStatus status;

  DateTime createdAt;

  DateTime? decidedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Approval]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Approval copyWith({
    int? id,
    int? roomId,
    int? incidentId,
    _iewiits7.ApprovalKind? kind,
    String? title,
    String? detail,
    String? message,
    _iavug3by.ApprovalStatus? status,
    DateTime? createdAt,
    DateTime? decidedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Approval',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (incidentId != null) 'incidentId': incidentId,
      'kind': kind.toJson(),
      'title': title,
      'detail': detail,
      if (message != null) 'message': message,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      if (decidedAt != null) 'decidedAt': decidedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Approval',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (incidentId != null) 'incidentId': incidentId,
      'kind': kind.toJson(),
      'title': title,
      'detail': detail,
      if (message != null) 'message': message,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      if (decidedAt != null) 'decidedAt': decidedAt?.toJson(),
    };
  }

  static ApprovalInclude include() {
    return ApprovalInclude._();
  }

  static ApprovalIncludeList includeList({
    _is.WhereExpressionBuilder<ApprovalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ApprovalTable>? orderBy,
    _is.OrderByListBuilder<ApprovalTable>? orderByList,
    ApprovalInclude? include,
  }) {
    return ApprovalIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Approval.t),
      orderByList: orderByList?.call(Approval.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ApprovalImpl extends Approval {
  _ApprovalImpl({
    int? id,
    required int roomId,
    int? incidentId,
    required _iewiits7.ApprovalKind kind,
    required String title,
    required String detail,
    String? message,
    required _iavug3by.ApprovalStatus status,
    DateTime? createdAt,
    DateTime? decidedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         incidentId: incidentId,
         kind: kind,
         title: title,
         detail: detail,
         message: message,
         status: status,
         createdAt: createdAt,
         decidedAt: decidedAt,
       );

  /// Returns a shallow copy of this [Approval]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Approval copyWith({
    Object? id = _Undefined,
    int? roomId,
    Object? incidentId = _Undefined,
    _iewiits7.ApprovalKind? kind,
    String? title,
    String? detail,
    Object? message = _Undefined,
    _iavug3by.ApprovalStatus? status,
    DateTime? createdAt,
    DateTime? decidedAt = const _is.$UndefinedDateTime(),
  }) {
    return Approval(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      incidentId: incidentId is int? ? incidentId : this.incidentId,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      detail: detail ?? this.detail,
      message: message is String? ? message : this.message,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      decidedAt: decidedAt is _is.UndefinedSentinel
          ? this.decidedAt
          : decidedAt,
    );
  }
}

class ApprovalUpdateTable extends _is.UpdateTable<ApprovalTable> {
  ApprovalUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<int, int> incidentId(int? value) => _is.ColumnValue(
    table.incidentId,
    value,
  );

  _is.ColumnValue<_iewiits7.ApprovalKind, _iewiits7.ApprovalKind> kind(
    _iewiits7.ApprovalKind value,
  ) => _is.ColumnValue(
    table.kind,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> detail(String value) => _is.ColumnValue(
    table.detail,
    value,
  );

  _is.ColumnValue<String, String> message(String? value) => _is.ColumnValue(
    table.message,
    value,
  );

  _is.ColumnValue<_iavug3by.ApprovalStatus, _iavug3by.ApprovalStatus> status(
    _iavug3by.ApprovalStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> decidedAt(DateTime? value) =>
      _is.ColumnValue(
        table.decidedAt,
        value,
      );
}

class ApprovalTable extends _is.Table<int?> {
  ApprovalTable({super.tableRelation}) : super(tableName: 'approval') {
    updateTable = ApprovalUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    incidentId = _is.ColumnInt(
      'incidentId',
      this,
    );
    kind = _is.ColumnEnum(
      'kind',
      this,
      _is.EnumSerialization.byName,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    detail = _is.ColumnString(
      'detail',
      this,
    );
    message = _is.ColumnString(
      'message',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    decidedAt = _is.ColumnDateTime(
      'decidedAt',
      this,
    );
  }

  late final ApprovalUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnInt incidentId;

  late final _is.ColumnEnum<_iewiits7.ApprovalKind> kind;

  late final _is.ColumnString title;

  late final _is.ColumnString detail;

  /// For announceAll: the exact text that goes out if approved.
  late final _is.ColumnString message;

  late final _is.ColumnEnum<_iavug3by.ApprovalStatus> status;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime decidedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    incidentId,
    kind,
    title,
    detail,
    message,
    status,
    createdAt,
    decidedAt,
  ];
}

class ApprovalInclude extends _is.IncludeObject {
  ApprovalInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Approval.t;
}

class ApprovalIncludeList extends _is.IncludeList {
  ApprovalIncludeList._({
    _is.WhereExpressionBuilder<ApprovalTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Approval.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Approval.t;
}

class ApprovalRepository {
  const ApprovalRepository._();

  /// Returns a list of [Approval]s matching the given query parameters.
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
  Future<List<Approval>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ApprovalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ApprovalTable>? orderBy,
    _is.OrderByListBuilder<ApprovalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Approval>(
      where: where?.call(Approval.t),
      orderBy: orderBy?.call(Approval.t),
      orderByList: orderByList?.call(Approval.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Approval]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Approval.t`.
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
  _ida.Stream<List<Approval>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ApprovalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ApprovalTable>? orderBy,
    _is.OrderByListBuilder<ApprovalTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Approval>(
      where: where?.call(Approval.t),
      orderBy: orderBy?.call(Approval.t),
      orderByList: orderByList?.call(Approval.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Approval] matching the given query parameters.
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
  Future<Approval?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ApprovalTable>? where,
    int? offset,
    _is.OrderByBuilder<ApprovalTable>? orderBy,
    _is.OrderByListBuilder<ApprovalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Approval>(
      where: where?.call(Approval.t),
      orderBy: orderBy?.call(Approval.t),
      orderByList: orderByList?.call(Approval.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Approval] by its [id] or null if no such row exists.
  Future<Approval?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Approval>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Approval]s in the list and returns the inserted rows.
  ///
  /// The returned [Approval]s will have their `id` fields set.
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
  Future<List<Approval>> insert(
    _is.DatabaseSession session,
    List<Approval> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Approval>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Approval] and returns the inserted row.
  ///
  /// The returned [Approval] will have its `id` field set.
  Future<Approval> insertRow(
    _is.DatabaseSession session,
    Approval row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Approval>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Approval]s in the list and returns the resulting rows.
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
  /// The returned [Approval]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Approval>> upsert(
    _is.DatabaseSession session,
    List<Approval> rows, {
    required _is.ColumnSelections<ApprovalTable> conflictColumns,
    _is.ColumnSelections<ApprovalTable>? updateColumns,
    _is.WhereExpressionBuilder<ApprovalTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Approval>(
      rows,
      conflictColumns: conflictColumns(Approval.t),
      updateColumns: updateColumns?.call(Approval.t),
      updateWhere: updateWhere?.call(Approval.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Approval] and returns the resulting row.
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
  /// The returned [Approval] will have its `id` field set.
  Future<Approval?> upsertRow(
    _is.DatabaseSession session,
    Approval row, {
    required _is.ColumnSelections<ApprovalTable> conflictColumns,
    _is.ColumnSelections<ApprovalTable>? updateColumns,
    _is.WhereExpressionBuilder<ApprovalTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Approval>(
      row,
      conflictColumns: conflictColumns(Approval.t),
      updateColumns: updateColumns?.call(Approval.t),
      updateWhere: updateWhere?.call(Approval.t),
      transaction: transaction,
    );
  }

  /// Updates all [Approval]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Approval>> update(
    _is.DatabaseSession session,
    List<Approval> rows, {
    _is.ColumnSelections<ApprovalTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Approval>(
      rows,
      columns: columns?.call(Approval.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Approval]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Approval> updateRow(
    _is.DatabaseSession session,
    Approval row, {
    _is.ColumnSelections<ApprovalTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Approval>(
      row,
      columns: columns?.call(Approval.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Approval] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Approval?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ApprovalUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Approval>(
      id,
      columnValues: columnValues(Approval.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Approval]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Approval>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ApprovalUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ApprovalTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ApprovalTable>? orderBy,
    _is.OrderByListBuilder<ApprovalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Approval>(
      columnValues: columnValues(Approval.t.updateTable),
      where: where(Approval.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Approval.t),
      orderByList: orderByList?.call(Approval.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Approval]s in the list and returns the deleted rows.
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
  Future<List<Approval>> delete(
    _is.DatabaseSession session,
    List<Approval> rows, {
    _is.OrderByBuilder<ApprovalTable>? orderBy,
    _is.OrderByListBuilder<ApprovalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Approval>(
      rows,
      orderBy: orderBy?.call(Approval.t),
      orderByList: orderByList?.call(Approval.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Approval].
  Future<Approval> deleteRow(
    _is.DatabaseSession session,
    Approval row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Approval>(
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
  Future<List<Approval>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ApprovalTable> where,
    _is.OrderByBuilder<ApprovalTable>? orderBy,
    _is.OrderByListBuilder<ApprovalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Approval>(
      where: where(Approval.t),
      orderBy: orderBy?.call(Approval.t),
      orderByList: orderByList?.call(Approval.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ApprovalTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Approval>(
      where: where?.call(Approval.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Approval] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ApprovalTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Approval>(
      where: where(Approval.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
