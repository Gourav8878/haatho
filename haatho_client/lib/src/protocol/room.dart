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
import 'package:haatho_client/src/protocol/protocol.dart' as _in5kys4i;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'room_status.dart' as _ilj1at52;

/// One event. Everything else hangs off a room.
abstract class Room
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Room._({
    this.id,
    required this.code,
    required this.name,
    required this.zones,
    required this.status,
    bool? isPractice,
    DateTime? createdAt,
    this.endedAt,
    this.agentDueAt,
    this.agentLeaseUntil,
    int? agentSeenStepId,
    int? modelCalls,
  }) : isPractice = isPractice ?? false,
       createdAt = createdAt ?? DateTime.now(),
       agentSeenStepId = agentSeenStepId ?? 0,
       modelCalls = modelCalls ?? 0;

  factory Room({
    int? id,
    required String code,
    required String name,
    required List<String> zones,
    required _ilj1at52.RoomStatus status,
    bool? isPractice,
    DateTime? createdAt,
    DateTime? endedAt,
    DateTime? agentDueAt,
    DateTime? agentLeaseUntil,
    int? agentSeenStepId,
    int? modelCalls,
  }) = _RoomImpl;

  factory Room.fromJson(Map<String, dynamic> jsonSerialization) {
    return Room(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
      zones: _in5kys4i.Protocol().deserialize<List<String>>(
        jsonSerialization['zones'],
      ),
      status: _ilj1at52.RoomStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      isPractice: jsonSerialization['isPractice'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPractice']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
      agentDueAt: jsonSerialization['agentDueAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['agentDueAt'],
            ),
      agentLeaseUntil: jsonSerialization['agentLeaseUntil'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['agentLeaseUntil'],
            ),
      agentSeenStepId: jsonSerialization['agentSeenStepId'] as int?,
      modelCalls: jsonSerialization['modelCalls'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Short code people type or scan to join.
  String code;

  String name;

  List<String> zones;

  _ilj1at52.RoomStatus status;

  /// Practice events include a simulated crowd.
  bool isPractice;

  DateTime createdAt;

  DateTime? endedAt;

  /// When the agent should next wake up. Null means nothing is pending.
  DateTime? agentDueAt;

  /// Stops two agent runs working on the same room at once.
  DateTime? agentLeaseUntil;

  /// Last timeline entry the agent has already taken into account.
  int agentSeenStepId;

  int modelCalls;

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Room copyWith({
    int? id,
    String? code,
    String? name,
    List<String>? zones,
    _ilj1at52.RoomStatus? status,
    bool? isPractice,
    DateTime? createdAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
    DateTime? agentDueAt = const _isc.$UndefinedDateTime(),
    DateTime? agentLeaseUntil = const _isc.$UndefinedDateTime(),
    int? agentSeenStepId,
    int? modelCalls,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Room',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'zones': zones.toJson(),
      'status': status.toJson(),
      'isPractice': isPractice,
      'createdAt': createdAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      if (agentDueAt != null) 'agentDueAt': agentDueAt?.toJson(),
      if (agentLeaseUntil != null) 'agentLeaseUntil': agentLeaseUntil?.toJson(),
      'agentSeenStepId': agentSeenStepId,
      'modelCalls': modelCalls,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Room',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'zones': zones.toJson(),
      'status': status.toJson(),
      'isPractice': isPractice,
      'createdAt': createdAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      if (agentDueAt != null) 'agentDueAt': agentDueAt?.toJson(),
      if (agentLeaseUntil != null) 'agentLeaseUntil': agentLeaseUntil?.toJson(),
      'agentSeenStepId': agentSeenStepId,
      'modelCalls': modelCalls,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomImpl extends Room {
  _RoomImpl({
    int? id,
    required String code,
    required String name,
    required List<String> zones,
    required _ilj1at52.RoomStatus status,
    bool? isPractice,
    DateTime? createdAt,
    DateTime? endedAt,
    DateTime? agentDueAt,
    DateTime? agentLeaseUntil,
    int? agentSeenStepId,
    int? modelCalls,
  }) : super._(
         id: id,
         code: code,
         name: name,
         zones: zones,
         status: status,
         isPractice: isPractice,
         createdAt: createdAt,
         endedAt: endedAt,
         agentDueAt: agentDueAt,
         agentLeaseUntil: agentLeaseUntil,
         agentSeenStepId: agentSeenStepId,
         modelCalls: modelCalls,
       );

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Room copyWith({
    Object? id = _Undefined,
    String? code,
    String? name,
    List<String>? zones,
    _ilj1at52.RoomStatus? status,
    bool? isPractice,
    DateTime? createdAt,
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
    DateTime? agentDueAt = const _isc.$UndefinedDateTime(),
    DateTime? agentLeaseUntil = const _isc.$UndefinedDateTime(),
    int? agentSeenStepId,
    int? modelCalls,
  }) {
    return Room(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      zones: zones ?? this.zones.map((e0) => e0).toList(),
      status: status ?? this.status,
      isPractice: isPractice ?? this.isPractice,
      createdAt: createdAt ?? this.createdAt,
      endedAt: endedAt is _isc.UndefinedSentinel ? this.endedAt : endedAt,
      agentDueAt: agentDueAt is _isc.UndefinedSentinel
          ? this.agentDueAt
          : agentDueAt,
      agentLeaseUntil: agentLeaseUntil is _isc.UndefinedSentinel
          ? this.agentLeaseUntil
          : agentLeaseUntil,
      agentSeenStepId: agentSeenStepId ?? this.agentSeenStepId,
      modelCalls: modelCalls ?? this.modelCalls,
    );
  }
}
