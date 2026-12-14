import 'dart:async';

import 'package:flutter/widgets.dart';

import '../../settings/application/settings_controller.dart';
import '../../todos/application/todo_controller.dart';
import '../../todos/domain/todo_item.dart';
import '../data/platform_notification_service.dart';
import '../domain/todo_notification_service.dart';
import '../domain/todo_reminder.dart';

class TodoReminderAlert {
  const TodoReminderAlert({required this.todo, required this.triggeredAt});

  final TodoItem todo;
  final DateTime triggeredAt;

  bool get isUrgent => todo.isUrgent;
}

class TodoNotificationController extends ChangeNotifier
    with WidgetsBindingObserver {
  TodoNotificationController(
    this._todoController,
    this._settingsController, {
    TodoNotificationService? notificationService,
    DateTime Function()? now,
  }) : _notificationService =
           notificationService ?? PlatformNotificationService(),
       _now = now ?? DateTime.now;

  final TodoController _todoController;
  final SettingsController _settingsController;
  final TodoNotificationService _notificationService;
  final DateTime Function() _now;
  final Set<String> _delivered = <String>{};
  final Set<String> _shownSystemNow = <String>{};
  final List<TodoReminderAlert> _queue = <TodoReminderAlert>[];
  Timer? _timer;
  Timer? _syncTimer;
  TodoReminderAlert? _currentAlert;
  bool _initialized = false;
  bool _lastNotificationsEnabled = true;
  int _lastLeadMinutes = 10;

  static const Duration _reminderWindow = Duration(hours: 12);

  TodoReminderAlert? get currentAlert => _currentAlert;
  bool get supportsSystemNotifications =>
      _notificationService.supportsSystemNotifications;
  bool get isAndroid => _notificationService.isAndroid;

  Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;
    WidgetsBinding.instance.addObserver(this);
    _notificationService
      ..setNotificationTapHandler(_handleNotificationTap)
      ..setUrgentLaunchHandler(_handleUrgentLaunchRequest);
    try {
      await _notificationService.initialize();
    } catch (_) {
      // Notification failure must not prevent the todo app from starting.
    }
    _todoController.addListener(_scheduleSync);
    _settingsController.addListener(_handleSettingsChanged);
    _lastNotificationsEnabled =
        _settingsController.settings.notificationsEnabled;
    _lastLeadMinutes = _settingsController.settings.notificationLeadMinutes;

    if (supportsSystemNotifications &&
        _settingsController.settings.notificationsEnabled) {
      final granted = await _requestSystemPermission();
      if (!granted) _settingsController.setNotificationsEnabled(false);
    }
    await _syncSystemNotifications();
    _checkInAppAlerts();
    await _consumeLaunchSignals();
    _timer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => _checkInAppAlerts(),
    );
  }

  Future<bool> enableSystemNotifications() async {
    if (supportsSystemNotifications) {
      if (!await _requestSystemPermission()) return false;
    }
    _settingsController.setNotificationsEnabled(true);
    await syncNow();
    return true;
  }

  Future<void> requestUrgentPermissions() async {
    try {
      await _notificationService.requestUrgentPermissions();
    } catch (_) {
      // Settings remains available even if the OS rejects a permission route.
    }
  }

  Future<bool> isAccessibilityEnabled() async {
    try {
      return await _notificationService.isAccessibilityEnabled();
    } catch (_) {
      return false;
    }
  }

  Future<void> syncNow() async {
    _syncTimer?.cancel();
    await _syncSystemNotifications();
    _checkInAppAlerts();
  }

  void dismissCurrent() {
    final hadAlert = _currentAlert != null;
    _currentAlert = _queue.isEmpty ? null : _queue.removeAt(0);
    if (hadAlert || _currentAlert != null) notifyListeners();
  }

  Future<bool> _requestSystemPermission() async {
    try {
      return await _notificationService.requestNotificationPermissions();
    } catch (_) {
      return false;
    }
  }

  void _handleSettingsChanged() {
    final settings = _settingsController.settings;
    final changed =
        settings.notificationsEnabled != _lastNotificationsEnabled ||
        settings.notificationLeadMinutes != _lastLeadMinutes;
    if (!changed) return;
    _lastNotificationsEnabled = settings.notificationsEnabled;
    _lastLeadMinutes = settings.notificationLeadMinutes;
    if (!settings.notificationsEnabled) _clearAlerts();
    _scheduleSync();
  }

  void _scheduleSync() {
    _syncTimer?.cancel();
    _syncTimer = Timer(const Duration(milliseconds: 250), () {
      unawaited(syncNow());
    });
  }

  Future<void> _syncSystemNotifications() async {
    if (!supportsSystemNotifications) return;
    try {
      await _notificationService.cancelAll();
      final settings = _settingsController.settings;
      if (!settings.notificationsEnabled) {
        _shownSystemNow.clear();
        return;
      }

      final now = _now();
      for (final todo in _todoController.todos) {
        if (todo.isCompleted) continue;
        final reminder = _reminderFor(todo, settings.notificationLeadMinutes);
        if (reminder == null ||
            reminder.reminderAt.isBefore(now.subtract(_reminderWindow))) {
          continue;
        }
        if (reminder.reminderAt.isAfter(now)) {
          await _notificationService.schedule(reminder);
        } else if (todo.isUrgent &&
            _shownSystemNow.add(_deliveryKey(reminder))) {
          await _notificationService.showNow(reminder);
        }
      }
    } catch (_) {
      // In-app alerts remain available while a platform channel recovers.
    }
  }

  void _checkInAppAlerts({bool urgentOnly = false}) {
    if (!_initialized) return;
    _pruneInactiveAlerts();
    final settings = _settingsController.settings;
    if (!settings.notificationsEnabled) return;

    final now = _now();
    final candidates = <TodoReminder>[];
    for (final todo in _todoController.todos) {
      if (todo.isCompleted || (urgentOnly && !todo.isUrgent)) continue;
      final reminder = _reminderFor(todo, settings.notificationLeadMinutes);
      if (reminder == null ||
          reminder.reminderAt.isAfter(now) ||
          reminder.reminderAt.isBefore(now.subtract(_reminderWindow))) {
        continue;
      }
      if (supportsSystemNotifications && !todo.isUrgent) continue;
      if (_delivered.contains(_deliveryKey(reminder))) continue;
      candidates.add(reminder);
    }
    candidates.sort((a, b) {
      if (a.isUrgent != b.isUrgent) return a.isUrgent ? -1 : 1;
      return a.reminderAt.compareTo(b.reminderAt);
    });

    for (final reminder in candidates) {
      if (!_delivered.add(_deliveryKey(reminder))) continue;
      _enqueueAlert(
        TodoReminderAlert(
          todo: reminder.todo,
          triggeredAt: reminder.reminderAt,
        ),
      );
    }
  }

  void _handleNotificationTap(String todoId) {
    final todo = _todoById(todoId);
    if (todo == null || todo.isCompleted) return;
    final reminder = _reminderFor(
      todo,
      _settingsController.settings.notificationLeadMinutes,
    );
    if (reminder == null || !_delivered.add(_deliveryKey(reminder))) return;
    _enqueueAlert(TodoReminderAlert(todo: todo, triggeredAt: _now()));
  }

  void _handleUrgentLaunchRequest() {
    _checkInAppAlerts(urgentOnly: true);
  }

  Future<void> _consumeLaunchSignals() async {
    try {
      if (await _notificationService.consumeUrgentLaunchRequest()) {
        _checkInAppAlerts(urgentOnly: true);
      }
      final todoId = await _notificationService
          .consumeNotificationLaunchTodoId();
      if (todoId != null) _handleNotificationTap(todoId);
    } catch (_) {
      // A missing platform implementation should not break app startup.
    }
  }

  void _enqueueAlert(TodoReminderAlert alert) {
    if (_currentAlert == null) {
      _currentAlert = alert;
      notifyListeners();
      return;
    }
    if (_currentAlert?.todo.id == alert.todo.id ||
        _queue.any((queued) => queued.todo.id == alert.todo.id)) {
      return;
    }
    _queue.add(alert);
  }

  void _pruneInactiveAlerts() {
    final activeIds = _todoController.todos
        .where((todo) => !todo.isCompleted)
        .map((todo) => todo.id)
        .toSet();
    final previousId = _currentAlert?.todo.id;
    if (previousId != null && !activeIds.contains(previousId)) {
      _currentAlert = _queue.isEmpty ? null : _queue.removeAt(0);
    }
    _queue.removeWhere((alert) => !activeIds.contains(alert.todo.id));
    if (previousId != _currentAlert?.todo.id) notifyListeners();
  }

  void _clearAlerts() {
    final hadAlerts = _currentAlert != null || _queue.isNotEmpty;
    _currentAlert = null;
    _queue.clear();
    if (hadAlerts) notifyListeners();
  }

  TodoItem? _todoById(String id) {
    for (final todo in _todoController.todos) {
      if (todo.id == id) return todo;
    }
    return null;
  }

  TodoReminder? _reminderFor(TodoItem todo, int leadMinutes) {
    return reminderForTodo(todo, leadMinutes: leadMinutes);
  }

  String _deliveryKey(TodoReminder reminder) {
    final dueDate = reminder.todo.dueDate;
    return '${reminder.todo.id}:${dueDate?.toIso8601String() ?? 'none'}';
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    unawaited(_resume());
  }

  Future<void> _resume() async {
    await _consumeLaunchSignals();
    _checkInAppAlerts();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _syncTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _todoController.removeListener(_scheduleSync);
    _settingsController.removeListener(_handleSettingsChanged);
    _notificationService
      ..setNotificationTapHandler(null)
      ..setUrgentLaunchHandler(null);
    super.dispose();
  }
}
