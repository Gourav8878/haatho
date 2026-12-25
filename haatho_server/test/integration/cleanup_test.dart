import 'package:haatho_server/src/generated/protocol.dart';
import 'package:haatho_server/src/room/cleanup.dart';
import 'package:haatho_server/src/room/presence.dart';
import 'package:haatho_server/src/room/room_actions.dart';
import 'package:test/test.dart';

import 'helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given old events', (builder, endpoints) {
    DateTime inDays(int days) => RoomActions.now.add(Duration(days: days));

    Future<Room?> roomOf(Stage s) => Room.db.findById(s.session, s.roomId);

    test('a quiet event is ended and its personal details wiped', () async {
      final s = await Stage.open(builder, endpoints);
      final a = await s.guest('Asha');
      await s.report(a, 'Water on the floor');
      Presence.clear();

      await Cleanup.run(s.session, at: inDays(1));
      expect((await roomOf(s))!.status, RoomStatus.live);

      await Cleanup.run(s.session, at: inDays(4));
      expect((await roomOf(s))!.status, RoomStatus.ended);
      final report = await Report.db.findFirstRow(s.session);
      expect(report!.text, isEmpty);
      final guest = await Participant.db.findById(s.session, a.id);
      expect(guest!.nickname, 'Guest');
    });

    test('an ended event is removed with everything in it', () async {
      final s = await Stage.open(builder, endpoints);
      await s.report(await s.guest('Asha'), 'Water on the floor');
      await endpoints.organiser.end(builder, s.host.token);
      Presence.clear();

      await Cleanup.run(s.session, at: inDays(31));
      expect(await roomOf(s), isNull);
      expect(await Report.db.count(s.session), 0);
      expect(await Participant.db.count(s.session), 0);
    });

    test(
      'practice events go after a day, unless someone has one open',
      () async {
        final s = await Stage.open(builder, endpoints, practice: true);
        Presence.arrive(s.roomId, 1);
        await Cleanup.run(s.session, at: inDays(2));
        expect(await roomOf(s), isNotNull);

        Presence.clear();
        await Cleanup.run(s.session, at: inDays(2));
        expect(await roomOf(s), isNull);
      },
    );
  });
}
