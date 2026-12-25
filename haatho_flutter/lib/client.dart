import 'package:haatho_client/haatho_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

/// The generated client. The server address comes from `assets/config.json`,
/// which the server fills in by itself for the web app. For a phone build, set
/// `apiUrl` in that file or pass `--dart-define=SERVER_URL=https://...`.
late final Client client;

/// Kept for building the join link on phones.
late final String apiUrl;

Future<void> initializeClient() async {
  // A relative address in the config means "same site as this page".
  apiUrl = Uri.base.resolve(await getServerUrl()).toString();
  client = Client(
    apiUrl,
    // On the free plan the server sleeps when nobody is connected and takes a
    // few seconds to wake up. The defaults are too short for that.
    streamingConnectionTimeout: const Duration(seconds: 25),
    connectionTimeout: const Duration(seconds: 35),
  )..connectivityMonitor = FlutterConnectivityMonitor();
}
