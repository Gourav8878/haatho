import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../room/room_actions.dart';
import '../room/room_bus.dart';
import '../room/room_state.dart';

/// What a tool call returned to the agent.
class ToolResult {
  const ToolResult.ok(this.data) : ok = true;
  ToolResult.refused(String reason) : ok = false, data = {'refused': reason};

  final bool ok;
  final Map<String, Object?> data;

  Map<String, Object?> toJson() => {'ok': ok, ...data};
}

/// The agent's only way to change anything.
///
/// Every rule that matters is enforced here and not in a prompt: who can be
/// asked, what needs the organiser, and what counts as proof that a problem is
/// over. A model that is wrong, or that a prankster's report has misled, still
/// cannot get past these checks.
class ToolBox {
  ToolBox(this.session, this.roomId) : _actions = RoomActions(session, roomId);

  final Session session;
  final int roomId;
  final RoomActions _actions;

  static const offerSeconds = 30;
  static const checkSeconds = 20;
  static const maxHelpersPerIncident = 4;
  static const maxPeoplePerCheck = 60;

  /// Tools the agent used in this turn that end it.
  bool turnEnded = false;

  Future<RoomState> _state() => RoomState.load(session, roomId);

  Future<ToolResult> run(String name, Map<String, dynamic> args) async {
    ToolResult result;
    try {
      result = switch (name) {
        'file_reports' => await _fileReports(args),
        'find_helpers' => await _findHelpers(args),
        'assign_helper' => await _assignHelper(args),
        'ask_crowd' => await _askCrowd(args),
        'announce' => await _announce(args),
        'ask_organiser' => await _askOrganiser(args),
        'update_incident' => await _updateIncident(args),
        'resolve_incident' => await _resolveIncident(args),
        'wait' => await _wait(args),
        _ => ToolResult.refused('There is no tool called $name.'),
      };
    } on _BadArgument catch (e) {
      result = ToolResult.refused(e.message);
    }
    if (!result.ok) {
      await _actions.log(
        StepKind.blocked,
        'Not allowed: ${result.data['refused']}',
        tool: name,
        incidentId: args['incident_id'] is int
            ? args['incident_id'] as int
            : null,
      );
    }
    await RoomBus.changed(session, roomId);
    return result;
  }

  // --- Tools -----------------------------------------------------------------

  Future<ToolResult> _fileReports(Map<String, dynamic> args) async {
    final state = await _state();
    final ids = _ints(args, 'report_ids');
    final reports = state.unfiled.where((r) => ids.contains(r.id)).toList();
    if (reports.isEmpty) {
      return ToolResult.refused('Those reports are already filed.');
    }

    final existingId = _optionalInt(args, 'incident_id');
    Incident incident;
    if (existingId != null) {
      final found = state.incident(existingId);
      if (found == null || found.status != IncidentStatus.open) {
        return ToolResult.refused('Incident $existingId is not open.');
      }
      incident = found;
    } else {
      incident = await Incident.db.insertRow(
        session,
        Incident(
          roomId: roomId,
          title: _text(args, 'title', 80),
          zone: _zone(args, state.room, fallback: reports.first.zone),
          severity: _severity(args),
          status: IncidentStatus.open,
          createdAt: reports.first.createdAt,
        ),
      );
    }
    await Report.db.updateWhere(
      session,
      columnValues: (t) => [t.incidentId(incident.id)],
      where: (t) => t.id.inSet({for (final r in reports) r.id!}),
    );
    final n = reports.length;
    await _actions.log(
      StepKind.action,
      existingId != null
          ? 'Linked ${_count(n, 'report')} to “${incident.title}”'
          : 'Opened “${incident.title}” (${incident.severity.name}) from '
                '${_count(n, 'report')}',
      incidentId: incident.id,
      tool: 'file_reports',
      why: _why(args),
    );
    return ToolResult.ok({
      'incident_id': incident.id,
      'zone': incident.zone,
      'severity': incident.severity.name,
    });
  }

  Future<ToolResult> _findHelpers(Map<String, dynamic> args) async {
    final state = await _state();
    final incident = _incident(args, state);
    final skill = _optionalText(args, 'skill', 40);
    final found = state.candidates(
      incidentId: incident.id!,
      zone: incident.zone,
      skill: skill,
    );
    final skilled = found.where(
      (p) => p.skills.any((s) => s.toLowerCase() == skill?.toLowerCase()),
    );
    final knowHow = skill == null || found.isEmpty
        ? ''
        : skilled.isEmpty
        ? ', nobody with ${skill.toLowerCase()}'
        : ', ${skilled.length} with ${skill.toLowerCase()}';
    await _actions.log(
      StepKind.action,
      found.isEmpty
          ? 'Looked for free helpers and found none'
          : 'Looked for helpers near ${incident.zone}: '
                '${found.length} free$knowHow',
      incidentId: incident.id,
      tool: 'find_helpers',
      why: _why(args),
    );
    return ToolResult.ok({
      'helpers': [
        for (final p in found.take(8))
          {
            'helper_id': p.id,
            'zone': p.zone,
            'already_in_that_zone': p.zone == incident.zone,
            'skills': p.skills,
          },
      ],
    });
  }

  Future<ToolResult> _assignHelper(Map<String, dynamic> args) async {
    final state = await _state();
    final incident = _incident(args, state);
    final helperId = _int(args, 'helper_id');
    final helper = state
        .candidates(incidentId: incident.id!, zone: incident.zone)
        .where((p) => p.id == helperId)
        .firstOrNull;
    if (helper == null) {
      return ToolResult.refused(
        'That person is not a free helper, or was already asked about this.',
      );
    }
    if (state.activeTasksFor(incident.id!).length >= maxHelpersPerIncident) {
      return ToolResult.refused(
        'Four people are already on this. Ask the organiser instead.',
      );
    }
    final now = RoomActions.now;
    await HelpTask.db.insertRow(
      session,
      HelpTask(
        roomId: roomId,
        incidentId: incident.id!,
        participantId: helper.id!,
        instruction: _text(args, 'instruction', 200),
        status: TaskStatus.offered,
        respondBy: now.add(const Duration(seconds: offerSeconds)),
      ),
    );
    await _actions.log(
      StepKind.action,
      'Asked {p:${helper.id}} to go to ${incident.zone}',
      incidentId: incident.id,
      tool: 'assign_helper',
      why: _why(args),
    );
    return ToolResult.ok({
      'answer_expected_within_seconds': offerSeconds,
    });
  }

  Future<ToolResult> _askCrowd(Map<String, dynamic> args) async {
    final state = await _state();
    final incident = _incident(args, state);
    if (state.checksFor(incident.id!).any((c) => c.isOpen)) {
      return ToolResult.refused('A question about this is already open.');
    }
    final wholeEvent = args['zone'] == 'all';
    final zone = wholeEvent
        ? null
        : _zone(args, state.room, fallback: incident.zone);
    final reporters = {
      for (final r in state.reportsFor(incident.id!)) r.participantId,
    };
    final asked = [
      for (final p in state.peopleIn(zone))
        if (!reporters.contains(p.id)) p,
    ].take(maxPeoplePerCheck).toList();
    if (asked.isEmpty) {
      return ToolResult.refused('Nobody else is in ${zone ?? 'the event'}.');
    }
    final question = _text(args, 'question', 140);
    await CrowdCheck.db.insertRow(
      session,
      CrowdCheck(
        roomId: roomId,
        incidentId: incident.id!,
        zone: zone,
        question: question,
        isOpen: true,
        closesAt: RoomActions.now.add(const Duration(seconds: checkSeconds)),
        askedIds: [for (final p in asked) p.id!],
      ),
    );
    await _actions.log(
      StepKind.action,
      'Asked ${_count(asked.length, 'phone')} '
      '${zone == null ? 'across the event' : 'at $zone'}: “$question”',
      incidentId: incident.id,
      tool: 'ask_crowd',
      why: _why(args),
    );
    return ToolResult.ok({
      'phones_asked': asked.length,
      'answers_within_seconds': checkSeconds,
    });
  }

  Future<ToolResult> _announce(Map<String, dynamic> args) async {
    final state = await _state();
    final text = _text(args, 'text', 160);
    if (args['zone'] == 'all') {
      if (state.approvals.any(
        (a) =>
            a.kind == ApprovalKind.announceAll &&
            a.status == ApprovalStatus.pending,
      )) {
        return ToolResult.refused(
          'The organiser is already deciding on an announcement.',
        );
      }
      await Approval.db.insertRow(
        session,
        Approval(
          roomId: roomId,
          incidentId: _optionalInt(args, 'incident_id'),
          kind: ApprovalKind.announceAll,
          title: 'Send this to every phone?',
          detail: _why(args) ?? 'The agent wants to tell the whole event.',
          message: text,
          status: ApprovalStatus.pending,
        ),
      );
      await _actions.log(
        StepKind.action,
        'Asked the organiser before messaging the whole event',
        incidentId: _optionalInt(args, 'incident_id'),
        tool: 'announce',
        why: _why(args),
      );
      return const ToolResult.ok({'sent': false, 'waiting_for': 'organiser'});
    }

    final zone = _zone(args, state.room);
    final recent = state.announcements.any(
      (a) =>
          a.zone == zone &&
          RoomActions.now.difference(a.createdAt).inSeconds < 60,
    );
    if (recent) {
      return ToolResult.refused('$zone already got a message a moment ago.');
    }
    await Announcement.db.insertRow(
      session,
      Announcement(roomId: roomId, zone: zone, text: text),
    );
    await _actions.log(
      StepKind.action,
      'Told everyone at $zone: “$text”',
      incidentId: _optionalInt(args, 'incident_id'),
      tool: 'announce',
      why: _why(args),
    );
    return ToolResult.ok({'sent': true, 'phones': state.peopleIn(zone).length});
  }

  Future<ToolResult> _askOrganiser(Map<String, dynamic> args) async {
    final state = await _state();
    final incident = _incident(args, state);
    final kind = args['kind'] == 'emergency'
        ? ApprovalKind.emergency
        : ApprovalKind.decision;
    // Once per matter. An emergency the organiser already answered is settled.
    final repeat = state
        .approvalsFor(incident.id!)
        .any(
          (a) =>
              a.kind == kind &&
              (a.status == ApprovalStatus.pending ||
                  kind == ApprovalKind.emergency),
        );
    if (repeat) {
      return ToolResult.refused('The organiser already has this.');
    }
    final title = _text(args, 'title', 90);
    await Approval.db.insertRow(
      session,
      Approval(
        roomId: roomId,
        incidentId: incident.id,
        kind: kind,
        title: title,
        detail: _text(args, 'detail', 240),
        status: ApprovalStatus.pending,
      ),
    );
    await _actions.log(
      StepKind.action,
      'Asked the organiser: “$title”',
      incidentId: incident.id,
      tool: 'ask_organiser',
      why: _why(args),
    );
    return const ToolResult.ok({'waiting_for': 'organiser'});
  }

  Future<ToolResult> _updateIncident(Map<String, dynamic> args) async {
    final state = await _state();
    final incident = _incident(args, state);
    final before = incident.severity;
    final note = _optionalText(args, 'note', 140);
    if (args['severity'] != null) incident.severity = _severity(args);
    if (note != null) incident.note = note;
    await Incident.db.updateRow(session, incident);
    if (incident.severity != before) {
      await _actions.log(
        StepKind.action,
        'Changed “${incident.title}” from ${before.name} to '
        '${incident.severity.name}',
        incidentId: incident.id,
        tool: 'update_incident',
        why: _why(args) ?? note,
      );
    }
    return const ToolResult.ok({});
  }

  Future<ToolResult> _resolveIncident(Map<String, dynamic> args) async {
    final state = await _state();
    final incident = _incident(args, state);
    final id = incident.id!;
    final helperDone = state
        .tasksFor(id)
        .any((t) => t.status == TaskStatus.done);
    // One helper saying it is sorted is enough, unless another one there is
    // still asking for more hands.
    final accepted = state
        .tasksFor(id)
        .where((t) => t.status == TaskStatus.accepted);
    if (accepted.any((t) => t.needsBackup) ||
        (accepted.isNotEmpty && !helperDone)) {
      return ToolResult.refused(
        'A helper is still there. Wait until they say it is sorted.',
      );
    }
    final lastCheck = state.checksFor(id).where((c) => !c.isOpen).lastOrNull;
    final crowdSaysNo = lastCheck != null && lastCheck.no > lastCheck.yes;
    if (!helperDone && !crowdSaysNo) {
      return ToolResult.refused(
        'Nothing shows this is over yet. A helper has to say so, or the crowd '
        'has to answer no.',
      );
    }
    final note = _text(args, 'note', 140);
    await _actions.closeIncident(id, note: note);
    await _actions.log(
      StepKind.action,
      'Closed “${incident.title}”',
      incidentId: id,
      tool: 'resolve_incident',
      why: note,
    );
    return const ToolResult.ok({});
  }

  Future<ToolResult> _wait(Map<String, dynamic> args) async {
    final seconds = min(max(_optionalInt(args, 'seconds') ?? 60, 10), 300);
    await _actions.wake(after: Duration(seconds: seconds));
    await _actions.log(
      StepKind.waiting,
      _text(args, 'waiting_for', 140),
      tool: 'wait',
    );
    turnEnded = true;
    return ToolResult.ok({'next_check_in_seconds': seconds});
  }

  // --- Argument checks -------------------------------------------------------

  static Incident _incident(Map<String, dynamic> args, RoomState state) {
    final id = _int(args, 'incident_id');
    final incident = state.incident(id);
    if (incident == null || incident.status != IncidentStatus.open) {
      throw _BadArgument('Incident $id is not open.');
    }
    return incident;
  }

  static String _zone(
    Map<String, dynamic> args,
    Room room, {
    String? fallback,
  }) {
    final value = args['zone'];
    if (value is String) {
      for (final z in room.zones) {
        if (z.toLowerCase() == value.trim().toLowerCase()) return z;
      }
    }
    if (fallback != null) return fallback;
    throw _BadArgument('zone must be one of: ${room.zones.join(', ')}.');
  }

  static Severity _severity(Map<String, dynamic> args) {
    for (final s in Severity.values) {
      if (s.name == args['severity']) return s;
    }
    throw _BadArgument('severity must be low, medium, high or critical.');
  }

  static int _int(Map<String, dynamic> args, String key) =>
      _optionalInt(args, key) ?? (throw _BadArgument('$key is missing.'));

  static int? _optionalInt(Map<String, dynamic> args, String key) {
    final v = args[key];
    if (v is int) return v;
    if (v is num) return v.toInt();
    if (v is String) return int.tryParse(v);
    return null;
  }

  static List<int> _ints(Map<String, dynamic> args, String key) {
    final v = args[key];
    if (v is! List) throw _BadArgument('$key must be a list of ids.');
    return [
      for (final x in v)
        if (x is num) x.toInt() else if (x is String) ?int.tryParse(x),
    ];
  }

  static String _text(Map<String, dynamic> args, String key, int max) =>
      _optionalText(args, key, max) ?? (throw _BadArgument('$key is missing.'));

  static String? _optionalText(Map<String, dynamic> args, String key, int max) {
    final v = args[key];
    if (v is! String) return null;
    // Braces are how names are marked in the timeline. Models may not use them.
    final clean = v.replaceAll(RegExp(r'[{}\s]+'), ' ').trim();
    if (clean.isEmpty) return null;
    return clean.length <= max ? clean : '${clean.substring(0, max - 1)}…';
  }

  static String? _why(Map<String, dynamic> args) =>
      _optionalText(args, 'why', 200);

  static String _count(int n, String noun) => '$n $noun${n == 1 ? '' : 's'}';
}

class _BadArgument implements Exception {
  _BadArgument(this.message);
  final String message;
}
