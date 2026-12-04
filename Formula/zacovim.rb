class Zacovim < Formula
  desc "Neovim-compatible terminal text editor (command: zvim)"
  homepage "https://github.com/zacostudio/homebrew-zacovim"
  version "0.1.2"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/zacostudio/homebrew-zacovim/releases/download/v#{version}/zvim-v#{version}-aarch64-apple-darwin.tar.gz"
  sha256 "e5b43ecc573f30e24b35987b6109757521ceb4670a82fd57a96bce7dd6b919eb"

  def install
    bin.install "zvim"
  end

  test do
    assert_match "zvim #{version}", shell_output("#{bin}/zvim --version")
  end
end
