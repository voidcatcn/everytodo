package com.everytodo.every_todo

import android.content.ComponentName
import android.content.Intent
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

const val EXTRA_OPEN_URGENT_TODO_TAKEOVER = "open_urgent_todo_takeover"

class MainActivity : FlutterActivity() {
    private var notificationChannel: MethodChannel? = null
    private var pendingUrgentLaunch = false

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val deviceChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "every_todo/device",
        )
        deviceChannel.setMethodCallHandler { call, result ->
            if (call.method == "getDeviceType") {
                result.success(currentDeviceType())
            } else {
                result.notImplemented()
            }
        }

        val channel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "every_todo/notifications",
        )
        notificationChannel = channel
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "isAccessibilityEnabled" -> result.success(isAccessibilityServiceEnabled())
                "consumeUrgentLaunchRequest" -> {
                    val requested = pendingUrgentLaunch || consumeUrgentIntent(intent)
                    pendingUrgentLaunch = false
                    result.success(requested)
                }
                "openAccessibilitySettings" -> {
                    startActivity(Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS))
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        if (consumeUrgentIntent(intent)) {
            pendingUrgentLaunch = true
            notificationChannel?.invokeMethod("urgentLaunchRequested", null)
        }
    }

    private fun currentDeviceType(): String {
        val configuration = resources.configuration
        val uiModeType = configuration.uiMode and Configuration.UI_MODE_TYPE_MASK
        val isWatch = packageManager.hasSystemFeature(PackageManager.FEATURE_WATCH) ||
            uiModeType == Configuration.UI_MODE_TYPE_WATCH
        if (isWatch) return "watch"
        return if (configuration.smallestScreenWidthDp >= 600) "tablet" else "phone"
    }

    private fun consumeUrgentIntent(intent: Intent?): Boolean {
        if (intent?.getBooleanExtra(EXTRA_OPEN_URGENT_TODO_TAKEOVER, false) != true) {
            return false
        }
        intent.removeExtra(EXTRA_OPEN_URGENT_TODO_TAKEOVER)
        return true
    }

    private fun isAccessibilityServiceEnabled(): Boolean {
        val expected = ComponentName(this, UrgentTodoAccessibilityService::class.java)
        val enabledServices = Settings.Secure.getString(
            contentResolver,
            Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES,
        ) ?: return false
        return enabledServices
            .split(':')
            .mapNotNull(ComponentName::unflattenFromString)
            .any { it == expected }
    }
}
