# Security Policy

## Current posture

Every ToDo is a local-first task application.

- No account, authentication, analytics, telemetry, or application network API.
- Todo and settings data are stored through `shared_preferences`.
- Android release manifest does not request `INTERNET`.
- macOS release build runs with App Sandbox enabled.
- Web build bundles Flutter/CanvasKit resources locally and uses a Content Security Policy.

## Dependency scan

Checked on 2026-12-08:

- 57 Pub packages scanned against the OSV database
- 0 known vulnerabilities reported
- `material_ui`, `cupertino_ui`, and `vector_math` updated to their latest resolvable patch/minor versions

Re-run with:

```bash
flutter pub outdated --no-dev-dependencies
```

For a full advisory scan, submit the resolved Pub package versions to the OSV API or an equivalent software composition analysis tool.

## Hardening in place

- Malformed todo records are skipped individually instead of crashing the application.
- Invalid settings value types fall back to safe defaults.
- Android cloud/device backup is disabled for local task data.
- Web CSP restricts scripts, styles, images, frames, forms, and connections.
- Web CanvasKit resources are bundled locally with `--no-web-resources-cdn`.

Recommended Web build:

```bash
flutter build web --release --no-web-resources-cdn
```

## Residual risks

- Todo text is stored unencrypted in the platform app data store or Web localStorage.
- Do not store passwords, access tokens, recovery phrases, or other secrets as tasks.
- Web CJK fallback fonts may be fetched from `fonts.gstatic.com`; this host is explicitly allowlisted in the CSP. Bundle a local CJK font for strict offline/no-third-party deployments.
- Android debug/profile manifests include `INTERNET` for Flutter tooling. The release manifest does not.
- HarmonyOS requires a separate Flutter OHOS toolchain and platform security review before release.
- A desktop or mobile device with compromised OS-level access can read application data.

## Reporting

Please report suspected vulnerabilities privately to the repository owner with:

- affected platform and version
- reproduction steps
- expected and actual impact
- any suggested mitigation

Do not include real personal task data in reports.