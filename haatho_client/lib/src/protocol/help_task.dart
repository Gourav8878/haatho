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
import 'task_status.dart' as _ic097rko;

/// A job the agent offered to one helper.
abstract class HelpTask
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HelpTask._({
    this.id,
    required this.roomId,
    required this.incidentId,
    required this.participantId,
    required this.instruction,
    required this.status,
    bool? needsBackup,
    required this.respondBy,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : needsBackup = needsBackup ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory HelpTask({
    int? id,
    required int roomId,
    required int incidentId,
    required int participantId,
    required String instruction,
    required _ic097rko.TaskStatus status,
    bool? needsBackup,
    required DateTime respondBy,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _HelpTaskImpl;

  factory HelpTask.fromJson(Map<String, dynamic> jsonSerialization) {
    return HelpTask(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      incidentId: jsonSerialization['incidentId'] as int,
      participantId: jsonSerialization['participantId'] as int,
      instruction: jsonSerialization['instruction'] as String,
      status: _ic097rko.TaskStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      needsBackup: jsonSerialization['needsBackup'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['needsBackup']),
      respondBy: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['respondBy'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  int incidentId;

  int participantId;

  String instruction;

  _ic097rko.TaskStatus status;

  /// The helper is there but said they cannot handle it alone.
  bool needsBackup;

  DateTime respondBy;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [HelpTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HelpTask copyWith({
    int? id,
    int? roomId,
    int? incidentId,
    int? participantId,
    String? instruction,
    _ic097rko.TaskStatus? status,
    bool? needsBackup,
    DateTime? respondBy,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HelpTask',
      if (id != null) 'id': id,
      'roomId': roomId,
      'incidentId': incidentId,
      'participantId': participantId,
      'instruction': instruction,
      'status': status.toJson(),
      'needsBackup': needsBackup,
      'respondBy': respondBy.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HelpTask',
      if (id != null) 'id': id,
      'roomId': roomId,
      'incidentId': incidentId,
      'participantId': participantId,
      'instruction': instruction,
      'status': status.toJson(),
      'needsBackup': needsBackup,
      'respondBy': respondBy.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HelpTaskImpl extends HelpTask {
  _HelpTaskImpl({
    int? id,
    required int roomId,
    required int incidentId,
    required int participantId,
    required String instruction,
    required _ic097rko.TaskStatus status,
    bool? needsBackup,
    required DateTime respondBy,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         incidentId: incidentId,
         participantId: participantId,
         instruction: instruction,
         status: status,
         needsBackup: needsBackup,
         respondBy: respondBy,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [HelpTask]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HelpTask copyWith({
    Object? id = _Undefined,
    int? roomId,
    int? incidentId,
    int? participantId,
    String? instruction,
    _ic097rko.TaskStatus? status,
    bool? needsBackup,
    DateTime? respondBy,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return HelpTask(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      incidentId: incidentId ?? this.incidentId,
      participantId: participantId ?? this.participantId,
      instruction: instruction ?? this.instruction,
      status: status ?? this.status,
      needsBackup: needsBackup ?? this.needsBackup,
      respondBy: respondBy ?? this.respondBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
