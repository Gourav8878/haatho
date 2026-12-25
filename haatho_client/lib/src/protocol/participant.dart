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
import 'participant_role.dart' as _i5kza8cj;

/// Someone at the event. Identity is a nickname plus a secret token.
abstract class Participant
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Participant._({
    this.id,
    required this.roomId,
    required this.nickname,
    required this.role,
    required this.zone,
    bool? isHelper,
    required this.skills,
    bool? isSimulated,
    DateTime? createdAt,
  }) : isHelper = isHelper ?? false,
       isSimulated = isSimulated ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory Participant({
    int? id,
    required int roomId,
    required String nickname,
    required _i5kza8cj.ParticipantRole role,
    required String zone,
    bool? isHelper,
    required List<String> skills,
    bool? isSimulated,
    DateTime? createdAt,
  }) = _ParticipantImpl;

  factory Participant.fromJson(Map<String, dynamic> jsonSerialization) {
    return Participant(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      nickname: jsonSerialization['nickname'] as String,
      role: _i5kza8cj.ParticipantRole.fromJson(
        (jsonSerialization['role'] as String),
      ),
      zone: jsonSerialization['zone'] as String,
      isHelper: jsonSerialization['isHelper'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isHelper']),
      skills: _in5kys4i.Protocol().deserialize<List<String>>(
        jsonSerialization['skills'],
      ),
      isSimulated: jsonSerialization['isSimulated'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSimulated']),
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

  String nickname;

  _i5kza8cj.ParticipantRole role;

  String zone;

  bool isHelper;

  List<String> skills;

  bool isSimulated;

  DateTime createdAt;

  /// Returns a shallow copy of this [Participant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Participant copyWith({
    int? id,
    int? roomId,
    String? nickname,
    _i5kza8cj.ParticipantRole? role,
    String? zone,
    bool? isHelper,
    List<String>? skills,
    bool? isSimulated,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Participant',
      if (id != null) 'id': id,
      'roomId': roomId,
      'nickname': nickname,
      'role': role.toJson(),
      'zone': zone,
      'isHelper': isHelper,
      'skills': skills.toJson(),
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Participant',
      if (id != null) 'id': id,
      'roomId': roomId,
      'nickname': nickname,
      'role': role.toJson(),
      'zone': zone,
      'isHelper': isHelper,
      'skills': skills.toJson(),
      'isSimulated': isSimulated,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ParticipantImpl extends Participant {
  _ParticipantImpl({
    int? id,
    required int roomId,
    required String nickname,
    required _i5kza8cj.ParticipantRole role,
    required String zone,
    bool? isHelper,
    required List<String> skills,
    bool? isSimulated,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         nickname: nickname,
         role: role,
         zone: zone,
         isHelper: isHelper,
         skills: skills,
         isSimulated: isSimulated,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Participant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Participant copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? nickname,
    _i5kza8cj.ParticipantRole? role,
    String? zone,
    bool? isHelper,
    List<String>? skills,
    bool? isSimulated,
    DateTime? createdAt,
  }) {
    return Participant(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      nickname: nickname ?? this.nickname,
      role: role ?? this.role,
      zone: zone ?? this.zone,
      isHelper: isHelper ?? this.isHelper,
      skills: skills ?? this.skills.map((e0) => e0).toList(),
      isSimulated: isSimulated ?? this.isSimulated,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
