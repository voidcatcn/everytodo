[![CI Build](https://github.com/voidcatcn/everytodo/actions/workflows/ci.yml/badge.svg)](https://github.com/voidcatcn/everytodo/actions/workflows/ci.yml)

# Every ToDo

> 每一件小事，都算数。

Every ToDo 是一个使用 Flutter 构建的跨平台待办应用。它以 Material Design 3 Expressive（MD3E）为核心视觉语言，以任务优先的紧凑信息层级、MD3E 形状令牌、表现力色彩和官方组件动效，让第一次打开就能直接处理任务。

## 功能

- **今日 / 即将到来 / 全部 / 已完成** 四种任务视图
- 任务新增、编辑、删除、完成与撤销
- 长按进入批量选择，底部操作框支持全选和批量删除
- 分类、优先级、日期、备注
- 预计耗时、具体时间与高优先级紧急提醒；耗时使用无级分钟滑块并支持数字输入
- 每周指定星期、每月指定日期的重复任务，完成后自动生成下一次
- 搜索与分类筛选
- 顶部即时显示今日进度与连续完成天数
- 完成任务时的 MD3 Checkbox 动画、SnackBar 鼓励提示与可选触感反馈
- 使用 TabBarView 原生页面切换，以及 MD3E 内建 Navigation、ChoiceChip、Checkbox 与 Material 反馈动画
- **快速模式**：只使用 MD3E 短时长与快曲线令牌
- 独立设置页面，支持浅色 / 深色 / 跟随系统
- 国际化支持：16 种主要语言、跟随系统与实时切换，语言偏好本地持久化
- 支持阿拉伯语 RTL，并自动识别简体 / 繁体中文系统区域
- 本地持久化，无需账号与网络；Todo 使用双副本、损坏恢复与写入失败重试
- 移动端系统本地通知、桌面端透明无额外碰撞区的屏幕置顶浮层；紧急任务支持真正全屏接管
- 响应式布局：手机底部导航、桌面侧边导航、手表全屏大按钮导航，任务列表始终占据首屏主体
- **手表模式**：圆屏安全边距、56dp 顶部操作与 64dp 主按钮、全屏视图菜单、全屏编辑器与步进式日期/时间选择器；启动时校验手机/手表构建目标，不匹配时按当前平台弹出适配提示

## 设计

Every ToDo 使用 Flutter 官方 `material_ui` 包中的 MD3E 能力：

- `DynamicSchemeVariant.expressive` 生成表现力色彩方案
- `StyleVariant.material3Expressive` 启用 Expressive 按钮样式
- `Durations` 与 `Easing` 全部来自 Material 动效令牌
- MD3E 官方形状令牌、Material 状态过渡与组件动画
- 自动尊重系统的“减少动态效果”设置

所有界面颜色均来自 MD3E `ColorScheme` 角色，不包含十六进制色值或自定义 RGB 颜色。主题从 MD3 基线色彩角色生成 Expressive 方案。

“快速模式”不会关闭反馈，而是切换到 MD3E 的 100–200ms 短时长令牌。

## 预览

| 桌面端 | 移动端 |
| --- | --- |
| ![桌面端浅色预览](docs/screenshots/desktop.png) | ![移动端预览](docs/screenshots/mobile.png) |

![桌面端深色预览](docs/screenshots/desktop-dark.png)

## 架构

```text
lib/
  app/                     # 启动、依赖组装、主题、动效令牌
  core/                    # 纯 Dart 工具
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
      presentation/        # 设置面板
    notifications/
      domain/              # 提醒模型与平台通知服务接口
      data/                # Android / iOS 本地通知实现
      application/         # 提醒调度、去重与应用内接管状态
  l10n/                    # ARB 文案资源与 Flutter 本地化生成代码
  shared/
    layout/                # 手机、桌面与手表尺寸判定
    widgets/               # 跨功能视觉组件、手表选择器与反馈层
```

依赖方向固定为：

```text
presentation -> application -> domain <- data
```

领域层不依赖 Flutter；数据层只实现领域仓储接口；页面通过 Provider 消费 Controller。未来接入云同步或其他设备时，可替换仓储实现而不重写业务核心。提醒权限与平台行为见 [docs/NOTIFICATIONS.md](docs/NOTIFICATIONS.md)。

更完整的说明见 [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)。

## 支持平台

| 平台 | 状态 | 说明 |
| --- | --- | --- |
| Android | 已生成 | Flutter stable |
| iOS | 已生成 | Flutter stable |
| macOS | 已生成 | Flutter stable |
| Linux | 已生成 | Flutter stable |
| Windows | 已生成 | Flutter stable |
| HarmonyOS | 已接入构建 | Stage 模型宿主、系统本地通知与定时提醒 Agent |
| Web | 已支持 | 纯静态部署，Todo 本地保存在浏览器 localStorage，不依赖服务器 |
| Wear OS（Android） | 已支持 | 独立运行声明、手机/手表构建目标校验、平台适配弹窗、圆屏安全边距、56/64dp 触控目标与专属 CI 产物 |
| watchOS / HarmonyOS 手表 | 路线图 | 共享手表自适应界面，原生打包与真机验收需对应平台工具链 |

HarmonyOS 工具链生成和插件替换步骤见 [docs/HARMONYOS.md](docs/HARMONYOS.md)，手表适配细节见 [docs/WATCH.md](docs/WATCH.md)。

## 运行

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

未传入时为 `auto`，仅用于本地开发，不会触发不匹配提示。

Web 预览与部署说明见 [docs/WEB.md](docs/WEB.md)，包含 Cloudflare Workers Static Assets 配置。

Web 预览：

```bash
flutter run -d web-server --web-port 8080
```

## 验证

```bash
python3 tool/release/preflight.py
flutter analyze
flutter test
flutter build web --release --no-web-resources-cdn
```

当前仓库已通过：

- `python3 tool/release/preflight.py`：通过
- `flutter analyze --fatal-infos`：0 个问题
- `flutter test`：112 项测试全部通过
- `flutter build web --release --no-web-resources-cdn`：构建成功
- `flutter build windows --release`：构建成功
- 依赖审计：83 个解析后的 Pub 包与 65 个 npm 包，0 个已知漏洞

## CI 构建

GitHub Actions 工作流见 [`.github/workflows/ci.yml`](.github/workflows/ci.yml)。每次推送 `main`、提交 PR 或手动触发时执行：

- `python3 tool/release/preflight.py`（正式发行结构与安全预检）
- `flutter analyze --fatal-infos`
- `flutter test --coverage`
- Android APK + AAB（验证构建，显式 opt-in debug 签名）
- Wear OS 手表专项测试、`EVERY_TODO_DEVICE_TARGET=watch` 构建、APK 清单校验与 `every-todo-wear-os-release` Artifact
- Web Release
- Windows Release
- Linux Release
- macOS Release
- iOS 未签名 Release
- HarmonyOS ARM64 未签名 HAP（容器交叉编译）

各平台构建产物会作为 Actions Artifact 保留 14 天。CI 固定 Flutter `3.50.2`，并固定第三方 Action 的提交 SHA。

注意：当前公开 CI 的 Android Release 是显式 opt-in 的 debug 签名验证包，仅用于 CI 与内部测试；正式版必须配置 release keystore，且不会隐式回退到 debug 签名。macOS、iOS 与 HarmonyOS 正式分发仍需 Apple Developer 证书、Provisioning Profile、公证流程与 HarmonyOS 签名材料。

## 正式发行

正式版统一使用应用标识 `com.voidcatcn.everytodo`；v0.6.0 及更早的公开产物属于预发布验证构建。

- [正式发行手册](docs/PRODUCTION_RELEASE.md)：签名凭据清单、各平台正式构建与验证步骤、打包与发布门禁
- [商店上架元数据](docs/STORE_METADATA.md)：双语文案、隐私/数据安全表单答案、权限说明与审核备注
- [隐私政策](PRIVACY.md)：中文与英文版本，正式上架前需托管为公开 HTTPS 页面
- [安全策略](SECURITY.md)：本地优先、权限边界与供应链硬化

正式构建不会隐式使用 debug 签名；缺少正式签名材料时应停止发布，而不是上传验证包。签名密钥、证书与商店凭据只通过本地安全目录或 GitHub Environment Secrets 注入。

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
