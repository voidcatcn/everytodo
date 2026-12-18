# 手表适配

Every ToDo 的手表适配以“下一步任务优先”和“大触控目标”为核心，不把手机界面等比缩小。

## 自动切换条件

- 当窗口最短边不超过 `300dp` 且最长边不超过 `480dp` 时启用手表模式。
- 常规手机、平板和桌面窗口保持原有导航与密度。
- 手表模式不锁定方向，并继续使用 `SafeArea` 与系统字体缩放。

## 启动设备类型校验

- 构建时通过 `--dart-define=EVERY_TODO_DEVICE_TARGET=...` 标记分发目标：`phone` 用于手机和平板标准包，`watch` 用于 Wear OS 手表包，未指定时为 `auto`。
- 启动首帧后会检测运行时设备类型：`watch`、`phone`、`tablet`、`desktop` 或 `web`。Android 通过 `every_todo/device` 平台通道读取 `FEATURE_WATCH`、`UI_MODE_TYPE_WATCH` 与 `smallestScreenWidthDp`；平台通道不可用时按窗口尺寸安全回退。
- `auto` 不会触发误报；`phone` 与所有非手表设备兼容；`watch` 只与手表设备兼容。
- 检测到不匹配时不会被误触遮罩或系统返回键关闭：手表设备使用 64dp 全屏适配弹窗，iOS 与 macOS 使用系统自适应 Cupertino 弹窗，Android、Windows、Linux 与 Web 使用 Material 弹窗。

## 布局与触控目标

- 顶部导航与添加操作使用 `56dp` 按钮，主要操作、任务完成按钮与确认按钮使用 `64dp`。
- 圆屏使用 `8–12dp` 的水平安全边距，避免文字与按钮贴近曲面边缘。
- 任务卡改为更紧凑的纵向结构，日期与具体时间拆成两个可读胶囊；过长标签使用省略而不是横向溢出。
- 任务卡不保留编辑小图标，点击卡片即可编辑；完成按钮独立保持 `64dp` 命中区域。
- 手表不显示底部五项导航栏，避免在窄屏上挤压为不可点击的小按钮。

## 导航与操作

- 顶部视图按钮打开全屏列表，以 `64dp` 按钮切换今日、即将到来、全部、已完成与设置。
- 同一列表提供搜索、筛选与批量选择入口，避免把手表首屏塞满次级操作。
- 批量选择模式顶部提供 `56dp` 退出与全选按钮，底部提供 `64dp` 删除操作。
- 设置页的主题选项改为纵向大按钮，语言选择使用全屏大按钮列表。
- 任务编辑器使用全屏布局：分类、优先级、重复规则与日期快捷项均为 `64dp` 纵向按钮。
- 日期与时间选择器使用步进按钮，确认按钮固定在底部，避免滚动后找不到确认操作。

## 平台状态

- **Wear OS（Android）**：Android Manifest 已声明 `android.hardware.type.watch` 为可选能力，并设置 `com.google.android.wearable.standalone=true`。标准 APK/AAB 使用 `EVERY_TODO_DEVICE_TARGET=phone`，手表 APK 使用 `EVERY_TODO_DEVICE_TARGET=watch`；错误安装时会在启动阶段给出当前设备对应的明确提示。
- **watchOS / HarmonyOS 手表**：共享同一套手表自适应界面，但原生打包、通知与真机验收仍需对应平台工具链。
- 手表模式不新增任何网络请求或权限；Todo 与设置继续保存在本地。

## 验证

- 组件测试覆盖 `240×240` 与 `192×192` 小屏无溢出。
- 测试检查顶部操作至少 `56dp`、主要按钮至少 `64dp`。
- 测试覆盖全屏视图菜单、设置语言选择、任务编辑器、日期/时间选择器与批量删除入口。
- 设备检测测试覆盖 Android 平台通道、窗口尺寸回退、匹配目标以及 Material、Cupertino、手表全屏三类弹窗。

## CI 构建

- GitHub Actions 的 `Wear OS watch` 作业运行手表布局测试与平台清单测试。
- Android 标准作业使用 `EVERY_TODO_DEVICE_TARGET=phone` 构建 APK/AAB；手表作业使用 `EVERY_TODO_DEVICE_TARGET=watch` 构建 Release APK。
- 手表作业使用 Android SDK 的 `aapt2 dump xmltree` 校验 APK 内包含可选手表硬件声明与 `com.google.android.wearable.standalone`。
- 验证通过后上传独立 Artifact `every-todo-wear-os-release`，并作为 `CI passed` 总门禁的一部分。