class Zacovim < Formula
  desc "Neovim-compatible terminal text editor (command: zvim)"
  homepage "https://github.com/zacostudio/homebrew-zacovim"
  version "0.1.5"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/zacostudio/homebrew-zacovim/releases/download/v#{version}/zvim-v#{version}-aarch64-apple-darwin.tar.gz"
  sha256 "5a9b091a2f4600e1c58a81fd54bb633bd0d741f900c001b1fa455de7fc2d6c61"

  def install
    bin.install "zvim"
  end

  test do
    assert_match "zvim #{version}", shell_output("#{bin}/zvim --version")
  end
end
