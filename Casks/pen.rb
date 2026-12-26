cask "pen" do
  arch arm: "arm64", intel: "x64"

  version "2.0.6"
  sha256 arm:   "29973fe26af2c28088cada9320420f973b8ba71df178a548d25cf97c8cb387f6",
         intel: "53ff836f9a70ee6aaffd8ce11d76089a68f7bf41f981b74fbcc759d532848145"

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
