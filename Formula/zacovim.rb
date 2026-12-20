class Zacovim < Formula
  desc "Neovim-compatible terminal text editor (command: zvim)"
  homepage "https://github.com/zacostudio/zacovim"
  version "0.1.8"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/zacostudio/zacovim/releases/download/v#{version}/zvim-v#{version}-aarch64-apple-darwin.tar.gz"
  sha256 "c23928df2df36eb39d85b641dfc24a53dda8d3aeaada161beb3e46528678877c"

  def install
    bin.install "zvim"
  end

  test do
    assert_match "zvim #{version}", shell_output("#{bin}/zvim --version")
  end
end
