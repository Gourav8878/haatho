import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'room_actions.dart';
import 'room_state.dart';

/// A simulated crowd, so one person alone can see the whole thing work.
///
/// Simulated people press the same buttons as real ones and are always marked
/// as simulated in the app.
class Practice {
  static const defaultZones = [
    'Main stage',
    'Food court',
    'Gate 1',
    'Gate 2',
    'Parking',
  ];

  static const _names = [
    'Aarav', 'Simran', 'Kabir', 'Meera', 'Rohan', 'Ananya', 'Gurpreet',
    'Ishaan', 'Priya', 'Harleen', 'Dev', 'Nisha', 'Arjun', 'Kavya', 'Manpreet',
    'Rahul', 'Sana', 'Vikram', 'Diya', 'Jaspreet', 'Neha', 'Yash', 'Zoya',
    'Aditi', 'Karan', 'Tanvi', //
  ];

  /// Position in [_names] to what that person can do.
  static const _helpers = {
    1: ['First aid'],
    4: ['Crowd control'],
    6: ['First aid', 'Languages'],
    9: ['Crowd control'],
    12: ['Lifting'],
    14: ['First aid'],
    17: ['Electrical', 'Lifting'],
    19: ['Crowd control', 'Languages'],
    22: ['First aid'],
  };

  static Future<void> addCrowd(Session session, Room room) async {
    await Participant.db.insert(session, [
      for (var i = 0; i < _names.length; i++)
        Participant(
          roomId: room.id!,
          nickname: _names[i],
          role: ParticipantRole.guest,
          // Uneven on purpose: more people near the first two zones.
          zone: room.zones[(i % 3 == 0 ? i ~/ 3 : i % 2) % room.zones.length],
          isHelper: _helpers.containsKey(i),
          skills: _helpers[i] ?? [],
          isSimulated: true,
        ),
    ]);
  }

  static const scenarios = {
    'fainted': (
      zone: 0,
      real: true,
      texts: [
        'A girl just fainted near the front barricade',
        'someone is unconscious here please send help',
      ],
    ),
    'spill': (
      zone: 1,
      real: true,
      texts: ['Bahut paani hai floor par, log slip kar rahe hain'],
    ),
    'false_alarm': (
      zone: 2,
      real: false,
      texts: ['Huge crowd at the gate, nobody can move'],
    ),
    'lost_child': (
      zone: 1,
      real: true,
      texts: ['My son is missing, 6 years old, red T-shirt'],
    ),
  };

  static Future<void> runScenario(
    Session session,
    RoomState state,
    String key,
  ) async {
    final scenario = scenarios[key];
    if (scenario == null) {
      throw RoomException(message: 'That practice situation does not exist.');
    }
    final zones = state.room.zones;
    final zone = zones[scenario.zone % zones.length];
    final people = [
      for (final p in state.peopleIn(zone))
        if (p.isSimulated && !p.isHelper) p,
    ];
    if (people.isEmpty) {
      throw RoomException(message: 'No practice crowd in $zone.');
    }
    final actions = RoomActions(session, state.room.id!);
    for (var i = 0; i < scenario.texts.length; i++) {
      await actions.report(
        by: people[i % people.length],
        zone: zone,
        text: scenario.texts[i],
        isFalseAlarm: !scenario.real,
      );
    }
  }

  /// Lets simulated people react. Returns quickly when there is nothing to do.
  static Future<void> tick(
    Session session,
    RoomState state, {
    DateTime? at,
  }) async {
    if (!state.room.isPractice) return;
    final now = at ?? RoomActions.now;
    final actions = RoomActions(session, state.room.id!);
    final simulated = {
      for (final p in state.people)
        if (p.isSimulated) p.id!: p,
    };

    for (final task in state.tasks) {
      final person = simulated[task.participantId];
      if (person == null) continue;
      final since = now.difference(task.updatedAt).inMilliseconds;
      if (task.status == TaskStatus.offered && since > 2500 + _spread(task)) {
        await actions.respondToTask(
          by: person,
          taskId: task.id!,
          accept: !_saysNo(task, state),
        );
      } else if (task.status == TaskStatus.accepted) {
        final wantsBackup = _wantsBackup(task, state);
        if (wantsBackup && since > 6000) {
          await actions.finishTask(
            by: person,
            taskId: task.id!,
            needsBackup: true,
          );
        } else if (!wantsBackup && since > 11000 + _spread(task) * 2) {
          await actions.finishTask(
            by: person,
            taskId: task.id!,
            needsBackup: false,
          );
        }
      }
    }

    for (final check in state.checks) {
      if (!check.isOpen) continue;
      final since = now.difference(check.createdAt).inMilliseconds;
      final answered = {
        for (final a in state.answers)
          if (a.checkId == check.id) a.participantId,
      };
      final isFalse = state
          .reportsFor(check.incidentId)
          .any((r) => r.isFalseAlarm ?? false);
      for (final id in check.askedIds) {
        final person = simulated[id];
        if (person == null || answered.contains(id)) continue;
        // Answers trickle in over about six seconds.
        if (since < 1200 + (id * 733) % 5200) continue;
        final roll = (id * 7 + check.id!) % 10;
        await actions.answer(
          by: person,
          checkId: check.id!,
          answer: roll == 9
              ? CheckAnswer.unsure
              : (roll < 8) != isFalse
              ? CheckAnswer.yes
              : CheckAnswer.no,
        );
      }
    }
  }

  static int _spread(HelpTask t) => (t.id! * 617) % 2000;

  /// The first person asked about a lower-stakes incident turns it down, so a
  /// practice run always shows the agent changing its plan.
  static bool _saysNo(HelpTask task, RoomState state) {
    final severity = state.incident(task.incidentId)?.severity;
    return severity != Severity.critical &&
        state.tasksFor(task.incidentId).first.id == task.id;
  }

  /// In a critical incident, the first helper to arrive asks for one more.
  static bool _wantsBackup(HelpTask task, RoomState state) {
    final severity = state.incident(task.incidentId)?.severity;
    return severity == Severity.critical &&
        !task.needsBackup &&
        state.tasksFor(task.incidentId).first.id == task.id;
  }
}
