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
      controller.setHapticsEnabled(false);
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      expect(repository.stored?.quickAnimations, isTrue);
      expect(repository.stored?.themePreference, AppThemePreference.dark);
      expect(repository.stored?.hapticsEnabled, isFalse);
      expect(repository.writes.last.themePreference, AppThemePreference.dark);
    },
  );
}
