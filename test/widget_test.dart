import 'package:every_todo/app/every_todo_app.dart';
import 'package:every_todo/features/settings/application/settings_controller.dart';
import 'package:every_todo/features/todos/application/todo_controller.dart';
import 'package:every_todo/features/todos/domain/todo_item.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'support/fakes.dart';

void main() {
  testWidgets('shows the responsive Today dashboard', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(await _testApp(todos: <TodoItem>[]));
    await tester.pumpAndSettle();

    expect(find.textContaining('把今天'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('今天很轻盈'), findsOneWidget);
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
  });

  testWidgets('adds a task through the editor sheet', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(await _testApp(todos: <TodoItem>[]));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FloatingActionButton, '新任务'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, '要做什么？'),
      '完成 Every ToDo 原型',
    );
    await tester.tap(find.widgetWithText(FilledButton, '加入清单'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -760));
    await tester.pumpAndSettle();

    expect(find.text('完成 Every ToDo 原型'), findsWidgets);
  });
}

Future<Widget> _testApp({required List<TodoItem> todos}) async {
  final todoController = TodoController(FakeTodoRepository(todos));
  final settingsController = SettingsController(FakeSettingsRepository());
  await todoController.initialize();
  await settingsController.initialize();

  return MultiProvider(
    providers: [
      ChangeNotifierProvider<TodoController>.value(value: todoController),
      ChangeNotifierProvider<SettingsController>.value(
        value: settingsController,
      ),
    ],
    child: const EveryTodoApp(),
  );
}
