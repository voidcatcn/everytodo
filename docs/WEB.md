# Web 部署与本地数据

Every ToDo 的 Web 版本是纯静态应用，不需要 API 或数据库服务器。

## 本地保存

Todo 和设置通过 `shared_preferences` 的 Web 实现保存到浏览器 `localStorage`：

- Todo 主数据键：`every_todo.todos.v1`
- Todo 备份键：`every_todo.todos.backup.v1`
- Todo 损坏恢复键：`every_todo.todos.recovery.v1`
- 设置数据键：`every_todo.settings.v1`
- Web 插件会在实际 localStorage 键名前添加 `flutter.` 前缀

Todo 使用带 revision 的双副本保存：先写入备份，再写入主数据。任一副本无法读取时，应用会选择 revision 更高且记录更多的有效副本。若所有副本都损坏，原始内容会保留在恢复键中，界面会明确提示，而不是静默显示空列表。

写入失败时，最新内存快照会保持为待写入状态，并显示“重试”操作。不要在多个标签页中同时编辑同一份 Todo，因为 localStorage 没有跨标签页事务合并。

## 构建

```bash
flutter build web --release --no-web-resources-cdn
```

`--no-web-resources-cdn` 会把 CanvasKit 等 Flutter Web 资源一起打包，避免运行时依赖第三方 CDN。生产 CSP 不允许外部 HTTPS 主机、远程字体或第三方脚本，只保留同源资源与本地调试 WebSocket。

## 本地预览

```bash
python -m http.server 8080 --directory build/web
```

访问 `http://127.0.0.1:8080`。

## Cloudflare Workers Static Assets

仓库已包含 assets-only Worker 的 `cloudflare.config.ts` 和 `package.json`，但不会自动部署。

```bash
npm install
npm run web:deploy:dry-run
```

确认无误后由部署人员执行：

```bash
npm run web:deploy
```

配置说明：

- Worker 名称：`every-todo-web`
- 部署目录：`build/web`
- 项目没有 Worker 运行时代码，只上传 Flutter 静态资源
- `cf deploy` 使用 `cloudflare.config.ts` 中的 Worker 名称与兼容日期
- 不在仓库中保存 `CLOUDFLARE_API_TOKEN` 或账户凭据

`cf` 当前要求 Node.js `^22.23.0`、`^24.22.0` 或 `^26.12.0`。部署前请用 `node --version` 确认。

## 静态部署

将 `build/web` 的完整内容部署到任意静态托管，例如 Nginx、GitHub Pages、Cloudflare Pages 或对象存储静态站点。

部署要求：

- 使用 HTTPS
- `index.html` 与 `flutter_bootstrap.js` 使用 `no-cache` 或短缓存
- 带内容哈希的静态资源可使用长期缓存
- 不要单独部署 `main.dart.js` 而遗漏 `assets/` 与 `canvaskit/`
- 保持 `manifest.json`、`flutter_service_worker.js` 与图标同域可访问
- 将 `PRIVACY.md` 托管为公开 HTTPS 隐私政策页面，并填写到应用商店后台

## 离线与 PWA

Flutter 构建会生成 `flutter_service_worker.js`，并自动注册 Service Worker。由于 Web 资源已经本地打包，首次成功加载后可以离线打开。

浏览器仍要求首次通过 HTTPS 或 localhost 访问，Service Worker 才能启用。

## 已知限制

- localStorage 通常只有约 5–10 MB，不适合大量附件
- 不支持跨浏览器或跨设备同步
- 用户清除浏览器站点数据后无法恢复
- 不建议保存密码、Token 或其他机密信息