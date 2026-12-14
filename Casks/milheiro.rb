# frozen_string_literal: true

cask "milheiro" do
  version :latest
  sha256 :no_check

  url "https://github.com/mracos/milheiro/releases/latest/download/Milheiro.dmg"
  name "Milheiro"
  desc "Safari extension comparing LATAM flight prices in miles vs cash"
  homepage "https://github.com/mracos/milheiro"

  depends_on macos: :big_sur

  app "Milheiro.app"

  caveats <<~EOS
    Safari extension, signed with a Developer ID and notarized. To finish:

      1. Open Milheiro.app once, that is what registers the extension.
      2. Enable Milheiro in Safari > Settings > Extensions.

    Safari 18.4 or later lists it as is; older Safari also needs Safari >
    Settings > Developer > "Allow unsigned extensions".
  EOS
end
