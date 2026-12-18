import 'package:every_todo/app/every_todo_app.dart';
import 'package:every_todo/features/notifications/application/todo_notification_controller.dart';
import 'package:every_todo/features/notifications/data/desktop_overlay_coordinator_contract.dart';
import 'package:every_todo/features/settings/application/settings_controller.dart';
import 'package:every_todo/features/settings/domain/app_settings.dart';
import 'package:every_todo/features/todos/application/todo_controller.dart';
import 'package:every_todo/features/todos/domain/todo_item.dart';
import 'package:every_todo/shared/layout/app_layout.dart';
import 'package:every_todo/shared/widgets/minute_slider_field.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'support/fakes.dart';

void main() {
  test('layout metrics detect watch screens without affecting phones', () {
    final watch = AppLayoutMetrics.fromMediaQuery(
      const MediaQueryData(size: Size(240, 240)),
    );
    expect(watch.isWatch, isTrue);
    expect(watch.controlHeight, greaterThanOrEqualTo(64));
    expect(watch.minTapTarget, greaterThanOrEqualTo(60));
    expect(watch.horizontalPadding, greaterThanOrEqualTo(8));

    final phone = AppLayoutMetrics.fromMediaQuery(
      const MediaQueryData(size: Size(320, 568)),
    );
    expect(phone.isWatch, isFalse);
    expect(phone.controlHeight, 48);
  });

  testWidgets('watch home uses large task and navigation controls', (
    tester,
  ) async {
    await _setWatchViewport(tester);
    final today = DateTime.now();

    await tester.pumpWidget(
      await _testApp(
        todos: <TodoItem>[
          _todo(id: 'a', title: 'Call mom', dueDate: today),
          _todo(id: 'b', title: 'Buy milk', dueDate: today),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.byType(NavigationRail), findsNothing);

    final navigation = find.byKey(
      const ValueKey<String>('watch-navigation-button'),
    );
    final add = find.byKey(const ValueKey<String>('add-task-button'));
    expect(navigation, findsOneWidget);
    expect(add, findsOneWidget);
    expect(tester.getSize(navigation).shortestSide, greaterThanOrEqualTo(56));
    expect(tester.getSize(add).shortestSide, greaterThanOrEqualTo(56));

    final completion = find.byKey(const ValueKey<String>('complete-task-a'));
    expect(completion, findsOneWidget);
    expect(tester.getSize(completion).shortestSide, greaterThanOrEqualTo(64));

    final surface = tester.widget<Material>(
      find.byKey(const ValueKey<String>('task-card-surface-a')),
    );
    final shape = surface.shape! as RoundedRectangleBorder;
    expect(shape.borderRadius, BorderRadius.circular(24));
  });

  testWidgets(
    'watch navigation uses a full-screen list of large destinations',
    (tester) async {
      await _setWatchViewport(tester);
      await tester.pumpWidget(await _testApp(todos: <TodoItem>[]));
      await tester.pumpAndSettle();

      await tester.tap(
        find.byKey(const ValueKey<String>('watch-navigation-button')),
      );
      await tester.pumpAndSettle();

      final todayOption = find.byKey(const ValueKey<String>('watch-choice-0'));
      final settingsOption = find.byKey(
        const ValueKey<String>('watch-choice-4'),
      );
      expect(todayOption, findsOneWidget);
      expect(tester.getSize(todayOption).height, greaterThanOrEqualTo(64));
      await tester.dragUntilVisible(
        settingsOption,
        find.byType(ListView).last,
        const Offset(0, -160),
      );
      await tester.pumpAndSettle();
      expect(settingsOption, findsOneWidget);

      await tester.tap(settingsOption);
      await tester.pumpAndSettle();

      expect(find.text('设置'), findsOneWidget);
      final settingsNavigation = find.byKey(
        const ValueKey<String>('settings-navigation-button'),
      );
      expect(settingsNavigation, findsOneWidget);
      expect(
        tester.getSize(settingsNavigation).shortestSide,
        greaterThanOrEqualTo(56),
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'watch settings uses vertical large controls and language picker',
    (tester) async {
      await _setWatchViewport(tester);
      await tester.pumpWidget(await _testApp(todos: <TodoItem>[]));
      await tester.pumpAndSettle();

      await tester.tap(
        find.byKey(const ValueKey<String>('watch-navigation-button')),
      );
      await tester.pumpAndSettle();
      final settingsDestination = find.byKey(
        const ValueKey<String>('watch-choice-4'),
      );
      await tester.dragUntilVisible(
        settingsDestination,
        find.byType(ListView).last,
        const Offset(0, -160),
      );
      await tester.pumpAndSettle();
      await tester.tap(settingsDestination);
      await tester.pumpAndSettle();

      final themeOption = find.byKey(
        const ValueKey<String>('watch-theme-system'),
      );
      expect(themeOption, findsOneWidget);
      expect(tester.getSize(themeOption).height, greaterThanOrEqualTo(64));

      final settingsScroll = find.byKey(
        const PageStorageKey<String>('settings-page'),
      );
      final languagePicker = find.byKey(
        const ValueKey<String>('watch-language-picker'),
      );
      await tester.dragUntilVisible(
        languagePicker,
        settingsScroll,
        const Offset(0, -180),
      );
      await tester.pumpAndSettle();
      await tester.tap(languagePicker);
      await tester.pumpAndSettle();

      final english = find.byKey(
        const ValueKey<String>('watch-choice-AppLanguagePreference.en'),
      );
      await tester.dragUntilVisible(
        english,
        find.byType(ListView).last,
        const Offset(0, -160),
      );
      await tester.pumpAndSettle();
      expect(english, findsOneWidget);
      expect(tester.getSize(english).height, greaterThanOrEqualTo(64));
      await tester.tap(english);
      await tester.pumpAndSettle();

      expect(find.text('Settings'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('watch task editor is full-screen with large controls', (
    tester,
  ) async {
    await _setWatchViewport(tester);
    await tester.pumpWidget(await _testApp(todos: <TodoItem>[]));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey<String>('add-task-button')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    final close = find.byKey(const ValueKey<String>('watch-editor-close'));
    expect(close, findsOneWidget);
    expect(tester.getSize(close).shortestSide, greaterThanOrEqualTo(56));

    final save = find.widgetWithText(FilledButton, '加入清单');
    expect(save, findsOneWidget);
    expect(tester.getSize(save).height, greaterThanOrEqualTo(64));

    final editorScroll = find.byType(SingleChildScrollView).last;
    final workCategory = find.byKey(
      const ValueKey<String>('watch-category-work'),
    );
    await tester.dragUntilVisible(
      workCategory,
      editorScroll,
      const Offset(0, -160),
    );
    await tester.pumpAndSettle();
    expect(tester.getSize(workCategory).height, greaterThanOrEqualTo(64));
    expect(tester.takeException(), isNull);
  });

  testWidgets('watch actions expose large search, filter and batch controls', (
    tester,
  ) async {
    await _setWatchViewport(tester);
    final today = DateTime.now();
    await tester.pumpWidget(
      await _testApp(
        todos: <TodoItem>[_todo(id: 'a', title: 'Call mom', dueDate: today)],
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(
      find.byKey(const ValueKey<String>('watch-navigation-button')),
    );
    await tester.pumpAndSettle();

    final search = find.byKey(const ValueKey<String>('watch-choice--1'));
    final select = find.byKey(const ValueKey<String>('watch-choice--3'));
    await tester.dragUntilVisible(
      search,
      find.byType(ListView).last,
      const Offset(0, -160),
    );
    await tester.pumpAndSettle();
    expect(search, findsOneWidget);
    expect(tester.getSize(search).height, greaterThanOrEqualTo(64));
    await tester.dragUntilVisible(
      select,
      find.byType(ListView).last,
      const Offset(0, -160),
    );
    await tester.pumpAndSettle();
    expect(select, findsOneWidget);

    await tester.tap(select);
    await tester.pumpAndSettle();

    final selectAll = find.byKey(const ValueKey<String>('select-all-button'));
    final delete = find.byKey(const ValueKey<String>('watch-delete-fab'));
    expect(selectAll, findsOneWidget);
    expect(delete, findsOneWidget);
    expect(tester.getSize(selectAll).shortestSide, greaterThanOrEqualTo(56));
    expect(tester.getSize(delete).height, greaterThanOrEqualTo(64));

    await tester.tap(selectAll);
    await tester.pumpAndSettle();
    expect(find.text('已选择 1 项'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('watch editor exposes large repeat, date and time pickers', (
    tester,
  ) async {
    await _setWatchViewport(tester);
    await tester.pumpWidget(await _testApp(todos: <TodoItem>[]));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey<String>('add-task-button')));
    await tester.pumpAndSettle();

    final dueCustom = find.byKey(const ValueKey<String>('watch-due-custom'));
    await tester.dragUntilVisible(
      dueCustom,
      find.byType(SingleChildScrollView).last,
      const Offset(0, -180),
    );
    await tester.pumpAndSettle();
    await tester.tap(dueCustom);
    await tester.pumpAndSettle();
    expect(find.text('选择任务日期'), findsOneWidget);
    expect(
      find.byKey(const ValueKey<String>('watch-date-confirm')),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const ValueKey<String>('watch-date-confirm')));
    await tester.pumpAndSettle();

    final dueTime = find.byKey(const ValueKey<String>('due-time-button'));
    await tester.dragUntilVisible(
      dueTime,
      find.byType(SingleChildScrollView).last,
      const Offset(0, -160),
    );
    await tester.pumpAndSettle();
    await tester.tap(dueTime);
    await tester.pumpAndSettle();
    expect(find.text('具体时间'), findsWidgets);
    expect(
      find.byKey(const ValueKey<String>('watch-time-confirm')),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const ValueKey<String>('watch-time-confirm')));
    await tester.pumpAndSettle();

    final monthly = find.byKey(const ValueKey<String>('watch-repeat-monthly'));
    await tester.dragUntilVisible(
      monthly,
      find.byType(SingleChildScrollView).last,
      const Offset(0, 160),
    );
    await tester.pumpAndSettle();
    await tester.tap(monthly);
    await tester.pumpAndSettle();

    final monthDay = find.byKey(const ValueKey<String>('watch-monthly-day'));
    await tester.dragUntilVisible(
      monthDay,
      find.byType(SingleChildScrollView).last,
      const Offset(0, -160),
    );
    await tester.pumpAndSettle();
    expect(monthDay, findsOneWidget);
    expect(tester.getSize(monthDay).height, greaterThanOrEqualTo(64));
    expect(tester.takeException(), isNull);
  });
  testWidgets('192px compact watch keeps core screens overflow-free', (
    tester,
  ) async {
    await _setWatchViewport(tester, size: const Size(192, 192));
    final today = DateTime.now();
    await tester.pumpWidget(
      await _testApp(
        todos: <TodoItem>[_todo(id: 'a', title: 'Call mom', dueDate: today)],
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(
      find.byKey(const ValueKey<String>('watch-navigation-button')),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const ValueKey<String>('add-task-button')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(
      find.byKey(const ValueKey<String>('watch-editor-close')),
      findsOneWidget,
    );
  });
  testWidgets('watch minute slider keeps labels readable and targets large', (
    tester,
  ) async {
    await _setWatchViewport(tester);
    var value = 30;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) {
              return MinuteSliderField(
                label: 'Estimated time',
                value: value,
                min: 0,
                max: 240,
                snapStep: 10,
                unitLabel: 'min',
                textFieldKey: const ValueKey<String>('minutes-input'),
                sliderKey: const ValueKey<String>('minutes-slider'),
                onChanged: (next) => setState(() => value = next),
              );
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(
      tester
          .getSize(find.byKey(const ValueKey<String>('minutes-input')))
          .height,
      greaterThanOrEqualTo(56),
    );
    expect(
      tester
          .getSize(find.byKey(const ValueKey<String>('minutes-slider')))
          .height,
      greaterThanOrEqualTo(64),
    );
    expect(
      find.byKey(const ValueKey<String>('minute-label-60')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey<String>('minute-label-120')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey<String>('minute-label-180')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey<String>('minute-label-240')),
      findsOneWidget,
    );
  });
}

Future<void> _setWatchViewport(
  WidgetTester tester, {
  Size size = const Size(240, 240),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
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
