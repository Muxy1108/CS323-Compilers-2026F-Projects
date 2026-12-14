#!/usr/bin/env python3
"""Verify historical submission archives and record source/package identities."""

from __future__ import annotations

import csv
import hashlib
import json
import subprocess
from pathlib import Path
from zipfile import ZipFile


ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "benchmark_calibration/data"

VERSIONS = [
    {
        "version": "v0",
        "archive": "submission_v0.zip",
        "role": "extra baseline reference",
        "git_anchor": "ad5b25f",
        "git_archive_path": "submission_v0.zip",
        "snapshot": None,
    },
    {
        "version": "v1",
        "archive": "submission_v1.zip",
        "role": "requested historical version",
        "git_anchor": "ad5b25f",
        "git_archive_path": "submission_v1.zip",
        "snapshot": None,
    },
    {
        "version": "v2",
        "archive": "submission_v2.zip",
        "role": "requested historical version",
        "git_anchor": "1f1b747",
        "git_archive_path": "submission_V2.zip",
        "snapshot": None,
        "note": "The lowercase submission_v2.zip introduced at 244ceff has the same Git blob.",
    },
    {
        "version": "v3",
        "archive": "submission_v3.zip",
        "role": "requested historical version",
        "git_anchor": "ad6feed",
        "git_archive_path": "submission_v3.zip",
        "snapshot": None,
    },
    {
        "version": "v4",
        "archive": "submission_v4.zip",
        "role": "requested historical version",
        "git_anchor": "96b7dbc",
        "git_archive_path": "submission_v4.zip",
        "snapshot": None,
    },
    {
        "version": "v5",
        "archive": "submission_v5.zip",
        "role": "requested historical version",
        "git_anchor": "96b7dbc (working-tree package; not committed)",
        "git_archive_path": None,
        "snapshot": "forensics/v5a2/T",
        "note": "Byte-identical to forensics/v5a2/T/submission.zip and matches forensics/v6_b03/V5 sources.",
    },
    {
        "version": "v6.0",
        "archive": "forensics/v6_b03/build/M3L/submission.zip",
        "role": "requested historical version",
        "git_anchor": "96b7dbc (working-tree experiment)",
        "git_archive_path": None,
        "snapshot": "forensics/v6_b03/M3L",
        "note": "v6.0 M3L candidate; root submission_v6.zip is v6.1, not v6.0.",
    },
    {
        "version": "v6.1",
        "archive": "submission_v6.zip",
        "role": "requested historical version",
        "git_anchor": "96b7dbc (working-tree experiment)",
        "git_archive_path": None,
        "snapshot": "forensics/v6_1_b01_ipo/lab/D",
        "note": "Root submission_v6.zip is byte-identical to forensics/v6_1_b01_ipo/candidates/D/submission.zip.",
    },
]


def digest(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def zip_members(path: Path) -> dict[str, str]:
    with ZipFile(path) as archive:
        return {
            item.filename: digest(archive.read(item.filename))
            for item in archive.infolist()
            if not item.is_dir()
        }


def git(*args: str) -> bytes:
    return subprocess.check_output(["git", *args], cwd=ROOT)


def git_source_members(commit: str) -> dict[str, str]:
    output = git(
        "ls-tree", "-r", commit, "--", "Splc.g4", "src/main/java/impl"
    ).decode()
    result = {}
    for line in output.splitlines():
        meta, path = line.split("\t", 1)
        blob = meta.split()[2]
        if path == "Splc.g4" or path.endswith(".java"):
            result[path] = digest(git("show", blob))
    return result


def directory_members(root: Path) -> dict[str, str]:
    result = {}
    for path in sorted(root.rglob("*")):
        relative = str(path.relative_to(root))
        if path.is_file() and (
            relative == "Splc.g4"
            or relative.startswith("src/main/java/impl/") and path.suffix == ".java"
        ):
            result[relative] = digest(path.read_bytes())
    return result


def main() -> None:
    records = []
    member_rows = []
    for spec in VERSIONS:
        archive = ROOT / spec["archive"]
        members = zip_members(archive)
        if spec["git_archive_path"]:
            archive_bytes = git(
                "show", f"{spec['git_anchor']}:{spec['git_archive_path']}"
            )
            blob = git(
                "rev-parse", f"{spec['git_anchor']}:{spec['git_archive_path']}"
            ).decode().strip()
        else:
            archive_bytes = archive.read_bytes()
            blob = git("hash-object", spec["archive"]).decode().strip()
        source = (
            git_source_members(spec["git_anchor"].split()[0])
            if spec["git_anchor"]
            else {}
        )
        snapshot_path = spec.get("snapshot")
        if snapshot_path:
            source = directory_members(ROOT / snapshot_path)
        differences = sorted(
            path
            for path in members.keys() | source.keys()
            if members.get(path) != source.get(path)
        )
        record = {
            "version": spec["version"],
            "role": spec["role"],
            "archive": spec["archive"],
            "archive_sha256": digest(archive_bytes),
            "archive_git_blob": blob,
            "git_anchor": spec["git_anchor"],
            "source_snapshot": snapshot_path,
            "source_matches_package": not differences,
            "source_package_differences": differences,
            "note": spec.get("note", ""),
        }
        if spec["version"] == "v6.1":
            record["duplicate_archive"] = "forensics/v6_1_b01_ipo/candidates/D/submission.zip"
            record["duplicate_matches"] = (
                (ROOT / record["duplicate_archive"]).read_bytes()
                == archive_bytes
            )
        records.append(record)
        for name, value in sorted(members.items()):
            member_rows.append(
                {
                    "version": spec["version"],
                    "member": name,
                    "sha256": value,
                }
            )
    (DATA / "version_identity_table.json").write_text(
        json.dumps(records, indent=2) + "\n"
    )
    with (DATA / "version_members.csv").open("w", newline="") as stream:
        writer = csv.DictWriter(
            stream, fieldnames=["version", "member", "sha256"]
        )
        writer.writeheader()
        writer.writerows(member_rows)
    print(json.dumps(records, indent=2))


if __name__ == "__main__":
    main()
