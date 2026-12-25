import 'package:haatho_client/haatho_client.dart';

import '../room_controller.dart';
import '../sessions.dart';
import '../ui.dart';
import '../widgets/common.dart';
import 'ended_view.dart';
import 'guest_view.dart';
import 'host_view.dart';

/// Opens the saved session for an event and shows the right side of it.
class RoomScreen extends StatefulWidget {
  const RoomScreen({super.key, required this.code, required this.role});

  final String code;
  final ParticipantRole role;

  @override
  State<RoomScreen> createState() => _RoomScreenState();
}

class _RoomScreenState extends State<RoomScreen> {
  RoomController? _controller;

  @override
  void initState() {
    super.initState();
    _open();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _open() async {
    final token = await Sessions.find(widget.role, widget.code);
    if (!mounted) return;
    if (token == null) {
      final guest = widget.role == ParticipantRole.guest;
      await Navigator.of(
        context,
      ).pushReplacementNamed(guest ? '/join/${widget.code}' : '/');
      return;
    }
    setState(() => _controller = RoomController(token));
  }

  Future<void> _exit() async {
    await Sessions.forget(widget.role, widget.code);
    if (mounted) {
      await Navigator.of(context).pushNamedAndRemoveUntil('/', (_) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (controller == null) return const Scaffold();
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final gone = controller.goneMessage;
        if (gone != null) return _message(gone);
        final view = controller.view;
        if (view == null) return _connecting(controller);
        if (view.room.status == RoomStatus.ended) {
          return EndedView(view: view, onDone: _exit);
        }
        return Column(
          children: [
            if (controller.isReconnecting)
              const Material(
                child: SafeArea(
                  bottom: false,
                  child: NoticeBar('Connection lost. Reconnecting…'),
                ),
              ),
            Expanded(
              child: widget.role == ParticipantRole.host
                  ? HostView(controller: controller, view: view)
                  : GuestView(
                      controller: controller,
                      view: view,
                      onLeft: _exit,
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _connecting(RoomController controller) => Scaffold(
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 18),
          Text(
            controller.isReconnecting
                ? 'Still trying to reach the event…'
                : 'Opening the event…',
            style: Type.smallMuted,
          ),
        ],
      ),
    ),
  );

  Widget _message(String text) => Scaffold(
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: NarrowPage(
          maxWidth: 380,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(text, style: Type.heading, textAlign: TextAlign.center),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _exit,
                child: const Text('Back to start'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
