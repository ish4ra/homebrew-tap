# ish4ra Homebrew Tap

Official [Homebrew](https://brew.sh) tap for free, open-source macOS apps by [Ishara Lakshan (`ish4ra`)](https://github.com/ish4ra).

## Quick Start

```sh
brew tap ish4ra/tap
```

## Available Casks

| App | Cask | Latest Version | Architecture | Minimum macOS |
| --- | --- | --- | --- | --- |
| [qVanta](https://github.com/ish4ra/qVanta) | `ish4ra/tap/qvanta` | `0.2.0-beta.3` | Apple Silicon (`arm64`) | macOS 13 (Ventura)+ |
| [UnboundFS](https://github.com/ish4ra/UnboundFS) | `ish4ra/tap/unboundfs` | `0.3.0-beta.1` | Universal (`arm64` / `x86_64`) | macOS 14 (Sonoma)+ |

### [qVanta](https://github.com/ish4ra/qVanta)

Modern, dark-first cross-platform BitTorrent client built on qBittorrent Enhanced Edition.

**Install:**

```sh
brew install --cask ish4ra/tap/qvanta
xattr -cr /Applications/qVanta.app
```

**Upgrade:**

```sh
brew update
brew upgrade --cask ish4ra/tap/qvanta
xattr -cr /Applications/qVanta.app
```

**Uninstall:**

```sh
brew uninstall --cask qvanta        # keep settings
brew uninstall --cask --zap qvanta  # remove app and local preferences
```

### [UnboundFS](https://github.com/ish4ra/UnboundFS)

Free, open-source macOS NTFS Read/Write utility without kexts or SIP disable.

**Install:**

```sh
brew install --cask ish4ra/tap/unboundfs
xattr -cr /Applications/UnboundFS.app
```

**Upgrade:**

```sh
brew update
brew upgrade --cask ish4ra/tap/unboundfs
xattr -cr /Applications/UnboundFS.app
```

**Uninstall:**

```sh
brew uninstall --cask unboundfs        # keep settings
brew uninstall --cask --zap unboundfs  # remove app and local preferences
```

**Post-install note:**

- Grant Full Disk Access once in: `System Settings -> Privacy & Security -> Full Disk Access`

## Notes on Gatekeeper (Unsigned / Ad-hoc Signed Free Apps)

Apps in this tap are distributed free and open-source without a paid Apple Developer ID certificate. Because Homebrew 5.0+ removed `--no-quarantine`, run `xattr -cr /Applications/<AppName>.app` once after installing or upgrading.
