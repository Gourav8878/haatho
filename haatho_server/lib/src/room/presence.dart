/// Tracks who has the app open right now, by counting open `watch` streams.
///
/// This lives in memory on purpose: the Serverpod Cloud Starter plan runs a
/// single server, and an open stream is exactly what "present" means here. When
/// the server restarts, phones reconnect and presence rebuilds itself.
class Presence {
  static final _open = <int, Map<int, int>>{};

  static void arrive(int roomId, int participantId) {
    final room = _open.putIfAbsent(roomId, () => {});
    room[participantId] = (room[participantId] ?? 0) + 1;
  }

  static void depart(int roomId, int participantId) {
    final room = _open[roomId];
    if (room == null) return;
    final left = (room[participantId] ?? 1) - 1;
    if (left <= 0) {
      room.remove(participantId);
    } else {
      room[participantId] = left;
    }
    if (room.isEmpty) _open.remove(roomId);
  }

  static bool isHere(int roomId, int participantId) =>
      _open[roomId]?.containsKey(participantId) ?? false;

  /// Rooms with at least one open phone. Only these need background work.
  static List<int> get activeRooms => _open.keys.toList();

  /// For tests.
  static void clear() => _open.clear();
}
