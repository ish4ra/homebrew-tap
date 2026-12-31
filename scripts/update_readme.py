#!/usr/bin/env python3
"""Generate README.md for ish4ra/homebrew-tap from every Casks/*.rb file."""

from __future__ import annotations

import re
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CASKS_DIR = ROOT / "Casks"
README_PATH = ROOT / "README.md"

MACOS_NAMES = {
    "ventura": "macOS 13 (Ventura)+",
    "sonoma": "macOS 14 (Sonoma)+",
    "sequoia": "macOS 15 (Sequoia)+",
    "tahoe": "macOS 26 (Tahoe)+",
}


@dataclass(frozen=True)
class CaskInfo:
    token: str
    name: str
    version: str
    desc: str
    homepage: str
    app_bundle: str
    arch: str
    macos_req: str
    caveats_lines: tuple[str, ...]
    has_zap: bool


def _extract_single(pattern: str, text: str, default: str = "") -> str:
    match = re.search(pattern, text, re.MULTILINE)
    return match.group(1).strip() if match else default


def parse_cask(path: Path) -> CaskInfo:
    text = path.read_text(encoding="utf-8")
    token = _extract_single(r'^\s*cask\s+"([^"]+)"', text, path.stem)
    name = _extract_single(r'^\s*name\s+"([^"]+)"', text, token)
    version = _extract_single(r'^\s*version\s+"([^"]+)"', text, "latest")
    desc = _extract_single(r'^\s*desc\s+"([^"]+)"', text, "")
    homepage = _extract_single(r'^\s*homepage\s+"([^"]+)"', text, f"https://github.com/ish4ra/{name}")
    app_bundle = _extract_single(r'^\s*app\s+"([^"]+)"', text, f"{name}.app")

    arch_raw = _extract_single(r'^\s*depends_on\s+arch:\s*:(\w+)', text, "")
    if arch_raw == "arm64":
        arch = "Apple Silicon (`arm64`)"
    elif arch_raw == "intel":
        arch = "Intel (`x86_64`)"
    else:
        arch = "Universal (`arm64` / `x86_64`)"

    macos_raw = _extract_single(r'^\s*depends_on\s+macos:\s*">=\s*:(\w+)"', text, "")
    macos_req = MACOS_NAMES.get(macos_raw, f"macOS {macos_raw}+" if macos_raw else "macOS")

    caveats_match = re.search(r"caveats\s+<<~EOS\n(.*?)\n\s*EOS", text, re.DOTALL)
    caveats_lines: list[str] = []
    if caveats_match:
        for line in caveats_match.group(1).splitlines():
            stripped = line.strip()
            if stripped:
                caveats_lines.append(stripped)

    has_zap = bool(re.search(r"^\s*zap\b", text, re.MULTILINE))

    return CaskInfo(
        token=token,
        name=name,
        version=version,
        desc=desc,
        homepage=homepage,
        app_bundle=app_bundle,
        arch=arch,
        macos_req=macos_req,
        caveats_lines=tuple(caveats_lines),
        has_zap=has_zap,
    )


def render_readme(casks: list[CaskInfo]) -> str:
    lines: list[str] = [
        "# ish4ra Homebrew Tap",
        "",
        "Official [Homebrew](https://brew.sh) tap for free, open-source macOS apps by [Ishara Lakshan (`ish4ra`)](https://github.com/ish4ra).",
        "",
        "## Quick Start",
        "",
        "```sh",
        "brew tap ish4ra/tap",
        "```",
        "",
        "## Available Casks",
        "",
        "| App | Cask | Latest Version | Architecture | Minimum macOS |",
        "| --- | --- | --- | --- | --- |",
    ]

    for c in casks:
        lines.append(
            f"| [{c.name}]({c.homepage}) | `ish4ra/tap/{c.token}` | `{c.version}` | {c.arch} | {c.macos_req} |"
        )

    lines.append("")

    for c in casks:
        needs_xattr = any("xattr -cr" in line for line in c.caveats_lines)
        xattr_cmd = f"xattr -cr /Applications/{c.app_bundle}"

        lines.extend([
            f"### [{c.name}]({c.homepage})",
            "",
            f"{c.desc}." if c.desc and not c.desc.endswith(".") else c.desc,
            "",
            "**Install:**",
            "",
            "```sh",
            f"brew install --cask ish4ra/tap/{c.token}",
        ])
        if needs_xattr:
            lines.append(xattr_cmd)
        lines.extend([
            "```",
            "",
            "**Upgrade:**",
            "",
            "```sh",
            "brew update",
            f"brew upgrade --cask ish4ra/tap/{c.token}",
        ])
        if needs_xattr:
            lines.append(xattr_cmd)
        lines.extend([
            "```",
            "",
            "**Uninstall:**",
            "",
            "```sh",
            f"brew uninstall --cask {c.token}        # keep settings",
        ])
        if c.has_zap:
            lines.append(f"brew uninstall --cask --zap {c.token}  # remove app and local preferences")
        lines.append("```")

        extra_notes: list[str] = []
        raw_extra = [
            line for line in c.caveats_lines
            if "xattr -cr" not in line
            and "Clear macOS Gatekeeper quarantine" not in line
            and "paid Apple Developer" not in line
        ]
        idx = 0
        while idx < len(raw_extra):
            note = re.sub(r"^Then\s+", "", raw_extra[idx])
            if note:
                note = note[0].upper() + note[1:]
            if note.endswith(":") and idx + 1 < len(raw_extra):
                extra_notes.append(f"{note} `{raw_extra[idx + 1]}`")
                idx += 2
            else:
                extra_notes.append(note)
                idx += 1
        if extra_notes:
            lines.extend(["", "**Post-install note:**", ""])
            for note in extra_notes:
                lines.append(f"- {note}")

        lines.append("")

    lines.extend([
        "## Notes on Gatekeeper (Unsigned / Ad-hoc Signed Free Apps)",
        "",
        "Apps in this tap are distributed free and open-source without a paid Apple Developer ID certificate. "
        "Because Homebrew 5.0+ removed `--no-quarantine`, run `xattr -cr /Applications/<AppName>.app` once after installing or upgrading.",
        "",
    ])

    return "\n".join(lines)


def main() -> None:
    cask_files = sorted(CASKS_DIR.glob("*.rb"), key=lambda p: p.stem.lower())
    casks = [parse_cask(path) for path in cask_files]
    README_PATH.write_text(render_readme(casks), encoding="utf-8")


if __name__ == "__main__":
    main()
