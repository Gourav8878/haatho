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

/// A message shown on phones in one zone, or on all of them.
abstract class Announcement
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Announcement._({
    this.id,
    required this.roomId,
    this.zone,
    required this.text,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Announcement({
    int? id,
    required int roomId,
    String? zone,
    required String text,
    DateTime? createdAt,
  }) = _AnnouncementImpl;

  factory Announcement.fromJson(Map<String, dynamic> jsonSerialization) {
    return Announcement(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      zone: jsonSerialization['zone'] as String?,
      text: jsonSerialization['text'] as String,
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

  String? zone;

  String text;

  DateTime createdAt;

  /// Returns a shallow copy of this [Announcement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Announcement copyWith({
    int? id,
    int? roomId,
    String? zone,
    String? text,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Announcement',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (zone != null) 'zone': zone,
      'text': text,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Announcement',
      if (id != null) 'id': id,
      'roomId': roomId,
      if (zone != null) 'zone': zone,
      'text': text,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AnnouncementImpl extends Announcement {
  _AnnouncementImpl({
    int? id,
    required int roomId,
    String? zone,
    required String text,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         zone: zone,
         text: text,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Announcement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Announcement copyWith({
    Object? id = _Undefined,
    int? roomId,
    Object? zone = _Undefined,
    String? text,
    DateTime? createdAt,
  }) {
    return Announcement(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      zone: zone is String? ? zone : this.zone,
      text: text ?? this.text,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
