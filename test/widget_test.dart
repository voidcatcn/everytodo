import 'package:every_todo/app/every_todo_app.dart';
import 'package:every_todo/features/notifications/application/todo_notification_controller.dart';
import 'package:every_todo/features/notifications/data/desktop_overlay_coordinator_contract.dart';
import 'package:every_todo/features/settings/application/settings_controller.dart';
import 'package:every_todo/features/settings/domain/app_settings.dart';
import 'package:every_todo/features/todos/application/todo_controller.dart';
import 'package:every_todo/features/todos/domain/todo_item.dart';
import 'package:every_todo/features/todos/presentation/widgets/task_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'support/fakes.dart';

void main() {
  testWidgets('first screen is centered on actionable task cards', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final today = DateTime.now();

    await tester.pumpWidget(
      await _testApp(
        todos: <TodoItem>[
          _todo(id: 'a', title: '完成首屏任务', dueDate: today),
          _todo(id: 'b', title: '整理今天的工作', dueDate: today),
          _todo(id: 'c', title: '给明天留一点空间', dueDate: today),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('今日任务'), findsOneWidget);
    expect(find.byType(TaskCard), findsWidgets);
    expect(tester.getTopLeft(find.byType(TaskCard).first).dy, lessThan(150));
    expect(find.text('今天很轻盈'), findsNothing);
    final surface = tester.widget<Material>(
      find.byKey(const ValueKey<String>('task-card-surface-a')),
    );
    final shape = surface.shape! as RoundedRectangleBorder;
    expect(shape.borderRadius, BorderRadius.circular(28));
    final checkbox = tester.widget<Checkbox>(
      find.descendant(
        of: find.byType(TaskCard).first,
        matching: find.byType(Checkbox),
      ),
    );
    expect(checkbox.shape, isA<CircleBorder>());
  });

  testWidgets('uses a navigation rail on desktop widths', (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(await _testApp(todos: <TodoItem>[]));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.byType(TabBarView), findsOneWidget);
  });

  testWidgets('adds a task through the top task action', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(await _testApp(todos: <TodoItem>[]));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey<String>('add-task-button')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, '要做什么？'),
      '完成 Every ToDo 原型',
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

    expect(find.text('完成 Every ToDo 原型'), findsWidgets);
  });
  testWidgets('navigates to settings as a top-level destination', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(await _testApp(todos: <TodoItem>[]));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(BackButton), findsNothing);
    expect(find.text('动效与反馈'), findsOneWidget);
    expect(find.text('快速模式'), findsOneWidget);
    expect(find.text('跨平台'), findsOneWidget);
    expect(find.text('Web'), findsOneWidget);
  });

  testWidgets('batch deletes selected tasks', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final today = DateTime.now();

    await tester.pumpWidget(
      await _testApp(
        todos: <TodoItem>[
          _todo(id: 'a', title: 'Task A', dueDate: today),
          _todo(id: 'b', title: 'Task B', dueDate: today),
          _todo(id: 'c', title: 'Task C', dueDate: today),
        ],
      ),
    );
    await tester.pumpAndSettle();

    final taskA = find.ancestor(
      of: find.text('Task A'),
      matching: find.byType(TaskCard),
    );
    final taskB = find.ancestor(
      of: find.text('Task B'),
      matching: find.byType(TaskCard),
    );

    await tester.longPress(taskA);
    await tester.pumpAndSettle();
    expect(find.text('已选择 1 项'), findsOneWidget);
    expect(
      find.byKey(const ValueKey<String>('selection-action-bar')),
      findsOneWidget,
    );

    await tester.tap(taskB);
    await tester.pumpAndSettle();
    expect(find.text('已选择 2 项'), findsOneWidget);

    await tester.tap(find.byTooltip('删除所选任务'));
    await tester.pumpAndSettle();
    expect(find.text('删除 2 条任务？'), findsOneWidget);
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.widgetWithText(FilledButton, '删除'));
    await tester.pumpAndSettle();

    expect(find.text('Task A'), findsNothing);
    expect(find.text('Task B'), findsNothing);
    expect(find.text('Task C'), findsOneWidget);
  });
  testWidgets('task editor exposes weekly and monthly scheduling', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(await _testApp(todos: <TodoItem>[]));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('add-task-button')));
    await tester.pumpAndSettle();

    final iconChips = tester.widgetList<ChoiceChip>(find.byType(ChoiceChip));
    expect(
      iconChips.where(
        (chip) => chip.avatar != null && (chip.showCheckmark ?? true),
      ),
      isEmpty,
    );
    expect(find.text('每周'), findsOneWidget);
    expect(find.text('每月'), findsOneWidget);
    expect(
      find.byKey(const ValueKey<String>('due-time-button')),
      findsOneWidget,
    );

    await tester.tap(find.text('高优先级'));
    await tester.pumpAndSettle();
    expect(find.textContaining('高优先级任务会使用紧急提醒'), findsOneWidget);

    await tester.dragUntilVisible(
      find.text('每周'),
      find.byType(SingleChildScrollView).last,
      const Offset(0, -220),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('每周'));
    await tester.pumpAndSettle();
    expect(find.text('每周几'), findsOneWidget);

    await tester.dragUntilVisible(
      find.text('每月'),
      find.byType(SingleChildScrollView).last,
      const Offset(0, -160),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('每月'));
    await tester.pumpAndSettle();
    expect(find.text('每月几日'), findsOneWidget);
  });
  testWidgets('selects all visible tasks from the bottom action bar', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final today = DateTime.now();

    await tester.pumpWidget(
      await _testApp(
        todos: <TodoItem>[
          _todo(id: 'a', title: 'Select A', dueDate: today),
          _todo(id: 'b', title: 'Select B', dueDate: today),
          _todo(id: 'c', title: 'Select C', dueDate: today),
        ],
      ),
    );
    await tester.pumpAndSettle();

    await tester.longPress(
      find.ancestor(of: find.text('Select A'), matching: find.byType(TaskCard)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('select-all-button')));
    await tester.pumpAndSettle();

    expect(find.text('已选择 3 项'), findsOneWidget);
    expect(find.text('删除 3 项'), findsOneWidget);
    final selectAllChip = tester.widget<ChoiceChip>(
      find.byKey(const ValueKey<String>('select-all-button')),
    );
    expect(selectAllChip.avatar, isNull);
    expect(selectAllChip.showCheckmark, isTrue);
  });
  testWidgets(
    '320px layout at 130% text keeps tasks and settings overflow-free',
    (tester) async {
      tester.view.physicalSize = const Size(320, 700);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final today = DateTime.now();

      await tester.pumpWidget(
        await _testApp(
          todos: <TodoItem>[
            _todo(id: 'a', title: 'Compact task A', dueDate: today),
            _todo(id: 'b', title: 'Compact task B', dueDate: today),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('设置'));
      await tester.pumpAndSettle();
      expect(find.text('快速模式'), findsOneWidget);
      expect(find.byType(BackButton), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}

Future<Widget> _testApp({required List<TodoItem> todos}) async {
  final todoController = TodoController(FakeTodoRepository(todos));
  final settingsController = SettingsController(
    FakeSettingsRepository(
      const AppSettings(languagePreference: AppLanguagePreference.zh),
    ),
  );
  final notificationController = buildTestNotificationController(
    todoController,
    settingsController,
  );
  final desktopOverlay = FakeDesktopReminderOverlayCoordinator();
  await todoController.initialize();
  await settingsController.initialize();

  return MultiProvider(
    providers: [
      ChangeNotifierProvider<TodoController>.value(value: todoController),
      ChangeNotifierProvider<SettingsController>.value(
        value: settingsController,
      ),
      ChangeNotifierProvider<TodoNotificationController>.value(
        value: notificationController,
      ),
      Provider<DesktopReminderOverlayCoordinator>.value(value: desktopOverlay),
    ],
    child: const EveryTodoApp(),
  );
}

TodoItem _todo({
  required String id,
  required String title,
  required DateTime dueDate,
}) {
  return TodoItem(
    id: id,
    title: title,
    dueDate: dueDate,
    createdAt: DateTime.now(),
  );
}
