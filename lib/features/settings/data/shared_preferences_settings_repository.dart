import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/app_settings.dart';
import '../domain/settings_repository.dart';

class SharedPreferencesSettingsRepository implements SettingsRepository {
  const SharedPreferencesSettingsRepository(this._preferences);

  static const String _storageKey = 'every_todo.settings.v1';

  final SharedPreferences _preferences;

  @override
  Future<AppSettings?> load() async {
    final raw = _preferences.getString(_storageKey);
    if (raw == null) return null;

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return null;
      return AppSettings.fromJson(Map<String, dynamic>.from(decoded));
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> save(AppSettings settings) async {
    final payload = jsonEncode(settings.toJson());
    final didWrite = await _preferences.setString(_storageKey, payload);
    if (!didWrite || _preferences.getString(_storageKey) != payload) {
      throw StateError('Could not persist application settings.');
    }
  }
}
