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

/// A one-tap question the agent sent to the phones in a zone.
abstract class CrowdCheck
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      isOpen: _isc.BoolJsonExtension.fromJson(jsonSerialization['isOpen']),
      closesAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['closesAt'],
      ),
      askedIds: _in5kys4i.Protocol().deserialize<List<int>>(
        jsonSerialization['askedIds'],
      ),
      yes: jsonSerialization['yes'] as int?,
      no: jsonSerialization['no'] as int?,
      unsure: jsonSerialization['unsure'] as int?,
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

  /// Returns a shallow copy of this [CrowdCheck]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
