import '../generated/protocol.dart';
import '../room/room_state.dart';
import '../room/triage.dart';
import 'toolbox.dart';

/// Runs an event without a model.
///
/// It uses the same tools as the model and only looks at the current state, so
/// it can take over at any point, including halfway through a turn when the
/// model stops answering.
class RulesBrain {
  Future<void> act(RoomState start, ToolBox tools) async {
    await fileReports(start, tools);

    final state = await RoomState.load(tools.session, tools.roomId);
    final waitingFor = <String>{};
    for (final incident in state.openIncidents) {
      final reason = await _advance(incident, state, tools);
      if (reason != null) waitingFor.add(reason);
    }
    if (waitingFor.isNotEmpty) {
      await tools.run('wait', {
        'seconds': 90,
        'waiting_for': 'Waiting for ${waitingFor.join(', ')}',
      });
    }
  }

  /// Turns loose reports into incidents, joining ones about the same thing.
  Future<void> fileReports(RoomState state, ToolBox tools) async {
    final open = {
      for (final i in state.openIncidents)
        '${i.zone}/${_categoryOf(i, state).key}': i.id!,
    };
    for (final report in state.unfiled) {
      final category = Triage.classify(report.text);
      final key = '${report.zone}/${category.key}';
      final existing = open[key];
      final result = await tools.run('file_reports', {
        'report_ids': [report.id],
        'incident_id': ?existing,
        'title': category.titleAt(report.zone),
        'zone': report.zone,
        'severity': category.severity.name,
        'why': existing == null
            ? 'Matched the words in the report.'
            : 'Same place and same kind of problem.',
      });
      final id = result.data['incident_id'];
      if (id is int) open[key] = id;
    }
  }

  /// Takes the next step on one incident. Returns what it is now waiting for.
  Future<String?> _advance(
    Incident incident,
    RoomState state,
    ToolBox tools,
  ) async {
    final id = incident.id!;
    final category = _categoryOf(incident, state);
    final tasks = state.tasksFor(id);
    final active = state.activeTasksFor(id);
    final checks = state.checksFor(id);
    final isCritical = incident.severity == Severity.critical;

    // Finished: a helper says so and nobody there is asking for more hands.
    final done = tasks.where((t) => t.status == TaskStatus.done).length;
    if (done > 0 && !active.any((t) => t.needsBackup)) {
      await tools.run('resolve_incident', {
        'incident_id': id,
        'note': 'A helper on the spot said it is sorted.',
      });
      return null;
    }

    if (isCritical && state.approvalsFor(id).isEmpty) {
      await tools.run('ask_organiser', {
        'incident_id': id,
        'kind': 'emergency',
        'title': 'Call emergency services for ${incident.zone}?',
        'detail': '${incident.title}. Helpers are being sent now.',
        'why': 'Life may be at risk, and only a person should make this call.',
      });
    }

    // Unconfirmed and not critical: ask the people standing there first.
    final reporters = {
      for (final r in state.reportsFor(id)) r.participantId,
    };
    if (!isCritical && checks.isEmpty && tasks.isEmpty) {
      final witnesses = state
          .peopleIn(incident.zone)
          .where((p) => !reporters.contains(p.id))
          .length;
      if (reporters.length < 2 && witnesses >= 2) {
        await tools.run('ask_crowd', {
          'incident_id': id,
          'zone': incident.zone,
          'question': category.question,
          'why': 'Only one person has reported this so far.',
        });
        return 'answers from ${incident.zone}';
      }
    }
    if (checks.any((c) => c.isOpen)) return 'answers from ${incident.zone}';

    final lastCheck = checks.lastOrNull;
    if (lastCheck != null && lastCheck.no > lastCheck.yes && tasks.isEmpty) {
      await tools.run('resolve_incident', {
        'incident_id': id,
        'note':
            '${lastCheck.no} of ${lastCheck.yes + lastCheck.no} people there '
            'said there is no problem.',
      });
      return null;
    }

    final calledForBackup = active.where((t) => t.needsBackup).lastOrNull;
    final backup = calledForBackup == null ? 0 : 1;
    // Helpers who have been and gone still count, or the job never fills up.
    final missing = category.helpersNeeded + backup - active.length - done;
    final anyoneFree = state
        .candidates(incidentId: id, zone: incident.zone)
        .isNotEmpty;

    if (missing > 0 && anyoneFree) {
      await tools.run('find_helpers', {
        'incident_id': id,
        'skill': ?category.skill,
        'why': _whyLooking(tasks, backup > 0),
      });
      final fresh = await RoomState.load(tools.session, tools.roomId);
      final found = fresh.candidates(
        incidentId: id,
        zone: incident.zone,
        skill: category.skill,
      );
      for (final helper in found.take(missing)) {
        await tools.run('assign_helper', {
          'incident_id': id,
          'helper_id': helper.id,
          'instruction': category.instruction,
          'why': _whyThem(helper, incident, category),
        });
      }
      return 'helpers to reply';
    }

    // Short of people. One helper on a two-person job is fine to leave alone,
    // but not when nobody is there or the person there is asking for more.
    if (active.isEmpty || calledForBackup != null) {
      final since = calledForBackup?.updatedAt;
      final asked = state
          .approvalsFor(id)
          .any(
            (a) =>
                a.kind == ApprovalKind.decision &&
                (since == null || !a.createdAt.isBefore(since)),
          );
      if (!asked) {
        final why = calledForBackup == null
            ? 'Every helper is busy or has already said no.'
            : 'The helper there needs more hands and nobody else is free.';
        await _callForVolunteers(incident, state, tools, why);
        await tools.run('ask_organiser', {
          'incident_id': id,
          'kind': 'decision',
          'title': calledForBackup == null
              ? 'Nobody is free for ${incident.zone}. Can you send someone?'
              : 'The helper at ${incident.zone} needs more hands. Can you send '
                    'someone?',
          'detail': incident.title,
          'why': why,
        });
      }
      return 'the organiser or a volunteer';
    }
    return active.any((t) => t.status == TaskStatus.offered)
        ? 'helpers to reply'
        : 'helpers to finish';
  }

  /// Asks people standing nearby who have not offered to help yet.
  Future<void> _callForVolunteers(
    Incident incident,
    RoomState state,
    ToolBox tools,
    String why,
  ) async {
    final zone = incident.zone;
    final text =
        'Help is needed at $zone. If you can go, switch on “I can help”.';
    final bystanders = state.peopleIn(zone).where((p) => !p.isHelper);
    if (bystanders.isEmpty) return;
    if (state.announcements.any((a) => a.zone == zone && a.text == text)) {
      return;
    }
    await tools.run('announce', {
      'incident_id': incident.id,
      'zone': zone,
      'text': text,
      'why': why,
    });
  }

  static Category _categoryOf(Incident incident, RoomState state) {
    final first = state.reportsFor(incident.id!).firstOrNull;
    return Triage.classify(first?.text ?? incident.title);
  }

  static String _whyLooking(List<HelpTask> tasks, bool backup) {
    if (backup) return 'The helper there asked for more hands.';
    if (tasks.any((t) => t.status == TaskStatus.declined)) {
      return 'The last person can’t make it, so finding someone else.';
    }
    if (tasks.any((t) => t.status == TaskStatus.expired)) {
      return 'The last person did not answer, so finding someone else.';
    }
    return 'Someone needs to go and look.';
  }

  static String _whyThem(Participant p, Incident i, Category c) {
    final skilled = c.skill != null && p.skills.contains(c.skill);
    final near = p.zone == i.zone;
    if (skilled && near) return 'Already there and knows ${_low(c.skill!)}.';
    if (skilled) return 'Knows ${_low(c.skill!)}.';
    if (near) return 'Already at ${i.zone}.';
    return 'Free right now.';
  }

  static String _low(String s) => s[0].toLowerCase() + s.substring(1);
}
