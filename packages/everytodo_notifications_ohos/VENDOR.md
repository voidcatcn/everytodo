# Every ToDo HarmonyOS notification bridge

This local plugin registers the `every_todo/notifications_ohos` MethodChannel,
publishes instant notices through `@ohos.notificationManager`, and schedules
one-shot reminders through `@ohos.reminderAgentManager`.

The API mapping follows the Apache-2.0
`ramonouyang/flutter_local_notifications_ohos` project, but the bridge is kept
local so the app can use its existing notification abstraction without changing
the Android/iOS plugin version.
