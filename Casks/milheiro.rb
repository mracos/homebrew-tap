# frozen_string_literal: true

cask "milheiro" do
  version :latest
  sha256 :no_check

  url "https://github.com/mracos/milheiro/releases/latest/download/Milheiro.dmg"
  name "Milheiro"
  desc "Safari extension comparing LATAM flight prices in miles vs cash"
  homepage "https://github.com/mracos/milheiro"

  depends_on :macos

  app "Milheiro.app"

end
