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

/// An error with a message that is safe to show to the user.
abstract class RoomException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  RoomException._({
    required this.message,
    bool? signedOut,
  }) : signedOut = signedOut ?? false;

  factory RoomException({
    required String message,
    bool? signedOut,
  }) = _RoomExceptionImpl;

  factory RoomException.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomException(
      message: jsonSerialization['message'] as String,
      signedOut: jsonSerialization['signedOut'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['signedOut']),
    );
  }

  String message;

  /// True when the saved session no longer works and the app should forget it.
  bool signedOut;

  /// Returns a shallow copy of this [RoomException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomException copyWith({
    String? message,
    bool? signedOut,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomException',
      'message': message,
      'signedOut': signedOut,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomException',
      'message': message,
      'signedOut': signedOut,
    };
  }

  @override
  String toString() {
    return 'RoomException(message: $message, signedOut: $signedOut)';
  }
}

class _RoomExceptionImpl extends RoomException {
  _RoomExceptionImpl({
    required String message,
    bool? signedOut,
  }) : super._(
         message: message,
         signedOut: signedOut,
       );

  /// Returns a shallow copy of this [RoomException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomException copyWith({
    String? message,
    bool? signedOut,
  }) {
    return RoomException(
      message: message ?? this.message,
      signedOut: signedOut ?? this.signedOut,
    );
  }
}
