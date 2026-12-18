# Every ToDo 架构说明

## 目标

Every ToDo 的核心目标不是把全部逻辑塞进页面，而是把“任务是什么”“任务如何保存”“任务如何展示”拆成三个稳定边界。

## 分层

### Domain

`lib/features/todos/domain`

- `TodoItem`：不可变任务实体
- `TodoDraft`：新增/编辑输入模型
- `TodoRecurrence`：每周/每月重复规则与下一次日期计算
- `TodoRepository`：持久化抽象
- `TodoReminder`：任务日期、提前分钟数与本地提醒时间的纯领域计算
- `TodoNotificationService`：系统通知、通知点击与 Android 紧急启动的平台边界

这一层是纯 Dart，不依赖 Flutter、插件或平台 API。

### Data

`lib/features/todos/data`

- `SharedPreferencesTodoRepository`
- `SharedPreferencesSettingsRepository`
- `PlatformNotificationService`：Android / iOS 原生本地通知与 Android MethodChannel
- `everytodo_notifications_ohos`：HarmonyOS `notificationManager` / `reminderAgentManager` 本地桥接
- `shared_preferences_ohos` 固定提交副本，为 HarmonyOS 提供本地键值存储

数据层负责序列化与持久化。更换为 SQLite、云同步或 HarmonyOS 原生存储时，只需实现同一仓储接口。

### Application

`lib/features/todos/application`

- `TodoController` 保存任务状态
- 视图过滤、排序、今日进度、连续天数均在这里完成
- 写操作通过串行写入队列持久化，避免快速操作造成旧快照覆盖新快照
- 每条快照带 revision 写入主副本与备份副本；加载时选择更高且更完整的有效副本
- 写入失败会保留最新待写快照，并通过 SnackBar 提供重试入口
- 加载时会修复重复或空 ID，在同一次提交内保持任务内容不丢失
- 完成周期任务时保留完成记录，并自动生成下一次实例；撤销或重新打开会回滚未完成的下一实例
- 批量删除通过一次状态提交完成，操作入口固定在底部浮动操作框
- 完成与选择状态使用 MD3 `Checkbox` 内建勾选动画
- `TodoNotificationController` 订阅任务与设置变化，重新同步提醒，并按任务 ID 与计划日期去重
- 桌面端提醒留在应用内；移动端系统通知点击会通过本地 payload 回到对应任务
- Android 无障碍启动信号只携带“打开紧急接管”意图，实际任务从本地任务列表匹配

`SettingsController` 同样只依赖 `SettingsRepository`。

### Notifications

`lib/features/notifications`

- 任务可设置具体本地时间；未设置时间时沿用当天 `09:00`，再减去提前分钟数
- 高优先级就是紧急任务，不再维护独立的紧急标记字段；旧 `isUrgent` 数据在加载时迁移为高优先级
- Android / iOS 使用 `flutter_local_notifications` 安排系统本地通知，并回传点击 payload
- HarmonyOS 通过本地原生插件安排系统本地通知与一次性 reminder Agent
- 桌面端通过独立置顶 Flutter 窗口在屏幕左上角显示提醒，不注册系统通知；平台不支持独立窗口时才回退到 `HomeShell` 应用内提醒
- 普通桌面提醒不抢焦点，紧急任务会切换到覆盖整个屏幕的置顶窗口
- 普通提醒窗口只覆盖消息卡片本身；Windows 使用原生圆角窗口区域塑造透明背景，卡片外没有额外碰撞区
- 同一任务、同一计划日期在进程内只展示一次；完成或删除任务会使待展示提醒失效
- Android 紧急通知使用全屏 Intent；无障碍服务识别本应用标记后启动 Activity，并通过 MethodChannel 交回 Flutter
- 所有平台行为由 `TodoNotificationService` 隔离，Controller 不依赖插件类型

### Presentation

`lib/features/todos/presentation`

- `HomeShell` 负责响应式导航外壳
- `SettingsPage` 是侧栏/底栏中的一级导航目的地，与“今日”共享同一应用壳，不使用返回键
- `TodoPage` 负责当前视图、筛选与搜索
- `TaskCard`、`TaskEditorSheet` 只处理交互与呈现
- `CelebrationOverlay` 独立管理正反馈覆盖层
- 桌面非紧急提醒从左侧滑入；紧急提醒使用不可误关闭的全屏接管弹窗

### Localization

`lib/l10n`

- `app_en.arb` 与 `app_zh.arb` 保存全部用户可见文案
- `flutter gen-l10n` 生成强类型的 `AppLocalizations`
- 语言偏好保存在 `AppSettings`，支持跟随系统与 16 种主要语言
- 阿拉伯语自动启用 RTL，`zh-TW/HK/MO` 自动匹配繁体中文
- 未支持的系统语言统一回退到 English
- 领域枚举不再携带展示文案，分类、优先级、重复规则与日期标签由表现层本地化
- `localization_policy_test.dart` 校验 16 份 ARB 的键与占位符一致，并阻止中文 UI 文案散落在 `l10n/` 之外

## 依赖方向

```text
presentation
    |
    +----> l10n
    |
    v
application <---- notifications
    |                  |
    v                  v
  domain <-------------+
    ^
    |
   data
```

`app/bootstrap.dart` 是唯一组装点：

1. 创建 SharedPreferences 实例
2. 创建仓储实现
3. 创建 Controller
4. 初始化状态
5. 注入 Provider
6. 启动 MaterialApp

## 响应式策略

- `< 840dp`：底部 `NavigationBar`，单列滚动内容
- `840dp - 1239dp`：`NavigationRail` + 单列内容
- `>= 1240dp`：展开式 `NavigationRail` + 任务优先的单列工作区
- 内容区最大宽度 980dp，避免超宽屏文字行长失控
- 进度、新建、搜索、筛选合并进顶部任务栏，任务卡从首屏顶部附近直接开始
- 分类筛选按需展开，不用常驻筛选区挤占任务空间

## 颜色策略

- 不声明任何十六进制色值或自定义 RGB 颜色
- 所有组件只消费 `ColorScheme` 的 MD3E 色彩角色
- 主题从框架 MD3 基线色彩角色生成 `DynamicSchemeVariant.expressive` 方案
- 过期、优先级、分类等语义分别使用 `errorContainer`、`tertiaryContainer`、`primary/secondary/tertiaryContainer` 角色

## 动效策略

`AppMotion` 只负责把 `material_ui` 的官方动效令牌映射为三种时长：

- `fast`
- `standard`
- `emphasized`

同时提供官方 `Easing.emphasizedDecelerate` / `Easing.emphasizedAccelerate`，并考虑：

1. 用户是否开启快速模式
2. 系统是否开启“减少动态效果”

应用不再自行实现关键帧、弹性计数或任务卡渐入。实际动效来自 MD3E/Material 组件本身：

- MD3 `Checkbox` 的勾选动画
- MD3 `ChoiceChip` 的选中动画
- `NavigationBar` / `NavigationRail` 的导航指示器动画
- `TabBarView` / `TabController` 的原生页面滑动和手势动画
- `Material` 的形状、抬升与 InkSparkle 反馈
- Expressive `IconButton` 与 `ElevatedButton`
- `AnimatedSize` / `AnimatedPadding` 使用官方 MD3E 时长与曲线令牌
- 应用内提醒使用 `AnimatedSlide` + `AppMotion`，紧急接管使用 MD3 `Dialog.fullscreen`

新增组件必须优先复用官方组件动效；确需组合动画时，也只能消费 `AppMotion` 中的 Material 令牌。
## 可测试性

- Controller 接受 `now` 与 `idGenerator` 注入
- 仓储通过接口替换为测试 Fake
- Widget 测试覆盖移动端、桌面端导航、一级设置页、16 语言渲染、RTL、语言实时切换、批量删除与周期计划入口
- 手表测试覆盖 240×240 与 192×192 小屏、56/64dp 触控目标、全屏菜单/编辑器与步进式日期时间选择器
- 提醒测试覆盖系统通知排程、通知点击、Android 紧急启动、桌面应用内提醒、去重与关闭提醒
- 分钟滑块测试覆盖 10 分钟磁吸区和超范围数字输入不回写 clamp
- Controller 测试覆盖周期任务生成、撤销和批量删除
- Domain 测试覆盖 JSON 往返、筛选、进度与持久化

## 扩展点

- 云同步：新增 `RemoteTodoRepository` 或组合仓储
- HarmonyOS：`ohos/` Stage 模型宿主、通知桥接与 Flutter OHOS 插件接线已接入；签名、通知点击深链与真机验收仍是发布前工作
- Wear OS 手表：共享 Domain + Application，自适应 Presentation 已接入；watchOS / HarmonyOS 手表原生打包仍属平台工具链工作
- 新平台提醒：实现 `TodoNotificationService`，无需修改提醒调度与 UI
