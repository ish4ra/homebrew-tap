cask "qvanta" do
  version "0.2.0-beta.3"
  sha256 "7963d666f13ab20f337f8c8a0b05f6354aa3e88265709158764ef9f68f02d3fa"

  url "https://github.com/ish4ra/qVanta/releases/download/v#{version}/qVanta-#{version}-macos-arm64.dmg"
  name "qVanta"
  desc "Modern, dark-first cross-platform BitTorrent client built on qBittorrent Enhanced Edition"
  homepage "https://github.com/ish4ra/qVanta"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-(?:beta|alpha|rc)\.\d+)?)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "qVanta.app"

  zap trash: [
    "~/Library/Application Support/qBittorrent",
    "~/Library/Caches/qBittorrent",
    "~/Library/Preferences/io.ish4ra.qVanta.plist",
    "~/Library/Preferences/org.qbittorrent.qBittorrent.plist",
  ]

  caveats <<~EOS
    qVanta is distributed free with ad-hoc signing (without a paid Apple Developer ID certificate).
    Clear macOS Gatekeeper quarantine once before first launch:
      xattr -cr /Applications/qVanta.app
  EOS
end
