class Zacovim < Formula
  desc "Neovim-compatible terminal text editor (command: zvim)"
  homepage "https://github.com/zacostudio/zacovim"
  version "0.1.9"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/zacostudio/zacovim/releases/download/v#{version}/zvim-v#{version}-aarch64-apple-darwin.tar.gz"
  sha256 "9b90f78d31eb08aa4b90ef8f0e7ec1bb9373dd49e43186fb0e2593548ca9600b"

  def install
    bin.install "zvim"
  end

  test do
    assert_match "zvim #{version}", shell_output("#{bin}/zvim --version")
  end
end
