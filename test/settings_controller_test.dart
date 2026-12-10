import 'package:every_todo/features/settings/application/settings_controller.dart';
import 'package:every_todo/features/settings/domain/app_settings.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fakes.dart';

void main() {
  test(
    'settings writes stay ordered and persist the latest snapshot',
    () async {
      final repository = FakeSettingsRepository();
      final controller = SettingsController(repository);
      await controller.initialize();

      controller.setQuickAnimations(true);
      controller.setThemePreference(AppThemePreference.dark);
      controller.setLanguagePreference(AppLanguagePreference.en);
      controller.setHapticsEnabled(false);
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      expect(repository.stored?.quickAnimations, isTrue);
      expect(repository.stored?.themePreference, AppThemePreference.dark);
      expect(repository.stored?.languagePreference, AppLanguagePreference.en);
      expect(repository.stored?.hapticsEnabled, isFalse);
      expect(repository.writes.last.themePreference, AppThemePreference.dark);
    },
  );

  test('language preference survives JSON and defaults for legacy data', () {
    const settings = AppSettings(languagePreference: AppLanguagePreference.en);

    final restored = AppSettings.fromJson(settings.toJson());
    final legacy = AppSettings.fromJson(<String, dynamic>{});

    expect(restored.languagePreference, AppLanguagePreference.en);
    expect(legacy.languagePreference, AppLanguagePreference.system);
  });
}
