import 'package:haatho_client/haatho_client.dart';

import '../ui.dart';

/// What people did and what the agent did about it, newest first.
class Timeline extends StatelessWidget {
  const Timeline({super.key, required this.steps, this.limit});

  final List<AgentStep> steps;
  final int? limit;

  @override
  Widget build(BuildContext context) {
    // Waiting only matters while it is the latest thing.
    final newest = steps.reversed.indexed
        .where((e) => e.$1 == 0 || e.$2.kind != StepKind.waiting)
        .map((e) => e.$2)
        .take(limit ?? steps.length)
        .toList();
    if (newest.isEmpty) {
      return Text(
        'Nothing yet. The agent starts as soon as someone reports a problem.',
        style: Type.smallMuted,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, step) in newest.indexed)
          _Entry(
            key: ValueKey(step.id),
            step: step,
            isLast: i == newest.length - 1,
          ),
      ],
    );
  }
}

class _Entry extends StatelessWidget {
  const _Entry({super.key, required this.step, required this.isLast});

  final AgentStep step;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final byAgent = step.kind != StepKind.event;
    final time = TimeOfDay.fromDateTime(step.createdAt.toLocal());
    final clock =
        '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}';
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 18,
            child: Column(
              children: [
                const SizedBox(height: 5),
                _marker(),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1.5,
                      margin: const EdgeInsets.only(top: 4),
                      color: Hue.line,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    step.text,
                    style: Type.small.copyWith(
                      fontSize: 15,
                      height: 1.3,
                      fontWeight: step.kind == StepKind.action
                          ? FontWeight.w600
                          : FontWeight.w400,
                      color: switch (step.kind) {
                        StepKind.waiting => Hue.muted,
                        StepKind.fault || StepKind.blocked => Hue.chilli,
                        _ => Hue.ink,
                      },
                    ),
                  ),
                  if (step.why != null) Text(step.why!, style: Type.smallMuted),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            clock,
            semanticsLabel: '${byAgent ? 'Agent' : 'People'}, at $clock',
            style: Type.smallMuted.copyWith(
              fontSize: 13,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }

  /// Filled marigold for the agent, hollow green for people.
  Widget _marker() {
    final (fill, ring) = switch (step.kind) {
      StepKind.event => (Hue.card, Hue.leaf),
      StepKind.action => (Hue.marigold, Hue.marigold),
      StepKind.waiting => (Hue.card, Hue.marigold),
      StepKind.blocked || StepKind.fault => (Hue.chilli, Hue.chilli),
    };
    return Container(
      width: 11,
      height: 11,
      decoration: BoxDecoration(
        color: fill,
        shape: BoxShape.circle,
        border: Border.all(color: ring, width: 2),
      ),
    );
  }
}
