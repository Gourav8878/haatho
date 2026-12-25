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
import 'participant_role.dart' as _i5kza8cj;

abstract class JoinResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  JoinResult._({
    required this.token,
    required this.code,
    required this.role,
  });

  factory JoinResult({
    required String token,
    required String code,
    required _i5kza8cj.ParticipantRole role,
  }) = _JoinResultImpl;

  factory JoinResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return JoinResult(
      token: jsonSerialization['token'] as String,
      code: jsonSerialization['code'] as String,
      role: _i5kza8cj.ParticipantRole.fromJson(
        (jsonSerialization['role'] as String),
      ),
    );
  }

  String token;

  String code;

  _i5kza8cj.ParticipantRole role;

  /// Returns a shallow copy of this [JoinResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  JoinResult copyWith({
    String? token,
    String? code,
    _i5kza8cj.ParticipantRole? role,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JoinResult',
      'token': token,
      'code': code,
      'role': role.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JoinResult',
      'token': token,
      'code': code,
      'role': role.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _JoinResultImpl extends JoinResult {
  _JoinResultImpl({
    required String token,
    required String code,
    required _i5kza8cj.ParticipantRole role,
  }) : super._(
         token: token,
         code: code,
         role: role,
       );

  /// Returns a shallow copy of this [JoinResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  JoinResult copyWith({
    String? token,
    String? code,
    _i5kza8cj.ParticipantRole? role,
  }) {
    return JoinResult(
      token: token ?? this.token,
      code: code ?? this.code,
      role: role ?? this.role,
    );
  }
}
