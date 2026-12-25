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

abstract class ReportReceipt
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReportReceipt._({required this.looksUrgent});

  factory ReportReceipt({required bool looksUrgent}) = _ReportReceiptImpl;

  factory ReportReceipt.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReportReceipt(
      looksUrgent: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['looksUrgent'],
      ),
    );
  }

  /// True when the words suggest danger to life. Decided by fixed rules, not
  /// by the model, so the phone can show the emergency number at once.
  bool looksUrgent;

  /// Returns a shallow copy of this [ReportReceipt]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReportReceipt copyWith({bool? looksUrgent});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReportReceipt',
      'looksUrgent': looksUrgent,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReportReceipt',
      'looksUrgent': looksUrgent,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ReportReceiptImpl extends ReportReceipt {
  _ReportReceiptImpl({required bool looksUrgent})
    : super._(looksUrgent: looksUrgent);

  /// Returns a shallow copy of this [ReportReceipt]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReportReceipt copyWith({bool? looksUrgent}) {
    return ReportReceipt(looksUrgent: looksUrgent ?? this.looksUrgent);
  }
}
