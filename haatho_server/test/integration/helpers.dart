import 'package:haatho_server/src/agent/agent_runner.dart';
import 'package:haatho_server/src/generated/protocol.dart';
import 'package:haatho_server/src/room/identity.dart';
import 'package:haatho_server/src/room/presence.dart';
import 'package:haatho_server/src/room/room_actions.dart';
import 'package:haatho_server/src/room/room_state.dart';
import 'package:serverpod/serverpod.dart';

import 'test_tools/serverpod_test_tools.dart';

/// One event with a host, driven step by step instead of by the timer.
class Stage {
  Stage._(this.builder, this.endpoints, this.host, this.roomId);

  final TestSessionBuilder builder;
  final TestEndpoints endpoints;
  final JoinResult host;
  final int roomId;

  late final Session session = builder.build();

  static Future<Stage> open(
    TestSessionBuilder builder,
    TestEndpoints endpoints, {
    List<String> zones = const ['Stage', 'Food'],
    bool practice = false,
  }) async {
    Presence.clear();
    final host = await endpoints.event.create(
      builder,
      name: 'Test fest',
      zones: zones,
      practice: practice,
    );
    final me = await Identity.require(builder.build(), host.token);
    return Stage._(builder, endpoints, host, me.roomId);
  }

  Future<Person> guest(
    String name, {
    String zone = 'Stage',
    List<String>? skills,
  }) async {
    final joined = await endpoints.event.join(
      builder,
      code: host.code,
      nickname: name,
      zone: zone,
    );
    final row = await Identity.require(session, joined.token);
    Presence.arrive(roomId, row.id!);
    if (skills != null) {
      await endpoints.event.setHelper(
        builder,
        joined.token,
        isHelper: true,
        skills: skills,
      );
    }
    return Person(joined.token, row.id!);
  }

  Future<void> report(Person by, String text, {String zone = 'Stage'}) =>
      endpoints.crowd.report(builder, by.token, zone: zone, text: text);

  Future<void> answer(Person by, CheckAnswer answer) async {
    final check = (await state()).checks.firstWhere((c) => c.isOpen);
    await endpoints.crowd.answer(
      builder,
      by.token,
      checkId: check.id!,
      answer: answer,
    );
  }

  /// Lets the agent take its turn now, without waiting for its alarm.
  Future<void> turn() async {
    await Room.db.updateWhere(
      session,
      columnValues: (t) => [
        t.agentDueAt(RoomActions.now.subtract(const Duration(seconds: 1))),
      ],
      where: (t) => t.id.equals(roomId),
    );
    await AgentRunner.runIfDue(session, roomId);
  }

  Future<RoomState> state() => RoomState.load(session, roomId);

  Future<HelpTask> offerTo(Person p) async => (await state()).tasks.firstWhere(
    (t) => t.participantId == p.id && t.status == TaskStatus.offered,
  );

  Future<RoomView> viewOf(String token) async {
    final me = await Identity.require(session, token);
    return (await state()).viewFor(me.id!, agentName: 'test');
  }
}

class Person {
  Person(this.token, this.id);
  final String token;
  final int id;
}
