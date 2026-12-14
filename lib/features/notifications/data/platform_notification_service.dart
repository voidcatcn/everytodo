import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../../todos/domain/todo_item.dart';
import '../domain/todo_notification_service.dart';
import '../domain/todo_reminder.dart';

const String urgentNotificationMarker = '\u200B\u200B';

class PlatformNotificationService implements TodoNotificationService {
  PlatformNotificationService({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  static const MethodChannel _androidChannel = MethodChannel(
    'every_todo/notifications',
  );
  static const MethodChannel _ohosChannel = MethodChannel(
    'every_todo/notifications_ohos',
  );

  final FlutterLocalNotificationsPlugin _plugin;
  TodoNotificationTapHandler? _notificationTapHandler;
  UrgentLaunchHandler? _urgentLaunchHandler;
  bool _initialized = false;
  bool _notificationLaunchConsumed = false;
  bool _ohosDetected = false;

  @override
  bool get supportsSystemNotifications {
    if (kIsWeb) return false;
    return _ohosDetected ||
        defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;
  }

  @override
  bool get supportsUrgentPermissions => isAndroid;

  @override
  bool get isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  @override
  void setNotificationTapHandler(TodoNotificationTapHandler? handler) {
    _notificationTapHandler = handler;
  }

  @override
  void setUrgentLaunchHandler(UrgentLaunchHandler? handler) {
    _urgentLaunchHandler = handler;
  }

  @override
  Future<void> initialize() async {
    if (_initialized) return;

    if (!kIsWeb) {
      try {
        _ohosDetected =
            await _ohosChannel.invokeMethod<bool>('isAvailable') ?? false;
      } on MissingPluginException {
        _ohosDetected = false;
      } on PlatformException {
        _ohosDetected = false;
      }
    }
    if (isAndroid) {
      _androidChannel.setMethodCallHandler(_handleAndroidCall);
    }
    if (!supportsSystemNotifications) {
      _initialized = true;
      return;
    }
    if (_ohosDetected) {
      _initialized = true;
      return;
    }

    tz_data.initializeTimeZones();
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwin = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: darwin),
      onDidReceiveNotificationResponse: _handleNotificationResponse,
    );
    _initialized = true;
  }

  @override
  Future<bool> requestNotificationPermissions() async {
    if (!supportsSystemNotifications) return false;
    await initialize();

    if (_ohosDetected) {
      return await _ohosChannel.invokeMethod<bool>('requestPermissions') ??
          false;
    }
    if (isAndroid) {
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      return await android?.requestNotificationsPermission() ?? false;
    }

    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    return await ios?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        ) ??
        false;
  }

  @override
  Future<void> requestUrgentPermissions() async {
    if (!supportsUrgentPermissions) return;
    await initialize();
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await android?.requestExactAlarmsPermission();
    await android?.requestFullScreenIntentPermission();
    await openAccessibilitySettings();
  }

  @override
  Future<bool> isAccessibilityEnabled() async {
    if (!isAndroid) return false;
    try {
      return await _androidChannel.invokeMethod<bool>(
            'isAccessibilityEnabled',
          ) ??
          false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  @override
  Future<bool> consumeUrgentLaunchRequest() async {
    if (!isAndroid) return false;
    try {
      return await _androidChannel.invokeMethod<bool>(
            'consumeUrgentLaunchRequest',
          ) ??
          false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  @override
  Future<String?> consumeNotificationLaunchTodoId() async {
    if (!supportsSystemNotifications) return null;
    if (_ohosDetected) return null;
    if (_notificationLaunchConsumed) return null;
    _notificationLaunchConsumed = true;
    await initialize();
    final details = await _plugin.getNotificationAppLaunchDetails();
    if (details?.didNotificationLaunchApp != true) return null;
    final payload = details?.notificationResponse?.payload;
    return payload == null || payload.isEmpty ? null : payload;
  }

  Future<void> openAccessibilitySettings() async {
    if (!isAndroid) return;
    await _androidChannel.invokeMethod<void>('openAccessibilitySettings');
  }

  @override
  Future<void> cancelAll() async {
    if (!supportsSystemNotifications) return;
    await initialize();
    if (_ohosDetected) {
      await _ohosChannel.invokeMethod<void>('cancelAll');
      return;
    }
    await _plugin.cancelAll();
  }

  @override
  Future<void> schedule(TodoReminder reminder) async {
    if (!supportsSystemNotifications) return;
    await initialize();
    if (_ohosDetected) {
      await _ohosChannel.invokeMethod<void>('zonedSchedule', <String, Object?>{
        'id': reminder.notificationId,
        'title': _notificationTitle(reminder),
        'body': _notificationBody(reminder.todo),
        'scheduledDate': reminder.reminderAt.millisecondsSinceEpoch,
        'payload': reminder.todo.id,
      });
      return;
    }

    final scheduled = tz.TZDateTime.from(reminder.reminderAt.toUtc(), tz.UTC);
    Future<void> scheduleWith(AndroidScheduleMode mode) {
      return _plugin.zonedSchedule(
        reminder.notificationId,
        _notificationTitle(reminder),
        _notificationBody(reminder.todo),
        scheduled,
        _notificationDetails(reminder.isUrgent),
        androidScheduleMode: mode,
        payload: reminder.todo.id,
      );
    }

    try {
      await scheduleWith(AndroidScheduleMode.exactAllowWhileIdle);
    } catch (_) {
      await scheduleWith(AndroidScheduleMode.inexactAllowWhileIdle);
    }
  }

  @override
  Future<void> showNow(TodoReminder reminder) async {
    if (!supportsSystemNotifications) return;
    await initialize();
    if (_ohosDetected) {
      await _ohosChannel.invokeMethod<void>('show', <String, Object?>{
        'id': reminder.notificationId,
        'title': _notificationTitle(reminder),
        'body': _notificationBody(reminder.todo),
        'payload': reminder.todo.id,
      });
      return;
    }
    await _plugin.show(
      reminder.notificationId,
      _notificationTitle(reminder),
      _notificationBody(reminder.todo),
      _notificationDetails(reminder.isUrgent),
      payload: reminder.todo.id,
    );
  }

  @override
  Future<void> cancel(TodoItem todo) async {
    if (!supportsSystemNotifications) return;
    await initialize();
    if (_ohosDetected) {
      await _ohosChannel.invokeMethod<void>(
        'cancel',
        todoNotificationIdFor(todo.id),
      );
      return;
    }
    await _plugin.cancel(todoNotificationIdFor(todo.id));
  }

  Future<Object?> _handleAndroidCall(MethodCall call) async {
    if (call.method == 'urgentLaunchRequested') {
      _urgentLaunchHandler?.call();
    }
    return null;
  }

  void _handleNotificationResponse(NotificationResponse response) {
    final payload = response.payload;
    if (payload == null || payload.isEmpty) return;
    _notificationTapHandler?.call(payload);
  }

  String _notificationTitle(TodoReminder reminder) {
    return reminder.isUrgent
        ? '$urgentNotificationMarker${reminder.todo.title}'
        : reminder.todo.title;
  }

  String _notificationBody(TodoItem todo) {
    return todo.note.isEmpty ? 'Every ToDo' : todo.note;
  }

  NotificationDetails _notificationDetails(bool urgent) {
    final android = AndroidNotificationDetails(
      urgent ? 'every_todo_urgent' : 'every_todo_reminders',
      'Every ToDo',
      channelDescription: 'Every ToDo reminders',
      importance: urgent ? Importance.max : Importance.high,
      priority: urgent ? Priority.max : Priority.high,
      category: urgent
          ? AndroidNotificationCategory.alarm
          : AndroidNotificationCategory.reminder,
      fullScreenIntent: urgent,
      visibility: NotificationVisibility.public,
      ticker: urgent ? 'EVERY_TODO_URGENT' : null,
      playSound: true,
      enableVibration: true,
    );
    const darwin = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      interruptionLevel: InterruptionLevel.timeSensitive,
    );
    return NotificationDetails(android: android, iOS: darwin);
  }
}
