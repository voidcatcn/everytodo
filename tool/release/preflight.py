#!/usr/bin/env python3
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
APP_ID = "com.voidcatcn.everytodo"
REQUIRED_DOCUMENTS = (
    "PRIVACY.md",
    "docs/PRODUCTION_RELEASE.md",
    "docs/STORE_METADATA.md",
    "ios/ExportOptions.plist.example",
    "android/key.properties.example",
)
REQUIRED_RELEASE_SECRETS = (
    "ANDROID_KEYSTORE_BASE64",
    "ANDROID_KEYSTORE_PASSWORD",
    "ANDROID_KEY_ALIAS",
    "ANDROID_KEY_PASSWORD",
    "APPLE_TEAM_ID",
    "IOS_DISTRIBUTION_CERT_P12_BASE64",
    "IOS_DISTRIBUTION_CERT_PASSWORD",
    "IOS_PROVISIONING_PROFILE_BASE64",
    "MACOS_DEVELOPER_ID_CERT_P12_BASE64",
    "APPLE_ID",
    "APPLE_APP_SPECIFIC_PASSWORD",
    "WINDOWS_CERT_PFX_BASE64",
    "WINDOWS_CERT_PASSWORD",
    "HARMONY_KEYSTORE_BASE64",
    "HARMONY_KEYSTORE_PASSWORD",
    "HARMONY_KEY_ALIAS",
    "HARMONY_KEY_PASSWORD",
    "HARMONY_PROFILE_BASE64",
)


def main() -> int:
    errors: list[str] = []

    def check(condition: bool, message: str) -> None:
        if not condition:
            errors.append(message)

    def read(relative: str) -> str:
        path = ROOT / relative
        check(path.is_file(), f"missing required file: {relative}")
        return path.read_text(encoding="utf-8") if path.is_file() else ""

    pubspec = read("pubspec.yaml")
    version_match = re.search(
        r"^version:\s*(\d+\.\d+\.\d+)\+(\d+)\s*$",
        pubspec,
        re.MULTILINE,
    )
    check(version_match is not None, "pubspec.yaml must use x.y.z+build versioning")
    if version_match is None:
        print_errors(errors)
        return 1
    version, build_number = version_match.groups()

    app_version = read("lib/app/app_version.dart")
    check(
        f"const appVersion = '{version}';" in app_version,
        "lib/app/app_version.dart is out of sync with pubspec.yaml",
    )

    ohos_app = parse_json(read("ohos/AppScope/app.json5"), "ohos/AppScope/app.json5", errors)
    if ohos_app:
        app = ohos_app.get("app", {})
        check(app.get("versionName") == version, "HarmonyOS versionName is out of sync")
        check(
            str(app.get("versionCode")) == build_number,
            "HarmonyOS versionCode is out of sync",
        )
        check(app.get("bundleName") == APP_ID, "HarmonyOS bundleName is incorrect")

    for relative in ("ohos/oh-package.json5", "ohos/entry/oh-package.json5"):
        package = parse_json(read(relative), relative, errors)
        if package:
            check(package.get("version") == version, f"{relative} version is out of sync")
            check(package.get("author") == "voidcatcn", f"{relative} author is incorrect")
            check(package.get("license") == "MPL-2.0", f"{relative} license is incorrect")

    android_gradle = read("android/app/build.gradle.kts")
    check(
        f'namespace = "{APP_ID}"' in android_gradle,
        "Android namespace must match the production application ID",
    )
    check(
        f'applicationId = "{APP_ID}"' in android_gradle,
        "Android applicationId must match the production application ID",
    )
    check(
        "com.everytodo" not in android_gradle,
        "Android Gradle still contains a pre-production application ID",
    )
    for env_name in (
        "ANDROID_KEYSTORE_PATH",
        "ANDROID_KEYSTORE_PASSWORD",
        "ANDROID_KEY_ALIAS",
        "ANDROID_KEY_PASSWORD",
        "EVERY_TODO_ALLOW_DEBUG_SIGNING",
    ):
        check(env_name in android_gradle, f"Android Gradle is missing {env_name}")
    check('create("release")' in android_gradle, "Android release signingConfig is missing")
    check(
        "else if (allowDebugSigning)" in android_gradle,
        "Android debug signing must be an explicit opt-in",
    )

    kotlin_root = ROOT / "android/app/src/main/kotlin" / APP_ID.replace(".", "/")
    for filename in ("MainActivity.kt", "UrgentTodoAccessibilityService.kt"):
        source = kotlin_root / filename
        check(source.is_file(), f"missing Android Kotlin source: {source.relative_to(ROOT)}")
        if source.is_file():
            check(
                f"package {APP_ID}" in source.read_text(encoding="utf-8"),
                f"{source.relative_to(ROOT)} package declaration is out of sync",
            )

    ios_project = read("ios/Runner.xcodeproj/project.pbxproj")
    check(
        f"PRODUCT_BUNDLE_IDENTIFIER = {APP_ID};" in ios_project,
        "iOS application bundle identifier is incorrect",
    )
    check(
        f"PRODUCT_BUNDLE_IDENTIFIER = {APP_ID}.RunnerTests;" in ios_project,
        "iOS test bundle identifier is incorrect",
    )
    check("com.everytodo" not in ios_project, "iOS project still contains a pre-production ID")
    ios_info = read("ios/Runner/Info.plist")
    check(
        "<key>ITSAppUsesNonExemptEncryption</key>\n\t<false/>" in ios_info
        or "<key>ITSAppUsesNonExemptEncryption</key>\r\n\t<false/>" in ios_info,
        "iOS Info.plist must declare ITSAppUsesNonExemptEncryption=false",
    )

    macos_info = read("macos/Runner/Info.plist")
    check(
        "<key>ITSAppUsesNonExemptEncryption</key>\n\t<false/>" in macos_info
        or "<key>ITSAppUsesNonExemptEncryption</key>\r\n\t<false/>" in macos_info,
        "macOS Info.plist must declare ITSAppUsesNonExemptEncryption=false",
    )
    macos_project = read("macos/Runner.xcodeproj/project.pbxproj")
    check(
        f"PRODUCT_BUNDLE_IDENTIFIER = {APP_ID}.RunnerTests;" in macos_project,
        "macOS test bundle identifier is incorrect",
    )
    check(
        "ENABLE_HARDENED_RUNTIME = YES;" in macos_project,
        "macOS release builds must enable hardened runtime",
    )
    check("com.everytodo" not in macos_project, "macOS project still contains a pre-production ID")
    macos_config = read("macos/Runner/Configs/AppInfo.xcconfig")
    check(
        f"PRODUCT_BUNDLE_IDENTIFIER = {APP_ID}" in macos_config,
        "macOS application bundle identifier is incorrect",
    )
    check("com.everytodo" not in macos_config, "macOS config still contains a pre-production ID")
    check("PRODUCT_NAME = Every ToDo" in macos_config, "macOS product name must be Every ToDo")
    macos_entitlements = read("macos/Runner/Release.entitlements")
    check(
        "com.apple.security.app-sandbox" in macos_entitlements,
        "macOS release entitlements must keep App Sandbox enabled",
    )
    check(
        "com.apple.security.network.client" not in macos_entitlements,
        "macOS release entitlements must not grant network client access",
    )

    linux_cmake = read("linux/CMakeLists.txt")
    check(
        f'set(APPLICATION_ID "{APP_ID}")' in linux_cmake,
        "Linux application ID is incorrect",
    )
    windows_resource = read("windows/runner/Runner.rc")
    check('VALUE "CompanyName", "voidcatcn" "\\0"' in windows_resource, "Windows company name is incorrect")
    check(
        'VALUE "ProductName", "Every ToDo" "\\0"' in windows_resource,
        "Windows product name is incorrect",
    )
    check("com.everytodo" not in windows_resource, "Windows resources still contain a pre-production ID")

    gitignore = read(".gitignore")
    for pattern in (
        "**/key.properties",
        "*.jks",
        "*.keystore",
        "*.p12",
        "*.pfx",
        "*.mobileprovision",
        "*.p7b",
    ):
        check(pattern in gitignore, f".gitignore must ignore signing material: {pattern}")

    for relative in REQUIRED_DOCUMENTS:
        check((ROOT / relative).is_file(), f"missing production release material: {relative}")

    release_doc = read("docs/PRODUCTION_RELEASE.md")
    for secret_name in REQUIRED_RELEASE_SECRETS:
        check(
            secret_name in release_doc,
            f"docs/PRODUCTION_RELEASE.md is missing secret reference: {secret_name}",
        )

    privacy = read("PRIVACY.md")
    check("不收集" in privacy and "do not collect" in privacy, "PRIVACY.md must state the no-collection policy")

    html = read("web/index.html")
    csp_match = re.search(
        r'<meta http-equiv="Content-Security-Policy" content="([^"]+)"',
        html,
    )
    check(csp_match is not None, "web/index.html must keep a Content-Security-Policy meta tag")
    if csp_match:
        csp = csp_match.group(1)
        check("default-src 'self'" in csp, "Web CSP must keep default-src 'self'")
        check("object-src 'none'" in csp, "Web CSP must keep object-src 'none'")
        check("form-action 'none'" in csp, "Web CSP must keep form-action 'none'")
        check("https://" not in csp, "Web CSP must not allow external HTTPS hosts")
        check("fonts.gstatic.com" not in csp, "Web CSP must not allow remote fonts")

    manifest = parse_json(read("web/manifest.json"), "web/manifest.json", errors)
    if manifest:
        check(manifest.get("name") == "Every ToDo", "Web manifest name is incorrect")
        check(manifest.get("short_name") == "Every ToDo", "Web manifest short_name is incorrect")

    ci = read(".github/workflows/ci.yml")
    check("python3 tool/release/preflight.py" in ci, "CI must run the release preflight")
    check(
        ci.count('EVERY_TODO_ALLOW_DEBUG_SIGNING: "true"') >= 3,
        "CI validation builds must explicitly opt in to debug signing",
    )

    if errors:
        print_errors(errors)
        return 1

    print(f"Release preflight passed for Every ToDo {version} (build {build_number}).")
    return 0


def parse_json(content: str, label: str, errors: list[str]) -> dict:
    try:
        value = json.loads(content)
    except json.JSONDecodeError as error:
        errors.append(f"{label} is not valid JSON: {error}")
        return {}
    if not isinstance(value, dict):
        errors.append(f"{label} must contain a JSON object")
        return {}
    return value


def print_errors(errors: list[str]) -> None:
    print("Production release preflight failed:", file=sys.stderr)
    for error in errors:
        print(f"- {error}", file=sys.stderr)


if __name__ == "__main__":
    raise SystemExit(main())