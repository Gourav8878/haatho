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
import 'person_state.dart' as _iaujyhcl;

/// One dot in the crowd view.
abstract class PersonView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PersonView._({
    required this.id,
    required this.zone,
    required this.isHelper,
    required this.isSimulated,
    required this.state,
    this.nickname,
  });

  factory PersonView({
    required int id,
    required String zone,
    required bool isHelper,
    required bool isSimulated,
    required _iaujyhcl.PersonState state,
    String? nickname,
  }) = _PersonViewImpl;

  factory PersonView.fromJson(Map<String, dynamic> jsonSerialization) {
    return PersonView(
      id: jsonSerialization['id'] as int,
      zone: jsonSerialization['zone'] as String,
      isHelper: _isc.BoolJsonExtension.fromJson(jsonSerialization['isHelper']),
      isSimulated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isSimulated'],
      ),
      state: _iaujyhcl.PersonState.fromJson(
        (jsonSerialization['state'] as String),
      ),
      nickname: jsonSerialization['nickname'] as String?,
    );
  }

  int id;

  /// Where to draw them. Helpers on a job are shown at the incident.
  String zone;

  bool isHelper;

  bool isSimulated;

  _iaujyhcl.PersonState state;

  /// Only filled in for the organiser.
  String? nickname;

  /// Returns a shallow copy of this [PersonView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PersonView copyWith({
    int? id,
    String? zone,
    bool? isHelper,
    bool? isSimulated,
    _iaujyhcl.PersonState? state,
    String? nickname,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PersonView',
      'id': id,
      'zone': zone,
      'isHelper': isHelper,
      'isSimulated': isSimulated,
      'state': state.toJson(),
      if (nickname != null) 'nickname': nickname,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PersonView',
      'id': id,
      'zone': zone,
      'isHelper': isHelper,
      'isSimulated': isSimulated,
      'state': state.toJson(),
      if (nickname != null) 'nickname': nickname,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PersonViewImpl extends PersonView {
  _PersonViewImpl({
    required int id,
    required String zone,
    required bool isHelper,
    required bool isSimulated,
    required _iaujyhcl.PersonState state,
    String? nickname,
  }) : super._(
         id: id,
         zone: zone,
         isHelper: isHelper,
         isSimulated: isSimulated,
         state: state,
         nickname: nickname,
       );

  /// Returns a shallow copy of this [PersonView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PersonView copyWith({
    int? id,
    String? zone,
    bool? isHelper,
    bool? isSimulated,
    _iaujyhcl.PersonState? state,
    Object? nickname = _Undefined,
  }) {
    return PersonView(
      id: id ?? this.id,
      zone: zone ?? this.zone,
      isHelper: isHelper ?? this.isHelper,
      isSimulated: isSimulated ?? this.isSimulated,
      state: state ?? this.state,
      nickname: nickname is String? ? nickname : this.nickname,
    );
  }
}
