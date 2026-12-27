cask "peroun" do
  arch arm: "aarch64", intel: "x64"

  version "0.10.0"
  sha256 arm:   "0568bbb8ebc8c0f9a87bc31043daecb0901fb07a796b8d9c675dc1d85c8e4ab9",
         intel: "13ae4ba1fefe63404dcf94bdd1ac052b628f7762eb52d4cd32370d6c64a1727e"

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
