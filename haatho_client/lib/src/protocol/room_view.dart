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
import 'agent_step.dart' as _in9eihvt;
import 'announcement.dart' as _i6hlivjb;
import 'approval.dart' as _i7scgk7k;
import 'crowd_check.dart' as _ittv48su;
import 'event_summary.dart' as _i0yby4xs;
import 'help_task.dart' as _ilmm4gnl;
import 'incident.dart' as _iy4wsyyx;
import 'participant.dart' as _ih83ei55;
import 'person_view.dart' as _iadv54fa;
import 'report.dart' as _i2t8i3ij;
import 'room.dart' as _ieflxecy;

/// Everything one phone needs to draw its screen. Built per person, so guests
/// never receive other people's names or reports.
abstract class RoomView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomView._({
    required this.room,
    required this.me,
    required this.agentName,
    required this.agentIsWorking,
    required this.people,
    required this.incidents,
    required this.statusLines,
    required this.reports,
    required this.tasks,
    required this.checks,
    required this.answeredCheckIds,
    required this.announcements,
    required this.approvals,
    required this.steps,
    required this.summary,
    required this.serverTime,
  });

  factory RoomView({
    required _ieflxecy.Room room,
    required _ih83ei55.Participant me,
    required String agentName,
    required bool agentIsWorking,
    required List<_iadv54fa.PersonView> people,
    required List<_iy4wsyyx.Incident> incidents,
    required Map<int, String> statusLines,
    required List<_i2t8i3ij.Report> reports,
    required List<_ilmm4gnl.HelpTask> tasks,
    required List<_ittv48su.CrowdCheck> checks,
    required List<int> answeredCheckIds,
    required List<_i6hlivjb.Announcement> announcements,
    required List<_i7scgk7k.Approval> approvals,
    required List<_in9eihvt.AgentStep> steps,
    required _i0yby4xs.EventSummary summary,
    required DateTime serverTime,
  }) = _RoomViewImpl;

  factory RoomView.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomView(
      room: _in5kys4i.Protocol().deserialize<_ieflxecy.Room>(
        jsonSerialization['room'],
      ),
      me: _in5kys4i.Protocol().deserialize<_ih83ei55.Participant>(
        jsonSerialization['me'],
      ),
      agentName: jsonSerialization['agentName'] as String,
      agentIsWorking: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['agentIsWorking'],
      ),
      people: _in5kys4i.Protocol().deserialize<List<_iadv54fa.PersonView>>(
        jsonSerialization['people'],
      ),
      incidents: _in5kys4i.Protocol().deserialize<List<_iy4wsyyx.Incident>>(
        jsonSerialization['incidents'],
      ),
      statusLines: _in5kys4i.Protocol().deserialize<Map<int, String>>(
        jsonSerialization['statusLines'],
      ),
      reports: _in5kys4i.Protocol().deserialize<List<_i2t8i3ij.Report>>(
        jsonSerialization['reports'],
      ),
      tasks: _in5kys4i.Protocol().deserialize<List<_ilmm4gnl.HelpTask>>(
        jsonSerialization['tasks'],
      ),
      checks: _in5kys4i.Protocol().deserialize<List<_ittv48su.CrowdCheck>>(
        jsonSerialization['checks'],
      ),
      answeredCheckIds: _in5kys4i.Protocol().deserialize<List<int>>(
        jsonSerialization['answeredCheckIds'],
      ),
      announcements: _in5kys4i.Protocol()
          .deserialize<List<_i6hlivjb.Announcement>>(
            jsonSerialization['announcements'],
          ),
      approvals: _in5kys4i.Protocol().deserialize<List<_i7scgk7k.Approval>>(
        jsonSerialization['approvals'],
      ),
      steps: _in5kys4i.Protocol().deserialize<List<_in9eihvt.AgentStep>>(
        jsonSerialization['steps'],
      ),
      summary: _in5kys4i.Protocol().deserialize<_i0yby4xs.EventSummary>(
        jsonSerialization['summary'],
      ),
      serverTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['serverTime'],
      ),
    );
  }

  _ieflxecy.Room room;

  _ih83ei55.Participant me;

  /// "Built-in rules", or the name of the model in use.
  String agentName;

  bool agentIsWorking;

  List<_iadv54fa.PersonView> people;

  List<_iy4wsyyx.Incident> incidents;

  /// Incident id to one plain sentence on where things stand.
  Map<int, String> statusLines;

  List<_i2t8i3ij.Report> reports;

  List<_ilmm4gnl.HelpTask> tasks;

  List<_ittv48su.CrowdCheck> checks;

  /// Ids of checks this person has already answered.
  List<int> answeredCheckIds;

  List<_i6hlivjb.Announcement> announcements;

  List<_i7scgk7k.Approval> approvals;

  List<_in9eihvt.AgentStep> steps;

  _i0yby4xs.EventSummary summary;

  /// Lets the app draw countdowns correctly even if the phone clock is off.
  DateTime serverTime;

  /// Returns a shallow copy of this [RoomView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomView copyWith({
    _ieflxecy.Room? room,
    _ih83ei55.Participant? me,
    String? agentName,
    bool? agentIsWorking,
    List<_iadv54fa.PersonView>? people,
    List<_iy4wsyyx.Incident>? incidents,
    Map<int, String>? statusLines,
    List<_i2t8i3ij.Report>? reports,
    List<_ilmm4gnl.HelpTask>? tasks,
    List<_ittv48su.CrowdCheck>? checks,
    List<int>? answeredCheckIds,
    List<_i6hlivjb.Announcement>? announcements,
    List<_i7scgk7k.Approval>? approvals,
    List<_in9eihvt.AgentStep>? steps,
    _i0yby4xs.EventSummary? summary,
    DateTime? serverTime,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomView',
      'room': room.toJson(),
      'me': me.toJson(),
      'agentName': agentName,
      'agentIsWorking': agentIsWorking,
      'people': people.toJson(valueToJson: (v) => v.toJson()),
      'incidents': incidents.toJson(valueToJson: (v) => v.toJson()),
      'statusLines': statusLines.toJson(),
      'reports': reports.toJson(valueToJson: (v) => v.toJson()),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJson()),
      'checks': checks.toJson(valueToJson: (v) => v.toJson()),
      'answeredCheckIds': answeredCheckIds.toJson(),
      'announcements': announcements.toJson(valueToJson: (v) => v.toJson()),
      'approvals': approvals.toJson(valueToJson: (v) => v.toJson()),
      'steps': steps.toJson(valueToJson: (v) => v.toJson()),
      'summary': summary.toJson(),
      'serverTime': serverTime.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomView',
      'room': room.toJsonForProtocol(),
      'me': me.toJsonForProtocol(),
      'agentName': agentName,
      'agentIsWorking': agentIsWorking,
      'people': people.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'incidents': incidents.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'statusLines': statusLines.toJson(),
      'reports': reports.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'tasks': tasks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'checks': checks.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'answeredCheckIds': answeredCheckIds.toJson(),
      'announcements': announcements.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'approvals': approvals.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'steps': steps.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'summary': summary.toJsonForProtocol(),
      'serverTime': serverTime.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RoomViewImpl extends RoomView {
  _RoomViewImpl({
    required _ieflxecy.Room room,
    required _ih83ei55.Participant me,
    required String agentName,
    required bool agentIsWorking,
    required List<_iadv54fa.PersonView> people,
    required List<_iy4wsyyx.Incident> incidents,
    required Map<int, String> statusLines,
    required List<_i2t8i3ij.Report> reports,
    required List<_ilmm4gnl.HelpTask> tasks,
    required List<_ittv48su.CrowdCheck> checks,
    required List<int> answeredCheckIds,
    required List<_i6hlivjb.Announcement> announcements,
    required List<_i7scgk7k.Approval> approvals,
    required List<_in9eihvt.AgentStep> steps,
    required _i0yby4xs.EventSummary summary,
    required DateTime serverTime,
  }) : super._(
         room: room,
         me: me,
         agentName: agentName,
         agentIsWorking: agentIsWorking,
         people: people,
         incidents: incidents,
         statusLines: statusLines,
         reports: reports,
         tasks: tasks,
         checks: checks,
         answeredCheckIds: answeredCheckIds,
         announcements: announcements,
         approvals: approvals,
         steps: steps,
         summary: summary,
         serverTime: serverTime,
       );

  /// Returns a shallow copy of this [RoomView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomView copyWith({
    _ieflxecy.Room? room,
    _ih83ei55.Participant? me,
    String? agentName,
    bool? agentIsWorking,
    List<_iadv54fa.PersonView>? people,
    List<_iy4wsyyx.Incident>? incidents,
    Map<int, String>? statusLines,
    List<_i2t8i3ij.Report>? reports,
    List<_ilmm4gnl.HelpTask>? tasks,
    List<_ittv48su.CrowdCheck>? checks,
    List<int>? answeredCheckIds,
    List<_i6hlivjb.Announcement>? announcements,
    List<_i7scgk7k.Approval>? approvals,
    List<_in9eihvt.AgentStep>? steps,
    _i0yby4xs.EventSummary? summary,
    DateTime? serverTime,
  }) {
    return RoomView(
      room: room ?? this.room.copyWith(),
      me: me ?? this.me.copyWith(),
      agentName: agentName ?? this.agentName,
      agentIsWorking: agentIsWorking ?? this.agentIsWorking,
      people: people ?? this.people.map((e0) => e0.copyWith()).toList(),
      incidents:
          incidents ?? this.incidents.map((e0) => e0.copyWith()).toList(),
      statusLines:
          statusLines ??
          this.statusLines.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      reports: reports ?? this.reports.map((e0) => e0.copyWith()).toList(),
      tasks: tasks ?? this.tasks.map((e0) => e0.copyWith()).toList(),
      checks: checks ?? this.checks.map((e0) => e0.copyWith()).toList(),
      answeredCheckIds:
          answeredCheckIds ?? this.answeredCheckIds.map((e0) => e0).toList(),
      announcements:
          announcements ??
          this.announcements.map((e0) => e0.copyWith()).toList(),
      approvals:
          approvals ?? this.approvals.map((e0) => e0.copyWith()).toList(),
      steps: steps ?? this.steps.map((e0) => e0.copyWith()).toList(),
      summary: summary ?? this.summary.copyWith(),
      serverTime: serverTime ?? this.serverTime,
    );
  }
}
