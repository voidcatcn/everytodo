import 'package:every_todo/app/every_todo_app.dart';
import 'package:every_todo/features/notifications/application/todo_notification_controller.dart';
import 'package:every_todo/features/notifications/data/desktop_overlay_coordinator_contract.dart';
import 'package:every_todo/features/settings/application/settings_controller.dart';
import 'package:every_todo/features/settings/domain/app_settings.dart';
import 'package:every_todo/features/todos/application/todo_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'support/fakes.dart';

void main() {
  testWidgets('category chips keep enough width for their labels', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final todos = TodoController(FakeTodoRepository());
    final settings = SettingsController(
      FakeSettingsRepository(
        const AppSettings(languagePreference: AppLanguagePreference.zh),
      ),
    );
    await todos.initialize();
    await settings.initialize();
    final notifications = buildTestNotificationController(todos, settings);
    final desktopOverlay = FakeDesktopReminderOverlayCoordinator();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<TodoController>.value(value: todos),
          ChangeNotifierProvider<SettingsController>.value(value: settings),
          ChangeNotifierProvider<TodoNotificationController>.value(
            value: notifications,
          ),
          Provider<DesktopReminderOverlayCoordinator>.value(
            value: desktopOverlay,
          ),
        ],
        child: const EveryTodoApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('筛选任务'));
    await tester.pumpAndSettle();

    final keys = <String>[
      'all',
      'inbox',
      'personal',
      'work',
      'health',
      'study',
    ];
    for (final key in keys) {
      final chip = find.byKey(ValueKey<String>('category-filter-$key'));
      expect(chip, findsOneWidget);
      expect(tester.getSize(chip).width, greaterThan(72));
    }
    expect(tester.takeException(), isNull);
  });
}
