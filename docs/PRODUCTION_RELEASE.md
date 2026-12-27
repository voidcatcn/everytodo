# 正式版发行准备

本手册用于整理 Every ToDo 的正式发行材料。当前阶段的明确状态是：

- 正式应用包名：`top.meali.everytodo`
- 发布者标识：`meali`
- **数字签名暂缓**：暂不配置正式 keystore、Apple Developer 证书、Windows 代码签名证书或 HarmonyOS 发布签名。

仓库只保存配置、模板和校验脚本，不保存任何私钥、证书、密码或商店凭据。

## 1. 正式标识与版本

- 正式应用标识：`top.meali.everytodo`
- 当前版本来源：`pubspec.yaml`、`lib/app/app_version.dart`、`ohos/AppScope/app.json5`
- 构建号：`pubspec.yaml` 中的 `+N`
- 所有平台统一使用同一正式标识；`RunnerTests` 仅追加测试后缀。
- v0.6.0 及更早的公开产物属于预发布验证构建，使用旧标识和测试签名，不能直接覆盖升级为正式标识版本。

正式上架前必须在 Google Play Console、App Store Connect 与 AppGallery Connect 中预留 `top.meali.everytodo`。应用标识在首个正式版本发布后不应再修改。

## 2. 当前数字签名状态（暂缓）

当前不会执行正式数字签名，也不会在 CI 中要求签名密钥：

- Android Release 使用 Flutter 模板的 debug keystore，以便验证 APK/AAB 可以安装与运行。
- Android debug 签名只是验证构建方式，**不能**作为应用商店正式发布签名。
- macOS 与 iOS 产物保持未签名；macOS Release 仍保留 Hardened Runtime 与 App Sandbox 配置，待将来启用正式签名时生效。
- HarmonyOS HAP 保持未签名，仅用于技术验证。
- Web、Linux 和 Windows 当前也不执行代码签名或公证。
- `tool/release/preflight.py` 会确认当前没有误启用正式签名配置。
- `.gitignore` 继续阻止 `*.jks`、`*.keystore`、`*.p12`、`*.pfx`、`*.mobileprovision`、`*.p7b` 与 `key.properties` 被提交。

当前禁止将以下产物直接用于正式商店提交：

- Android debug 签名 APK/AAB
- macOS 未签名、未公证压缩包
- iOS 未签名 `Runner.app`
- HarmonyOS 未签名 HAP
- Windows 未签名可执行文件

## 3. 当前可执行的验证构建

每次修改后执行：

```bash
flutter pub get
python3 tool/release/preflight.py
flutter analyze --fatal-infos
flutter test
flutter build web --release --no-web-resources-cdn
flutter build windows --release
```

Android 验证构建：

```bash
flutter build apk --release --dart-define=EVERY_TODO_DEVICE_TARGET=phone
flutter build appbundle --release --dart-define=EVERY_TODO_DEVICE_TARGET=phone
flutter build apk --release --dart-define=EVERY_TODO_DEVICE_TARGET=watch
```

再由 GitHub Actions 的 `quality`、`android`、`watch`、`web`、`windows`、`linux`、`harmonyos`、`apple` 与 `ci-success` 验证全平台构建。

## 4. 打包与 GitHub Release

1. 更新版本号与构建号，并同步所有版本文件。
2. 运行 `flutter gen-l10n`（如果修改 ARB）、`python3 tool/release/preflight.py`、`flutter analyze --fatal-infos` 与 `flutter test`。
3. 提交版本变更，推送 `main` 并等待全平台 CI 通过。
4. 下载 CI Artifact：

```bash
gh run download <run-id> -D build/release-input
```

5. 生成统一的验证发行包、权限与 SHA-256 校验值：

```bash
python3 tool/release/package_release.py \
  --raw-dir build/release-input \
  --output-dir build/release-output
```

6. 检查 `SHA256SUMS.txt`。若发布的是验证构建，Release 标题和说明必须明确标注“验证构建 / 未正式签名”，不得描述为可直接提交商店的正式包。
7. 当前预检脚本和打包脚本不会生成签名密钥，也不会自动创建数字签名。

## 5. 正式商店发行前仍需完成

以下项目依赖发行方账户与真实信息，仓库无法代为完成：

- [ ] 在 Google Play、App Store Connect、AppGallery Connect 注册并保留 `top.meali.everytodo`
- [ ] 审核并填写 [商店上架元数据](STORE_METADATA.md)
- [ ] 将 [PRIVACY.md](../PRIVACY.md) 托管为公开 HTTPS 隐私政策页面
- [ ] 填写真实支持邮箱、支持 URL 与商店联系人
- [ ] 使用正式版本重新截取手机、平板、桌面与手表商店截图
- [ ] 完成年龄分级、数据安全、无障碍权限用途与出口合规表单
- [ ] 在真实设备完成 Android 通知/无障碍霸屏、iOS 本地通知、HarmonyOS 后台提醒与桌面提醒验收
- [ ] 待主人决定启用正式签名后，再配置各平台证书、密钥、公证与商店上传流水线

## 6. 将来启用正式数字签名时的检查项

启用签名前必须先更新本手册、`tool/release/preflight.py` 与测试，并确保签名材料只通过本地安全目录或 GitHub `production` Environment Secrets 注入：

- Android：release keystore、别名与密码，并使用 `apksigner` / `jarsigner` 验证产物。
- iOS：Distribution 证书、App Store provisioning profile 与 `ExportOptions.plist`。
- macOS：Developer ID Application 证书、Hardened Runtime、`notarytool` 公证与 `stapler` 装订。
- Windows：代码签名证书 PFX，并在压缩前用 `signtool` 签名 exe 与 dll。
- HarmonyOS：AppGallery Connect keystore、签名 Profile，并移除 `--no-codesign`。

任何情况下都不要把签名私钥、证书密码或商店凭据提交到仓库，也不要将验证构建冒充正式签名版本。