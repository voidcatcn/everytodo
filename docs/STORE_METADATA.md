# 商店上架元数据

本文件提供可直接填入应用商店的元数据草稿。带 `<...>` 的字段必须由发行方在提交前替换为真实信息。

## 通用信息

| 字段 | 内容 |
| --- | --- |
| 应用名称 | Every ToDo |
| 正式应用标识 | `com.voidcatcn.everytodo` |
| 版本 | `0.6.0`（构建号 `6`） |
| 主分类 | Productivity / 效率 |
| 次分类 | Utilities / 工具 |
| 支持 URL | `https://github.com/voidcatcn/everytodo/issues` |
| 隐私政策 URL | `<HTTPS_URL_TO_HOSTED_PRIVACY_MD>` |
| 支持邮箱 | `<STORE_SUPPORT_EMAIL>` |
| 销售模式 | `<FREE_OR_PAID>` |
| 是否包含广告 | 否 |
| 是否包含应用内购买 | 否 |
| 是否需要账号 | 否 |

## 中文商店文案

### 简短描述

无需账号与网络的本地待办，把今天最重要的事放在首屏，并用清晰的提醒帮你继续前进。

### 完整描述

Every ToDo 是一款本地优先、低干扰的跨平台待办应用，帮助你快速决定下一步做什么。

- 任务优先：打开即看到今天的待办，不把时间浪费在复杂导航上。
- 正反馈：完成任务时提供 Material Design 3 Expressive 动效、鼓励提示与可选触感反馈。
- 灵活规划：支持分类、优先级、日期、具体时间、预计耗时、备注与每周/每月重复任务。
- 紧急提醒：高优先级任务即紧急任务，可使用系统本地通知、桌面全屏提醒与 Android 可选无障碍霸屏。
- 本地存储：无需账号与服务器，Todo 和设置保存在设备本地；Web 使用浏览器 localStorage。
- 响应式布局：手机、平板、桌面与 Wear OS 手表使用各自的导航与触控布局。
- 国际化：支持 16 种语言，包括简体中文、繁体中文与阿拉伯语 RTL。
- 自由外观：支持浅色、深色、跟随系统与只保留快速动效的快速模式。

Every ToDo 不包含广告、分析 SDK 或跨应用追踪。

### 关键词

待办, 任务, 清单, 提醒, 日程, 效率, 本地存储, 离线, 跨平台, 手表

## English Store Copy

### Short description

A local-first, account-free to-do app that keeps today's next step front and center.

### Full description

Every ToDo is a local-first, low-distraction task companion that helps you decide what to do next.

- Task first: open the app and see today's tasks immediately without navigating a complex system.
- Positive feedback: Material Design 3 Expressive motion, encouraging confirmations, and optional haptics.
- Flexible planning: categories, priority, dates, specific times, estimated duration, notes, and weekly or monthly recurrence.
- Urgent reminders: high-priority tasks use local system notifications, full-screen desktop alerts, and optional Android accessibility takeover.
- Local storage: no account and no server; tasks and settings stay on your device, with browser localStorage on Web.
- Responsive layouts: dedicated navigation and touch targets for phones, tablets, desktops, and Wear OS watches.
- Internationalization: 16 languages, including Simplified and Traditional Chinese and Arabic RTL.
- Personal appearance: light, dark, system theme, and a fast-motion mode.

Every ToDo does not include ads, analytics SDKs, or cross-app tracking.

### Keywords

to do, task, checklist, reminder, planner, productivity, offline, local, cross platform, watch

## 隐私与数据安全表单

### 数据收集

- 是否收集用户数据：否
- 是否共享用户数据：否
- 是否使用第三方分析或广告 SDK：否
- 是否创建账号：否
- 是否传输任务内容：否
- 是否使用远程推送：否

### 本地存储的数据

- 任务标题、备注、分类、优先级、日期、时间、重复规则、预计耗时与完成状态
- 应用设置：主题、语言、提醒提前量、快速动效与触感偏好

### 权限用途

| 权限/能力 | 用途 |
| --- | --- |
| 通知 | 本机定时任务提醒 |
| 精确闹钟 | 按指定时间发送本地提醒 |
| 全屏 Intent | 仅高优先级紧急任务提醒 |
| 无障碍服务（Android，可选） | 检测本应用紧急通知标记并打开紧急任务页，不读取窗口内容 |
| 振动 | 用户开启触感反馈时的完成反馈 |
| HarmonyOS 提醒 Agent | 本机定时提醒，不连接远程推送 |
| 桌面置顶窗口 | 显示应用内提醒，不依赖系统通知 |

### 出口合规

应用不实现自定义加密，也不提供云同步。Apple 平台已声明 `ITSAppUsesNonExemptEncryption=false`。

## 审核备注

- 应用无需登录，首次启动即可进入今日任务页面。
- 任务和设置完全保存在本地，可离线使用。
- 审核提醒功能时：新建一个任务，将优先级设为高，设置 1–2 分钟后的具体时间，启用提醒并在设置中调整提前通知时间。
- Android 无障碍霸屏是可选能力，仅用于用户标记为高优先级的紧急任务；服务配置为 `canRetrieveWindowContent=false`，只监听本应用通知状态变化。
- 桌面与 Web 版本需要保持应用或页面运行才能触发本地提醒。

## 截图与素材清单

提交前应使用正式版本重新截取商店素材，避免出现旧版界面或测试数据：

- Android 手机截图：至少 4 张，展示今日、任务编辑、设置、紧急提醒
- Android 平板截图：至少 2 张
- Wear OS：如提交独立手表页，提供圆屏首页与任务操作截图
- iPhone：6.7 英寸截图最低 3 张
- iPad：12.9 英寸截图最低 2 张
- macOS：桌面浅色与深色截图
- HarmonyOS：手机与平板截图
- Google Play 功能图：1024×500
- 应用图标：使用仓库中已生成的品牌图标，不上传 Flutter 默认图标