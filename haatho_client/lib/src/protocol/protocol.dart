/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'agent_step.dart' as _in9eihvt;
import 'announcement.dart' as _i6hlivjb;
import 'approval.dart' as _i7scgk7k;
import 'approval_kind.dart' as _iewiits7;
import 'approval_status.dart' as _iavug3by;
import 'check_answer.dart' as _ia7v98k0;
import 'crowd_answer.dart' as _il2cb01s;
import 'crowd_check.dart' as _ittv48su;
import 'event_summary.dart' as _i0yby4xs;
import 'help_task.dart' as _ilmm4gnl;
import 'incident.dart' as _iy4wsyyx;
import 'incident_status.dart' as _ikduxsi0;
import 'join_result.dart' as _irdkvnmr;
import 'participant.dart' as _ih83ei55;
import 'participant_role.dart' as _i5kza8cj;
import 'person_state.dart' as _iaujyhcl;
import 'person_view.dart' as _iadv54fa;
import 'report.dart' as _i2t8i3ij;
import 'report_receipt.dart' as _iodsaatl;
import 'room.dart' as _ieflxecy;
import 'room_exception.dart' as _izjkwir9;
import 'room_preview.dart' as _i8adpxw9;
import 'room_status.dart' as _ilj1at52;
import 'room_view.dart' as _ivhokgt7;
import 'severity.dart' as _iebdfjmf;
import 'step_kind.dart' as _i94yiu4l;
import 'task_status.dart' as _ic097rko;
export 'agent_step.dart';
export 'announcement.dart';
export 'approval.dart';
export 'approval_kind.dart';
export 'approval_status.dart';
export 'check_answer.dart';
export 'crowd_answer.dart';
export 'crowd_check.dart';
export 'event_summary.dart';
export 'help_task.dart';
export 'incident.dart';
export 'incident_status.dart';
export 'join_result.dart';
export 'participant.dart';
export 'participant_role.dart';
export 'person_state.dart';
export 'person_view.dart';
export 'report.dart';
export 'report_receipt.dart';
export 'room.dart';
export 'room_exception.dart';
export 'room_preview.dart';
export 'room_status.dart';
export 'room_view.dart';
export 'severity.dart';
export 'step_kind.dart';
export 'task_status.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_in9eihvt.AgentStep>,
          _isc.getType<_i6hlivjb.Announcement>,
          _isc.getType<_i7scgk7k.Approval>,
          _isc.getType<_iewiits7.ApprovalKind>,
          _isc.getType<_iavug3by.ApprovalStatus>,
          _isc.getType<_ia7v98k0.CheckAnswer>,
          _isc.getType<_il2cb01s.CrowdAnswer>,
          _isc.getType<_ittv48su.CrowdCheck>,
          _isc.getType<_i0yby4xs.EventSummary>,
          _isc.getType<_ilmm4gnl.HelpTask>,
          _isc.getType<_iy4wsyyx.Incident>,
          _isc.getType<_ikduxsi0.IncidentStatus>,
          _isc.getType<_irdkvnmr.JoinResult>,
          _isc.getType<_ih83ei55.Participant>,
          _isc.getType<_i5kza8cj.ParticipantRole>,
          _isc.getType<_iaujyhcl.PersonState>,
          _isc.getType<_iadv54fa.PersonView>,
          _isc.getType<_i2t8i3ij.Report>,
          _isc.getType<_iodsaatl.ReportReceipt>,
          _isc.getType<_ieflxecy.Room>,
          _isc.getType<_izjkwir9.RoomException>,
          _isc.getType<_i8adpxw9.RoomPreview>,
          _isc.getType<_ilj1at52.RoomStatus>,
          _isc.getType<_ivhokgt7.RoomView>,
          _isc.getType<_iebdfjmf.Severity>,
          _isc.getType<_i94yiu4l.StepKind>,
          _isc.getType<_ic097rko.TaskStatus>,
          _isc.getType<_in9eihvt.AgentStep?>,
          _isc.getType<_i6hlivjb.Announcement?>,
          _isc.getType<_i7scgk7k.Approval?>,
          _isc.getType<_iewiits7.ApprovalKind?>,
          _isc.getType<_iavug3by.ApprovalStatus?>,
          _isc.getType<_ia7v98k0.CheckAnswer?>,
          _isc.getType<_il2cb01s.CrowdAnswer?>,
          _isc.getType<_ittv48su.CrowdCheck?>,
          _isc.getType<_i0yby4xs.EventSummary?>,
          _isc.getType<_ilmm4gnl.HelpTask?>,
          _isc.getType<_iy4wsyyx.Incident?>,
          _isc.getType<_ikduxsi0.IncidentStatus?>,
          _isc.getType<_irdkvnmr.JoinResult?>,
          _isc.getType<_ih83ei55.Participant?>,
          _isc.getType<_i5kza8cj.ParticipantRole?>,
          _isc.getType<_iaujyhcl.PersonState?>,
          _isc.getType<_iadv54fa.PersonView?>,
          _isc.getType<_i2t8i3ij.Report?>,
          _isc.getType<_iodsaatl.ReportReceipt?>,
          _isc.getType<_ieflxecy.Room?>,
          _isc.getType<_izjkwir9.RoomException?>,
          _isc.getType<_i8adpxw9.RoomPreview?>,
          _isc.getType<_ilj1at52.RoomStatus?>,
          _isc.getType<_ivhokgt7.RoomView?>,
          _isc.getType<_iebdfjmf.Severity?>,
          _isc.getType<_i94yiu4l.StepKind?>,
          _isc.getType<_ic097rko.TaskStatus?>,
          _isc.getType<List<int>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_iadv54fa.PersonView>>,
          _isc.getType<List<_iy4wsyyx.Incident>>,
          _isc.getType<Map<int, String>>,
          _isc.getType<List<_i2t8i3ij.Report>>,
          _isc.getType<List<_ilmm4gnl.HelpTask>>,
          _isc.getType<List<_ittv48su.CrowdCheck>>,
          _isc.getType<List<_i6hlivjb.Announcement>>,
          _isc.getType<List<_i7scgk7k.Approval>>,
          _isc.getType<List<_in9eihvt.AgentStep>>,
          _isc.getType<List<String>>,
        ],
        modules: const [],
        classNames: const [
          'AgentStep',
          'Announcement',
          'Approval',
          'ApprovalKind',
          'ApprovalStatus',
          'CheckAnswer',
          'CrowdAnswer',
          'CrowdCheck',
          'EventSummary',
          'HelpTask',
          'Incident',
          'IncidentStatus',
          'JoinResult',
          'Participant',
          'ParticipantRole',
          'PersonState',
          'PersonView',
          'Report',
          'ReportReceipt',
          'Room',
          'RoomException',
          'RoomPreview',
          'RoomStatus',
          'RoomView',
          'Severity',
          'StepKind',
          'TaskStatus',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _in9eihvt.AgentStep) {
      return _in9eihvt.AgentStep.fromJson(data) as T;
    }
    if (t == _i6hlivjb.Announcement) {
      return _i6hlivjb.Announcement.fromJson(data) as T;
    }
    if (t == _i7scgk7k.Approval) {
      return _i7scgk7k.Approval.fromJson(data) as T;
    }
    if (t == _iewiits7.ApprovalKind) {
      return _iewiits7.ApprovalKind.fromJson(data) as T;
    }
    if (t == _iavug3by.ApprovalStatus) {
      return _iavug3by.ApprovalStatus.fromJson(data) as T;
    }
    if (t == _ia7v98k0.CheckAnswer) {
      return _ia7v98k0.CheckAnswer.fromJson(data) as T;
    }
    if (t == _il2cb01s.CrowdAnswer) {
      return _il2cb01s.CrowdAnswer.fromJson(data) as T;
    }
    if (t == _ittv48su.CrowdCheck) {
      return _ittv48su.CrowdCheck.fromJson(data) as T;
    }
    if (t == _i0yby4xs.EventSummary) {
      return _i0yby4xs.EventSummary.fromJson(data) as T;
    }
    if (t == _ilmm4gnl.HelpTask) {
      return _ilmm4gnl.HelpTask.fromJson(data) as T;
    }
    if (t == _iy4wsyyx.Incident) {
      return _iy4wsyyx.Incident.fromJson(data) as T;
    }
    if (t == _ikduxsi0.IncidentStatus) {
      return _ikduxsi0.IncidentStatus.fromJson(data) as T;
    }
    if (t == _irdkvnmr.JoinResult) {
      return _irdkvnmr.JoinResult.fromJson(data) as T;
    }
    if (t == _ih83ei55.Participant) {
      return _ih83ei55.Participant.fromJson(data) as T;
    }
    if (t == _i5kza8cj.ParticipantRole) {
      return _i5kza8cj.ParticipantRole.fromJson(data) as T;
    }
    if (t == _iaujyhcl.PersonState) {
      return _iaujyhcl.PersonState.fromJson(data) as T;
    }
    if (t == _iadv54fa.PersonView) {
      return _iadv54fa.PersonView.fromJson(data) as T;
    }
    if (t == _i2t8i3ij.Report) {
      return _i2t8i3ij.Report.fromJson(data) as T;
    }
    if (t == _iodsaatl.ReportReceipt) {
      return _iodsaatl.ReportReceipt.fromJson(data) as T;
    }
    if (t == _ieflxecy.Room) {
      return _ieflxecy.Room.fromJson(data) as T;
    }
    if (t == _izjkwir9.RoomException) {
      return _izjkwir9.RoomException.fromJson(data) as T;
    }
    if (t == _i8adpxw9.RoomPreview) {
      return _i8adpxw9.RoomPreview.fromJson(data) as T;
    }
    if (t == _ilj1at52.RoomStatus) {
      return _ilj1at52.RoomStatus.fromJson(data) as T;
    }
    if (t == _ivhokgt7.RoomView) {
      return _ivhokgt7.RoomView.fromJson(data) as T;
    }
    if (t == _iebdfjmf.Severity) {
      return _iebdfjmf.Severity.fromJson(data) as T;
    }
    if (t == _i94yiu4l.StepKind) {
      return _i94yiu4l.StepKind.fromJson(data) as T;
    }
    if (t == _ic097rko.TaskStatus) {
      return _ic097rko.TaskStatus.fromJson(data) as T;
    }
    if (t == _isc.getType<_in9eihvt.AgentStep?>()) {
      return (data != null ? _in9eihvt.AgentStep.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i6hlivjb.Announcement?>()) {
      return (data != null ? _i6hlivjb.Announcement.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7scgk7k.Approval?>()) {
      return (data != null ? _i7scgk7k.Approval.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iewiits7.ApprovalKind?>()) {
      return (data != null ? _iewiits7.ApprovalKind.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iavug3by.ApprovalStatus?>()) {
      return (data != null ? _iavug3by.ApprovalStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ia7v98k0.CheckAnswer?>()) {
      return (data != null ? _ia7v98k0.CheckAnswer.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_il2cb01s.CrowdAnswer?>()) {
      return (data != null ? _il2cb01s.CrowdAnswer.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ittv48su.CrowdCheck?>()) {
      return (data != null ? _ittv48su.CrowdCheck.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0yby4xs.EventSummary?>()) {
      return (data != null ? _i0yby4xs.EventSummary.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ilmm4gnl.HelpTask?>()) {
      return (data != null ? _ilmm4gnl.HelpTask.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iy4wsyyx.Incident?>()) {
      return (data != null ? _iy4wsyyx.Incident.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikduxsi0.IncidentStatus?>()) {
      return (data != null ? _ikduxsi0.IncidentStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_irdkvnmr.JoinResult?>()) {
      return (data != null ? _irdkvnmr.JoinResult.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ih83ei55.Participant?>()) {
      return (data != null ? _ih83ei55.Participant.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5kza8cj.ParticipantRole?>()) {
      return (data != null ? _i5kza8cj.ParticipantRole.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iaujyhcl.PersonState?>()) {
      return (data != null ? _iaujyhcl.PersonState.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iadv54fa.PersonView?>()) {
      return (data != null ? _iadv54fa.PersonView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2t8i3ij.Report?>()) {
      return (data != null ? _i2t8i3ij.Report.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iodsaatl.ReportReceipt?>()) {
      return (data != null ? _iodsaatl.ReportReceipt.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ieflxecy.Room?>()) {
      return (data != null ? _ieflxecy.Room.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izjkwir9.RoomException?>()) {
      return (data != null ? _izjkwir9.RoomException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8adpxw9.RoomPreview?>()) {
      return (data != null ? _i8adpxw9.RoomPreview.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ilj1at52.RoomStatus?>()) {
      return (data != null ? _ilj1at52.RoomStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivhokgt7.RoomView?>()) {
      return (data != null ? _ivhokgt7.RoomView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iebdfjmf.Severity?>()) {
      return (data != null ? _iebdfjmf.Severity.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i94yiu4l.StepKind?>()) {
      return (data != null ? _i94yiu4l.StepKind.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ic097rko.TaskStatus?>()) {
      return (data != null ? _ic097rko.TaskStatus.fromJson(data) : null) as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_iadv54fa.PersonView>) {
      return (data as List)
              .map((e) => deserialize<_iadv54fa.PersonView>(e))
              .toList()
          as T;
    }
    if (t == List<_iy4wsyyx.Incident>) {
      return (data as List)
              .map((e) => deserialize<_iy4wsyyx.Incident>(e))
              .toList()
          as T;
    }
    if (t == Map<int, String>) {
      return Map.fromEntries(
            (data as List).map(
              (e) => MapEntry(
                deserialize<int>(e['k']),
                deserialize<String>(e['v']),
              ),
            ),
          )
          as T;
    }
    if (t == List<_i2t8i3ij.Report>) {
      return (data as List)
              .map((e) => deserialize<_i2t8i3ij.Report>(e))
              .toList()
          as T;
    }
    if (t == List<_ilmm4gnl.HelpTask>) {
      return (data as List)
              .map((e) => deserialize<_ilmm4gnl.HelpTask>(e))
              .toList()
          as T;
    }
    if (t == List<_ittv48su.CrowdCheck>) {
      return (data as List)
              .map((e) => deserialize<_ittv48su.CrowdCheck>(e))
              .toList()
          as T;
    }
    if (t == List<_i6hlivjb.Announcement>) {
      return (data as List)
              .map((e) => deserialize<_i6hlivjb.Announcement>(e))
              .toList()
          as T;
    }
    if (t == List<_i7scgk7k.Approval>) {
      return (data as List)
              .map((e) => deserialize<_i7scgk7k.Approval>(e))
              .toList()
          as T;
    }
    if (t == List<_in9eihvt.AgentStep>) {
      return (data as List)
              .map((e) => deserialize<_in9eihvt.AgentStep>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _in9eihvt.AgentStep => 'AgentStep',
      _i6hlivjb.Announcement => 'Announcement',
      _i7scgk7k.Approval => 'Approval',
      _iewiits7.ApprovalKind => 'ApprovalKind',
      _iavug3by.ApprovalStatus => 'ApprovalStatus',
      _ia7v98k0.CheckAnswer => 'CheckAnswer',
      _il2cb01s.CrowdAnswer => 'CrowdAnswer',
      _ittv48su.CrowdCheck => 'CrowdCheck',
      _i0yby4xs.EventSummary => 'EventSummary',
      _ilmm4gnl.HelpTask => 'HelpTask',
      _iy4wsyyx.Incident => 'Incident',
      _ikduxsi0.IncidentStatus => 'IncidentStatus',
      _irdkvnmr.JoinResult => 'JoinResult',
      _ih83ei55.Participant => 'Participant',
      _i5kza8cj.ParticipantRole => 'ParticipantRole',
      _iaujyhcl.PersonState => 'PersonState',
      _iadv54fa.PersonView => 'PersonView',
      _i2t8i3ij.Report => 'Report',
      _iodsaatl.ReportReceipt => 'ReportReceipt',
      _ieflxecy.Room => 'Room',
      _izjkwir9.RoomException => 'RoomException',
      _i8adpxw9.RoomPreview => 'RoomPreview',
      _ilj1at52.RoomStatus => 'RoomStatus',
      _ivhokgt7.RoomView => 'RoomView',
      _iebdfjmf.Severity => 'Severity',
      _i94yiu4l.StepKind => 'StepKind',
      _ic097rko.TaskStatus => 'TaskStatus',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('haatho.', '');
    }

    switch (data) {
      case _in9eihvt.AgentStep():
        return 'AgentStep';
      case _i6hlivjb.Announcement():
        return 'Announcement';
      case _i7scgk7k.Approval():
        return 'Approval';
      case _iewiits7.ApprovalKind():
        return 'ApprovalKind';
      case _iavug3by.ApprovalStatus():
        return 'ApprovalStatus';
      case _ia7v98k0.CheckAnswer():
        return 'CheckAnswer';
      case _il2cb01s.CrowdAnswer():
        return 'CrowdAnswer';
      case _ittv48su.CrowdCheck():
        return 'CrowdCheck';
      case _i0yby4xs.EventSummary():
        return 'EventSummary';
      case _ilmm4gnl.HelpTask():
        return 'HelpTask';
      case _iy4wsyyx.Incident():
        return 'Incident';
      case _ikduxsi0.IncidentStatus():
        return 'IncidentStatus';
      case _irdkvnmr.JoinResult():
        return 'JoinResult';
      case _ih83ei55.Participant():
        return 'Participant';
      case _i5kza8cj.ParticipantRole():
        return 'ParticipantRole';
      case _iaujyhcl.PersonState():
        return 'PersonState';
      case _iadv54fa.PersonView():
        return 'PersonView';
      case _i2t8i3ij.Report():
        return 'Report';
      case _iodsaatl.ReportReceipt():
        return 'ReportReceipt';
      case _ieflxecy.Room():
        return 'Room';
      case _izjkwir9.RoomException():
        return 'RoomException';
      case _i8adpxw9.RoomPreview():
        return 'RoomPreview';
      case _ilj1at52.RoomStatus():
        return 'RoomStatus';
      case _ivhokgt7.RoomView():
        return 'RoomView';
      case _iebdfjmf.Severity():
        return 'Severity';
      case _i94yiu4l.StepKind():
        return 'StepKind';
      case _ic097rko.TaskStatus():
        return 'TaskStatus';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AgentStep') {
      return deserialize<_in9eihvt.AgentStep>(data['data']);
    }
    if (dataClassName == 'Announcement') {
      return deserialize<_i6hlivjb.Announcement>(data['data']);
    }
    if (dataClassName == 'Approval') {
      return deserialize<_i7scgk7k.Approval>(data['data']);
    }
    if (dataClassName == 'ApprovalKind') {
      return deserialize<_iewiits7.ApprovalKind>(data['data']);
    }
    if (dataClassName == 'ApprovalStatus') {
      return deserialize<_iavug3by.ApprovalStatus>(data['data']);
    }
    if (dataClassName == 'CheckAnswer') {
      return deserialize<_ia7v98k0.CheckAnswer>(data['data']);
    }
    if (dataClassName == 'CrowdAnswer') {
      return deserialize<_il2cb01s.CrowdAnswer>(data['data']);
    }
    if (dataClassName == 'CrowdCheck') {
      return deserialize<_ittv48su.CrowdCheck>(data['data']);
    }
    if (dataClassName == 'EventSummary') {
      return deserialize<_i0yby4xs.EventSummary>(data['data']);
    }
    if (dataClassName == 'HelpTask') {
      return deserialize<_ilmm4gnl.HelpTask>(data['data']);
    }
    if (dataClassName == 'Incident') {
      return deserialize<_iy4wsyyx.Incident>(data['data']);
    }
    if (dataClassName == 'IncidentStatus') {
      return deserialize<_ikduxsi0.IncidentStatus>(data['data']);
    }
    if (dataClassName == 'JoinResult') {
      return deserialize<_irdkvnmr.JoinResult>(data['data']);
    }
    if (dataClassName == 'Participant') {
      return deserialize<_ih83ei55.Participant>(data['data']);
    }
    if (dataClassName == 'ParticipantRole') {
      return deserialize<_i5kza8cj.ParticipantRole>(data['data']);
    }
    if (dataClassName == 'PersonState') {
      return deserialize<_iaujyhcl.PersonState>(data['data']);
    }
    if (dataClassName == 'PersonView') {
      return deserialize<_iadv54fa.PersonView>(data['data']);
    }
    if (dataClassName == 'Report') {
      return deserialize<_i2t8i3ij.Report>(data['data']);
    }
    if (dataClassName == 'ReportReceipt') {
      return deserialize<_iodsaatl.ReportReceipt>(data['data']);
    }
    if (dataClassName == 'Room') {
      return deserialize<_ieflxecy.Room>(data['data']);
    }
    if (dataClassName == 'RoomException') {
      return deserialize<_izjkwir9.RoomException>(data['data']);
    }
    if (dataClassName == 'RoomPreview') {
      return deserialize<_i8adpxw9.RoomPreview>(data['data']);
    }
    if (dataClassName == 'RoomStatus') {
      return deserialize<_ilj1at52.RoomStatus>(data['data']);
    }
    if (dataClassName == 'RoomView') {
      return deserialize<_ivhokgt7.RoomView>(data['data']);
    }
    if (dataClassName == 'Severity') {
      return deserialize<_iebdfjmf.Severity>(data['data']);
    }
    if (dataClassName == 'StepKind') {
      return deserialize<_i94yiu4l.StepKind>(data['data']);
    }
    if (dataClassName == 'TaskStatus') {
      return deserialize<_ic097rko.TaskStatus>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'haatho';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
