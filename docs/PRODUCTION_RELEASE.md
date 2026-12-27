# 正式版发行手册

本手册用于把 Every ToDo 的验证构建转换为可提交到应用商店或桌面分发渠道的正式版本。仓库只保存配置、模板和校验脚本，不保存任何私钥、证书、密码或商店凭据。

## 1. 正式标识与版本

- 正式应用标识：`com.voidcatcn.everytodo`
- 当前版本来源：`pubspec.yaml`、`lib/app/app_version.dart`、`ohos/AppScope/app.json5`
- 构建号：`pubspec.yaml` 中的 `+N`
- 所有平台使用同一正式标识；`RunnerTests` 仅追加测试后缀。
- v0.6.0 及更早的公开产物属于预发布验证构建，使用旧标识和测试签名，不能直接覆盖升级为正式签名版本。

正式上架前必须在 Google Play Console、App Store Connect 与 AppGallery Connect 中预留 `com.voidcatcn.everytodo`。应用标识在首个正式版本发布后不应再修改。

## 2. 验证构建与正式构建

公开 CI 仍会构建全平台验证产物，用于测试和内部验收：

- Android 验证构建必须显式设置 `EVERY_TODO_ALLOW_DEBUG_SIGNING=true`，才会使用 debug keystore。
- 未设置该变量且没有正式 keystore 时，Gradle 不会自动退回 debug 签名。
- 正式构建不得设置 `EVERY_TODO_ALLOW_DEBUG_SIGNING`，必须提供 release keystore，并在构建后通过 `apksigner` 或 `jarsigner` 验证。
- macOS Release 已启用 Hardened Runtime 与 App Sandbox，且不授予 network client entitlement。
- Web CSP 只允许同源资源、`data:`/`blob:` 资源与本地调试 WebSocket，不允许外部 HTTPS 主机或第三方字体。
- 当前 `.github/workflows/ci.yml` 只负责验证构建与未签名/测试签名产物；在正式签名 Secrets 准备完成前，它不会自动生成可商店提交的生产包。正式签名应通过本地安全环境或单独的受控 production workflow 完成。

## 3. 发行方必须提供的外部材料

### 账户与商店

- [ ] Google Play Console 应用记录与 `com.voidcatcn.everytodo` 应用 ID
- [ ] Apple Developer Program 团队、App Store Connect 应用记录与 `com.voidcatcn.everytodo` Bundle ID
- [ ] 华为 AppGallery Connect 应用记录与 HarmonyOS Bundle Name
- [ ] 已审核的商店文案、截图、年龄分级与数据安全表单
- [ ] 公开 HTTPS 隐私政策 URL（托管 [PRIVACY.md](../PRIVACY.md)）
- [ ] 可公开联系的支持邮箱与支持页面
- [ ] Web 正式域名与 HTTPS 证书（如通过 Cloudflare Workers Static Assets 发布）

### 签名材料

所有签名材料必须放在本地安全目录或 GitHub Environment `production` 的 Secrets 中，不能提交到 Git：

| 平台 | GitHub Secret | 用途 |
| --- | --- | --- |
| Android | `ANDROID_KEYSTORE_BASE64` | base64 编码的 release keystore |
| Android | `ANDROID_KEYSTORE_PASSWORD` | keystore 密码 |
| Android | `ANDROID_KEY_ALIAS` | 发布密钥别名 |
| Android | `ANDROID_KEY_PASSWORD` | 发布密钥密码 |
| Apple | `APPLE_TEAM_ID` | Apple Developer Team ID |
| Apple | `IOS_DISTRIBUTION_CERT_P12_BASE64` | iOS Distribution 证书 p12（base64） |
| Apple | `IOS_DISTRIBUTION_CERT_PASSWORD` | iOS Distribution 证书密码 |
| Apple | `IOS_PROVISIONING_PROFILE_BASE64` | App Store provisioning profile（base64） |
| Apple | `MACOS_DEVELOPER_ID_CERT_P12_BASE64` | Developer ID Application 证书 p12（base64） |
| Apple | `APPLE_ID` | 公证使用的 Apple ID |
| Apple | `APPLE_APP_SPECIFIC_PASSWORD` | App 专用密码 |
| Windows | `WINDOWS_CERT_PFX_BASE64` | 代码签名证书 PFX（base64） |
| Windows | `WINDOWS_CERT_PASSWORD` | PFX 密码 |
| HarmonyOS | `HARMONY_KEYSTORE_BASE64` | HarmonyOS keystore（base64） |
| HarmonyOS | `HARMONY_KEYSTORE_PASSWORD` | HarmonyOS keystore 密码 |
| HarmonyOS | `HARMONY_KEY_ALIAS` | HarmonyOS 密钥别名 |
| HarmonyOS | `HARMONY_KEY_PASSWORD` | HarmonyOS 密钥密码 |
| HarmonyOS | `HARMONY_PROFILE_BASE64` | AppGallery Connect 签名 Profile（base64） |

Web 部署如使用 Cloudflare，应单独配置 `CLOUDFLARE_API_TOKEN` 与账户 ID，不得写入仓库或 Web 产物。

在 GitHub 仓库中创建 `production` Environment，开启 Required reviewers，并只把正式签名 Secrets 绑定到该受保护环境；普通 PR 与验证 CI 不应读取生产签名材料。

## 4. 本地签名环境

### Android

推荐在 CI 中把 base64 keystore 解码到临时目录，再设置以下环境变量：

```bash
export ANDROID_KEYSTORE_PATH=/secure/path/every-todo-release.jks
export ANDROID_KEYSTORE_PASSWORD='...'
export ANDROID_KEY_ALIAS='every-todo'
export ANDROID_KEY_PASSWORD='...'
```

本地开发可复制 [android/key.properties.example](../android/key.properties.example) 为 `android/key.properties`。该文件、`*.jks`、`*.keystore` 均已加入 `.gitignore`。

如尚未创建发布密钥，可在安全目录生成并离线备份；不要复用 debug keystore：

```bash
mkdir -p android/release
keytool -genkeypair -v \
  -keystore android/release/every-todo-release.jks \
  -alias every-todo \
  -keyalg RSA -keysize 4096 -validity 10000
```

正式构建命令：

```bash
python3 tool/release/preflight.py
flutter build appbundle --release --dart-define=EVERY_TODO_DEVICE_TARGET=phone
flutter build apk --release --dart-define=EVERY_TODO_DEVICE_TARGET=phone
flutter build apk --release --dart-define=EVERY_TODO_DEVICE_TARGET=watch
```

签名验证：

```bash
apksigner verify --verbose --print-certs build/app/outputs/flutter-apk/app-release.apk
jarsigner -verify -strict build/app/outputs/bundle/release/app-release.aab
```

Android Studio 构建 Wear OS APK 后，还需再次用 `aapt2 dump xmltree` 确认 `android.hardware.type.watch` 与 `com.google.android.wearable.standalone`。正式上传 Google Play 的是已签名的 AAB；Wear OS 使用独立 watch 目标构建的已签名 APK。

### iOS

1. 在 Apple Developer 中为 `com.voidcatcn.everytodo` 创建 App Store provisioning profile。
2. 将模板 [ios/ExportOptions.plist.example](../ios/ExportOptions.plist.example) 复制为不进入 Git 的 `ios/ExportOptions.plist`，填写 Team ID 与 Profile 名称。
3. 在 macOS 上导入 Distribution 证书与 Profile。
4. 构建并归档：

```bash
flutter build ipa --release --export-options-plist=ios/ExportOptions.plist
```

5. 使用 Xcode Organizer 或 Transporter 上传 `build/ios/ipa/*.ipa`。
6. 在 App Store Connect 确认隐私政策 URL、数据收集声明、出口合规回答和审核备注。

### macOS

1. 在 Xcode 中为 Runner 选择 Developer ID Application 证书与 Team。
2. Release 配置已启用 Hardened Runtime，并保持 App Sandbox。
3. 构建后进行签名检查：

```bash
flutter build macos --release
codesign --verify --deep --strict --verbose=2 "build/macos/Build/Products/Release/Every ToDo.app"
```

4. 压缩、公证并装订：

```bash
ditto -c -k --sequesterRsrc --keepParent \
  "build/macos/Build/Products/Release/Every ToDo.app" \
  build/macos-notarize.zip
xcrun notarytool submit build/macos-notarize.zip \
  --apple-id "$APPLE_ID" \
  --team-id "$APPLE_TEAM_ID" \
  --password "$APPLE_APP_SPECIFIC_PASSWORD" \
  --wait
xcrun stapler staple "build/macos/Build/Products/Release/Every ToDo.app"
spctl --assess --type execute --verbose=4 "build/macos/Build/Products/Release/Every ToDo.app"
```

5. 公证通过后使用 `ditto -c -k --sequesterRsrc --keepParent` 重新打包正式 zip，不能复用未公证的压缩包。

### Windows

将 PFX 解码到临时目录，并对 Release 目录中的 exe 与 dll 逐一签名：

```powershell
& $signtool sign /fd SHA256 /tr https://timestamp.digicert.com /td SHA256 `
  /f $env:WINDOWS_CERT_PFX_PATH /p $env:WINDOWS_CERT_PASSWORD `
  build\windows\x64\runner\Release\every_todo.exe
Get-ChildItem build\windows\x64\runner\Release -Filter *.dll |
  ForEach-Object {
    & $signtool sign /fd SHA256 /tr https://timestamp.digicert.com /td SHA256 `
      /f $env:WINDOWS_CERT_PFX_PATH /p $env:WINDOWS_CERT_PASSWORD $_.FullName
  }
& $signtool verify /pa /v build\windows\x64\runner\Release\every_todo.exe
```

签名必须在压缩发布包之前完成。仓库不保存证书，也不会在 CI 中默认生成签名的 Windows 包。

### Linux

```bash
flutter build linux --release
python3 tool/release/package_release.py \
  --raw-dir build/release-input \
  --output-dir build/release-output
```

Linux zip 使用 `tool/release/package_release.py` 生成，以保留 `every_todo` 与 `lib/*.so` 的执行权限。若计划通过 Flathub、Snap、AppImage 或发行版仓库分发，还需要按对应渠道补充沙盒清单、仓库签名或包元数据；普通 zip 不包含这些发行渠道签名。

### HarmonyOS

1. 在 AppGallery Connect 创建应用与签名 Profile，绑定 `com.voidcatcn.everytodo`。
2. 在 DevEco Studio 的 Signing Configs 中配置 keystore、密钥别名与 Profile，或在受控 CI 中临时写入 `ohos/build-profile.json5` 的 `signingConfigs`。
3. 构建时不要使用 `--no-codesign`：

```bash
flutter build hap --release --target-platform=ohos-arm64
```

4. 仅上传经 AppGallery Connect 或 DevEco Studio 校验通过的签名 HAP；仓库 CI 生成的 `entry-default-unsigned.hap` 只能用于技术验证。

### Web

```bash
flutter build web --release --no-web-resources-cdn
```

部署要求：

- 只通过 HTTPS 发布；
- `index.html`、`flutter_bootstrap.js`、`flutter_service_worker.js` 使用 `no-cache` 或短缓存；
- 带哈希的静态资源使用长期缓存；
- 将 `PRIVACY.md` 托管为公开 HTTPS 页面；
- 确认生产页面 CSP 不包含外部字体、CDN、分析或广告主机。

Web 构建本身不包含签名材料。Cloudflare Workers Static Assets 部署见 [docs/WEB.md](WEB.md)。

## 5. 全平台回归预检

每次正式发版前执行：

```bash
flutter pub get
python3 tool/release/preflight.py
flutter analyze --fatal-infos
flutter test
flutter build web --release --no-web-resources-cdn
flutter build windows --release
```

并确认 GitHub Actions 的 `quality`、`android`、`watch`、`web`、`windows`、`linux`、`harmonyos`、`apple` 与 `ci-success` 全部通过。

## 6. 打包与 GitHub Release

1. 更新版本号与构建号，并同步所有版本文件。
2. 运行 `flutter gen-l10n`（如果修改 ARB）、`flutter analyze --fatal-infos` 与 `flutter test`。
3. 提交 `chore(release): 准备 vX.Y.Z`，推送 `main` 并创建 annotated tag `vX.Y.Z`。
4. 等待 CI 全部通过，下载全平台 Artifact：

```bash
gh run download <run-id> -D build/release-input
```

5. 使用仓库脚本生成标准发布包、权限与 SHA-256 校验值：

```bash
python3 tool/release/package_release.py \
  --raw-dir build/release-input \
  --output-dir build/release-output
```

6. 正式签名版本必须用对应平台的已签名产物替换验证包后重新打包；未签名 HAP、debug 签名 Android 包与未公证 macOS 包不得作为正式版上传。
7. 检查 `SHA256SUMS.txt`，再创建 GitHub Release 并上传：

```bash
gh release create vX.Y.Z build/release-output/* \
  --verify-tag \
  --title "Every ToDo vX.Y.Z" \
  --notes-file <release-notes.md> \
  --latest
```

## 7. 商店提交前检查

### Google Play

- [ ] 上传已签名 AAB；AAB 使用 `EVERY_TODO_DEVICE_TARGET=phone`
- [ ] 数据安全表单选择“不收集/不共享数据”
- [ ] 在无障碍声明中说明：仅用于高优先级紧急任务，仅监听本应用通知状态事件，不读取屏幕内容
- [ ] 提供 `POST_NOTIFICATIONS`、`SCHEDULE_EXACT_ALARM`、`USE_FULL_SCREEN_INTENT` 的用途说明
- [ ] 上传手机、平板商店截图与 1024×500 功能图
- [ ] 填写隐私政策 URL 与支持邮箱

### App Store / macOS

- [ ] iOS 上传已签名 IPA；macOS 上传已公证并装订的 App
- [ ] App Privacy 选择不收集数据
- [ ] 出口合规回答与 `ITSAppUsesNonExemptEncryption=false` 一致
- [ ] 在审核备注中说明无需登录，以及如何创建紧急提醒进行测试
- [ ] 为 iOS 提供 6.7 英寸与 iPad 截图；为 macOS 提供桌面截图

### AppGallery Connect

- [ ] 上传已签名 HAP
- [ ] 填写隐私政策、权限用途与数据安全说明
- [ ] 提供手机和平板截图
- [ ] 完成真机生命周期、后台提醒与通知点击验收

## 8. 正式上线前阻断项

以下项目依赖发行方账户与真实凭据，仓库无法代为完成：

- [ ] 注册并保留 `com.voidcatcn.everytodo`
- [ ] 准备 Android、Apple、Windows 与 HarmonyOS 正式签名材料
- [ ] 托管 `PRIVACY.md` 的公开 HTTPS 页面
- [ ] 填写真实支持邮箱、支持 URL 与商店文案
- [ ] 在签名真机上完成 Android 通知/无障碍霸屏、iOS 本地通知、HarmonyOS 后台提醒和 macOS 公证启动验收
- [ ] 完成商店隐私、年龄分级、出口合规与审核备注
- [ ] 使用正式签名产物完成最终回归后再创建正式 Release