# Security Policy

## Current posture

Every ToDo is a local-first task application.

- No account, authentication, analytics, telemetry, or application network API.
- Todo and settings data are stored through `shared_preferences`.
- Android release manifest does not request `INTERNET`.
- macOS release build runs with App Sandbox enabled.
- Web build bundles Flutter/CanvasKit resources locally and uses a Content Security Policy.

## Dependency scan

Checked on 2026-12-11:

- 123 resolved Pub and npm packages scanned against the OSV database
- 0 known vulnerabilities reported
- `npm audit` reports 0 vulnerabilities for runtime and development dependencies
- `provider` updated to `6.1.6`

Re-run with:

```bash
flutter pub outdated --no-dev-dependencies
```

For a full advisory scan, submit the resolved Pub package versions to the OSV API or an equivalent software composition analysis tool.

## Hardening in place

- Todo data uses two revisioned copies; loading selects the newest valid, most complete copy.
- Fully unreadable todo payloads are preserved under a recovery key and reported to the user.
- Malformed todo records are skipped individually while the original payload remains recoverable.
- Failed writes remain pending in memory and expose a retry action instead of being reported as saved.
- Duplicate or empty persisted todo IDs are repaired without dropping task content.
- HarmonyOS builds use a vendored `shared_preferences_ohos` plugin pinned by upstream commit and never embed signing secrets.
- Completing, reopening, undoing, and re-completing recurring tasks cannot accumulate duplicate next occurrences.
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
- HarmonyOS HAP artifacts are unsigned; real-device and signed-distribution security review remains required.
- A desktop or mobile device with compromised OS-level access can read application data.
- Multiple Web tabs are not transactionally merged; use one editing tab at a time.
- Flutter Web JavaScript builds require `unsafe-eval` in the current CSP; scripts remain same-origin.

## Reporting

Please report suspected vulnerabilities privately to the repository owner with:

- affected platform and version
- reproduction steps
- expected and actual impact
- any suggested mitigation

Do not include real personal task data in reports.