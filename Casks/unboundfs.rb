cask "unboundfs" do
  version "0.3.0-beta.1"
  sha256 "c5d914a19a27161012199cf284443e2c5179d9326b66014f95e31aca779b965c"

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
