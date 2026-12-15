package com.everytodo.every_todo

import android.accessibilityservice.AccessibilityService
import android.app.Notification
import android.content.Intent
import android.os.SystemClock
import android.view.accessibility.AccessibilityEvent

class UrgentTodoAccessibilityService : AccessibilityService() {
    private var lastLaunchAt = 0L

    override fun onAccessibilityEvent(event: AccessibilityEvent?) {
        if (event?.eventType != AccessibilityEvent.TYPE_NOTIFICATION_STATE_CHANGED) return
        if (event.packageName?.toString() != packageName) return

        val notification = event.parcelableData as? Notification ?: return
        val title = notification.extras
            ?.getCharSequence(Notification.EXTRA_TITLE)
            ?.toString()
            .orEmpty()
        val eventText = buildString {
            event.text?.forEach { append(it).append(' ') }
            event.contentDescription?.let { append(it) }
        }
        val hasUrgentTitle = title.contains(URGENT_TITLE_MARKER)
        val hasUrgentTicker = eventText.contains(URGENT_TICKER)
        if (!hasUrgentTitle && !hasUrgentTicker) {
            return
        }

        // Accessibility only receives this app's notification event and opaque marker.
        // It does not inspect arbitrary notification text or the active app window.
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

    companion object {
        private const val URGENT_TITLE_MARKER = "\u200B\u200B"
        private const val URGENT_TICKER = "EVERY_TODO_URGENT"
    }
}
