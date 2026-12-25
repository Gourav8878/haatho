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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'approval_kind.dart' as _iewiits7;
import 'approval_status.dart' as _iavug3by;

/// Something the agent wants to do but may not do without the organiser.
abstract class Approval
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      decidedAt: jsonSerialization['decidedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['decidedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [Approval]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? decidedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    DateTime? decidedAt = const _isc.$UndefinedDateTime(),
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
      decidedAt: decidedAt is _isc.UndefinedSentinel
          ? this.decidedAt
          : decidedAt,
    );
  }
}
