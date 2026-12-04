class Zacovim < Formula
  desc "Neovim-compatible terminal text editor (command: zvim)"
  homepage "https://github.com/zacostudio/homebrew-zacovim"
  version "0.1.3"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/zacostudio/homebrew-zacovim/releases/download/v#{version}/zvim-v#{version}-aarch64-apple-darwin.tar.gz"
  sha256 "01e51484bc1c988f8ce0a86face7d8ee646a4590e997865ef64b8da973a499ae"

  def install
    bin.install "zvim"
  end

  test do
    assert_match "zvim #{version}", shell_output("#{bin}/zvim --version")
  end
end
