import 'package:shared_preferences/shared_preferences.dart';

/// Remembers which release's what's-new sheet this phone has shown.
class WhatsNewStore {
  static const _key = 'whats_new_seen';

  /// Bump with every release that has a what's-new sheet.
  static const release = 21;

  static Future<bool> isSeen() async => ((await SharedPreferences.getInstance()).getInt(_key) ?? 0) >= release;

  static Future<void> markSeen() async => (await SharedPreferences.getInstance()).setInt(_key, release);
}
