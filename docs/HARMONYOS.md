# HarmonyOS 接入说明

## 当前状态

Every ToDo 已提交 `ohos/` 宿主工程，并在 CI 中使用 OpenHarmony SIG 的 Flutter OHOS 工具链交叉编译 ARM64 HAP。

- Flutter OHOS 版本：`3.50.0+ohos-0.0.1-pre`
- HarmonyOS CLI：`6.x`
- Bundle：`top.meali.everytodo`
- 设备：手机与平板
- 本地存储：`shared_preferences_ohos`
- CI 产物：`every-todo-harmonyos-unsigned`

Flutter OHOS 目前仍是独立预览分支，不属于官方 Flutter stable。CI 固定到具体提交，避免上游分支变化导致不可重复构建。

## CI 构建

`.github/workflows/ci.yml` 中的 `HarmonyOS HAP cross-compile` 任务会：

1. 启动包含 HarmonyOS CLI、Node、JDK 和 Hvigor 的 Linux 容器
2. 拉取并缓存固定提交的 Flutter OHOS SDK
3. 解析 `shared_preferences_ohos` 本地插件
4. 从 Linux x64 交叉编译 HarmonyOS ARM64 Release
5. 上传未签名 HAP Artifact

核心命令：

```bash
flutter pub get
flutter build hap --release --no-codesign --target-platform=ohos-arm64
```

## 本地构建

需要 DevEco Studio / HarmonyOS Command Line Tools 和 Flutter OHOS SDK：

```bash
export PATH=/opt/flutter-ohos/bin:$PATH
export FLUTTER_ROOT=/opt/flutter-ohos

cp tool/ohos/pubspec_overrides.yaml pubspec_overrides.yaml
flutter --version
flutter pub get

# 第一次构建用于生成 oh_modules，随后补齐 API 24 的 ArkTS 类型兼容
flutter build hap --release --no-codesign --target-platform=ohos-arm64 || true
python3 tool/ohos/patch_flutter_embedding.py .
flutter build hap --release --no-codesign --target-platform=ohos-arm64
```

`patch_flutter_embedding.py` 只补 ArkTS 编译期缺失的 API 26 AutoFill 类型，并保留 API 26 设备上的真实运行时调用。

`pubspec_overrides.yaml` 只在 OHOS 工具链下生效，将 `material_ui` 与 `cupertino_ui` 固定到包含 `TargetPlatform.ohos` 的 CPF Flutter 分支；标准 Flutter 构建不会使用该文件。

产物位于：

```text
ohos/entry/build/default/outputs/default/
```

## 签名

当前正式数字签名暂缓。仓库 CI 只构建未签名 HAP，用于跨平台编译验证，不在仓库保存证书或密码。将来启用正式签名与商店发布时，需要在 DevEco Studio 或受控 CI 中配置：

- HarmonyOS signing certificate
- Profile
- Keystore 与密码

当前未签名 HAP 不得上传应用商店。后续启用签名时，请按 [正式版发行手册](PRODUCTION_RELEASE.md) 使用受保护生产环境注入签名材料，并确认构建命令不再带 `--no-codesign`。

## 数据持久化

`packages/shared_preferences_ohos` 是上游 Apache-2.0 实现的固定提交副本，详见 `packages/shared_preferences_ohos/VENDOR.md`。业务层仍通过 `TodoRepository` / `SettingsRepository` 接口工作，Web、桌面和移动端的数据完整性逻辑保持一致。

## 验收清单

- [x] `ohos/` Stage 模型宿主工程
- [x] 中英文应用名称与图标
- [x] `shared_preferences_ohos` 插件接线
- [x] Linux x64 到 HarmonyOS ARM64 的 Actions 交叉编译
- [x] 未签名 HAP 产物上传
- [ ] HarmonyOS 真机启动与生命周期验收
- [ ] 强制关闭后 Todo 与设置持久化验收
- [ ] 真机触感、减少动态效果和深色模式验收
- [ ] 正式签名与商店分发流程
