import 'dart:async';
import 'dart:math';

import 'package:haatho_client/haatho_client.dart';

import 'client.dart';
import 'ui.dart';

/// Keeps one live connection to the event and holds the latest view of it.
class RoomController extends ChangeNotifier {
  RoomController(this.token) {
    _connect();
  }

  final String token;

  RoomView? view;

  /// The connection dropped and is being restored. The last view stays up.
  bool isReconnecting = false;

  /// Set when the event or this session is gone for good.
  String? goneMessage;

  StreamSubscription<RoomView>? _subscription;
  Timer? _retry;
  int _failures = 0;
  bool _disposed = false;

  /// Server clock minus phone clock.
  Duration _clockOffset = Duration.zero;

  DateTime get serverNow => DateTime.now().toUtc().add(_clockOffset);

  void _connect() {
    _subscription = client.event
        .watch(token)
        .listen(
          (next) {
            _failures = 0;
            isReconnecting = false;
            _clockOffset = next.serverTime.toUtc().difference(
              DateTime.now().toUtc(),
            );
            view = next;
            notifyListeners();
          },
          onError: (Object error) {
            if (error is RoomException && error.signedOut) {
              goneMessage = error.message;
              notifyListeners();
              return;
            }
            _scheduleRetry();
          },
          onDone: _scheduleRetry,
          cancelOnError: true,
        );
  }

  void _scheduleRetry() {
    if (_disposed || goneMessage != null) return;
    if (view?.room.status == RoomStatus.ended) return;
    if (_retry?.isActive ?? false) return;
    isReconnecting = true;
    notifyListeners();
    final seconds = min(1 << _failures, 10);
    _failures++;
    _retry = Timer(Duration(seconds: seconds), _connect);
  }

  @override
  void dispose() {
    _disposed = true;
    _retry?.cancel();
    _subscription?.cancel();
    super.dispose();
  }
}

/// Runs a server call and turns a failure into a sentence for the user.
/// Returns true when it worked.
Future<bool> attempt(
  BuildContext context,
  Future<void> Function() action,
) async {
  final messenger = ScaffoldMessenger.of(context);
  try {
    await action();
    return true;
  } catch (error) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(friendlyError(error))));
    return false;
  }
}

String friendlyError(Object error) => error is RoomException
    ? error.message
    : 'No connection to the event. Check your internet and try again.';
