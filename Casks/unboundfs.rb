cask "unboundfs" do
  version "0.2.0-beta.11"
  sha256 "1f31ed8f75094ae79ea5ecf5096e7bb3e827797312fd250640f4975af2472d65"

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
    Install with --no-quarantine or clear macOS Gatekeeper quarantine once:
      xattr -cr /Applications/UnboundFS.app

    Then grant Full Disk Access once in:
      System Settings -> Privacy & Security -> Full Disk Access
  EOS
end
