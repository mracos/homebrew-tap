class AnarlogCli < Formula
  desc "CLI and local MCP server for Anarlog meeting notes"
  homepage "https://github.com/fastrepl/anarlog"
  version "2.0.22"
  license "MIT"

  # Upstream ships no standalone CLI build yet; the signed `anarlog-cli` sidecar
  # is lifted out of the desktop DMG, so it always matches that app release.
  # The build sandbox cannot mount a DMG (hdiutil: Device not configured), so
  # 7-Zip reads the HFS+ image instead.
  if Hardware::CPU.arm?
    url "https://github.com/fastrepl/anarlog/releases/download/desktop_v#{version}/anarlog-macos-aarch64.dmg",
        using: :nounzip
    sha256 "f35c36bab614b219d0522ef02be71ac096308984b57d517ec573ba252ca61196"
  end
  if Hardware::CPU.intel?
    url "https://github.com/fastrepl/anarlog/releases/download/desktop_v#{version}/anarlog-macos-x86_64.dmg",
        using: :nounzip
    sha256 "f640ea32fc7745c35b751f124440eeb5420c543f46abdba9525ce971dea9a85c"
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
