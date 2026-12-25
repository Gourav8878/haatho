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

/// Numbers for the end of the event.
abstract class EventSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EventSummary._({
    required this.people,
    required this.reports,
    required this.incidents,
    required this.resolved,
    this.medianSecondsToHelp,
  });

  factory EventSummary({
    required int people,
    required int reports,
    required int incidents,
    required int resolved,
    int? medianSecondsToHelp,
  }) = _EventSummaryImpl;

  factory EventSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return EventSummary(
      people: jsonSerialization['people'] as int,
      reports: jsonSerialization['reports'] as int,
      incidents: jsonSerialization['incidents'] as int,
      resolved: jsonSerialization['resolved'] as int,
      medianSecondsToHelp: jsonSerialization['medianSecondsToHelp'] as int?,
    );
  }

  int people;

  int reports;

  int incidents;

  int resolved;

  /// Median time from the first report to a helper accepting.
  int? medianSecondsToHelp;

  /// Returns a shallow copy of this [EventSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EventSummary copyWith({
    int? people,
    int? reports,
    int? incidents,
    int? resolved,
    int? medianSecondsToHelp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EventSummary',
      'people': people,
      'reports': reports,
      'incidents': incidents,
      'resolved': resolved,
      if (medianSecondsToHelp != null)
        'medianSecondsToHelp': medianSecondsToHelp,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EventSummary',
      'people': people,
      'reports': reports,
      'incidents': incidents,
      'resolved': resolved,
      if (medianSecondsToHelp != null)
        'medianSecondsToHelp': medianSecondsToHelp,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EventSummaryImpl extends EventSummary {
  _EventSummaryImpl({
    required int people,
    required int reports,
    required int incidents,
    required int resolved,
    int? medianSecondsToHelp,
  }) : super._(
         people: people,
         reports: reports,
         incidents: incidents,
         resolved: resolved,
         medianSecondsToHelp: medianSecondsToHelp,
       );

  /// Returns a shallow copy of this [EventSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EventSummary copyWith({
    int? people,
    int? reports,
    int? incidents,
    int? resolved,
    Object? medianSecondsToHelp = _Undefined,
  }) {
    return EventSummary(
      people: people ?? this.people,
      reports: reports ?? this.reports,
      incidents: incidents ?? this.incidents,
      resolved: resolved ?? this.resolved,
      medianSecondsToHelp: medianSecondsToHelp is int?
          ? medianSecondsToHelp
          : this.medianSecondsToHelp,
    );
  }
}
