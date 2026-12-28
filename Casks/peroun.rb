cask "peroun" do
  arch arm: "aarch64", intel: "x64"

  version "0.12.0"
  sha256 arm:   "b35a5aab5de59f501a2284801eae094af3e2588d20b1a786c0d7f9278c084bb0",
         intel: "3c3966f579821a3b9c5cf791fcfaac782ed0d7773efde39fd4f47431ab487c5d"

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
