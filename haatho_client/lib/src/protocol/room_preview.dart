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

/// What someone sees about an event before joining it.
abstract class RoomPreview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomPreview._({
    required this.code,
    required this.name,
    required this.zones,
  });

  factory RoomPreview({
    required String code,
    required String name,
    required List<String> zones,
  }) = _RoomPreviewImpl;

  factory RoomPreview.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomPreview(
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
      zones: _in5kys4i.Protocol().deserialize<List<String>>(
        jsonSerialization['zones'],
      ),
    );
  }

  String code;

  String name;

  List<String> zones;

  /// Returns a shallow copy of this [RoomPreview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomPreview copyWith({
    String? code,
    String? name,
    List<String>? zones,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomPreview',
      'code': code,
      'name': name,
      'zones': zones.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomPreview',
      'code': code,
      'name': name,
      'zones': zones.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RoomPreviewImpl extends RoomPreview {
  _RoomPreviewImpl({
    required String code,
    required String name,
    required List<String> zones,
  }) : super._(
         code: code,
         name: name,
         zones: zones,
       );

  /// Returns a shallow copy of this [RoomPreview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomPreview copyWith({
    String? code,
    String? name,
    List<String>? zones,
  }) {
    return RoomPreview(
      code: code ?? this.code,
      name: name ?? this.name,
      zones: zones ?? this.zones.map((e0) => e0).toList(),
    );
  }
}
