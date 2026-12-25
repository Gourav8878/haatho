import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../room/identity.dart';
import '../room/room_actions.dart';

/// What guests do from their phones.
class CrowdEndpoint extends Endpoint {
  static const _secondsBetweenReports = 8;

  Future<ReportReceipt> report(
    Session session,
    String token, {
    required String zone,
    required String text,
  }) async {
    final (me, room) = await Identity.requireActive(session, token);
    if (!room.zones.contains(zone)) {
      throw RoomException(message: 'Choose where the problem is.');
    }
    final clean = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (clean.length < 3) {
      throw RoomException(message: 'Say what is wrong in a few words.');
    }
    final last = await Report.db.findFirstRow(
      session,
      where: (t) => t.participantId.equals(me.id!),
      orderBy: (t) => t.id.desc(),
    );
    if (last != null &&
        RoomActions.now.difference(last.createdAt).inSeconds <
            _secondsBetweenReports) {
      throw RoomException(
        message: 'Your last report just went through. Wait a few seconds.',
      );
    }
    return RoomActions(session, room.id!).report(
      by: me,
      zone: zone,
      text: clean.length <= 300 ? clean : clean.substring(0, 300),
    );
  }

  Future<void> answer(
    Session session,
    String token, {
    required int checkId,
    required CheckAnswer answer,
  }) async {
    final (me, room) = await Identity.requireActive(session, token);
    await RoomActions(
      session,
      room.id!,
    ).answer(by: me, checkId: checkId, answer: answer);
  }

  Future<void> respondToTask(
    Session session,
    String token, {
    required int taskId,
    required bool accept,
  }) async {
    final (me, room) = await Identity.requireActive(session, token);
    await RoomActions(
      session,
      room.id!,
    ).respondToTask(by: me, taskId: taskId, accept: accept);
  }

  /// The helper is done, or is there and needs more hands.
  Future<void> finishTask(
    Session session,
    String token, {
    required int taskId,
    required bool needsBackup,
  }) async {
    final (me, room) = await Identity.requireActive(session, token);
    await RoomActions(
      session,
      room.id!,
    ).finishTask(by: me, taskId: taskId, needsBackup: needsBackup);
  }
}
