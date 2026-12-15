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
  testWidgets('shows a retry action when a todo cannot be persisted', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final repository = FakeTodoRepository()..saveFailuresRemaining = 1;
    final todos = TodoController(repository);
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

    await tester.tap(find.byKey(const ValueKey<String>('add-task-button')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, '要做什么？'),
      '不能静默丢失',
    );
    tester.testTextInput.hide();
    await tester.pumpAndSettle();
    await tester.dragUntilVisible(
      find.widgetWithText(FilledButton, '加入清单'),
      find.byType(SingleChildScrollView).last,
      const Offset(0, -260),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, '加入清单'));
    await tester.pumpAndSettle();

    expect(find.text('不能静默丢失'), findsWidgets);
    expect(find.textContaining('保存失败'), findsOneWidget);
    expect(todos.hasPendingWrite, isTrue);

    await tester.tap(find.widgetWithText(SnackBarAction, '重试'));
    await tester.pumpAndSettle();

    expect(todos.lastError, isNull);
    expect(todos.hasPendingWrite, isFalse);
    expect(repository.stored?.single.title, '不能静默丢失');
  });

  testWidgets('reports unreadable storage without pretending it is empty', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final repository = FakeTodoRepository()
      ..loadError = StateError('corrupt storage');
    final todos = TodoController(repository);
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

    expect(todos.lastError, isNotNull);
    expect(find.textContaining('无法读取已保存的任务'), findsOneWidget);
    expect(find.widgetWithText(SnackBarAction, '重试'), findsNothing);
  });
}
