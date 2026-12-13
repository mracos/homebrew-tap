cask "calendr" do
  version "1.26.4"
  sha256 "0c7d6cebb907be6342af882bb962902720046652ac5ee72e9fc32252c44254eb"

  url "https://github.com/pakerwreah/Calendr/releases/download/v#{version}/Calendr.zip"
  name "Calendr.app"
  homepage "https://github.com/pakerwreah/Calendr"

  livecheck do
    url "https://github.com/pakerwreah/Calendr"
    strategy :github_releases
  end

  depends_on macos: :sequoia

  app "Calendr.app"
end
