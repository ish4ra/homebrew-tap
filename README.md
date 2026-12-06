# ish4ra Homebrew Tap

Official [Homebrew](https://brew.sh) tap for open-source macOS apps by [Ishara Lakshan (`ish4ra`)](https://github.com/ish4ra).

## Available Casks

### [UnboundFS](https://github.com/ish4ra/UnboundFS)

A free, open-source (`GPL-2.0-or-later`) native macOS utility for Windows NTFS Read/Write without kernel extensions, without disabling SIP, and without a paid license.

```sh
brew install --cask ish4ra/tap/unboundfs
xattr -cr /Applications/UnboundFS.app
```

Or tap first:

```sh
brew tap ish4ra/tap
brew install --cask unboundfs
xattr -cr /Applications/UnboundFS.app
```

### Uninstall

Standard uninstall (keeps your settings and optional Passwordless helper):

```sh
brew uninstall --cask unboundfs
```

Complete wipe (also removes optional root helper, sudoers rule, local signing keychain, and preferences):

```sh
brew uninstall --cask --zap unboundfs
```
