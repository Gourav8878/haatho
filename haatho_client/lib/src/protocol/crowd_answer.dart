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
import 'check_answer.dart' as _ia7v98k0;

abstract class CrowdAnswer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CrowdAnswer._({
    this.id,
    required this.checkId,
    required this.participantId,
    required this.answer,
  });

  factory CrowdAnswer({
    int? id,
    required int checkId,
    required int participantId,
    required _ia7v98k0.CheckAnswer answer,
  }) = _CrowdAnswerImpl;

  factory CrowdAnswer.fromJson(Map<String, dynamic> jsonSerialization) {
    return CrowdAnswer(
      id: jsonSerialization['id'] as int?,
      checkId: jsonSerialization['checkId'] as int,
      participantId: jsonSerialization['participantId'] as int,
      answer: _ia7v98k0.CheckAnswer.fromJson(
        (jsonSerialization['answer'] as String),
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int checkId;

  int participantId;

  _ia7v98k0.CheckAnswer answer;

  /// Returns a shallow copy of this [CrowdAnswer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CrowdAnswer copyWith({
    int? id,
    int? checkId,
    int? participantId,
    _ia7v98k0.CheckAnswer? answer,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CrowdAnswer',
      if (id != null) 'id': id,
      'checkId': checkId,
      'participantId': participantId,
      'answer': answer.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CrowdAnswer',
      if (id != null) 'id': id,
      'checkId': checkId,
      'participantId': participantId,
      'answer': answer.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CrowdAnswerImpl extends CrowdAnswer {
  _CrowdAnswerImpl({
    int? id,
    required int checkId,
    required int participantId,
    required _ia7v98k0.CheckAnswer answer,
  }) : super._(
         id: id,
         checkId: checkId,
         participantId: participantId,
         answer: answer,
       );

  /// Returns a shallow copy of this [CrowdAnswer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CrowdAnswer copyWith({
    Object? id = _Undefined,
    int? checkId,
    int? participantId,
    _ia7v98k0.CheckAnswer? answer,
  }) {
    return CrowdAnswer(
      id: id is int? ? id : this.id,
      checkId: checkId ?? this.checkId,
      participantId: participantId ?? this.participantId,
      answer: answer ?? this.answer,
    );
  }
}
