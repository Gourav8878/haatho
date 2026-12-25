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

enum StepKind implements _isc.SerializableModel {
  /// Something a person did.
  event,

  /// Something the agent did with one of its tools.
  action,

  /// The agent tried something the server refused.
  blocked,

  /// The agent finished its turn and says what it is waiting for.
  waiting,

  /// A fault, such as the model being unreachable.
  fault;

  static StepKind fromJson(String name) {
    switch (name) {
      case 'event':
        return StepKind.event;
      case 'action':
        return StepKind.action;
      case 'blocked':
        return StepKind.blocked;
      case 'waiting':
        return StepKind.waiting;
      case 'fault':
        return StepKind.fault;
      default:
        throw ArgumentError('Value "$name" cannot be converted to "StepKind"');
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
