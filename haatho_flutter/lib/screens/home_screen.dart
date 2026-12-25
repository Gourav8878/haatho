import '../client.dart';
import '../room_controller.dart';
import '../sessions.dart';
import '../ui.dart';
import '../widgets/common.dart';
import '../widgets/story_field.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, box) {
          final wide = box.maxWidth >= 920;
          final actions = const _Actions();
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: wide ? 48 : 20,
              vertical: wide ? 40 : 24,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: wide ? 1120 : 520,
                  minHeight: wide ? box.maxHeight - 80 : 0,
                ),
                child: wide
                    ? Row(
                        children: [
                          SizedBox(width: 400, child: actions),
                          const SizedBox(width: 64),
                          const Expanded(child: StoryField()),
                        ],
                      )
                    : Column(
                        children: [
                          actions,
                          const SizedBox(height: 28),
                          const StoryField(),
                        ],
                      ),
              ),
            ),
          );
        },
      ),
    ),
  );
}

class _Actions extends StatefulWidget {
  const _Actions();

  @override
  State<_Actions> createState() => _ActionsState();
}

class _ActionsState extends State<_Actions> {
  final _code = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _join() async {
    final code = _code.text.trim().toUpperCase();
    if (code.isEmpty) {
      setState(() => _error = 'Enter the code shown at the event.');
      return;
    }
    try {
      await client.event.preview(code);
    } catch (error) {
      if (mounted) setState(() => _error = friendlyError(error));
      return;
    }
    if (mounted) await Navigator.of(context).pushNamed('/join/$code');
  }

  Future<void> _practice() async {
    await attempt(context, () async {
      final host = await client.event.create(
        name: 'Practice fest',
        zones: const [],
        practice: true,
      );
      await Sessions.save(host);
      if (mounted) await Navigator.of(context).pushNamed('/run/${host.code}');
    });
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisSize: MainAxisSize.min,
    children: [
      Text('Haatho', style: Type.display.copyWith(fontSize: 56)),
      const SizedBox(height: 10),
      Text(
        'When something goes wrong at an event, the people nearby can help. '
        'Haatho’s agent finds them.',
        style: Type.base.copyWith(fontSize: 19, height: 1.35),
      ),
      const SizedBox(height: 28),
      TextField(
        controller: _code,
        textCapitalization: TextCapitalization.characters,
        autocorrect: false,
        maxLength: 5,
        style: Type.title.copyWith(letterSpacing: 6),
        decoration: InputDecoration(
          labelText: 'Event code',
          counterText: '',
          errorText: _error,
        ),
        onChanged: (_) {
          if (_error != null) setState(() => _error = null);
        },
        onSubmitted: (_) => _join(),
      ),
      const SizedBox(height: 10),
      BusyButton(label: 'Join event', onPressed: _join),
      const SizedBox(height: 28),
      const Divider(color: Hue.line, height: 1),
      const SizedBox(height: 24),
      BusyButton(
        label: 'Try it with a practice crowd',
        outlined: true,
        onPressed: _practice,
      ),
      const SizedBox(height: 6),
      Text(
        'No phones needed. Simulated guests report, answer and help.',
        style: Type.smallMuted,
      ),
      const SizedBox(height: 14),
      Align(
        alignment: Alignment.centerLeft,
        child: TextButton(
          onPressed: () => Navigator.of(context).pushNamed('/new'),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 2),
          ),
          child: const Text('Organise a real event'),
        ),
      ),
    ],
  );
}
