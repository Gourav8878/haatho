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

/// What one person's dot shows in the crowd view.
enum PersonState implements _isc.SerializableModel {
  idle,
  asked,
  saidYes,
  saidNo,
  saidUnsure,
  offered,
  helping;

  static PersonState fromJson(String name) {
    switch (name) {
      case 'idle':
        return PersonState.idle;
      case 'asked':
        return PersonState.asked;
      case 'saidYes':
        return PersonState.saidYes;
      case 'saidNo':
        return PersonState.saidNo;
      case 'saidUnsure':
        return PersonState.saidUnsure;
      case 'offered':
        return PersonState.offered;
      case 'helping':
        return PersonState.helping;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "PersonState"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
