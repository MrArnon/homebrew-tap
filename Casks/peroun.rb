cask "peroun" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.1"
  sha256 arm:   "127f2451ac454762d5f6181c73f480fdc867f513fb456f42be53dce6ab08d3ff",
         intel: "bb19bc47713755fec5c61c9be9301f2761d8614bab86c2563ad4fe7e9cbcdd18"

  url "https://github.com/MrArnon/peroun/releases/download/v#{version}/Peroun_#{version}_#{arch}.dmg"
  name "Peroun"
  desc "Desktop app for running many AI agent and model sessions"
  homepage "https://github.com/MrArnon/peroun"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Peroun.app"

  zap trash: [
    "~/Library/Application Support/dev.peroun.desktop",
    "~/Library/Caches/dev.peroun.desktop",
    "~/Library/Saved Application State/dev.peroun.desktop.savedState",
    "~/Library/WebKit/dev.peroun.desktop",
  ]

  caveats <<~EOS
    Peroun is not signed by Apple yet, so macOS blocks the first launch.
    Open it once from System Settings > Privacy & Security > Open Anyway, or run:
      xattr -dr com.apple.quarantine "#{appdir}/Peroun.app"

    Peroun needs Node.js 22 or later and a supported AI agent command-line tool, installed and signed in.
  EOS
end
