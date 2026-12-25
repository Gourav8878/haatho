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
import 'incident_status.dart' as _ikduxsi0;
import 'severity.dart' as _iebdfjmf;

/// A problem the agent is handling. Several reports can belong to one incident.
abstract class Incident
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Incident._({
    this.id,
    required this.roomId,
    required this.title,
    required this.zone,
    required this.severity,
    required this.status,
    this.note,
    DateTime? createdAt,
    this.firstAcceptedAt,
    this.resolvedAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Incident({
    int? id,
    required int roomId,
    required String title,
    required String zone,
    required _iebdfjmf.Severity severity,
    required _ikduxsi0.IncidentStatus status,
    String? note,
    DateTime? createdAt,
    DateTime? firstAcceptedAt,
    DateTime? resolvedAt,
  }) = _IncidentImpl;

  factory Incident.fromJson(Map<String, dynamic> jsonSerialization) {
    return Incident(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      title: jsonSerialization['title'] as String,
      zone: jsonSerialization['zone'] as String,
      severity: _iebdfjmf.Severity.fromJson(
        (jsonSerialization['severity'] as String),
      ),
      status: _ikduxsi0.IncidentStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      note: jsonSerialization['note'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      firstAcceptedAt: jsonSerialization['firstAcceptedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['firstAcceptedAt'],
            ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  String title;

  String zone;

  _iebdfjmf.Severity severity;

  _ikduxsi0.IncidentStatus status;

  /// Latest one-line status, written by the agent or the organiser.
  String? note;

  DateTime createdAt;

  DateTime? firstAcceptedAt;

  DateTime? resolvedAt;

  /// Returns a shallow copy of this [Incident]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Incident copyWith({
    int? id,
    int? roomId,
    String? title,
    String? zone,
    _iebdfjmf.Severity? severity,
    _ikduxsi0.IncidentStatus? status,
    String? note,
    DateTime? createdAt,
    DateTime? firstAcceptedAt = const _isc.$UndefinedDateTime(),
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Incident',
      if (id != null) 'id': id,
      'roomId': roomId,
      'title': title,
      'zone': zone,
      'severity': severity.toJson(),
      'status': status.toJson(),
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
      if (firstAcceptedAt != null) 'firstAcceptedAt': firstAcceptedAt?.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Incident',
      if (id != null) 'id': id,
      'roomId': roomId,
      'title': title,
      'zone': zone,
      'severity': severity.toJson(),
      'status': status.toJson(),
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
      if (firstAcceptedAt != null) 'firstAcceptedAt': firstAcceptedAt?.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IncidentImpl extends Incident {
  _IncidentImpl({
    int? id,
    required int roomId,
    required String title,
    required String zone,
    required _iebdfjmf.Severity severity,
    required _ikduxsi0.IncidentStatus status,
    String? note,
    DateTime? createdAt,
    DateTime? firstAcceptedAt,
    DateTime? resolvedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         title: title,
         zone: zone,
         severity: severity,
         status: status,
         note: note,
         createdAt: createdAt,
         firstAcceptedAt: firstAcceptedAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [Incident]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Incident copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? title,
    String? zone,
    _iebdfjmf.Severity? severity,
    _ikduxsi0.IncidentStatus? status,
    Object? note = _Undefined,
    DateTime? createdAt,
    DateTime? firstAcceptedAt = const _isc.$UndefinedDateTime(),
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  }) {
    return Incident(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      title: title ?? this.title,
      zone: zone ?? this.zone,
      severity: severity ?? this.severity,
      status: status ?? this.status,
      note: note is String? ? note : this.note,
      createdAt: createdAt ?? this.createdAt,
      firstAcceptedAt: firstAcceptedAt is _isc.UndefinedSentinel
          ? this.firstAcceptedAt
          : firstAcceptedAt,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}
