cask "pen" do
  arch arm: "arm64", intel: "x64"

  version "2.0.5"
  sha256 arm:   "5b1a833b2dd3f90895f33a95a95db431252c3aaf9035ef073cc6b31614ebc090",
         intel: "e1f54aef0b64d86ac6313860cd80b94d62f12e46da0fb683a265e1242190c2b6"

  url "https://github.com/highagency/pen-desktop-releases/releases/download/v#{version}/Pen-#{version}-mac-#{arch}.dmg"
  name "pen.dev"
  desc "Design tool with .pen files and AI agent integration"
  homepage "https://www.pen.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Pen.app"

  zap trash: [
    "~/Library/Application Support/Pen",
    "~/Library/Caches/dev.pencil.desktop",
    "~/Library/Caches/dev.pencil.desktop.ShipIt",
    "~/Library/Caches/pen-updater",
    "~/Library/HTTPStorages/dev.pencil.desktop",
    "~/Library/Logs/Pen",
    "~/Library/Preferences/dev.pencil.desktop.plist",
    "~/Library/Saved Application State/dev.pencil.desktop.savedState",
  ]
end
