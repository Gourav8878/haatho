import 'package:haatho_client/haatho_client.dart';

import 'client.dart';
import 'screens/create_screen.dart';
import 'screens/home_screen.dart';
import 'screens/join_screen.dart';
import 'screens/room_screen.dart';
import 'ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const HaathoApp());
}

class HaathoApp extends StatelessWidget {
  const HaathoApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Haatho',
    debugShowCheckedModeBanner: false,
    theme: buildTheme(),
    onGenerateRoute: _route,
    // Opening a link lands on exactly that page, without pages stacked below.
    onGenerateInitialRoutes: (name) => [_route(RouteSettings(name: name))],
  );

  /// `/`, `/new`, `/join/CODE`, `/in/CODE` for guests, `/run/CODE` for the
  /// organiser.
  static Route<void> _route(RouteSettings settings) {
    final parts = Uri.parse(settings.name ?? '/').pathSegments;
    final code = parts.length > 1 ? parts[1].toUpperCase() : null;
    final page = switch (parts.firstOrNull) {
      'new' => const CreateScreen(),
      'join' when code != null => JoinScreen(code: code),
      'in' when code != null => RoomScreen(
        code: code,
        role: ParticipantRole.guest,
      ),
      'run' when code != null => RoomScreen(
        code: code,
        role: ParticipantRole.host,
      ),
      _ => const HomeScreen(),
    };
    return MaterialPageRoute(settings: settings, builder: (_) => page);
  }
}
