cask "qvanta" do
  version "0.2.0-beta.4"
  sha256 "b6a18dbf03a6dba90c6ba0794e06bd572838eda78fd48af1d0396c9c047dda05"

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
