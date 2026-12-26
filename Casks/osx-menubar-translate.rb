cask "osx-menubar-translate" do
  version "1.2.8"
  sha256 "8e37ef8fff668ef63679f2332311a314c66369cb28c514c19e7185a3453828b9"

  url "https://github.com/zetxek/osx-menubar-translate/releases/download/v#{version}/TranslateMenu-#{version}.zip"
  name "Translate Menu.app"
  homepage "https://github.com/zetxek/osx-menubar-translate"

  livecheck do
    url "https://github.com/zetxek/osx-menubar-translate"
    strategy :github_releases
  end

  depends_on macos: :monterey

  app "Translate Menu.app"
end
