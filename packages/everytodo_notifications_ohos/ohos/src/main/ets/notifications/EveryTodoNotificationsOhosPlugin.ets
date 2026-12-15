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
        this.show(call, result);
        break;
      case 'zonedSchedule':
        this.zonedSchedule(call, result);
        break;
      case 'cancel':
        this.cancel(call.args as number, result);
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
    notificationManager.requestEnableNotification((error) => {
      if (error) {
        result.error('PERMISSION_ERROR', 'Unable to enable notifications', error.toString());
      } else {
        result.success(true);
      }
    });
  }

  private show(call: MethodCall, result: MethodResult): void {
    const notificationId = call.argument('id') as number;
    const request: notificationManager.NotificationRequest = {
      id: notificationId,
      content: {
        notificationContentType:
          notificationManager.ContentType.NOTIFICATION_CONTENT_BASIC_TEXT,
        normal: {
          title: call.argument('title') as string,
          text: call.argument('body') as string,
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

  private zonedSchedule(call: MethodCall, result: MethodResult): void {
    const notificationId = call.argument('id') as number;
    const scheduledDate = call.argument('scheduledDate') as number;
    const body = call.argument('body') as string;
    const delaySeconds = Math.max(
      1,
      Math.floor((scheduledDate - Date.now()) / 1000),
    );
    const reminder: reminderAgentManager.ReminderRequestTimer = {
      reminderType: reminderAgentManager.ReminderType.REMINDER_TYPE_TIMER,
      triggerTimeInSeconds: delaySeconds,
      title: call.argument('title') as string,
      content: body,
      expiredContent: body,
      notificationId: notificationId,
    };
    reminderAgentManager.publishReminder(reminder, (error, reminderId) => {
      if (error) {
        result.error('SCHEDULE_ERROR', 'Unable to schedule reminder', error.toString());
      } else {
        this.reminderIds.set(notificationId, reminderId);
        result.success(null);
      }
    });
  }

  private async cancel(id: number, result: MethodResult): Promise<void> {
    try {
      await notificationManager.cancel(id);
    } catch (_) {
      // The visible notification may already be gone; still clean up its reminder.
    }

    let reminderId = this.reminderIds.get(id);
    if (reminderId === undefined) {
      try {
        const reminders = await reminderAgentManager.getAllValidReminders();
        for (const reminder of reminders) {
          if (reminder.reminderReq.notificationId === id) {
            reminderId = reminder.reminderId;
            this.reminderIds.set(id, reminderId);
            break;
          }
        }
      } catch (error) {
        result.error('CANCEL_ERROR', 'Unable to look up reminder', String(error));
        return;
      }
    }

    if (reminderId === undefined) {
      result.success(null);
      return;
    }

    reminderAgentManager.cancelReminder(reminderId, (error) => {
      if (error) {
        result.error('CANCEL_ERROR', 'Unable to cancel reminder', error.toString());
      } else {
        this.reminderIds.delete(id);
        result.success(null);
      }
    });
  }

  private async cancelAll(result: MethodResult): Promise<void> {
    try {
      await notificationManager.cancelAll();
      await reminderAgentManager.cancelAllReminders();
      this.reminderIds.clear();
      result.success(null);
    } catch (error) {
      result.error('CANCEL_ALL_ERROR', 'Unable to cancel all reminders', String(error));
    }
  }
}
