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
import 'dart:async' as _ida;
import 'package:haatho_client/src/protocol/check_answer.dart' as _iwmsxt0f;
import 'package:haatho_client/src/protocol/join_result.dart' as _iqorult0;
import 'package:haatho_client/src/protocol/report_receipt.dart' as _iq13r00k;
import 'package:haatho_client/src/protocol/room_preview.dart' as _ilqj824e;
import 'package:haatho_client/src/protocol/room_view.dart' as _iuoto3mb;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// What guests do from their phones.
/// {@category Endpoint}
class EndpointCrowd extends _isc.EndpointRef {
  EndpointCrowd(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'crowd';

  _ida.Future<_iq13r00k.ReportReceipt> report(
    String token, {
    required String zone,
    required String text,
  }) => caller.callServerEndpoint<_iq13r00k.ReportReceipt>(
    'crowd',
    'report',
    {
      'token': token,
      'zone': zone,
      'text': text,
    },
  );

  _ida.Future<void> answer(
    String token, {
    required int checkId,
    required _iwmsxt0f.CheckAnswer answer,
  }) => caller.callServerEndpoint<void>(
    'crowd',
    'answer',
    {
      'token': token,
      'checkId': checkId,
      'answer': answer,
    },
  );

  _ida.Future<void> respondToTask(
    String token, {
    required int taskId,
    required bool accept,
  }) => caller.callServerEndpoint<void>(
    'crowd',
    'respondToTask',
    {
      'token': token,
      'taskId': taskId,
      'accept': accept,
    },
  );

  /// The helper is done, or is there and needs more hands.
  _ida.Future<void> finishTask(
    String token, {
    required int taskId,
    required bool needsBackup,
  }) => caller.callServerEndpoint<void>(
    'crowd',
    'finishTask',
    {
      'token': token,
      'taskId': taskId,
      'needsBackup': needsBackup,
    },
  );
}

/// Creating, joining, watching and ending an event.
/// {@category Endpoint}
class EndpointEvent extends _isc.EndpointRef {
  EndpointEvent(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'event';

  /// Starts an event and returns the organiser's session. With [practice], a
  /// simulated crowd is already there.
  _ida.Future<_iqorult0.JoinResult> create({
    required String name,
    required List<String> zones,
    required bool practice,
  }) => caller.callServerEndpoint<_iqorult0.JoinResult>(
    'event',
    'create',
    {
      'name': name,
      'zones': zones,
      'practice': practice,
    },
  );

  /// Looks up an event by its code, so the app can show its name and areas
  /// before someone joins.
  _ida.Future<_ilqj824e.RoomPreview> preview(String code) =>
      caller.callServerEndpoint<_ilqj824e.RoomPreview>(
        'event',
        'preview',
        {'code': code},
      );

  _ida.Future<_iqorult0.JoinResult> join({
    required String code,
    required String nickname,
    required String zone,
  }) => caller.callServerEndpoint<_iqorult0.JoinResult>(
    'event',
    'join',
    {
      'code': code,
      'nickname': nickname,
      'zone': zone,
    },
  );

  /// The live connection. Sends the full current view at once, so late joiners
  /// and reconnecting phones are never behind, then again after every change.
  _ida.Stream<_iuoto3mb.RoomView> watch(String token) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iuoto3mb.RoomView>,
        _iuoto3mb.RoomView
      >(
        'event',
        'watch',
        {'token': token},
        {},
      );

  _ida.Future<void> moveTo(
    String token,
    String zone,
  ) => caller.callServerEndpoint<void>(
    'event',
    'moveTo',
    {
      'token': token,
      'zone': zone,
    },
  );

  _ida.Future<void> setHelper(
    String token, {
    required bool isHelper,
    required List<String> skills,
  }) => caller.callServerEndpoint<void>(
    'event',
    'setHelper',
    {
      'token': token,
      'isHelper': isHelper,
      'skills': skills,
    },
  );

  /// Leaves for good and deletes this person's data.
  _ida.Future<void> leave(String token) => caller.callServerEndpoint<void>(
    'event',
    'leave',
    {'token': token},
  );
}

/// What only the organiser can do.
/// {@category Endpoint}
class EndpointOrganiser extends _isc.EndpointRef {
  EndpointOrganiser(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'organiser';

  _ida.Future<void> decide(
    String token, {
    required int approvalId,
    required bool approve,
  }) => caller.callServerEndpoint<void>(
    'organiser',
    'decide',
    {
      'token': token,
      'approvalId': approvalId,
      'approve': approve,
    },
  );

  _ida.Future<void> closeIncident(
    String token, {
    required int incidentId,
  }) => caller.callServerEndpoint<void>(
    'organiser',
    'closeIncident',
    {
      'token': token,
      'incidentId': incidentId,
    },
  );

  /// Holds the agent without stopping reports, or lets it carry on.
  _ida.Future<void> setPaused(
    String token, {
    required bool paused,
  }) => caller.callServerEndpoint<void>(
    'organiser',
    'setPaused',
    {
      'token': token,
      'paused': paused,
    },
  );

  /// Ends the event for everyone. Names, skills and the words people wrote are
  /// deleted; only the incidents and counts stay for the summary.
  _ida.Future<void> end(String token) => caller.callServerEndpoint<void>(
    'organiser',
    'end',
    {'token': token},
  );

  /// Practice events only: makes the simulated crowd report something.
  _ida.Future<void> practise(
    String token,
    String scenario,
  ) => caller.callServerEndpoint<void>(
    'organiser',
    'practise',
    {
      'token': token,
      'scenario': scenario,
    },
  );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointCrowd crowd = EndpointCrowd(this);

  late final EndpointEvent event = EndpointEvent(this);

  late final EndpointOrganiser organiser = EndpointOrganiser(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'crowd': crowd,
    'event': event,
    'organiser': organiser,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
