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
import 'step_kind.dart' as _i94yiu4l;

/// One line in the live timeline: what people did and what the agent did.
abstract class AgentStep
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AgentStep._({
    this.id,
    required this.roomId,
    this.incidentId,
    required this.kind,
    this.tool,
    required this.text,
    this.why,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory AgentStep({
    int? id,
    required int roomId,
    int? incidentId,
    required _i94yiu4l.StepKind kind,
    String? tool,
    required String text,
    String? why,
    DateTime? createdAt,
  }) = _AgentStepImpl;

  factory AgentStep.fromJson(Map<String, dynamic> jsonSerialization) {
    return AgentStep(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      incidentId: jsonSerialization['incidentId'] as int?,
      kind: _i94yiu4l.StepKind.fromJson((jsonSerialization['kind'] as String)),
      tool: jsonSerialization['tool'] as String?,
      text: jsonSerialization['text'] as String,
      why: jsonSerialization['why'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  int? incidentId;

  _i94yiu4l.StepKind kind;

  /// Tool name for actions.
  String? tool;

  String text;

  /// The agent's own one-sentence reason.
  String? why;

  DateTime createdAt;

  /// Returns a shallow copy of this [AgentStep]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AgentStep copyWith({
    int? id,
    int? roomId,
    int? incidentId,
    _i94yiu4l.StepKind? kind,
    String? tool,
    String? text,
    String? why,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AgentStep',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (incidentId != null) 'incidentId': incidentId,
      'kind': kind.toJson(),
      if (tool != null) 'tool': tool,
      'text': text,
      if (why != null) 'why': why,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AgentStep',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (incidentId != null) 'incidentId': incidentId,
      'kind': kind.toJson(),
      if (tool != null) 'tool': tool,
      'text': text,
      if (why != null) 'why': why,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AgentStepImpl extends AgentStep {
  _AgentStepImpl({
    int? id,
    required int roomId,
    int? incidentId,
    required _i94yiu4l.StepKind kind,
    String? tool,
    required String text,
    String? why,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         incidentId: incidentId,
         kind: kind,
         tool: tool,
         text: text,
         why: why,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AgentStep]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AgentStep copyWith({
    Object? id = _Undefined,
    int? roomId,
    Object? incidentId = _Undefined,
    _i94yiu4l.StepKind? kind,
    Object? tool = _Undefined,
    String? text,
    Object? why = _Undefined,
    DateTime? createdAt,
  }) {
    return AgentStep(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      incidentId: incidentId is int? ? incidentId : this.incidentId,
      kind: kind ?? this.kind,
      tool: tool is String? ? tool : this.tool,
      text: text ?? this.text,
      why: why is String? ? why : this.why,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
