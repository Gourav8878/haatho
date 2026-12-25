import 'package:haatho_server/src/generated/protocol.dart';
import 'package:haatho_server/src/room/identity.dart';
import 'package:test/test.dart';

import 'helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

Matcher failsWith(String text) => throwsA(
  isA<RoomException>().having((e) => e.message, 'message', contains(text)),
);

void main() {
  withServerpod('Given an event with several guests', (builder, endpoints) {
    test('guests never receive names or other people’s reports', () async {
      final s = await Stage.open(builder, endpoints);
      final reporter = await s.guest('Asha Rani');
      final other = await s.guest('Bala Singh');
      final helper = await s.guest('Charu Devi', skills: []);
      await s.report(reporter, 'Mic is not working, call me on 98765');
      await s.turn();
      await s.answer(other, CheckAnswer.yes);
      await s.answer(helper, CheckAnswer.yes);
      await s.turn();

      final seenByOther = (await s.viewOf(other.token)).toString();
      expect(seenByOther, isNot(contains('Asha')));
      expect(seenByOther, isNot(contains('Charu')));
      expect(seenByOther, isNot(contains('98765')));
      expect(seenByOther, isNot(contains('{p:')));

      final seenByHost = await s.viewOf(s.host.token);
      expect(seenByHost.reports.single.text, contains('98765'));
      expect(
        seenByHost.steps.map((e) => e.text),
        contains('Asked Charu Devi to go to Stage'),
      );
      final seenByHelper = await s.viewOf(helper.token);
      expect(
        seenByHelper.steps.map((e) => e.text),
        contains('Asked you to go to Stage'),
      );
    });

    test('tokens are never stored or sent back', () async {
      final s = await Stage.open(builder, endpoints);
      final row = await Identity.require(s.session, s.host.token);
      expect(row.tokenHash, isNot(s.host.token));
      final json = (await s.viewOf(s.host.token)).toJsonForProtocol();
      expect(json.toString(), isNot(contains(row.tokenHash!)));
    });

    test('guests cannot use organiser actions', () async {
      final s = await Stage.open(builder, endpoints);
      final guest = await s.guest('Asha');
      await expectLater(
        endpoints.organiser.end(builder, guest.token),
        failsWith('Only the organiser'),
      );
      await expectLater(
        endpoints.organiser.setPaused(builder, guest.token, paused: true),
        failsWith('Only the organiser'),
      );
    });

    test('nobody can answer for someone else', () async {
      final s = await Stage.open(builder, endpoints);
      final a = await s.guest('Asha');
      final h = await s.guest('Bala', skills: []);
      await s.report(a, 'Mic is not working');
      await s.turn();
      final offer = await s.offerTo(h);
      await expectLater(
        endpoints.crowd.respondToTask(
          builder,
          a.token,
          taskId: offer.id!,
          accept: true,
        ),
        failsWith('moved on'),
      );
    });

    test('a made-up token is rejected', () async {
      await Stage.open(builder, endpoints);
      await expectLater(
        endpoints.crowd.report(builder, 'nope', zone: 'Stage', text: 'hello'),
        failsWith('no longer part'),
      );
    });

    test('reports are rate limited', () async {
      final s = await Stage.open(builder, endpoints);
      final a = await s.guest('Asha');
      await s.report(a, 'Mic is not working');
      await expectLater(s.report(a, 'again'), failsWith('Wait a few seconds'));
    });

    test('ending the event deletes names and report text', () async {
      final s = await Stage.open(builder, endpoints);
      final a = await s.guest('Asha');
      await s.report(a, 'Mic is not working');
      await s.turn();
      await endpoints.organiser.end(builder, s.host.token);
      final state = await s.state();
      expect(state.reports.single.text, isEmpty);
      expect(state.people.map((p) => p.nickname), isNot(contains('Asha')));
      expect(state.summary().incidents, 1);
      await expectLater(
        endpoints.event.preview(builder, s.host.code),
        failsWith('ended'),
      );
    });

    test(
      'one phone’s action reaches another through the live stream',
      () async {
        final s = await Stage.open(builder, endpoints);
        final a = await s.guest('Asha');
        final views = <RoomView>[];
        final sub = endpoints.event
            .watch(builder, s.host.token)
            .listen(views.add);
        await Future<void>.delayed(const Duration(milliseconds: 400));
        expect(views, isNotEmpty);
        await s.report(a, 'Mic is not working');
        await Future<void>.delayed(const Duration(milliseconds: 600));
        expect(views.last.reports.single.text, 'Mic is not working');
        await sub.cancel();
      },
    );
  });
}
