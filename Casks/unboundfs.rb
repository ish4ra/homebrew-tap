cask "unboundfs" do
  version "0.2.0-beta.12"
  sha256 "f5350dc1c792cf45d075d4b8fc050da2d7efbc0b3f3720da40e9dc44fb2f12af"

  url "https://github.com/ish4ra/UnboundFS/releases/download/v#{version}/UnboundFS-#{version}-macOS-universal.dmg"
  name "UnboundFS"
  desc "Free, open-source macOS NTFS Read/Write utility without kexts or SIP disable"
  homepage "https://github.com/ish4ra/UnboundFS"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-(?:beta|alpha|rc)\.\d+)?)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "UnboundFS.app"

  zap delete: [
        "/etc/sudoers.d/unboundfs",
        "/usr/local/libexec/unboundfs",
      ],
      trash:  [
        "~/Library/Application Support/UnboundFS",
        "~/Library/Preferences/io.github.ish4ra.UnboundFS.plist",
      ]

  caveats <<~EOS
    UnboundFS is distributed free without a paid Apple Developer certificate.
    Clear macOS Gatekeeper quarantine once before first launch:
      xattr -cr /Applications/UnboundFS.app

    Then grant Full Disk Access once in:
      System Settings -> Privacy & Security -> Full Disk Access
  EOS
end
