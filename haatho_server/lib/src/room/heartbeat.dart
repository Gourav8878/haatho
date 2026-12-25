import 'dart:async';

import 'package:serverpod/serverpod.dart';

import '../agent/agent_runner.dart';
import '../generated/protocol.dart';
import 'cleanup.dart';
import 'practice.dart';
import 'presence.dart';
import 'room_actions.dart';
import 'room_bus.dart';

/// Once a second, for rooms that someone has open: expire offers nobody
/// answered, close crowd questions, move the practice crowd, and wake the agent.
///
/// This replaces scheduled future calls, which the Serverpod Cloud Starter plan
/// does not include. It works because all timing is stored in the database and
/// an open phone keeps the server awake. If the server does stop, nothing is
/// lost: overdue work is picked up as soon as someone opens the app again.
class Heartbeat {
  Heartbeat(this.pod);

  final Serverpod pod;
  Timer? _timer;
  Timer? _cleanup;
  bool _checking = false;
  final _running = <int>{};

  void start() {
    _timer ??= Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    _cleanup ??= Timer.periodic(
      const Duration(hours: 6),
      (_) => _inSession(Cleanup.run),
    );
    unawaited(_inSession(Cleanup.run));
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
    _cleanup?.cancel();
    _cleanup = null;
  }

  Future<void> _tick() async {
    if (_checking || Presence.activeRooms.isEmpty) return;
    _checking = true;
    try {
      for (final roomId in Presence.activeRooms) {
        await _inSession((session) => maintain(session, roomId));
        // Turns can take several seconds with a model, so they run on their
        // own and never hold up other rooms.
        if (_running.add(roomId)) {
          unawaited(
            _inSession(
              (session) => AgentRunner.runIfDue(session, roomId),
            ).whenComplete(() => _running.remove(roomId)),
          );
        }
      }
    } finally {
      _checking = false;
    }
  }

  Future<void> _inSession(Future<Object?> Function(Session) work) async {
    final session = await pod.createSession(enableLogging: false);
    try {
      await work(session);
    } catch (e, stackTrace) {
      await session.close(error: e, stackTrace: stackTrace);
      return;
    }
    await session.close();
  }

  /// One round of upkeep. Separate from the timer so tests can call it with any
  /// clock.
  static Future<void> maintain(
    Session session,
    int roomId, {
    DateTime? at,
  }) async {
    final now = at ?? RoomActions.now;
    final state = await RoomBus.latest(session, roomId);
    if (state.room.status != RoomStatus.live) return;
    final actions = RoomActions(session, roomId);
    for (final task in state.tasks) {
      if (task.status == TaskStatus.offered && task.respondBy.isBefore(now)) {
        await actions.expireOffer(task);
      }
    }
    for (final check in state.checks) {
      if (check.isOpen && check.closesAt.isBefore(now)) {
        await actions.closeCheck(check.id!);
      }
    }
    // Read again: offers and questions may just have closed above.
    await Practice.tick(
      session,
      await RoomBus.latest(session, roomId),
      at: at,
    );
  }
}
