import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Saves read flags on the device so they survive an app restart.
class NoticeLocalDataSource {
  NoticeLocalDataSource(this._prefs);

  static const _key = 'notice_read_state';

  final SharedPreferences _prefs;

  Map<String, bool> readState() {
    final raw = _prefs.getString(_key);
    if (raw == null) return {};
    return (jsonDecode(raw) as Map<String, dynamic>).cast<String, bool>();
  }

  Future<void> setRead(Iterable<String> ids, {required bool isRead}) {
    final state = readState();
    for (final id in ids) {
      state[id] = isRead;
    }
    return _prefs.setString(_key, jsonEncode(state));
  }
}
