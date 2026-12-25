import 'package:haatho_client/haatho_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Remembers which events this phone is part of, so a refresh or a restart
/// brings people straight back in. The organiser and guest sessions are kept
/// apart, which also lets one laptop show both for a demo.
class Sessions {
  /// Used when the browser refuses to store anything, as in some private modes.
  /// The session then lasts until the page is closed.
  static final _unsaved = <String, String>{};

  static String _key(ParticipantRole role, String code) =>
      'haatho/${role.name}/$code';

  static Future<void> save(JoinResult joined) async {
    final key = _key(joined.role, joined.code);
    _unsaved[key] = joined.token;
    await _tryStore((prefs) => prefs.setString(key, joined.token));
  }

  static Future<String?> find(ParticipantRole role, String code) async {
    final key = _key(role, code);
    return _unsaved[key] ??
        await _tryStore((prefs) async => prefs.getString(key));
  }

  static Future<void> forget(ParticipantRole role, String code) async {
    final key = _key(role, code);
    _unsaved.remove(key);
    await _tryStore((prefs) => prefs.remove(key));
  }

  static Future<T?> _tryStore<T>(
    Future<T?> Function(SharedPreferences) action,
  ) async {
    try {
      return await action(await SharedPreferences.getInstance());
    } catch (_) {
      return null;
    }
  }
}
