import 'package:every_todo/features/notifications/application/todo_notification_controller.dart';
import 'package:every_todo/features/notifications/data/desktop_overlay_coordinator_contract.dart';
import 'package:every_todo/features/notifications/domain/todo_notification_service.dart';
import 'package:every_todo/features/notifications/domain/todo_reminder.dart';
import 'package:every_todo/features/notifications/presentation/desktop_reminder_overlay_payload.dart';
import 'package:every_todo/features/settings/application/settings_controller.dart';
import 'package:every_todo/features/settings/domain/app_settings.dart';
import 'package:every_todo/features/settings/domain/settings_repository.dart';
import 'package:every_todo/features/todos/application/todo_controller.dart';
import 'package:every_todo/features/todos/domain/todo_item.dart';
import 'package:every_todo/features/todos/domain/todo_repository.dart';

class FakeTodoRepository implements TodoRepository {
  FakeTodoRepository([List<TodoItem>? initial])
    : stored = initial == null ? null : List<TodoItem>.of(initial);

  List<TodoItem>? stored;
  int saveFailuresRemaining = 0;
  Object? loadError;

  @override
  Future<List<TodoItem>?> load() async {
    if (loadError case final error?) throw error;
    return stored;
  }

  @override
  Future<void> save(List<TodoItem> todos) async {
    if (saveFailuresRemaining > 0) {
      saveFailuresRemaining--;
      throw StateError('Simulated save failure');
    }
    stored = List<TodoItem>.of(todos);
  }
}

class FakeSettingsRepository implements SettingsRepository {
  FakeSettingsRepository([this.stored]);

  AppSettings? stored;
  final List<AppSettings> writes = <AppSettings>[];

  @override
  Future<AppSettings?> load() async => stored;

  @override
  Future<void> save(AppSettings settings) async {
    stored = settings;
    writes.add(settings);
  }
}

class FakeTodoNotificationService implements TodoNotificationService {
  FakeTodoNotificationService({
    this.systemNotifications = false,
    this.android = false,
    this.notificationPermissionGranted = true,
    this.accessibilityEnabled = false,
  });

  final bool systemNotifications;
  final bool android;
  bool notificationPermissionGranted;
  bool accessibilityEnabled;
  bool urgentLaunchRequested = false;
  String? notificationLaunchTodoId;
  int permissionRequests = 0;
  int urgentPermissionRequests = 0;
  int cancelAllCalls = 0;
  final List<TodoReminder> scheduled = <TodoReminder>[];
  final List<TodoReminder> shownNow = <TodoReminder>[];
  final List<String> cancelledIds = <String>[];

  TodoNotificationTapHandler? _tapHandler;
  UrgentLaunchHandler? _urgentLaunchHandler;

  @override
  bool get supportsSystemNotifications => systemNotifications;

  @override
  bool get supportsUrgentPermissions => android;

  @override
  bool get isAndroid => android;

  @override
  void setNotificationTapHandler(TodoNotificationTapHandler? handler) {
    _tapHandler = handler;
  }

  @override
  void setUrgentLaunchHandler(UrgentLaunchHandler? handler) {
    _urgentLaunchHandler = handler;
  }

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> requestNotificationPermissions() async {
    permissionRequests++;
    return notificationPermissionGranted;
  }

  @override
  Future<void> requestUrgentPermissions() async {
    urgentPermissionRequests++;
  }

  @override
  Future<bool> isAccessibilityEnabled() async => accessibilityEnabled;

  @override
  Future<bool> consumeUrgentLaunchRequest() async {
    final requested = urgentLaunchRequested;
    urgentLaunchRequested = false;
    return requested;
  }

  @override
  Future<String?> consumeNotificationLaunchTodoId() async {
    final todoId = notificationLaunchTodoId;
    notificationLaunchTodoId = null;
    return todoId;
  }

  @override
  Future<void> cancelAll() async {
    cancelAllCalls++;
    scheduled.clear();
  }

  @override
  Future<void> schedule(TodoReminder reminder) async {
    scheduled.add(reminder);
  }

  @override
  Future<void> showNow(TodoReminder reminder) async {
    shownNow.add(reminder);
  }

  @override
  Future<void> cancel(TodoItem todo) async {
    cancelledIds.add(todo.id);
  }

  void simulateNotificationTap(String todoId) {
    _tapHandler?.call(todoId);
  }

  void simulateUrgentLaunch() {
    _urgentLaunchHandler?.call();
  }
}

TodoNotificationController buildTestNotificationController(
  TodoController todoController,
  SettingsController settingsController, {
  FakeTodoNotificationService? notificationService,
  DateTime Function()? now,
}) {
  return TodoNotificationController(
    todoController,
    settingsController,
    notificationService: notificationService ?? FakeTodoNotificationService(),
    now: now,
  );
}

class FakeDesktopReminderOverlayCoordinator
    implements DesktopReminderOverlayCoordinator {
  FakeDesktopReminderOverlayCoordinator({this.isSupported = false});

  DesktopReminderOverlayActionHandler? _handler;
  final List<DesktopReminderOverlayPayload> shown =
      <DesktopReminderOverlayPayload>[];
  int hideCalls = 0;

  @override
  final bool isSupported;

  @override
  void setActionHandler(DesktopReminderOverlayActionHandler? handler) {
    _handler = handler;
  }

  @override
  Future<void> initialize() async {}

  @override
  Future<void> show(DesktopReminderOverlayPayload payload) async {
    shown.add(payload);
  }

  @override
  Future<void> hide() async {
    hideCalls++;
  }

  void simulateAction(String todoId, {required bool openTask}) {
    _handler?.call(todoId, openTask);
  }
}
