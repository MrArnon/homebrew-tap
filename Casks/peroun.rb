cask "peroun" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.1"
  sha256 arm:   "0c51d8c34d3fdd172e26c1f78c91a3c65ea31abf07222acf254047818b4630db",
         intel: "ce84010b65d695f3b548588d7a2d893fdf7a11e607ecb1a4b0ac939e1356063c"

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
