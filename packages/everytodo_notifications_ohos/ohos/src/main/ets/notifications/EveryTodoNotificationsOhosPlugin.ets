/*
 * Copyright 2026 Every ToDo contributors
 * Licensed under the Apache License, Version 2.0.
 */

import {
  FlutterPlugin,
  FlutterPluginBinding,
  MethodCall,
  MethodCallHandler,
  MethodChannel,
  MethodResult,
} from '@ohos/flutter_ohos';
import notificationManager from '@ohos.notificationManager';
import reminderAgentManager from '@ohos.reminderAgentManager';

const CHANNEL_NAME = 'every_todo/notifications_ohos';

export default class EveryTodoNotificationsOhosPlugin
  implements FlutterPlugin, MethodCallHandler {
  private channel: MethodChannel | null = null;
  private reminderIds: Map<number, number> = new Map<number, number>();

  getUniqueClassName(): string {
    return 'EveryTodoNotificationsOhosPlugin';
  }

  onAttachedToEngine(binding: FlutterPluginBinding): void {
    this.channel = new MethodChannel(binding.getBinaryMessenger(), CHANNEL_NAME);
    this.channel.setMethodCallHandler(this);
  }

  onDetachedFromEngine(binding: FlutterPluginBinding): void {
    if (this.channel != null) {
      this.channel.setMethodCallHandler(null);
      this.channel = null;
    }
  }

  onMethodCall(call: MethodCall, result: MethodResult): void {
    switch (call.method) {
      case 'isAvailable':
        result.success(true);
        break;
      case 'requestPermissions':
        this.requestPermissions(result);
        break;
      case 'show':
        this.show(call.arguments as Record<string, Object>, result);
        break;
      case 'zonedSchedule':
        this.zonedSchedule(call.arguments as Record<string, Object>, result);
        break;
      case 'cancel':
        this.cancel(call.arguments as number, result);
        break;
      case 'cancelAll':
        this.cancelAll(result);
        break;
      default:
        result.notImplemented();
        break;
    }
  }

  private requestPermissions(result: MethodResult): void {
    notificationManager.requestEnableNotification((error, data) => {
      if (error) {
        result.error('PERMISSION_ERROR', 'Unable to enable notifications', error.toString());
      } else {
        result.success(data === 0);
      }
    });
  }

  private show(args: Record<string, Object>, result: MethodResult): void {
    const request: notificationManager.NotificationRequest = {
      id: args['id'] as number,
      content: {
        notificationContentType:
          notificationManager.ContentType.NOTIFICATION_CONTENT_BASIC_TEXT,
        normal: {
          title: args['title'] as string,
          text: args['body'] as string,
        },
      },
    };
    notificationManager.publish(request, (error) => {
      if (error) {
        result.error('SHOW_ERROR', 'Unable to show notification', error.toString());
      } else {
        result.success(null);
      }
    });
  }

  private zonedSchedule(
    args: Record<string, Object>,
    result: MethodResult,
  ): void {
    const scheduledDate = args['scheduledDate'] as number;
    const delaySeconds = Math.max(
      1,
      Math.floor((scheduledDate - Date.now()) / 1000),
    );
    const reminder: reminderAgentManager.TimerReminderRequest = {
      reminderType: reminderAgentManager.ReminderType.REMINDER_TYPE_TIMER,
      triggerTimeInSeconds: delaySeconds,
      title: args['title'] as string,
      body: args['body'] as string,
      expiredContent: args['body'] as string,
    };
    const notificationId = args['id'] as number;
    reminderAgentManager.publishReminder(reminder, (error, reminderId) => {
      if (error) {
        result.error('SCHEDULE_ERROR', 'Unable to schedule reminder', error.toString());
      } else {
        this.reminderIds.set(notificationId, reminderId);
        result.success(null);
      }
    });
  }

  private cancel(id: number, result: MethodResult): void {
    notificationManager.cancel(id);
    const reminderId = this.reminderIds.get(id);
    if (reminderId === undefined) {
      result.success(null);
      return;
    }
    reminderAgentManager.cancelReminder(reminderId, () => {
      this.reminderIds.delete(id);
      result.success(null);
    });
  }

  private cancelAll(result: MethodResult): void {
    notificationManager.cancelAll();
    reminderAgentManager.getValidReminders((error, reminders) => {
      if (!error) {
        reminders.forEach((reminder) => {
          reminderAgentManager.cancelReminder(reminder.reminderId, () => {});
        });
      }
      this.reminderIds.clear();
      result.success(null);
    });
  }
}
