[![CI Build](https://github.com/voidcatcn/everytodo/actions/workflows/ci.yml/badge.svg)](https://github.com/voidcatcn/everytodo/actions/workflows/ci.yml)
[![Flutter](https://img.shields.io/badge/Flutter-3.50.2-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![License](https://img.shields.io/badge/License-MPL_2.0-brightgreen.svg)](LICENSE)

# Every ToDo

> **把今天的下一步，放回眼前。**

Every ToDo 是一款本地优先的跨平台待办应用，使用 Flutter 与 Material Design 3 Expressive（MD3E）打造。打开应用，今天最值得做的事就在首屏；完成任务时，形状、色彩、动效与触感会一起给出恰到好处的回应。

无需账号，无需服务器。任务与设置保存在设备本地，覆盖手机、平板、桌面、Web 与 Wear OS 手表。从 16 种语言到 RTL，从快速模式到手表大触控目标，Every ToDo 都在做同一件事：让下一步更清楚，让完成更轻松。

## 预览

| 桌面端 | 移动端 |
| --- | --- |
| ![桌面端浅色预览](docs/screenshots/desktop.png) | ![移动端预览](docs/screenshots/mobile.png) |

![桌面端深色预览](docs/screenshots/desktop-dark.png)

## 体验亮点

### 打开就能决定下一步

- 首屏把任务卡、添加按钮和今日进度放在最醒目的位置，打开应用即可开始。
- 今日、即将到来、全部、已完成四个视图，覆盖从计划到回顾的完整节奏。
- 搜索、分类筛选与长按批量选择随手可用；底部操作框支持全选和批量删除。
- 顶部实时显示完成进度与连续完成天数，让每天的小进展看得见。

### 时间安排刚刚好

- 任务支持分类、优先级、日期、具体时间和备注。
- 预计耗时使用无级滑块，支持直接输入数字；每 10 分钟绘制刻度线，每 60 分钟显示时间标签。
- 支持每周指定星期、每月指定日期的重复任务，完成后自动生成下一次。
- 高优先级任务就是紧急任务，可配置具体时间、提前通知与系统级紧急提醒。

### 每次完成都有回应

- 完成任务时有 MD3 Checkbox 动画、SnackBar 鼓励提示与可选触感反馈。
- 使用 TabBarView 原生页面切换，以及 MD3E 的 Navigation、ChoiceChip、Checkbox 与 Material 反馈动画。
- 快速模式保留完整反馈，只把动效时长切换到 MD3E 的 100–200ms 短时长令牌。
- 自动尊重系统的“减少动态效果”设置，动效始终服务于清晰反馈。

### 每块屏幕都顺手

- 手机使用底部导航，平板与桌面使用侧边导航，手表使用全屏大按钮菜单。
- 手表模式提供圆屏安全边距、56dp 顶部操作与 64dp 主按钮，任务列表占据首屏主体。
- 启动时校验手机与手表构建目标；安装错版本时，会按当前平台弹出 Material、Cupertino 或手表全屏适配提示。
- 桌面端支持透明无额外碰撞区的置顶提醒，紧急任务可进入真正全屏接管。

### 数据留在自己手里

- 无需账号与网络，Todo 与设置保存在设备本地；Web 版本使用浏览器 `localStorage`。
- Todo 使用双副本持久化，任意副本损坏时会选择更新的有效数据，并保留损坏内容用于恢复。
- 写入失败后保留内存快照并提供重试入口，避免把未保存状态误报为成功。
- Web 构建本地打包 CanvasKit 与资源，CSP 不允许外部字体、第三方 CDN、分析或广告主机。
- 通知、精确闹钟、全屏 Intent 与 Android 可选无障碍能力均按需申请，无障碍仅服务于用户标记的紧急任务。

### 说你的语言，尊重你的阅读方向

- 支持 16 种语言：简体中文、繁體中文、English、Español、Français、Deutsch、Português、Русский、Italiano、Türkçe、العربية、हिन्दी、日本語、한국어、Bahasa Indonesia、Tiếng Việt。
- 阿拉伯语自动启用 RTL 布局。
- 自动识别繁体中文系统区域，也可以在设置中实时切换并持久化语言偏好。
- 不支持的系统语言安全回退到 English，避免出现混杂文案。

## 设计：MD3E 贯穿每一个细节

Every ToDo 使用 Flutter 官方 `material_ui` 包中的 MD3E 能力：

- `DynamicSchemeVariant.expressive` 生成表现力色彩方案
- `StyleVariant.material3Expressive` 启用 Expressive 按钮样式
- `Durations` 与 `Easing` 全部来自 Material 动效令牌
- MD3E 官方形状令牌、Material 状态过渡与组件动画
- 自动尊重系统的“减少动态效果”设置

所有 Flutter 界面颜色均来自 MD3E `ColorScheme` 角色，`lib/` 中没有十六进制色值或自定义 RGB 颜色。主题从 MD3 基线色彩角色生成 Expressive 方案。

快速模式保留全部视觉与触觉反馈，仅将动效持续时间切换到 MD3E 的 100–200ms 短令牌。

## 支持平台

| 平台 | 状态 | 说明 |
| --- | --- | --- |
| Android | 已支持 | 手机与平板验证构建 |
| iOS | 已支持 | Flutter stable，当前未签名 |
| macOS | 已支持 | `Every ToDo.app`，当前未签名 |
| Linux | 已支持 | x64 Release，保留启动器与共享库执行权限 |
| Windows | 已支持 | x64 Release，当前未签名 |
| HarmonyOS | 已接入构建 | Stage 模型宿主、本地通知与定时提醒 Agent，当前未签名 |
| Web | 已支持 | 纯静态部署，Todo 保存在浏览器 `localStorage`，无服务器依赖 |
| Wear OS（Android） | 已支持 | 独立手表 APK、圆屏安全边距、56/64dp 触控目标与构建目标校验 |
| watchOS / HarmonyOS 手表 | 路线图 | 共享手表自适应界面，原生打包与真机验收待对应平台工具链 |

HarmonyOS 工具链与插件步骤见 [docs/HARMONYOS.md](docs/HARMONYOS.md)，手表适配细节见 [docs/WATCH.md](docs/WATCH.md)。

## 快速开始

推荐使用 CI 固定的 Flutter `3.50.2`：

```bash
flutter pub get
flutter run
```

指定平台：

```bash
flutter run -d windows
flutter run -d macos
flutter run -d linux
flutter run -d android
flutter run -d ios
```

Android 手机/平板与 Wear OS 手表使用独立编译目标：

```powershell
flutter run -d android --dart-define=EVERY_TODO_DEVICE_TARGET=phone
flutter run -d android --dart-define=EVERY_TODO_DEVICE_TARGET=watch
```

未传入时默认为 `auto`，只用于本地开发，不触发设备不匹配提示。

Web 预览：

```bash
flutter run -d web-server --web-port 8080
```

Web 静态部署与 Cloudflare Workers Static Assets 配置见 [docs/WEB.md](docs/WEB.md)。

## 质量与 CI

常用检查命令：

```bash
python3 tool/release/preflight.py
flutter analyze --fatal-infos
flutter test
flutter build web --release --no-web-resources-cdn
```

当前仓库已通过：

| 检查 | 结果 |
| --- | --- |
| 正式发行预检 | 通过 |
| 静态分析 | 0 个问题 |
| 自动化测试 | 112 项全部通过 |
| Web Release 构建 | 成功 |
| Windows Release 构建 | 成功 |
| 依赖审计 | 83 个解析后的 Pub 包与 65 个 npm 包，0 个已知漏洞 |

GitHub Actions 工作流见 [`.github/workflows/ci.yml`](.github/workflows/ci.yml)。每次推送 `main`、提交 PR 或手动触发时，会运行完整质量门禁与平台构建矩阵：

| 作业 | 验证内容 |
| --- | --- |
| Quality | 正式发行预检、静态分析、测试与覆盖率 |
| Android | 手机/平板 APK 与 AAB 验证构建 |
| Wear OS | 手表布局测试、APK Manifest 校验与专用产物 |
| Web | 静态站点 Release，资源本地打包 |
| Windows / Linux | 桌面 Release 构建与产物归档 |
| macOS / iOS | macOS Release 与未签名 iOS `Runner.app` |
| HarmonyOS | 固定提交的 Flutter OHOS 工具链交叉编译 ARM64 HAP |

各平台 Artifact 保留 14 天。CI 固定 Flutter `3.50.2`，并将第三方 Action 锁定到具体提交 SHA。

当前数字签名暂缓：Android 验证构建使用 Flutter 默认 debug 签名以便安装测试，macOS、iOS、HarmonyOS 与 Windows 产物保持未签名；这些产物不能直接作为商店正式签名包提交。

## 架构

```text
lib/
  app/                     # 启动、依赖组装、主题、动效令牌
  core/                    # 纯 Dart 工具与设备检测
  features/
    todos/
      domain/              # TodoItem、TodoDraft、仓储接口
      data/                # SharedPreferences 仓储实现
      application/         # TodoController、视图模型
      presentation/        # 页面、编辑器、任务卡片、筛选
    settings/
      domain/              # AppSettings、设置仓储接口
      data/                # SharedPreferences 设置仓储
      application/         # SettingsController
      presentation/        # 设置页面
    notifications/
      domain/              # 提醒模型与平台通知服务接口
      data/                # Android / iOS / HarmonyOS 本地通知实现
      application/         # 提醒调度、去重与应用内接管状态
  l10n/                    # ARB 文案资源与 Flutter 本地化生成代码
  shared/
    layout/                # 手机、桌面与手表尺寸判定
    widgets/               # 跨功能视觉组件、手表选择器与反馈层
```

依赖方向保持清晰：

```text
presentation -> application -> domain <- data
```

领域层保持纯 Dart；数据层实现领域仓储接口；页面通过 Provider 消费 Controller。核心逻辑可以脱离界面测试，未来接入云同步或其他存储时，也可以替换仓储实现而保持业务规则稳定。提醒权限与平台行为见 [docs/NOTIFICATIONS.md](docs/NOTIFICATIONS.md)，完整架构说明见 [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)。

## 正式发行

正式版应用标识统一为 `top.meali.everytodo`；v0.6.0 及更早的公开产物属于预发布验证构建。

- [正式发行手册](docs/PRODUCTION_RELEASE.md)：包名、暂缓签名状态、验证构建与发布打包步骤
- [商店上架元数据](docs/STORE_METADATA.md)：双语文案、隐私/数据安全表单答案、权限说明与审核备注
- [隐私政策](PRIVACY.md)：中文与英文版本，正式上架前需托管为公开 HTTPS 页面
- [安全策略](SECURITY.md)：本地优先、权限边界与供应链硬化

当前数字签名暂缓，不配置正式签名密钥或证书；任何验证构建都不能冒充商店正式包。后续启用签名时，密钥、证书与商店凭据只能通过本地安全目录或 GitHub Environment Secrets 注入。

## 路线图

- HarmonyOS 真机生命周期、签名与商店分发联调
- HarmonyOS 通知点击深链与真机后台提醒验收
- watchOS / HarmonyOS 手表原生打包、通知与真机验收
- 手表端专注计时
- 可选的加密云同步
- 导入 / 导出与提醒重复规则
- 接入系统动态取色与更多 MD3E 形状方案

## 安全

依赖扫描、加固措施与残余风险见 [SECURITY.md](SECURITY.md)。

## License

MPL-2.0，详见 [LICENSE](LICENSE)。