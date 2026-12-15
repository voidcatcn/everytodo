import 'package:every_todo/app/every_todo_app.dart';
import 'package:every_todo/features/notifications/application/todo_notification_controller.dart';
import 'package:every_todo/features/notifications/data/desktop_overlay_coordinator_contract.dart';
import 'package:every_todo/features/notifications/presentation/desktop_reminder_overlay_app.dart';
import 'package:every_todo/features/notifications/presentation/desktop_reminder_overlay_payload.dart';
import 'package:every_todo/features/settings/application/settings_controller.dart';
import 'package:every_todo/features/settings/domain/app_settings.dart';
import 'package:every_todo/features/todos/application/todo_controller.dart';
import 'package:every_todo/features/todos/domain/todo_item.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'support/fakes.dart';

void main() {
  const payload = DesktopReminderOverlayPayload(
    todoId: 'overlay-task',
    heading: '紧急任务',
    title: '检查发布前稳定性',
    note: '确认所有构建通过',
    detail: '预计 30 分钟',
    primaryLabel: '查看任务',
    laterLabel: '稍后',
    urgent: false,
    dark: false,
    quickAnimations: false,
    isRtl: false,
  );

  test('desktop overlay payload survives the native window boundary', () {
    final decoded = DesktopReminderOverlayPayload.tryDecode(payload.encode());

    expect(decoded, isNotNull);
    expect(decoded!.todoId, payload.todoId);
    expect(decoded.title, payload.title);
    expect(decoded.detail, payload.detail);
    expect(decoded.urgent, isFalse);
    expect(decoded.quickAnimations, isFalse);
  });

  testWidgets('non-urgent desktop overlay renders in its own window surface', (
    tester,
  ) async {
    await tester.pumpWidget(const DesktopReminderOverlayApp(payload: payload));
    await tester.pumpAndSettle();

    expect(find.text('检查发布前稳定性'), findsOneWidget);
    expect(find.text('预计 30 分钟'), findsOneWidget);
    expect(find.text('查看任务'), findsOneWidget);
    expect(find.text('稍后'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('urgent desktop overlay renders a full-screen takeover surface', (
    tester,
  ) async {
    const urgentPayload = DesktopReminderOverlayPayload(
      todoId: 'urgent-overlay',
      heading: '紧急任务',
      title: '立即处理线上故障',
      note: '先恢复服务',
      detail: '预计 45 分钟',
      primaryLabel: '现在开始',
      laterLabel: '稍后',
      urgent: true,
      dark: true,
      quickAnimations: true,
      isRtl: false,
    );
    await tester.pumpWidget(
      const DesktopReminderOverlayApp(payload: urgentPayload),
    );
    await tester.pumpAndSettle();

    expect(find.text('立即处理线上故障'), findsOneWidget);
    expect(find.text('先恢复服务'), findsOneWidget);
    expect(find.text('现在开始'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('home shell delegates desktop reminders to the screen overlay', (
    tester,
  ) async {
    final now = DateTime(2026, 12, 14, 10);
    final todoController = TodoController(
      FakeTodoRepository(<TodoItem>[
        TodoItem(
          id: 'desktop-overlay-task',
          title: '屏幕提醒任务',
          dueDate: DateTime(2026, 12, 14),
          createdAt: DateTime(2026, 12, 1),
          estimatedMinutes: 35,
        ),
      ]),
    );
    final settingsController = SettingsController(
      FakeSettingsRepository(
        const AppSettings(languagePreference: AppLanguagePreference.zh),
      ),
    );
    await todoController.initialize();
    await settingsController.initialize();
    final notifications = buildTestNotificationController(
      todoController,
      settingsController,
      now: () => now,
    );
    final desktopOverlay = FakeDesktopReminderOverlayCoordinator(
      isSupported: true,
    );
    addTearDown(notifications.dispose);
    await notifications.initialize();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<TodoController>.value(value: todoController),
          ChangeNotifierProvider<SettingsController>.value(
            value: settingsController,
          ),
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

    expect(desktopOverlay.shown, hasLength(1));
    expect(desktopOverlay.shown.single.title, '屏幕提醒任务');
    expect(
      find.byKey(const ValueKey<String>('reminder-toast-desktop-overlay-task')),
      findsNothing,
    );
  });
}
