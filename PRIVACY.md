# Every ToDo 隐私政策 / Privacy Policy

适用版本 / Applies to: Every ToDo 0.6.0 及后续版本 / Every ToDo 0.6.0 and later

## 中文

### 核心承诺

Every ToDo 是本地优先的待办应用。我们不收集、不上传、不出售或共享个人数据，也不要求创建账号。

- 没有账号系统、登录、云同步或应用服务器。
- 没有分析、遥测、广告 SDK 或跨应用追踪。
- 应用本身不发起任何外部网络请求。
- Todo 与设置只保存在当前设备或当前浏览器中。

### 本地保存的数据

为了提供待办与提醒功能，应用会在本机保存用户主动创建的内容，包括任务标题、备注、分类、优先级、日期、具体时间、重复规则、预计耗时、完成状态，以及主题、语言、提醒和动效设置。

这些数据通过系统提供的本地存储机制保存，例如 Android/iOS/HarmonyOS 的应用偏好存储、桌面端本地偏好存储，以及 Web 浏览器的 `localStorage`。我们无法从服务器读取这些数据。

### 系统权限与提醒

Every ToDo 只会在用户启用对应功能时请求系统权限：

- **通知**：发送本机定时任务提醒。
- **精确闹钟与开机恢复（Android）**：按用户设定的时间发送本地提醒。
- **全屏通知（Android）**：仅在用户将任务设为高优先级紧急任务时使用。
- **无障碍（Android，可选）**：由用户主动开启，仅监听本应用发出的通知状态事件，并通过应用专用标记启动 Every ToDo 的紧急任务页面。该能力不读取当前窗口内容，不读取其他应用界面，也不上传任何数据。
- **振动**：在用户启用触感反馈时使用。
- **HarmonyOS 本地通知与定时提醒 Agent**：发送本机任务提醒，不依赖远程推送。

用户可随时在系统设置或应用设置中关闭这些能力。任务标题与备注可能显示在系统通知或锁屏中；用户可通过系统隐私设置控制锁屏通知的显示方式。

### Web 版本

Web 版本只使用浏览器 `localStorage` 保存任务和设置。页面内容与 Flutter 资源随静态站点同源提供，不依赖第三方 CDN、远程字体或第三方统计服务。

静态托管服务商可能按照其自身政策记录标准 HTTP 访问信息，例如 IP 地址、浏览器类型和访问时间。这部分信息由托管服务商处理，不与应用中的任务数据关联。

### 数据删除

用户可以在应用内删除任务、清除浏览器站点数据，或在系统设置中清除应用数据/卸载应用。完成上述操作后，应用无法恢复被删除的本地数据。

### 数据共享与保留

Every ToDo 不向任何第三方出售、出租或共享应用数据，也不在自有服务器上保留数据。系统级备份由用户设备和操作系统设置决定；应用默认禁用 Android 云备份与设备迁移备份。

### 政策更新与联系

本政策随产品版本更新。如有隐私问题，请通过项目仓库提交 issue：

<https://github.com/voidcatcn/everytodo/issues>

正式上架时，发行方必须补充可公开联系的隐私邮箱，并托管本政策的公开 HTTPS 页面。

## English

### Core commitment

Every ToDo is a local-first task application. We do not collect, upload, sell, or share personal data, and we do not require an account.

- No account system, login, cloud sync, or application server.
- No analytics, telemetry, advertising SDKs, or cross-app tracking.
- The app itself does not make external network requests.
- Tasks and settings remain on the current device or in the current browser.

### Data stored locally

To provide task management and reminders, the app stores content created by the user on the local device, including task titles, notes, categories, priority, dates, specific times, recurrence rules, estimated duration, completion state, and preferences for theme, language, reminders, and motion.

This data is stored through local platform mechanisms, such as app preferences on Android, iOS, and HarmonyOS, local preferences on desktop systems, and browser `localStorage` on Web. We cannot read this data from a server.

### Permissions and reminders

Every ToDo requests system permissions only when the user enables the corresponding feature:

- **Notifications**: deliver locally scheduled task reminders.
- **Exact alarms and boot restoration (Android)**: deliver local reminders at the time selected by the user.
- **Full-screen notifications (Android)**: used only when the user marks a task as a high-priority urgent task.
- **Accessibility (Android, optional)**: enabled explicitly by the user. It listens only to notification-state events emitted by Every ToDo and launches the urgent-task view through an app-specific marker. It does not retrieve window content, inspect other apps, or transmit data.
- **Vibration**: used when haptic feedback is enabled.
- **HarmonyOS local notifications and reminder agent**: deliver local task reminders without remote push.

Users can disable these capabilities at any time in system settings or in the app. Task titles and notes may appear in system notifications or on the lock screen; users can control lock-screen visibility through operating-system privacy settings.

### Web version

The Web version stores tasks and settings only in browser `localStorage`. Page content and Flutter assets are served from the same static origin without third-party CDNs, remote fonts, or third-party analytics.

A static hosting provider may record standard HTTP request information under its own policy, such as IP address, browser type, and access time. That information is processed by the hosting provider and is not linked to task data by the app.

### Deletion

Users can delete tasks in the app, clear browser site data, or clear app data or uninstall the application in system settings. Deleted local data cannot be recovered by the app.

### Sharing and retention

Every ToDo does not sell, rent, or share app data with third parties and does not retain data on its own servers. Device-level backups are controlled by the user's device and operating-system settings; Android cloud and device-transfer backups are disabled by default.

### Updates and contact

This policy is updated with product releases. For privacy questions, open an issue in the project repository:

<https://github.com/voidcatcn/everytodo/issues>

Before store publication, the distributor must add a monitored public privacy email address and host this policy at a public HTTPS URL.