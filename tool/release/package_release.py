#!/usr/bin/env python3
from __future__ import annotations

import argparse
import hashlib
import re
import shutil
import zipfile
from datetime import datetime
from pathlib import Path, PurePosixPath


def parse_json_version(pubspec: Path) -> str:
    match = re.search(
        r"^version:\s*(\d+\.\d+\.\d+)\+\d+\s*$",
        pubspec.read_text(encoding="utf-8"),
        re.MULTILINE,
    )
    if match is None:
        raise ValueError("pubspec.yaml does not contain an x.y.z+build version")
    return match.group(1)


def zip_time(path: Path) -> tuple[int, int, int, int, int, int]:
    value = datetime.fromtimestamp(path.stat().st_mtime)
    if value.year < 1980:
        return (1980, 1, 1, 0, 0, 0)
    return (value.year, value.month, value.day, value.hour, value.minute, value.second)


def add_file(zf: zipfile.ZipFile, archive_name: str, source: Path, mode: int) -> None:
    info = zipfile.ZipInfo(archive_name, date_time=zip_time(source))
    info.create_system = 3
    info.compress_type = zipfile.ZIP_DEFLATED
    info.external_attr = (mode & 0xFFFF) << 16
    with source.open("rb") as src, zf.open(info, "w") as dst:
        shutil.copyfileobj(src, dst, length=1024 * 1024)


def add_directory(zf: zipfile.ZipFile, archive_name: str, source: Path) -> None:
    info = zipfile.ZipInfo(archive_name.rstrip("/") + "/", date_time=zip_time(source))
    info.create_system = 3
    info.external_attr = ((0o040755 & 0xFFFF) << 16) | 0x10
    zf.writestr(info, b"")


def add_tree(
    zf: zipfile.ZipFile,
    source_dir: Path,
    *,
    prefix: str = "",
    mode_for=None,
) -> None:
    entries = sorted(
        source_dir.rglob("*"),
        key=lambda item: item.relative_to(source_dir).as_posix(),
    )
    for item in entries:
        relative = item.relative_to(source_dir).as_posix()
        archive_name = prefix + relative
        if item.is_dir():
            add_directory(zf, archive_name, item)
            continue
        mode = mode_for(relative) if mode_for is not None else 0o100644
        add_file(zf, archive_name, item, mode)


def linux_mode(relative: str) -> int:
    if relative == "every_todo" or relative.startswith("lib/"):
        return 0o100755
    return 0o100644


def ios_mode(relative: str) -> int:
    if relative == "Runner" or relative.endswith(".dylib"):
        return 0o100755
    parts = PurePosixPath(relative).parts
    if len(parts) >= 2 and parts[-2].endswith(".framework"):
        framework_name = parts[-2][: -len(".framework")]
        if parts[-1] == framework_name:
            return 0o100755
    return 0o100644


def validate_zip(path: Path) -> None:
    with zipfile.ZipFile(path) as zf:
        bad = zf.testzip()
        if bad is not None:
            raise RuntimeError(f"CRC mismatch in {path}: {bad}")


def create_archive(output_dir: Path, name: str, builder) -> Path:
    destination = output_dir / name
    with zipfile.ZipFile(
        destination,
        "w",
        compression=zipfile.ZIP_DEFLATED,
        compresslevel=6,
        allowZip64=True,
    ) as zf:
        builder(zf)
    validate_zip(destination)
    return destination


def single_file(raw_dir: Path, relative: str) -> Path:
    path = raw_dir / relative
    if not path.is_file():
        raise FileNotFoundError(f"missing release artifact: {path}")
    return path


def main() -> int:
    repo_root = Path(__file__).resolve().parents[2]
    parser = argparse.ArgumentParser(
        description="Package Every ToDo GitHub Actions artifacts for a GitHub Release."
    )
    parser.add_argument(
        "--version",
        default=None,
        help="Release version without the v prefix; defaults to pubspec.yaml.",
    )
    parser.add_argument(
        "--raw-dir",
        type=Path,
        default=Path("build/release-input"),
        help="Directory containing artifacts downloaded by gh run download.",
    )
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path("build/release-output"),
        help="Directory that receives release zip files and SHA256SUMS.txt.",
    )
    args = parser.parse_args()

    version = args.version or parse_json_version(repo_root / "pubspec.yaml")
    raw_dir = (repo_root / args.raw_dir).resolve()
    output_dir = (repo_root / args.output_dir).resolve()
    output_dir.mkdir(parents=True, exist_ok=True)

    android = raw_dir / "every-todo-android-release"

    def build_android(zf: zipfile.ZipFile) -> None:
        add_file(
            zf,
            "app-release.apk",
            single_file(android, "flutter-apk/app-release.apk"),
            0o100644,
        )
        add_file(
            zf,
            "app-release.aab",
            single_file(android, "bundle/release/app-release.aab"),
            0o100644,
        )

    create_archive(output_dir, f"EveryToDo-{version}-android.zip", build_android)
    create_archive(
        output_dir,
        f"EveryToDo-{version}-wear-os.zip",
        lambda zf: add_file(
            zf,
            "every-todo-wear-os.apk",
            single_file(raw_dir, "every-todo-wear-os-release/every-todo-wear-os.apk"),
            0o100644,
        ),
    )
    create_archive(
        output_dir,
        f"EveryToDo-{version}-web.zip",
        lambda zf: add_tree(zf, raw_dir / "every-todo-web-release"),
    )
    create_archive(
        output_dir,
        f"EveryToDo-{version}-windows.zip",
        lambda zf: add_tree(zf, raw_dir / "every-todo-windows-release"),
    )
    create_archive(
        output_dir,
        f"EveryToDo-{version}-linux.zip",
        lambda zf: add_tree(
            zf,
            raw_dir / "every-todo-linux-release",
            mode_for=linux_mode,
        ),
    )
    create_archive(
        output_dir,
        f"EveryToDo-{version}-harmonyos-unsigned.zip",
        lambda zf: add_file(
            zf,
            "entry-default-unsigned.hap",
            single_file(
                raw_dir,
                "every-todo-harmonyos-unsigned/entry-default-unsigned.hap",
            ),
            0o100644,
        ),
    )
    create_archive(
        output_dir,
        f"EveryToDo-{version}-ios-unsigned.zip",
        lambda zf: add_tree(
            zf,
            raw_dir / "every-todo-ios-unsigned",
            prefix="Runner.app/",
            mode_for=ios_mode,
        ),
    )

    macos_sources = sorted((raw_dir / "every-todo-macos-release").glob("*.zip"))
    if len(macos_sources) != 1:
        raise RuntimeError("expected exactly one macOS artifact zip")
    macos_destination = output_dir / f"EveryToDo-{version}-macos-unsigned.zip"
    shutil.copy2(macos_sources[0], macos_destination)
    validate_zip(macos_destination)

    archives = sorted(
        output_dir.glob(f"EveryToDo-{version}-*.zip"),
        key=lambda item: item.name,
    )
    if len(archives) != 8:
        raise RuntimeError(f"expected 8 release archives, found {len(archives)}")
    for archive in archives:
        validate_zip(archive)

    checksum_lines = []
    for archive in archives:
        digest = hashlib.sha256(archive.read_bytes()).hexdigest()
        checksum_lines.append(f"{digest}  {archive.name}")
    (output_dir / "SHA256SUMS.txt").write_text(
        "\n".join(checksum_lines) + "\n",
        encoding="utf-8",
        newline="\n",
    )

    for archive in archives:
        print(f"{archive.name}: {archive.stat().st_size} bytes")
    print("Packaged 8 archives and SHA256SUMS.txt")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())