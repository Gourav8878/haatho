import 'dart:async';

import 'package:flutter/services.dart';
import 'package:haatho_client/haatho_client.dart';
import 'package:url_launcher/url_launcher.dart';

import '../client.dart';
import '../room_controller.dart';
import '../ui.dart';
import '../widgets/common.dart';
import '../widgets/crowd_field.dart';
import '../widgets/timeline.dart';

/// A guest's phone. Whatever the agent is asking this person comes first.
class GuestView extends StatefulWidget {
  const GuestView({
    super.key,
    required this.controller,
    required this.view,
    required this.onLeft,
  });

  final RoomController controller;
  final RoomView view;
  final VoidCallback onLeft;

  @override
  State<GuestView> createState() => _GuestViewState();
}

class _GuestViewState extends State<GuestView> {
  RoomView get view => widget.view;
  String get _token => widget.controller.token;

  /// Buzz once for every new request.
  final _buzzed = <String>{};

  @override
  void initState() {
    super.initState();
    _buzz();
  }

  @override
  void didUpdateWidget(GuestView old) {
    super.didUpdateWidget(old);
    _buzz();
  }

  void _buzz() {
    final asks = {
      for (final t in view.tasks)
        if (t.status == TaskStatus.offered) 'task${t.id}',
      for (final c in view.checks)
        if (c.isOpen && !view.answeredCheckIds.contains(c.id)) 'check${c.id}',
    };
    if (asks.difference(_buzzed).isEmpty) return;
    _buzzed.addAll(asks);
    unawaited(HapticFeedback.vibrate());
  }

  Future<void> _pickZone() async {
    final zone = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Where are you now?', style: Type.heading),
              const SizedBox(height: 14),
              ChoiceRow(
                options: view.room.zones,
                selected: view.me.zone,
                onSelected: (z) => Navigator.of(context).pop(z),
                label: (z) => z,
              ),
            ],
          ),
        ),
      ),
    );
    if (zone == null || zone == view.me.zone || !mounted) return;
    await attempt(context, () => client.event.moveTo(_token, zone));
  }

  Future<void> _report() async {
    final receipt = await showModalBottomSheet<ReportReceipt>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _ReportSheet(
        token: _token,
        zones: view.room.zones,
        zone: view.me.zone,
      ),
    );
    if (receipt == null || !mounted) return;
    if (receipt.looksUrgent) {
      await showDialog<void>(context: context, builder: (_) => _Emergency());
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sent. The agent is on it.')),
      );
    }
  }

  Future<void> _leave() async {
    final sure = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Leave this event?'),
        content: const Text('Your name and your reports are deleted.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Stay'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Leave'),
          ),
        ],
      ),
    );
    if (sure != true || !mounted) return;
    if (await attempt(context, () => client.event.leave(_token))) {
      widget.onLeft();
    }
  }

  @override
  Widget build(BuildContext context) {
    final ask = _currentAsk();
    final news = view.announcements
        .where(
          (a) =>
              widget.controller.serverNow.difference(a.createdAt).inMinutes <
              10,
        )
        .firstOrNull;
    final open = view.incidents.where((i) => i.status == IncidentStatus.open);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: NarrowPage(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _header(),
                const SizedBox(height: 12),
                AnimatedSize(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOut,
                  alignment: Alignment.topCenter,
                  child: ask == null
                      ? const SizedBox(width: double.infinity)
                      : Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: ask,
                        ),
                ),
                if (news != null) ...[
                  Panel(
                    color: Hue.leafSoft,
                    border: const Color(0xFFB9DBC6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          news.zone == null
                              ? 'For everyone'
                              : 'For people at ${news.zone}',
                          style: Type.smallMuted,
                        ),
                        const SizedBox(height: 2),
                        Text(news.text, style: Type.heading),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                CrowdPanel(view: view, cellHeight: 112),
                const SizedBox(height: 22),
                Text(
                  open.isEmpty ? 'No open problems' : 'Being handled now',
                  style: Type.heading,
                ),
                const SizedBox(height: 4),
                if (open.isEmpty)
                  Text(
                    'If you see something wrong, report it. People near it '
                    'can help.',
                    style: Type.smallMuted,
                  ),
                for (final i in open) _incident(i),
                const SizedBox(height: 20),
                _HelperCard(view: view, token: _token),
                const SizedBox(height: 24),
                Text('What the agent did', style: Type.heading),
                const SizedBox(height: 12),
                Timeline(steps: view.steps, limit: 8),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Material(
        color: Hue.paper,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
            child: NarrowPage(
              child: SizedBox(
                width: double.infinity,
                height: 54,
                child: FilledButton(
                  onPressed: _report,
                  child: const Text('Report a problem'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _header() => Row(
    children: [
      Expanded(
        child: Text(
          view.room.name,
          style: Type.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      const SizedBox(width: 8),
      OutlinedButton(
        onPressed: _pickZone,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 44),
          padding: const EdgeInsets.only(left: 14, right: 8),
        ),
        child: Row(
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 130),
              child: Text(
                view.me.zone,
                semanticsLabel: 'You are at ${view.me.zone}. Change',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Icon(Icons.expand_more, size: 20, color: Hue.muted),
          ],
        ),
      ),
      PopupMenuButton<void>(
        tooltip: 'More',
        iconColor: Hue.muted,
        itemBuilder: (_) => [
          PopupMenuItem(
            onTap: _leave,
            child: Text('Leave event', style: Type.base),
          ),
        ],
      ),
    ],
  );

  Widget _incident(Incident i) => Padding(
    padding: const EdgeInsets.only(top: 10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(i.title, style: Type.strong),
        Text(view.statusLines[i.id] ?? '', style: Type.smallMuted),
      ],
    ),
  );

  /// One request at a time: a job in progress, then an offer, then a question.
  Widget? _currentAsk() {
    final job = view.tasks
        .where((t) => t.status == TaskStatus.accepted)
        .firstOrNull;
    if (job != null) return _Job(task: job, view: view, token: _token);

    final offer = view.tasks
        .where((t) => t.status == TaskStatus.offered)
        .lastOrNull;
    if (offer != null) {
      return _Offer(
        key: ValueKey('offer${offer.id}'),
        task: offer,
        view: view,
        controller: widget.controller,
      );
    }
    final open = view.checks.where((c) => c.isOpen);
    final unanswered = open
        .where((c) => !view.answeredCheckIds.contains(c.id))
        .firstOrNull;
    if (unanswered != null) {
      return _Question(
        key: ValueKey('check${unanswered.id}'),
        check: unanswered,
        controller: widget.controller,
      );
    }
    final answered = open.firstOrNull;
    if (answered != null) return _Tally(check: answered);

    final called = view.tasks
        .where((t) => t.status == TaskStatus.cancelled)
        .lastOrNull;
    if (called == null) return null;
    final incident = view.incidents
        .where((i) => i.id == called.incidentId)
        .firstOrNull;
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('You’re no longer needed, thank you', style: Type.heading),
          if (incident != null)
            Text('${incident.title} is sorted.', style: Type.smallMuted),
        ],
      ),
    );
  }
}

class _AskPanel extends StatelessWidget {
  const _AskPanel({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Panel(
      color: Hue.marigoldSoft,
      border: Hue.marigold,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    ),
  );
}

class _Question extends StatelessWidget {
  const _Question({super.key, required this.check, required this.controller});

  final CrowdCheck check;
  final RoomController controller;

  Future<void> _answer(BuildContext context, CheckAnswer answer) => attempt(
    context,
    () => client.crowd.answer(
      controller.token,
      checkId: check.id!,
      answer: answer,
    ),
  );

  @override
  Widget build(BuildContext context) => _AskPanel(
    children: [
      Text(
        'You and ${check.askedIds.length - 1} others are being asked',
        style: Type.small.copyWith(color: Hue.marigoldInk),
      ),
      const SizedBox(height: 4),
      Text(check.question, style: Type.title.copyWith(fontSize: 22)),
      const SizedBox(height: 16),
      Row(
        children: [
          Expanded(
            child: BusyButton(
              label: 'Yes',
              onPressed: () => _answer(context, CheckAnswer.yes),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: BusyButton(
              label: 'No',
              outlined: true,
              onPressed: () => _answer(context, CheckAnswer.no),
            ),
          ),
        ],
      ),
      const SizedBox(height: 4),
      TextButton(
        onPressed: () => _answer(context, CheckAnswer.unsure),
        child: const Text('I can’t tell from here'),
      ),
      const SizedBox(height: 4),
      Countdown(
        until: check.closesAt,
        total: check.closesAt.difference(check.createdAt),
        now: () => controller.serverNow,
      ),
    ],
  );
}

class _Tally extends StatelessWidget {
  const _Tally({required this.check});

  final CrowdCheck check;

  @override
  Widget build(BuildContext context) {
    final got = check.yes + check.no + check.unsure;
    return _AskPanel(
      children: [
        Text(check.question, style: Type.heading),
        const SizedBox(height: 6),
        Text(
          '${check.yes} yes, ${check.no} no. '
          '$got of ${check.askedIds.length} answered.',
        ),
      ],
    );
  }
}

class _Offer extends StatelessWidget {
  const _Offer({
    super.key,
    required this.task,
    required this.view,
    required this.controller,
  });

  final HelpTask task;
  final RoomView view;
  final RoomController controller;

  Future<void> _respond(BuildContext context, bool accept) => attempt(
    context,
    () => client.crowd.respondToTask(
      controller.token,
      taskId: task.id!,
      accept: accept,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final incident = view.incidents
        .where((i) => i.id == task.incidentId)
        .firstOrNull;
    return _AskPanel(
      children: [
        Text(
          'Can you help?',
          style: Type.small.copyWith(color: Hue.marigoldInk),
        ),
        const SizedBox(height: 4),
        Text(
          incident?.title ?? 'Someone needs help',
          style: Type.title.copyWith(fontSize: 22),
        ),
        const SizedBox(height: 6),
        Text(task.instruction),
        const SizedBox(height: 16),
        BusyButton(
          label: 'I’m going',
          onPressed: () => _respond(context, true),
        ),
        const SizedBox(height: 8),
        BusyButton(
          label: 'I can’t',
          outlined: true,
          onPressed: () => _respond(context, false),
        ),
        const SizedBox(height: 14),
        Countdown(
          until: task.respondBy,
          total: task.respondBy.difference(task.createdAt),
          now: () => controller.serverNow,
        ),
      ],
    );
  }
}

class _Job extends StatelessWidget {
  const _Job({required this.task, required this.view, required this.token});

  final HelpTask task;
  final RoomView view;
  final String token;

  Future<void> _finish(BuildContext context, {required bool backup}) => attempt(
    context,
    () => client.crowd.finishTask(
      token,
      taskId: task.id!,
      needsBackup: backup,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final incident = view.incidents
        .where((i) => i.id == task.incidentId)
        .firstOrNull;
    return Panel(
      color: Hue.leaf,
      border: Hue.leaf,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'You’re helping',
            style: Type.small.copyWith(color: const Color(0xFFCDE9D8)),
          ),
          const SizedBox(height: 4),
          Text(
            incident?.title ?? '',
            style: Type.title.copyWith(fontSize: 22, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(
            task.instruction,
            style: Type.base.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 16),
          BusyButton(
            label: 'It’s sorted',
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Hue.leaf,
            ),
            onPressed: () => _finish(context, backup: false),
          ),
          const SizedBox(height: 8),
          if (task.needsBackup)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                'The agent is looking for someone to join you.',
                textAlign: TextAlign.center,
                style: Type.base.copyWith(color: Colors.white),
              ),
            )
          else
            BusyButton(
              label: 'I need more help',
              outlined: true,
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.transparent,
                foregroundColor: Colors.white,
                side: const BorderSide(color: Color(0xFF9CCBB0)),
              ),
              onPressed: () => _finish(context, backup: true),
            ),
        ],
      ),
    );
  }
}

class _HelperCard extends StatelessWidget {
  const _HelperCard({required this.view, required this.token});

  final RoomView view;
  final String token;

  static const _skills = [
    'First aid',
    'Crowd control',
    'Lifting',
    'Electrical',
    'Languages',
  ];

  Future<void> _set(BuildContext context, bool helper, List<String> skills) =>
      attempt(
        context,
        () => client.event.setHelper(token, isHelper: helper, skills: skills),
      );

  @override
  Widget build(BuildContext context) {
    final me = view.me;
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MergeSemantics(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('I can help', style: Type.strong),
                      Text(
                        'You can always say no. Keep this page open.',
                        style: Type.smallMuted,
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: me.isHelper,
                  activeTrackColor: Hue.leaf,
                  onChanged: (on) => _set(context, on, me.skills),
                ),
              ],
            ),
          ),
          if (me.isHelper) ...[
            const SizedBox(height: 14),
            Text('What are you good at?', style: Type.small),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final skill in _skills)
                  FilterChip(
                    label: Text(skill),
                    labelStyle: Type.small.copyWith(
                      color: me.skills.contains(skill) ? Colors.white : Hue.ink,
                    ),
                    selected: me.skills.contains(skill),
                    onSelected: (on) => _set(context, true, [
                      for (final s in me.skills)
                        if (s != skill) s,
                      if (on) skill,
                    ]),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ReportSheet extends StatefulWidget {
  const _ReportSheet({
    required this.token,
    required this.zones,
    required this.zone,
  });

  final String token;
  final List<String> zones;
  final String zone;

  @override
  State<_ReportSheet> createState() => _ReportSheetState();
}

class _ReportSheetState extends State<_ReportSheet> {
  final _text = TextEditingController();
  late String _zone = widget.zone;
  String? _error;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_text.text.trim().length < 3) {
      setState(() => _error = 'Say what is wrong in a few words.');
      return;
    }
    try {
      final receipt = await client.crowd.report(
        widget.token,
        zone: _zone,
        text: _text.text,
      );
      if (mounted) Navigator.of(context).pop(receipt);
    } catch (error) {
      if (mounted) setState(() => _error = friendlyError(error));
    }
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    child: SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        22,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: NarrowPage(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('What’s wrong?', style: Type.title),
            const SizedBox(height: 14),
            TextField(
              controller: _text,
              autofocus: true,
              minLines: 2,
              maxLines: 4,
              maxLength: 300,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText:
                    'For example: water on the floor near the juice stall',
                hintMaxLines: 2,
                counterText: '',
                errorText: _error,
                helperText: 'English, Hindi, Punjabi or a mix is fine.',
                helperStyle: Type.smallMuted,
              ),
              onChanged: (_) {
                if (_error != null) setState(() => _error = null);
              },
            ),
            const SizedBox(height: 18),
            Text('Where?', style: Type.strong),
            const SizedBox(height: 8),
            ChoiceRow(
              options: widget.zones,
              selected: _zone,
              onSelected: (z) => setState(() => _zone = z),
              label: (z) => z,
            ),
            const SizedBox(height: 22),
            BusyButton(label: 'Send report', onPressed: _send),
          ],
        ),
      ),
    ),
  );
}

/// Shown by fixed rules the moment a report mentions danger to life.
class _Emergency extends StatelessWidget {
  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Is someone’s life in danger?'),
    content: const Text(
      'Call 112 now. Helpers are also being asked to come, but do not wait for '
      'them.',
    ),
    actionsOverflowButtonSpacing: 8,
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('No, just send helpers'),
      ),
      FilledButton(
        style: FilledButton.styleFrom(backgroundColor: Hue.chilli),
        onPressed: () => launchUrl(Uri.parse('tel:112')),
        child: const Text('Call 112'),
      ),
    ],
  );
}
