import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'presence.dart';

/// Everything about one room, read in one go. The agent reasons over this, and
/// each person's [RoomView] is cut from it.
class RoomState {
  RoomState({
    required this.room,
    required this.people,
    required this.incidents,
    required this.reports,
    required this.tasks,
    required this.checks,
    required this.answers,
    required this.announcements,
    required this.approvals,
    required this.steps,
  });

  final Room room;
  final List<Participant> people;
  final List<Incident> incidents;
  final List<Report> reports;
  final List<HelpTask> tasks;
  final List<CrowdCheck> checks;
  final List<CrowdAnswer> answers;
  final List<Announcement> announcements;
  final List<Approval> approvals;

  /// Oldest first.
  final List<AgentStep> steps;

  static const activeTaskStatuses = {TaskStatus.offered, TaskStatus.accepted};

  static Future<RoomState> load(Session session, int roomId) async {
    final room = await Room.db.findById(session, roomId);
    if (room == null) {
      throw RoomException(
        message: 'This event no longer exists.',
        signedOut: true,
      );
    }
    final people = await Participant.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.id,
    );
    final incidents = await Incident.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.id.desc(),
      limit: 300,
    );
    final reports = await Report.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.id.desc(),
      limit: 300,
    );
    final tasks = await HelpTask.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.id.desc(),
      limit: 300,
    );
    final checks = await CrowdCheck.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.id.desc(),
      limit: 60,
    );
    final checkIds = checks.map((c) => c.id!).toSet();
    final answers = checkIds.isEmpty
        ? <CrowdAnswer>[]
        : await CrowdAnswer.db.find(
            session,
            where: (t) => t.checkId.inSet(checkIds),
          );
    // Counts come from the answers themselves, so two people tapping at the
    // same moment can never overwrite each other.
    for (final check in checks) {
      final mine = answers.where((a) => a.checkId == check.id);
      check
        ..yes = mine.where((a) => a.answer == CheckAnswer.yes).length
        ..no = mine.where((a) => a.answer == CheckAnswer.no).length
        ..unsure = mine.where((a) => a.answer == CheckAnswer.unsure).length;
    }
    final announcements = await Announcement.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.id.desc(),
      limit: 20,
    );
    final approvals = await Approval.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.id.desc(),
      limit: 40,
    );
    final steps = await AgentStep.db.find(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.id.desc(),
      limit: 80,
    );
    return RoomState(
      room: room,
      people: people,
      incidents: incidents,
      reports: reports,
      tasks: tasks,
      checks: checks,
      answers: answers,
      announcements: announcements,
      approvals: approvals,
      steps: steps.reversed.toList(),
    );
  }

  // --- Questions the agent asks about the room ------------------------------

  bool isHere(Participant p) =>
      p.isSimulated || Presence.isHere(room.id!, p.id!);

  List<Participant> peopleIn(String? zone) => [
    for (final p in people)
      if (p.role == ParticipantRole.guest &&
          isHere(p) &&
          (zone == null || p.zone == zone))
        p,
  ];

  bool isBusy(int participantId) => tasks.any(
    (t) =>
        t.participantId == participantId &&
        activeTaskStatuses.contains(t.status),
  );

  List<Report> get unfiled => [
    for (final r in reports.reversed)
      if (r.incidentId == null) r,
  ];

  List<Incident> get openIncidents => [
    for (final i in incidents.reversed)
      if (i.status == IncidentStatus.open) i,
  ];

  Incident? incident(int id) => incidents.where((i) => i.id == id).firstOrNull;

  List<Report> reportsFor(int incidentId) => [
    for (final r in reports.reversed)
      if (r.incidentId == incidentId) r,
  ];

  List<HelpTask> tasksFor(int incidentId) => [
    for (final t in tasks.reversed)
      if (t.incidentId == incidentId) t,
  ];

  List<HelpTask> activeTasksFor(int incidentId) => [
    for (final t in tasksFor(incidentId))
      if (activeTaskStatuses.contains(t.status)) t,
  ];

  List<CrowdCheck> checksFor(int incidentId) => [
    for (final c in checks.reversed)
      if (c.incidentId == incidentId) c,
  ];

  List<Approval> approvalsFor(int incidentId) => [
    for (final a in approvals.reversed)
      if (a.incidentId == incidentId) a,
  ];

  /// Helpers who could take a job on [incidentId], best match first. People who
  /// already said no, or did not answer, are not asked again.
  List<Participant> candidates({
    required int incidentId,
    required String zone,
    String? skill,
  }) {
    final alreadyAsked = {
      for (final t in tasksFor(incidentId)) t.participantId,
    };
    final wanted = skill?.toLowerCase();
    int score(Participant p) {
      var s = 0;
      if (p.zone == zone) s += 2;
      if (wanted != null && p.skills.any((k) => k.toLowerCase() == wanted)) {
        s += 3;
      }
      return s;
    }

    final list = [
      for (final p in peopleIn(null))
        if (p.isHelper && !isBusy(p.id!) && !alreadyAsked.contains(p.id)) p,
    ];
    list.sort((a, b) {
      final byScore = score(b).compareTo(score(a));
      return byScore != 0 ? byScore : a.id!.compareTo(b.id!);
    });
    return list;
  }

  // --- What each phone gets to see ------------------------------------------

  RoomView viewFor(int participantId, {required String agentName}) {
    final me = people.where((p) => p.id == participantId).firstOrNull;
    if (me == null) {
      throw RoomException(
        message: 'You are no longer part of this event.',
        signedOut: true,
      );
    }
    final now = DateTime.now().toUtc();
    final isHost = me.role == ParticipantRole.host;
    final lease = room.agentLeaseUntil;

    return RoomView(
      room: room,
      me: me,
      agentName: agentName,
      agentIsWorking: lease != null && lease.isAfter(now),
      people: [
        for (final p in people)
          if (p.role == ParticipantRole.guest && (isHere(p) || p.id == me.id))
            PersonView(
              id: p.id!,
              zone: _whereIs(p),
              isHelper: p.isHelper,
              isSimulated: p.isSimulated,
              state: _stateOf(p, now),
              nickname: isHost ? p.nickname : null,
            ),
      ],
      incidents: [
        ...openIncidents,
        ...incidents.where((i) => i.status == IncidentStatus.resolved).take(12),
      ],
      statusLines: {for (final i in incidents) i.id!: statusLine(i)},
      reports: isHost
          ? reports.take(60).toList()
          : reports.where((r) => r.participantId == me.id).take(5).toList(),
      tasks: [
        for (final t in tasks)
          if (isHost ||
              (t.participantId == me.id &&
                  (activeTaskStatuses.contains(t.status) || _justCancelled(t))))
            t,
      ].take(60).toList(),
      checks: [
        for (final c in checks)
          if (isHost || c.askedIds.contains(me.id)) c,
      ].take(12).toList(),
      answeredCheckIds: [
        for (final a in answers)
          if (a.participantId == me.id) a.checkId,
      ],
      announcements: [
        for (final a in announcements)
          if (isHost || a.zone == null || a.zone == me.zone) a,
      ],
      approvals: isHost ? approvals : const [],
      steps: [for (final s in steps) _resolve(s, me)],
      summary: summary(),
      serverTime: now,
    );
  }

  /// Kept for a minute so the helper is told, not just left without a job.
  static bool _justCancelled(HelpTask t) =>
      t.status == TaskStatus.cancelled &&
      DateTime.now().toUtc().difference(t.updatedAt).inSeconds < 60;

  String _whereIs(Participant p) {
    final job = tasks
        .where(
          (t) => t.participantId == p.id && t.status == TaskStatus.accepted,
        )
        .firstOrNull;
    return (job == null ? null : incident(job.incidentId)?.zone) ?? p.zone;
  }

  /// Where one incident stands, without naming anyone.
  String statusLine(Incident i) {
    if (i.status == IncidentStatus.resolved) return i.note ?? 'Sorted.';
    final active = activeTasksFor(i.id!);
    final going = active.where((t) => t.status == TaskStatus.accepted);
    if (going.any((t) => t.needsBackup)) {
      return going.any((t) => !t.needsBackup)
          ? 'A helper is there and more help is coming.'
          : 'A helper is there and has asked for more help.';
    }
    if (going.isNotEmpty) {
      return going.length == 1
          ? 'A helper is on the way.'
          : '${going.length} helpers are on the way.';
    }
    if (checksFor(i.id!).any((c) => c.isOpen)) {
      return 'Asking people nearby what they see.';
    }
    if (active.isNotEmpty) return 'Finding a helper.';
    if (approvalsFor(
      i.id!,
    ).any((a) => a.status == ApprovalStatus.pending)) {
      return 'Waiting for the organiser.';
    }
    return i.note ?? 'The agent is looking at this.';
  }

  PersonState _stateOf(Participant p, DateTime now) {
    final mine = tasks.where((t) => t.participantId == p.id);
    if (mine.any((t) => t.status == TaskStatus.accepted)) {
      return PersonState.helping;
    }
    if (mine.any((t) => t.status == TaskStatus.offered)) {
      return PersonState.offered;
    }
    for (final c in checks) {
      if (!c.askedIds.contains(p.id)) continue;
      final answer = answers
          .where((a) => a.checkId == c.id && a.participantId == p.id)
          .firstOrNull;
      final recent = c.isOpen || now.difference(c.closesAt).inSeconds < 10;
      if (answer != null && recent) {
        return switch (answer.answer) {
          CheckAnswer.yes => PersonState.saidYes,
          CheckAnswer.no => PersonState.saidNo,
          CheckAnswer.unsure => PersonState.saidUnsure,
        };
      }
      if (c.isOpen) return PersonState.asked;
    }
    return PersonState.idle;
  }

  /// `{p:12}` or, when the verb changes for "you", `{p:12|is|are}`.
  static final _personToken = RegExp(
    r'\{p:(\d+)(?:\|([^|}]*)\|([^|}]*))?\}',
  );
  static final _reportToken = RegExp(r'\{r:(\d+)\}');

  /// Timeline entries are stored with ids instead of names and report text, so
  /// each viewer gets only what they are allowed to see.
  AgentStep _resolve(AgentStep step, Participant viewer) {
    final isHost = viewer.role == ParticipantRole.host;
    var text = step.text.replaceAllMapped(_personToken, (m) {
      final id = int.parse(m[1]!);
      final isMe = id == viewer.id;
      final who = isMe
          ? 'you'
          : (isHost
                    ? people.where((p) => p.id == id).firstOrNull?.nickname
                    : null) ??
                'a helper';
      final verb = isMe ? m[3] : m[2];
      return verb == null ? who : '$who $verb';
    });
    text = text.replaceAllMapped(_reportToken, (m) {
      if (!isHost) return '';
      final id = int.parse(m[1]!);
      final report = reports.where((r) => r.id == id).firstOrNull;
      if (report == null || report.text.isEmpty) return '';
      return ': “${report.text}”';
    });
    if (text.isNotEmpty) text = text[0].toUpperCase() + text.substring(1);
    return step.copyWith(text: text);
  }

  EventSummary summary() {
    final waits = <int>[
      for (final i in incidents)
        if (i.firstAcceptedAt != null)
          i.firstAcceptedAt!.difference(i.createdAt).inSeconds,
    ]..sort();
    return EventSummary(
      people: people.where((p) => p.role == ParticipantRole.guest).length,
      reports: reports.length,
      incidents: incidents.length,
      resolved: incidents
          .where((i) => i.status == IncidentStatus.resolved)
          .length,
      medianSecondsToHelp: waits.isEmpty ? null : waits[waits.length ~/ 2],
    );
  }
}
