import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../room/cleanup.dart';
import '../room/identity.dart';
import '../room/practice.dart';
import '../room/room_actions.dart';
import '../room/room_bus.dart';
import '../room/room_state.dart';

/// What only the organiser can do.
class OrganiserEndpoint extends Endpoint {
  Future<void> decide(
    Session session,
    String token, {
    required int approvalId,
    required bool approve,
  }) async {
    final host = await Identity.requireHost(session, token);
    final decided = await Approval.db.updateWhere(
      session,
      columnValues: (t) => [
        t.status(approve ? ApprovalStatus.approved : ApprovalStatus.declined),
        t.decidedAt(RoomActions.now),
      ],
      where: (t) =>
          t.id.equals(approvalId) &
          t.roomId.equals(host.roomId) &
          t.status.equals(ApprovalStatus.pending),
    );
    if (decided.isEmpty) return;
    final approval = decided.first;
    if (approve &&
        approval.kind == ApprovalKind.announceAll &&
        approval.message != null) {
      await Announcement.db.insertRow(
        session,
        Announcement(roomId: host.roomId, text: approval.message!),
      );
    }
    final actions = RoomActions(session, host.roomId);
    await actions.log(
      StepKind.event,
      switch ((approval.kind, approve)) {
        (ApprovalKind.emergency, true) =>
          'The organiser is calling emergency services',
        (ApprovalKind.emergency, false) =>
          'The organiser decided not to call emergency services',
        (ApprovalKind.announceAll, true) =>
          'The organiser sent this to everyone: “${approval.message}”',
        (ApprovalKind.announceAll, false) =>
          'The organiser stopped the announcement',
        (ApprovalKind.decision, true) =>
          'The organiser said yes: “${approval.title}”',
        (ApprovalKind.decision, false) =>
          'The organiser said no: “${approval.title}”',
      },
      incidentId: approval.incidentId,
    );
    await actions.wake();
    await RoomBus.changed(session, host.roomId);
  }

  Future<void> closeIncident(
    Session session,
    String token, {
    required int incidentId,
  }) async {
    final host = await Identity.requireHost(session, token);
    final incident = await Incident.db.findById(session, incidentId);
    if (incident == null || incident.roomId != host.roomId) return;
    if (incident.status == IncidentStatus.resolved) return;
    final actions = RoomActions(session, host.roomId);
    await actions.closeIncident(
      incidentId,
      note: 'Closed by the organiser.',
    );
    await actions.log(
      StepKind.event,
      'The organiser closed “${incident.title}”',
      incidentId: incidentId,
    );
    await RoomBus.changed(session, host.roomId);
  }

  /// Holds the agent without stopping reports, or lets it carry on.
  Future<void> setPaused(
    Session session,
    String token, {
    required bool paused,
  }) async {
    final host = await Identity.requireHost(session, token);
    final changed = await Room.db.updateWhere(
      session,
      columnValues: (t) => [
        t.status(paused ? RoomStatus.paused : RoomStatus.live),
      ],
      where: (t) =>
          t.id.equals(host.roomId) &
          t.status.equals(paused ? RoomStatus.live : RoomStatus.paused),
    );
    if (changed.isEmpty) return;
    final actions = RoomActions(session, host.roomId);
    await actions.log(
      StepKind.event,
      paused
          ? 'The organiser paused the agent'
          : 'The organiser started the agent again',
    );
    if (!paused) await actions.wake();
    await RoomBus.changed(session, host.roomId);
  }

  /// Ends the event for everyone. Names, skills and the words people wrote are
  /// deleted; only the incidents and counts stay for the summary.
  Future<void> end(Session session, String token) async {
    final host = await Identity.requireHost(session, token);
    await Cleanup.endRoom(session, host.roomId);
  }

  /// Practice events only: makes the simulated crowd report something.
  Future<void> practise(Session session, String token, String scenario) async {
    final host = await Identity.requireHost(session, token);
    final state = await RoomState.load(session, host.roomId);
    if (!state.room.isPractice || state.room.status == RoomStatus.ended) {
      throw RoomException(message: 'This only works in a practice event.');
    }
    await Practice.runScenario(session, state, scenario);
  }
}
