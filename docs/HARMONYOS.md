# HarmonyOS 接入说明

## 当前状态

Every ToDo 的 Dart 业务层、响应式 UI、MD3E 主题和仓储边界已经与平台解耦。仓库暂未提交 `ohos/` 宿主目录，因为标准 Flutter stable SDK 不包含 OHOS target，生成该目录需要 Flutter OHOS 工具链与 DevEco Studio 环境。

## 接入步骤

1. 安装团队确认的 Flutter OHOS SDK，并切换 `flutter` / `dart` 命令到该 SDK。
2. 安装 DevEco Studio、HarmonyOS SDK 与对应签名工具。
3. 在仓库根目录生成 OHOS 宿主：

   ```bash
   flutter create --platforms ohos .
   ```

4. 为 `shared_preferences` 配置 OHOS federated implementation，或在 OHOS 构建 profile 中通过 dependency override 指向团队维护的 `shared_preferences_ohos`。
5. 执行：

   ```bash
   flutter pub get
   flutter build hap
   ```

## 为什么业务代码不需要改

- `TodoItem`、`TodoDraft`、所有筛选与统计逻辑都在纯 Dart 领域层
- UI 只依赖 Flutter Widgets 与 `material_ui`
- 持久化通过 `TodoRepository` / `SettingsRepository` 抽象
- 触感反馈调用平台安全 API，不支持的平台会自然降级

## 验收清单

- [ ] 启动后能新增、编辑、完成、删除任务
- [ ] 强制关闭后任务与设置仍存在
- [ ] 快速模式切换后动效时长立即变化
- [ ] 横竖屏、不同窗口宽度下无溢出
- [ ] 系统“减少动态效果”生效
- [ ] 深色模式与中文日期显示正常