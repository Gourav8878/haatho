import 'package:haatho_client/haatho_client.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../client.dart';
import '../join_link.dart';
import '../room_controller.dart';
import '../ui.dart';
import '../widgets/common.dart';
import '../widgets/crowd_field.dart';
import '../widgets/timeline.dart';

/// The organiser's board. Decisions that need a person are always on top.
class HostView extends StatelessWidget {
  const HostView({super.key, required this.controller, required this.view});

  final RoomController controller;
  final RoomView view;

  String get _token => controller.token;

  @override
  Widget build(BuildContext context) {
    final waiting = view.approvals
        .where((a) => a.status == ApprovalStatus.pending)
        .toList();
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, box) {
            final wide = box.maxWidth >= 1000;
            final header = _Header(view: view, token: _token);
            final decisions = [
              for (final a in waiting)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _Decision(
                    key: ValueKey(a.id),
                    approval: a,
                    token: _token,
                  ),
                ),
            ];
            final practice = view.room.isPractice
                ? Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _PracticeBar(token: _token),
                  )
                : const SizedBox();
            final agent = _AgentPanel(view: view, token: _token);

            if (!wide) {
              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  header,
                  const SizedBox(height: 16),
                  ...decisions,
                  practice,
                  CrowdPanel(view: view),
                  const SizedBox(height: 22),
                  _Incidents(view: view, token: _token),
                  const SizedBox(height: 22),
                  agent,
                ],
              );
            }
            return Padding(
              padding: const EdgeInsets.fromLTRB(28, 18, 28, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  header,
                  const SizedBox(height: 18),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: ListView(
                            padding: const EdgeInsets.only(bottom: 28),
                            children: [
                              practice,
                              CrowdPanel(
                                view: view,
                                cellHeight: 190,
                                minCellWidth: 230,
                              ),
                              const SizedBox(height: 24),
                              _Incidents(view: view, token: _token),
                            ],
                          ),
                        ),
                        const SizedBox(width: 28),
                        SizedBox(
                          width: 400,
                          child: ListView(
                            padding: const EdgeInsets.only(bottom: 28),
                            children: [...decisions, agent],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.view, required this.token});

  final RoomView view;
  final String token;

  void _showCode(BuildContext context) {
    final link = joinLink(view.room.code);
    showDialog<void>(
      context: context,
      builder: (context) => Dialog(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Join ${view.room.name}', style: Type.title),
              const SizedBox(height: 18),
              if (link != null)
                QrImageView(
                  data: link,
                  size: 280,
                  padding: EdgeInsets.zero,
                  eyeStyle: const QrEyeStyle(
                    eyeShape: QrEyeShape.square,
                    color: Hue.ink,
                  ),
                  dataModuleStyle: const QrDataModuleStyle(
                    dataModuleShape: QrDataModuleShape.square,
                    color: Hue.ink,
                  ),
                ),
              const SizedBox(height: 18),
              Text(
                view.room.code,
                style: Type.display.copyWith(fontSize: 48, letterSpacing: 8),
              ),
              if (link != null) ...[
                const SizedBox(height: 6),
                SelectableText(
                  link,
                  style: Type.smallMuted,
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _end(BuildContext context) async {
    final sure = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('End the event for everyone?'),
        content: const Text(
          'Names and the text of all reports are deleted. This can’t be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Keep it running'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Hue.chilli),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('End event'),
          ),
        ],
      ),
    );
    if (sure != true || !context.mounted) return;
    await attempt(context, () => client.organiser.end(token));
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 20,
      runSpacing: 12,
      crossAxisAlignment: WrapCrossAlignment.center,
      alignment: WrapAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(view.room.name, style: Type.title.copyWith(fontSize: 28)),
            Text(
              view.room.isPractice
                  ? 'Practice event. Everyone here is simulated unless they '
                        'join with the code.'
                  : '${view.people.length} '
                        '${view.people.length == 1 ? 'person' : 'people'} here '
                        'now',
              style: Type.smallMuted,
            ),
          ],
        ),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            FilledButton(
              onPressed: () => _showCode(context),
              child: Text.rich(
                TextSpan(
                  text: 'Join code  ',
                  children: [
                    TextSpan(
                      text: view.room.code,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            OutlinedButton(
              onPressed: () => _end(context),
              child: const Text('End event'),
            ),
          ],
        ),
      ],
    );
  }
}

class _Decision extends StatelessWidget {
  const _Decision({super.key, required this.approval, required this.token});

  final Approval approval;
  final String token;

  Future<void> _decide(BuildContext context, bool approve) => attempt(
    context,
    () => client.organiser.decide(
      token,
      approvalId: approval.id!,
      approve: approve,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final emergency = approval.kind == ApprovalKind.emergency;
    final (yes, no) = switch (approval.kind) {
      ApprovalKind.emergency => ('I’m calling 112', 'Not needed'),
      ApprovalKind.announceAll => ('Send to everyone', 'Don’t send'),
      ApprovalKind.decision => ('Yes', 'No'),
    };
    return Semantics(
      liveRegion: true,
      child: Panel(
        color: emergency ? Hue.chilliSoft : Hue.marigoldSoft,
        border: emergency ? Hue.chilli : Hue.marigold,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(approval.title, style: Type.heading),
            const SizedBox(height: 4),
            if (approval.message != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text('“${approval.message}”', style: Type.strong),
              ),
            Text(approval.detail, style: Type.small),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: BusyButton(
                    label: yes,
                    style: emergency
                        ? FilledButton.styleFrom(backgroundColor: Hue.chilli)
                        : null,
                    onPressed: () => _decide(context, true),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: BusyButton(
                    label: no,
                    outlined: true,
                    onPressed: () => _decide(context, false),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PracticeBar extends StatelessWidget {
  const _PracticeBar({required this.token});

  final String token;

  static const _situations = {
    'fainted': 'Someone faints',
    'spill': 'Water on the floor',
    'lost_child': 'Lost child',
    'false_alarm': 'False alarm',
  };

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 10,
    runSpacing: 10,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      Text('Make something happen:', style: Type.strong),
      for (final s in _situations.entries)
        BusyButton(
          label: s.value,
          outlined: true,
          style: OutlinedButton.styleFrom(minimumSize: const Size(48, 44)),
          onPressed: () =>
              attempt(context, () => client.organiser.practise(token, s.key)),
        ),
    ],
  );
}

class _AgentPanel extends StatelessWidget {
  const _AgentPanel({required this.view, required this.token});

  final RoomView view;
  final String token;

  @override
  Widget build(BuildContext context) {
    final paused = view.room.status == RoomStatus.paused;
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Agent', style: Type.heading),
                    Text(
                      paused
                          ? 'Paused. Reports still come in.'
                          : view.agentIsWorking
                          ? 'Deciding what to do… (${view.agentName})'
                          : 'Watching (${view.agentName})',
                      style: Type.smallMuted,
                    ),
                  ],
                ),
              ),
              BusyButton(
                label: paused ? 'Resume' : 'Pause',
                outlined: true,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(48, 44),
                ),
                onPressed: () => attempt(
                  context,
                  () => client.organiser.setPaused(token, paused: !paused),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Timeline(steps: view.steps),
        ],
      ),
    );
  }
}

class _Incidents extends StatelessWidget {
  const _Incidents({required this.view, required this.token});

  final RoomView view;
  final String token;

  @override
  Widget build(BuildContext context) {
    final open = view.incidents
        .where((i) => i.status == IncidentStatus.open)
        .toList();
    final done = view.incidents
        .where((i) => i.status == IncidentStatus.resolved)
        .toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          open.isEmpty ? 'No open problems' : 'Open problems',
          style: Type.heading,
        ),
        const SizedBox(height: 10),
        if (open.isEmpty)
          Text(
            view.room.isPractice
                ? 'Use a button above to see what the agent does.'
                : 'Show the join code so guests can report problems.',
            style: Type.smallMuted,
          ),
        for (final i in open)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _IncidentCard(incident: i, view: view, token: token),
          ),
        if (done.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text('Sorted', style: Type.heading),
          const SizedBox(height: 6),
          for (final i in done)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(i.title, style: Type.strong),
                  Text(view.statusLines[i.id] ?? '', style: Type.smallMuted),
                ],
              ),
            ),
        ],
      ],
    );
  }
}

class _IncidentCard extends StatelessWidget {
  const _IncidentCard({
    required this.incident,
    required this.view,
    required this.token,
  });

  final Incident incident;
  final RoomView view;
  final String token;

  @override
  Widget build(BuildContext context) {
    final reports = view.reports.where((r) => r.incidentId == incident.id);
    final tasks = view.tasks.where((t) => t.incidentId == incident.id).toList()
      ..sort((a, b) => a.id!.compareTo(b.id!));
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(incident.title, style: Type.heading),
                    Text(view.statusLines[incident.id] ?? ''),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              _severity(incident.severity),
            ],
          ),
          for (final r in reports.take(3))
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text('“${r.text}”', style: Type.smallMuted),
            ),
          if (tasks.isNotEmpty) ...[
            const SizedBox(height: 10),
            for (final t in tasks)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  '${_name(t.participantId)} ${_status(t)}',
                  style: Type.small,
                ),
              ),
          ],
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => attempt(
                context,
                () => client.organiser.closeIncident(
                  token,
                  incidentId: incident.id!,
                ),
              ),
              child: const Text('Close it myself'),
            ),
          ),
        ],
      ),
    );
  }

  String _name(int id) =>
      view.people.where((p) => p.id == id).firstOrNull?.nickname ?? 'A helper';

  static String _status(HelpTask t) => switch (t.status) {
    TaskStatus.offered => 'was asked, no answer yet',
    TaskStatus.accepted =>
      t.needsBackup ? 'is there and needs more help' : 'is on the way',
    TaskStatus.declined => 'can’t make it',
    TaskStatus.expired => 'did not answer',
    TaskStatus.done => 'says it’s sorted',
    TaskStatus.cancelled => 'is no longer needed',
  };

  static Widget _severity(Severity s) {
    final (text, back, fore) = switch (s) {
      Severity.critical => ('Critical', Hue.chilli, Colors.white),
      Severity.high => ('High', Hue.marigold, Hue.ink),
      Severity.medium => ('Medium', Hue.marigoldSoft, Hue.marigoldInk),
      Severity.low => ('Low', Hue.paper, Hue.muted),
    };
    return Container(
      padding: const EdgeInsets.fromLTRB(9, 4, 9, 3),
      decoration: BoxDecoration(
        color: back,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: Type.small.copyWith(color: fore, fontWeight: FontWeight.w600),
      ),
    );
  }
}
