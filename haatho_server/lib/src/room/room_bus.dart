import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'room_state.dart';

/// Tells every open phone that a room changed, and makes sure the new state is
/// read from the database once per change instead of once per phone.
class RoomBus {
  static final _versions = <int, int>{};
  static final _cache = <int, ({int version, Future<RoomState> state})>{};

  static String channel(int roomId) => 'room_$roomId';

  static int version(int roomId) => _versions[roomId] ?? 0;

  /// Call after the change is saved.
  static Future<void> changed(Session session, int roomId) async {
    final next = version(roomId) + 1;
    _versions[roomId] = next;
    await session.messages.postMessage(
      channel(roomId),
      RoomChanged(version: next),
      scope: MessageScope.local,
    );
  }

  static Future<RoomState> latest(Session session, int roomId) async {
    final wanted = version(roomId);
    final cached = _cache[roomId];
    if (cached != null && cached.version == wanted) {
      try {
        return await cached.state;
      } catch (_) {
        // The read belonged to a phone that disconnected halfway. Do our own.
        return RoomState.load(session, roomId);
      }
    }
    final state = RoomState.load(session, roomId);
    _cache[roomId] = (version: wanted, state: state);
    try {
      return await state;
    } catch (_) {
      if (identical(_cache[roomId]?.state, state)) _cache.remove(roomId);
      rethrow;
    }
  }

  /// Presence is not stored in the database, so it needs no fresh read, but the
  /// cached state must not outlive the room.
  static void forget(int roomId) => _cache.remove(roomId);
}
