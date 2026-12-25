import 'package:haatho_client/haatho_client.dart';

import '../ui.dart';
import '../widgets/common.dart';

class EndedView extends StatelessWidget {
  const EndedView({super.key, required this.view, required this.onDone});

  final RoomView view;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final s = view.summary;
    final seconds = s.medianSecondsToHelp;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: NarrowPage(
              maxWidth: 420,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('${view.room.name} has ended', style: Type.title),
                  const SizedBox(height: 18),
                  Panel(
                    child: Column(
                      children: [
                        _row('People who took part', '${s.people}'),
                        _row('Problems reported', '${s.incidents}'),
                        _row('Sorted', '${s.resolved}'),
                        if (seconds != null)
                          _row(
                            'Typical time until a helper said yes',
                            seconds < 90
                                ? '$seconds s'
                                : '${(seconds / 60).round()} min',
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Names and the text of every report have been deleted.',
                    style: Type.smallMuted,
                  ),
                  const SizedBox(height: 24),
                  FilledButton(onPressed: onDone, child: const Text('Done')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(
      children: [
        Expanded(child: Text(label)),
        const SizedBox(width: 12),
        Text(value, style: Type.heading),
      ],
    ),
  );
}
