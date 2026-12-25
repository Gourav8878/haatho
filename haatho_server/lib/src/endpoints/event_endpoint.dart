import 'package:serverpod/serverpod.dart';

import '../agent/model_config.dart';
import '../generated/protocol.dart';
import '../room/identity.dart';
import '../room/practice.dart';
import '../room/presence.dart';
import '../room/room_actions.dart';
import '../room/room_bus.dart';

/// Creating, joining, watching and ending an event.
class EventEndpoint extends Endpoint {
  static const _maxZones = 12;
  static const _maxGuests = 500;
  static const _maxNewEventsPerHour = 60;

  /// Starts an event and returns the organiser's session. With [practice], a
  /// simulated crowd is already there.
  Future<JoinResult> create(
    Session session, {
    required String name,
    required List<String> zones,
    required bool practice,
  }) async {
    final cleanName = _clean(name, 60);
    if (cleanName.isEmpty) {
      throw RoomException(message: 'Give the event a name.');
    }
    final seen = <String>{};
    var cleanZones = [
      for (final z in zones.map((z) => _clean(z, 30)))
        if (z.isNotEmpty && seen.add(z.toLowerCase())) z,
    ];
    if (cleanZones.isEmpty && practice) cleanZones = Practice.defaultZones;
    if (cleanZones.isEmpty) {
      throw RoomException(message: 'Add at least one area, such as “Stage”.');
    }
    if (cleanZones.length > _maxZones) {
      throw RoomException(message: 'Use $_maxZones areas or fewer.');
    }
    final hourAgo = RoomActions.now.subtract(const Duration(hours: 1));
    final recent = await Room.db.count(
      session,
      where: (t) => t.createdAt > hourAgo,
    );
    if (recent >= _maxNewEventsPerHour) {
      throw RoomException(
        message: 'Too many new events right now. Try again in a few minutes.',
      );
    }

    var code = Identity.newCode();
    while (await Room.db.count(session, where: (t) => t.code.equals(code)) >
        0) {
      code = Identity.newCode();
    }
    final room = await Room.db.insertRow(
      session,
      Room(
        code: code,
        name: cleanName,
        zones: cleanZones,
        status: RoomStatus.live,
        isPractice: practice,
      ),
    );
    final token = Identity.newToken();
    await Participant.db.insertRow(
      session,
      Participant(
        roomId: room.id!,
        nickname: 'Organiser',
        tokenHash: Identity.hash(token),
        role: ParticipantRole.host,
        zone: cleanZones.first,
        skills: [],
      ),
    );
    if (practice) await Practice.addCrowd(session, room);
    return JoinResult(token: token, code: code, role: ParticipantRole.host);
  }

  /// Looks up an event by its code, so the app can show its name and areas
  /// before someone joins.
  Future<RoomPreview> preview(Session session, String code) async {
    final room = await _findByCode(session, code);
    return RoomPreview(code: room.code, name: room.name, zones: room.zones);
  }

  Future<JoinResult> join(
    Session session, {
    required String code,
    required String nickname,
    required String zone,
  }) async {
    final room = await _findByCode(session, code);
    final cleanName = _clean(nickname, 24);
    if (cleanName.isEmpty) {
      throw RoomException(message: 'Enter a name so helpers can find you.');
    }
    if (!room.zones.contains(zone)) {
      throw RoomException(message: 'Choose where you are.');
    }
    final guests = await Participant.db.count(
      session,
      where: (t) => t.roomId.equals(room.id!) & t.isSimulated.equals(false),
    );
    if (guests >= _maxGuests) {
      throw RoomException(message: 'This event is full.');
    }
    final token = Identity.newToken();
    await Participant.db.insertRow(
      session,
      Participant(
        roomId: room.id!,
        nickname: cleanName,
        tokenHash: Identity.hash(token),
        role: ParticipantRole.guest,
        zone: zone,
        skills: [],
      ),
    );
    await RoomBus.changed(session, room.id!);
    return JoinResult(
      token: token,
      code: room.code,
      role: ParticipantRole.guest,
    );
  }

  /// The live connection. Sends the full current view at once, so late joiners
  /// and reconnecting phones are never behind, then again after every change.
  Stream<RoomView> watch(Session session, String token) async* {
    final me = await Identity.require(session, token);
    final roomId = me.roomId;
    // Subscribe before the first read, so no change can slip in between.
    final changes = session.messages.createStream<RoomChanged>(
      RoomBus.channel(roomId),
    );

    Presence.arrive(roomId, me.id!);
    try {
      await RoomBus.changed(session, roomId);
      var shown = RoomBus.version(roomId);
      final first = await RoomBus.latest(session, roomId);
      yield first.viewFor(me.id!, agentName: ModelConfig.nameFor(session));
      if (first.room.status == RoomStatus.ended) return;

      await for (final change in changes) {
        // Bursts collapse into one update.
        if (change.version <= shown) continue;
        await Future<void>.delayed(const Duration(milliseconds: 60));
        shown = RoomBus.version(roomId);
        final state = await RoomBus.latest(session, roomId);
        yield state.viewFor(me.id!, agentName: ModelConfig.nameFor(session));
        if (state.room.status == RoomStatus.ended) return;
      }
    } finally {
      Presence.depart(roomId, me.id!);
      await RoomBus.changed(session, roomId);
      if (!Presence.activeRooms.contains(roomId)) RoomBus.forget(roomId);
    }
  }

  Future<void> moveTo(Session session, String token, String zone) async {
    final (me, room) = await Identity.requireActive(session, token);
    if (!room.zones.contains(zone)) {
      throw RoomException(message: 'That area is not part of this event.');
    }
    await Participant.db.updateRow(session, me..zone = zone);
    await RoomBus.changed(session, room.id!);
  }

  Future<void> setHelper(
    Session session,
    String token, {
    required bool isHelper,
    required List<String> skills,
  }) async {
    final (me, room) = await Identity.requireActive(session, token);
    final wasHelper = me.isHelper;
    me
      ..isHelper = isHelper
      ..skills = isHelper
          ? [for (final s in skills.take(5)) _clean(s, 30)]
          : [];
    await Participant.db.updateRow(session, me);
    final actions = RoomActions(session, room.id!);
    if (isHelper && !wasHelper) {
      await actions.log(
        StepKind.event,
        '{p:${me.id}|is|are} ready to help at ${me.zone}',
      );
      // A new helper may be the one an open incident was waiting for.
      await actions.wake();
    }
    await RoomBus.changed(session, room.id!);
  }

  /// Leaves for good and deletes this person's data.
  Future<void> leave(Session session, String token) async {
    final me = await Identity.require(session, token);
    if (me.role == ParticipantRole.host) {
      throw RoomException(message: 'End the event instead of leaving it.');
    }
    await Participant.db.deleteRow(session, me);
    await RoomActions(session, me.roomId).wake();
    await RoomBus.changed(session, me.roomId);
  }

  static Future<Room> _findByCode(Session session, String code) async {
    final room = await Room.db.findFirstRow(
      session,
      where: (t) => t.code.equals(code.trim().toUpperCase()),
    );
    if (room == null) {
      throw RoomException(
        message: 'No event with that code. Check it with the organiser.',
      );
    }
    if (room.status == RoomStatus.ended) {
      throw RoomException(message: 'That event has ended.');
    }
    return room;
  }

  static String _clean(String text, int max) {
    final t = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    return t.length <= max ? t : t.substring(0, max).trim();
  }
}
