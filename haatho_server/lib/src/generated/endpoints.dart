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
import 'package:haatho_server/src/generated/check_answer.dart' as _i2oiogjo;
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/crowd_endpoint.dart' as _ia0d8hsh;
import '../endpoints/event_endpoint.dart' as _icw8lb6p;
import '../endpoints/organiser_endpoint.dart' as _imob6iw1;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'crowd': _ia0d8hsh.CrowdEndpoint()
        ..initialize(
          server,
          'crowd',
          null,
        ),
      'event': _icw8lb6p.EventEndpoint()
        ..initialize(
          server,
          'event',
          null,
        ),
      'organiser': _imob6iw1.OrganiserEndpoint()
        ..initialize(
          server,
          'organiser',
          null,
        ),
    };
    connectors['crowd'] = _is.EndpointConnector(
      name: 'crowd',
      endpoint: endpoints['crowd']!,
      methodConnectors: {
        'report': _is.MethodConnector(
          name: 'report',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'zone': _is.ParameterDescription(
              name: 'zone',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['crowd'] as _ia0d8hsh.CrowdEndpoint).report(
                session,
                params['token'],
                zone: params['zone'],
                text: params['text'],
              ),
        ),
        'answer': _is.MethodConnector(
          name: 'answer',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'checkId': _is.ParameterDescription(
              name: 'checkId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'answer': _is.ParameterDescription(
              name: 'answer',
              type: _is.getType<_i2oiogjo.CheckAnswer>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['crowd'] as _ia0d8hsh.CrowdEndpoint).answer(
                session,
                params['token'],
                checkId: params['checkId'],
                answer: params['answer'],
              ),
        ),
        'respondToTask': _is.MethodConnector(
          name: 'respondToTask',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'accept': _is.ParameterDescription(
              name: 'accept',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['crowd'] as _ia0d8hsh.CrowdEndpoint).respondToTask(
                    session,
                    params['token'],
                    taskId: params['taskId'],
                    accept: params['accept'],
                  ),
        ),
        'finishTask': _is.MethodConnector(
          name: 'finishTask',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'taskId': _is.ParameterDescription(
              name: 'taskId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'needsBackup': _is.ParameterDescription(
              name: 'needsBackup',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['crowd'] as _ia0d8hsh.CrowdEndpoint).finishTask(
                    session,
                    params['token'],
                    taskId: params['taskId'],
                    needsBackup: params['needsBackup'],
                  ),
        ),
      },
    );
    connectors['event'] = _is.EndpointConnector(
      name: 'event',
      endpoint: endpoints['event']!,
      methodConnectors: {
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'zones': _is.ParameterDescription(
              name: 'zones',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
            'practice': _is.ParameterDescription(
              name: 'practice',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['event'] as _icw8lb6p.EventEndpoint).create(
                session,
                name: params['name'],
                zones: params['zones'],
                practice: params['practice'],
              ),
        ),
        'preview': _is.MethodConnector(
          name: 'preview',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['event'] as _icw8lb6p.EventEndpoint).preview(
                    session,
                    params['code'],
                  ),
        ),
        'join': _is.MethodConnector(
          name: 'join',
          params: {
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'nickname': _is.ParameterDescription(
              name: 'nickname',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'zone': _is.ParameterDescription(
              name: 'zone',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['event'] as _icw8lb6p.EventEndpoint).join(
                session,
                code: params['code'],
                nickname: params['nickname'],
                zone: params['zone'],
              ),
        ),
        'moveTo': _is.MethodConnector(
          name: 'moveTo',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'zone': _is.ParameterDescription(
              name: 'zone',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['event'] as _icw8lb6p.EventEndpoint).moveTo(
                session,
                params['token'],
                params['zone'],
              ),
        ),
        'setHelper': _is.MethodConnector(
          name: 'setHelper',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'isHelper': _is.ParameterDescription(
              name: 'isHelper',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'skills': _is.ParameterDescription(
              name: 'skills',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['event'] as _icw8lb6p.EventEndpoint).setHelper(
                    session,
                    params['token'],
                    isHelper: params['isHelper'],
                    skills: params['skills'],
                  ),
        ),
        'leave': _is.MethodConnector(
          name: 'leave',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['event'] as _icw8lb6p.EventEndpoint).leave(
                session,
                params['token'],
              ),
        ),
        'watch': _is.MethodStreamConnector(
          name: 'watch',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['event'] as _icw8lb6p.EventEndpoint).watch(
                session,
                params['token'],
              ),
        ),
      },
    );
    connectors['organiser'] = _is.EndpointConnector(
      name: 'organiser',
      endpoint: endpoints['organiser']!,
      methodConnectors: {
        'decide': _is.MethodConnector(
          name: 'decide',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'approvalId': _is.ParameterDescription(
              name: 'approvalId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'approve': _is.ParameterDescription(
              name: 'approve',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['organiser'] as _imob6iw1.OrganiserEndpoint)
                  .decide(
                    session,
                    params['token'],
                    approvalId: params['approvalId'],
                    approve: params['approve'],
                  ),
        ),
        'closeIncident': _is.MethodConnector(
          name: 'closeIncident',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'incidentId': _is.ParameterDescription(
              name: 'incidentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['organiser'] as _imob6iw1.OrganiserEndpoint)
                  .closeIncident(
                    session,
                    params['token'],
                    incidentId: params['incidentId'],
                  ),
        ),
        'setPaused': _is.MethodConnector(
          name: 'setPaused',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'paused': _is.ParameterDescription(
              name: 'paused',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['organiser'] as _imob6iw1.OrganiserEndpoint)
                  .setPaused(
                    session,
                    params['token'],
                    paused: params['paused'],
                  ),
        ),
        'end': _is.MethodConnector(
          name: 'end',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['organiser'] as _imob6iw1.OrganiserEndpoint).end(
                    session,
                    params['token'],
                  ),
        ),
        'practise': _is.MethodConnector(
          name: 'practise',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'scenario': _is.ParameterDescription(
              name: 'scenario',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['organiser'] as _imob6iw1.OrganiserEndpoint)
                  .practise(
                    session,
                    params['token'],
                    params['scenario'],
                  ),
        ),
      },
    );
  }
}
