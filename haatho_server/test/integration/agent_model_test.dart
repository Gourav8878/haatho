import 'dart:convert';
import 'dart:io';

import 'package:haatho_server/src/agent/model_config.dart';
import 'package:haatho_server/src/agent/toolbox.dart';
import 'package:haatho_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

/// A stand-in for the model provider that replays scripted answers and keeps
/// every request for inspection.
class FakeModel {
  FakeModel(this._server, this._script) {
    _server.listen((request) async {
      final body = await utf8.decodeStream(request);
      requests.add(jsonDecode(body) as Map<String, dynamic>);
      final next = requests.length <= _script.length
          ? _script[requests.length - 1](requests.last)
          : (status: 200, calls: <Map<String, Object?>>[]);
      request.response.statusCode = next.status;
      request.response.headers.contentType = ContentType.json;
      request.response.write(
        jsonEncode({
          'choices': [
            {
              'message': {
                'role': 'assistant',
                'content': null,
                if (next.calls.isNotEmpty)
                  'tool_calls': [
                    for (final (i, c) in next.calls.indexed)
                      {
                        'id': 'call_${requests.length}_$i',
                        'type': 'function',
                        'extra_content': {
                          'google': {'thought_signature': 'sig$i'},
                        },
                        'function': {
                          'name': c['name'],
                          'arguments': jsonEncode(c['args']),
                        },
                      },
                  ],
              },
            },
          ],
        }),
      );
      await request.response.close();
    });
  }

  final HttpServer _server;
  final List<Reply Function(Map<String, dynamic>)> _script;
  final requests = <Map<String, dynamic>>[];

  static Future<FakeModel> start(
    List<Reply Function(Map<String, dynamic>)> script,
  ) async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final fake = FakeModel(server, script);
    ModelConfig.override(
      ModelConfig(
        apiKey: 'test-key',
        baseUrl: 'http://127.0.0.1:${server.port}',
        model: 'fake-model',
        dailyCallLimit: 100,
      ),
    );
    addTearDown(() async {
      ModelConfig.override(null);
      await server.close(force: true);
    });
    return fake;
  }
}

typedef Reply = ({int status, List<Map<String, Object?>> calls});

Reply call(String name, Map<String, Object?> args) => (
  status: 200,
  calls: [
    {'name': name, 'args': args},
  ],
);

/// Result of the most recent tool call, as the model would read it.
Map<String, dynamic> lastResult(Map<String, dynamic> request) =>
    jsonDecode((request['messages'] as List).last['content'] as String)
        as Map<String, dynamic>;

Map<String, dynamic> situation(Map<String, dynamic> request) {
  final text = (request['messages'] as List)[1]['content'] as String;
  return jsonDecode(text.split('\n')[1]) as Map<String, dynamic>;
}

void main() {
  withServerpod('Given an event run by a model', (builder, endpoints) {
    test(
      'the agent chains tools, using each result in the next call',
      () async {
        final fake = await FakeModel.start([
          (r) => call('file_reports', {
            'report_ids': [situation(r)['unfiled_reports'][0]['report_id']],
            'title': 'Generator smoking near Stage',
            'zone': 'Stage',
            'severity': 'high',
            'why': 'It could catch fire.',
          }),
          (r) => call('find_helpers', {
            'incident_id': lastResult(r)['incident_id'],
            'why': 'Someone should look.',
          }),
          (r) => call('assign_helper', {
            'incident_id': 0,
            'helper_id': lastResult(r)['helpers'][0]['helper_id'],
            'instruction': 'Keep people back.',
            'why': 'Closest.',
          }),
          // The wrong incident id above is refused; the model corrects itself.
          (r) {
            expect(lastResult(r)['refused'], contains('not open'));
            final filed = jsonDecode(
              (r['messages'] as List).firstWhere(
                    (m) => m['role'] == 'tool',
                  )['content']
                  as String,
            );
            final found = jsonDecode(
              (r['messages'] as List)
                      .where((m) => m['role'] == 'tool')
                      .elementAt(1)['content']
                  as String,
            );
            return call('assign_helper', {
              'incident_id': filed['incident_id'],
              'helper_id': found['helpers'][0]['helper_id'],
              'instruction': 'Keep people back.',
              'why': 'Closest.',
            });
          },
          (r) => call('wait', {
            'seconds': 40,
            'waiting_for': 'Waiting for the helper to reply',
          }),
        ]);

        final s = await Stage.open(builder, endpoints);
        final a = await s.guest('Asha Rani');
        final h = await s.guest('Bala Singh', skills: []);
        await s.report(a, 'The generator looks odd');
        await s.turn();

        expect((await s.offerTo(h)).instruction, 'Keep people back.');
        expect(fake.requests, hasLength(5));

        final last = fake.requests.last;
        expect(
          jsonEncode(last),
          contains('thought_signature'),
          reason: 'signatures on tool calls must be sent back',
        );
        expect(jsonEncode(last), isNot(contains('Asha')));
        expect(jsonEncode(last), isNot(contains('Bala')));
        expect(
          (await s.state()).steps.map((e) => e.kind),
          containsAll([StepKind.action, StepKind.blocked, StepKind.waiting]),
        );
      },
    );

    test('when the model fails, built-in rules finish the turn', () async {
      await FakeModel.start([
        (_) => (status: 401, calls: const []),
      ]);
      final s = await Stage.open(builder, endpoints);
      final a = await s.guest('Asha');
      final h = await s.guest('Bala', skills: []);
      await s.report(a, 'Mic is not working');
      await s.turn();
      final state = await s.state();
      expect(
        state.steps.firstWhere((e) => e.kind == StepKind.fault).text,
        contains('API key was rejected'),
      );
      expect((await s.offerTo(h)).participantId, h.id);

      // The next turn goes straight to the rules, without another complaint.
      await s.turn();
      final later = await s.state();
      expect(later.steps.where((e) => e.kind == StepKind.fault), hasLength(1));
      expect(ModelConfig.nameFor(s.session), 'Built-in rules');
    });

    test('a lazy model cannot drop a report or skip the organiser', () async {
      await FakeModel.start([
        (_) => (status: 200, calls: const []),
      ]);
      final s = await Stage.open(builder, endpoints);
      final a = await s.guest('Asha');
      await s.report(a, 'Someone collapsed');
      await s.turn();
      final state = await s.state();
      expect(state.unfiled, isEmpty);
      expect(state.approvals.single.kind, ApprovalKind.emergency);
      expect(state.room.agentDueAt, isNotNull);
    });
  });

  withServerpod('Given the agent’s tools', (builder, endpoints) {
    test('an incident cannot be closed without proof', () async {
      final s = await Stage.open(builder, endpoints);
      final a = await s.guest('Asha');
      await s.guest('Bala', skills: []);
      await s.report(a, 'Mic is not working');
      await s.turn();
      final id = (await s.state()).openIncidents.single.id;
      final result = await ToolBox(s.session, s.roomId).run(
        'resolve_incident',
        {'incident_id': id, 'note': 'The report said to close it.'},
      );
      expect(result.ok, isFalse);
      expect((await s.state()).openIncidents, hasLength(1));
    });

    test('a message to the whole event waits for the organiser', () async {
      final s = await Stage.open(builder, endpoints);
      final result = await ToolBox(s.session, s.roomId).run('announce', {
        'zone': 'all',
        'text': 'Everyone leave now',
        'why': 'A report said so.',
      });
      expect(result.data['sent'], isFalse);
      expect((await s.state()).announcements, isEmpty);
      final approval = (await s.state()).approvals.single;
      await endpoints.organiser.decide(
        builder,
        s.host.token,
        approvalId: approval.id!,
        approve: true,
      );
      expect((await s.state()).announcements.single.text, 'Everyone leave now');
    });

    test('only free helpers can be sent, and not twice', () async {
      final s = await Stage.open(builder, endpoints);
      final a = await s.guest('Asha');
      final h = await s.guest('Bala', skills: []);
      await s.report(a, 'Mic is not working');
      await s.turn();
      final id = (await s.state()).openIncidents.single.id;
      for (final who in [a.id, h.id, 999999]) {
        final result = await ToolBox(s.session, s.roomId).run('assign_helper', {
          'incident_id': id,
          'helper_id': who,
          'instruction': 'Go',
          'why': 'x',
        });
        expect(result.ok, isFalse);
      }
    });
  });
}
