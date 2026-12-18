import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoAlertDialog, CupertinoDialogAction;
import 'package:every_todo/app/every_todo_app.dart';
import 'package:every_todo/core/device/device_type.dart';
import 'package:every_todo/core/device/device_type_detector.dart';
import 'package:every_todo/features/notifications/application/todo_notification_controller.dart';
import 'package:every_todo/features/notifications/data/desktop_overlay_coordinator_contract.dart';
import 'package:every_todo/features/settings/application/settings_controller.dart';
import 'package:every_todo/features/settings/domain/app_settings.dart';
import 'package:every_todo/features/todos/application/todo_controller.dart';
import 'package:every_todo/l10n/l10n.dart';
import 'package:every_todo/shared/widgets/device_compatibility_gate.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'support/fakes.dart';

void main() {
  for (final size in const <Size>[Size(240, 240), Size(192, 192)]) {
    testWidgets(
      'phone build mismatch uses a full-screen watch dialog on ${size.width.toInt()}px screens',
      (tester) async {
        _setViewport(tester, size);
        await tester.pumpWidget(
          _gateApp(
            target: DeviceTarget.phone,
            detectedDevice: DeviceType.watch,
            platform: TargetPlatform.android,
          ),
        );
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('device-mismatch-watch-dialog')),
          findsOneWidget,
        );
        expect(find.text('Device type mismatch'), findsOneWidget);
        expect(
          find.text(
            'This build is for phones and tablets and cannot run on a watch. '
            'Install the Wear OS watch build.',
          ),
          findsOneWidget,
        );

        final closeButton = find.byKey(
          const ValueKey<String>('device-mismatch-close'),
        );
        expect(closeButton, findsOneWidget);
        expect(tester.getSize(closeButton).height, greaterThanOrEqualTo(64));
        expect(tester.takeException(), isNull);

        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey<String>('device-mismatch-watch-dialog')),
          findsOneWidget,
        );

        await tester.tap(closeButton);
        await tester.pumpAndSettle();
        expect(
          find.byKey(const ValueKey<String>('device-mismatch-watch-dialog')),
          findsNothing,
        );
        expect(find.text('task-content'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('watch build mismatch uses Material dialog on Android', (
    tester,
  ) async {
    _setViewport(tester, const Size(390, 844));
    await tester.pumpWidget(
      _gateApp(
        target: DeviceTarget.watch,
        detectedDevice: DeviceType.phone,
        platform: TargetPlatform.android,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.byType(CupertinoAlertDialog), findsNothing);
    expect(
      find.text(
        'This is the Wear OS watch build and cannot run on this device. '
        'Install the standard build for your platform.',
      ),
      findsOneWidget,
    );
    expect(find.byType(TextButton), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final platform in const <TargetPlatform>[
    TargetPlatform.iOS,
    TargetPlatform.macOS,
  ]) {
    testWidgets(
      'watch build mismatch uses Cupertino dialog on ${platform.name}',
      (tester) async {
        _setViewport(tester, const Size(1024, 768));
        await tester.pumpWidget(
          _gateApp(
            target: DeviceTarget.watch,
            detectedDevice: platform == TargetPlatform.iOS
                ? DeviceType.tablet
                : DeviceType.desktop,
            platform: platform,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(CupertinoAlertDialog), findsOneWidget);
        expect(find.byType(AlertDialog), findsNothing);
        expect(find.byType(CupertinoDialogAction), findsOneWidget);
        expect(
          find.byKey(const ValueKey<String>('device-mismatch-close')),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('web mismatch keeps the Material dialog on desktop browsers', (
    tester,
  ) async {
    _setViewport(tester, const Size(1280, 900));
    await tester.pumpWidget(
      _gateApp(
        target: DeviceTarget.watch,
        detectedDevice: DeviceType.web,
        platform: TargetPlatform.macOS,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.byType(CupertinoAlertDialog), findsNothing);
  });

  testWidgets('matching devices stay on the task screen without a dialog', (
    tester,
  ) async {
    _setViewport(tester, const Size(390, 844));

    for (final scenario in const <(DeviceTarget, DeviceType)>[
      (DeviceTarget.phone, DeviceType.phone),
      (DeviceTarget.phone, DeviceType.tablet),
      (DeviceTarget.watch, DeviceType.watch),
    ]) {
      await tester.pumpWidget(
        _gateApp(
          target: scenario.$1,
          detectedDevice: scenario.$2,
          platform: TargetPlatform.android,
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey<String>('device-mismatch-dialog')),
        findsNothing,
        reason: '${scenario.$1.name}/${scenario.$2.name}',
      );
      expect(find.text('task-content'), findsOneWidget);
    }
  });

  testWidgets('automatic target does not run detection or interrupt startup', (
    tester,
  ) async {
    _setViewport(tester, const Size(390, 844));
    final detector = _FixedDetector(DeviceType.watch);

    await tester.pumpWidget(
      _gateApp(
        target: DeviceTarget.auto,
        detector: detector,
        platform: TargetPlatform.android,
      ),
    );
    await tester.pumpAndSettle();

    expect(detector.calls, 0);
    expect(
      find.byKey(const ValueKey<String>('device-mismatch-dialog')),
      findsNothing,
    );
    expect(find.text('task-content'), findsOneWidget);
  });

  testWidgets('EveryTodoApp checks the injected device at startup', (
    tester,
  ) async {
    _setViewport(tester, const Size(390, 844));
    final todoController = TodoController(FakeTodoRepository());
    final settingsController = SettingsController(
      FakeSettingsRepository(
        const AppSettings(languagePreference: AppLanguagePreference.en),
      ),
    );
    final notificationController = buildTestNotificationController(
      todoController,
      settingsController,
    );
    final desktopOverlay = FakeDesktopReminderOverlayCoordinator();
    await todoController.initialize();
    await settingsController.initialize();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<TodoController>.value(value: todoController),
          ChangeNotifierProvider<SettingsController>.value(
            value: settingsController,
          ),
          ChangeNotifierProvider<TodoNotificationController>.value(
            value: notificationController,
          ),
          Provider<DesktopReminderOverlayCoordinator>.value(
            value: desktopOverlay,
          ),
        ],
        child: EveryTodoApp(
          deviceTarget: DeviceTarget.watch,
          deviceDetector: _FixedDetector(DeviceType.phone),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey<String>('device-mismatch-dialog')),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}

Widget _gateApp({
  required DeviceTarget target,
  DeviceType detectedDevice = DeviceType.phone,
  _FixedDetector? detector,
  TargetPlatform platform = TargetPlatform.android,
}) {
  return MaterialApp(
    locale: const Locale('en'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    theme: ThemeData(useMaterial3: true, platform: platform),
    home: DeviceCompatibilityGate(
      target: target,
      detector: detector ?? _FixedDetector(detectedDevice),
      child: const Scaffold(body: Center(child: Text('task-content'))),
    ),
  );
}

void _setViewport(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

class _FixedDetector implements DeviceTypeDetector {
  _FixedDetector(this.device);

  final DeviceType device;
  int calls = 0;

  @override
  Future<DeviceType> detect(Size viewportSize) async {
    calls++;
    return device;
  }
}
