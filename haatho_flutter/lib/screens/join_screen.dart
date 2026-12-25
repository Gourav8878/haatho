import 'package:haatho_client/haatho_client.dart';

import '../client.dart';
import '../room_controller.dart';
import '../sessions.dart';
import '../ui.dart';
import '../widgets/common.dart';

class JoinScreen extends StatefulWidget {
  const JoinScreen({super.key, required this.code});

  final String code;

  @override
  State<JoinScreen> createState() => _JoinScreenState();
}

class _JoinScreenState extends State<JoinScreen> {
  final _name = TextEditingController();
  RoomPreview? _event;
  String? _zone;
  String? _loadError;
  String? _nameError;
  bool _zoneMissing = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loadError = null);
    // Already joined on this phone: go straight back in.
    if (await Sessions.find(ParticipantRole.guest, widget.code) != null) {
      if (mounted) {
        await Navigator.of(context).pushReplacementNamed('/in/${widget.code}');
      }
      return;
    }
    try {
      final event = await client.event.preview(widget.code);
      if (mounted) setState(() => _event = event);
    } catch (error) {
      if (mounted) setState(() => _loadError = friendlyError(error));
    }
  }

  Future<void> _join() async {
    setState(() {
      _nameError = _name.text.trim().isEmpty ? 'Enter your first name.' : null;
      _zoneMissing = _zone == null;
    });
    if (_nameError != null || _zoneMissing) return;
    await attempt(context, () async {
      final joined = await client.event.join(
        code: widget.code,
        nickname: _name.text,
        zone: _zone!,
      );
      await Sessions.save(joined);
      if (mounted) {
        await Navigator.of(
          context,
        ).pushNamedAndRemoveUntil('/in/${joined.code}', (_) => false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final event = _event;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Hue.paper,
        surfaceTintColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
          child: NarrowPage(
            child: _loadError != null
                ? _failed()
                : event == null
                ? const Padding(
                    padding: EdgeInsets.only(top: 80),
                    child: Center(child: CircularProgressIndicator()),
                  )
                : _form(event),
          ),
        ),
      ),
    );
  }

  Widget _failed() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(_loadError!, style: Type.heading),
      const SizedBox(height: 20),
      BusyButton(label: 'Try again', onPressed: _load),
      const SizedBox(height: 8),
      TextButton(
        onPressed: () => Navigator.of(
          context,
        ).pushNamedAndRemoveUntil('/', (_) => false),
        child: const Text('Enter a different code'),
      ),
    ],
  );

  Widget _form(RoomPreview event) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text('Join ${event.name}', style: Type.title),
      const SizedBox(height: 22),
      TextField(
        controller: _name,
        maxLength: 24,
        textCapitalization: TextCapitalization.words,
        decoration: InputDecoration(
          labelText: 'Your first name',
          counterText: '',
          errorText: _nameError,
          helperText: 'Only the organiser sees it. Deleted after the event.',
          helperStyle: Type.smallMuted,
          helperMaxLines: 2,
        ),
      ),
      const SizedBox(height: 26),
      Text('Where are you?', style: Type.heading),
      const SizedBox(height: 10),
      ChoiceRow(
        options: event.zones,
        selected: _zone,
        onSelected: (z) => setState(() {
          _zone = z;
          _zoneMissing = false;
        }),
        label: (z) => z,
      ),
      if (_zoneMissing) ...[
        const SizedBox(height: 8),
        Text(
          'Choose the area you are in.',
          style: Type.small.copyWith(color: Hue.chilli),
        ),
      ],
      const SizedBox(height: 32),
      BusyButton(label: 'Join', onPressed: _join),
    ],
  );
}
