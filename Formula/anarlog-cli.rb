class AnarlogCli < Formula
  desc "CLI and local MCP server for Anarlog meeting notes"
  homepage "https://github.com/fastrepl/anarlog"
  version "2.0.20"
  license "MIT"

  # Upstream ships no standalone CLI build yet; the signed `anarlog-cli` sidecar
  # is lifted out of the desktop DMG, so it always matches that app release.
  # The build sandbox cannot mount a DMG (hdiutil: Device not configured), so
  # 7-Zip reads the HFS+ image instead.
  if Hardware::CPU.arm?
    url "https://github.com/fastrepl/anarlog/releases/download/desktop_v#{version}/anarlog-macos-aarch64.dmg",
        using: :nounzip
    sha256 "6821e3f1f8afaf54a248ae27b16b04127254273dea5eaa11705b7fa4ecc07021"
  end
  if Hardware::CPU.intel?
    url "https://github.com/fastrepl/anarlog/releases/download/desktop_v#{version}/anarlog-macos-x86_64.dmg",
        using: :nounzip
    sha256 "4887af95b17a7747662bdac14aaa74555d6221a0f98ccbc30e7479b91a539317"
  end

  livecheck do
    url :stable
    regex(/^desktop[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on "sevenzip" => :build
  depends_on macos: :sequoia

  def install
    sidecar = "Anarlog/Anarlog.app/Contents/MacOS/anarlog-cli"
    system "7zz", "x", "-y", "-o#{buildpath}", Dir["*.dmg"].first, sidecar
    bin.install sidecar => "anarlog"
  end

  def caveats
    <<~EOS
      The CLI reads the database the Anarlog app creates, so install and open
      the app once (brew install --cask anarlog).

      The app also copies its own CLI to ~/.local/bin/anarlog on launch; whichever
      comes first on PATH wins.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/anarlog --version")
    output = shell_output("#{bin}/anarlog --json --db-path #{testpath}/missing.db doctor", 1)
    assert_equal false, JSON.parse(output)["data"]["ready"]
  end
end
