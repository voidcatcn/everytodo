# Security Policy

## Current posture

Every ToDo is a local-first task application.

- No account, authentication, analytics, telemetry, or application network API.
- Reminders are local-only; there is no remote push service or notification backend.
- Todo and settings data are stored through `shared_preferences`.
- Android release manifest does not request `INTERNET`.
- macOS release build runs with App Sandbox enabled.
- Web build bundles Flutter/CanvasKit resources locally and uses a Content Security Policy.

## Dependency scan

Latest formal-release preflight scan:

- 76 hosted Pub packages and 2 local path plugins resolved from `pubspec.lock`
- OSV `querybatch` returned 0 advisories across all 83 non-root resolved Pub packages
- 65 npm packages audited with `npm audit --omit=dev`
- `npm audit` reported 0 vulnerabilities for runtime and development dependencies
- `provider` is pinned at `6.1.6`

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
- Android notification scheduling uses the local `flutter_local_notifications` plugin only.
- Android urgent notification payloads contain local todo IDs, never personal data sent to a server.
- The accessibility service is restricted to notification-state events, cannot retrieve window content, and only acts on an Every ToDo marker or ticker.
- Desktop reminders never register a system notification; they use a separate in-process topmost overlay window shaped to the message card so the transparent area does not capture input.
- The HarmonyOS local notification bridge uses only `notificationManager` and `reminderAgentManager`; it has no network path.
- Web CSP restricts scripts, styles, images, fonts, frames, forms, and connections to the app origin and bundled assets; no remote font or CDN host is allowlisted.
- Web CanvasKit resources are bundled locally with `--no-web-resources-cdn`.
- Android release signing never falls back to the debug keystore implicitly; validation builds must set `EVERY_TODO_ALLOW_DEBUG_SIGNING=true`. Release keystores, certificates, profiles, and passwords are ignored by Git.
- Production application identifiers are unified as `com.voidcatcn.everytodo`; `tool/release/preflight.py` runs in CI to catch identifier, signing, CSP, and release-document drift.

Recommended Web build:

```bash
flutter build web --release --no-web-resources-cdn
```

## Residual risks

- Todo text is stored unencrypted in the platform app data store or Web localStorage.
- Do not store passwords, access tokens, recovery phrases, or other secrets as tasks.
- Web builds do not fetch remote fonts or CDN assets. CJK rendering uses locally installed system fonts, so glyph shapes may vary by operating system.
- Android debug/profile manifests include `INTERNET` for Flutter tooling. The release manifest does not.
- Android notification titles and notes may be visible on the lock screen unless the OS configuration hides notification content.
- Android exact scheduling, full-screen intents, and accessibility services are sensitive OS permissions and may be restricted by device vendors or app-store policy.
- Desktop and Web reminders require the app/tab to be running; no background service is installed.
- HarmonyOS notification tap/deep-link callbacks and real-device background delivery still require device acceptance testing.
- HarmonyOS HAP artifacts are unsigned; real-device and signed-distribution security review remains required.
- A desktop or mobile device with compromised OS-level access can read application data.
- Multiple Web tabs are not transactionally merged; use one editing tab at a time.
- Flutter Web JavaScript builds require `unsafe-eval` in the current CSP; scripts remain same-origin.

## Production signing

- Formal release credentials and store-account setup are listed in [docs/PRODUCTION_RELEASE.md](docs/PRODUCTION_RELEASE.md).
- No signing keys, certificates, provisioning profiles, or store credentials are stored in the repository.
- `tool/release/preflight.py` validates release identity, signing guards, CSP, version alignment, and required release material.
- Android validation artifacts use an explicit debug-signing opt-in. Production artifacts must be verified with `apksigner` or `jarsigner` before publication.
- macOS release builds enable Hardened Runtime and App Sandbox without network-client entitlement; formal distribution requires Developer ID signing and notarization.
- iOS, macOS, Windows, and HarmonyOS production artifacts must be signed with the distributor's own credentials before store submission.

## Reporting

Please report suspected vulnerabilities privately to the repository owner with:

- affected platform and version
- reproduction steps
- expected and actual impact
- any suggested mitigation

Do not include real personal task data in reports.
