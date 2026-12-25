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

/// What the agent is asking the organiser to decide.
enum ApprovalKind implements _isc.SerializableModel {
  /// Call emergency services or on-site medical staff.
  emergency,

  /// Send a message to every phone at the event.
  announceAll,

  /// Anything else the agent cannot settle on its own.
  decision;

  static ApprovalKind fromJson(String name) {
    switch (name) {
      case 'emergency':
        return ApprovalKind.emergency;
      case 'announceAll':
        return ApprovalKind.announceAll;
      case 'decision':
        return ApprovalKind.decision;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "ApprovalKind"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
