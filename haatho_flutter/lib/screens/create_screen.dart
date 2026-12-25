import '../client.dart';
import '../room_controller.dart';
import '../sessions.dart';
import '../ui.dart';
import '../widgets/common.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final _name = TextEditingController();
  final _zone = TextEditingController();
  final _zoneFocus = FocusNode();
  final _zones = <String>['Main stage', 'Food court', 'Entrance'];
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _zone.dispose();
    _zoneFocus.dispose();
    super.dispose();
  }

  void _addZone() {
    final zone = _zone.text.trim();
    if (zone.isEmpty) return;
    final isNew = !_zones.any((z) => z.toLowerCase() == zone.toLowerCase());
    setState(() {
      if (isNew && _zones.length < 12) _zones.add(zone);
      _zone.clear();
    });
    _zoneFocus.requestFocus();
  }

  Future<void> _create() async {
    _addZone();
    if (_name.text.trim().isEmpty) {
      setState(() => _error = 'Give the event a name.');
      return;
    }
    await attempt(context, () async {
      final host = await client.event.create(
        name: _name.text,
        zones: _zones,
        practice: false,
      );
      await Sessions.save(host);
      if (mounted) {
        await Navigator.of(context).pushReplacementNamed('/run/${host.code}');
      }
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      backgroundColor: Hue.paper,
      surfaceTintColor: Colors.transparent,
    ),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
        child: NarrowPage(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Organise an event', style: Type.title),
              const SizedBox(height: 20),
              TextField(
                controller: _name,
                maxLength: 60,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: 'Event name',
                  counterText: '',
                  errorText: _error,
                ),
                onChanged: (_) {
                  if (_error != null) setState(() => _error = null);
                },
              ),
              const SizedBox(height: 26),
              Text('Areas', style: Type.heading),
              const SizedBox(height: 2),
              Text(
                'Guests pick the area they are in, so the agent knows who is '
                'close.',
                style: Type.smallMuted,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final z in _zones)
                    InputChip(
                      label: Text(z),
                      labelStyle: Type.small.copyWith(fontSize: 15),
                      onDeleted: () => setState(() => _zones.remove(z)),
                      deleteButtonTooltipMessage: 'Remove $z',
                      deleteIconColor: Hue.muted,
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _zone,
                      focusNode: _zoneFocus,
                      maxLength: 30,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        labelText: 'Add an area',
                        counterText: '',
                      ),
                      onSubmitted: (_) => _addZone(),
                    ),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton(onPressed: _addZone, child: const Text('Add')),
                ],
              ),
              const SizedBox(height: 32),
              BusyButton(label: 'Start event', onPressed: _create),
            ],
          ),
        ),
      ),
    ),
  );
}
