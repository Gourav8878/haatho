import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'room_bus.dart';
import 'triage.dart';

/// Things people do. Shared by the endpoints and the simulated practice crowd,
/// so both go through the same rules.
class RoomActions {
  RoomActions(this.session, this.roomId);

  final Session session;
  final int roomId;

  static DateTime get now => DateTime.now().toUtc();

  Future<void> log(
    StepKind kind,
    String text, {
    int? incidentId,
    String? tool,
    String? why,
  }) async {
    await AgentStep.db.insertRow(
      session,
      AgentStep(
        roomId: roomId,
        incidentId: incidentId,
        kind: kind,
        tool: tool,
        text: text,
        why: why,
      ),
    );
  }

  /// Makes sure the agent runs no later than [after] from now. An earlier alarm
  /// that is already set wins.
  Future<void> wake({Duration after = Duration.zero}) async {
    final at = now.add(after);
    await Room.db.updateWhere(
      session,
      columnValues: (t) => [t.agentDueAt(at)],
      where: (t) =>
          t.id.equals(roomId) &
          (t.agentDueAt.equals(null) | (t.agentDueAt > at)),
    );
  }

  Future<ReportReceipt> report({
    required Participant by,
    required String zone,
    required String text,
    bool isFalseAlarm = false,
  }) async {
    final row = await Report.db.insertRow(
      session,
      Report(
        roomId: roomId,
        participantId: by.id!,
        zone: zone,
        text: text,
        isFalseAlarm: isFalseAlarm,
      ),
    );
    await log(StepKind.event, 'New report from $zone{r:${row.id}}');
    // A short pause lets several people reporting the same thing land in one
    // agent turn.
    await wake(after: const Duration(milliseconds: 600));
    await RoomBus.changed(session, roomId);
    return ReportReceipt(looksUrgent: Triage.looksUrgent(text));
  }

  Future<void> respondToTask({
    required Participant by,
    required int taskId,
    required bool accept,
  }) async {
    // Conditional update: if the offer expired a moment ago, nothing changes.
    final updated = await HelpTask.db.updateWhere(
      session,
      columnValues: (t) => [
        t.status(accept ? TaskStatus.accepted : TaskStatus.declined),
        t.updatedAt(now),
      ],
      where: (t) =>
          t.id.equals(taskId) &
          t.participantId.equals(by.id!) &
          t.status.equals(TaskStatus.offered),
    );
    if (updated.isEmpty) {
      throw RoomException(
        message: 'That request has already moved on to someone else.',
      );
    }
    final task = updated.first;
    if (accept) {
      await Incident.db.updateWhere(
        session,
        columnValues: (t) => [t.firstAcceptedAt(now)],
        where: (t) =>
            t.id.equals(task.incidentId) & t.firstAcceptedAt.equals(null),
      );
    }
    await log(
      StepKind.event,
      accept ? '{p:${by.id}|is|are} on the way' : '{p:${by.id}} can’t make it',
      incidentId: task.incidentId,
    );
    await wake();
    await RoomBus.changed(session, roomId);
  }

  Future<void> finishTask({
    required Participant by,
    required int taskId,
    required bool needsBackup,
  }) async {
    final updated = await HelpTask.db.updateWhere(
      session,
      columnValues: (t) => needsBackup
          ? [t.needsBackup(true), t.updatedAt(now)]
          : [t.status(TaskStatus.done), t.updatedAt(now)],
      where: (t) =>
          t.id.equals(taskId) &
          t.participantId.equals(by.id!) &
          t.status.equals(TaskStatus.accepted),
    );
    if (updated.isEmpty) {
      throw RoomException(message: 'That job is already closed.');
    }
    await log(
      StepKind.event,
      needsBackup
          ? '{p:${by.id}|is there and needs|are there and need} more help'
          : '{p:${by.id}|says|say} it’s sorted',
      incidentId: updated.first.incidentId,
    );
    await wake();
    await RoomBus.changed(session, roomId);
  }

  Future<void> answer({
    required Participant by,
    required int checkId,
    required CheckAnswer answer,
  }) async {
    final check = await CrowdCheck.db.findById(session, checkId);
    if (check == null || check.roomId != roomId) {
      throw RoomException(message: 'That question is no longer open.');
    }
    if (!check.isOpen || !check.askedIds.contains(by.id)) return;
    final already = await CrowdAnswer.db.count(
      session,
      where: (t) => t.checkId.equals(checkId) & t.participantId.equals(by.id!),
    );
    if (already > 0) return;
    await CrowdAnswer.db.insertRow(
      session,
      CrowdAnswer(checkId: checkId, participantId: by.id!, answer: answer),
    );
    final total = await CrowdAnswer.db.count(
      session,
      where: (t) => t.checkId.equals(checkId),
    );
    if (total >= check.askedIds.length) {
      await closeCheck(checkId);
    } else {
      await RoomBus.changed(session, roomId);
    }
  }

  /// Ends a crowd question, stores the final count and wakes the agent.
  Future<void> closeCheck(int checkId) async {
    final closed = await CrowdCheck.db.updateWhere(
      session,
      columnValues: (t) => [t.isOpen(false), t.closesAt(now)],
      where: (t) => t.id.equals(checkId) & t.isOpen.equals(true),
    );
    if (closed.isEmpty) return;
    final answers = await CrowdAnswer.db.find(
      session,
      where: (t) => t.checkId.equals(checkId),
    );
    int count(CheckAnswer a) => answers.where((x) => x.answer == a).length;
    final check = closed.first
      ..yes = count(CheckAnswer.yes)
      ..no = count(CheckAnswer.no)
      ..unsure = count(CheckAnswer.unsure);
    await CrowdCheck.db.updateRow(session, check);
    await log(
      StepKind.event,
      answers.isEmpty
          ? 'Nobody answered in time'
          : 'Answers in: ${check.yes} yes, ${check.no} no, '
                '${check.unsure} can’t tell',
      incidentId: check.incidentId,
    );
    await wake();
    await RoomBus.changed(session, roomId);
  }

  Future<void> expireOffer(HelpTask task) async {
    final expired = await HelpTask.db.updateWhere(
      session,
      columnValues: (t) => [
        t.status(TaskStatus.expired),
        t.updatedAt(now),
      ],
      where: (t) => t.id.equals(task.id) & t.status.equals(TaskStatus.offered),
    );
    if (expired.isEmpty) return;
    await log(
      StepKind.event,
      'No answer from {p:${task.participantId}}',
      incidentId: task.incidentId,
    );
    await wake();
    await RoomBus.changed(session, roomId);
  }

  /// Closes an incident and releases everyone still attached to it.
  Future<void> closeIncident(int incidentId, {required String note}) async {
    await Incident.db.updateWhere(
      session,
      columnValues: (t) => [
        t.status(IncidentStatus.resolved),
        t.note(note),
        t.resolvedAt(now),
      ],
      where: (t) => t.id.equals(incidentId) & t.roomId.equals(roomId),
    );
    await HelpTask.db.updateWhere(
      session,
      columnValues: (t) => [
        t.status(TaskStatus.cancelled),
        t.updatedAt(now),
      ],
      where: (t) =>
          t.incidentId.equals(incidentId) &
          t.status.inSet({TaskStatus.offered, TaskStatus.accepted}),
    );
    await CrowdCheck.db.updateWhere(
      session,
      columnValues: (t) => [t.isOpen(false), t.closesAt(now)],
      where: (t) => t.incidentId.equals(incidentId) & t.isOpen.equals(true),
    );
    await Approval.db.updateWhere(
      session,
      columnValues: (t) => [
        t.status(ApprovalStatus.cancelled),
        t.decidedAt(now),
      ],
      where: (t) =>
          t.incidentId.equals(incidentId) &
          t.status.equals(ApprovalStatus.pending),
    );
  }
}
