# Web 部署与本地数据

Every ToDo 的 Web 版本是纯静态应用，不需要 API 或数据库服务器。

## 本地保存

Todo 和设置通过 `shared_preferences` 的 Web 实现保存到浏览器 `localStorage`：

- Todo 数据键：`every_todo.todos.v1`
- 设置数据键：`every_todo.settings.v1`
- Web 插件会在实际 localStorage 键名前添加 `flutter.` 前缀

数据只属于当前浏览器与当前站点 origin。刷新、关闭标签页或重新打开浏览器后仍会保留；清除站点数据会删除任务。localStorage 不加密，也不跨设备同步。

## 构建

```bash
flutter build web --release --no-web-resources-cdn
```

`--no-web-resources-cdn` 会把 CanvasKit 等 Flutter Web 资源一起打包，避免运行时依赖第三方 CDN。

## 本地预览

```bash
python -m http.server 8080 --directory build/web
```

访问 `http://127.0.0.1:8080`。

## 静态部署

将 `build/web` 的完整内容部署到任意静态托管，例如 Nginx、GitHub Pages、Cloudflare Pages 或对象存储静态站点。

部署要求：

- 使用 HTTPS
- `index.html` 与 `flutter_bootstrap.js` 使用 `no-cache` 或短缓存
- 带内容哈希的静态资源可使用长期缓存
- 不要单独部署 `main.dart.js` 而遗漏 `assets/` 与 `canvaskit/`
- 保持 `manifest.json`、`flutter_service_worker.js` 与图标同域可访问

## 离线与 PWA

Flutter 构建会生成 `flutter_service_worker.js`，并自动注册 Service Worker。由于 Web 资源已经本地打包，首次成功加载后可以离线打开。

浏览器仍要求首次通过 HTTPS 或 localhost 访问，Service Worker 才能启用。

## 已知限制

- localStorage 通常只有约 5–10 MB，不适合大量附件
- 不支持跨浏览器或跨设备同步
- 用户清除浏览器站点数据后无法恢复
- 不建议保存密码、Token 或其他机密信息