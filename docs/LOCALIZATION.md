# 国际化说明

Every ToDo 使用 Flutter 官方 `gen-l10n` 与 ARB 资源维护 UI 文案。语言可在设置页实时切换，偏好保存在 `AppSettings`。

## 支持语言

| 代码 | 语言 |
| --- | --- |
| `en` | English |
| `zh` | 简体中文 |
| `zh_Hant` | 繁體中文 |
| `es` | Español |
| `fr` | Français |
| `de` | Deutsch |
| `pt` | Português |
| `ru` | Русский |
| `it` | Italiano |
| `tr` | Türkçe |
| `ar` | العربية |
| `hi` | हिन्दी |
| `ja` | 日本語 |
| `ko` | 한국어 |
| `id` | Bahasa Indonesia |
| `vi` | Tiếng Việt |

## 语言解析

- 用户选择具体语言时直接使用对应 locale。
- 跟随系统时优先匹配系统语言和书写脚本。
- `zh-TW`、`zh-HK`、`zh-MO` 自动匹配 `zh_Hant`。
- 阿拉伯语自动启用 RTL。
- 不支持的系统语言回退到 English，避免误显示为其他语言。

## 文案规范

- 所有用户可见文案必须放在 `lib/l10n/app_*.arb`。
- 品牌名 `Every ToDo`、平台名和技术缩写保持原文。
- 语言选择器中的语言名称使用该语言的原生写法。
- 新增或修改文案时必须同步全部 16 份 ARB。
- 占位符必须逐语言保持一致，例如 `{count}`、`{date}`、`{streak}`。
- 不使用机器翻译批量覆盖已校对文案；各语言按产品术语和自然语气人工维护。

## 验证

```bash
flutter gen-l10n
flutter analyze
flutter test
```

`localization_policy_test.dart` 会检查：

- 16 份 ARB 的消息键完全一致。
- 每份 ARB 的占位符与模板完全一致。
- UI 中文文案没有散落在 `lib/l10n/` 之外。

`localization_test.dart` 会检查：

- 16 种语言均能渲染。
- 阿拉伯语为 RTL。
- 繁体中文系统 locale 正确解析。
- 设置页切换语言后立即生效并持久化。
