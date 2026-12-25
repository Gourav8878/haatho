import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../room/room_actions.dart';
import '../room/room_bus.dart';
import '../room/room_state.dart';
import 'model_brain.dart';
import 'model_config.dart';
import 'rules_brain.dart';
import 'toolbox.dart';

/// Runs agent turns, one at a time per room.
class AgentRunner {
  static const _lease = Duration(seconds: 60);

  /// Runs a turn if one is due. Returns whether it did.
  static Future<bool> runIfDue(Session session, int roomId) async {
    final now = RoomActions.now;
    // Taking the lease and clearing the alarm is one atomic update, so two
    // callers can never both run. Anything that happens during the turn sets a
    // new alarm and gets its own turn afterwards.
    final claimed = await Room.db.updateWhere(
      session,
      columnValues: (t) => [
        t.agentLeaseUntil(now.add(_lease)),
        t.agentDueAt(null),
      ],
      where: (t) =>
          t.id.equals(roomId) &
          t.status.equals(RoomStatus.live) &
          (t.agentDueAt <= now) &
          (t.agentLeaseUntil.equals(null) | (t.agentLeaseUntil < now)),
    );
    if (claimed.isEmpty) return false;
    await RoomBus.changed(session, roomId);

    final actions = RoomActions(session, roomId);
    var seen = claimed.first.agentSeenStepId;
    try {
      final state = await RoomState.load(session, roomId);
      seen = state.steps.lastOrNull?.id ?? seen;
      if (state.unfiled.isNotEmpty || state.openIncidents.isNotEmpty) {
        await _turn(session, state, actions);
        await _safetyNet(session, roomId, actions);
      }
    } catch (e, stackTrace) {
      session.log(
        'Agent turn failed',
        level: LogLevel.error,
        exception: e,
        stackTrace: stackTrace,
      );
      await actions.log(
        StepKind.fault,
        'Something went wrong. Trying again shortly.',
      );
      await actions.wake(after: const Duration(seconds: 10));
    } finally {
      await Room.db.updateWhere(
        session,
        columnValues: (t) => [
          t.agentLeaseUntil(null),
          t.agentSeenStepId(seen),
        ],
        where: (t) => t.id.equals(roomId),
      );
      await RoomBus.changed(session, roomId);
    }
    return true;
  }

  static Future<void> _turn(
    Session session,
    RoomState state,
    RoomActions actions,
  ) async {
    final tools = ToolBox(session, state.room.id!);
    final config = ModelConfig.read(session);
    if (config == null) return RulesBrain().act(state, tools);

    String problem;
    if (await _callsToday(session) >= config.dailyCallLimit) {
      problem = 'today’s limit was reached';
    } else {
      try {
        await ModelBrain(
          config,
          onCall: () => _renew(session, state.room.id!),
        ).act(state, tools);
        return;
      } on ModelUnavailable catch (e) {
        problem = e.reason;
      }
    }
    ModelConfig.rest(const Duration(minutes: 2));
    await actions.log(
      StepKind.fault,
      'The model is not available ($problem). Using built-in rules for now.',
    );
    await RulesBrain().act(
      await RoomState.load(session, state.room.id!),
      tools,
    );
  }

  /// What must be true after every turn, whichever brain ran it.
  static Future<void> _safetyNet(
    Session session,
    int roomId,
    RoomActions actions,
  ) async {
    var state = await RoomState.load(session, roomId);
    final tools = ToolBox(session, roomId);

    // No report is ever left lying around.
    if (state.unfiled.isNotEmpty) {
      await RulesBrain().fileReports(state, tools);
      state = await RoomState.load(session, roomId);
    }

    // A person always gets to decide about emergency services.
    for (final i in state.openIncidents) {
      if (i.severity != Severity.critical) continue;
      if (state
          .approvalsFor(i.id!)
          .any((a) => a.kind == ApprovalKind.emergency)) {
        continue;
      }
      await tools.run('ask_organiser', {
        'incident_id': i.id,
        'kind': 'emergency',
        'title': 'Call emergency services for ${i.zone}?',
        'detail': i.title,
        'why': 'Every critical incident goes to the organiser.',
      });
    }

    // An open incident always has a next check.
    if (state.openIncidents.isNotEmpty) {
      await actions.wake(after: const Duration(seconds: 90));
    }
  }

  static Future<void> _renew(Session session, int roomId) async {
    final room = await Room.db.findById(session, roomId);
    if (room == null) return;
    await Room.db.updateWhere(
      session,
      columnValues: (t) => [
        t.agentLeaseUntil(RoomActions.now.add(_lease)),
        t.modelCalls(room.modelCalls + 1),
      ],
      where: (t) => t.id.equals(roomId),
    );
  }

  static Future<int> _callsToday(Session session) async {
    final since = RoomActions.now.subtract(const Duration(hours: 24));
    final rooms = await Room.db.find(
      session,
      where: (t) => (t.createdAt > since) & (t.modelCalls > 0),
    );
    return rooms.fold<int>(0, (sum, r) => sum + r.modelCalls);
  }
}
