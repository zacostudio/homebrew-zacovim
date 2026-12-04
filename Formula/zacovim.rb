class Zacovim < Formula
  desc "Neovim-compatible terminal text editor (command: zvim)"
  homepage "https://github.com/zacostudio/homebrew-zacovim"
  version "0.1.4"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/zacostudio/homebrew-zacovim/releases/download/v#{version}/zvim-v#{version}-aarch64-apple-darwin.tar.gz"
  sha256 "373de110daecc611ab5a379c62201a97e560211e113fca372156fd9b2bf67f44"

  def install
    bin.install "zvim"
  end

  test do
    assert_match "zvim #{version}", shell_output("#{bin}/zvim --version")
  end
end
