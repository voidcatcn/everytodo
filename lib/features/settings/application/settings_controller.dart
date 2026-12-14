import 'package:flutter/foundation.dart';

import '../domain/app_settings.dart';
import '../domain/settings_repository.dart';

class SettingsController extends ChangeNotifier {
  SettingsController(this._repository);

  final SettingsRepository _repository;

  AppSettings _settings = const AppSettings();
  bool _isReady = false;
  Object? _lastError;
  Future<void> _writeChain = Future<void>.value();

  AppSettings get settings => _settings;
  bool get isReady => _isReady;
  Object? get lastError => _lastError;

  Future<void> initialize() async {
    try {
      _settings = await _repository.load() ?? const AppSettings();
    } catch (error) {
      _lastError = error;
      _settings = const AppSettings();
    } finally {
      _isReady = true;
      notifyListeners();
    }
  }

  void setThemePreference(AppThemePreference preference) {
    if (_settings.themePreference == preference) return;
    _update(_settings.copyWith(themePreference: preference));
  }

  void setLanguagePreference(AppLanguagePreference preference) {
    if (_settings.languagePreference == preference) return;
    _update(_settings.copyWith(languagePreference: preference));
  }

  void setQuickAnimations(bool enabled) {
    if (_settings.quickAnimations == enabled) return;
    _update(_settings.copyWith(quickAnimations: enabled));
  }

  void setHapticsEnabled(bool enabled) {
    if (_settings.hapticsEnabled == enabled) return;
    _update(_settings.copyWith(hapticsEnabled: enabled));
  }

  void setNotificationsEnabled(bool enabled) {
    if (_settings.notificationsEnabled == enabled) return;
    _update(_settings.copyWith(notificationsEnabled: enabled));
  }

  void setNotificationLeadMinutes(int minutes) {
    final normalized = minutes < 0 ? 0 : minutes;
    if (_settings.notificationLeadMinutes == normalized) return;
    _update(_settings.copyWith(notificationLeadMinutes: normalized));
  }

  void _update(AppSettings next) {
    _settings = next;
    notifyListeners();
    final snapshot = next;
    _writeChain = _writeChain.then((_) async {
      try {
        await _repository.save(snapshot);
        _lastError = null;
      } catch (error) {
        _lastError = error;
      }
    });
  }
}
