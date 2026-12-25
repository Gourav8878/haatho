import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'presence.dart';
import 'room_actions.dart';
import 'room_bus.dart';

/// Ends events and removes old ones, so personal details do not linger.
abstract final class Cleanup {
  static const quietBeforeEnd = Duration(days: 3);
  static const keepPractice = Duration(days: 1);
  static const keepEnded = Duration(days: 30);

  /// Ends an event for everyone. Names, skills and the text of reports are
  /// wiped. Incidents and counts stay for the summary.
  static Future<void> endRoom(Session session, int id) async {
    await session.db.transaction((tx) async {
      await Room.db.updateWhere(
        session,
        columnValues: (t) => [
          t.status(RoomStatus.ended),
          t.endedAt(RoomActions.now),
          t.agentDueAt(null),
        ],
        where: (t) => t.id.equals(id),
        transaction: tx,
      );
      await Report.db.updateWhere(
        session,
        columnValues: (t) => [t.text('')],
        where: (t) => t.roomId.equals(id),
        transaction: tx,
      );
      await Participant.db.updateWhere(
        session,
        columnValues: (t) => [t.nickname('Guest'), t.skills([])],
        where: (t) =>
            t.roomId.equals(id) & t.role.equals(ParticipantRole.guest),
        transaction: tx,
      );
    });
    await RoomBus.changed(session, id);
  }

  /// Runs when the server starts and a few times a day after that. Events that
  /// someone has open are always left alone.
  static Future<void> run(Session session, {DateTime? at}) async {
    final now = at ?? RoomActions.now;
    final open = Presence.activeRooms.toSet();

    final forgotten = await Room.db.find(
      session,
      where: (t) =>
          t.status.notEquals(RoomStatus.ended) &
          t.isPractice.equals(false) &
          (t.createdAt < now.subtract(quietBeforeEnd)),
    );
    for (final room in forgotten) {
      if (open.contains(room.id)) continue;
      final recent = await AgentStep.db.count(
        session,
        where: (t) =>
            t.roomId.equals(room.id!) &
            (t.createdAt > now.subtract(quietBeforeEnd)),
      );
      if (recent == 0) await endRoom(session, room.id!);
    }

    final removable = await Room.db.find(
      session,
      where: (t) =>
          (t.isPractice.equals(true) &
              (t.createdAt < now.subtract(keepPractice))) |
          (t.status.equals(RoomStatus.ended) &
              (t.endedAt < now.subtract(keepEnded))),
    );
    for (final room in removable) {
      if (open.contains(room.id)) continue;
      // Everything that belongs to the event goes with it.
      await Room.db.deleteWhere(session, where: (t) => t.id.equals(room.id!));
      RoomBus.forget(room.id!);
    }
  }
}
