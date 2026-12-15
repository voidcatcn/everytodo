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
  testWidgets('renders the English locale from persisted settings', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      await _testApp(
        initialSettings: const AppSettings(
          languagePreference: AppLanguagePreference.en,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text("Today's tasks"), findsOneWidget);
    expect(find.text('Today feels light'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
  });

  testWidgets('settings switches language immediately and persists it', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final settings = SettingsController(
      FakeSettingsRepository(
        const AppSettings(languagePreference: AppLanguagePreference.zh),
      ),
    );
    await tester.pumpWidget(await _testApp(settings: settings));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();
    expect(find.text('设置'), findsWidgets);

    final englishChip = find.byKey(const ValueKey<String>('language-en'));
    await tester.ensureVisible(englishChip);
    await tester.tap(englishChip);
    await tester.pumpAndSettle();

    expect(settings.settings.languagePreference, AppLanguagePreference.en);
    expect(find.text('Settings'), findsWidgets);
    expect(find.text('Today'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('all 16 locales render and Arabic uses RTL', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final preference in AppLanguagePreference.values.where(
      (value) => value != AppLanguagePreference.system,
    )) {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
      await tester.pumpWidget(
        await _testApp(
          initialSettings: AppSettings(languagePreference: preference),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull, reason: preference.name);
      await tester.tap(find.byIcon(Icons.settings_outlined));
      await tester.pumpAndSettle();
      expect(
        find.byKey(ValueKey<String>('language-${preference.name}')),
        findsOneWidget,
        reason: preference.name,
      );
      expect(tester.takeException(), isNull, reason: preference.name);

      if (preference == AppLanguagePreference.ar) {
        final context = tester.element(find.byType(NavigationBar));
        expect(Directionality.of(context), TextDirection.rtl);
      }
    }
  });

  testWidgets('traditional Chinese system locale resolves correctly', (
    tester,
  ) async {
    tester.platformDispatcher.localesTestValue = const <Locale>[
      Locale('zh', 'TW'),
    ];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(await _testApp());
    await tester.pumpAndSettle();

    expect(find.text('今天的任務'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

Future<Widget> _testApp({
  AppSettings initialSettings = const AppSettings(),
  SettingsController? settings,
}) async {
  final todoController = TodoController(FakeTodoRepository());
  final settingsController =
      settings ?? SettingsController(FakeSettingsRepository(initialSettings));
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
