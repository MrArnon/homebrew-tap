cask "peroun" do
  arch arm: "aarch64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "05123874a7cb4fcd6fc75d4a4e644741d49870d45974eafb3b58b736e7f8ba26",
         intel: "6bf64e6e287e3d8c75e238f4cf0383cc2c512d5e91dd46f49d77948a62b81054"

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
