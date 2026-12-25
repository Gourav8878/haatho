import 'package:haatho_server/src/generated/protocol.dart';
import 'package:haatho_server/src/room/heartbeat.dart';
import 'package:haatho_server/src/room/room_actions.dart';
import 'package:test/test.dart';

import 'helpers.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given a running event on built-in rules', (
    builder,
    endpoints,
  ) {
    test('one report is checked with the crowd, then a helper is sent, and a '
        'refusal makes the agent pick someone else', () async {
      final s = await Stage.open(builder, endpoints);
      final reporter = await s.guest('Asha');
      final witness1 = await s.guest('Bala');
      final near = await s.guest('Charu', skills: []);
      final far = await s.guest('Deep', zone: 'Food', skills: []);

      await s.report(reporter, 'Water all over the floor');
      await s.turn();
      var state = await s.state();
      expect(state.openIncidents.single.severity, Severity.medium);
      expect(state.tasks, isEmpty, reason: 'nobody is sent before checking');
      final check = state.checks.single;
      expect(check.askedIds, unorderedEquals([witness1.id, near.id]));

      await s.answer(witness1, CheckAnswer.yes);
      await s.answer(near, CheckAnswer.yes);
      expect((await s.state()).checks.single.isOpen, isFalse);

      await s.turn();
      final first = await s.offerTo(near);
      await endpoints.crowd.respondToTask(
        builder,
        near.token,
        taskId: first.id!,
        accept: false,
      );

      await s.turn();
      final second = await s.offerTo(far);
      await endpoints.crowd.respondToTask(
        builder,
        far.token,
        taskId: second.id!,
        accept: true,
      );
      await s.turn();
      expect((await s.state()).openIncidents, hasLength(1));

      await endpoints.crowd.finishTask(
        builder,
        far.token,
        taskId: second.id!,
        needsBackup: false,
      );
      await s.turn();
      state = await s.state();
      expect(state.openIncidents, isEmpty);
      expect(state.summary().resolved, 1);
    });

    test('a false alarm is closed without sending anyone', () async {
      final s = await Stage.open(builder, endpoints);
      final reporter = await s.guest('Asha');
      final a = await s.guest('Bala');
      final b = await s.guest('Charu', skills: []);
      await s.report(reporter, 'Huge crowd, nobody can move');
      await s.turn();
      await s.answer(a, CheckAnswer.no);
      await s.answer(b, CheckAnswer.no);
      await s.turn();
      final state = await s.state();
      expect(state.openIncidents, isEmpty);
      expect(state.tasks, isEmpty);
    });

    test('danger to life skips the crowd check, sends two helpers and asks the '
        'organiser at once', () async {
      final s = await Stage.open(builder, endpoints);
      final reporter = await s.guest('Asha');
      await s.guest('Bala');
      final medic = await s.guest('Charu', zone: 'Food', skills: ['First aid']);
      await s.guest('Deep', skills: []);
      await s.guest('Esha', skills: []);

      final receipt = await endpoints.crowd.report(
        builder,
        reporter.token,
        zone: 'Stage',
        text: 'Someone is unconscious',
      );
      expect(receipt.looksUrgent, isTrue);

      await s.turn();
      final state = await s.state();
      expect(state.checks, isEmpty);
      expect(state.tasks, hasLength(2));
      expect(state.tasks.map((t) => t.participantId), contains(medic.id));
      expect(state.approvals.single.kind, ApprovalKind.emergency);
      expect(state.approvals.single.status, ApprovalStatus.pending);
    });

    test('reports about the same thing join one incident', () async {
      final s = await Stage.open(builder, endpoints);
      final a = await s.guest('Asha');
      final b = await s.guest('Bala');
      await s.report(a, 'Water on the floor');
      await s.report(b, 'floor is wet and slippery');
      await s.turn();
      final state = await s.state();
      expect(state.incidents, hasLength(1));
      expect(state.reportsFor(state.incidents.single.id!), hasLength(2));
    });

    test('an unanswered offer runs out and moves on', () async {
      final s = await Stage.open(builder, endpoints);
      final a = await s.guest('Asha');
      final h1 = await s.guest('Bala', skills: []);
      final h2 = await s.guest('Charu', zone: 'Food', skills: []);
      await s.report(a, 'Mic is not working');
      await s.turn();
      final offer = await s.offerTo(h1);
      await Heartbeat.maintain(
        s.session,
        s.roomId,
        at: RoomActions.now.add(const Duration(seconds: 31)),
      );
      final expired = (await s.state()).tasks.firstWhere(
        (t) => t.id == offer.id,
      );
      expect(expired.status, TaskStatus.expired);
      await s.turn();
      expect((await s.offerTo(h2)).participantId, h2.id);
    });

    test('backup is sent when the helper asks for it', () async {
      final s = await Stage.open(builder, endpoints);
      final a = await s.guest('Asha');
      final h1 = await s.guest('Bala', skills: []);
      final h2 = await s.guest('Charu', zone: 'Food', skills: []);
      await s.report(a, 'Mic is not working');
      await s.turn();
      final offer = await s.offerTo(h1);
      await endpoints.crowd.respondToTask(
        builder,
        h1.token,
        taskId: offer.id!,
        accept: true,
      );
      await endpoints.crowd.finishTask(
        builder,
        h1.token,
        taskId: offer.id!,
        needsBackup: true,
      );
      await s.turn();
      expect((await s.offerTo(h2)).participantId, h2.id);
    });

    test('with nobody free the organiser is asked, once', () async {
      final s = await Stage.open(builder, endpoints);
      final a = await s.guest('Asha');
      await s.report(a, 'Mic is not working');
      await s.turn();
      await s.turn();
      final state = await s.state();
      expect(state.approvals.single.kind, ApprovalKind.decision);
    });

    test('with nobody free, someone nearby can step in', () async {
      final s = await Stage.open(builder, endpoints);
      final a = await s.guest('Asha');
      final b = await s.guest('Bala');
      await s.report(a, 'Mic is not working');
      await s.report(b, 'No sound from the speakers');
      await s.turn();
      expect((await s.state()).announcements.single.zone, 'Stage');
      await endpoints.event.setHelper(
        builder,
        b.token,
        isHelper: true,
        skills: [],
      );
      await s.turn();
      expect((await s.offerTo(b)).participantId, b.id);
    });

    test('one helper saying it is sorted ends it for everyone', () async {
      final s = await Stage.open(builder, endpoints);
      final a = await s.guest('Asha');
      final h1 = await s.guest('Bala', skills: ['First aid']);
      final h2 = await s.guest('Charu', skills: ['First aid']);
      await s.guest('Dev', skills: ['First aid']);
      await s.report(a, 'A girl fainted');
      await s.turn();
      for (final h in [h1, h2]) {
        await endpoints.crowd.respondToTask(
          builder,
          h.token,
          taskId: (await s.offerTo(h)).id!,
          accept: true,
        );
      }
      final first = (await s.state()).tasks.firstWhere(
        (t) => t.participantId == h1.id,
      );
      await endpoints.crowd.finishTask(
        builder,
        h1.token,
        taskId: first.id!,
        needsBackup: false,
      );
      await s.turn();
      final state = await s.state();
      expect(state.openIncidents, isEmpty);
      expect(state.tasks, hasLength(2), reason: 'nobody else is sent');
      expect(
        state.tasks.firstWhere((t) => t.participantId == h2.id).status,
        TaskStatus.cancelled,
      );
    });

    test('backup with nobody free goes to the organiser', () async {
      final s = await Stage.open(builder, endpoints);
      final a = await s.guest('Asha');
      final h = await s.guest('Bala', skills: []);
      await s.report(a, 'Mic is not working');
      await s.turn();
      final offer = await s.offerTo(h);
      await endpoints.crowd.respondToTask(
        builder,
        h.token,
        taskId: offer.id!,
        accept: true,
      );
      await s.turn();
      expect((await s.state()).approvals, isEmpty);
      await endpoints.crowd.finishTask(
        builder,
        h.token,
        taskId: offer.id!,
        needsBackup: true,
      );
      await s.turn();
      await s.turn();
      final state = await s.state();
      expect(state.approvals.single.title, contains('needs more hands'));
      expect(state.announcements, hasLength(1));
    });

    test('the agent does nothing while paused, then catches up', () async {
      final s = await Stage.open(builder, endpoints);
      final a = await s.guest('Asha');
      await endpoints.organiser.setPaused(builder, s.host.token, paused: true);
      await s.report(a, 'Mic is not working');
      await s.turn();
      expect((await s.state()).incidents, isEmpty);
      await endpoints.organiser.setPaused(builder, s.host.token, paused: false);
      await s.turn();
      expect((await s.state()).incidents, hasLength(1));
    });

    test('a practice event plays out from start to finish', () async {
      final s = await Stage.open(builder, endpoints, zones: [], practice: true);
      await endpoints.organiser.practise(builder, s.host.token, 'fainted');
      await endpoints.organiser.practise(builder, s.host.token, 'spill');
      await endpoints.organiser.practise(builder, s.host.token, 'false_alarm');
      for (var i = 0; i < 12; i++) {
        await s.turn();
        await Heartbeat.maintain(
          s.session,
          s.roomId,
          at: RoomActions.now.add(const Duration(seconds: 16)),
        );
      }
      final state = await s.state();
      expect(state.incidents, hasLength(3));
      expect(state.openIncidents, isEmpty);
      expect(
        state.tasks.map((t) => t.status),
        contains(TaskStatus.declined),
        reason: 'practice always shows the agent changing its plan',
      );
    });
  });
}
