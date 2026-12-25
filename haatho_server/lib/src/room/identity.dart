import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Joining needs only a nickname. The phone then holds a random secret, and
/// every call has to present it.
class Identity {
  static final _random = Random.secure();

  // No letters or digits that are easy to mix up when read aloud.
  static const _codeAlphabet = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';

  static String newCode() => String.fromCharCodes([
    for (var i = 0; i < 5; i++)
      _codeAlphabet.codeUnitAt(_random.nextInt(_codeAlphabet.length)),
  ]);

  static String newToken() => base64UrlEncode([
    for (var i = 0; i < 24; i++) _random.nextInt(256),
  ]);

  static String hash(String token) =>
      sha256.convert(utf8.encode(token)).toString();

  static Future<Participant> require(Session session, String token) async {
    final person = await Participant.db.findFirstRow(
      session,
      where: (t) => t.tokenHash.equals(hash(token)),
    );
    if (person == null) {
      throw RoomException(
        message: 'You are no longer part of this event. Join again.',
        signedOut: true,
      );
    }
    return person;
  }

  static Future<Participant> requireHost(Session session, String token) async {
    final person = await require(session, token);
    if (person.role != ParticipantRole.host) {
      throw RoomException(message: 'Only the organiser can do that.');
    }
    return person;
  }

  /// Also checks that the event is still running.
  static Future<(Participant, Room)> requireActive(
    Session session,
    String token,
  ) async {
    final person = await require(session, token);
    final room = await Room.db.findById(session, person.roomId);
    if (room == null || room.status == RoomStatus.ended) {
      throw RoomException(message: 'This event has ended.');
    }
    return (person, room);
  }
}
