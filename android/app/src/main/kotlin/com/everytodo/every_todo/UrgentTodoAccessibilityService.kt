package com.everytodo.every_todo

import android.accessibilityservice.AccessibilityService
import android.content.Intent
import android.os.SystemClock
import android.view.accessibility.AccessibilityEvent

class UrgentTodoAccessibilityService : AccessibilityService() {
    private var lastLaunchAt = 0L

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        if (event?.eventType != AccessibilityEvent.TYPE_NOTIFICATION_STATE_CHANGED) return

        val notificationText = buildString {
            event.text?.forEach { append(it).append(' ') }
            event.contentDescription?.let { append(it) }
        }
        val tickerText = event.tickerText?.toString().orEmpty()
        if (!notificationText.contains("\u200B\u200B") &&
            !tickerText.contains("EVERY_TODO_URGENT")) {
            return
        }

        // Accessibility only receives the notification event and opaque marker.
        // It does not inspect notification content or the active app window.
        val now = SystemClock.elapsedRealtime()
        if (now - lastLaunchAt < 5_000L) return
        lastLaunchAt = now

        val launchIntent = packageManager.getLaunchIntentForPackage(packageName) ?: return
        launchIntent.addFlags(
            Intent.FLAG_ACTIVITY_NEW_TASK or
                Intent.FLAG_ACTIVITY_CLEAR_TOP or
                Intent.FLAG_ACTIVITY_SINGLE_TOP or
                Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED,
        )
        launchIntent.putExtra(EXTRA_OPEN_URGENT_TODO_TAKEOVER, true)
        startActivity(launchIntent)
    }

    override fun onInterrupt() = Unit
}
