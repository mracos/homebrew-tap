cask "toastty" do
  version "0.10.3"
  sha256 "84b3f6d0ab6a4f3c0d846559a8493b0f599969af0b6cc273f5aa1b20dfd65e17"

  url "https://github.com/figelwump/toastty/releases/download/v#{version}/Toastty-#{version}.dmg"
  name "Toastty"
  desc "Native terminal multiplexer built on libghostty"
  homepage "https://github.com/figelwump/toastty"

  livecheck do
    url "https://github.com/figelwump/toastty/releases/latest"
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Toastty.app"
end
